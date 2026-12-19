import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_client/core/utils/delayed_result.dart';
import 'package:pokemon_client/src/features/pokemon/data/pokemon_repository.dart';
import 'package:pokemon_client/src/features/pokemon/domain/pokemon_page.dart';
import 'package:pokemon_client/src/features/pokemon/presentation/bloc/pokemon_event.dart';
import 'package:pokemon_client/src/features/pokemon/presentation/bloc/pokemon_state.dart';

class PokemonBloc extends Bloc<PokemonEvent, PokemonState> {
  static const _pageSize = 20;

  final PokemonRepository _pokemonRepository;

  PokemonBloc({required this._pokemonRepository})
    : super(PokemonState(pokemons: [])) {
    on<LoadPokemon>(_onFetchPokemon);
    on<LoadMorePokemon>(_onLoadMorePokemon);
    on<FilterPokemonByType>(_onFilterPokemonByType);
    on<ClearErrorPokemon>(_onClearError);
  }

  Future<PokemonPage> _fetchPage(String? type, int page) {
    return type == null
        ? _pokemonRepository.fetchPokemons(page: page, limit: _pageSize)
        : _pokemonRepository.fetchPokemonsByType(
            type,
            page: page,
            limit: _pageSize,
          );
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
      final pokemonPage = await _fetchPage(event.type, 1);
      emit(
        state.copyWith(
          pokemons: pokemonPage.pokemons,
          currentPage: pokemonPage.currentPage,
          totalPages: pokemonPage.totalPages,
          loadingResult: const DelayedResult.idle(),
        ),
      );
    } on Exception catch (ex) {
      emit(state.copyWith(loadingResult: DelayedResult.fromError(ex)));
    }
  }

  Future<void> _onLoadMorePokemon(LoadMorePokemon event, Emitter emit) async {
    if (state.isLoadingMore ||
        !state.hasMore ||
        state.loadingResult.isInProgress) {
      return;
    }
    final type = state.selectedType;
    try {
      emit(state.copyWith(isLoadingMore: true));
      final pokemonPage = await _fetchPage(type, state.currentPage + 1);
      // Le filtre a changé pendant le chargement : cette page est obsolète.
      if (state.selectedType != type) return;
      emit(
        state.copyWith(
          pokemons: [...state.pokemons, ...pokemonPage.pokemons],
          currentPage: pokemonPage.currentPage,
          totalPages: pokemonPage.totalPages,
          isLoadingMore: false,
        ),
      );
    } on Exception catch (ex) {
      emit(
        state.copyWith(
          isLoadingMore: false,
          loadingResult: DelayedResult.fromError(ex),
        ),
      );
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
      final pokemonPage = await _fetchPage(state.selectedType, 1);
      emit(
        state.copyWith(
          pokemons: pokemonPage.pokemons,
          currentPage: pokemonPage.currentPage,
          totalPages: pokemonPage.totalPages,
          loadingResult: const DelayedResult.idle(),
        ),
      );
    } on Exception catch (ex) {
      emit(state.copyWith(loadingResult: DelayedResult.fromError(ex)));
    }
  }
}
