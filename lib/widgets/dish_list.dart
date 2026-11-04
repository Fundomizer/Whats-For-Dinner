import 'package:flutter/material.dart';
import 'package:whatsfordinner/models/dish.dart';

class DishList extends StatelessWidget {
  final List<dynamic> dishes;
  final void Function(DishPreview dish)? onDishTap;

  DishList({required this.dishes, this.onDishTap});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) {
        final dish = dishes[index];

        return _DishListItem(
          dish: dish,
          onTap: (onDishTap == null) ? null : () => onDishTap!(dish),
        );
      },
      separatorBuilder: (context, index) {
        return Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 3),
          child: Divider(height: 1, thickness: 1),
        );
      },
      itemCount: dishes.length,
      padding: EdgeInsets.symmetric(vertical: 16),
    );
  }
}

class _DishListItem extends StatelessWidget {
  final DishPreview dish;
  final VoidCallback? onTap;

  const _DishListItem({super.key, required this.dish, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: (dish.imageUri != null)
          ? FadeInImage.assetNetwork(
              placeholder:
                  "lib/assets/images/meal_list_item_thumbnail_placeholder.png",
              image: dish.imageUri!,
            )
          : null,
      title: Text(dish.name),
      onTap: onTap,
    );
  }
}
