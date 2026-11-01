import 'package:flutter/material.dart';
import 'package:whatsfordinner/view_model/dish_view_model.dart';
import 'package:whatsfordinner/widgets/meal_list.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});
  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  late final DishViewModel _viewModel;

  @override
  void initState() {
    super.initState();

    _viewModel = DishViewModel();
    print("View Model intialised as ${_viewModel.runtimeType}");
    print("Dishes: ${_viewModel.dishes}");
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, child) {
        if (_viewModel.isLoading) {
          return CircularProgressIndicator();
        } else if (_viewModel.error != null) {
          return Text("Error ${_viewModel.error}");
        } else if (_viewModel.dishes != null) {
          return MealList(dishes: _viewModel.dishes);
        }
      },
    );
  }
}
