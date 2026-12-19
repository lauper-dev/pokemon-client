import 'dart:math';

import 'package:pokemon_client/core/constants/test_pokemon.dart';
import 'package:pokemon_client/src/features/pokemon/data/pokemon_repository.dart';
import 'package:pokemon_client/src/features/pokemon/domain/pokemon.dart';
import 'package:pokemon_client/src/features/pokemon/domain/pokemon_page.dart';

class LocalPokemonRepository implements PokemonRepository {
  const LocalPokemonRepository();

  @override
  Future<PokemonPage> fetchPokemons({
    required int page,
    required int limit,
  }) async {
    return _paginate(testPokemon, page, limit);
  }

  @override
  Future<PokemonPage> fetchPokemonsByType(
    String type, {
    required int page,
    required int limit,
  }) async {
    final pokemons = testPokemon
        .where((pokemon) => pokemon.types.any((t) => t.name == type))
        .toList();
    return _paginate(pokemons, page, limit);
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

  PokemonPage _paginate(List<Pokemon> pokemons, int page, int limit) {
    return PokemonPage(
      pokemons: pokemons.skip((page - 1) * limit).take(limit).toList(),
      currentPage: page,
      totalPages: max(1, (pokemons.length / limit).ceil()),
    );
  }
}
