from django.test import TestCase
from django.contrib.auth import get_user_model
from rest_framework.test import APIClient
from rest_framework import status

User = get_user_model()

class AuthViewTest(TestCase):
    """Тесты для эндпоинтов аутентификации"""
    
    def setUp(self):
        self.client = APIClient()
        self.register_url = '/api/auth/register/'
        self.login_url = '/api/auth/login/'
        
        self.user_data = {
            'firstname': 'John',
            'lastname': 'Doe',
            'email': 'john@example.com',
            'password': 'SecurePass123!'
        }
    
    def test_user_registration_success(self):
        """Тест: успешная регистрация пользователя"""
        response = self.client.post(self.register_url, self.user_data, format='json')
        
        self.assertEqual(response.status_code, status.HTTP_200_OK)
        self.assertIn('accessToken', response.data)
        self.assertIn('refreshToken', response.data)
        
        # Проверяем, что пользователь создан в БД
        self.assertTrue(User.objects.filter(email='john@example.com').exists())
    
    def test_user_registration_duplicate_email(self):
        """Тест: регистрация с существующим email вызывает ошибку"""
        # Создаем пользователя
        User.objects.create_user(
            username='existing@example.com',
            email='existing@example.com',
            password='pass123'
        )
        
        # Пытаемся зарегистрироваться с тем же email
        response = self.client.post(self.register_url, {
            **self.user_data,
            'email': 'existing@example.com'
        }, format='json')
        
        self.assertEqual(response.status_code, status.HTTP_400_BAD_REQUEST)
        self.assertIn('message', response.data)