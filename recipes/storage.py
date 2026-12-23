import logging
from urllib.parse import quote, urlparse

import boto3
from botocore.config import Config
from django.conf import settings

logger = logging.getLogger(__name__)

_client = None


def _addressing_style():
    return getattr(settings, 'S3_ADDRESSING_STYLE', 'virtual')


def get_s3_client():
    global _client
    if _client is None:
        if not settings.S3_ACCESS_KEY or not settings.S3_SECRET_KEY:
            raise RuntimeError(
                'Не настроены S3_ACCESS_KEY и S3_SECRET_KEY для объектного хранилища'
            )
        config = Config(
            signature_version='s3v4',
            s3={'addressing_style': _addressing_style()},
            connect_timeout=5,
            read_timeout=30,
            retries={'max_attempts': 3},
        )
        _client = boto3.client(
            's3',
            endpoint_url=settings.S3_ENDPOINT_URL,
            aws_access_key_id=settings.S3_ACCESS_KEY,
            aws_secret_access_key=settings.S3_SECRET_KEY,
            region_name=settings.S3_REGION,
            config=config,
        )
    return _client


def upload_image(key, content, content_type):
    """Загружает изображение в объектное хранилище по ключу."""
    get_s3_client().put_object(
        Bucket=settings.S3_BUCKET,
        Key=key,
        Body=content,
        ContentType=content_type,
        CacheControl='public, max-age=31536000, immutable',
    )


def delete_image(key):
    """Удаляет изображение из хранилища. Ошибки только логируются."""
    if not key or key.startswith(('http://', 'https://')):
        return
    try:
        get_s3_client().delete_object(Bucket=settings.S3_BUCKET, Key=key)
    except Exception:
        logger.exception('Не удалось удалить изображение %s из хранилища', key)


def _public_base_url():
    public_url = getattr(settings, 'S3_PUBLIC_URL', '')
    if public_url:
        return public_url.rstrip('/')

    endpoint = settings.S3_ENDPOINT_URL.rstrip('/')
    bucket = settings.S3_BUCKET

    if _addressing_style() == 'path':
        return f'{endpoint}/{bucket}'

    parsed = urlparse(endpoint)
    host = parsed.netloc
    if not host.startswith(f'{bucket}.'):
        host = f'{bucket}.{host}'
    return f'{parsed.scheme}://{host}'


def get_image_url(key):
    """Возвращает публичный URL изображения по ключу из БД."""
    if not key:
        return ''
    # Поддержка старых записей, где в поле могла храниться готовая ссылка
    if key.startswith(('http://', 'https://')):
        return key
    return f'{_public_base_url()}/{quote(key, safe="/")}'
