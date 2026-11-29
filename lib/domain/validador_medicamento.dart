class ValidadorMedicamento {
  static bool nomeValido(String nome) {
    return nome.trim().isNotEmpty;
  }

  static bool horariosValidos(List<String> horarios) {
    return horarios.isNotEmpty;
  }
}
