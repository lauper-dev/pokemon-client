import 'package:equatable/equatable.dart';
import 'package:pokemon_client/core/utils/delayed_result.dart';
import 'package:pokemon_client/src/features/pokemon/domain/pokemon.dart';

class PokemonState extends Equatable {
  final List<Pokemon> pokemons;
  final String? selectedType;
  final int currentPage;
  final int totalPages;
  final bool isLoadingMore;
  final DelayedResult<void> loadingResult;
  const PokemonState({
    required this.pokemons,
    this.selectedType,
    this.currentPage = 1,
    this.totalPages = 1,
    this.isLoadingMore = false,
    this.loadingResult = const DelayedResult.idle(),
  });

  bool get hasMore => currentPage < totalPages;

  PokemonState copyWith({
    List<Pokemon>? pokemons,
    int? currentPage,
    int? totalPages,
    bool? isLoadingMore,
    DelayedResult<void>? loadingResult,
  }) {
    return PokemonState(
      pokemons: pokemons ?? this.pokemons,
      selectedType: selectedType,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      loadingResult: loadingResult ?? this.loadingResult,
    );
  }

  @override
  List<Object?> get props => [
    pokemons,
    selectedType,
    currentPage,
    totalPages,
    isLoadingMore,
    loadingResult,
  ];
}
