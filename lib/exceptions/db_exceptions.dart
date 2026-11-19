class RecipeNameAlreadyUsed implements Exception {
  String? message = "This recipe name already exists";
  RecipeNameAlreadyUsed(this.message);

  @override
  String toString() {
    return "RecipeNameAlreadyUsed: $message";
  }
}
