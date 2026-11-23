FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

# Системные зависимости для сборки mysqlclient (заголовки MariaDB/MySQL и компилятор)
RUN apt-get update && apt-get install -y --no-install-recommends \
        build-essential \
        default-libmysqlclient-dev \
        pkg-config \
    && rm -rf /var/lib/apt/lists/*

# Зависимости ставим отдельным слоем, чтобы кэш не сбрасывался при изменении кода
COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt

COPY . .

# На Windows файл может приехать с CRLF — убираем \r и делаем скрипт исполняемым
RUN sed -i 's/\r$//' /app/entrypoint.sh && chmod +x /app/entrypoint.sh

EXPOSE 8000

ENTRYPOINT ["sh", "/app/entrypoint.sh"]

# runserver — для разработки. Для production замените на gunicorn (+ whitenoise для статики)
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
