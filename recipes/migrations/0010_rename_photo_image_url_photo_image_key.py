from django.db import migrations, models


class Migration(migrations.Migration):

    dependencies = [
        ('recipes', '0009_rename_cooking_steps_json_recipe_cook_steps'),
    ]

    operations = [
        migrations.RenameField(
            model_name='photo',
            old_name='image_url',
            new_name='image_key',
        ),
        migrations.AlterField(
            model_name='photo',
            name='image_key',
            field=models.CharField(max_length=512),
        ),
    ]
