<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= htmlspecialchars($title ?? 'Mini Diario', ENT_QUOTES, 'UTF-8'); ?></title>
    <style>
        body {
            font-family: sans-serif;
            background: #f5f5f5;
            margin: 0;
            color: #222;
        }
        .container {
            max-width: 900px;
            margin: 32px auto;
            background: #fff;
            border: 1px solid #ddd;
            border-radius: 8px;
            padding: 24px;
        }
        h1 {
            margin-top: 0;
            border-bottom: 1px solid #eee;
            padding-bottom: 12px;
        }
        code {
            background: #f0f0f0;
            padding: 2px 6px;
            border-radius: 4px;
        }
    </style>
</head>
<body>
    <main class="container">
        <?= $content; ?>
    </main>
</body>
</html>
