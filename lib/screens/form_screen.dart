import 'package:material_ui/material_ui.dart';

import '../models/leitura.dart';

/// Tela de formulário para criar ou editar uma [Leitura].
class FormScreen extends StatefulWidget {
  /// Cria a tela de formulário. Quando [leitura] é nula, inicia em modo de criação.
  const FormScreen({super.key, this.leitura});

  final Leitura? leitura;

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _livroController;
  late final TextEditingController _leitorController;
  late final TextEditingController _generoController;

  @override
  void initState() {
    super.initState();
    _livroController = TextEditingController(text: widget.leitura?.livro ?? '');
    _leitorController = TextEditingController(text: widget.leitura?.leitor ?? '');
    _generoController = TextEditingController(text: widget.leitura?.genero ?? '');
  }

  @override
  void dispose() {
    _livroController.dispose();
    _leitorController.dispose();
    _generoController.dispose();
    super.dispose();
  }

  String? _validarCampoObrigatorio(String? value, String nomeCampo) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe $nomeCampo';
    }
    return null;
  }

  InputDecoration _decoracaoCampo(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFFD5CFC4)),
      ),
    );
  }

  void _salvar() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final leitura = Leitura(
      livro: _livroController.text.trim(),
      leitor: _leitorController.text.trim(),
      genero: _generoController.text.trim(),
    );
    Navigator.pop(context, leitura);
  }

  @override
  Widget build(BuildContext context) {
    final titulo = widget.leitura == null ? 'Nova Leitura' : 'Editar Leitura';

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(
              Icons.menu_book_rounded,
              color: Color(0xFF2E5A44),
            ),
            const SizedBox(width: 10),
            Text(
              titulo,
              style: const TextStyle(fontWeight: FontWeight.w600),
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
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              children: [
                TextFormField(
                  controller: _livroController,
                  decoration: _decoracaoCampo('Livro'),
                  textInputAction: TextInputAction.next,
                  validator: (value) =>
                      _validarCampoObrigatorio(value, 'o livro'),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _leitorController,
                  decoration: _decoracaoCampo('Leitor'),
                  textInputAction: TextInputAction.next,
                  validator: (value) =>
                      _validarCampoObrigatorio(value, 'o leitor'),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _generoController,
                  decoration: _decoracaoCampo('Gênero'),
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _salvar(),
                  validator: (value) =>
                      _validarCampoObrigatorio(value, 'o gênero'),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _salvar,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Salvar'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
