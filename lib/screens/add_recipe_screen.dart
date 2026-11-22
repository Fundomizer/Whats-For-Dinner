import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/utils/result.dart';
import 'package:whatsfordinner/view_model/add_recipe_viewmodel.dart';
import 'package:whatsfordinner/widgets/app_image_picker.dart';
import 'package:whatsfordinner/widgets/top_bar.dart';

class AddRecipeScreen extends StatefulWidget {
  const AddRecipeScreen({super.key});

  @override
  State<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final AddRecipeViewmodel _viewModel = AddRecipeViewmodel();
  final _formKey = GlobalKey<FormState>();
  final RecipeDto _recipeDto = RecipeDto();
  final Map<String, TextEditingController> _controllers = {
    "name": TextEditingController(),
    "description": TextEditingController(),
    "instruction": TextEditingController(),
  };
  PlatformFile? recipeImage;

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
                        child: (recipeImage != null)
                            ? imagePreview()
                            : AppImagePicker(
                                onPress: handleImagePicker,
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

    Result<String> result = await _viewModel.addRecipe(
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
  }

  void handleImagePicker() async {
    recipeImage = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png'],
    );
    setState(() {});
  }

  Widget imagePreview() {
    return Column(
      children: [
        SizedBox.square(
          dimension: 200,
          child: Image.file(File(recipeImage!.path!), fit: BoxFit.scaleDown),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () {
                handleImagePicker();
              },
              child: Text("Change image"),
            ),
            IconButton(
              onPressed: () {
                recipeImage = null;
                setState(() {});
              },
              icon: Icon(Icons.delete),
            ),
          ],
        ),
      ],
    );
  }
}
