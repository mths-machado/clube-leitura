import 'package:material_ui/material_ui.dart';

import 'screens/lista_screen.dart';

void main() {
  runApp(const MyApp());
}

/// Widget raiz da aplicação Clube de Leitura.
class MyApp extends StatelessWidget {
  /// Cria a aplicação [MyApp].
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clube de Leitura',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ListaScreen(),
    );
  }
}
