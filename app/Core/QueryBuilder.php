<?php

declare(strict_types=1);

namespace App\Core;

use PDO;

class QueryBuilder
{
    private PDO $pdo;
    private string $table;
    private string $select = '*';
    private array $whereParts = [];
    private array $bindings = [];
    private ?int $limit = null;

    public function __construct(PDO $pdo, string $table)
    {
        $this->pdo = $pdo;
        $this->table = $table;
    }

    public function select(string $columns = '*'): self
    {
        $this->select = $columns;
        return $this;
    }

    public function where(string $column, string $operator, mixed $value, string $boolean = 'AND'): self
    {
        $boolean = strtoupper($boolean);
        $allowedOperators = ['=', '!=', '<>', '>', '<', '>=', '<=', 'LIKE', 'NOT LIKE'];

        if (!in_array(strtoupper($operator), $allowedOperators, true)) {
            throw new \InvalidArgumentException('Operador no soportado: ' . $operator);
        }

        $param = ':w_' . count($this->bindings);
        $clause = sprintf('%s %s %s', $column, $operator, $param);

        if (!empty($this->whereParts)) {
            $clause = sprintf('%s %s', $boolean, $clause);
        }

        $this->whereParts[] = $clause;
        $this->bindings[$param] = $value;

        return $this;
    }

    public function orWhere(string $column, string $operator, mixed $value): self
    {
        return $this->where($column, $operator, $value, 'OR');
    }

    public function whereIn(string $column, array $values, string $boolean = 'AND'): self
    {
        if ($values === []) {
            throw new \InvalidArgumentException('whereIn requiere al menos un valor');
        }

        $placeholders = [];
        foreach ($values as $value) {
            $param = ':w_' . count($this->bindings);
            $placeholders[] = $param;
            $this->bindings[$param] = $value;
        }

        $clause = sprintf('%s IN (%s)', $column, implode(', ', $placeholders));

        if (!empty($this->whereParts)) {
            $clause = sprintf('%s %s', strtoupper($boolean), $clause);
        }

        $this->whereParts[] = $clause;

        return $this;
    }

    public function whereNull(string $column, string $boolean = 'AND'): self
    {
        $clause = sprintf('%s IS NULL', $column);
        if (!empty($this->whereParts)) {
            $clause = sprintf('%s %s', strtoupper($boolean), $clause);
        }

        $this->whereParts[] = $clause;
        return $this;
    }

    public function limit(int $limit): self
    {
        $this->limit = $limit;
        return $this;
    }

    public function get(): array
    {
        $sql = $this->toSql();
        $stmt = $this->pdo->prepare($sql);
        foreach ($this->bindings as $param => $value) {
            $stmt->bindValue($param, $value);
        }
        $stmt->execute();

        return $stmt->fetchAll();
    }

    public function first(): ?array
    {
        $this->limit(1);
        $rows = $this->get();
        return $rows[0] ?? null;
    }

    private function toSql(): string
    {
        $sql = sprintf('SELECT %s FROM %s', $this->select, $this->table);

        if ($this->whereParts !== []) {
            $sql .= ' WHERE ' . implode(' ', $this->whereParts);
        }

        if ($this->limit !== null) {
            $sql .= ' LIMIT ' . (int)$this->limit;
        }

        return $sql;
    }
}
