<?php

declare(strict_types=1);

namespace App\Core;

use PDO;

abstract class Entity
{
    protected static string $table;
    protected static string $primaryKey = 'id';

    protected array $attributes = [];

    public function __construct(array $attributes = [])
    {
        $this->attributes = $attributes;
    }

    public function __get(string $name): mixed
    {
        return $this->attributes[$name] ?? null;
    }

    public function __set(string $name, mixed $value): void
    {
        $this->attributes[$name] = $value;
    }

    public function toArray(): array
    {
        return $this->attributes;
    }

    public static function query(): QueryBuilder
    {
        return new QueryBuilder(Database::connection(), static::$table);
    }

    public static function find(int|string $id): ?static
    {
        $row = static::query()
            ->where(static::$primaryKey, '=', $id)
            ->first();

        return $row ? new static($row) : null;
    }

    public static function where(string $column, string $operator, mixed $value): QueryBuilder
    {
        return static::query()->where($column, $operator, $value);
    }

    public static function all(): array
    {
        $rows = static::query()->get();
        return array_map(fn (array $row): static => new static($row), $rows);
    }

    public function save(): bool
    {
        $pk = static::$primaryKey;
        if (isset($this->attributes[$pk])) {
            return $this->update();
        }

        return $this->insert();
    }

    public function update(array $data = []): bool
    {
        $pk = static::$primaryKey;
        $id = $this->attributes[$pk] ?? null;

        if ($id === null) {
            throw new \RuntimeException('No se puede actualizar sin primary key');
        }

        if ($data !== []) {
            $this->attributes = array_merge($this->attributes, $data);
        }

        $payload = $this->attributes;
        unset($payload[$pk]);

        if ($payload === []) {
            return false;
        }

        $sets = [];
        $bindings = [];

        foreach ($payload as $column => $value) {
            $param = ':u_' . $column;
            $sets[] = sprintf('%s = %s', $column, $param);
            $bindings[$param] = $value;
        }

        $bindings[':pk'] = $id;

        $sql = sprintf(
            'UPDATE %s SET %s WHERE %s = :pk',
            static::$table,
            implode(', ', $sets),
            $pk
        );

        $stmt = Database::connection()->prepare($sql);

        return $stmt->execute($bindings);
    }

    public function delete(): bool
    {
        $pk = static::$primaryKey;
        $id = $this->attributes[$pk] ?? null;

        if ($id === null) {
            throw new \RuntimeException('No se puede eliminar sin primary key');
        }

        $sql = sprintf('DELETE FROM %s WHERE %s = :id', static::$table, $pk);
        $stmt = Database::connection()->prepare($sql);

        return $stmt->execute([':id' => $id]);
    }

    private function insert(): bool
    {
        if ($this->attributes === []) {
            throw new \RuntimeException('No hay datos para guardar');
        }

        $columns = array_keys($this->attributes);
        $placeholders = array_map(fn (string $c): string => ':' . $c, $columns);

        $sql = sprintf(
            'INSERT INTO %s (%s) VALUES (%s)',
            static::$table,
            implode(', ', $columns),
            implode(', ', $placeholders)
        );

        $stmt = Database::connection()->prepare($sql);

        $bindings = [];
        foreach ($this->attributes as $column => $value) {
            $bindings[':' . $column] = $value;
        }

        $saved = $stmt->execute($bindings);

        if ($saved) {
            $pk = static::$primaryKey;
            $lastId = Database::connection()->lastInsertId();
            if ($lastId !== '0') {
                $this->attributes[$pk] = ctype_digit($lastId) ? (int)$lastId : $lastId;
            }
        }

        return $saved;
    }
}
