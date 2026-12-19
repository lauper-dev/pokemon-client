import 'package:pokemon_client/src/features/pokemon/domain/pokemon.dart';

abstract interface class PokemonRepository {
  Future<List<Pokemon>> fetchPokemons();
  Future<Pokemon> fetchPokemonById(String pokedexId);
}
