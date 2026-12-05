import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/widgets/app_image.dart';

class RecipeList extends StatelessWidget {
  final List<dynamic> recipes;
  final void Function(RecipePreview recipe)? onRecipeTap;
  final Widget? trailing;

  const RecipeList({
    super.key,
    required this.recipes,
    this.onRecipeTap,
    this.trailing,
  });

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
  final Widget? trailing;

  const _RecipeListItem({super.key, required this.recipe, this.onTap, this.trailing});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: AppImage(imageUri: recipe.imageUri),
      title: Text(recipe.name),
      onTap: onTap,
      trailing: trailing,
    );
  }
}
