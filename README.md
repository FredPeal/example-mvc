# poo-php

Scaffolding para un curso de POO con PHP puro, sin Composer. El proyecto simula un periódico digital y sirve como base práctica para aprender MVC, PDO y consultas condicionales.

## Qué trae

- MVC mínimo con autoload propio (`spl_autoload_register`)
- Conexión a MySQL via PDO
- Clase base `Entity` con `save`, `update`, `find`, `delete`
- Query builder con `where`, `orWhere`, `whereIn`, `whereNull`
- Sistema de vistas con layout
- Router con parámetros tipo `/user/{id}`

## Estructura

```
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

## Setup

1. Importa `database/schema.sql` en tu base de datos
2. Configura las credenciales en `config/app.php`
3. Levanta el servidor:

```bash
php -S localhost:8000 -t public
```

4. Entra a `http://localhost:8000`

## Crear un modelo

Los modelos concretos no se incluyen a propósito (son ejercicio del curso):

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

## CRUD y consultas

```php
use App\Models\Noticia;

// Crear
$noticia = new Noticia([
    'titulo'    => 'Nueva edición del diario',
    'contenido' => 'Contenido de ejemplo',
    'autor'     => 'Redacción',
    'estado'    => 'borrador',
]);
$noticia->save();

// Buscar por id
$encontrada = Noticia::find(1);

// Actualizar
$encontrada->update(['estado' => 'publicado']);

// Eliminar
$encontrada->delete();

// Condicionales
$rows = Noticia::where('estado', '=', 'publicado')
    ->where('autor', 'LIKE', '%Juan%')
    ->orWhere('autor', 'LIKE', '%Ana%')
    ->get();

$rows = Noticia::query()->whereIn('id', [1, 2, 3])->get();

$rows = Noticia::query()->whereNull('publicado_en')->get();
```

## Rutas con parámetros

```php
// routes/web.php
$router->get('/user/{id}',      [HomeController::class, 'showUser']);
$router->get('/user/{id}/edit', [HomeController::class, 'editUser']);
$router->put('/user/{id}',      [HomeController::class, 'updateUser']);
```

Para simular `PUT` desde un formulario:

```html
<form method="POST" action="/user/1">
  <input type="hidden" name="_method" value="PUT">
  <input type="text"   name="name"    value="Juan">
  <button type="submit">Actualizar</button>
</form>
```
