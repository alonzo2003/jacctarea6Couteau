class PokemonModel {
  final String name;
  final String imageUrl;
  final int baseExperience;
  final int height;
  final int weight;
  final List<String> abilities;
  final List<String> types;
  final String cryUrl;

  PokemonModel({
    required this.name,
    required this.imageUrl,
    required this.baseExperience,
    required this.height,
    required this.weight,
    required this.abilities,
    required this.types,
    required this.cryUrl,
  });

  factory PokemonModel.fromJson(Map<String, dynamic> json) {
    var abilitiesList = (json['abilities'] as List)
        .map((a) => a['ability']['name'].toString())
        .toList();
    var typesList = (json['types'] as List)
        .map((t) => t['type']['name'].toString())
        .toList();

    return PokemonModel(
      name: json['name'].toString().toUpperCase(),
      imageUrl: json['sprites']['other']['official-artwork']['front_default'] ?? '',
      baseExperience: json['base_experience'] ?? 0,
      height: json['height'] ?? 0,
      weight: json['weight'] ?? 0,
      abilities: abilitiesList,
      types: typesList,
      cryUrl: json['cries']?['latest'] ?? '',
    );
  }
}