import 'package:flutter_test/flutter_test.dart';
import 'package:vidaemdia/domain/validador_medicamento.dart';

void main() {
  group('ValidadorMedicamento', () {
    test('não permite medicamento sem nome', () {
      expect(ValidadorMedicamento.nomeValido(''), false);
    });

    test('não permite medicamento sem horário', () {
      expect(ValidadorMedicamento.horariosValidos([]), false);
    });

    test('não permite horário inválido', () {
      expect(ValidadorMedicamento.horariosValidos(['25:90']), false);
    });

    test('aceita horário válido', () {
      expect(ValidadorMedicamento.horariosValidos(['08:30']), true);
    });
  });
}
