import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon_client/src/app.dart';
import 'package:pokemon_client/src/features/pokemon/data/app_pokemon_repository.dart';
import 'package:pokemon_client/src/features/pokemon/data/local/local_pokemon_repository.dart';
import 'package:pokemon_client/src/features/pokemon/data/pokemon_repository.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<PokemonRepository>(
          create: (_) =>
              AppPokemonRepository(localDataSource: LocalPokemonRepository()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MyApp.withBloc(),
      ),
    ),
  );
}
