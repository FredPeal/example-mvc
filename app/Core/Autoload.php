<?php

declare(strict_types=1);

namespace App\Core;

final class Autoload
{
    public static function register(string $basePath): void
    {
        spl_autoload_register(function (string $class) use ($basePath): void {
            $prefix = 'App\\';

            if (strncmp($class, $prefix, strlen($prefix)) !== 0) {
                return;
            }

            $relativeClass = substr($class, strlen($prefix));
            $file = rtrim($basePath, '/') . '/' . str_replace('\\', '/', $relativeClass) . '.php';

            if (is_file($file)) {
                require_once $file;
            }
        });
    }
}
