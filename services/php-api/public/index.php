<?php
// Placeholder API: reports whether it can reach the rest of the stack.
declare(strict_types=1);

header('Content-Type: application/json');

$path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);

if ($path === '/healthz') {
    echo json_encode(['status' => 'ok']);
    return;
}

if ($path !== '/') {
    http_response_code(404);
    echo json_encode(['error' => 'not found']);
    return;
}

$reachable = [];
foreach (['postgres' => 5432, 'redis' => 6379, 'temporal' => 7233, 'openbao' => 8200] as $host => $port) {
    $socket = @fsockopen($host, $port, $errno, $error, 2);
    $reachable["$host:$port"] = $socket !== false;
    if ($socket) {
        fclose($socket);
    }
}

echo json_encode(['service' => 'php-api', 'reachable' => $reachable]);
