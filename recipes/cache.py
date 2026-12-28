from django.core.cache import cache

# Версия кэша списков рецептов
CARD_RECIPES_CACHE_VERSION_KEY = 'card_recipes_cache_version'

# Префикс версий кэша детальных страниц
INF_RECIPE_CACHE_VERSION_PREFIX = 'inf_recipe_cache_version_'


def get_card_recipes_cache_version():
    """Получение текущей версии кэша списков рецептов"""
    return cache.get(CARD_RECIPES_CACHE_VERSION_KEY, 1)


def increment_card_recipes_cache_version():
    """Увеличение версии кэша списков рецептов"""
    added = cache.add(CARD_RECIPES_CACHE_VERSION_KEY, 2, timeout=None)

    if not added:
        cache.incr(CARD_RECIPES_CACHE_VERSION_KEY)


def get_inf_recipe_cache_version(recipe_id):
    """Получение версии кэша конкретного рецепта"""
    cache_key = f'{INF_RECIPE_CACHE_VERSION_PREFIX}{recipe_id}'
    return cache.get(cache_key, 1)


def increment_inf_recipe_cache_version(recipe_id):
    """Увеличение версии кэша конкретного рецепта"""
    cache_key = f'{INF_RECIPE_CACHE_VERSION_PREFIX}{recipe_id}'

    added = cache.add(cache_key, 2, timeout=None)

    if not added:
        cache.incr(cache_key)