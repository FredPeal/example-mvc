<?php

declare(strict_types=1);

namespace App\Core;

final class Router
{
    private array $routes = [];

    public function get(string $path, callable|array $handler): void
    {
        $this->addRoute('GET', $path, $handler);
    }

    public function post(string $path, callable|array $handler): void
    {
        $this->addRoute('POST', $path, $handler);
    }

    public function put(string $path, callable|array $handler): void
    {
        $this->addRoute('PUT', $path, $handler);
    }

    public function delete(string $path, callable|array $handler): void
    {
        $this->addRoute('DELETE', $path, $handler);
    }

    public function dispatch(string $method, string $uri): void
    {
        $method = $this->resolveHttpMethod($method);
        $path = parse_url($uri, PHP_URL_PATH) ?: '/';
        $normalizedPath = rtrim($path, '/') ?: '/';
        $match = $this->matchRoute(strtoupper($method), $normalizedPath);

        if ($match === null) {
            http_response_code(404);
            echo '404 - Ruta no encontrada';
            return;
        }

        $handler = $match['handler'];
        $params = $match['params'];

        if (is_array($handler) && count($handler) === 2) {
            [$controllerClass, $action] = $handler;
            $controller = new $controllerClass();
            $controller->{$action}(...$params);
            return;
        }

        $handler(...$params);
    }

    private function addRoute(string $method, string $path, callable|array $handler): void
    {
        $normalizedPath = rtrim($path, '/') ?: '/';
        $this->routes[] = [
            'method' => strtoupper($method),
            'path' => $normalizedPath,
            'regex' => $this->buildRegex($normalizedPath),
            'handler' => $handler,
        ];
    }

    private function matchRoute(string $method, string $path): ?array
    {
        foreach ($this->routes as $route) {
            if ($route['method'] !== $method) {
                continue;
            }

            if (!preg_match($route['regex'], $path, $matches)) {
                continue;
            }

            $params = [];
            foreach ($matches as $key => $value) {
                if (!is_string($key)) {
                    continue;
                }
                $params[$key] = $value;
            }

            return [
                'handler' => $route['handler'],
                'params' => array_values($params),
            ];
        }

        return null;
    }

    private function buildRegex(string $path): string
    {
        if ($path === '/') {
            return '#^/$#';
        }

        $pattern = preg_replace_callback(
            '/\{([a-zA-Z_][a-zA-Z0-9_]*)\}/',
            static fn (array $matches): string => '(?P<' . $matches[1] . '>[^/]+)',
            $path
        );

        return '#^' . $pattern . '$#';
    }

    private function resolveHttpMethod(string $method): string
    {
        $method = strtoupper($method);

        if ($method !== 'POST') {
            return $method;
        }

        $override = $_POST['_method'] ?? $_SERVER['HTTP_X_HTTP_METHOD_OVERRIDE'] ?? null;
        if (!is_string($override)) {
            return $method;
        }

        $override = strtoupper(trim($override));
        $allowed = ['PUT', 'PATCH', 'DELETE'];

        return in_array($override, $allowed, true) ? $override : $method;
    }
}
