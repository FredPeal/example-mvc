<?php

declare(strict_types=1);

use App\Controllers\HomeController;
use App\Core\Router;

$router = new Router();

$router->get('/', [HomeController::class, 'index']);

// Ejemplos de rutas con parámetros
$router->get('/user/{id}', [HomeController::class, 'showUser']);
$router->get('/user/{id}/edit', [HomeController::class, 'editUser']);
$router->put('/user/{id}', [HomeController::class, 'updateUser']);

return $router;
