import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/widgets/app_image.dart';

class RecipeList extends StatelessWidget {
  final List<dynamic> recipes;
  final void Function(RecipePreview recipe)? onRecipeTap;
  final Widget Function(RecipePreview recipe)? trailingBuilder;

  const RecipeList({
    super.key,
    required this.recipes,
    this.onRecipeTap,
    this.trailingBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) {
        final recipe = recipes[index] as RecipePreview;

        return ListTile(
          leading: AppImage(imageUri: recipe.imageUri),
          title: Text(recipe.name),
          subtitle: (recipe.tags != null)
              ? Wrap(
                  spacing: 8,
                  runSpacing: 5,
                  children: recipe.tags!
                      .map(
                        (e) => Chip(
                          label: Text(e.name),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(25),
                          ),
                        ),
                      )
                      .toList(),
                )
              : null,
          onTap: (onRecipeTap == null) ? null : () => onRecipeTap!(recipe),
          trailing: (trailingBuilder != null) ? trailingBuilder!(recipe) : null,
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
