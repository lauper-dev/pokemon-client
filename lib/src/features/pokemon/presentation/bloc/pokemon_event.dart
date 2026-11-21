import 'package:equatable/equatable.dart';

sealed class PokemonEvent extends Equatable {
  const PokemonEvent();

  @override
  List<Object?> get props => [];
}

final class LoadPokemon extends PokemonEvent {
  const LoadPokemon();
}

final class ClearErrorPokemon extends PokemonEvent {
  const ClearErrorPokemon();
}
