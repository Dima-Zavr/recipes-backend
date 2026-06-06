from django.test import TestCase
from django.contrib.auth import get_user_model
from rest_framework.test import APIClient
from rest_framework import status
from recipes.models import Recipe

User = get_user_model()

class RecipeViewTest(TestCase):
    """Тесты для эндпоинтов рецептов"""
    
    def setUp(self):
        self.client = APIClient()
        self.user = User.objects.create_user(
            username='testuser',
            email='test@example.com',
            password='test123'
        )
        self.client.force_authenticate(user=self.user)
        
        self.recipe = Recipe.objects.create(
            author=self.user,
            name='Test Recipe',
            cook_time=30,
            calories=500,
            cook_steps='Step 1\nStep 2',
            state='published'
        )
    
    def test_get_recipe_detail_success(self):
        """Тест: успешное получение деталей рецепта"""
        url = f'/api/recipes/inf_recipe/{self.recipe.id}/'
        response = self.client.get(url)
        
        self.assertEqual(response.status_code, status.HTTP_200_OK)
        self.assertEqual(response.data['id'], self.recipe.id)
        self.assertEqual(response.data['name'], 'Test Recipe')
    
    def test_get_nonexistent_recipe_returns_404(self):
        """Тест: запрос несуществующего рецепта возвращает 404"""
        url = '/api/recipes/inf_recipe/99999/'
        response = self.client.get(url)
        
        self.assertEqual(response.status_code, status.HTTP_404_NOT_FOUND)
        self.assertIn('message', response.data)
    
    def test_get_recipes_list_returns_collection(self):
        """Тест: получение списка рецептов возвращает коллекцию"""
        # Создаем несколько рецептов
        Recipe.objects.create(
            author=self.user,
            name='Recipe 2',
            cook_time=20,
            calories=300,
            cook_steps='Steps',
            state='published'
        )
        
        url = '/api/recipes/card_recipes/all/'
        response = self.client.get(url)
        
        self.assertEqual(response.status_code, status.HTTP_200_OK)
        self.assertIn('recipes', response.data)
        self.assertIsInstance(response.data['recipes'], list)
        self.assertGreaterEqual(len(response.data['recipes']), 2)
    
    def test_like_recipe(self):
        """Тест: добавление рецепта в избранное (void метод)"""
        url = f'/api/recipes/like_recipe/{self.recipe.id}/'
        response = self.client.post(url)
        
        self.assertEqual(response.status_code, status.HTTP_200_OK)
        self.assertEqual(response.data['message'], 'Рецепт добавлен в избранное')
        
        # Проверяем, что рецепт в избранном
        self.assertTrue(self.user.liked_recipes.filter(id=self.recipe.id).exists())
    
    def test_unlike_recipe(self):
        """Тест: удаление рецепта из избранного"""
        # Сначала добавляем в избранное
        self.user.liked_recipes.add(self.recipe)
        
        url = f'/api/recipes/like_recipe/{self.recipe.id}/'
        response = self.client.post(url)
        
        self.assertEqual(response.status_code, status.HTTP_200_OK)
        self.assertEqual(response.data['message'], 'Рецепт удалён из избранного')
        
        # Проверяем, что рецепт не в избранном
        self.assertFalse(self.user.liked_recipes.filter(id=self.recipe.id).exists())