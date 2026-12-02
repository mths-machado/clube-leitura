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

  Future<void> _abrirFormulario() async {
    final novaLeitura = await Navigator.push<Leitura>(
      context,
      MaterialPageRoute(
        builder: (context) => const FormScreen(),
      ),
    );

    if (novaLeitura != null && mounted) {
      setState(() {
        _leituras.add(novaLeitura);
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
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirFormulario,
        tooltip: 'Nova Leitura',
        child: const Icon(Icons.add),
      ),
    );
  }
}
