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

  Color _corDoGenero(String genero) {
    const cores = [
      Color(0xFF2E5A44), // verde-floresta
      Color(0xFFB35C44), // terracota
      Color(0xFF2C4A6E), // azul-marinho
      Color(0xFF6E2E3B), // vinho
    ];
    final normalizado = genero.trim().toLowerCase();
    if (normalizado.contains('conto')) return cores[0];
    if (normalizado.contains('romance')) return cores[1];
    if (normalizado.contains('poesia')) return cores[2];
    if (normalizado.contains('ensaio') || normalizado.contains('crônica')) {
      return cores[3];
    }
    final soma = normalizado.codeUnits.fold<int>(0, (acc, c) => acc + c);
    return cores[soma % cores.length];
  }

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

  Widget _buildEstadoVazio() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.auto_stories_outlined,
            size: 56,
            color: Color(0xFF7A857E),
          ),
          SizedBox(height: 16),
          Text(
            'Nenhuma leitura cadastrada',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1E2B22),
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Clique em Nova Leitura para adicionar um livro.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF5A655E),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemLeitura(int index) {
    final leitura = _leituras[index];
    final corGenero = _corDoGenero(leitura.genero);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _abrirFormulario(index: index),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  width: 5,
                  color: corGenero,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                leitura.livro,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1E2B22),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.person_outline,
                                    size: 16,
                                    color: Color(0xFF5A655E),
                                  ),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      leitura.leitor,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF434D46),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: corGenero.withValues(alpha: 0.10),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: corGenero.withValues(alpha: 0.28),
                                  ),
                                ),
                                child: Text(
                                  leitura.genero,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: corGenero,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.edit_outlined,
                                color: Color(0xFF2E5A44),
                              ),
                              tooltip: 'Editar',
                              onPressed: () => _abrirFormulario(index: index),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Color(0xFF6B736E),
                              ),
                              tooltip: 'Excluir',
                              onPressed: () => _confirmarExclusao(index),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(
              Icons.menu_book_rounded,
              color: Color(0xFF2E5A44),
            ),
            SizedBox(width: 10),
            Text(
              'Clube de Leitura',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: _leituras.isEmpty
                ? _buildEstadoVazio()
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.auto_stories_outlined,
                              size: 18,
                              color: Color(0xFF5A655E),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${_leituras.length} leitura(s) registrada(s)',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF5A655E),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: ListView.separated(
                          itemCount: _leituras.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) =>
                              _buildItemLeitura(index),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _abrirFormulario(),
        icon: const Icon(Icons.add),
        label: const Text('Nova Leitura'),
      ),
    );
  }
}
