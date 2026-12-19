import 'package:equatable/equatable.dart';

sealed class PokemonDetailsEvent extends Equatable {
  const PokemonDetailsEvent();

  @override
  List<Object?> get props => [];
}

final class LoadPokemonDetails extends PokemonDetailsEvent {
  const LoadPokemonDetails(this.pokedexId);

  final String pokedexId;

  @override
  List<Object?> get props => [pokedexId];
}
