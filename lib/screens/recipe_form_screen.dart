import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/enums/recipe_form_mode.dart';
import 'package:whatsfordinner/view_model/recipe_form_viewmodel.dart';
import 'package:whatsfordinner/widgets/app_image_picker.dart';
import 'package:whatsfordinner/widgets/top_bar.dart';

class RecipeFormScreen extends StatefulWidget {
  final RecipeFormMode _mode;
  final int? _recipeId;

  const RecipeFormScreen({super.key, required this._mode, this._recipeId});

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
  initState() {
    super.initState();

    switch (widget._mode) {
      case RecipeFormMode.add:
        // TODO I really need to optimise this code here holy it sucks
        break;
      case RecipeFormMode.edit:
        initEditMode();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopBar(
        titleText: switch (widget._mode) {
          RecipeFormMode.add => "Add a recipe",
          RecipeFormMode.edit => "Edit recipe details",
        },
      ),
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
                        onPressed: switch (widget._mode) {
                          RecipeFormMode.add => () => handleSubmit(context),
                          RecipeFormMode.edit => () => handleUpdate(context),
                        },
                        child: Text(switch (widget._mode) {
                          RecipeFormMode.add => "Add recipe",
                          RecipeFormMode.edit => "Update recipe",
                        }),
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

  void initEditMode() async {
    bool success = await _viewModel.loadRecipe(widget._recipeId!);

    if (success) {
      Recipe recipe = _viewModel.existingRecipe!;

      setState(() {
        _controllers['name']!.text = recipe.name;
        (recipe.description != null)
            ? _controllers['description']!.text = recipe.description!
            : null;
        (recipe.instruction != null)
            ? _controllers['instruction']!.text = recipe.instruction!
            : null;
      });
    } else {
      final snackbar = SnackBar(content: Text(_viewModel.errorMessage!));
      ScaffoldMessenger.of(context).showSnackBar(snackbar);
    }
  }

  void handleSubmit(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;

    bool success = await _viewModel.saveRecipe(
      name: _recipeDto.name!,
      description: _recipeDto.description,
      instructions: _recipeDto.instruction,
    );

    final message = (success)
        ? "Recipe has been added"
        : _viewModel.errorMessage;

    final snackbar = SnackBar(content: Text(message!));
    ScaffoldMessenger.of(context).showSnackBar(snackbar);
    if (success)
      context.pop(); // TODO this should only back if the adding was successful
  }

  void handleUpdate(BuildContext context) {
    print("Name: ${_controllers["name"]!.text}");

    _viewModel.updateRecipe(
      RecipeDto(
        id: widget._recipeId,
        name: _controllers["name"]!.text,
        description: _controllers["description"]!.text,
        instruction: _controllers["instruction"]!.text,
      ),
    );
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
