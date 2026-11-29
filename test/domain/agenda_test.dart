import 'package:flutter_test/flutter_test.dart';
import 'package:vidaemdia/domain/medicamento.dart';
import 'package:vidaemdia/domain/agenda.dart';

void main() {
  group('Agenda', () {
    final inicio = DateTime(2026, 11, 1);

    test('lista do dia vem ordenada por horário', () {
      final a = Medicamento(
          nome: 'A', horarios: ['20:00'], inicio: inicio, duracaoDias: 10);
      final b = Medicamento(
          nome: 'B', horarios: ['08:00', '14:00'], inicio: inicio, duracaoDias: 10);
      final itens = Agenda.doDia([a, b], DateTime(2026, 11, 5));
      expect(itens.map((i) => i.horario).toList(), ['08:00', '14:00', '20:00']);
    });

    test('não inclui medicamento fora da duração', () {
      final velho = Medicamento(
          nome: 'Velho',
          horarios: ['09:00'],
          inicio: DateTime(2026, 10, 1),
          duracaoDias: 5);
      expect(Agenda.doDia([velho], DateTime(2026, 11, 5)), isEmpty);
    });
  });
}
