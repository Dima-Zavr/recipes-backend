from django.db import transaction
from django.db.models.signals import post_delete
from django.dispatch import receiver

from .models import Photo
from .storage import delete_image


@receiver(post_delete, sender=Photo)
def delete_photo_from_storage(sender, instance, **kwargs):
    if instance.image_key:
        transaction.on_commit(
            lambda key=instance.image_key: delete_image(key)
        )
