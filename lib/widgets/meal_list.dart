import 'package:flutter/material.dart';
import 'package:whatsfordinner/models/dish.dart';

class MealList extends StatelessWidget {
  final List<dynamic> dishes;

  MealList({required this.dishes});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: <Widget>[for (final dish in dishes) MealListItem(dish: dish)],
    );
  }
}

class MealListItem extends StatelessWidget {
  final Dish dish;

  const MealListItem({super.key, required this.dish});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(dish.name),
      subtitle: (dish.instruction != null) ? Text(dish.instruction!) : null,
    );
  }
}
