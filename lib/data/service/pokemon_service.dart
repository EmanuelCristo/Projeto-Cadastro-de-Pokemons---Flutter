import '../model/pokemon.dart';

class PokemonService {
  final List<Pokemon> _pokemons = [];

  List<Pokemon> getAll() {
    return List<Pokemon>.from(_pokemons);
  }

  void insert(Pokemon pokemon) {
    _pokemons.add(pokemon);
  }

  void update(Pokemon pokemonAtualizado) {
    final index = _pokemons.indexWhere(
      (pokemon) => pokemon.id == pokemonAtualizado.id,
    );

    if (index != -1) {
      _pokemons[index] = pokemonAtualizado;
    }
  }

  void delete(String id) {
    _pokemons.removeWhere((pokemon) => pokemon.id == id);
  }

  Pokemon? findById(String id) {
    try {
      return _pokemons.firstWhere((pokemon) => pokemon.id == id);
    } catch (_) {
      return null;
    }
  }
}
