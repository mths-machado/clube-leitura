import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:clube_leitura/main.dart';

void main() {
  testWidgets('Exibe item inicial, cria, edita e exclui leitura', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Clube de Leitura'), findsOneWidget);
    expect(find.text('1 leitura(s) registrada(s)'), findsOneWidget);
    expect(find.text('O Alienista'), findsOneWidget);
    expect(find.text('Eva'), findsOneWidget);
    expect(find.text('Conto'), findsOneWidget);

    // Abre o formulário de criação pelo FloatingActionButton.extended
    await tester.tap(find.text('Nova Leitura'));
    await tester.pumpAndSettle();

    expect(find.text('Nova Leitura'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextFormField, 'Livro'), '   ');
    await tester.tap(find.text('Salvar'));
    await tester.pump();

    expect(find.text('Informe o livro'), findsOneWidget);
    expect(find.text('Informe o leitor'), findsOneWidget);
    expect(find.text('Informe o gênero'), findsOneWidget);

    // Preenche e salva nova leitura
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Livro'),
      'Dom Casmurro',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Leitor'),
      'Carlos',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Gênero'),
      'Romance',
    );
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();

    expect(find.text('2 leitura(s) registrada(s)'), findsOneWidget);
    expect(find.text('Dom Casmurro'), findsOneWidget);
    expect(find.text('Carlos'), findsOneWidget);
    expect(find.text('Romance'), findsOneWidget);

    // Edita o primeiro item pelo ícone de edição e garante substituição sem duplicata
    await tester.tap(find.byIcon(Icons.edit_outlined).first);
    await tester.pumpAndSettle();

    expect(find.text('Editar Leitura'), findsOneWidget);
    expect(find.text('O Alienista'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Livro'),
      'Memórias Póstumas',
    );
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();

    expect(find.text('O Alienista'), findsNothing);
    expect(find.text('Memórias Póstumas'), findsOneWidget);
    expect(find.text('2 leitura(s) registrada(s)'), findsOneWidget);

    // Cancela exclusão do primeiro item
    await tester.tap(find.byIcon(Icons.delete_outline).first);
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);

    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(find.text('2 leitura(s) registrada(s)'), findsOneWidget);

    // Confirma exclusão dos dois itens até exibir estado vazio
    await tester.tap(find.byIcon(Icons.delete_outline).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Excluir'));
    await tester.pumpAndSettle();

    expect(find.text('1 leitura(s) registrada(s)'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete_outline).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Excluir'));
    await tester.pumpAndSettle();

    expect(find.text('Nenhuma leitura cadastrada'), findsOneWidget);
    expect(
      find.text('Clique em Nova Leitura para adicionar um livro.'),
      findsOneWidget,
    );
  });

  testWidgets('Tocar no item abre FormScreen para edição na mesma posição', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('O Alienista'));
    await tester.pumpAndSettle();

    expect(find.text('Editar Leitura'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Leitor'),
      'Ana',
    );
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();

    expect(find.text('1 leitura(s) registrada(s)'), findsOneWidget);
    expect(find.text('O Alienista'), findsOneWidget);
    expect(find.text('Ana'), findsOneWidget);
    expect(find.text('Conto'), findsOneWidget);
  });
}
