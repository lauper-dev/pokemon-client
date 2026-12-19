import 'package:pokemon_client/src/features/pokemon/domain/pokemon.dart';

abstract interface class PokemonRepository {
  Future<List<Pokemon>> fetchPokemons();
  Future<List<Pokemon>> fetchPokemonsByType(String type);
  Future<Pokemon> fetchPokemonById(String pokedexId);
}
