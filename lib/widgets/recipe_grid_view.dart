import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/widgets/wrappers/app_image.dart';

// TODO Make this adapt to different screen sizes later on
//  Cards will overflow if the window screen decreases width
class RecipeGridView extends StatelessWidget {
  final List<RecipePreview> recipes;
  final void Function(RecipePreview recipe)? onTap;
  final Widget Function(RecipePreview recipe)? menuBuilder;

  const RecipeGridView({
    super.key,
    required this.recipes,
    this.onTap,
    this.menuBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // TODO there's still gotta be a better way to optimise this thing and make it adapt to different screen sizes
        final int crossAxisCount;
        if (constraints.maxWidth <= 450) {
          crossAxisCount = 1;
        } else if (constraints.maxWidth <= 670) {
          crossAxisCount = 2;
        } else if (constraints.maxWidth <= 900) {
          crossAxisCount = 3;
        } else if (constraints.maxWidth <= 1200) {
          crossAxisCount = 4;
        } else if (constraints.maxWidth <= 1560) {
          crossAxisCount = 5;
        } else {
          crossAxisCount = 7;
        }

        return GridView.builder(
          itemCount: recipes.length,
          clipBehavior: Clip.antiAlias,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) {
            final recipe = recipes[index];

            return Card(
              clipBehavior: Clip.antiAlias,
              elevation: 2,
              child: InkWell(
                mouseCursor: SystemMouseCursors.click,
                onTap: (onTap != null) ? () => onTap?.call(recipe) : null,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    spacing: 8,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              blurStyle: BlurStyle.outer,
                              blurRadius: 5,
                            ),
                          ],
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                        child: AspectRatio(
                          aspectRatio: 1.0,
                          child: SizedBox.expand(
                            child: AppImage(imageUri: recipe.imageUri),
                          ),
                        ),
                      ),

                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              recipe.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          ?menuBuilder?.call(recipe),
                        ],
                      ),

                      Text(
                        recipe.tags?.map((tag) => tag.name).join(" • ") ?? "",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
