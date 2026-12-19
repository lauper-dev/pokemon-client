import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:pokemon_client/core/config/api_config.dart';
import 'package:pokemon_client/src/app.dart';
import 'package:pokemon_client/src/features/pokemon/data/app_pokemon_repository.dart';
import 'package:pokemon_client/src/features/pokemon/data/pokemon_repository.dart';
import 'package:pokemon_client/src/features/pokemon/data/remote/remote_pokemon_repository.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<PokemonRepository>(
          create: (_) => AppPokemonRepository(
            remoteDataSource: RemotePokemonRepository(
              baseUrl: apiUrl,
              client: http.Client(),
            ),
          ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MyApp.withBloc(),
      ),
    ),
  );
}
