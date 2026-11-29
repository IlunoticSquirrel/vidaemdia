import 'medicamento.dart';

class ItemAgenda {
  final Medicamento medicamento;
  final String horario;

  ItemAgenda({required this.medicamento, required this.horario});
}

class Agenda {
  static List<ItemAgenda> doDia(List<Medicamento> medicamentos, DateTime dia) {
    final itens = <ItemAgenda>[];
    for (final m in medicamentos) {
      if (!m.ativoEm(dia)) continue;
      for (final h in m.horarios) {
        itens.add(ItemAgenda(medicamento: m, horario: h));
      }
    }
    itens.sort((a, b) => a.horario.compareTo(b.horario));
    return itens;
  }
}
