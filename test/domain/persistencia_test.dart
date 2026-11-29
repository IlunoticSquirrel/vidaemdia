import 'package:flutter_test/flutter_test.dart';
import 'package:vidaemdia/domain/medicamento.dart';
import 'package:vidaemdia/domain/registro_doses.dart';

void main() {
  test('medicamento sobrevive à conversão para JSON e de volta', () {
    final m = Medicamento(
      nome: 'Losartana',
      horarios: ['08:00', '20:00'],
      inicio: DateTime(2026, 11, 1),
      duracaoDias: 10,
    );
    final copia = Medicamento.fromJson(m.toJson());
    expect(copia.nome, 'Losartana');
    expect(copia.horarios, ['08:00', '20:00']);
    expect(copia.inicio, DateTime(2026, 11, 1));
    expect(copia.duracaoDias, 10);
  });

  test('registro de doses sobrevive à conversão para lista e de volta', () {
    final r = RegistroDoses();
    final dia = DateTime(2026, 11, 5);
    r.confirmar('Losartana', '08:00', dia);
    final copia = RegistroDoses.fromList(r.toList());
    expect(copia.jaConfirmada('Losartana', '08:00', dia), true);
    expect(copia.jaConfirmada('Losartana', '20:00', dia), false);
  });
}
