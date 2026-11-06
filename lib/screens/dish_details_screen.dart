import 'package:flutter/material.dart';
import 'package:whatsfordinner/view_model/dish_details_view_model.dart';

class DishDetailsScreen extends StatefulWidget {
  final int dishId;

  const DishDetailsScreen({super.key, required this.dishId});

  @override
  State<StatefulWidget> createState() => _DishDetailsScreenState();
}

class _DishDetailsScreenState extends State<DishDetailsScreen> {
  late final int _dishId;
  late final DishDetailsViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _dishId = widget.dishId;
    _viewModel = DishDetailsViewModel(dishId: _dishId);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 5.0,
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
                }

                return Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: Column(
                    spacing: 10,
                    children: [
                      if (_viewModel.dish!.imageUri != null)
                        SizedBox.square(
                          dimension: 150,
                          child: FadeInImage.assetNetwork(
                            placeholder: "lib/assets/images/meal_list_item_thumbnail_placeholder.png",
                            image: _viewModel.dish!.imageUri!,
                          ),
                        ),
                      Text(_viewModel.dish!.name),
                      Row(
                        spacing: 5,
                        children: [
                          if (_viewModel.dish!.area?.country != null)
                            Chip(label: Text(_viewModel.dish!.area!.country)),
                          if (_viewModel.dish!.categories?.name != null)
                            Chip(
                              label: Text(_viewModel.dish!.categories!.name),
                            ),
                        ],
                      ),
                      if (_viewModel.dish!.instruction != null)
                        Text("${_viewModel.dish!.instruction}"),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
