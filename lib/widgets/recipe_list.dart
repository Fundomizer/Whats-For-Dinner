import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/style/typography.dart';
import 'package:whatsfordinner/widgets/wrappers/app_image.dart';

class RecipeList extends StatelessWidget {
  final List<dynamic> recipes;
  final void Function(RecipePreview recipe)? onRecipeTap;
  final Widget Function(RecipePreview recipe)? trailingBuilder;
  final double imageSize;
  final double itemVerticalPadding;
  const RecipeList({
    super.key,
    required this.recipes,
    this.onRecipeTap,
    this.trailingBuilder,
    this.imageSize = 50,
    this.itemVerticalPadding = 10,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) {
        final recipe = recipes[index] as RecipePreview;

        return ListTile(
          leading: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(3)),
              boxShadow: [
                // Will act as outlines cuz the clip behaviour clips out the border too for some reason
                BoxShadow(offset: Offset(0, 1)),
                BoxShadow(offset: Offset(0, -1)),
                BoxShadow(offset: Offset(1, 0)),
                BoxShadow(offset: Offset(-1, 0)),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: SizedBox.square(
              dimension: imageSize,
              child: AppImage(imageUri: recipe.imageUri),
            ),
          ),
          title: Text(
            recipe.name,
            style: TextStyle()
                .merge(AppTypography.bodyLarge)
                .merge(TextStyle(fontWeight: FontWeight.w600)),
          ),
          subtitle: Text(
            recipe.tags?.map((tag) => tag.name).join(" • ") ?? "",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          //
          onTap: (onRecipeTap == null) ? null : () => onRecipeTap!(recipe),
          trailing: (trailingBuilder != null) ? trailingBuilder!(recipe) : null,
        );
      },
      separatorBuilder: (context, index) {
        return Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 3),
          child: Divider(height: 1.2, thickness: 1),
        );
      },
      itemCount: recipes.length,
      padding: EdgeInsets.symmetric(vertical: 16),
    );
  }
}
