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
    on<FilterPokemonByType>(_onFilterPokemonByType);
    on<ClearErrorPokemon>(_onClearError);
  }

  Future<void> _onFilterPokemonByType(
    FilterPokemonByType event,
    Emitter emit,
  ) async {
    try {
      emit(
        PokemonState(
          pokemons: [],
          selectedType: event.type,
          loadingResult: const DelayedResult.inProgress(),
        ),
      );
      final type = event.type;
      final pokemons = type == null
          ? await _pokemonRepository.fetchPokemons()
          : await _pokemonRepository.fetchPokemonsByType(type);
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
