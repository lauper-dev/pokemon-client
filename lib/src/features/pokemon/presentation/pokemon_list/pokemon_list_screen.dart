import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_client/core/common/widgets/pokedex_header.dart';
import 'package:pokemon_client/core/config/theme.dart';
import 'package:pokemon_client/src/features/pokemon/presentation/bloc/pokemon_bloc.dart';
import 'package:pokemon_client/src/features/pokemon/presentation/bloc/pokemon_event.dart';
import 'package:pokemon_client/src/features/pokemon/presentation/bloc/pokemon_state.dart';
import 'package:pokemon_client/src/features/pokemon/presentation/pokemon_list/pokemon_card.dart';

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
            const PokedexHeader(),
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
                builder: (context, state) => GridView.builder(
                  padding: EdgeInsets.fromLTRB(
                    16,
                    18,
                    16,
                    MediaQuery.paddingOf(context).bottom + 24,
                  ),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 190,
                    mainAxisExtent: 134,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 14,
                  ),
                  itemCount: state.pokemons.length,
                  itemBuilder: (context, index) =>
                      PokemonCard(pokemon: state.pokemons[index]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
