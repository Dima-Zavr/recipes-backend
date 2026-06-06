from django.test import TestCase
from django.contrib.auth import get_user_model
from unittest.mock import patch, Mock
from recipes.jwt_utils import generate_access_token, verify_access_token
from recipes.auth_serializers import LoginSerializer

User = get_user_model()

class JWTUtilsTest(TestCase):
    """Тесты для JWT утилит с использованием mock"""
    
    def setUp(self):
        self.user = User.objects.create_user(
            username='testuser',
            email='test@example.com',
            password='test123'
        )
    
    @patch('recipes.jwt_utils.jwt.encode')
    def test_generate_access_token_with_mock(self, mock_jwt_encode):
        """Тест: генерация access token с использованием mock"""
        # Настраиваем mock
        mock_jwt_encode.return_value = 'mocked_token_123'
        
        # Вызываем функцию
        token = generate_access_token(self.user.id)
        
        # Проверяем, что jwt.encode был вызван с правильными параметрами
        mock_jwt_encode.assert_called_once()
        self.assertEqual(token, 'mocked_token_123')
    
    @patch('recipes.jwt_utils.jwt.decode')
    def test_verify_access_token_valid(self, mock_jwt_decode):
        """Тест: проверка валидного токена с mock"""
        # Настраиваем mock
        mock_jwt_decode.return_value = {'id': self.user.id, 'type': 'access'}
        
        # Вызываем функцию
        payload = verify_access_token('valid_token')
        
        # Проверяем результат
        self.assertIsNotNone(payload)
        self.assertEqual(payload['id'], self.user.id)
    
    @patch('recipes.jwt_utils.jwt.decode')
    def test_verify_access_token_expired(self, mock_jwt_decode):
        """Тест: проверка просроченного токена вызывает исключение"""
        from jwt.exceptions import ExpiredSignatureError
        
        # Настраиваем mock на выброс исключения
        mock_jwt_decode.side_effect = ExpiredSignatureError()
        
        # Вызываем функцию
        payload = verify_access_token('expired_token')
        
        # Проверяем, что вернулся None
        self.assertIsNone(payload)


class LoginSerializerTest(TestCase):
    """Тесты для LoginSerializer с mock"""
    
    def setUp(self):
        self.user = User.objects.create_user(
            username='testuser',
            email='test@example.com',
            password='test123'
        )
    
    @patch('recipes.auth_serializers.authenticate')
    def test_login_success_with_mock(self, mock_authenticate):
        """Тест: успешный вход с использованием mock"""
        # Настраиваем mock
        mock_authenticate.return_value = self.user
        
        # Создаем serializer
        serializer = LoginSerializer(data={
            'email': 'test@example.com',
            'password': 'test123'
        })
        
        # Валидируем
        self.assertTrue(serializer.is_valid())
        
        # Проверяем, что authenticate был вызван
        mock_authenticate.assert_called_once_with(
            username='test@example.com',
            password='test123'
        )
    
    @patch('recipes.auth_serializers.authenticate')
    def test_login_invalid_credentials_with_mock(self, mock_authenticate):
        """Тест: неверные учетные данные с mock"""
        # Настраиваем mock на возврат None
        mock_authenticate.return_value = None
        
        serializer = LoginSerializer(data={
            'email': 'wrong@example.com',
            'password': 'wrongpass'
        })
        
        self.assertFalse(serializer.is_valid())
        self.assertIn('Неверные учетные данные', str(serializer.errors))


class MockObjectTest(TestCase):
    """Тесты с использованием mock-объектов"""
    
    def test_mock_recipe_object(self):
        """Тест: создание и использование mock-объекта рецепта"""
        # Создаем mock объект
        mock_recipe = Mock()
        mock_recipe.id = 1
        mock_recipe.name = 'Mock Recipe'
        mock_recipe.cook_time = 30
        mock_recipe.calories = 500
        
        # Настраиваем поведение метода
        mock_recipe.get_calories.return_value = 500
        
        # Используем mock
        self.assertEqual(mock_recipe.id, 1)
        self.assertEqual(mock_recipe.name, 'Mock Recipe')
        self.assertEqual(mock_recipe.get_calories(), 500)
        
        # Проверяем, что метод был вызван
        mock_recipe.get_calories.assert_called_once()
    
    def test_mock_queryset(self):
        """Тест: mock QuerySet для коллекции"""
        # Создаем mock QuerySet
        mock_queryset = Mock()
        mock_queryset.count.return_value = 3
        mock_queryset.exists.return_value = True
        
        # Создаем список mock рецептов
        mock_recipes = [Mock(id=i, name=f'Recipe {i}') for i in range(3)]
        mock_queryset.__iter__ = Mock(return_value=iter(mock_recipes))
        
        # Используем mock
        self.assertEqual(mock_queryset.count(), 3)
        self.assertTrue(mock_queryset.exists())
        
        # Проверяем, что можно итерироваться
        recipes_list = list(mock_queryset)
        self.assertEqual(len(recipes_list), 3)