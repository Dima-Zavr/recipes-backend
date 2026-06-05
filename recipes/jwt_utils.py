import jwt
from datetime import datetime, timedelta
from django.conf import settings
from django.contrib.auth import get_user_model

User = get_user_model()

def generate_access_token(user_id):
    """Генерация access token (срок жизни: 10 минуты)"""
    payload = {
        'id': user_id,
        'exp': datetime.utcnow() + timedelta(minutes=10),
        'iat': datetime.utcnow(),
        'type': 'access'
    }
    access_token = jwt.encode(
        payload, 
        settings.ACCESS_TOKEN_SECRET, 
        algorithm='HS256'
    )
    return access_token

def generate_refresh_token(user_id):
    """Генерация refresh token (срок жизни: 14 дней)"""
    payload = {
        'id': user_id,
        'exp': datetime.utcnow() + timedelta(days=14),
        'iat': datetime.utcnow(),
        'type': 'refresh'
    }
    refresh_token = jwt.encode(
        payload, 
        settings.REFRESH_TOKEN_SECRET, 
        algorithm='HS256'
    )
    return refresh_token

def verify_access_token(token):
    """Проверка access token"""
    try:
        payload = jwt.decode(
            token, 
            settings.ACCESS_TOKEN_SECRET, 
            algorithms=['HS256']
        )
        if payload.get('type') != 'access':
            return None
        return payload
    except jwt.ExpiredSignatureError:
        return None  # Токен истек
    except jwt.InvalidTokenError:
        return None  # Недействительный токен

def verify_refresh_token(token):
    """Проверка refresh token"""
    try:
        payload = jwt.decode(
            token, 
            settings.REFRESH_TOKEN_SECRET, 
            algorithms=['HS256']
        )
        if payload.get('type') != 'refresh':
            return None
        return payload
    except jwt.ExpiredSignatureError:
        return None
    except jwt.InvalidTokenError:
        return None