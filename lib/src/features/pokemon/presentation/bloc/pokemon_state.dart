import 'package:equatable/equatable.dart';
import 'package:pokemon_client/core/utils/delayed_result.dart';
import 'package:pokemon_client/src/features/pokemon/domain/pokemon.dart';

class PokemonState extends Equatable {
  final List<Pokemon> pokemons;
  final String? selectedType;
  final DelayedResult<void> loadingResult;
  const PokemonState({
    required this.pokemons,
    this.selectedType,
    this.loadingResult = const DelayedResult.idle(),
  });

  PokemonState copyWith({
    List<Pokemon>? pokemons,
    DelayedResult<void>? loadingResult,
  }) {
    return PokemonState(
      pokemons: pokemons ?? this.pokemons,
      selectedType: selectedType,
      loadingResult: loadingResult ?? this.loadingResult,
    );
  }

  @override
  List<Object?> get props => [pokemons, selectedType, loadingResult];
}
