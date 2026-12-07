sealed class RecipeException implements Exception {
  final String message;

  const RecipeException(this.message);

  @override
  String toString() => message;
}

class RecipeNameAlreadyUsed extends RecipeException {
  const RecipeNameAlreadyUsed([
    super.message = 'This recipe name already exists',
  ]);
}

class RecipeDoesNotExist implements Exception {
  final int recipeId;

  const RecipeDoesNotExist(this.recipeId);

  @override
  String toString() =>
      'RecipeDoesNotExist: Recipe with id $recipeId was not found';
}
