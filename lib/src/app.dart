import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_client/src/features/pokemon/presentation/bloc/pokemon_bloc.dart';
import 'package:pokemon_client/src/features/pokemon/presentation/bloc/pokemon_event.dart';
import 'package:pokemon_client/src/features/pokemon/presentation/pokemon_list/pokemon_list_screen.dart';

class MyApp extends StatefulWidget {
  const new({super.key});

  @override
  State<MyApp> createState() => _MyAppState();

  static Widget withBloc() {
    return BlocProvider<PokemonBloc>(
      create: (context) =>
          PokemonBloc(pokemonRepository: context.read())
            ..add(const LoadPokemon()),
      child: const MyApp(),
    );
  }
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return const PokemonListScreen();
  }
}
