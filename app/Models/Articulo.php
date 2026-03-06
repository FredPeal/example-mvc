<?php

declare(strict_types=1);

namespace App\Models;

use App\Core\Entity;

class Articulo extends Entity
{
    protected static string $table = 'articulos';

    protected array $attributes = [
        'titulo',
        'slug',
        'resumen',
        'contenido',
        'imagen_url',
        'image_caption',
        'autor_id',
        'categoria_id',
        'es_destacado',
        'es_extra',
        'visitas',
        'publicado_en',
        'actualizado_en',
    ];
}
