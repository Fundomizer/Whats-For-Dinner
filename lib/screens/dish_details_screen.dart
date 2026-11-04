import 'package:flutter/material.dart';
import 'package:whatsfordinner/models/dish.dart';

class DishDetailsScreen extends StatefulWidget {
  final Dish dish;

  const DishDetailsScreen({super.key, required this.dish});

  @override
  State<StatefulWidget> createState() => _DishDetailsScreenState();
}

class _DishDetailsScreenState extends State<DishDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final Dish dish = widget.dish;

    return Column(
      spacing: 5.0,
      children: [
        if (dish.imageUri != null)
          FadeInImage.assetNetwork(
            placeholder:
                "lib/assets/images/meal_list_item_thumbnail_placeholder.png",
            image: dish.imageUri!,
          ),
        Text(dish.name),
        if (dish.area?.country != null) Chip(label: Text(dish.area!.country)),
        if (dish.categories?.name != null)
          Chip(label: Text(dish.categories!.name)),
        if (dish.instruction != null) Text("${dish.instruction}"),
      ],
    );
  }
}
