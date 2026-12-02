import 'package:material_ui/material_ui.dart';

import '../models/leitura.dart';
import 'form_screen.dart';

/// Tela principal que exibe a lista de leituras em memória.
class ListaScreen extends StatefulWidget {
  /// Cria a tela de listagem de leituras.
  const ListaScreen({super.key});

  @override
  State<ListaScreen> createState() => _ListaScreenState();
}

class _ListaScreenState extends State<ListaScreen> {
  final List<Leitura> _leituras = [
    const Leitura(
      livro: 'O Alienista',
      leitor: 'Eva',
      genero: 'Conto',
    ),
  ];

  Future<void> _abrirFormulario({int? index}) async {
    final leituraAtual = index != null ? _leituras[index] : null;
    final resultado = await Navigator.push<Leitura>(
      context,
      MaterialPageRoute(
        builder: (context) => FormScreen(leitura: leituraAtual),
      ),
    );

    if (resultado == null || !mounted) {
      return;
    }

    setState(() {
      if (index != null) {
        _leituras[index] = resultado;
      } else {
        _leituras.add(resultado);
      }
    });
  }

  Future<void> _confirmarExclusao(int index) async {
    final leitura = _leituras[index];
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir leitura'),
        content: Text('Deseja excluir "${leitura.livro}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (confirmado == true && mounted) {
      setState(() {
        _leituras.removeAt(index);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clube de Leitura'),
      ),
      body: _leituras.isEmpty
          ? const Center(
              child: Text('Nenhuma leitura cadastrada'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _leituras.length,
              itemBuilder: (context, index) {
                final leitura = _leituras[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const Icon(Icons.menu_book),
                    title: Text(leitura.livro),
                    subtitle: Text(
                      'Leitor: ${leitura.leitor} • Gênero: ${leitura.genero}',
                    ),
                    onTap: () => _abrirFormulario(index: index),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          tooltip: 'Editar',
                          onPressed: () => _abrirFormulario(index: index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          tooltip: 'Excluir',
                          onPressed: () => _confirmarExclusao(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrirFormulario(),
        tooltip: 'Nova Leitura',
        child: const Icon(Icons.add),
      ),
    );
  }
}
