#!/bin/bash

# Скрипт для запуска тестов проекта "Доска объявлений"

echo "🚀 Запуск тестов проекта 'Доска объявлений'"
echo "=========================================="

# Проверяем наличие Java
if ! command -v java &> /dev/null; then
    echo "❌ Java не найдена. Установите Java 11 или выше."
    exit 1
fi

# Проверяем версию Java
JAVA_VERSION=$(java -version 2>&1 | head -n 1 | cut -d'"' -f2 | cut -d'.' -f1)
if [ "$JAVA_VERSION" -lt 11 ]; then
    echo "❌ Требуется Java 11 или выше. Текущая версия: $JAVA_VERSION"
    exit 1
fi

# Проверяем наличие Maven
if ! command -v mvn &> /dev/null; then
    echo "❌ Maven не найден. Установите Maven 3.6 или выше."
    exit 1
fi

echo "✅ Java и Maven найдены"

# Очищаем предыдущие результаты
echo "🧹 Очистка предыдущих результатов..."
mvn clean

# Запускаем тесты
echo "🧪 Запуск тестов..."
mvn test

# Проверяем результат
if [ $? -eq 0 ]; then
    echo "✅ Тесты выполнены успешно!"
    
    # Генерируем Allure отчет
    echo "📊 Генерация Allure отчета..."
    mvn allure:report
    
    if [ $? -eq 0 ]; then
        echo "✅ Allure отчет сгенерирован!"
        echo "📁 Отчет доступен по адресу: target/site/allure-maven/index.html"
        echo "🌐 Для просмотра отчета в браузере выполните: mvn allure:serve"
    else
        echo "⚠️  Ошибка при генерации Allure отчета"
    fi
else
    echo "❌ Тесты завершились с ошибками"
    exit 1
fi

echo "=========================================="
echo "🎉 Выполнение завершено!"
