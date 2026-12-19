import 'package:pokemon_client/src/features/pokemon/domain/pokemon.dart';
import 'package:pokemon_client/src/features/pokemon/domain/pokemon_page.dart';

abstract interface class PokemonRepository {
  Future<PokemonPage> fetchPokemons({required int page, required int limit});
  Future<PokemonPage> fetchPokemonsByType(
    String type, {
    required int page,
    required int limit,
  });
  Future<Pokemon> fetchPokemonById(String pokedexId);
}
