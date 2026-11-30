class Medicamento {
  final String nome;
  final List<String> horarios;
  final DateTime inicio;
  final int duracaoDias;

  Medicamento({
    required this.nome,
    required this.horarios,
    required this.inicio,
    required this.duracaoDias,
  });

  bool ativoEm(DateTime dia) {
    final d = DateTime(dia.year, dia.month, dia.day);
    final i = DateTime(inicio.year, inicio.month, inicio.day);
    final fim = i.add(Duration(days: duracaoDias));
    return !d.isBefore(i) && d.isBefore(fim);
  }

  Map<String, dynamic> toJson() => {
        'nome': nome,
        'horarios': horarios,
        'inicio': inicio.toIso8601String(),
        'duracaoDias': duracaoDias,
      };

  factory Medicamento.fromJson(Map<String, dynamic> json) => Medicamento(
        nome: json['nome'] as String,
        horarios: List<String>.from(json['horarios'] as List),
        inicio: DateTime.parse(json['inicio'] as String),
        duracaoDias: json['duracaoDias'] as int,
      );
}
