import 'package:flutter/material.dart';

import '../../data/model/pokemon.dart';
import '../../data/repository/pokemon_repository.dart';

class PokemonController extends ChangeNotifier {
  final PokemonRepository repository;

  PokemonController({required this.repository});

  List<Pokemon> _pokemons = [];

  List<Pokemon> get pokemons => _pokemons;

  void carregarPokemons() {
    _pokemons = repository.listar();
    notifyListeners();
  }

  void adicionarPokemon({
    required String nome,
    required String especie,
    required String tipo,
    required String genero,
  }) {
    final novoPokemon = Pokemon(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      nome: nome,
      especie: especie,
      tipo: tipo,
      genero: genero,
    );

    repository.adicionar(novoPokemon);
    carregarPokemons();
  }

  void atualizarPokemon({
    required String id,
    required String nome,
    required String especie,
    required String tipo,
    required String genero,
  }) {
    final pokemonAtualizado = Pokemon(
      id: id,
      nome: nome,
      especie: especie,
      tipo: tipo,
      genero: genero,
    );

    repository.atualizar(pokemonAtualizado);
    carregarPokemons();
  }

  void removerPokemon(String id) {
    repository.remover(id);
    carregarPokemons();
  }

  Pokemon? buscarPokemonPorId(String id) {
    return repository.buscaPorId(id);
  }
}
