import 'package:pokemon_client/src/features/pokemon/domain/pokemon_type.dart';
import 'package:pokemon_client/src/features/pokemon/domain/sprites.dart';
import 'package:pokemon_client/src/features/pokemon/domain/stats.dart';

class Pokemon {
  Pokemon({
    required this.pokedexId,
    required this.name,
    required this.types,
    required this.sprites,
    this.category = "",
    this.stats,
    this.height = "",
    this.weight = "",
  });

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    final stats = json['stats'] as Map<String, dynamic>?;
    return Pokemon(
      pokedexId: json['pokedex_id'] as int,
      name: (json['name'] as Map<String, dynamic>)['fr'] as String,
      sprites: Sprites.fromJson(json['sprites'] as Map<String, dynamic>),
      types: (json['types'] as List)
          .cast<Map<String, dynamic>>()
          .map(PokemonType.fromJson)
          .toList(),
      category: json['category'] as String? ?? "",
      stats: stats == null ? null : Stats.fromJson(stats),
      height: json['height'] as String? ?? "",
      weight: json['weight'] as String? ?? "",
    );
  }

  final int pokedexId;
  final String name;
  final Sprites sprites;
  final List<PokemonType> types;
  final String category;
  final Stats? stats;
  final String height;
  final String weight;
}
