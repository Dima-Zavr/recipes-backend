from django.urls import path
from . import views

urlpatterns = [
    path('auth/register/', views.register, name='register'),
    path('auth/login/', views.login, name='login'),
    path('auth/update_token/', views.update_token, name='update_token'),
    path('recipes/card_recipes/<str:type_recipes>/', views.card_recipes, name='card_recipes'),
]