# Mini Proyecto PHP (Periódico) - Sin Composer

Scaffolding educativo para curso de POO con PHP puro.

## Incluye

- Estructura MVC mínima.
- Autoload propio (`spl_autoload_register`).
- Conexión PDO a MySQL.
- Clase base `Entity` para modelos.
- Métodos base: `save`, `update`, `find`, `delete`.
- Consultas condicionales con `where`, `orWhere`, `whereIn`, `whereNull`.
- Sistema simple de vistas con layout.
- Rutas con parámetros (`/user/{id}`).

## Estructura

```txt
app/
  Controllers/
  Core/
    Autoload.php
    Controller.php
    Database.php
    Entity.php
    QueryBuilder.php
    Router.php
    View.php
  Views/
config/
  app.php
database/
  schema.sql
public/
  index.php
routes/
  web.php
```

## Cómo ejecutar

1. Crea la BD con [`database/schema.sql`](/home/frede/projects/poo-php/database/schema.sql).
2. Ajusta credenciales en [`config/app.php`](/home/frede/projects/poo-php/config/app.php).
3. Inicia servidor:

```bash
php -S localhost:8000 -t public
```

4. Abre `http://localhost:8000`.

## Cómo crear un modelo (ejemplo para clase)

No se incluyen modelos concretos por diseño del curso.

```php
<?php

declare(strict_types=1);

namespace App\Models;

use App\Core\Entity;

final class Noticia extends Entity
{
    protected static string $table = 'noticias';
    protected static string $primaryKey = 'id';
}
```

## Uso CRUD y condicionales

```php
use App\Models\Noticia;

// CREATE (insert)
$noticia = new Noticia([
    'titulo' => 'Nueva edición del diario',
    'contenido' => 'Contenido de ejemplo',
    'autor' => 'Redacción',
    'estado' => 'borrador',
]);
$noticia->save();

// FIND por id
$encontrada = Noticia::find(1);

// UPDATE
$encontrada->update([
    'estado' => 'publicado',
]);

// DELETE
$encontrada->delete();

// WHERE con condicionales
$rows = Noticia::where('estado', '=', 'publicado')
    ->where('autor', 'LIKE', '%Juan%')
    ->orWhere('autor', 'LIKE', '%Ana%')
    ->get();

// WHERE IN
$rows = Noticia::query()
    ->whereIn('id', [1, 2, 3])
    ->get();

// WHERE NULL
$rows = Noticia::query()
    ->whereNull('publicado_en')
    ->get();
```

## Nota didáctica

Este scaffolding está pensado para enseñar:

- POO en PHP
- responsabilidad por capas
- SQL parametrizado con PDO
- base para evolucionar a repositorios/servicios

## Rutas con parámetros

En `routes/web.php` ya están estos ejemplos:

```php
$router->get('/user/{id}', [HomeController::class, 'showUser']);
$router->get('/user/{id}/edit', [HomeController::class, 'editUser']);
$router->put('/user/{id}', [HomeController::class, 'updateUser']);
```

Para simular `PUT` desde formulario HTML:

```html
<form method="POST" action="/user/1">
  <input type="hidden" name="_method" value="PUT">
  <input type="text" name="name" value="Juan">
  <button type="submit">Actualizar</button>
</form>
```
