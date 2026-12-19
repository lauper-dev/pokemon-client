import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:pokemon_client/src/features/pokemon/data/pokemon_repository.dart';
import 'package:pokemon_client/src/features/pokemon/domain/pokemon.dart';
import 'package:pokemon_client/src/features/pokemon/domain/pokemon_page.dart';

class RemotePokemonRepository implements PokemonRepository {
  RemotePokemonRepository({required this._baseUrl, required this._client});

  static const _timeout = Duration(seconds: 10);

  final String _baseUrl;
  final http.Client _client;

  @override
  Future<PokemonPage> fetchPokemons({required int page, required int limit}) {
    return _get(
      '/pokemons',
      PokemonPage.fromJson,
      query: {'page': '$page', 'limit': '$limit'},
    );
  }

  @override
  Future<PokemonPage> fetchPokemonsByType(
    String type, {
    required int page,
    required int limit,
  }) {
    return _get(
      '/pokemons/type',
      PokemonPage.fromJson,
      query: {'type': type, 'page': '$page', 'limit': '$limit'},
    );
  }

  @override
  Future<Pokemon> fetchPokemonById(String pokedexId) {
    return _get('/pokemons/${int.parse(pokedexId)}', Pokemon.fromJson);
  }

  Future<T> _get<T>(
    String path,
    T Function(Map<String, dynamic> json) fromJson, {
    Map<String, String>? query,
  }) async {
    final uri = Uri.parse('$_baseUrl$path').replace(queryParameters: query);
    final response = await _client.get(uri).timeout(_timeout);
    if (response.statusCode == 404) {
      throw Exception('Pokémon introuvable');
    }
    if (response.statusCode != 200) {
      throw Exception('Le serveur a répondu ${response.statusCode}');
    }
    try {
      final json = jsonDecode(utf8.decode(response.bodyBytes));
      return fromJson(json as Map<String, dynamic>);
    } on TypeError {
      throw const FormatException('Réponse du serveur invalide');
    }
  }
}
