import 'package:flutter/material.dart';
import 'package:whatsfordinner/view_model/dish_view_model.dart';
import 'package:whatsfordinner/widgets/dish_list.dart';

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
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: ListenableBuilder(
              listenable: _viewModel,
              builder: (context, child) {
                if (_viewModel.isLoading) {
                  return SizedBox.fromSize(
                    size: Size(50, 50),
                    child: CircularProgressIndicator(),
                  );
                } else if (_viewModel.error != null) {
                  return Text("Error ${_viewModel.error}");
                } else if (_viewModel.dishes != null) {
                  return DishList(dishes: _viewModel.dishes);
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}
