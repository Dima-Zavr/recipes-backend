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


# =========================
# User
# =========================
class UserSerializer(serializers.ModelSerializer):
    class Meta:
        model = User
        fields = ['id', 'username', 'email']


# =========================
# Ingredient
# =========================
class IngredientSerializer(serializers.ModelSerializer):
    class Meta:
        model = Ingredient
        fields = ['id', 'name']


# =========================
# Equipment
# =========================
class EquipmentSerializer(serializers.ModelSerializer):
    class Meta:
        model = Equipment
        fields = ['id', 'name']

# =========================
# DishType
# =========================
class DishTypeSerializer(serializers.ModelSerializer):
    class Meta:
        model = DishType
        fields = ['id', 'name']


# =========================
# Photo
# =========================
class PhotoSerializer(serializers.ModelSerializer):
    class Meta:
        model = Photo
        fields = ['id', 'image_url']


# =========================
# Comment
# =========================
class CommentSerializer(serializers.ModelSerializer):
    user = UserSerializer(read_only=True)

    class Meta:
        model = Comment
        fields = [
            'id',
            'user',
            'rating',
            'content',
            'created_at'
        ]


# =========================
# Admin Comment
# =========================
class AdminCommentSerializer(serializers.ModelSerializer):
    admin = UserSerializer(read_only=True)

    class Meta:
        model = AdminComment
        fields = [
            'id',
            'admin',
            'content',
            'created_at'
        ]


# ===============================================
# Recipe card serializer (для карточек рецептов)
# ===============================================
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


# ==================================================
# Recipe information serializer (полная информация)
# ==================================================
class RecipeInfSerializer(serializers.ModelSerializer):
    """Для детальной страницы рецепта (полная информация)"""
    photos = serializers.SerializerMethodField()
    ingredients = serializers.SerializerMethodField()
    equipments = serializers.SerializerMethodField()
    dishtypes = serializers.SerializerMethodField()
    liked_by_count = serializers.IntegerField(source='liked_by.count', read_only=True)
    is_liked = serializers.SerializerMethodField()
    is_my_recipe = serializers.SerializerMethodField()
    cook_steps = serializers.SerializerMethodField()
    
    class Meta:
        model = Recipe
        fields = [
            'id', 'name', 'description', 'liked_by_count',
            'photos', 'cook_time', 'calories',
            'ingredients', 'equipments', 'cook_steps',
            'dishtypes', 'is_liked', "is_my_recipe"
            
        ]
    
    def get_is_liked(self, obj):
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
    
    def get_cook_steps(self, obj):
        """Преобразует строку с разделителем \n в массив шагов"""
        if obj.cook_steps:
            # Разделяем по \n и удаляем пустые строки
            steps = [step.strip() for step in obj.cook_steps.split('\n') if step.strip()]
            return steps
        return []


# =========================
# Recipe create/update
# =========================
class RecipeCreateUpdateSerializer(serializers.ModelSerializer):
    ingredients = serializers.PrimaryKeyRelatedField(
        queryset=Ingredient.objects.all(),
        many=True
    )

    equipments = serializers.PrimaryKeyRelatedField(
        queryset=Equipment.objects.all(),
        many=True,
        required=False
    )

    dish_types = serializers.PrimaryKeyRelatedField(
        queryset=DishType.objects.all(),
        many=True,
        required=False
    )

    class Meta:
        model = Recipe
        fields = [
            'name',
            'cook_time',
            'calories',
            'dish_types',
            'state',
            'cook_steps',
            'ingredients',
            'equipments'
        ]

    def create(self, validated_data):
        ingredients = validated_data.pop('ingredients')
        equipments = validated_data.pop('equipments', [])
        dish_types = validated_data.pop('dish_types', [])

        recipe = Recipe.objects.create(**validated_data)

        recipe.ingredients.set(ingredients)
        recipe.equipments.set(equipments)
        recipe.dish_types.set(dish_types)

        return recipe

    def update(self, instance, validated_data):
        ingredients = validated_data.pop('ingredients', None)
        equipments = validated_data.pop('equipments', None)
        dish_types = validated_data.pop('dish_types', None)

        for attr, value in validated_data.items():
            setattr(instance, attr, value)

        instance.save()

        if ingredients is not None:
            instance.ingredients.set(ingredients)

        if equipments is not None:
            instance.equipment.set(equipments)

        if dish_types is not None:
            instance.dish_types.set(dish_types)

        return instance