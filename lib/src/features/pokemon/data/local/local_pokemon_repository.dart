import 'package:pokemon_client/core/constants/test_pokemon.dart';
import 'package:pokemon_client/src/features/pokemon/data/pokemon_repository.dart';
import 'package:pokemon_client/src/features/pokemon/domain/pokemon.dart';

class LocalPokemonRepository implements PokemonRepository {
  const LocalPokemonRepository();

  @override
  Future<List<Pokemon>> fetchPokemons() async {
    return testPokemon;
  }

  @override
  Future<List<Pokemon>> fetchPokemonsByType(String type) async {
    return testPokemon
        .where((pokemon) => pokemon.types.any((t) => t.name == type))
        .toList();
  }

  @override
  Future<Pokemon> fetchPokemonById(String pokedexId) async {
    final id = int.parse(pokedexId);
    final pokemon = testPokemon.where((p) => p.pokedexId == id).firstOrNull;
    if (pokemon == null) {
      throw Exception('Pokémon $pokedexId introuvable');
    }
    return pokemon;
  }
}
