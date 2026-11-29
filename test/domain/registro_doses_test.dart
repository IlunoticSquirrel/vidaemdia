import 'package:flutter_test/flutter_test.dart';
import 'package:vidaemdia/domain/registro_doses.dart';

void main() {
  group('RegistroDoses', () {
    final dia = DateTime(2026, 11, 5);

    test('confirma uma dose pela primeira vez', () {
      final r = RegistroDoses();
      expect(r.confirmar('Losartana', '08:00', dia), true);
    });

    test('não confirma a mesma dose duas vezes', () {
      final r = RegistroDoses();
      r.confirmar('Losartana', '08:00', dia);
      expect(r.confirmar('Losartana', '08:00', dia), false);
    });

    test('confirma o mesmo horário em outro dia', () {
      final r = RegistroDoses();
      r.confirmar('Losartana', '08:00', dia);
      expect(r.confirmar('Losartana', '08:00', DateTime(2026, 11, 6)), true);
    });
  });
}
