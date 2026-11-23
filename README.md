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

## Запуск redis

```
sudo service redis-server start
```

## Запуск в Docker (backend + MySQL)

Требуется Docker Desktop / Docker Engine с Compose v2.

```
docker compose up --build
```

- Backend: <http://127.0.0.1:8000/>
- MySQL доступен с хоста на `127.0.0.1:3307` (внутри сети — `db:3306`)
- Миграции применяются автоматически при старте контейнера (`entrypoint.sh`)
- Данные БД хранятся в volume `mysql_data` и переживают перезапуски

Полезные команды:

```
docker compose logs -f backend      # логи backend
docker compose exec backend python manage.py createsuperuser
docker compose exec db mysql -u recipes_user -p recipes_db
docker compose down                 # остановить (данные сохраняются)
docker compose down -v              # остановить и удалить данные БД
```

Перед первым запуском при необходимости скопируйте `.env.example` в `.env` и задайте свои пароли.