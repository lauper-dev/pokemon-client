import 'package:pokemon_client/src/features/pokemon/data/remote/remote_pokemon_repository.dart';
import 'package:pokemon_client/src/features/pokemon/data/pokemon_repository.dart';
import 'package:pokemon_client/src/features/pokemon/domain/pokemon.dart';
import 'package:pokemon_client/src/features/pokemon/domain/pokemon_page.dart';

class AppPokemonRepository implements PokemonRepository {
  AppPokemonRepository({required this._remoteDataSource});

  final RemotePokemonRepository _remoteDataSource;

  @override
  Future<PokemonPage> fetchPokemons({
    required int page,
    required int limit,
  }) async {
    try {
      final pokemonPage = await _remoteDataSource.fetchPokemons(
        page: page,
        limit: limit,
      );
      return pokemonPage;
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<PokemonPage> fetchPokemonsByType(
    String type, {
    required int page,
    required int limit,
  }) async {
    try {
      final pokemonPage = await _remoteDataSource.fetchPokemonsByType(
        type,
        page: page,
        limit: limit,
      );
      return pokemonPage;
    } on Exception catch (_) {
      rethrow;
    }
  }

  @override
  Future<Pokemon> fetchPokemonById(String pokedexId) async {
    try {
      final pokemon = await _remoteDataSource.fetchPokemonById(pokedexId);
      return pokemon;
    } on Exception catch (_) {
      rethrow;
    }
  }
}
