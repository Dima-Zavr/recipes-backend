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