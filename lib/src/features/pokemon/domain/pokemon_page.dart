import 'package:pokemon_client/src/features/pokemon/domain/pokemon.dart';

class PokemonPage {
  const PokemonPage({
    required this.pokemons,
    required this.currentPage,
    required this.totalPages,
  });

  factory PokemonPage.fromJson(Map<String, dynamic> json) {
    return PokemonPage(
      pokemons: (json['pokemons'] as List)
          .cast<Map<String, dynamic>>()
          .map(Pokemon.fromJson)
          .toList(),
      currentPage: json['currentPage'] as int,
      totalPages: json['totalPages'] as int,
    );
  }

  final List<Pokemon> pokemons;
  final int currentPage;
  final int totalPages;
}
