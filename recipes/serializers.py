from rest_framework import serializers
from django.contrib.auth.models import User
from django.db import transaction
from .storage import delete_image, get_image_url, upload_image
from .models import (
    Recipe,
    Ingredient,
    Equipment,
    DishType,
    Photo,
    Comment,
    AdminComment
)
from .middleware import RecipeFormDataMixin, PhotoUploadField, build_photo_key


"""Сериализатор для карточек рецептов"""
class RecipeCardSerializer(serializers.ModelSerializer):
    
    photos = serializers.SerializerMethodField()
    like = serializers.SerializerMethodField()
    
    class Meta:
        model = Recipe
        fields = ['id', 'name', 'photos', 'cook_time', 'calories', 'like']
    
    def get_photos(self, obj):
        """Возвращает список URL всех фотографий рецепта"""
        return [get_image_url(photo.image_key) for photo in obj.photos.all()]
    
    def get_like(self, obj):
        """Проверяет, лайкнул ли текущий пользователь этот рецепт"""
        request = self.context.get('request')
        if request and request.user.is_authenticated:
            return request.user.liked_recipes.filter(id=obj.id).exists()
        return False

"""Для детальной страницы рецепта (полная информация)"""
class RecipeInfSerializer(serializers.ModelSerializer):
    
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
        return [get_image_url(photo.image_key) for photo in obj.photos.all()]
    
    def get_ingredients(self, obj):
        return [ingredient.name for ingredient in obj.ingredients.all()]
    
    def get_equipments(self, obj):
        return [equipment.name for equipment in obj.equipments.all()]
    
    def get_dishtypes(self, obj):
        return [dishtype.name for dishtype in obj.dishtypes.all()]

"""Сериализатор для создания рецепта"""
class RecipeCreateSerializer(RecipeFormDataMixin, serializers.ModelSerializer):
    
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
        child=PhotoUploadField(),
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
        uploaded_keys = []
        try:
            with transaction.atomic():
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
                
                # Загружаем фото в хранилище и сохраняем ключи в БД
                for prepared_image in photos_data:
                    key = build_photo_key(recipe.id, prepared_image.extension)
                    upload_image(
                        key,
                        prepared_image.content,
                        prepared_image.content_type,
                    )
                    uploaded_keys.append(key)
                    Photo.objects.create(recipe=recipe, image_key=key)
        except Exception:
            for key in uploaded_keys:
                delete_image(key)
            raise
        
        return recipe

"""Сериализатор для обновления рецепта"""
class RecipeUpdateSerializer(RecipeFormDataMixin, serializers.ModelSerializer):
    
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
        child=PhotoUploadField(),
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
        photos_provided = 'photos' in validated_data
        photos_data = validated_data.pop('photos', [])
        uploaded_keys = []

        try:
            # Сначала загружаем новые фото, чтобы при ошибке не потерять старые
            if photos_provided:
                for prepared_image in photos_data:
                    key = build_photo_key(instance.id, prepared_image.extension)
                    upload_image(
                        key,
                        prepared_image.content,
                        prepared_image.content_type,
                    )
                    uploaded_keys.append(key)

            with transaction.atomic():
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
                
                # Обновляем фото: старые удалятся из хранилища после коммита
                if photos_provided:
                    instance.photos.all().delete()
                    for key in uploaded_keys:
                        Photo.objects.create(recipe=instance, image_key=key)
                
                instance.save()
        except Exception:
            for key in uploaded_keys:
                delete_image(key)
            raise

        return instance


"""Сериализатор для получения комментариев рецепта"""
class CommentSerializer(serializers.ModelSerializer):

    user = serializers.SerializerMethodField()

    class Meta:
        model = Comment
        fields = ['user', 'rating', 'content']

    def get_user(self, obj):
        return {
            'firstname': obj.user.first_name,
            'lastname': obj.user.last_name,
        }


"""Сериализатор для создания комментария"""
class CommentCreateSerializer(serializers.ModelSerializer):

    rating = serializers.IntegerField(min_value=1, max_value=5)
    content = serializers.CharField()

    class Meta:
        model = Comment
        fields = ['rating', 'content']
