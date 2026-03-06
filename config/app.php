<?php

declare(strict_types=1);

return [
    'app' => [
        'name' => 'Mini Diario',
        'debug' => true,
        'base_url' => 'http://localhost:8000',
    ],
    'db' => [
        'driver' => 'mysql',
        'host' => '127.0.0.1',
        'port' => 3306,
        'database' => 'periodico',
        'username' => 'root',
        'password' => '',
        'charset' => 'utf8mb4',
        'collation' => 'utf8mb4_unicode_ci',
    ],
];
