import 'package:flutter_test/flutter_test.dart';
import 'package:vidaemdia/domain/medicamento.dart';

void main() {
  group('Medicamento', () {
    final inicio = DateTime(2026, 11, 1);

    test('está ativo dentro da duração do tratamento', () {
      final m = Medicamento(
          nome: 'Losartana', horarios: ['08:00'], inicio: inicio, duracaoDias: 10);
      expect(m.ativoEm(DateTime(2026, 11, 5)), true);
    });

    test('não está ativo depois do fim do tratamento', () {
      final m = Medicamento(
          nome: 'Losartana', horarios: ['08:00'], inicio: inicio, duracaoDias: 10);
      expect(m.ativoEm(DateTime(2026, 11, 20)), false);
    });
  });
}
