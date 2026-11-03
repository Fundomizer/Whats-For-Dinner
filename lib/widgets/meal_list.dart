import 'package:flutter/material.dart';
import 'package:whatsfordinner/models/dish.dart';

class MealList extends StatelessWidget {
  final List<dynamic> dishes;

  MealList({required this.dishes});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) {
        final dish = dishes[index];

        return MealListItem(dish: dish);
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

class MealListItem extends StatelessWidget {
  final Dish dish;

  const MealListItem({super.key, required this.dish});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: (dish.imageUri != null)
          ? FadeInImage.assetNetwork(
              placeholder: "lib/assets/images/meal_list_item_thumbnail_placeholder.png",
              image: dish.imageUri!,
            )
          : null,
      title: Text(dish.name),
      subtitle: (dish.instruction != null) ? Text(dish.instruction!) : null,
    );
  }
}
