from rest_framework import status
from rest_framework.decorators import api_view, permission_classes
from rest_framework.permissions import AllowAny, IsAuthenticated, IsAuthenticatedOrReadOnly
from rest_framework.response import Response
from rest_framework.pagination import PageNumberPagination
from django.views.decorators.csrf import csrf_exempt
from django.db.models import Q
from django.shortcuts import get_object_or_404
from .models import Recipe, User, DishType
from .serializers import RecipeCardSerializer, RecipeInfSerializer
from django.contrib.auth import get_user_model
from .auth_serializers import RegisterSerializer, LoginSerializer, UpdateTokenSerializer, UserDataSerializer, ChangeUserDataSerializer, ChangePasswordSerializer
from .jwt_utils import verify_refresh_token, generate_access_token, generate_refresh_token

User = get_user_model()


class CustomPagination(PageNumberPagination):
    """Кастомная пагинация"""
    page_size = 10
    page_size_query_param = 'limit'
    max_page_size = 100

@api_view(['GET'])
@permission_classes([AllowAny])
def card_recipes(request, type_recipes):
    """Эндпоинт для получения карточек рецептов"""
    try:
        # Получаем параметры из query string
        search = request.query_params.get('search', '')
        times_min = request.query_params.get('times[min]')
        times_max = request.query_params.get('times[max]')
        cals_min = request.query_params.get('cals[min]')
        cals_max = request.query_params.get('cals[max]')
        types = request.query_params.getlist('types[]') or request.query_params.getlist('types')
        sort = request.query_params.get('sort', '')
        page = int(request.query_params.get('page', 1))
        limit = int(request.query_params.get('limit', 10))

        # Проверка на корректность параметров
        if page < 1 or limit < 1:
            return Response(
                {"message": "Некорректные параметры пагинации"},
                status=status.HTTP_400_BAD_REQUEST
            )

        # Вычисление количества рецептов для пропуска
        skip = (page - 1) * limit

        # Создание фильтра
        filters = Q()

        # Поиск по имени
        if search:
            filters &= Q(name__icontains=search)

        # Фильтр по времени приготовления
        if times_min or times_max:
            time_filter = {}
            if times_min:
                time_filter['cook_time__gte'] = int(times_min)
            if times_max:
                time_filter['cook_time__lte'] = int(times_max)
            filters &= Q(**time_filter)

        # Фильтр по калориям
        if cals_min or cals_max:
            cal_filter = {}
            if cals_min:
                cal_filter['calories__gte'] = int(cals_min)
            if cals_max:
                cal_filter['calories__lte'] = int(cals_max)
            filters &= Q(**cal_filter)

        # Фильтр по типам блюд
        if types and len(types) > 0:
            filters &= Q(dish_types__slug__in=types)

        # Дополнительные фильтры в зависимости от типа рецептов
        if type_recipes == "myRecipes":
            # Рецепты текущего пользователя
            if not request.user.is_authenticated:
                return Response(
                    {"message": "Вы не авторизованы"},
                    status=status.HTTP_401_UNAUTHORIZED
                )
            filters &= Q(author=request.user)

        elif type_recipes == "likeRecipes":
            # Рецепты, которые пользователь добавил в избранное
            if not request.user.is_authenticated:
                return Response(
                    {"message": "Вы не авторизованы"},
                    status=status.HTTP_401_UNAUTHORIZED
                )
            # Получаем рецепты, которые пользователь лайкнул
            liked_recipes = request.user.liked_recipes.all()
            filters &= Q(id__in=liked_recipes)

        # Создание сортировки
        order_by = []
        if sort == "asc_cook_time":
            order_by.append('cook_time')
        elif sort == "desc_cook_time":
            order_by.append('-cook_time')
        elif sort == "asc_calories":
            order_by.append('calories')
        elif sort == "desc_calories":
            order_by.append('-calories')
        else:
            order_by.append('-created_at')  # По умолчанию: новые сначала

        # Запрос рецептов из базы данных с пагинацией
        recipes = Recipe.objects.filter(filters)
        
        # Применяем сортировку
        if order_by:
            recipes = recipes.order_by(*order_by)
        
        # Получаем общее количество до пагинации
        total_recipes = recipes.count()
        
        # Применяем пагинацию
        recipes = recipes[skip:skip + limit]
        
        # Сериализуем рецепты с контекстом для получения лайков
        serializer = RecipeCardSerializer(recipes, many=True, context={'request': request})
        
        # Формирование данных для фильтров (опционально)
        filter_data = {}
        # Здесь можно добавить логику для получения доступных фильтров
        # Например, список всех типов блюд
        dish_types = DishType.objects.all().values('name')
        filter_data['types'] = list(dish_types)
        
        # Доступные опции сортировки
        sort_options = [
            {"value": "default", "label": "По умолчанию"},
            {"value": "asc_cook_time", "label": "По возрастанию времени приготовления"},
            {"value": "desc_cook_time", "label": "По убыванию времени приготовления"},
            {"value": "asc_calories", "label": "По возрастанию калорий"},
            {"value": "desc_calories", "label": "По убыванию калорий"}
        ]
        
        # Формирование ответа
        response_data = {
            "recipes": serializer.data,
            "meta": {
                "totalRecipes": total_recipes,
                "totalPages": (total_recipes + limit - 1) // limit,  # ceil division
                "currentPage": page,
                "filters": filter_data,
                "sort": sort_options
            }
        }
        
        return Response(response_data, status=status.HTTP_200_OK)
        
    except Exception as error:
        return Response(
            {"message": str(error)},
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )


@api_view(['GET'])
@permission_classes([AllowAny])
def inf_recipe(request, recipe_id):
    try:
        recipe = get_object_or_404(Recipe, id=recipe_id)
        serializer = RecipeInfSerializer(recipe, context={'request': request})

        return Response(serializer.data, status=status.HTTP_200_OK)
    except Exception as error:
        return Response(
            {"message": str(error)},
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )


@api_view(['POST'])
@permission_classes([AllowAny])
def register(request):
    """Регистрация нового пользователя"""
    serializer = RegisterSerializer(data=request.data)
    if serializer.is_valid():
        result = serializer.save()
        return Response({
            'accessToken': result['access_token'],
            'refreshToken': result['refresh_token']
        }, status=status.HTTP_200_OK)
    return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)


@api_view(['POST'])
@permission_classes([AllowAny])
def login(request):
    """Вход пользователя"""
    serializer = LoginSerializer(data=request.data)
    if serializer.is_valid():
        result = serializer.validated_data
        return Response({
            'message': 'Успешный вход',
            'user': {
                'email': result['user'].email
            },
            'access_token': result['access_token'],
            'refresh_token': result['refresh_token']
        }, status=status.HTTP_200_OK)
    return Response(serializer.errors, status=status.HTTP_401_UNAUTHORIZED)


@api_view(['POST'])
@permission_classes([AllowAny])
def update_token(request):
    """Обновление access и refresh токенов"""
    try:
        serializer = UpdateTokenSerializer(data=request.data)
        if not serializer.is_valid():
            return Response(
                {"message": "Refresh token отсутствует"},
                status=status.HTTP_401_UNAUTHORIZED
            )
        
        refresh_token = serializer.validated_data['refresh_token']
        
        # Верификация refresh token
        payload = verify_refresh_token(refresh_token)
        if not payload:
            return Response(
                {"message": "Недействительный refresh token"},
                status=status.HTTP_403_FORBIDDEN
            )
        
        # Поиск пользователя по id из токена
        try:
            user = User.objects.get(id=payload['id'])
        except User.DoesNotExist:
            return Response(
                {"message": "Недействительный refresh token"},
                status=status.HTTP_403_FORBIDDEN
            )
        
        # Проверяем, совпадает ли refresh token с сохраненным в БД
        if user.refresh_token != refresh_token:
            return Response(
                {"message": "Недействительный refresh token"},
                status=status.HTTP_403_FORBIDDEN
            )
        
        # Генерация нового access token
        access_token = generate_access_token(user.id)
        
        # Генерация нового refresh token
        new_refresh_token = generate_refresh_token(user.id)
        
        # Сохранение нового refresh token в базе данных
        user.refresh_token = new_refresh_token
        user.save()
        
        # Возвращаем новые токены
        return Response({
            'access_token': access_token,
            'refresh_token': new_refresh_token
        }, status=status.HTTP_200_OK)
        
    except Exception as error:
        return Response(
            {"message": f"Ошибка сервера: {str(error)}"},
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )

@api_view(['GET'])
@permission_classes([IsAuthenticated])
def get_user_data(request):
    """Получение данных текущего пользователя"""
    try:
        user = request.user
        
        # Сериализуем данные пользователя
        serializer = UserDataSerializer(user)
        
        return Response(serializer.data, status=status.HTTP_200_OK)
        
    except Exception as err:
        return Response(
            {'message': str(err)},
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )


@api_view(['POST'])
@permission_classes([IsAuthenticated])
def change_user_data(request):
    """Изменение данных профиля пользователя"""
    try:
        user = request.user
        
        # Создаем сериализатор с данными из запроса
        serializer = ChangeUserDataSerializer(
            data=request.data,
            context={'user': user}
        )
        
        if serializer.is_valid():
            # Обновляем данные пользователя
            serializer.update(user, serializer.validated_data)
            
            return Response(
                {"message": "Данные изменены"},
                status=status.HTTP_200_OK
            )
        
        first_error = next(iter(serializer.errors.values()))[0]
        return Response(
            {"message": first_error},
            status=status.HTTP_400_BAD_REQUEST
        )
        
    except Exception as err:
        return Response(
            {"message": str(err)},
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )


@api_view(['POST'])
@permission_classes([IsAuthenticated])
def change_password(request):
    """Изменение пароля пользователя"""
    try:
        user = request.user
        
        serializer = ChangePasswordSerializer(
            data=request.data,
            context={'user': user}
        )
        
        if serializer.is_valid():
            # Сохраняем новый пароль
            serializer.save()
            
            return Response(
                {"message": "Пароль изменен"},
                status=status.HTTP_200_OK
            )
        
        # Возвращаем первую ошибку валидации
        first_error = next(iter(serializer.errors.values()))[0]
        return Response(
            {"message": first_error},
            status=status.HTTP_400_BAD_REQUEST
        )
        
    except Exception as err:
        return Response(
            {"message": str(err)},
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )