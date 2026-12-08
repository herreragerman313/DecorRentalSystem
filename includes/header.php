<?php
// Set $pageTitle before including this file
$pageTitle = isset($pageTitle) ? $pageTitle . ' | ' . SITE_NAME : SITE_NAME;
$user = current_user();
$here = basename($_SERVER['SCRIPT_NAME'] ?? '');
$inAdmin = strpos($_SERVER['SCRIPT_NAME'] ?? '', '/admin/') !== false;

function nav_link(string $path, string $label, bool $active): string
{
    return '<a href="' . e(url($path)) . '"' . ($active ? ' aria-current="page"' : '') . '>' . e($label) . '</a>';
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><?= e($pageTitle) ?></title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,500;0,600;1,500;1,600&family=Jost:wght@400;500;600;700&display=swap" rel="stylesheet">
  <?php // ?v= changes whenever the file changes, so browsers never keep an old copy ?>
  <link rel="stylesheet" href="<?= e(url('assets/style.css')) ?>?v=<?= (int) @filemtime(__DIR__ . '/../public/assets/style.css') ?>">
</head>
<body<?= (!$inAdmin && $here === 'index.php') ? ' class="home"' : '' ?>>
<a class="skip" href="#main">Skip to content</a>
<header class="site-header">
  <div class="wrap header-inner">
    <a class="brand" href="<?= e(url('index.php')) ?>">
      <span class="brand-mark" aria-hidden="true">Zw</span>
      <span class="brand-text"><span class="brand-top">Zero Waste</span><span class="brand-sub">Event Design Services</span></span>
    </a>
    <nav class="main-nav" aria-label="Main">
      <?= nav_link('items.php', 'Browse decor', !$inAdmin && in_array($here, ['items.php', 'item.php'])) ?>
      <?= nav_link('packages.php', 'Packages', !$inAdmin && in_array($here, ['packages.php', 'package.php'])) ?>
      <?php if ($user): ?>
        <?= nav_link('my-rentals.php', 'My rentals', !$inAdmin && in_array($here, ['my-rentals.php', 'rental.php'])) ?>
        <?php if ($user['role'] === 'admin'): ?>
          <?= nav_link('admin/index.php', 'Admin', $inAdmin) ?>
        <?php endif; ?>
        <form method="post" action="<?= e(url('logout.php')) ?>" class="inline">
          <?= csrf_field() ?>
          <button type="submit" class="link-button">Log out</button>
        </form>
      <?php else: ?>
        <?= nav_link('login.php', 'Log in', $here === 'login.php') ?>
        <a class="btn btn-small" href="<?= e(url('register.php')) ?>">Sign up</a>
      <?php endif; ?>
    </nav>
  </div>
</header>
<main id="main" class="wrap">
<?php foreach (take_flashes() as $f): ?>
  <div class="flash flash-<?= e($f['type']) ?>" role="status"><?= e($f['message']) ?></div>
<?php endforeach; ?>
