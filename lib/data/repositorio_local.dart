import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vidaemdia/domain/medicamento.dart';

class RepositorioLocal {
  static const String chaveMedicamentos = 'medicamentos';

  Future<void> salvarMedicamentos(
    List<Medicamento> medicamentos,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    final json = jsonEncode(
      medicamentos.map((m) => m.toJson()).toList(),
    );

    await prefs.setString(chaveMedicamentos, json);
  }

  Future<List<Medicamento>> carregarMedicamentos() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(chaveMedicamentos);

    if (json == null) {
      return [];
    }

    final lista = jsonDecode(json) as List;

    return lista
        .map((m) => Medicamento.fromJson(
              m as Map<String, dynamic>,
            ))
        .toList();
  }
}
