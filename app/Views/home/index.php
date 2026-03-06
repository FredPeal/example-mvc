<h1><?= htmlspecialchars($title, ENT_QUOTES, 'UTF-8'); ?></h1>
<p>Base para un proyecto de periódico en PHP puro.</p>

<ul>
    <?php foreach ($items as $item): ?>
        <li><?= htmlspecialchars($item, ENT_QUOTES, 'UTF-8'); ?></li>
    <?php endforeach; ?>
</ul>

<p>
    Próximo paso: crear modelos que extiendan <code>App\Core\Entity</code>.
</p>
