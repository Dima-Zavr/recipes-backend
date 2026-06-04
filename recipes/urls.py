from django.urls import path
from . import views

urlpatterns = [
    path('api/recipes/card_recipes/<str:type_recipes>/', views.card_recipes, name='card_recipes'),
]