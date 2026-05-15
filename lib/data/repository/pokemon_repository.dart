import '../model/pokemon.dart';
import '../service/pokemon_service.dart';

class PokemonRepository {
  final PokemonService service;

  PokemonRepository({required this.service});

  List<Pokemon> listar() {
    return service.getAll();
  }

  void adicionar(Pokemon pokemon) {
    service.insert(pokemon);
  }

  void atualizar(Pokemon pokemon) {
    service.update(pokemon);
  }

  void remover(String id) {
    service.delete(id);
  }

  Pokemon? buscaPorId(String id) {
    return service.findById(id);
  }
}
