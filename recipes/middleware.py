from django.http import JsonResponse
from .jwt_utils import verify_access_token
from django.contrib.auth import get_user_model
from django.utils.deprecation import MiddlewareMixin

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