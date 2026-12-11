import 'package:cerradovivo/pages/clima_page.dart';
import 'package:cerradovivo/pages/especie_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cerradovivo/pages/novo_avistamento_page.dart';
import 'package:cerradovivo/pages/meus_avistamentos_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _abrir(BuildContext context, Widget pagina) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => pagina));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cerrado Vivo')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              const Icon(
                Icons.park,
                size: 96,
                color: Color.fromARGB(255, 220, 234, 27),
              ),
              const SizedBox(height: 16),
              Text(
                'Conheça o cerrado e suas espécies.',
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'A Savana mais biodiversa do mundo e berço das águas do Brasil.',
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: () => _abrir(context, const EspeciesPage()),
                icon: const Icon(Icons.search),
                label: const Text('Explorar Espécies'),
              ),
              const SizedBox(height: 8),
              FilledButton.icon(
                onPressed: () => _abrir(context, const NovoAvistamentoPage()),
                icon: const Icon(Icons.add),
                label: const Text('Registrar avistamento'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () => _abrir(context, const MeusAvistamentosPage()),
                icon: const Icon(Icons.list),
                label: const Text('Meus avistamentos'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () => _abrir(context, const ClimaPage()),
                icon: const Icon(Icons.water_drop),
                label: const Text('Clima e Umidade'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
