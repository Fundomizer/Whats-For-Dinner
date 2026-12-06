import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/utils/result.dart';
import 'package:whatsfordinner/view_model/recipe_form_viewmodel.dart';
import 'package:whatsfordinner/widgets/app_image_picker.dart';
import 'package:whatsfordinner/widgets/top_bar.dart';

class RecipeFormScreen extends StatefulWidget {
  const RecipeFormScreen({super.key});

  @override
  State<RecipeFormScreen> createState() => _RecipeFormScreenState();
}

class _RecipeFormScreenState extends State<RecipeFormScreen> {
  final RecipeFormViewmodel _viewModel = RecipeFormViewmodel();
  final _formKey = GlobalKey<FormState>();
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
                      SizedBox.square(
                        dimension: 300,
                        child: (_viewModel.recipeImage != null)
                            ? imagePreview()
                            : AppImagePicker(
                                onPress: _viewModel.selectRecipeImage,
                                prompt: "Add Recipe picture",
                              ),
                      ),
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
                        onPressed: () => handleSubmit(context),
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

  void handleSubmit(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;

    Result<String> result = await _viewModel.saveRecipe(
      name: _recipeDto.name!,
      description: _recipeDto.description,
      instructions: _recipeDto.instruction,
    );
    final message = switch (result) {
      Success<String>() => result.value,
      Failure<String>() => result.value,
    };

    final snackbar = SnackBar(content: Text(message));
    ScaffoldMessenger.of(context).showSnackBar(snackbar);
    context.pop();
  }

  Widget imagePreview() {
    return Column(
      children: [
        SizedBox.square(
          dimension: 200,
          child: Image.file(
            File(_viewModel.recipeImage!.path!),
            fit: BoxFit.scaleDown,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: _viewModel.selectRecipeImage,
              child: Text("Change image"),
            ),
            IconButton(
              onPressed: _viewModel.clearSelectedImage,
              icon: Icon(Icons.delete),
            ),
          ],
        ),
      ],
    );
  }
}
