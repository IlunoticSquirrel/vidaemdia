class ValidadorMedicamento {
  static bool nomeValido(String nome) {
    return nome.trim().isNotEmpty;
  }

  static bool horarioValido(String horario) {
    final formato = RegExp(r'^([01]\d|2[0-3]):[0-5]\d$');
    return formato.hasMatch(horario);
  }

  static bool horariosValidos(List<String> horarios) {
    return horarios.isNotEmpty && horarios.every(horarioValido);
  }
}
