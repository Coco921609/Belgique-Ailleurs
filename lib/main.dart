import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'ouverture.dart';

void main() async {
  // Nécessaire avant d'appeler des services natifs (comme l'orientation)
  WidgetsFlutterBinding.ensureInitialized();

  // Force l'application à rester en mode portrait uniquement
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Belgique Ailleurs',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // Page de démarrage importée depuis ouverture.dart
      home: const Ouverture(),
    );
  }
}
