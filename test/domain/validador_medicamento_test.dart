import 'package:flutter_test/flutter_test.dart';
import 'package:vidaemdia/domain/validador_medicamento.dart';

void main() {
  test('não permite medicamento sem nome', () {
    expect(ValidadorMedicamento.nomeValido(''), false);
  });
}
