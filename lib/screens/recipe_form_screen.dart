import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/enums/recipe_form_mode.dart';
import 'package:whatsfordinner/view_model/recipe_form_viewmodel.dart';
import 'package:whatsfordinner/widgets/app_image_picker.dart';
import 'package:whatsfordinner/widgets/modals/tags_selector_modal.dart';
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
  final Map<String, TextEditingController> _controllers = {
    "name": TextEditingController(),
    "description": TextEditingController(),
    "instruction": TextEditingController(),
  };
  bool get _isEditing => widget._mode == RecipeFormMode.edit;

  @override
  initState() {
    super.initState();

    if (_isEditing) initEditMode();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopBar(
        titleText: (_isEditing) ? "Edit recipe details" : "Add a recipe",
      ),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, child) {
          return SingleChildScrollView(
            child: Column(
              children: [
                Form(
                  key: _formKey,
                  child: Padding(
                    padding: EdgeInsetsGeometry.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    child: Column(spacing: 10, children: inputFields()),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> initEditMode() async {
    final success = await _viewModel.loadRecipe(widget._recipeId!);
    if (!mounted) return;

    if (success) {
      final recipe = _viewModel.existingRecipe!;
      _controllers['name']!.text = recipe.name;
      _controllers['description']!.text = recipe.description ?? '';
      _controllers['instruction']!.text = recipe.instruction ?? '';
      _viewModel.chosenTags = recipe.tags;
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_viewModel.errorMessage ?? "Couldn't load recipe"),
        ),
      );
      context.pop();
    }
  }

  Future<void> handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    final name = _controllers['name']!.text.trim();
    final description = _nullIfEmpty(_controllers['description']!.text);
    final instruction = _nullIfEmpty(_controllers['instruction']!.text);
    final imagePath =
        _viewModel.recipeImage?.path ?? _viewModel.existingImageUrl;

    final success = _isEditing
        ? await _viewModel.updateRecipe(
            RecipeDto(
              id: widget._recipeId,
              name: name,
              description: description,
              instruction: instruction,
              imageUri: imagePath,
              tags: _viewModel.chosenTags,
            ),
          )
        : await _viewModel.saveRecipe(
            name: name,
            description: description,
            instructions: instruction,
          );

    if (!mounted) return;

    final message = success
        ? (_isEditing ? "Recipe updated" : "Recipe has been added")
        : _viewModel.errorMessage ?? "Something went wrong";

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
    if (success) context.pop();
  }

  List<Widget> inputFields() {
    return [
      SizedBox.square(
        dimension: 300,
        child:
            (_viewModel.recipeImage != null ||
                _viewModel.existingImageUrl != null)
            ? imagePreview()
            : AppImagePicker(
                onPress: _viewModel.selectRecipeImage,
                prompt: "Add Recipe picture",
              ),
      ),
      TextFormField(
        controller: _controllers['name'],
        decoration: InputDecoration(
          labelText: "Recipe name (Required)",
          border: OutlineInputBorder(),
          hintText: "Name your recipe",
        ),
        validator: (value) {
          if (value == null || value.isEmpty || value.trim().isEmpty) {
            return "Please enter the recipe's name";
          }

          return null;
        },
      ),

      Row(
        spacing: 10,
        children: [
          tagSelector(),
          Wrap(
            spacing: 8,
            runSpacing: 5,
            children:
                _viewModel.chosenTags
                    ?.map(
                      (tag) => Chip(
                        label: Text(tag.name),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(25),
                        ),
                        onDeleted: () {
                          setState(() {
                            _viewModel.chosenTags!.remove(tag);
                          });
                        },
                      ),
                    )
                    .toList() ??
                [],
          ),
        ],
      ),

      TextFormField(
        decoration: InputDecoration(
          labelText: "Description (Optional)",
          border: OutlineInputBorder(),
          hintText: "Describe your recipe and its ingredients",
        ),
        controller: _controllers['description'],
        minLines: 5,
        maxLines: 10,
      ),
      TextFormField(
        decoration: InputDecoration(
          labelText: "Instruction (Optional)",
          border: OutlineInputBorder(),
          hintText: "Write the steps on how to cook the recipe",
        ),
        controller: _controllers['instruction'],
        minLines: 5,
        maxLines: 10,
      ),
      ElevatedButton(
        onPressed: () => handleSubmit(),
        child: Text((_isEditing) ? "Update recipe" : "Add recipe"),
      ),
    ];
  }

  Widget imagePreview() {
    final selectedImage = _viewModel.recipeImage;
    final existingImage = _viewModel.existingImageUrl;

    return Column(
      children: [
        SizedBox.square(
          dimension: 250,
          child: selectedImage != null
              ? Image.file(File(selectedImage.path!), fit: BoxFit.scaleDown)
              : existingImage != null
              ? FutureBuilder<File?>(
                  future: _viewModel.getExistingImage(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    }

                    if (snapshot.hasError || snapshot.data == null) {
                      return const Icon(Icons.image_not_supported);
                    }

                    return Image.file(snapshot.data!, fit: BoxFit.scaleDown);
                  },
                )
              : const Icon(Icons.image_not_supported),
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

  Widget tagSelector() {
    return StreamBuilder(
      stream: _viewModel.availableTags,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SizedBox.fromSize(
            size: Size(50, 50),
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Text(
              // TODO add proper error handling
              "Error loading tags. Might be a problem with the Stream: ${snapshot.error.toString()}",
            ),
          );
        }

        final tags = snapshot.data;
        TagsSelectorModal modal = TagsSelectorModal(
          availableTags: tags!,
          onApply: _viewModel.loadChosenTags,
          currentTags: _viewModel.chosenTags,
        );

        return FilledButton(
          onPressed: () => TagsSelectorModal.show(context, modal),
          child: Text("Choose tags"),
        );
      },
    );
  }

  // TODO Might be a better idea to put this into a utilities for strings
  String? _nullIfEmpty(String s) => s.trim().isEmpty ? null : s.trim();
}
