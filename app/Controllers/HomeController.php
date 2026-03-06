<?php

declare(strict_types=1);

namespace App\Controllers;

use App\Core\Controller;

final class HomeController extends Controller
{
    public function index(): void
    {
        $this->view('home/index', [
            'title' => 'Mini Diario',
            'items' => [
                'Scaffolding MVC sin Composer',
                'Entidad base con CRUD',
                'QueryBuilder con where y condicionales',
                'Sistema básico de vistas',
                'Rutas con parámetros: /user/{id} y /user/{id}/edit',
            ],
        ]);
    }

    public function showUser(string $id): void
    {
        $this->json([
            'action' => 'show',
            'id' => (int)$id,
        ]);
    }

    public function editUser(string $id): void
    {
        $this->json([
            'action' => 'edit',
            'id' => (int)$id,
            'hint' => 'Envía POST a /user/' . $id . ' con _method=PUT para simular update REST desde formulario HTML.',
        ]);
    }

    public function updateUser(string $id): void
    {
        $this->json([
            'action' => 'update',
            'id' => (int)$id,
            'payload' => $_POST,
        ]);
    }
}
