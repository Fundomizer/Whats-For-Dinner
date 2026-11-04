import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:whatsfordinner/models/dish.dart';
import 'package:whatsfordinner/routes/router.dart';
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
        Row(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: SearchAnchor(
                  builder: (BuildContext context, SearchController controller) {
                    return SearchBar(
                      controller: controller,
                      leading: Icon(Icons.search),
                      padding: WidgetStatePropertyAll(
                        EdgeInsets.symmetric(horizontal: 20),
                      ),
                      trailing: <Widget>[
                        IconButton(
                          onPressed: () {
                            controller.clear();
                            _viewModel.loadDishByCountry();
                          },
                          icon: Icon(Icons.close),
                        ),
                      ],
                      shadowColor: WidgetStatePropertyAll(Colors.transparent),
                      onSubmitted: (value) {
                        value = value.trim();
                        _viewModel.loadDishByName(dishName: value);
                      },
                      onChanged: (value) {
                        value = value.trim();
                        if (value.isEmpty) {
                          _viewModel.loadDishByCountry();
                        }
                      },
                    );
                  },
                  suggestionsBuilder:
                      (BuildContext context, SearchController controller) {
                        return []; // TODO Add in a way to get the recent searches
                      },
                ),
              ),
            ),
          ],
        ),

        Expanded(
          // Visual logic, displays what is inside _viewModel.dishes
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
                } else if (_viewModel.dishes.isEmpty) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset("lib/assets/icons/dog_empty.svg"),
                      Text("Wow such empty"),
                    ],
                  );
                }
                return DishList(
                  dishes: _viewModel.dishes,
                  onDishTap: (dishPreview) {
                    // _viewModel.navigateToDish(dish.dishId.toString());
                    _viewModel.loadDishById(dishPreview.dishId);
                    final Dish dish = _viewModel.dish;

                    Navigator.pushNamed(
                      context,
                      Routes.dishDetailsScreen.path,
                      arguments: dish,
                    );
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
