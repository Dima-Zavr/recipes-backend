from django.contrib import admin
from .models import (
    User,
    Recipe,
    Ingredient,
    Equipment,
    DishType,
    Photo,
    Comment,
    AdminComment
)

@admin.register(Recipe)
class RecipeAdmin(admin.ModelAdmin):
    filter_horizontal = ('ingredients', 'equipments', 'dishtypes')

admin.site.register(User)
admin.site.register(Ingredient)
admin.site.register(Equipment)
admin.site.register(DishType)
admin.site.register(Photo)
admin.site.register(Comment)
admin.site.register(AdminComment)


