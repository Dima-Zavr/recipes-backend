from django.db import models
from django.contrib.auth.models import AbstractUser

# =========================
# User
# =========================
class User(AbstractUser):
    email = models.EmailField(unique=True)

    liked_recipes = models.ManyToManyField(
        'Recipe',
        related_name='liked_by',
        blank=True
    )

    refresh_token = models.TextField(blank=True, null=True)

    created_at = models.DateTimeField(auto_now_add=True)


# =========================
# Ingredient
# =========================
class Ingredient(models.Model):
    name = models.CharField(max_length=100, unique=True)

    def __str__(self):
        return self.name


# =========================
# Equipment
# =========================
class Equipment(models.Model):
    name = models.CharField(max_length=100, unique=True)

    def __str__(self):
        return self.name


# =========================
# Dish Type
# =========================
class DishType(models.Model):
    name = models.CharField(max_length=50, unique=True)

    def __str__(self):
        return self.name


# =========================
# Recipe
# =========================
class Recipe(models.Model):

    STATE_TYPES = [
        ('draft', 'Draft'),
        ('published', 'Published'),
        ('archived', 'Archived'),
    ]

    author = models.ForeignKey(
        User,
        on_delete=models.CASCADE,
        related_name='recipes'
    )

    name = models.CharField(max_length=255)
    description = models.TextField(blank=True, default='')

    cook_time = models.PositiveIntegerField()
    calories = models.PositiveIntegerField()

    state = models.CharField(
        max_length=20,
        choices=STATE_TYPES,
        default='draft'
    )

    cook_steps = models.JSONField(default=list, blank=True, null=True)

    ingredients = models.ManyToManyField(
        Ingredient,
        related_name='recipes'
    )

    equipments = models.ManyToManyField(
        Equipment,
        related_name='recipes',
        blank=True
    )

    dishtypes = models.ManyToManyField(
        DishType,
        related_name='recipes',
        blank=True
    )

    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    def __str__(self):
        return self.name


# =========================
# Recipe Photo
# =========================
class Photo(models.Model):
    recipe = models.ForeignKey(
        Recipe,
        on_delete=models.CASCADE,
        related_name='photos'
    )

    image_key = models.CharField(max_length=512)

    def __str__(self):
        return f"Photo for {self.recipe.name}"


# =========================
# Comment
# =========================
class Comment(models.Model):
    recipe = models.ForeignKey(
        Recipe,
        on_delete=models.CASCADE,
        related_name='comments'
    )

    user = models.ForeignKey(
        User,
        on_delete=models.CASCADE,
        related_name='comments'
    )

    rating = models.PositiveSmallIntegerField()

    content = models.TextField()

    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"{self.user.username} → {self.recipe.name}"


# =========================
# Admin Comment
# =========================
class AdminComment(models.Model):
    recipe = models.ForeignKey(
        Recipe,
        on_delete=models.CASCADE,
        related_name='admin_comments'
    )

    admin = models.ForeignKey(
        User,
        on_delete=models.CASCADE
    )

    content = models.TextField()

    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"Admin comment for {self.recipe.name}"