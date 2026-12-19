import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_client/core/utils/delayed_result.dart';
import 'package:pokemon_client/src/features/pokemon/data/pokemon_repository.dart';
import 'package:pokemon_client/src/features/pokemon/presentation/bloc/pokemon_details_event.dart';
import 'package:pokemon_client/src/features/pokemon/presentation/bloc/pokemon_details_state.dart';

class PokemonDetailsBloc
    extends Bloc<PokemonDetailsEvent, PokemonDetailsState> {
  final PokemonRepository _pokemonRepository;

  PokemonDetailsBloc({required this._pokemonRepository})
    : super(const PokemonDetailsState()) {
    on<LoadPokemonDetails>(_onLoadPokemonDetails);
  }

  Future<void> _onLoadPokemonDetails(
    LoadPokemonDetails event,
    Emitter emit,
  ) async {
    try {
      emit(
        const PokemonDetailsState(pokemonResult: DelayedResult.inProgress()),
      );
      final pokemon = await _pokemonRepository.fetchPokemonById(
        event.pokedexId,
      );
      emit(PokemonDetailsState(pokemonResult: DelayedResult.fromValue(pokemon)));
    } on Exception catch (ex) {
      emit(PokemonDetailsState(pokemonResult: DelayedResult.fromError(ex)));
    }
  }
}
