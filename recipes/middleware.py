import json
import re
from rest_framework import serializers
from django.http import JsonResponse
from .jwt_utils import verify_access_token
from django.contrib.auth import get_user_model
from django.utils.deprecation import MiddlewareMixin
from django.http import QueryDict
from .images import build_photo_key, prepare_image

User = get_user_model()

class JWTAuthenticationMiddleware:
    """Middleware для аутентификации по JWT access token"""
    
    def __init__(self, get_response):
        self.get_response = get_response
    
    def __call__(self, request):
        # Получаем токен из заголовка Authorization
        auth_header = request.headers.get('Authorization', '')
        
        if auth_header.startswith('Bearer '):
            token = auth_header.split(' ')[1]
            
            # Проверяем access token
            payload = verify_access_token(token)
            
            if payload:
                try:
                    user = User.objects.get(id=payload['id'])
                    request.user = user
                except User.DoesNotExist:
                    pass
        
        response = self.get_response(request)
        return response


class DisableCSRFMiddleware(MiddlewareMixin):
    """Полностью отключает CSRF проверку для API"""
    
    def process_request(self, request):
        # Отключаем CSRF для всех запросов, начинающихся с /api/
        if request.path.startswith('/api/'):
            setattr(request, '_dont_enforce_csrf_checks', True)
            
    def process_view(self, request, view_func, view_args, view_kwargs):
        # Также отключаем на уровне view
        if request.path.startswith('/api/'):
            return None


_TEXT_LIST_FIELDS = ('ingredients', 'equipments', 'dishtypes')


def _extract_form_values(data, field):
    """Достаёт из QueryDict значения поля во всех вариантах form-data."""
    values = []
    keys = []

    if field in data:
        values.extend(data.getlist(field))
        keys.append(field)

    bracket_key = f'{field}[]'
    if bracket_key in data:
        values.extend(data.getlist(bracket_key))
        keys.append(bracket_key)

    indexed = []
    pattern = re.compile(rf'^{re.escape(field)}\[(\d+)\]$')
    for key in data.keys():
        match = pattern.match(key)
        if match:
            for value in data.getlist(key):
                indexed.append((int(match.group(1)), value))
            keys.append(key)

    indexed.sort(key=lambda item: item[0])
    values.extend(value for _, value in indexed)
    return values, keys


def _normalize_text_list(values):
    """Приводит значения списка из form-data к обычному списку строк."""
    result = []
    for value in values:
        if not isinstance(value, str):
            result.append(value)
            continue

        stripped = value.strip()
        if not stripped:
            continue

        # Фронтенд может передать массив как JSON-строку
        if stripped.startswith('['):
            try:
                parsed = json.loads(stripped)
            except (TypeError, ValueError):
                parsed = None
            if isinstance(parsed, list):
                for item in parsed:
                    item_str = str(item).strip()
                    if item_str:
                        result.append(item_str)
                continue

        result.append(stripped)

    return result


def _normalize_cook_steps(values):
    """Приводит шаги приготовления из form-data к списку."""
    result = []

    for value in values:
        if not isinstance(value, str):
            result.append(value)
            continue

        stripped = value.strip()
        if not stripped:
            continue

        # Если шаги переданы одной JSON-строкой
        if stripped.startswith('['):
            try:
                parsed = json.loads(stripped)
            except (TypeError, ValueError):
                parsed = None
            if isinstance(parsed, list):
                result.extend(
                    str(item).strip() for item in parsed if str(item).strip()
                )
                continue

        # Если шаги переданы одной строкой с переносами
        lines = [line.strip() for line in stripped.splitlines() if line.strip()]
        result.extend(lines or [stripped])

    return result


def normalize_recipe_form_data(data):
    """Нормализует QueryDict из multipart/form-data для сериализаторов рецепта."""
    if not isinstance(data, QueryDict):
        return data

    normalized = {key: data.get(key) for key in data.keys()}
    updates = {}
    consumed_keys = []

    for field in _TEXT_LIST_FIELDS:
        values, keys = _extract_form_values(data, field)
        if keys:
            updates[field] = _normalize_text_list(values)
            consumed_keys.extend(keys)

    photo_values, keys = _extract_form_values(data, 'photos')
    if keys:
        updates['photos'] = [value for value in photo_values if value not in ('', None)]
        consumed_keys.extend(keys)

    step_values, keys = _extract_form_values(data, 'cook_steps')
    if keys:
        updates['cook_steps'] = _normalize_cook_steps(step_values)
        consumed_keys.extend(keys)

    for key in consumed_keys:
        normalized.pop(key, None)
    normalized.update(updates)

    return normalized


class RecipeFormDataMixin:
    """Поддерживает multipart/form-data в сериализаторах создания/обновления."""

    def to_internal_value(self, data):
        data = normalize_recipe_form_data(data)
        return super().to_internal_value(data)


class PhotoUploadField(serializers.FileField):
    """Поле загрузки фото: проверяет содержимое и нормализует изображение."""

    def to_internal_value(self, data):
        uploaded_file = super().to_internal_value(data)
        return prepare_image(uploaded_file)

