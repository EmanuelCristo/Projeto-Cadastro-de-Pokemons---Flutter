import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/model/pokemon.dart';
import '../controller/pokemon_controller.dart';

class PokemonPage extends StatefulWidget {
  const PokemonPage({super.key});

  @override
  State<PokemonPage> createState() => _PokemonPageState();
}

class _PokemonPageState extends State<PokemonPage> {
  @override
  Widget build(BuildContext context) {
    final controller = context.watch<PokemonController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Cadastro de Pokemons',
          style: TextStyle(
            fontFamily: 'Pokemon',
            color: Colors.yellow,
            fontSize: 26,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: controller.pokemons.isEmpty
          ? const Center(
              child: Text(
                'Nenhum pokemon cadastrado.',
                style: TextStyle(
                  fontFamily: 'Pokemon-Classic',
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
            )
          : ListView.builder(
              itemCount: controller.pokemons.length,
              itemBuilder: (context, index) {
                final pokemon = controller.pokemons[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.catching_pokemon),
                    ),
                    title: Text(pokemon.nome),
                    subtitle: Text(
                      'Espécie: ${pokemon.especie}\n'
                      'Tipo: ${pokemon.tipo}\n'
                      'Gênero: ${pokemon.genero}',
                    ),
                    isThreeLine: true,

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          tooltip: 'Editar Pokemon',
                          onPressed: () {
                            _abrirFormulario(context, pokemon: pokemon);
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          tooltip: 'Excluir pokemon',
                          onPressed: () {
                            _confirmarExclusao(context, pokemon);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _abrirFormulario(context);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

void _abrirFormulario(BuildContext context, {Pokemon? pokemon}) {
  final nomeController = TextEditingController(text: pokemon?.nome ?? '');
  final especieController = TextEditingController(text: pokemon?.especie ?? '');
  final tipoController = TextEditingController(text: pokemon?.tipo ?? '');
  final generoController = TextEditingController(text: pokemon?.genero ?? '');

  showDialog(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: Text(pokemon == null ? 'Novo Pokemon' : 'Editar Pokemon'),

        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nomeController,
                decoration: const InputDecoration(
                  labelText: 'Apelido / Nome',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextField(
                controller: especieController,
                decoration: const InputDecoration(
                  labelText: 'Espécie do Pokemon',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextField(
                controller: tipoController,
                decoration: const InputDecoration(
                  labelText: 'Tipo do Pokemon',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextField(
                controller: generoController,
                decoration: const InputDecoration(
                  labelText: 'Genero',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
            },
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              final nomeInput = nomeController.text.trim();
              final especie = especieController.text.trim();
              final tipo = tipoController.text.trim();
              final genero = generoController.text.trim();

              if (especie.isEmpty || tipo.isEmpty || genero.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Prencha Espécie, Tipo e Gênero.'),
                  ),
                );
                return;
              }

              final nomeFinal = nomeInput.isEmpty ? especie : nomeInput;
              final controller = context.read<PokemonController>();

              if (pokemon == null) {
                controller.adicionarPokemon(
                  nome: nomeFinal,
                  especie: especie,
                  tipo: tipo,
                  genero: genero,
                );
              } else {
                controller.atualizarPokemon(
                  id: pokemon.id,
                  nome: nomeFinal,
                  especie: especie,
                  tipo: tipo,
                  genero: genero,
                );
              }
              Navigator.pop(dialogContext);
            },
            child: Text(pokemon == null ? 'Salvar' : 'Atualizar'),
          ),
        ],
      );
    },
  );
}

void _confirmarExclusao(BuildContext context, Pokemon pokemon) {
  showDialog(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: const Text('Confirmar exclusão'),
        content: Text('Deseja realmente excluir o pokemon "${pokemon.nome}"?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
            },
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<PokemonController>().removerPokemon(pokemon.id);

              Navigator.pop(dialogContext);
            },
            child: const Text('Excluir'),
          ),
        ],
      );
    },
  );
}
