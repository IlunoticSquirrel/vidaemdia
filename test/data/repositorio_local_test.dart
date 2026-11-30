import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vidaemdia/domain/medicamento.dart';
import 'package:vidaemdia/data/repositorio_local.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('repositorio grava e recupera medicamentos', () async {
    final repositorio = RepositorioLocal();

    final medicamento = Medicamento(
      nome: 'Losartana',
      horarios: ['08:00', '20:00'],
      inicio: DateTime(2026, 11, 1),
      duracaoDias: 10,
    );

    await repositorio.salvarMedicamentos([medicamento]);

    final novoRepositorio = RepositorioLocal();
    final medicamentos =
        await novoRepositorio.carregarMedicamentos();

    expect(medicamentos.length, 1);
    expect(medicamentos.first.nome, 'Losartana');
    expect(medicamentos.first.horarios, ['08:00', '20:00']);
    expect(medicamentos.first.inicio, DateTime(2026, 11, 1));
    expect(medicamentos.first.duracaoDias, 10);
  });
}
