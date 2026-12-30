from rest_framework import status
from rest_framework.decorators import api_view, permission_classes
from rest_framework.permissions import AllowAny, IsAuthenticated
from rest_framework.response import Response
from rest_framework.pagination import PageNumberPagination
from django.db.models import Min, Max, Q
from django.core.cache import cache
from django.shortcuts import get_object_or_404
from .models import Recipe, User, DishType, Comment
from .serializers import (
    RecipeCardSerializer,
    RecipeInfSerializer,
    RecipeCreateSerializer,
    RecipeUpdateSerializer,
    CommentSerializer,
    CommentCreateSerializer,
)
from .middleware import normalize_recipe_form_data
from django.contrib.auth import get_user_model
from .auth_serializers import RegisterSerializer, LoginSerializer, UpdateTokenSerializer, UserDataSerializer, ChangeUserDataSerializer, ChangePasswordSerializer
from .jwt_utils import verify_refresh_token, generate_access_token, generate_refresh_token
from .cache import get_card_recipes_cache_version, increment_card_recipes_cache_version, get_inf_recipe_cache_version, increment_inf_recipe_cache_version

User = get_user_model()


class CustomPagination(PageNumberPagination):
    """Кастомная пагинация"""
    page_size = 10
    page_size_query_param = 'limit'
    max_page_size = 100


def get_filter_data(filters_for_calc):
    """Получение данных для фильтров с кэшированием"""
    # Создаем ключ кэша на основе фильтров
    cache_key = f"filter_data_{hash(str(filters_for_calc))}"
    
    # Пытаемся получить данные из кэша
    cached_data = cache.get(cache_key)
    if cached_data:
        return cached_data
    
    # Если нет в кэше, вычисляем
    aggregated_data = Recipe.objects.filter(filters_for_calc).aggregate(
        times_min=Min('cook_time'),
        times_max=Max('cook_time'),
        cals_min=Min('calories'),
        cals_max=Max('calories')
    )
    
    # Получаем все типы блюд из модели DishType (все доступные типы)
    # Преобразуем в список названий
    all_dish_types = list(DishType.objects.values_list('name', flat=True).order_by('name'))
    
    filter_data = {
        "times_min": aggregated_data['times_min'] if aggregated_data['times_min'] is not None else 0,
        "times_max": aggregated_data['times_max'] if aggregated_data['times_max'] is not None else 0,
        "cals_min": aggregated_data['cals_min'] if aggregated_data['cals_min'] is not None else 0,
        "cals_max": aggregated_data['cals_max'] if aggregated_data['cals_max'] is not None else 0,
        "types": all_dish_types  # Все типы из модели DishType
    }
    
    # Сохраняем в кэш на 5 минут (300 секунд)
    cache.set(cache_key, filter_data, 300)
    
    return filter_data

@api_view(['GET'])
@permission_classes([AllowAny])
def card_recipes(request, type_recipes):
    try:

        # Получаем параметры запроса
        query_params = request.GET.urlencode()

        # Получаем текущую версию кэша
        cache_version = get_card_recipes_cache_version()

        # Формируем ключ с учётом версии
        cache_key = (
            f'card_recipes_v{cache_version}_'
            f'{type_recipes}_{hash(query_params)}'
        )

        # Проверяем кэш только для неавторизованных пользователей
        if not request.user.is_authenticated:
            cached_response = cache.get(cache_key)

            if cached_response is not None:
                return Response(cached_response, status=status.HTTP_200_OK)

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

        # Создание фильтра для основного запроса (с учетом фильтров пользователя)
        main_filters = Q()

        # Поиск по имени
        if search:
            main_filters &= Q(name__icontains=search)

        # Фильтр по времени приготовления
        if times_min or times_max:
            time_filter = {}
            if times_min:
                time_filter['cook_time__gte'] = int(times_min)
            if times_max:
                time_filter['cook_time__lte'] = int(times_max)
            main_filters &= Q(**time_filter)

        # Фильтр по калориям
        if cals_min or cals_max:
            cal_filter = {}
            if cals_min:
                cal_filter['calories__gte'] = int(cals_min)
            if cals_max:
                cal_filter['calories__lte'] = int(cals_max)
            main_filters &= Q(**cal_filter)

        # Фильтр по типам блюд
        if types and len(types) > 0:
            main_filters &= Q(dishtypes__name__in=types)

        # Дополнительные фильтры в зависимости от типа рецептов
        if type_recipes == "myRecipes":
            if not request.user.is_authenticated:
                return Response(
                    {"message": "Вы не авторизованы"},
                    status=status.HTTP_401_UNAUTHORIZED
                )
            main_filters &= Q(author=request.user)

        elif type_recipes == "likeRecipes":
            if not request.user.is_authenticated:
                return Response(
                    {"message": "Вы не авторизованы"},
                    status=status.HTTP_401_UNAUTHORIZED
                )
            liked_recipes = request.user.liked_recipes.all()
            main_filters &= Q(id__in=liked_recipes)

        # ========== РАСЧЕТ ФИЛЬТРОВ ==========
        # Создаем фильтр для расчета доступных значений фильтров
        # БЕЗ учета временных и калорийных фильтров, НО с учетом поиска и типов
        filters_for_calc = Q()
        
        # Учитываем поиск
        if search:
            filters_for_calc &= Q(name__icontains=search)
        
        # Учитываем выбранные типы блюд (если есть)
        if types and len(types) > 0:
            filters_for_calc &= Q(dishtypes__name__in=types)
        
        # Учитываем тип рецептов (myRecipes/likeRecipes)
        if type_recipes == "myRecipes" and request.user.is_authenticated:
            filters_for_calc &= Q(author=request.user)
        elif type_recipes == "likeRecipes" and request.user.is_authenticated:
            liked_recipes = request.user.liked_recipes.all()
            filters_for_calc &= Q(id__in=liked_recipes)
        
        # Получаем данные для фильтров (мин/макс значения из отфильтрованных рецептов)
        # И все типы блюд из модели DishType
        filter_data = get_filter_data(filters_for_calc)
        
        # ========== ОСНОВНОЙ ЗАПРОС С ПАГИНАЦИЕЙ ==========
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
        recipes = Recipe.objects.filter(main_filters)
        
        # Применяем сортировку
        if order_by:
            recipes = recipes.order_by(*order_by)
        
        # Получаем общее количество до пагинации
        total_recipes = recipes.count()
        
        # Применяем пагинацию
        recipes = recipes[skip:skip + limit]
        
        # Сериализуем рецепты
        serializer = RecipeCardSerializer(recipes, many=True, context={'request': request})
        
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
                "totalPages": (total_recipes + limit - 1) // limit,
                "currentPage": page,
                "filters": filter_data,
                "sort": sort_options
            }
        }


        # Сохраняем в кэш только для неавторизованных
        if not request.user.is_authenticated:
            cache.set(cache_key, response_data, 300)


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
        # Получаем текущую версию кэша рецепта
        cache_version = get_inf_recipe_cache_version(recipe_id)

        # Формируем ключ кэша
        cache_key = f'inf_recipe_{recipe_id}_v{cache_version}'

        # Проверяем наличие данных в кэше
        cached_data = cache.get(cache_key)

        if cached_data is not None:
            return Response(cached_data, status=status.HTTP_200_OK)

        # Получаем рецепт
        recipe = get_object_or_404(Recipe, id=recipe_id)
        serializer = RecipeInfSerializer(recipe, context={'request': request})

        # Сохраняем результат в кэш на 15 минут
        cache.set(cache_key, serializer.data, 900)

        return Response(serializer.data, status=status.HTTP_200_OK)
    except Exception as error:
        return Response(
            {"message": str(error)},
            status=status.HTTP_404_NOT_FOUND
        )


@api_view(['POST'])
@permission_classes([IsAuthenticated])
def like_recipe(request, recipe_id):
    """Добавление или удаление рецепта в избранное (лайк)"""
    try:
        user = request.user
        recipe = get_object_or_404(Recipe, id=recipe_id)
        
        # Проверяем, есть ли рецепт уже в избранном
        if user.liked_recipes.filter(id=recipe_id).exists():
            # Если рецепт уже в избранном, удаляем его
            user.liked_recipes.remove(recipe)
            is_liked = False
            message = "Рецепт удалён из избранного"
        else:
            # Если рецепта нет в избранном, добавляем его
            user.liked_recipes.add(recipe)
            is_liked = True
            message = "Рецепт добавлен в избранное"
        
        # Обновляем версию кэша конкретного рецепта
        increment_inf_recipe_cache_version(recipe_id)

        return Response({
            "message": message,
            "is_liked": is_liked,
            "likes_count": recipe.liked_by.count()
        }, status=status.HTTP_200_OK)
        
    except Recipe.DoesNotExist:
        return Response(
            {"message": "Рецепт не найден"},
            status=status.HTTP_404_NOT_FOUND
        )
    except Exception as error:
        return Response(
            {"message": str(error)},
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )


@api_view(['POST'])
@permission_classes([IsAuthenticated])
def create_recipe(request):
    """Создание нового рецепта"""
    try:
        serializer = RecipeCreateSerializer(
            data=normalize_recipe_form_data(request.data),
            context={'request': request}
        )
        
        if serializer.is_valid():
            recipe = serializer.save()
            
            # Обновляем версию кэша списков рецептов
            increment_card_recipes_cache_version()

            return Response({
                "message": "Рецепт успешно создан",
                "recipe_id": recipe.id,
                "recipe": {
                    "id": recipe.id,
                    "name": recipe.name,
                    "state": recipe.state
                }
            }, status=status.HTTP_201_CREATED)
        
        # Возвращаем первую ошибку
        first_error = next(iter(serializer.errors.values()))[0]
        return Response(
            {"message": first_error},
            status=status.HTTP_400_BAD_REQUEST
        )
        
    except Exception as error:
        return Response(
            {"message": str(error)},
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )


@api_view(['PUT', 'PATCH'])
@permission_classes([IsAuthenticated])
def update_recipe(request, recipe_id):
    """Обновление рецепта"""
    try:
        # Проверяем существование рецепта
        try:
            recipe = Recipe.objects.get(id=recipe_id)
        except Recipe.DoesNotExist:
            return Response(
                {"message": "Рецепт не найден"},
                status=status.HTTP_404_NOT_FOUND
            )
        
        # Проверяем права доступа (только автор может редактировать)
        if recipe.author != request.user:
            return Response(
                {"message": "У вас нет прав на редактирование этого рецепта"},
                status=status.HTTP_403_FORBIDDEN
            )
        
        # Частичное или полное обновление
        partial = request.method == 'PATCH'
        serializer = RecipeUpdateSerializer(
            recipe,
            data=normalize_recipe_form_data(request.data),
            partial=partial,
            context={'request': request}
        )
        
        if serializer.is_valid():
            updated_recipe = serializer.save()

            # Обновляем версию кэша списков рецептов
            increment_card_recipes_cache_version()

            # Обновляем версию кэша конкретного рецепта
            increment_inf_recipe_cache_version(updated_recipe.id)

            return Response({
                "message": "Рецепт успешно обновлен",
                "recipe_id": updated_recipe.id,
                "recipe": {
                    "id": updated_recipe.id,
                    "name": updated_recipe.name,
                    "state": updated_recipe.state
                }
            }, status=status.HTTP_200_OK)
        
        # Возвращаем первую ошибку
        first_error = next(iter(serializer.errors.values()))[0]
        return Response(
            {"message": first_error},
            status=status.HTTP_400_BAD_REQUEST
        )
        
    except Exception as error:
        return Response(
            {"message": str(error)},
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )


@api_view(['DELETE'])
@permission_classes([IsAuthenticated])
def delete_recipe(request, recipe_id):
    """Удаление рецепта (или изменение статуса на archived)"""
    try:
        # Проверяем существование рецепта
        try:
            recipe = Recipe.objects.get(id=recipe_id)
        except Recipe.DoesNotExist:
            return Response(
                {"message": "Рецепт не найден"},
                status=status.HTTP_404_NOT_FOUND
            )
        
        # Проверяем права доступа (только автор может удалить)
        if recipe.author != request.user:
            return Response(
                {"message": "У вас нет прав на удаление этого рецепта"},
                status=status.HTTP_403_FORBIDDEN
            )
        
        # Меняем статус на archived
        recipe.state = 'archived'
        recipe.save()

        # Обновляем версии кэша
        increment_card_recipes_cache_version()
        increment_inf_recipe_cache_version(recipe.id)
        
        return Response(
            {"message": "Рецепт успешно удален"},
            status=status.HTTP_200_OK
        )
        
    except Exception as error:
        return Response(
            {"message": str(error)},
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )


@api_view(['GET'])
@permission_classes([AllowAny])
def comments_list(request, recipe_id):
    """Получение всех комментариев рецепта"""
    try:
        recipe = get_object_or_404(Recipe, id=recipe_id)

        comments = recipe.comments.select_related('user').order_by('-created_at')
        serializer = CommentSerializer(comments, many=True)
        return Response(serializer.data, status=status.HTTP_200_OK)

    except Recipe.DoesNotExist:
        return Response(
            {"message": "Рецепт не найден"},
            status=status.HTTP_404_NOT_FOUND
        )
    except Exception as error:
        return Response(
            {"message": str(error)},
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )


@api_view(['POST'])
@permission_classes([IsAuthenticated])
def add_comment(request, recipe_id):
    """Создание нового комментария к рецепту"""
    try:
        recipe = get_object_or_404(Recipe, id=recipe_id)

        serializer = CommentCreateSerializer(data=request.data)

        if serializer.is_valid():
            Comment.objects.create(
                recipe=recipe,
                user=request.user,
                **serializer.validated_data
            )
            return Response(
                {"message": "Комментарий успешно создан"},
                status=status.HTTP_201_CREATED
            )

        first_error = next(iter(serializer.errors.values()))[0]
        return Response(
            {"message": first_error},
            status=status.HTTP_400_BAD_REQUEST
        )

    except Recipe.DoesNotExist:
        return Response(
            {"message": "Рецепт не найден"},
            status=status.HTTP_404_NOT_FOUND
        )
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
    return Response({"message": str(serializer.errors)}, status=status.HTTP_400_BAD_REQUEST)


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
                {"message": "Refresh token истёк или недействителен"},
                status=status.HTTP_401_UNAUTHORIZED
            )
        
        # Поиск пользователя по id из токена
        try:
            user = User.objects.get(id=payload['id'])
        except User.DoesNotExist:
            return Response(
                {"message": "Refresh token истёк или недействителен"},
                status=status.HTTP_401_UNAUTHORIZED
            )
        
        # Проверяем, совпадает ли refresh token с сохраненным в БД
        if user.refresh_token != refresh_token:
            return Response(
                {"message": "Refresh token истёк или недействителен"},
                status=status.HTTP_401_UNAUTHORIZED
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


