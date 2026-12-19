import 'package:pokemon_client/src/features/pokemon/data/local/local_pokemon_repository.dart';
import 'package:pokemon_client/src/features/pokemon/data/pokemon_repository.dart';
import 'package:pokemon_client/src/features/pokemon/domain/pokemon.dart';

class AppPokemonRepository implements PokemonRepository {
  AppPokemonRepository({required this._localDataSource});

  final LocalPokemonRepository _localDataSource;

  @override
  Future<List<Pokemon>> fetchPokemons() async {
    try {
      final pokemons = await _localDataSource.fetchPokemons();
      return pokemons;
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<List<Pokemon>> fetchPokemonsByType(String type) async {
    try {
      final pokemons = await _localDataSource.fetchPokemonsByType(type);
      return pokemons;
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<Pokemon> fetchPokemonById(String pokedexId) async {
    try {
      final pokemon = await _localDataSource.fetchPokemonById(pokedexId);
      return pokemon;
    } on Exception catch (_) {
      rethrow;
    }
  }
}
