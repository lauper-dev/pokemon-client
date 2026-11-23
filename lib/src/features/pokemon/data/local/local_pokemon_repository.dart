import 'package:pokemon_client/core/constants/test_pokemon.dart';
import 'package:pokemon_client/src/features/pokemon/data/pokemon_repository.dart';
import 'package:pokemon_client/src/features/pokemon/domain/pokemon.dart';

class LocalPokemonRepository implements PokemonRepository {
  const LocalPokemonRepository();

  @override
  Future<List<Pokemon>> fetchPokemons() async {
    return testPokemon;
  }
}
