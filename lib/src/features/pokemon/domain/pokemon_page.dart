import 'package:pokemon_client/src/features/pokemon/domain/pokemon.dart';

class PokemonPage {
  const PokemonPage({
    required this.pokemons,
    required this.currentPage,
    required this.totalPages,
  });

  final List<Pokemon> pokemons;
  final int currentPage;
  final int totalPages;
}
