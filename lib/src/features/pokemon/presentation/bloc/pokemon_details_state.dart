import 'package:equatable/equatable.dart';
import 'package:pokemon_client/core/utils/delayed_result.dart';
import 'package:pokemon_client/src/features/pokemon/domain/pokemon.dart';

class PokemonDetailsState extends Equatable {
  final DelayedResult<Pokemon> pokemonResult;
  const PokemonDetailsState({
    this.pokemonResult = const DelayedResult.idle(),
  });

  @override
  List<Object?> get props => [pokemonResult];
}
