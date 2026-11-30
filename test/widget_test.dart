import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vidaemdia/main.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Exibe a tela inicial do VidaEmDia', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('VidaEmDia'), findsOneWidget);
    expect(find.text('Remédios de hoje'), findsOneWidget);
    expect(find.text('Novo medicamento'), findsOneWidget);
    expect(find.text('Nenhum medicamento para hoje.'), findsOneWidget);
  });

  testWidgets('Abre a tela de cadastro', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Novo medicamento'));
    await tester.pumpAndSettle();

    expect(find.text('Dados do medicamento'), findsOneWidget);
    expect(find.text('Nome do medicamento'), findsOneWidget);
    expect(find.text('Duração em dias'), findsOneWidget);
    expect(find.text('Adicionar horário'), findsOneWidget);
    expect(find.text('Salvar medicamento'), findsOneWidget);
  });

  testWidgets('Impede cadastro com campos vazios', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Novo medicamento'));
    await tester.pumpAndSettle();

    final botao = find.text('Salvar medicamento');

    await tester.ensureVisible(botao);
    await tester.tap(botao);
    await tester.pumpAndSettle();

    expect(find.text('Informe o nome.'), findsOneWidget);
    expect(find.text('Informe uma duração válida.'), findsOneWidget);
  });
}
