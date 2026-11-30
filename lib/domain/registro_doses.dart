class RegistroDoses {
  final Set<String> _confirmadas = {};

  RegistroDoses();

  RegistroDoses.fromList(List<String> itens) {
    _confirmadas.addAll(itens);
  }

  String _chave(String nome, String horario, DateTime dia) =>
      '$nome|$horario|${dia.year}-${dia.month}-${dia.day}';

  bool confirmar(String nome, String horario, DateTime dia) {
    return _confirmadas.add(_chave(nome, horario, dia));
  }

  bool jaConfirmada(String nome, String horario, DateTime dia) {
    return _confirmadas.contains(_chave(nome, horario, dia));
  }

  List<String> toList() => _confirmadas.toList();
}
