<?php
if (PHP_SAPI !== 'cli') {
    http_response_code(403);
    exit;
}

require_once __DIR__ . '/../../config/config.inc.php';

$oblio = Module::getInstanceByName('oblio');
if (!$oblio) {
    fwrite(STDERR, 'Modulul Oblio nu a putut fi incarcat.' . PHP_EOL);
    exit(1);
}

$error = '';
$total = $oblio->syncStock($error);
if ($error !== '') {
    fwrite(STDERR, $error . PHP_EOL);
    exit(1);
}

echo sprintf('Au fost actualizate %d produse', $total) . PHP_EOL;
