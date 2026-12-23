from io import BytesIO

from django.core.exceptions import ValidationError
from django.core.files.uploadedfile import SimpleUploadedFile
from django.test import SimpleTestCase
from PIL import Image

from recipes.images import (
    MAX_IMAGE_HEIGHT,
    MAX_IMAGE_WIDTH,
    MAX_UPLOAD_SIZE,
    build_photo_key,
    prepare_image,
)


def make_image_bytes(fmt, size=(20, 20), mode='RGB'):
    buffer = BytesIO()
    color = (255, 0, 0) if mode == 'RGB' else (255, 0, 0, 255)
    Image.new(mode, size, color).save(buffer, format=fmt)
    return buffer.getvalue()


def make_upload(filename, content, content_type='application/octet-stream'):
    return SimpleUploadedFile(filename, content, content_type=content_type)


class PrepareImageTest(SimpleTestCase):

    def test_supported_formats(self):
        cases = [
            ('JPEG', 'jpg', 'image/jpeg'),
            ('PNG', 'png', 'image/png'),
            ('WEBP', 'webp', 'image/webp'),
        ]
        for fmt, extension, content_type in cases:
            with self.subTest(fmt=fmt):
                result = prepare_image(make_upload(f'file.{extension}', make_image_bytes(fmt)))
                self.assertEqual(result.extension, extension)
                self.assertEqual(result.content_type, content_type)
                with Image.open(BytesIO(result.content)) as img:
                    self.assertEqual(img.format, fmt)

    def test_rejects_fake_image_by_real_content(self):
        upload = make_upload('fake.jpg', b'not an image at all')
        with self.assertRaises(ValidationError):
            prepare_image(upload)

    def test_rejects_unsupported_format(self):
        upload = make_upload('image.gif', make_image_bytes('GIF'))
        with self.assertRaises(ValidationError):
            prepare_image(upload)

    def test_rejects_too_large_file(self):
        upload = make_upload('big.jpg', b'x' * (MAX_UPLOAD_SIZE + 1))
        with self.assertRaises(ValidationError):
            prepare_image(upload)

    def test_rejects_empty_file(self):
        upload = make_upload('empty.png', b'')
        with self.assertRaises(ValidationError):
            prepare_image(upload)

    def test_large_image_is_resized(self):
        content = make_image_bytes('PNG', size=(MAX_IMAGE_WIDTH + 100, 100))
        result = prepare_image(make_upload('wide.png', content))
        with Image.open(BytesIO(result.content)) as img:
            self.assertLessEqual(img.width, MAX_IMAGE_WIDTH)
            self.assertLessEqual(img.height, MAX_IMAGE_HEIGHT)

    def test_build_photo_key(self):
        key = build_photo_key(42, 'jpg')
        self.assertTrue(key.startswith('recipes/42/'))
        self.assertTrue(key.endswith('.jpg'))
        uuid_part = key.removeprefix('recipes/42/').removesuffix('.jpg')
        self.assertEqual(len(uuid_part), 32)
