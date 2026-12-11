import 'package:material_ui/material_ui.dart';
import 'package:cerradovivo/models/clima.dart';
import 'package:cerradovivo/services/clima_service.dart';

class ClimaPage extends StatefulWidget {
  const ClimaPage({super.key});

  @override
  State<ClimaPage> createState() => _ClimaPageState();
}

class _ClimaPageState extends State<ClimaPage> {
  final _service = ClimaService();
  static const _cidades = [
    (nome: 'Brasília-DF', latitude: -15.78, longitude: -47.93),
    (nome: 'Goiânia-GO', latitude: -16.68, longitude: -49.25),
    (nome: 'Cuiabá-MT', latitude: -15.60, longitude: -56.10),
    (nome: 'Campo Grande-MS', latitude: -20.47, longitude: -54.62),
    (nome: 'Palmas-TO', latitude: -10.18, longitude: -48.33),
  ];
  int _cidadeIndex = 0;
  late Future<Clima> _future;

  Future<Clima> _buscarClima() {
    final cidade = _cidades[_cidadeIndex];
    return _service.buscar(
      latitude: cidade.latitude,
      longitude: cidade.longitude,
    );
  }

  @override
  void initState() {
    super.initState();
    _future = _buscarClima();
  }

  void recarregar() => setState(() {
    _future = _buscarClima();
  });

  // Faixas de referência - Defesa Civil - Período Seco
  (String, Color) _alerta(int u) {
    if (u < 12) return ('Emergência: umidade crítica', Colors.red);
    if (u < 20) return ('Alerta: evite atividades físicas', Colors.orange);
    if (u < 30) return ('Atenção: hidate-se', Colors.yellow);
    return ('Umidade adequada', Colors.green);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clima no Cerrado'),
        actions: [
          IconButton(
            tooltip: 'Atualizar',
            onPressed: recarregar,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: DropdownButtonFormField<int>(
              initialValue: _cidadeIndex,
              decoration: const InputDecoration(
                labelText: 'Cidade',
                border: OutlineInputBorder(),
              ),
              items: [
                for (var i = 0; i < _cidades.length; i++)
                  DropdownMenuItem(value: i, child: Text(_cidades[i].nome)),
              ],
              onChanged: (index) {
                if (index == null || index == _cidadeIndex) return;
                setState(() {
                  _cidadeIndex = index;
                  _future = _buscarClima();
                });
              },
            ),
          ),
          Expanded(
            child: FutureBuilder<Clima>(
              future: _future,
              builder: (context, snap) {
                // 1 - Carregando
                if (snap.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                // 2 - Erro
                if (snap.hasError) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.cloud_off, size: 48),
                        const SizedBox(height: 8),
                        const Text('Não foi possível carregar os dados'),
                        TextButton(
                          onPressed: recarregar,
                          child: const Text('Tentar novamente'),
                        ),
                      ],
                    ),
                  );
                }
                // 3 - Sucesso
                final c = snap.data!;
                final (mensagem, cor) = _alerta(c.umidade);
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.water_drop, size: 64, color: cor),
                      Text(
                        '${c.umidade}%',
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                      Text(
                        'Umidade relativa - '
                        '${c.temperatura.toStringAsFixed(1)} ºC',
                      ),
                      const SizedBox(height: 16),
                      Chip(
                        label: Text(mensagem),
                        backgroundColor: cor.withValues(alpha: 0.15),
                      ),
                      const SizedBox(height: 8),
                      Text('Local: ${_cidades[_cidadeIndex].nome}'),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
