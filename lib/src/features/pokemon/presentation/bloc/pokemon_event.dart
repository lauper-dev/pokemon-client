import 'package:equatable/equatable.dart';

sealed class PokemonEvent extends Equatable {
  const PokemonEvent();

  @override
  List<Object?> get props => [];
}

final class LoadPokemon extends PokemonEvent {
  const LoadPokemon();
}

final class LoadMorePokemon extends PokemonEvent {
  const LoadMorePokemon();
}

final class FilterPokemonByType extends PokemonEvent {
  const FilterPokemonByType(this.type);

  /// `null` pour afficher tous les types.
  final String? type;

  @override
  List<Object?> get props => [type];
}

final class ClearErrorPokemon extends PokemonEvent {
  const ClearErrorPokemon();
}
