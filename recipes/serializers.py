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


# =========================
# Recipe list serializer
# (для списка рецептов)
# =========================
class RecipeListSerializer(serializers.ModelSerializer):
    author = UserSerializer(read_only=True)
    photos = PhotoSerializer(many=True, read_only=True)
    dish_types = DishTypeSerializer(many=True, read_only=True)

    class Meta:
        model = Recipe
        fields = [
            'id',
            'name',
            'author',
            'cooking_time',
            'calories',
            'dish_types',
            'state',
            'photos',
            'created_at'
        ]


# =========================
# Recipe detail serializer
# (полная информация)
# =========================
class RecipeDetailSerializer(serializers.ModelSerializer):
    author = UserSerializer(read_only=True)
    ingredients = IngredientSerializer(many=True, read_only=True)
    equipments = EquipmentSerializer(many=True, read_only=True)
    dish_types = DishTypeSerializer(many=True, read_only=True)
    photos = PhotoSerializer(many=True, read_only=True)
    comments = CommentSerializer(many=True, read_only=True)
    admin_comments = AdminCommentSerializer(many=True, read_only=True)

    favorites_count = serializers.SerializerMethodField()

    class Meta:
        model = Recipe
        fields = [
            'id',
            'author',
            'name',
            'cooking_time',
            'calories',
            'dish_types',
            'state',
            'cooking_steps',
            'ingredients',
            'equipments',
            'photos',
            'comments',
            'admin_comments',
            'favorites_count',
            'created_at',
            'updated_at'
        ]

    def get_favorites_count(self, obj):
        return obj.favorite_by.count()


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
            'cooking_time',
            'calories',
            'dish_types',
            'state',
            'cooking_steps',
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