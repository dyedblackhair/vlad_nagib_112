#!/bin/bash

# Скрипт для восстановления данных Chromium из бэкапа

RESTORE_DIR="$1"
TARGET_DIR="$HOME/.config/chromium"

if [ -z "$RESTORE_DIR" ]; then
    echo "Использование: $0 /путь/к/папке/бэкапа"
    echo "Пример: $0 ./chromium_backup_20231201_143022"
    exit 1
fi

if [ ! -d "$RESTORE_DIR" ]; then
    echo "Ошибка: Директория бэкапа не найдена: $RESTORE_DIR"
    exit 1
fi

echo "ВНИМАНИЕ: Это перезапишет текущие данные Chromium!"
echo "Убедитесь, что все окна Chromium закрыты!"
read -p "Продолжить? (y/N): " confirm

if [[ ! $confirm =~ ^[Yy]$ ]]; then
    echo "Восстановление отменено"
    exit 0
fi

# Восстанавливаем файлы
cp -r "$RESTORE_DIR"/* "$TARGET_DIR"/ 2>/dev/null

echo "Восстановление завершено!"
echo "Теперь можно запускать Chromium"