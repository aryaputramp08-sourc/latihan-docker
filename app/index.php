<?php

header('Content-Type: application/json');

$host = getenv('DB_HOST') ?: '127.0.0.1';
$port = getenv('DB_PORT') ?: '5432';
$db   = getenv('DB_NAME') ?: 'latihan_db';
$user = getenv('DB_USER') ?: 'latihan';
$pass = getenv('DB_PASSWORD') ?: '';

try {
    $dsn = "pgsql:host=$host;port=$port;dbname=$db";

    $pdo = new PDO($dsn, $user, $pass, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION
    ]);

    $path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);

    if ($path === '/health') {
        echo json_encode([
            'status' => 'healthy',
            'database' => 'connected'
        ]);
        exit;
    }

    if ($path === '/') {
        $stmt = $pdo->query("SELECT COUNT(*) FROM mahasiswa");
        $jumlah = (int) $stmt->fetchColumn();

        echo json_encode([
            'application' => 'Latihan Docker',
            'database' => 'PostgreSQL 16',
            'total_mahasiswa' => $jumlah
        ]);
        exit;
    }

    http_response_code(404);
    echo json_encode(['error' => 'Endpoint not found']);

} catch (Throwable $e) {
    http_response_code(503);
    echo json_encode([
        'status' => 'unhealthy',
        'error' => 'Database connection failed'
    ]);
}
