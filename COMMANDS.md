# Команды для запуска тестов

## Основные команды

### 1. Запуск всех тестов
```bash
mvn clean test
```

### 2. Запуск с генерацией Allure отчета
```bash
mvn clean test allure:report
```

### 3. Просмотр Allure отчета в браузере
```bash
mvn allure:serve
```

## Запуск по тегам

### Регистрация
```bash
mvn clean test -Dcucumber.filter.tags="@registration"
```

### Авторизация
```bash
mvn clean test -Dcucumber.filter.tags="@login"
```

### Объявления
```bash
mvn clean test -Dcucumber.filter.tags="@advertisement"
```

### Только позитивные тесты
```bash
mvn clean test -Dcucumber.filter.tags="@positive"
```

### Только тесты с существующими данными
```bash
mvn clean test -Dcucumber.filter.tags="@existingData"
```

## Специальные режимы

### Headless режим (без GUI)
```bash
mvn clean test -Dselenide.headless=true
```

### Запуск в определенном браузере
```bash
mvn clean test -Dselenide.browser=firefox
```

### Увеличенный таймаут
```bash
mvn clean test -Dselenide.timeout=20000
```

## Отладка

### Запуск с подробными логами
```bash
mvn clean test -X
```

### Запуск одного конкретного теста
```bash
mvn clean test -Dtest=RunCucumberTest
```

### Запуск с сохранением браузера открытым
```bash
mvn clean test -Dselenide.holdBrowserOpen=true
```

## Генерация отчетов

### Только Allure отчет
```bash
mvn allure:report
```

### Очистка и генерация отчета
```bash
mvn clean allure:report
```

### Просмотр отчета
```bash
mvn allure:serve
```

## Полезные команды

### Очистка проекта
```bash
mvn clean
```

### Компиляция без тестов
```bash
mvn compile
```

### Установка зависимостей
```bash
mvn install
```

### Просмотр дерева зависимостей
```bash
mvn dependency:tree
```

## Переменные окружения

### Настройка хоста
```bash
mvn clean test -Dhost=https://qa-desk.stand.praktikum-services.ru
```

### Настройка браузера
```bash
mvn clean test -Dselenide.browser=chrome
```

### Настройка размера окна
```bash
mvn clean test -Dselenide.browserSize=1920x1080
```

## Примеры использования

### Полный цикл тестирования
```bash
# 1. Очистка и запуск всех тестов
mvn clean test

# 2. Генерация отчета
mvn allure:report

# 3. Просмотр отчета
mvn allure:serve
```

### Тестирование только регистрации
```bash
mvn clean test -Dcucumber.filter.tags="@registration" allure:report
```

### Быстрый тест в headless режиме
```bash
mvn clean test -Dselenide.headless=true -Dcucumber.filter.tags="@positive"
```
