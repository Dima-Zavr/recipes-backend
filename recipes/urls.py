from django.urls import path
from . import views

urlpatterns = [
    path('auth/register/', views.register, name='register'),
    path('auth/login/', views.login, name='login'),
    path('auth/update_token/', views.update_token, name='update_token'),
    path('auth/get_data/', views.get_user_data, name='get_user_data'),
    path('auth/change_data/', views.change_user_data, name='change_user_data'),
    path('auth/change_password/', views.change_password, name='change_password'),

    path('recipes/card_recipes/<str:type_recipes>/', views.card_recipes, name='card_recipes'),
    path('recipes/inf_recipe/<str:recipe_id>/', views.inf_recipe, name='inf_recipe'),
    path('recipes/like_recipe/<int:recipe_id>/', views.like_recipe, name='like_recipe'),
    path('recipes/create_recipe/', views.create_recipe, name='create_recipe'),
    path('recipes/update_recipe/<int:recipe_id>/', views.update_recipe, name='update_recipe'),
    path('recipes/delete_recipe/<int:recipe_id>/', views.delete_recipe, name='delete_recipe'),

    path('comments/<int:recipe_id>/', views.comments_list, name='comments_list'),
    path('comments/add_comment/<int:recipe_id>/', views.add_comment, name='add_comment'),
]