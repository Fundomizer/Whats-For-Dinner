import 'package:flutter/material.dart';
import 'package:whatsfordinner/models/dish.dart';

class DishDetailsScreen extends StatefulWidget {
  final Dish dish;

  const DishDetailsScreen({super.key, required this.dish});

  @override
  State<StatefulWidget> createState() => _DishDetailsScreenState(dish);
}

class _DishDetailsScreenState extends State<DishDetailsScreen> {
  final Dish _dish;

  _DishDetailsScreenState(this._dish);

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 5.0,
      children: [
        if (_dish.imageUri != null)
          FadeInImage.assetNetwork(
            placeholder:
                "lib/assets/images/meal_list_item_thumbnail_placeholder.png",
            image: _dish.imageUri!,
          ),
        Text(_dish.name),
        if (_dish.area?.country != null) Chip(label: Text(_dish.area!.country)),
        if (_dish.categories?.name != null)
          Chip(label: Text(_dish.categories!.name)),
        if (_dish.instruction != null) Text("${_dish.instruction}"),
      ],
    );
  }
}
