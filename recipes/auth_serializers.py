from rest_framework import serializers
from django.contrib.auth import get_user_model, authenticate
from django.contrib.auth.password_validation import validate_password
from django.core.validators import EmailValidator
from .jwt_utils import generate_access_token, generate_refresh_token

User = get_user_model()

class RegisterSerializer(serializers.Serializer):
    firstname = serializers.CharField(max_length=150)
    lastname = serializers.CharField(max_length=150)
    email = serializers.EmailField(validators=[EmailValidator()])
    password = serializers.CharField(write_only=True, validators=[validate_password])
    
    def validate_email(self, value):
        """Проверка, существует ли пользователь с таким email"""
        if User.objects.filter(email=value).exists():
            raise serializers.ValidationError("Email уже используется")
        return value
    
    def create(self, validated_data):
        # Извлекаем данные
        firstname = validated_data.get('firstname')
        lastname = validated_data.get('lastname')
        email = validated_data.get('email')
        password = validated_data.get('password')
        
        # Создаем username из email (как обсуждали ранее)
        username = email
        
        # Создаем пользователя (create_user автоматически хэширует пароль)
        user = User.objects.create_user(
            username=username,
            email=email,
            password=password,
            first_name=firstname,
            last_name=lastname
        )
        
        # Генерируем токены
        access_token = generate_access_token(user.id)
        refresh_token = generate_refresh_token(user.id)
        
        # Сохраняем refresh token в базе данных
        user.refresh_token = refresh_token
        user.save()
        
        return {
            'user': user,
            'access_token': access_token,
            'refresh_token': refresh_token
        }


class LoginSerializer(serializers.Serializer):
    email = serializers.CharField()
    password = serializers.CharField(write_only=True)
    
    def validate(self, attrs):
        email = attrs.get('email')
        password = attrs.get('password')
        
        user = authenticate(username=email, password=password)
        
        if not user:
            raise serializers.ValidationError("Неверные учетные данные")
        
        if not user.is_active:
            raise serializers.ValidationError("Пользователь заблокирован")
        
        # Генерируем токены при входе
        access_token = generate_access_token(user.id)
        refresh_token = generate_refresh_token(user.id)
        
        # Сохраняем refresh token в БД
        user.refresh_token = refresh_token
        user.save()
        
        return {
            'user': user,
            'access_token': access_token,
            'refresh_token': refresh_token
        }


class UpdateTokenSerializer(serializers.Serializer):
    refresh_token = serializers.CharField()
    
    def validate(self, attrs):
        refresh_token = attrs.get('refresh_token')
        
        if not refresh_token:
            raise serializers.ValidationError("Refresh token отсутствует")
        
        return attrs


class UserDataSerializer(serializers.ModelSerializer):
    """Сериализатор для данных пользователя (без sensitive данных)"""
    created_recipes_count = serializers.SerializerMethodField()
    liked_recipes_count = serializers.SerializerMethodField()
    
    class Meta:
        model = User
        fields = [
            'id', 'email', 'first_name', 'last_name',
            'created_at', 'created_recipes_count', 'liked_recipes_count'
        ]
    
    def get_created_recipes_count(self, obj):
        """Количество рецептов, созданных пользователем"""
        return obj.recipes.count()  # related_name='recipes' из модели Recipe
    
    def get_liked_recipes_count(self, obj):
        """Количество рецептов, которые пользователь лайкнул"""
        return obj.liked_recipes.count()


class ChangeUserDataSerializer(serializers.Serializer):
    firstname = serializers.CharField(max_length=150, required=False)
    lastname = serializers.CharField(max_length=150, required=False)
    email = serializers.EmailField(validators=[EmailValidator()], required=False)
    
    def validate_email(self, value):
        """Проверяет, не занят ли email другим пользователем"""
        user = self.context.get('user')
        
        # Проверяем, существует ли пользователь с таким email
        if User.objects.filter(email=value).exclude(id=user.id).exists():
            raise serializers.ValidationError("Email уже используется")
        
        return value
    
    def validate(self, attrs):
        """Дополнительная валидация"""
        # Можно добавить проверки, если нужно
        return attrs
    
    def update(self, instance, validated_data):
        """Обновляет данные пользователя"""
        # Обновляем только те поля, которые были переданы
        if 'firstname' in validated_data:
            instance.first_name = validated_data['firstname']
        
        if 'lastname' in validated_data:
            instance.last_name = validated_data['lastname']
        
        if 'email' in validated_data:
            instance.email = validated_data['email']
            # Также обновляем username, если он равен email (как в вашей системе)
            if instance.username == instance.email:
                instance.username = validated_data['email']
        
        instance.save()
        return instance
    
class ChangePasswordSerializer(serializers.Serializer):
    old_password = serializers.CharField(write_only=True, required=True)
    new_password = serializers.CharField(write_only=True, required=True, validators=[validate_password])
    
    def validate_old_password(self, value):
        """Проверяет, правильный ли старый пароль"""
        user = self.context.get('user')
        if not user.check_password(value):
            raise serializers.ValidationError("Неверный пароль")
        return value
    
    def validate(self, attrs):
        """Дополнительная валидация"""
        # Можно добавить проверку, что новый пароль не совпадает со старым
        if attrs['old_password'] == attrs['new_password']:
            raise serializers.ValidationError(
                {"new_password": "Новый пароль должен отличаться от старого"}
            )
        return attrs
    
    def save(self, **kwargs):
        """Сохраняет новый пароль"""
        user = self.context.get('user')
        user.set_password(self.validated_data['new_password'])
        user.save()
        return user


