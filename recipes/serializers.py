from rest_framework import serializers
from django.contrib.auth.models import User
from .models import (
    Recipe,
    Ingredient,
    Equipment,
    DishType,
    Photo,
    Comment,
    AdminComment
)


class RecipeCardSerializer(serializers.ModelSerializer):
    """Сериализатор для карточек рецептов"""
    photos = serializers.SerializerMethodField()
    like = serializers.SerializerMethodField()
    
    class Meta:
        model = Recipe
        fields = ['id', 'name', 'photos', 'cook_time', 'calories', 'like']
    
    def get_photos(self, obj):
        """Возвращает список URL всех фотографий рецепта"""
        return [photo.image_url for photo in obj.photos.all()]
    
    def get_like(self, obj):
        """Проверяет, лайкнул ли текущий пользователь этот рецепт"""
        request = self.context.get('request')
        if request and request.user.is_authenticated:
            return request.user.liked_recipes.filter(id=obj.id).exists()
        return False


class RecipeInfSerializer(serializers.ModelSerializer):
    """Для детальной страницы рецепта (полная информация)"""
    photos = serializers.SerializerMethodField()
    ingredients = serializers.SerializerMethodField()
    equipments = serializers.SerializerMethodField()
    dishtypes = serializers.SerializerMethodField()
    liked_by_count = serializers.IntegerField(source='liked_by.count', read_only=True)
    like = serializers.SerializerMethodField()
    is_my_recipe = serializers.SerializerMethodField()
    
    class Meta:
        model = Recipe
        fields = [
            'id', 'name', 'description', 'liked_by_count',
            'photos', 'cook_time', 'calories',
            'ingredients', 'equipments', 'cook_steps',
            'dishtypes', 'like', "is_my_recipe"
            
        ]
    
    def get_like(self, obj):
        request = self.context.get('request')
        if request and request.user.is_authenticated:
            return request.user.liked_recipes.filter(id=obj.id).exists()
        return False
    
    def get_is_my_recipe(self, obj):
        """Проверяет, является ли текущий пользователь автором рецепта"""
        request = self.context.get('request')
        if request and request.user.is_authenticated:
            # Сравниваем ID автора рецепта с ID текущего пользователя
            return obj.author.id == request.user.id

    
    def get_photos(self, obj):
        return [photo.image_url for photo in obj.photos.all()]
    
    def get_ingredients(self, obj):
        return [ingredient.name for ingredient in obj.ingredients.all()]
    
    def get_equipments(self, obj):
        return [equipment.name for equipment in obj.equipments.all()]
    
    def get_dishtypes(self, obj):
        return [dishtype.name for dishtype in obj.dishtypes.all()]


class RecipeCreateSerializer(serializers.ModelSerializer):
    """Сериализатор для создания рецепта"""
    ingredients = serializers.ListField(
        child=serializers.CharField(),
        write_only=True,
        required=False
    )
    equipments = serializers.ListField(
        child=serializers.CharField(),
        write_only=True,
        required=False
    )
    dishtypes = serializers.ListField(
        child=serializers.CharField(),
        write_only=True,
        required=False
    )
    photos = serializers.ListField(
        child=serializers.URLField(),
        write_only=True,
        required=False
    )
    
    class Meta:
        model = Recipe
        fields = [
            'name', 'description', 'cook_time', 'calories',
            'cook_steps', 'state', 'ingredients', 'equipments',
            'dishtypes', 'photos'
        ]
    
    def create(self, validated_data):
        # Извлекаем связанные данные
        ingredients_data = validated_data.pop('ingredients', [])
        equipments_data = validated_data.pop('equipments', [])
        dishtypes_data = validated_data.pop('dishtypes', [])
        photos_data = validated_data.pop('photos', [])
        
        # Создаем рецепт
        request = self.context.get('request')
        recipe = Recipe.objects.create(
            author=request.user,
            **validated_data
        )
        
        # Добавляем ингредиенты (создаем если не существуют)
        for ingredient_name in ingredients_data:
            ingredient, _ = Ingredient.objects.get_or_create(name=ingredient_name.lower())
            recipe.ingredients.add(ingredient)
        
        # Добавляем оборудование
        for equipments_name in equipments_data:
            equip, _ = Equipment.objects.get_or_create(name=equipments_name.lower())
            recipe.equipments.add(equip)
        
        # Добавляем типы блюд
        for dishtype_name in dishtypes_data:
            dishtype, _ = DishType.objects.get_or_create(
                name=dishtype_name.lower(),
                defaults={'slug': dishtype_name.lower().replace(' ', '-')}
            )
            recipe.dishtypes.add(dishtype)
        
        # Добавляем фото
        for photo_url in photos_data:
            Photo.objects.create(recipe=recipe, image_url=photo_url)
        
        return recipe


class RecipeUpdateSerializer(serializers.ModelSerializer):
    """Сериализатор для обновления рецепта"""
    ingredients = serializers.ListField(
        child=serializers.CharField(),
        write_only=True,
        required=False
    )
    equipments = serializers.ListField(
        child=serializers.CharField(),
        write_only=True,
        required=False
    )
    dishtypes = serializers.ListField(
        child=serializers.CharField(),
        write_only=True,
        required=False
    )
    photos = serializers.ListField(
        child=serializers.URLField(),
        write_only=True,
        required=False
    )
    
    class Meta:
        model = Recipe
        fields = [
            'name', 'description', 'cook_time', 'calories',
            'cook_steps', 'state', 'ingredients', 'equipments',
            'dishtypes', 'photos'
        ]
    
    def update(self, instance, validated_data):
        # Обновляем основные поля
        instance.name = validated_data.get('name', instance.name)
        instance.description = validated_data.get('description', instance.description)
        instance.cook_time = validated_data.get('cook_time', instance.cook_time)
        instance.calories = validated_data.get('calories', instance.calories)
        instance.cook_steps = validated_data.get('cook_steps', instance.cook_steps)
        instance.state = validated_data.get('state', instance.state)
    
        # Обновляем ингредиенты
        if 'ingredients' in validated_data:
            instance.ingredients.clear()
            for ingredient_name in validated_data['ingredients']:
                ingredient, _ = Ingredient.objects.get_or_create(name=ingredient_name.lower())
                instance.ingredients.add(ingredient)
        
        # Обновляем оборудование
        if 'equipments' in validated_data:
            instance.equipments.clear()
            for equipments_name in validated_data['equipments']:
                equip, _ = Equipment.objects.get_or_create(name=equipments_name.lower())
                instance.equipments.add(equip)
        
        # Обновляем типы блюд
        if 'dishtypes' in validated_data:
            instance.dishtypes.clear()
            for dishtype_name in validated_data['dishtypes']:
                dishtype, _ = DishType.objects.get_or_create(
                    name=dishtype_name.lower(),
                    defaults={'slug': dishtype_name.lower().replace(' ', '-')}
                )
                instance.dishtypes.add(dishtype)
        
        # Обновляем фото
        if 'photos' in validated_data:
            instance.photos.all().delete()  # Удаляем старые фото
            for photo_url in validated_data['photos']:
                Photo.objects.create(recipe=instance, image_url=photo_url)
        
        instance.save()
        return instance
