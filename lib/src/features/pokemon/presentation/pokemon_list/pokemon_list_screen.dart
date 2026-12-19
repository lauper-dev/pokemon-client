import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_client/core/common/widgets/pokeball.dart';
import 'package:pokemon_client/core/common/widgets/pokedex_header.dart';
import 'package:pokemon_client/core/common/widgets/status_views.dart';
import 'package:pokemon_client/core/config/theme.dart';
import 'package:pokemon_client/src/features/pokemon/presentation/bloc/pokemon_bloc.dart';
import 'package:pokemon_client/src/features/pokemon/presentation/bloc/pokemon_event.dart';
import 'package:pokemon_client/src/features/pokemon/presentation/bloc/pokemon_state.dart';
import 'package:pokemon_client/src/features/pokemon/presentation/pokemon_list/pokemon_card.dart';

const _typesList = [
  'Acier',
  'Combat',
  'Dragon',
  'Eau',
  'Électrik',
  'Fée',
  'Feu',
  'Glace',
  'Insecte',
  'Normal',
  'Plante',
  'Poison',
  'Psy',
  'Roche',
  'Sol',
  'Spectre',
  'Ténèbres',
  'Vol',
];

class PokemonListScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: PokedexTheme.screenBg,
        body: Column(
          children: [
            const PokedexHeader(child: _TypeFilter()),
            Expanded(
              child: BlocConsumer<PokemonBloc, PokemonState>(
                listener: (context, state) {
                  if (state.loadingResult.isError) {
                    context.read<PokemonBloc>().add(const ClearErrorPokemon());
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Failed to perform this action'),
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  if (state.loadingResult.isInProgress) {
                    return const LoadingView();
                  }
                  if (state.pokemons.isEmpty) {
                    return const EmptyView();
                  }
                  return GridView.builder(
                    padding: EdgeInsets.fromLTRB(
                      16,
                      18,
                      16,
                      MediaQuery.paddingOf(context).bottom + 24,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 190,
                          mainAxisExtent: 134,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 14,
                        ),
                    itemCount: state.pokemons.length,
                    itemBuilder: (context, index) =>
                        PokemonCard(pokemon: state.pokemons[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TypeFilter extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: context.read<PokemonBloc>().state.selectedType,
      isExpanded: true,
      borderRadius: BorderRadius.circular(16),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        filled: true,
        fillColor: Colors.white,
        prefixIcon: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 14),
          child: Pokeball(size: 22),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 50),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: PokedexTheme.ledYellow, width: 2),
        ),
      ),
      hint: const Text(
        'Tous les types',
        style: TextStyle(color: PokedexTheme.inkMuted, fontSize: 14),
      ),
      icon: const Padding(
        padding: EdgeInsets.only(right: 8),
        child: Icon(Icons.keyboard_arrow_down_rounded, color: PokedexTheme.red),
      ),
      dropdownColor: Colors.white,
      style: const TextStyle(
        color: PokedexTheme.ink,
        fontSize: 15,
        fontWeight: FontWeight.w700,
      ),
      items: [
        const DropdownMenuItem<String>(
          value: null,
          child: Text('Tous les types'),
        ),
        for (final type in _typesList)
          DropdownMenuItem<String>(
            value: type,
            child: Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: PokedexTheme.typeColor(type),
                  ),
                ),
                const SizedBox(width: 10),
                Text(type),
              ],
            ),
          ),
      ],
      onChanged: (type) =>
          context.read<PokemonBloc>().add(FilterPokemonByType(type)),
    );
  }
}
