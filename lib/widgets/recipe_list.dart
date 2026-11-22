import 'dart:io';

import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';

class RecipeList extends StatelessWidget {
  final List<dynamic> recipes;
  final void Function(RecipePreview recipe)? onRecipeTap;

  const RecipeList({super.key, required this.recipes, this.onRecipeTap});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) {
        final recipe = recipes[index];

        return _RecipeListItem(
          recipe: recipe,
          onTap: (onRecipeTap == null) ? null : () => onRecipeTap!(recipe),
        );
      },
      separatorBuilder: (context, index) {
        return Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 3),
          child: Divider(height: 1, thickness: 1),
        );
      },
      itemCount: recipes.length,
      padding: EdgeInsets.symmetric(vertical: 16),
    );
  }
}

class _RecipeListItem extends StatelessWidget {
  final RecipePreview recipe;
  final VoidCallback? onTap;

  const _RecipeListItem({super.key, required this.recipe, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: recipe.imageUri != null
          ? FadeInImage(
              placeholder: const AssetImage(
                'lib/assets/images/meal_list_item_thumbnail_placeholder.png',
              ),
              image: recipe.imageUri!.startsWith('http')
                  ? NetworkImage(recipe.imageUri!)
                  : FileImage(File(recipe.imageUri!)),
            )
          : FadeInImage(
              placeholder: AssetImage(
                'lib/assets/images/meal_list_item_thumbnail_placeholder.png',
              ),
              image: AssetImage('lib/assets/images/no-image.png'),
            ),
      title: Text(recipe.name),
      onTap: onTap,
    );
  }
}
