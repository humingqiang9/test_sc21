#!/bin/bash

# Функция для создания резервной копии файла со случайным именем
create_backup() {
    local source_file="$1"
    
    # Проверяем, существует ли исходный файл
    if [[ ! -f "$source_file" ]]; then
        echo "Ошибка: файл $source_file не существует"
        exit 1
    fi
    
    # Генерируем случайное имя для резервной копии
    local random_name=$(date +%s%N)_$RANDOM
    local backup_file="${random_name}_$(basename "$source_file")"
    
    # Создаем копию файла
    cp "$source_file" "$backup_file"
    
    echo "Резервная копия создана: $backup_file"
}

# Проверяем, передан ли аргумент с именем файла
if [[ $# -ne 1 ]]; then
    echo "Использование: $0 <имя_файла_для_резервного_копирования>"
    exit 1
fi

create_backup "$1"