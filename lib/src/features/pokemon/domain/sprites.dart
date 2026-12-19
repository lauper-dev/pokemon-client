class Sprites {
  const Sprites({required this.regular, required this.shiny});

  factory Sprites.fromJson(Map<String, dynamic> json) {
    final regular = json['regular'] as String? ?? "";
    return Sprites(
      regular: regular,
      shiny: json['shiny'] as String? ?? regular,
    );
  }

  final String regular;
  final String shiny;
}
