#!/bin/sh
set -e

# Ждём, пока порт MySQL станет доступен (страховка, если контейнер запущен без healthcheck)
if [ -n "$DB_HOST" ]; then
    until python -c "import os, socket; s = socket.create_connection((os.environ['DB_HOST'], int(os.environ.get('DB_PORT', '3306'))), timeout=2); s.close()" 2>/dev/null; do
        echo "Waiting for MySQL at ${DB_HOST}:${DB_PORT:-3306}..."
        sleep 2
    done
fi

echo "Applying database migrations..."
python manage.py migrate --noinput

exec "$@"
