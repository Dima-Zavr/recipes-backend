from django.test import TestCase
from django.contrib.auth import get_user_model
from recipes.serializers import RecipeCreateSerializer, RecipeInfSerializer
from recipes.models import Recipe, Ingredient, Equipment, DishType

User = get_user_model()

class RecipeSerializerTest(TestCase):
    """Тесты для сериализаторов рецептов"""
    
    def setUp(self):
        self.user = User.objects.create_user(
            username='testuser',
            email='test@example.com',
            password='test123'
        )
        
        self.valid_data = {
            'name': 'Паста Карбонара',
            'description': 'Вкусная паста',
            'cook_time': 25,
            'calories': 650,
            'cook_steps': ['Шаг 1', 'Шаг 2', 'Шаг 3'],
            'state': 'draft',
            'ingredients': ['паста', 'бекон', 'яйца'],
            'equipment': ['кастрюля', 'половник'],
            'dish_types': ['ужин'],
            'photos': ['http://example.com/photo1.jpg']
        }
    
    def test_valid_recipe_creation(self):
        """Тест: валидные данные для создания рецепта"""
        serializer = RecipeCreateSerializer(
            data=self.valid_data,
            context={'request': self}
        )
        
        self.assertTrue(serializer.is_valid())
        recipe = serializer.save()
        
        self.assertEqual(recipe.name, 'Паста Карбонара')
        self.assertEqual(recipe.author, self.user)
    
    def test_invalid_data_raises_error(self):
        """Тест: невалидные данные вызывают исключение"""
        invalid_data = self.valid_data.copy()
        invalid_data['cook_time'] = -5  # Негативное время
        
        serializer = RecipeCreateSerializer(
            data=invalid_data,
            context={'request': self.user}
        )
        
        self.assertFalse(serializer.is_valid())
        self.assertIn('cook_time', serializer.errors)
    
    def test_missing_required_field(self):
        """Тест: отсутствие обязательного поля вызывает ошибку"""
        invalid_data = self.valid_data.copy()
        del invalid_data['name']  # Удаляем обязательное поле
        
        serializer = RecipeCreateSerializer(
            data=invalid_data,
            context={'request': self.user}
        )
        
        self.assertFalse(serializer.is_valid())
        self.assertIn('name', serializer.errors)
    
    def test_serializer_returns_collection(self):
        """Тест: сериализатор возвращает коллекцию"""
        recipe = Recipe.objects.create(
            author=self.user,
            name='Test',
            cook_time=10,
            calories=100,
            cook_steps='Step 1\nStep 2',
            state='draft'
        )
        
        # Добавляем ингредиенты
        ingredient1 = Ingredient.objects.create(name='Tomato')
        ingredient2 = Ingredient.objects.create(name='Cheese')
        recipe.ingredients.add(ingredient1, ingredient2)
        
        serializer = RecipeInfSerializer(recipe, context={'request': None})
        
        # Проверяем, что ingredients - это коллекция
        self.assertIn('ingredients', serializer.data)
        self.assertIsInstance(serializer.data['ingredients'], list)
        self.assertEqual(len(serializer.data['ingredients']), 2)