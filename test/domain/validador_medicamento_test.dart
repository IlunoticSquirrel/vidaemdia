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
  });
}
