# Recipes Backend

Backend для сайта рецептов

## Подготовка к запуску

### Создание виртуального окружения
```
python -m venv venv
```

### Вход в виртуальное окружение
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

Админ панель находится по адресу

<http://127.0.0.1:8000/admin/>