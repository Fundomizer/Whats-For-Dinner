class Ingredient {
  String name;
  int amount;
  String? type;

  Ingredient({required this.name, required this.amount, this.type});
  @override
  String toString() => "Ingredient(name: $name, amount: $amount, type: $type)";
}
