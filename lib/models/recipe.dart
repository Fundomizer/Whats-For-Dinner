class Recipe {
  int id;
  String name;
  String? description; // TODO this will be for the personal recipes listed down
  String? instruction;
  String? imageUri;
  Country? area;
  RecipeCategories? categories;
  Recipe({
    required this.id,
    required this.name,
    this.description,
    this.instruction,
    this.imageUri,
    this.area,
    this.categories,
  });

  static Recipe fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: int.parse(json["idMeal"]),
      name: json["strMeal"],
      // TODO add in description here later on, or adjust the data model
      instruction: json["strInstructions"],
      imageUri: json["strMealThumb"],
      area: Country.fromString(json["strArea"]),
      categories: RecipeCategories.fromString(json["strCategory"]),
    );
  }
}

/// Lightweight copy of the Recipe object.
/// This will be used for displaying the list
/// of recipe items when browsing for a recipe
class RecipePreview {
  int id;
  String name;
  String? imageUri;

  RecipePreview({required this.id, required this.name, this.imageUri});

  static RecipePreview fromJson(Map<String, dynamic> json) {
    return RecipePreview(
      id: int.parse(json["idMeal"]),
      name: json["strMeal"],
      imageUri: json["strMealThumb"],
    );
  }
}

/// Built in categories taken from [TheMealDB](https://www.themealdb.com/). Modify this to add in new categories
enum RecipeCategories {
  beef('Beef'),
  chicken('Chicken'),
  dessert('Dessert'),
  lamb('Lamb'),
  miscellaneous('Miscellaneous'),
  pasta('Pasta'),
  pork('Pork'),
  seafood('Seafood'),
  sidedish('Side'),
  starter('Starter'),
  vegan('Vegan'),
  vegetarian('Vegetarian'),
  breakfast('Breakfast'),
  goat('Goat');

  final String category;

  RecipeCategories(this.category);

  static RecipeCategories? fromString(String? value) {
    if (value == null) return null;

    for (final recipeCategory in RecipeCategories.values) {
      if (recipeCategory.category.toLowerCase() == value.toLowerCase()) {
        return recipeCategory;
      }
    }
    return null;
  }
}

enum Country {
  // TODO might be a better idea to make this dynamic, like make the creation of country enum dynamic
  afghanistan('Afghan', 'Afghanistan'),
  albania('Albanian', 'Albania'),
  algeria('Algerian', 'Algeria'),
  andorra('Andorran', 'Andorra'),
  angola('Angolan', 'Angola'),
  antiguaAndBarbuda('Antiguan, Barbudan', 'Antigua and Barbuda'),
  argentina('Argentine', 'Argentina'),
  armenia('Armenian', 'Armenia'),
  aruba('Aruban', 'Aruba'),
  australia('Australian', 'Australia'),
  austria('Austrian', 'Austria'),
  azerbaijan('Azerbaijani', 'Azerbaijan'),
  bahamas('Bahamian', 'Bahamas'),
  bahrain('Bahraini', 'Bahrain'),
  bangladesh('Bangladeshi', 'Bangladesh'),
  barbados('Barbadian', 'Barbados'),
  belarus('Belarusian', 'Belarus'),
  belgium('Belgian', 'Belgium'),
  belize('Belizean', 'Belize'),
  benin('Beninese', 'Benin'),
  bermuda('Bermudian', 'Bermuda'),
  bhutan('Bhutanese', 'Bhutan'),
  bolivia('Bolivian', 'Bolivia'),
  bosniaAndHerzegovina('Bosnian, Herzegovinian', 'Bosnia and Herzegovina'),
  botswana('Motswana', 'Botswana'),
  brazil('Brazilian', 'Brazil'),
  brunei('Bruneian', 'Brunei'),
  bulgaria('Bulgarian', 'Bulgaria'),
  burkinaFaso('Burkinabe', 'Burkina Faso'),
  burundi('Burundian', 'Burundi'),
  cambodia('Cambodian', 'Cambodia'),
  cameroon('Cameroonian', 'Cameroon'),
  canada('Canadian', 'Canada'),
  capeVerde('Cape Verdian', 'Cape Verde'),
  caymanIslands('Caymanian', 'Cayman Islands'),
  centralAfricanRepublic('Central African', 'Central African Republic'),
  chad('Chadian', 'Chad'),
  chile('Chilean', 'Chile'),
  china('Chinese', 'China'),
  colombia('Colombian', 'Colombia'),
  costaRica('Costa Rican', 'Costa Rica'),
  croatia('Croatian', 'Croatia'),
  cuba('Cuban', 'Cuba'),
  cyprus('Cypriot', 'Cyprus'),
  czechia('Czech', 'Czechia'),
  denmark('Danish', 'Denmark'),
  djibouti('Djibouti', 'Djibouti'),
  dominica('Dominican', 'Dominica'),
  dominicanRepublic('Dominican', 'Dominican Republic'),
  drCongo('Congolese', 'DR Congo'),
  ecuador('Ecuadorean', 'Ecuador'),
  egypt('Egyptian', 'Egypt'),
  elSalvador('Salvadoran', 'El Salvador'),
  equatorialGuinea('Equatorial Guinean', 'Equatorial Guinea'),
  eritrea('Eritrean', 'Eritrea'),
  estonia('Estonian', 'Estonia'),
  ethiopia('Ethiopian', 'Ethiopia'),
  faroeIslands('Faroese', 'Faroe Islands'),
  fiji('Fijian', 'Fiji'),
  finland('Finnish', 'Finland'),
  france('French', 'France'),
  gabon('Gabonese', 'Gabon'),
  gambia('Gambian', 'Gambia'),
  georgia('Georgian', 'Georgia'),
  germany('German', 'Germany'),
  ghana('Ghanaian', 'Ghana'),
  gibraltar('Gibraltar', 'Gibraltar'),
  greece('Greek', 'Greece'),
  greenland('Greenlandic', 'Greenland'),
  grenada('Grenadian', 'Grenada'),
  guadeloupe('Guadeloupian', 'Guadeloupe'),
  guam('Guamanian', 'Guam'),
  guatemala('Guatemalan', 'Guatemala'),
  guernsey('Channel Islander', 'Guernsey'),
  guinea('Guinean', 'Guinea'),
  guineaBissau('Guinea-Bissauan', 'Guinea-Bissau'),
  guyana('Guyanese', 'Guyana'),
  haiti('Haitian', 'Haiti'),
  honduras('Honduran', 'Honduras'),
  hongKong('Hong Konger', 'Hong Kong'),
  hungary('Hungarian', 'Hungary'),
  iceland('Icelander', 'Iceland'),
  india('Indian', 'India'),
  indonesia('Indonesian', 'Indonesia'),
  iran('Iranian', 'Iran'),
  iraq('Iraqi', 'Iraq'),
  ireland('Irish', 'Ireland'),
  israel('Israeli', 'Israel'),
  italy('Italian', 'Italy'),
  ivoryCoast('Ivorian', 'Ivory Coast'),
  jamaica('Jamaican', 'Jamaica'),
  japan('Japanese', 'Japan'),
  jersey('Channel Islander', 'Jersey'),
  jordan('Jordanian', 'Jordan'),
  kazakhstan('Kazakhstani', 'Kazakhstan'),
  kenya('Kenyan', 'Kenya'),
  kosovo('Kosovar', 'Kosovo'),
  kuwait('Kuwaiti', 'Kuwait'),
  kyrgyzstan('Kirghiz', 'Kyrgyzstan'),
  laos('Laotian', 'Laos'),
  latvia('Latvian', 'Latvia'),
  lebanon('Lebanese', 'Lebanon'),
  lesotho('Mosotho', 'Lesotho'),
  liberia('Liberian', 'Liberia'),
  libya('Libyan', 'Libya'),
  liechtenstein('Liechtensteiner', 'Liechtenstein'),
  lithuania('Lithuanian', 'Lithuania'),
  luxembourg('Luxembourger', 'Luxembourg'),
  madagascar('Malagasy', 'Madagascar'),
  malawi('Malawian', 'Malawi'),
  malaysia('Malaysian', 'Malaysia'),
  maldives('Maldivan', 'Maldives'),
  mali('Malian', 'Mali'),
  malta('Maltese', 'Malta'),
  mauritius('Mauritian', 'Mauritius'),
  mexico('Mexican', 'Mexico'),
  moldova('Moldovan', 'Moldova'),
  mongolia('Mongolian', 'Mongolia'),
  montenegro('Montenegrin', 'Montenegro'),
  morocco('Moroccan', 'Morocco'),
  mozambique('Mozambican', 'Mozambique'),
  myanmar('Burmese', 'Myanmar'),
  namibia('Namibian', 'Namibia'),
  nepal('Nepalese', 'Nepal'),
  netherlands('Dutch', 'Netherlands'),
  newZealand('New Zealander', 'New Zealand'),
  nicaragua('Nicaraguan', 'Nicaragua'),
  niger('Nigerien', 'Niger'),
  nigeria('Nigerian', 'Nigeria'),
  northKorea('North Korean', 'North Korea'),
  northMacedonia('Macedonian', 'North Macedonia'),
  norway('Norwegian', 'Norway'),
  oman('Omani', 'Oman'),
  pakistan('Pakistani', 'Pakistan'),
  palestine('Palestinian', 'Palestine'),
  panama('Panamanian', 'Panama'),
  papuaNewGuinea('Papua New Guinean', 'Papua New Guinea'),
  paraguay('Paraguayan', 'Paraguay'),
  peru('Peruvian', 'Peru'),
  philippines('Filipino', 'Philippines'),
  poland('Polish', 'Poland'),
  portugal('Portuguese', 'Portugal'),
  puertoRico('Puerto Rican', 'Puerto Rico'),
  qatar('Qatari', 'Qatar'),
  republicOfTheCongo('Congolese', 'Republic of the Congo'),
  romania('Romanian', 'Romania'),
  russia('Russian', 'Russia'),
  rwanda('Rwandan', 'Rwanda'),
  saintLucia('Saint Lucian', 'Saint Lucia'),
  samoa('Samoan', 'Samoa'),
  sanMarino('Sammarinese', 'San Marino'),
  saudiArabia('Saudi Arabian', 'Saudi Arabia'),
  senegal('Senegalese', 'Senegal'),
  serbia('Serbian', 'Serbia'),
  seychelles('Seychellois', 'Seychelles'),
  sierraLeone('Sierra Leonean', 'Sierra Leone'),
  singapore('Singaporean', 'Singapore'),
  slovakia('Slovak', 'Slovakia'),
  slovenia('Slovene', 'Slovenia'),
  solomonIslands('Solomon Islander', 'Solomon Islands'),
  somalia('Somali', 'Somalia'),
  southAfrica('South African', 'South Africa'),
  southKorea('South Korean', 'South Korea'),
  southSudan('South Sudanese', 'South Sudan'),
  spain('Spanish', 'Spain'),
  sriLanka('Sri Lankan', 'Sri Lanka'),
  sudan('Sudanese', 'Sudan'),
  suriname('Surinamer', 'Suriname'),
  sweden('Swedish', 'Sweden'),
  switzerland('Swiss', 'Switzerland'),
  syria('Syrian', 'Syria'),
  taiwan('Taiwanese', 'Taiwan'),
  tajikistan('Tadzhik', 'Tajikistan'),
  tanzania('Tanzanian', 'Tanzania'),
  thailand('Thai', 'Thailand'),
  togo('Togolese', 'Togo'),
  tonga('Tongan', 'Tonga'),
  trinidadAndTobago('Trinidadian', 'Trinidad and Tobago'),
  tunisia('Tunisian', 'Tunisia'),
  turkey('Turkish', 'Turkey'),
  turkmenistan('Turkmen', 'Turkmenistan'),
  tuvalu('Tuvaluan', 'Tuvalu'),
  uganda('Ugandan', 'Uganda'),
  ukraine('Ukrainian', 'Ukraine'),
  unitedArabEmirates('Emirati', 'United Arab Emirates'),
  unitedKingdom('British', 'United Kingdom'),
  unitedStates('American', 'United States'),
  uruguay('Uruguayan', 'Uruguay'),
  uzbekistan('Uzbekistani', 'Uzbekistan'),
  vanuatu('Ni-Vanuatu', 'Vanuatu'),
  venezuela('Venezuelan', 'Venezuela'),
  vietnam('Vietnamese', 'Vietnam'),
  yemen('Yemeni', 'Yemen'),
  zambia('Zambian', 'Zambia'),
  zimbabwe('Zimbabwean', 'Zimbabwe');

  final String area;
  final String country;

  const Country(this.area, this.country);

  /// Returns a Country enum based on the name of the country.
  /// e.g. "Japan", "America", "Turkey", "Philippines", etc.
  static Country? fromString(String? area) {
    // TODO this does not account for the "country" value being different from the area
    if (area == null) return null;

    for (final country in Country.values) {
      if (country.area.toLowerCase() == area.toLowerCase()) {
        return country;
      }
    }

    return null;
  }
}

class Ingredient {
  String name;
  int amount;
  String type;

  Ingredient({required this.name, required this.amount, required this.type});
}
