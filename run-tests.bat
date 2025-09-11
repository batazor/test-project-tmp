@echo off
REM Скрипт для запуска тестов проекта "Доска объявлений"

echo 🚀 Запуск тестов проекта 'Доска объявлений'
echo ==========================================

REM Проверяем наличие Java
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Java не найдена. Установите Java 11 или выше.
    pause
    exit /b 1
)

REM Проверяем наличие Maven
mvn -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Maven не найден. Установите Maven 3.6 или выше.
    pause
    exit /b 1
)

echo ✅ Java и Maven найдены

REM Очищаем предыдущие результаты
echo 🧹 Очистка предыдущих результатов...
call mvn clean

REM Запускаем тесты
echo 🧪 Запуск тестов...
call mvn test

REM Проверяем результат
if %errorlevel% equ 0 (
    echo ✅ Тесты выполнены успешно!
    
    REM Генерируем Allure отчет
    echo 📊 Генерация Allure отчета...
    call mvn allure:report
    
    if %errorlevel% equ 0 (
        echo ✅ Allure отчет сгенерирован!
        echo 📁 Отчет доступен по адресу: target\site\allure-maven\index.html
        echo 🌐 Для просмотра отчета в браузере выполните: mvn allure:serve
    ) else (
        echo ⚠️  Ошибка при генерации Allure отчета
    )
) else (
    echo ❌ Тесты завершились с ошибками
    pause
    exit /b 1
)

echo ==========================================
echo 🎉 Выполнение завершено!
pause
