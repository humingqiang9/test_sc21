#!/usr/bin/env php
<?php
/**
 * PHP скрипт для обработки формы и сохранения данных в файл со случайным именем
 */

// Функция для генерации случайного имени файла
function generateRandomFilename($extension = 'txt', $length = 10) {
    $characters = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    $randomPart = '';
    for ($i = 0; $i < $length; $i++) {
        $randomPart .= $characters[random_int(0, strlen($characters) - 1)];
    }
    $timestamp = date('Ymd_His');
    return "form_{$timestamp}_{$randomPart}.{$extension}";
}

// Функция для обработки данных формы
function processFormData($formData) {
    // Добавляем timestamp к данным
    return [
        'timestamp' => date('Y-m-d H:i:s'),
        'data' => $formData,
        'ip' => $_SERVER['REMOTE_ADDR'] ?? 'unknown',
        'user_agent' => $_SERVER['HTTP_USER_AGENT'] ?? 'unknown'
    ];
}

// Функция для сохранения данных в файл
function saveToFile($data, $filename = null, $format = 'json') {
    if ($filename === null) {
        $extension = ($format === 'json') ? 'json' : 'txt';
        $filename = generateRandomFilename($extension);
    }
    
    $filepath = "/workspace/{$filename}";
    
    if ($format === 'json') {
        $jsonData = json_encode($data, JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
        file_put_contents($filepath, $jsonData);
    } else {
        $textData = print_r($data, true);
        file_put_contents($filepath, $textData);
    }
    
    return $filename;
}

// Основной код
echo "=== Обработка формы ===\n\n";

// Получаем данные из POST запроса (или используем тестовые данные)
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $formData = $_POST;
} else {
    // Тестовые данные для демонстрации
    $formData = [
        'name' => 'Иван Петров',
        'email' => 'ivan@example.com',
        'message' => 'Тестовое сообщение из PHP скрипта'
    ];
}

echo "Получены данные формы:\n";
print_r($formData);

// Обрабатываем данные
$processedData = processFormData($formData);

// Сохраняем в файл (можно выбрать формат: 'json' или 'txt')
$filename = saveToFile($processedData, null, 'json');

echo "\n✓ Данные успешно сохранены!\n";
echo "Файл: {$filename}\n";
echo "Путь: /workspace/{$filename}\n";

// Возвращаем ответ для веб-запроса
header('Content-Type: application/json; charset=utf-8');
echo json_encode([
    'status' => 'success',
    'filename' => $filename,
    'path' => "/workspace/{$filename}",
    'timestamp' => date('Y-m-d H:i:s')
], JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
?>
