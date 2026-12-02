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
        title: Text(titulo),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _livroController,
              decoration: const InputDecoration(
                labelText: 'Livro',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.next,
              validator: (value) => _validarCampoObrigatorio(value, 'o livro'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _leitorController,
              decoration: const InputDecoration(
                labelText: 'Leitor',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.next,
              validator: (value) => _validarCampoObrigatorio(value, 'o leitor'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _generoController,
              decoration: const InputDecoration(
                labelText: 'Gênero',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _salvar(),
              validator: (value) => _validarCampoObrigatorio(value, 'o gênero'),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _salvar,
              child: const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}
