import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vidaemdia/domain/medicamento.dart';
import 'package:vidaemdia/domain/registro_doses.dart';

class RepositorioLocal {
  static const String chaveMedicamentos = 'medicamentos';
  static const String chaveDoses = 'doses';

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

  Future<void> salvarDoses(RegistroDoses registro) async {
    final prefs = await SharedPreferences.getInstance();
    final json = jsonEncode(registro.toList());

    await prefs.setString(chaveDoses, json);
  }

  Future<RegistroDoses> carregarDoses() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(chaveDoses);

    if (json == null) {
      return RegistroDoses();
    }

    return RegistroDoses.fromList(
      List<String>.from(jsonDecode(json)),
    );
  }
}
