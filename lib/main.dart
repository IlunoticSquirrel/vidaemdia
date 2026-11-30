import 'package:material_ui/material_ui.dart';
import 'package:vidaemdia/domain/medicamento.dart';
import 'package:vidaemdia/domain/agenda.dart';
import 'package:vidaemdia/domain/validador_medicamento.dart';
import 'package:vidaemdia/domain/registro_doses.dart';
import 'package:vidaemdia/data/repositorio_local.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VidaEmDia',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF286B50)),
      ),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(1.25)),
          child: child!,
        );
      },
      home: const TelaInicial(),
    );
  }
}

class TelaInicial extends StatefulWidget {
  const TelaInicial({super.key});

  @override
  State<TelaInicial> createState() => _TelaInicialState();
}

class _TelaInicialState extends State<TelaInicial> {
  final repositorio = RepositorioLocal();

  List<Medicamento> medicamentos = [];
  RegistroDoses registro = RegistroDoses();

  bool carregando = true;
  bool salvando = false;
  String? erro;

  @override
  void initState() {
    super.initState();
    carregarDados();
  }

  Future<void> carregarDados() async {
    try {
      final lista = await repositorio.carregarMedicamentos();
      final doses = await repositorio.carregarDoses();

      if (!mounted) return;

      setState(() {
        medicamentos = lista;
        registro = doses;
        carregando = false;
        erro = null;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        carregando = false;
        erro = 'Não foi possível carregar os dados.';
      });
    }
  }

  void mostrarMensagem(String mensagem) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(mensagem)));
  }

  Future<void> cadastrarMedicamento() async {
    final medicamento = await Navigator.push<Medicamento>(
      context,
      MaterialPageRoute(builder: (context) => const TelaCadastro()),
    );

    if (medicamento == null || !mounted) return;

    if (medicamentos.any(
      (m) => m.nome.toLowerCase() == medicamento.nome.toLowerCase(),
    )) {
      mostrarMensagem('Já existe um medicamento com esse nome.');
      return;
    }

    final novaLista = [...medicamentos, medicamento];

    setState(() => salvando = true);

    try {
      await repositorio.salvarMedicamentos(novaLista);

      if (!mounted) return;

      setState(() {
        medicamentos = novaLista;
      });

      mostrarMensagem('Medicamento cadastrado!');
    } catch (_) {
      if (mounted) {
        mostrarMensagem('Não foi possível salvar o medicamento.');
      }
    } finally {
      if (mounted) {
        setState(() => salvando = false);
      }
    }
  }

  Future<void> confirmarDose(String nome, String horario, DateTime dia) async {
    if (salvando || registro.jaConfirmada(nome, horario, dia)) {
      return;
    }

    final novoRegistro = RegistroDoses.fromList(registro.toList());

    novoRegistro.confirmar(nome, horario, dia);

    setState(() => salvando = true);

    try {
      await repositorio.salvarDoses(novoRegistro);

      if (!mounted) return;

      setState(() {
        registro = novoRegistro;
      });

      mostrarMensagem('Dose registrada com sucesso!');
    } catch (_) {
      if (mounted) {
        mostrarMensagem('Não foi possível registrar a dose.');
      }
    } finally {
      if (mounted) {
        setState(() => salvando = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final hoje = DateTime.now();

    final agenda = Agenda.doDia(medicamentos, hoje);

    return Scaffold(
      appBar: AppBar(
        title: const Text('VidaEmDia'),
        backgroundColor: const Color(0xFF286B50),
        foregroundColor: Colors.white,
      ),
      body: carregando
          ? const Center(child: CircularProgressIndicator())
          : erro != null
          ? Center(child: Text(erro!))
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Remédios de hoje',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text('${hoje.day}/${hoje.month}/${hoje.year}'),
                  const SizedBox(height: 20),
                  Expanded(
                    child: agenda.isEmpty
                        ? const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.medication_outlined,
                                  size: 70,
                                  color: Colors.grey,
                                ),
                                SizedBox(height: 16),
                                Text(
                                  'Nenhum medicamento para hoje.',
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Cadastre um medicamento para começar.',
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            itemCount: agenda.length,
                            itemBuilder: (context, index) {
                              final item = agenda[index];
                              final nome = item.medicamento.nome;
                              final horario = item.horario;

                              final tomada = registro.jaConfirmada(
                                nome,
                                horario,
                                hoje,
                              );

                              return Card(
                                margin: const EdgeInsets.only(bottom: 12),
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        horario,
                                        style: const TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(nome),
                                      const SizedBox(height: 8),
                                      Text(
                                        tomada ? 'Dose confirmada' : 'Pendente',
                                        style: TextStyle(
                                          color: tomada
                                              ? Colors.green.shade800
                                              : Colors.orange.shade900,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      SizedBox(
                                        width: double.infinity,
                                        height: 52,
                                        child: FilledButton.icon(
                                          onPressed: tomada || salvando
                                              ? null
                                              : () => confirmarDose(
                                                  nome,
                                                  horario,
                                                  hoje,
                                                ),
                                          icon: Icon(
                                            tomada
                                                ? Icons.check_circle
                                                : Icons.check,
                                          ),
                                          label: Text(
                                            tomada ? 'Confirmado' : 'Tomei',
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: FilledButton.icon(
                      onPressed: salvando ? null : cadastrarMedicamento,
                      icon: const Icon(Icons.add),
                      label: const Text('Novo medicamento'),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Este aplicativo não substitui orientação médica.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                ],
              ),
            ),
    );
  }
}

class TelaCadastro extends StatefulWidget {
  const TelaCadastro({super.key});

  @override
  State<TelaCadastro> createState() => _TelaCadastroState();
}

class _TelaCadastroState extends State<TelaCadastro> {
  final formulario = GlobalKey<FormState>();
  final nomeController = TextEditingController();
  final duracaoController = TextEditingController();

  final List<String> horarios = [];

  @override
  void dispose() {
    nomeController.dispose();
    duracaoController.dispose();
    super.dispose();
  }

  Future<void> adicionarHorario() async {
    final horario = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 8, minute: 0),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
          child: child!,
        );
      },
    );

    if (horario == null || !mounted) return;

    final hora = horario.hour.toString().padLeft(2, '0');
    final minuto = horario.minute.toString().padLeft(2, '0');
    final valor = '$hora:$minuto';

    if (!horarios.contains(valor)) {
      setState(() {
        horarios.add(valor);
        horarios.sort();
      });
    }
  }

  void salvar() {
    if (!formulario.currentState!.validate()) return;

    if (!ValidadorMedicamento.horariosValidos(horarios)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Adicione pelo menos um horário.')),
      );
      return;
    }

    final medicamento = Medicamento(
      nome: nomeController.text.trim(),
      horarios: List<String>.from(horarios),
      inicio: DateTime.now(),
      duracaoDias: int.parse(duracaoController.text),
    );

    Navigator.pop(context, medicamento);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Novo medicamento'),
        backgroundColor: const Color(0xFF286B50),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formulario,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Dados do medicamento',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: nomeController,
                decoration: const InputDecoration(
                  labelText: 'Nome do medicamento',
                  border: OutlineInputBorder(),
                ),
                validator: (valor) {
                  if (!ValidadorMedicamento.nomeValido(valor ?? '')) {
                    return 'Informe o nome.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: duracaoController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Duração em dias',
                  border: OutlineInputBorder(),
                ),
                validator: (valor) {
                  final dias = int.tryParse(valor ?? '');

                  if (dias == null || dias <= 0) {
                    return 'Informe uma duração válida.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              const Text(
                'Horários',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: horarios.map((horario) {
                  return InputChip(
                    label: Text(horario),
                    onDeleted: () {
                      setState(() {
                        horarios.remove(horario);
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: adicionarHorario,
                  icon: const Icon(Icons.access_time),
                  label: const Text('Adicionar horário'),
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 58,
                child: FilledButton(
                  onPressed: salvar,
                  child: const Text('Salvar medicamento'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
