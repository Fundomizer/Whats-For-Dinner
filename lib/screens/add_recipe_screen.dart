import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/view_model/add_recipe_viewmodel.dart';
import 'package:whatsfordinner/widgets/top_bar.dart';

class AddRecipeScreen extends StatefulWidget {
  const AddRecipeScreen({super.key});

  @override
  State<AddRecipeScreen> createState() => AddRecipeScreenState();
}

class AddRecipeScreenState extends State<AddRecipeScreen> {
  final AddRecipeViewmodel _viewModel = AddRecipeViewmodel();
  final _formKey = GlobalKey<FormState>();
  final _textEditingForm = TextEditingController();
  final RecipeDto _recipeDto = RecipeDto();
  final Map<String, TextEditingController> _controllers = {
    "name": TextEditingController(),
    "description": TextEditingController(),
    "instruction": TextEditingController(),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopBar(titleText: "Add a recipe"),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, child) {
          return Column(
            children: [
              Form(
                key: _formKey,
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: Column(
                    spacing: 10,
                    children: [
                      TextFormField(
                        controller: _controllers['name'],
                        decoration: InputDecoration(
                          labelText: "Recipe name",
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null ||
                              value.isEmpty ||
                              value.trim().isEmpty) {
                            return "Please enter the recipe's name";
                          }

                          return null;
                        },
                        onChanged: (value) {
                          _recipeDto.name = value.trim();
                        },
                      ),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: "Description",
                          border: OutlineInputBorder(),
                        ),
                        controller: _controllers['description'],
                        onChanged: (value) {
                          _recipeDto.description = value.trim();
                        },
                      ),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: "Instruction",
                          border: OutlineInputBorder(),
                        ),
                        controller: _controllers['instruction'],
                        onChanged: (value) {
                          _recipeDto.instruction = value.trim();
                        },
                      ),
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            _viewModel.addRecipe(
                              name: _recipeDto.name!,
                              description: _recipeDto.description,
                              instructions: _recipeDto.instruction,
                            );
                          }
                        },
                        child: Text("Add Recipe"),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
