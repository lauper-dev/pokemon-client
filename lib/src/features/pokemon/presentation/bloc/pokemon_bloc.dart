import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_client/core/utils/delayed_result.dart';
import 'package:pokemon_client/src/features/pokemon/data/pokemon_repository.dart';
import 'package:pokemon_client/src/features/pokemon/presentation/bloc/pokemon_event.dart';
import 'package:pokemon_client/src/features/pokemon/presentation/bloc/pokemon_state.dart';

class PokemonBloc extends Bloc<PokemonEvent, PokemonState> {
  final PokemonRepository _pokemonRepository;

  PokemonBloc({required this._pokemonRepository})
    : super(PokemonState(pokemons: [])) {
    on<LoadPokemon>(_onFetchPokemon);
    on<ClearErrorPokemon>(_onClearError);
  }

  void _onClearError(ClearErrorPokemon event, Emitter emit) {
    emit(state.copyWith(loadingResult: const DelayedResult.idle()));
  }

  Future<void> _onFetchPokemon(LoadPokemon event, Emitter emit) async {
    try {
      emit(
        state.copyWith(
          pokemons: [],
          loadingResult: const DelayedResult.inProgress(),
        ),
      );
      final pokemons = await _pokemonRepository.fetchPokemons();
      emit(
        state.copyWith(
          pokemons: pokemons,
          loadingResult: const DelayedResult.idle(),
        ),
      );
    } on Exception catch (ex) {
      emit(state.copyWith(loadingResult: DelayedResult.fromError(ex)));
    }
  }
}
