import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vidaemdia/data/repositorio.dart';
import 'package:vidaemdia/domain/medicamento.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('medicamento cadastrado é recuperado por um novo repositório', () async {
    final r1 = Repositorio(persistente: true);
    r1.adicionar(Medicamento(
      nome: 'Losartana',
      horarios: ['08:00'],
      inicio: DateTime(2026, 11, 1),
      duracaoDias: 10,
    ));
    await Future.delayed(const Duration(milliseconds: 50));

    final r2 = Repositorio(persistente: true);
    await r2.carregar();
    expect(r2.medicamentos.length, 1);
    expect(r2.medicamentos.first.nome, 'Losartana');
  });

  test('dose confirmada é recuperada por um novo repositório', () async {
    final dia = DateTime(2026, 11, 5);
    final r1 = Repositorio(persistente: true);
    r1.confirmar('Losartana', '08:00', dia);
    await Future.delayed(const Duration(milliseconds: 50));

    final r2 = Repositorio(persistente: true);
    await r2.carregar();
    expect(r2.doses.jaConfirmada('Losartana', '08:00', dia), true);
  });
}
