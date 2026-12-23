from dataclasses import dataclass
from io import BytesIO
import uuid

from django.core.exceptions import ValidationError
from PIL import Image, ImageOps, UnidentifiedImageError

MAX_UPLOAD_SIZE = 10 * 1024 * 1024  # 10 МБ
MAX_UPLOAD_SIZE_MB = MAX_UPLOAD_SIZE // (1024 * 1024)
MAX_IMAGE_WIDTH = 4096
MAX_IMAGE_HEIGHT = 4096
MAX_INPUT_PIXELS = 100_000_000  # защита от decompression bomb
MIN_IMAGE_SIDE = 64

ALLOWED_FORMATS = {
    'JPEG': ('jpg', 'image/jpeg'),
    'PNG': ('png', 'image/png'),
    'WEBP': ('webp', 'image/webp'),
}

Image.MAX_IMAGE_PIXELS = MAX_INPUT_PIXELS


@dataclass(frozen=True)
class PreparedImage:
    content: bytes
    extension: str
    content_type: str


def _encode(img, image_format, quality=85):
    buffer = BytesIO()
    if image_format == 'JPEG':
        img.save(
            buffer,
            format='JPEG',
            quality=quality,
            optimize=True,
            progressive=True,
        )
    elif image_format == 'WEBP':
        img.save(buffer, format='WEBP', quality=quality, method=4)
    else:
        img.save(buffer, format='PNG', optimize=True)
    return buffer.getvalue()


def _prepare_mode(img, image_format):
    if image_format == 'JPEG':
        if img.mode != 'RGB':
            img = img.convert('RGB')
    elif img.mode == 'P':
        has_transparency = 'transparency' in img.info
        img = img.convert('RGBA' if has_transparency else 'RGB')
    return img


def _encode_with_compression(img, image_format):
    content = _encode(img, image_format)
    if len(content) <= MAX_UPLOAD_SIZE:
        return content

    current = img
    attempts = 0
    while len(content) > MAX_UPLOAD_SIZE and attempts < 10:
        attempts += 1
        if image_format in ('JPEG', 'WEBP'):
            for quality in (75, 60, 45, 30):
                content = _encode(current, image_format, quality=quality)
                if len(content) <= MAX_UPLOAD_SIZE:
                    return content
        if min(current.width, current.height) <= MIN_IMAGE_SIDE:
            break
        current = current.copy()
        current.thumbnail(
            (max(1, int(current.width * 0.8)), max(1, int(current.height * 0.8))),
            Image.Resampling.LANCZOS,
        )
        content = _encode(current, image_format)

    if len(content) > MAX_UPLOAD_SIZE:
        raise ValidationError(
            f'Не удалось сжать изображение до {MAX_UPLOAD_SIZE_MB} МБ'
        )
    return content


def prepare_image(uploaded_file):
    """Проверяет загруженный файл и возвращает нормализованное изображение."""
    if uploaded_file.size > MAX_UPLOAD_SIZE:
        raise ValidationError(
            f'Размер файла не должен превышать {MAX_UPLOAD_SIZE_MB} МБ'
        )

    content = uploaded_file.read()
    if not content:
        raise ValidationError('Загружен пустой файл')
    if len(content) > MAX_UPLOAD_SIZE:
        raise ValidationError(
            f'Размер файла не должен превышать {MAX_UPLOAD_SIZE_MB} МБ'
        )

    try:
        with Image.open(BytesIO(content)) as probe:
            image_format = (probe.format or '').upper()
            if image_format not in ALLOWED_FORMATS:
                raise ValidationError(
                    'Поддерживаются только изображения форматов JPEG, PNG и WebP'
                )
            width, height = probe.size
            if width <= 0 or height <= 0:
                raise ValidationError('Файл не является корректным изображением')
            if width * height > MAX_INPUT_PIXELS:
                raise ValidationError('Слишком большое разрешение изображения')
            probe.verify()
    except ValidationError:
        raise
    except (UnidentifiedImageError, Image.DecompressionBombError, OSError, SyntaxError, ValueError):
        raise ValidationError('Файл не является корректным изображением')

    try:
        with Image.open(BytesIO(content)) as img:
            img.load()
            img = ImageOps.exif_transpose(img)
            img = _prepare_mode(img, image_format)

            if img.width > MAX_IMAGE_WIDTH or img.height > MAX_IMAGE_HEIGHT:
                img.thumbnail(
                    (MAX_IMAGE_WIDTH, MAX_IMAGE_HEIGHT),
                    Image.Resampling.LANCZOS,
                )

            prepared_content = _encode_with_compression(img, image_format)
    except ValidationError:
        raise
    except (UnidentifiedImageError, Image.DecompressionBombError, OSError, SyntaxError, ValueError):
        raise ValidationError('Файл не является корректным изображением')

    extension, content_type = ALLOWED_FORMATS[image_format]
    return PreparedImage(
        content=prepared_content,
        extension=extension,
        content_type=content_type,
    )


def build_photo_key(recipe_id, extension):
    return f'recipes/{recipe_id}/{uuid.uuid4().hex}.{extension}'
