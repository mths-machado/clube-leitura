import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:clube_leitura/main.dart';

void main() {
  testWidgets('Exibe item inicial, cria, edita e exclui leitura', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Clube de Leitura'), findsOneWidget);
    expect(find.text('O Alienista'), findsOneWidget);
    expect(find.text('Leitor: Eva • Gênero: Conto'), findsOneWidget);

    // Abre o formulário de criação e valida campos vazios/espaços
    await tester.tap(find.byIcon(Icons.add));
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

    expect(find.text('Dom Casmurro'), findsOneWidget);
    expect(find.text('Leitor: Carlos • Gênero: Romance'), findsOneWidget);

    // Edita o primeiro item pelo ícone de edição e garante substituição sem duplicata
    await tester.tap(find.byIcon(Icons.edit).first);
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
    expect(find.byType(Card), findsNWidgets(2));

    // Cancela exclusão do primeiro item
    await tester.tap(find.byIcon(Icons.delete).first);
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);

    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(find.byType(Card), findsNWidgets(2));

    // Confirma exclusão dos dois itens até exibir estado vazio
    await tester.tap(find.byIcon(Icons.delete).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Excluir'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.delete).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Excluir'));
    await tester.pumpAndSettle();

    expect(find.byType(Card), findsNothing);
    expect(find.text('Nenhuma leitura cadastrada'), findsOneWidget);
  });

  testWidgets('Tocar no item abre FormScreen para edição na mesma posição', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byType(ListTile).first);
    await tester.pumpAndSettle();

    expect(find.text('Editar Leitura'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Leitor'),
      'Ana',
    );
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();

    expect(find.byType(Card), findsOneWidget);
    expect(find.text('O Alienista'), findsOneWidget);
    expect(find.text('Leitor: Ana • Gênero: Conto'), findsOneWidget);
  });
}
