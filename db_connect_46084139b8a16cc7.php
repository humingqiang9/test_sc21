<?php
/**
 * MySQL Database Connection Script
 * 
 * This script demonstrates how to connect to a MySQL database using PDO.
 * Update the configuration variables below with your actual database credentials.
 */

// Database configuration
$host = 'localhost';
$dbname = 'your_database_name';
$username = 'your_username';
$password = 'your_password';
$port = 3306;

try {
    // Create DSN (Data Source Name)
    $dsn = "mysql:host=$host;port=$port;dbname=$dbname;charset=utf8mb4";
    
    // Set PDO options
    $options = [
        PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES   => false,
    ];
    
    // Create PDO instance (connect to database)
    $pdo = new PDO($dsn, $username, $password, $options);
    
    echo "Successfully connected to the MySQL database!\n";
    
    // Example: You can now perform database operations
    // $stmt = $pdo->query("SELECT VERSION()");
    // echo "MySQL Version: " . $stmt->fetchColumn();
    
} catch (PDOException $e) {
    // Handle connection errors
    echo "Connection failed: " . $e->getMessage() . "\n";
    exit(1);
}
?>
