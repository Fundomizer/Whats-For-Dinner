import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/main.dart';
import 'package:whatsfordinner/services/image_services.dart';
import 'package:whatsfordinner/widgets/app_image.dart';

class RecipeList extends StatelessWidget {
  final List<dynamic> recipes;
  final void Function(RecipePreview recipe)? onRecipeTap;
  final Widget Function(RecipePreview recipe)? trailingBuilder;
  final ImageServices _imageServices = getIt<ImageServices>();

  RecipeList({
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
          leading: FutureBuilder(
            future: recipe.imageUri == null
                ? null
                : _imageServices.getImageFile(recipe.imageUri!),
            builder: (context, snapshot) {
              if (recipe.imageUri == null ||
                  snapshot.hasError ||
                  !snapshot.hasData) {
                return const Icon(Icons.image_not_supported);
              }

              return AppImage(imageUri: snapshot.data!.path);
            },
          ),

          title: Text(recipe.name),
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
