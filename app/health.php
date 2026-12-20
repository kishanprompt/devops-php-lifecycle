<?php
header('Content-Type: application/json');
$host = getenv('DB_HOST') ?: 'db';
$db   = getenv('DB_NAME') ?: 'devops_app';
$user = getenv('DB_USER') ?: 'app_user';
$pass = getenv('DB_PASS') ?: 'change_me_strong_password';

try {
    $pdo = new PDO("mysql:host=$host;dbname=$db", $user, $pass, [
        PDO::ATTR_TIMEOUT => 2,
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION
    ]);
    $pdo->query('SELECT 1');
    http_response_code(200);
    echo json_encode(['status' => 'healthy', 'db' => 'up']);
} catch (Throwable $e) {
    http_response_code(503);
    echo json_encode(['status' => 'unhealthy', 'db' => 'down']);
}
