import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/repository/pokemon_repository.dart';
import 'data/service/pokemon_service.dart';
import 'ui/controller/pokemon_controller.dart';
import 'ui/page/pokemon_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final pokemonService = PokemonService();
    final pokemonRepository = PokemonRepository(service: pokemonService);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider<PokemonController>(
          create: (_) =>
              PokemonController(repository: pokemonRepository)
                ..carregarPokemons(),
        ),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Cadastro de Pokemons',
        theme: ThemeData(
          colorSchemeSeed: Colors.blue, 
        ),
        home: const PokemonPage(),
      ),
    );
  }
}
