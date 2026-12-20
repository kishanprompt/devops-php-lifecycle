<?php
require __DIR__ . '/db.php';
$stmt = $pdo->query("SELECT VERSION() AS version, NOW() AS server_time");
$info = $stmt->fetch(PDO::FETCH_ASSOC);
echo "<h1>DevOps PHP + MySQL Lifecycle App</h1>";
echo "<p>MySQL Version: " . htmlspecialchars($info['version']) . "</p>";
echo "<p>DB Time: " . htmlspecialchars($info['server_time']) . "</p>";
echo "<p>Health endpoint: <a href='/health.php'>/health.php</a></p>";
