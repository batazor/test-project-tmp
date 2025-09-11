# Final Project - Доска объявлений

Автоматизированные UI-тесты для учебного сервиса "Доска объявлений" с использованием Selenide, Cucumber, JUnit 5 и Allure.

## Описание проекта

Проект содержит автоматизированные тесты для следующих пользовательских сценариев:

- **Регистрация** - Успешная регистрация с уникальным email и попытка повторной регистрации
- **Авторизация** - Авторизация ранее зарегистрированного пользователя
- **Создание объявления** - Успешное создание объявления в любой категории
- **Редактирование** - Успешное редактирование своего объявления
- **Удаление** - Успешное удаление своего объявления

## Технологический стек

- **Java 11**
- **Maven** - управление зависимостями
- **Selenide** - взаимодействие с UI
- **RestAssured** - подготовка данных через API
- **Cucumber** - BDD-сценарии на Gherkin
- **JUnit 5** - тест-раннер
- **Allure** - генерация отчетов
- **PicoContainer** - внедрение зависимостей

## Структура проекта

```
src/
├── main/java/ru/praktikum_services/stand/qa_desk/
│   ├── api/                    # API классы
│   │   ├── BaseHttpClient.java
│   │   ├── UserApi.java
│   │   ├── UserRegisterData.java
│   │   ├── AdCreateData.java
│   │   └── DataGenerator.java
│   ├── constants/              # Константы
│   │   ├── Url.java
│   │   ├── Endpoints.java
│   │   └── Elements.java
│   └── pages/                  # Page Object классы
│       ├── BasePage.java
│       ├── HomePageBeforeLogin.java
│       ├── HomePageAfterLogin.java
│       ├── LoginPage.java
│       ├── RegistrationPage.java
│       ├── ProfilePage.java
│       ├── CreateAdPage.java
│       └── EditAdPage.java
└── test/
    ├── java/ru/praktikum_services/stand/qa_desk/
    │   ├── TestContext.java           # Контекст тестов
    │   ├── RunCucumberTest.java       # Test Runner
    │   ├── RegistrationSteps.java     # Шаги регистрации
    │   ├── LoginSteps.java           # Шаги авторизации
    │   ├── AdCreateSteps.java        # Шаги создания объявлений
    │   ├── AdEditSteps.java          # Шаги редактирования
    │   └── AdDeleteSteps.java        # Шаги удаления
    └── resources/
        ├── features/                  # Feature файлы
        │   ├── userRegisration.feature
        │   ├── userLogin.feature
        │   ├── adCreate.feature
        │   ├── adEdit.feature
        │   └── AdDelete.feature
        ├── selenide.properties        # Конфигурация Selenide
        ├── allure.properties          # Конфигурация Allure
        └── cucumber.properties        # Конфигурация Cucumber
```

## Запуск тестов

### Предварительные требования

1. Java 11 или выше
2. Maven 3.6 или выше
3. Chrome браузер

### Команды для запуска

1. **Запуск всех тестов:**
   ```bash
   mvn clean test
   ```

2. **Запуск тестов с генерацией Allure отчета:**
   ```bash
   mvn clean test allure:report
   ```

3. **Запуск тестов по тегам:**
   ```bash
   mvn clean test -Dcucumber.filter.tags="@registration"
   mvn clean test -Dcucumber.filter.tags="@login"
   mvn clean test -Dcucumber.filter.tags="@advertisement"
   ```

4. **Запуск в headless режиме:**
   ```bash
   mvn clean test -Dselenide.headless=true
   ```

### Просмотр отчетов

После запуска тестов с генерацией Allure отчета:

1. Откройте файл `target/site/allure-maven/index.html` в браузере
2. Или запустите локальный сервер Allure:
   ```bash
   mvn allure:serve
   ```

## Конфигурация

### Selenide настройки (selenide.properties)
- Браузер: Chrome
- Размер окна: 1920x1080
- Таймаут: 10 секунд
- Скриншоты при падении: включены

### Allure настройки (allure.properties)
- Папка результатов: target/allure-results
- Настройки ссылок на баг-трекер

## Особенности реализации

1. **Page Object Pattern** - все элементы интерфейса вынесены в отдельные классы
2. **Централизованная генерация данных** - через класс DataGenerator
3. **API подготовка данных** - создание пользователей через REST API
4. **Независимые тесты** - каждый тест создает свои данные
5. **BDD подход** - сценарии описаны на языке Gherkin
6. **Dependency Injection** - использование PicoContainer для внедрения зависимостей

## Тестовые сценарии

### Регистрация (@registration)
- ✅ Успешная регистрация с уникальным email
- ✅ Попытка регистрации с существующим email

### Авторизация (@login)
- ✅ Успешная авторизация зарегистрированного пользователя

### Объявления (@advertisement)
- ✅ Создание нового объявления
- ✅ Редактирование объявления
- ✅ Удаление объявления

## Логи и отчеты

- **Selenide отчеты**: `target/selenide-reports/`
- **Allure отчеты**: `target/site/allure-maven/`
- **Скриншоты**: `target/selenide-reports/`
- **Логи тестов**: в консоли при запуске
