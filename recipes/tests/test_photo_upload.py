from io import BytesIO
from unittest.mock import patch

from django.contrib.auth import get_user_model
from django.core.files.uploadedfile import SimpleUploadedFile
from django.test import TestCase
from PIL import Image
from rest_framework import status
from rest_framework.test import APIClient

from recipes.models import Photo, Recipe
from recipes.storage import get_image_url

User = get_user_model()


def make_photo_file(name='photo.png', fmt='PNG', size=(20, 20)):
    buffer = BytesIO()
    Image.new('RGB', size, (255, 0, 0)).save(buffer, format=fmt)
    return SimpleUploadedFile(name, buffer.getvalue(), content_type='image/png')


class RecipePhotoAPITest(TestCase):

    def setUp(self):
        self.client = APIClient()
        self.user = User.objects.create_user(
            username='testuser',
            email='test@example.com',
            password='test123'
        )
        self.client.force_authenticate(user=self.user)

    def recipe_payload(self, **extra):
        data = {
            'name': 'Recipe with photo',
            'description': 'Description',
            'cook_time': 30,
            'calories': 500,
            'cook_steps': '[]',
            'state': 'draft',
        }
        data.update(extra)
        return data

    @patch('recipes.serializers.upload_image')
    def test_create_recipe_uploads_photos_and_stores_keys(self, upload_mock):
        response = self.client.post(
            '/api/recipes/create_recipe/',
            data=self.recipe_payload(photos=[make_photo_file(), make_photo_file('second.png')]),
            format='multipart',
        )

        self.assertEqual(response.status_code, status.HTTP_201_CREATED)
        recipe = Recipe.objects.get(id=response.data['recipe_id'])
        photos = list(recipe.photos.all())
        self.assertEqual(len(photos), 2)
        self.assertEqual(upload_mock.call_count, 2)
        for photo in photos:
            self.assertTrue(photo.image_key.startswith(f'recipes/{recipe.id}/'))
            self.assertTrue(photo.image_key.endswith('.png'))
        self.assertEqual(
            get_image_url(photos[0].image_key),
            f'https://recipes-photo.s3.cloud.ru/{photos[0].image_key}',
        )

    @patch('recipes.serializers.upload_image')
    def test_create_recipe_rejects_invalid_photo(self, upload_mock):
        bad_file = SimpleUploadedFile('bad.jpg', b'fake content', content_type='image/jpeg')
        response = self.client.post(
            '/api/recipes/create_recipe/',
            data=self.recipe_payload(photos=[bad_file]),
            format='multipart',
        )

        self.assertEqual(response.status_code, status.HTTP_400_BAD_REQUEST)
        self.assertEqual(Recipe.objects.count(), 0)
        upload_mock.assert_not_called()

    @patch('recipes.signals.delete_image')
    @patch('recipes.serializers.upload_image')
    def test_update_recipe_replaces_photos_and_deletes_old_from_storage(
        self, upload_mock, delete_mock
    ):
        recipe = Recipe.objects.create(
            author=self.user,
            name='Old recipe',
            cook_time=10,
            calories=100,
            cook_steps=[],
            state='draft',
        )
        old_photo = Photo.objects.create(recipe=recipe, image_key='recipes/1/old.png')

        with self.captureOnCommitCallbacks(execute=True):
            response = self.client.patch(
                f'/api/recipes/update_recipe/{recipe.id}/',
                data={'photos': [make_photo_file('new.png')]},
                format='multipart',
            )

        self.assertEqual(response.status_code, status.HTTP_200_OK)
        self.assertEqual(upload_mock.call_count, 1)
        delete_mock.assert_called_once_with(old_photo.image_key)
        recipe.refresh_from_db()
        photos = list(recipe.photos.all())
        self.assertEqual(len(photos), 1)
        self.assertNotEqual(photos[0].image_key, old_photo.image_key)

    @patch('recipes.signals.delete_image')
    def test_deleting_photo_deletes_object_from_storage(self, delete_mock):
        recipe = Recipe.objects.create(
            author=self.user,
            name='Recipe',
            cook_time=10,
            calories=100,
            cook_steps=[],
            state='draft',
        )
        Photo.objects.create(recipe=recipe, image_key='recipes/1/photo.png')

        with self.captureOnCommitCallbacks(execute=True):
            recipe.delete()

        delete_mock.assert_called_once_with('recipes/1/photo.png')
        self.assertFalse(Photo.objects.exists())
