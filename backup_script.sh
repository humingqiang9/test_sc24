#!/bin/bash

# Проверяем, передан ли файл в качестве аргумента
if [ $# -ne 1 ]; then
    echo "Использование: $0 <файл_для_резервного_копирования>"
    exit 1
fi

input_file="$1"

# Проверяем, существует ли файл
if [ ! -f "$input_file" ]; then
    echo "Файл $input_file не существует"
    exit 1
fi

# Генерируем случайное имя для резервной копии
random_name=$(mktemp --suffix=_backup)

# Создаем резервную копию
cp "$input_file" "$random_name"

echo "Резервная копия создана: $random_name"