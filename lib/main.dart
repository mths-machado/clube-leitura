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
    const fundoPapel = Color(0xFFFAF7F2);
    const verdeMusgo = Color(0xFF2E5A44);
    const textoPrincipal = Color(0xFF1E2B22);

    return MaterialApp(
      title: 'Clube de Leitura',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: verdeMusgo,
        ),
        scaffoldBackgroundColor: fundoPapel,
        appBarTheme: const AppBarTheme(
          backgroundColor: fundoPapel,
          foregroundColor: textoPrincipal,
          elevation: 0,
          scrolledUnderElevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
        dividerTheme: const DividerThemeData(
          color: Color(0xFFE3DDD3),
          thickness: 1,
          space: 1,
        ),
      ),
      home: const ListaScreen(),
    );
  }
}
