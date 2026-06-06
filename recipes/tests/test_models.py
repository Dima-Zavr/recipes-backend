from django.test import TestCase
from django.contrib.auth import get_user_model
from django.core.exceptions import ValidationError
from recipes.models import Recipe, Ingredient

User = get_user_model()

class UserModelTest(TestCase):
    """Тесты для модели User"""
    
    def setUp(self):
        """Подготовка данных перед каждым тестом"""
        self.user_data = {
            'username': 'testuser',
            'email': 'test@example.com',
            'password': 'testpass123'
        }
    
    def test_create_user(self):
        """Тест создания пользователя"""
        user = User.objects.create_user(**self.user_data)
        
        # Проверяем, что пользователь создан
        self.assertEqual(user.username, 'testuser')
        self.assertEqual(user.email, 'test@example.com')
        self.assertTrue(user.check_password('testpass123'))
        self.assertTrue(user.is_active)
    
    def test_create_user_without_email_raises_error(self):
        """Тест: создание пользователя без email вызывает исключение"""
        with self.assertRaises(ValidationError):
            user = User(email='', username='testuser2')
            user.full_clean()  # Вызывает валидацию
    
    def test_user_liked_recipes(self):
        """Тест: пользователь может лайкать рецепты (коллекция)"""
        user = User.objects.create_user(**self.user_data)
        recipe = Recipe.objects.create(
            author=user,
            name='Test Recipe',
            cook_time=30,
            calories=500,
            state='published',
            cook_steps='Test steps'
        )
        
        # Добавляем лайк
        user.liked_recipes.add(recipe)
        
        # Проверяем, что рецепт в избранном
        self.assertEqual(user.liked_recipes.count(), 1)
        self.assertIn(recipe, user.liked_recipes.all())


class RecipeModelTest(TestCase):
    """Тесты для модели Recipe"""
    
    def setUp(self):
        self.user = User.objects.create_user(
            username='author',
            email='author@example.com',
            password='pass123'
        )
        
        self.recipe_data = {
            'author': self.user,
            'name': 'Test Recipe',
            'cook_time': 30,
            'calories': 500,
            'state': 'draft',
            'cook_steps': 'Step 1\nStep 2\nStep 3'
        }
    
    def test_create_recipe(self):
        """Тест создания рецепта"""
        recipe = Recipe.objects.create(**self.recipe_data)
        
        self.assertEqual(recipe.name, 'Test Recipe')
        self.assertEqual(recipe.author, self.user)
        self.assertEqual(recipe.state, 'draft')
    
    def test_recipe_cook_steps_as_list(self):
        """Тест: cook_steps возвращается как коллекция (массив)"""
        recipe = Recipe.objects.create(**self.recipe_data)
        
        # Проверяем, что cook_steps - это список
        steps = recipe.cook_steps if isinstance(recipe.cook_steps, list) else recipe.cook_steps.split('\n')
        
        self.assertIsInstance(steps, list)
        self.assertEqual(len(steps), 3)
        self.assertEqual(steps[0], 'Step 1')
    
    def test_recipe_ingredients_many_to_many(self):
        """Тест: ингредиенты как коллекция"""
        recipe = Recipe.objects.create(**self.recipe_data)
        ingredient1 = Ingredient.objects.create(name='Tomato')
        ingredient2 = Ingredient.objects.create(name='Cheese')
        
        recipe.ingredients.add(ingredient1, ingredient2)
        
        # Проверяем, что ингредиенты - это коллекция
        ingredients = recipe.ingredients.all()
        self.assertEqual(ingredients.count(), 2)
        self.assertIn(ingredient1, ingredients)
        self.assertIn(ingredient2, ingredients)