class PokemonType {
  const PokemonType({required this.name, this.image = ""});

  factory PokemonType.fromJson(Map<String, dynamic> json) {
    return PokemonType(
      name: json['name'] as String,
      image: json['image'] as String? ?? "",
    );
  }

  final String name;
  final String image;
}
