import 'package:flutter/material.dart';
import '../lib/ouverture.dart';
import '../lib/accueil.dart';
import '../lib/parametres.dart';
import '../lib/sahara_de_lommel.dart';
import '../lib/mechelse.dart';
import '../lib/Bois de Hal.dart';
import '../lib/Hautes Fagnes.dart';
import '../lib/Cascade du Bayehon.dart';
import '../lib/Vallée du Ninglinspo.dart';
import '../lib/Semois.dart';
import '../lib/fondry.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await chargerMemoire();
  langueActuelle.value = 'fr';

  final screen = Uri.base.queryParameters['screen'] ?? 'language';
  const prenom = 'Coco';
  const avatar = '👨';

  final Widget page = switch (screen) {
    'language' => const ChoixLangue(),
    'presentation' => const Presentation(),
    'profile' => const PageProfil(),
    'welcome' => const Bienvenue(prenom: prenom, emoji: avatar),
    'home' => const Accueil(prenom: prenom, emoji: avatar),
    'settings' => const PageParametres(prenom: prenom, emoji: avatar),
    'lommel' => const PageSaharaDeLommel(),
    'mechelse' => const PageMechelseHeide(),
    'hallerbos' => const PageBoisDeHal(),
    'high-fens' => const PageHautesFagnes(),
    'bayehon' => const PageCascadeDuBayehon(),
    'ninglinspo' => const PageValleeDuNinglinspo(),
    'semois' => const PageSemois(),
    'fondry' => const PageFondry(),
    _ => const ChoixLangue(),
  };

  runApp(MaterialApp(
    title: 'Belgique Ailleurs – captures des écrans',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFFD4AF37),
        secondary: Color(0xFFD4AF37),
        surface: Color(0xFF161616),
      ),
      scaffoldBackgroundColor: const Color(0xFF161616),
    ),
    home: page,
  ));
}
