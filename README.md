# Recipes Backend

Backend для сайта рецептов

## Подготовка к запуску

### Создание виртуального окружения

Только при первом запуске проекта
```
python -m venv venv
```

### Вход в виртуальное окружение

При каждом запуске проекта
```
source venv/Scripts/activate
```

## Миграция

В случае если были внесены какие-либо изменения в моделях БД

### Создание миграции
```
python manage.py makemigrations
```

### Применение миграции
```
python manage.py migrate
```

## Запуск

```
python manage.py runserver
```

## Модульное и интеграционное тестирование

```
python manage.py test
```

## Нагрузочное тестирование API

```
k6 run loadtest.js --out json=load_testing_result/results.json
```

Админ панель находится по адресу

<http://127.0.0.1:8000/admin/>