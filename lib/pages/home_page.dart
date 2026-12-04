import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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
              const Icon(Icons.park, size:96, color:Color.fromARGB(255, 74, 191, 78)),
              const SizedBox(height: 16),
              Text(
                'Conheça o Cerrado e suas espécies!',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'O Cerrado é o segundo maior bioma do Brasil, conhecido por sua biodiversidade única e paisagens deslumbrantes. Explore as espécies de fauna e flora que habitam essa região e descubra a importância da conservação ambiental.',
                textAlign: TextAlign.center,
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
