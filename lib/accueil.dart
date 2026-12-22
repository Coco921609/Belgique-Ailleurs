import 'package:flutter/material.dart';
import 'ouverture.dart';
import 'parametres.dart';
import 'favoris.dart';
import 'sahara_de_lommel.dart';
import 'mechelse.dart';
import 'Semois.dart';
import 'fondry.dart';
import 'Cascade du Bayehon.dart';
import 'Vallée du Ninglinspo.dart';
import 'Bois de Hal.dart';
import 'Hautes Fagnes.dart';
import 'dart:math' show Random, cos, sin, pi;
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'premium.dart';

const String kTitrePage = 'Merveilles de Belgique';
const String kCarteBelgique = 'assets/carte_belgique.png';

// Proportions de la carte (image 1200 x 993 px) : les points sont placés en % de cette image
const double kRatioCarte = 1200 / 993;

// Textes propres à l'accueil (5 langues)
const Map<String, Map<String, String>> _textes = {
  'fr': {
    'bonjour': 'Bonjour',
    'menu': 'Menu',
    'accueil': 'Accueil',
    'favoris': 'Favoris',
    'parametres': 'Paramètres',
    'langue': 'Langue',
    'profil': 'Mon profil',
    'decouvrir': 'Découvrir',
    'lieux': 'lieux',
    'carte': 'Carte des endroits',
    'toucher': 'Touche un point doré pour découvrir',
    'homme': 'Homme',
    'femme': 'Femme',
    'choisir': 'Choisis ton avatar',
    'valider': 'Valider',
    'jeu': 'Jeu',
    'idees': 'Idées voyage',
  },
  'en': {
    'bonjour': 'Hello',
    'menu': 'Menu',
    'accueil': 'Home',
    'favoris': 'Favorites',
    'parametres': 'Settings',
    'langue': 'Language',
    'profil': 'My profile',
    'decouvrir': 'Explore',
    'lieux': 'places',
    'carte': 'Map of places',
    'toucher': 'Tap a golden dot to explore',
    'homme': 'Man',
    'femme': 'Woman',
    'choisir': 'Choose your avatar',
    'valider': 'Save',
    'jeu': 'Game',
    'idees': 'Travel ideas',
  },
  'nl': {
    'bonjour': 'Hallo',
    'menu': 'Menu',
    'accueil': 'Home',
    'favoris': 'Favorieten',
    'parametres': 'Instellingen',
    'langue': 'Taal',
    'profil': 'Mijn profiel',
    'decouvrir': 'Ontdekken',
    'lieux': 'plekken',
    'carte': 'Kaart van de plaatsen',
    'toucher': 'Tik op een gouden stip om te ontdekken',
    'homme': 'Man',
    'femme': 'Vrouw',
    'choisir': 'Kies je avatar',
    'valider': 'Bevestigen',
    'jeu': 'Spel',
    'idees': 'Reisideeën',
  },
  'de': {
    'bonjour': 'Hallo',
    'menu': 'Menü',
    'accueil': 'Startseite',
    'favoris': 'Favoriten',
    'parametres': 'Einstellungen',
    'langue': 'Sprache',
    'profil': 'Mein Profil',
    'decouvrir': 'Entdecken',
    'lieux': 'Orte',
    'carte': 'Karte der Orte',
    'toucher': 'Tippe auf einen goldenen Punkt zum Entdecken',
    'homme': 'Mann',
    'femme': 'Frau',
    'choisir': 'Wähle deinen Avatar',
    'valider': 'Bestätigen',
    'jeu': 'Spiel',
    'idees': 'Reiseideen',
  },
  'ar': {
    'bonjour': 'مرحبا',
    'menu': 'القائمة',
    'accueil': 'الرئيسية',
    'favoris': 'المفضلة',
    'parametres': 'الإعدادات',
    'langue': 'اللغة',
    'profil': 'ملفي الشخصي',
    'decouvrir': 'اكتشف',
    'lieux': 'أماكن',
    'carte': 'خريطة الأماكن',
    'toucher': 'اضغط على نقطة ذهبية لاكتشاف المكان',
    'homme': 'رجل',
    'femme': 'امرأة',
    'choisir': 'اختر صورتك الرمزية',
    'valider': 'تأكيد',
    'jeu': 'اللعبة',
    'idees': 'أفكار السفر',
  },
};

String _a(String cle) => _textes[langueActuelle.value]![cle]!;

String _titrePage() => const {
  'fr': 'Merveilles de Belgique',
  'en': 'Wonders of Belgium',
  'nl': 'Wonderen van België',
  'de': 'Wunder Belgiens',
  'ar': 'عجائب بلجيكا',
}[langueActuelle.value] ?? 'Merveilles de Belgique';

// Traductions des noms et descriptions des lieux affichés sur la carte et les cartes.
const Map<String, Map<String, Map<String, String>>> _traductionsLieux = {
  'Sahara de Lommel': {
    'fr': {'titre': 'Sahara de Lommel', 'description': 'Vaste étendue de sable entourée de pins, surnommée le désert du Limbourg.'},
    'en': {'titre': 'Lommel Sahara', 'description': 'A vast stretch of sand surrounded by pine trees, nicknamed the Limburg Desert.'},
    'nl': {'titre': 'Sahara van Lommel', 'description': 'Een uitgestrekte zandvlakte omringd door dennenbomen, ook wel de Limburgse Sahara genoemd.'},
    'de': {'titre': 'Sahara von Lommel', 'description': 'Eine weite Sandfläche, umgeben von Kiefern und bekannt als Wüste von Limburg.'},
    'ar': {'titre': 'صحراء لوميل', 'description': 'مساحة شاسعة من الرمال تحيط بها أشجار الصنوبر، وتُعرف باسم صحراء ليمبورغ.'},
  },
  'Mechelse Heide – Maasmechelen': {
    'fr': {'titre': 'Mechelse Heide – Maasmechelen', 'description': 'Landes de bruyère et points de vue panoramiques dans le parc national.'},
    'en': {'titre': 'Mechelse Heath – Maasmechelen', 'description': 'Heather moorland and panoramic viewpoints in the national park.'},
    'nl': {'titre': 'Mechelse Heide – Maasmechelen', 'description': 'Uitgestrekte heidevelden en panoramische uitzichtpunten in het nationale park.'},
    'de': {'titre': 'Mechelse Heide – Maasmechelen', 'description': 'Heidelandschaften und Panoramablicke im Nationalpark.'},
    'ar': {'titre': 'مرتفعات ميخلس هايده – ماسميخلن', 'description': 'سهول من نبات الخلنج وإطلالات بانورامية داخل الحديقة الوطنية.'},
  },
  'Bois de Hal': {
    'fr': {'titre': 'Bois de Hal', 'description': 'Forêt célèbre pour son tapis de jacinthes bleues au printemps.'},
    'en': {'titre': 'Hallerbos', 'description': 'A forest famous for its carpet of bluebells in spring.'},
    'nl': {'titre': 'Hallerbos', 'description': 'Een bos dat bekendstaat om zijn tapijt van boshyacinten in de lente.'},
    'de': {'titre': 'Wald von Halle', 'description': 'Ein Wald, der im Frühling für seinen Teppich aus wilden Hasenglöckchen bekannt ist.'},
    'ar': {'titre': 'غابة هال', 'description': 'غابة تشتهر بسجادها من أزهار الجرس الزرقاء في فصل الربيع.'},
  },
  'Hautes Fagnes': {
    'fr': {'titre': 'Hautes Fagnes', 'description': 'Plateau sauvage de tourbières et de caillebotis au relief saisissant.'},
    'en': {'titre': 'High Fens', 'description': 'A wild plateau of peat bogs and wooden boardwalks with striking scenery.'},
    'nl': {'titre': 'Hoge Venen', 'description': 'Een ruig plateau met veengebieden en houten vlonderpaden in een indrukwekkend landschap.'},
    'de': {'titre': 'Hohes Venn', 'description': 'Eine wilde Hochebene mit Mooren und Holzstegen in eindrucksvoller Landschaft.'},
    'ar': {'titre': 'المرتفعات العالية', 'description': 'هضبة طبيعية تضم مستنقعات الخث وممرات خشبية وسط مناظر خلابة.'},
  },
  'Cascade du Bayehon': {
    'fr': {'titre': 'Cascade du Bayehon', 'description': 'L’une des plus hautes chutes d’eau de Belgique, nichée près de Malmedy.'},
    'en': {'titre': 'Bayehon Waterfall', 'description': 'One of Belgium’s highest waterfalls, nestled near Malmedy.'},
    'nl': {'titre': 'Waterval van Bayehon', 'description': 'Een van de hoogste watervallen van België, verscholen bij Malmedy.'},
    'de': {'titre': 'Wasserfall von Bayehon', 'description': 'Einer der höchsten Wasserfälle Belgiens, versteckt in der Nähe von Malmedy.'},
    'ar': {'titre': 'شلال بايهون', 'description': 'أحد أعلى الشلالات في بلجيكا، ويقع بالقرب من مالميدي.'},
  },
  'Vallée du Ninglinspo': {
    'fr': {'titre': 'Vallée du Ninglinspo', 'description': 'Rivière torrentielle et vasques naturelles au cœur des Ardennes.'},
    'en': {'titre': 'Ninglinspo Valley', 'description': 'A rushing river and natural pools in the heart of the Ardennes.'},
    'nl': {'titre': 'Ninglinspovallei', 'description': 'Een snelstromende rivier en natuurlijke waterpoelen in het hart van de Ardennen.'},
    'de': {'titre': 'Ninglinspo-Tal', 'description': 'Ein reißender Fluss und natürliche Wasserbecken im Herzen der Ardennen.'},
    'ar': {'titre': 'وادي نينغلينسبو', 'description': 'نهر سريع الجريان وبرك طبيعية في قلب منطقة الأردين.'},
  },
  'Vallée de la Semois': {
    'fr': {'titre': 'Vallée de la Semois', 'description': 'Méandres spectaculaires, crêtes boisées et panoramas emblématiques.'},
    'en': {'titre': 'Semois Valley', 'description': 'Spectacular meanders, wooded ridges and iconic panoramic views.'},
    'nl': {'titre': 'Semoisvallei', 'description': 'Indrukwekkende rivierbochten, beboste heuvelruggen en iconische panorama’s.'},
    'de': {'titre': 'Semois-Tal', 'description': 'Spektakuläre Flussschleifen, bewaldete Höhenzüge und eindrucksvolle Panoramen.'},
    'ar': {'titre': 'وادي سيموا', 'description': 'منعطفات نهرية خلابة وتلال غابية وإطلالات بانورامية مميزة.'},
  },
  'Fondry des Chiens': {
    'fr': {'titre': 'Fondry des Chiens', 'description': 'Impressionnant canyon calcaire surnommé le « Grand Canyon belge ».'},
    'en': {'titre': 'Fondry des Chiens', 'description': 'An impressive limestone canyon nicknamed the “Belgian Grand Canyon”.'},
    'nl': {'titre': 'Fondry des Chiens', 'description': 'Een indrukwekkende kalkstenen kloof die de “Belgische Grand Canyon” wordt genoemd.'},
    'de': {'titre': 'Fondry des Chiens', 'description': 'Eine beeindruckende Kalksteinschlucht, auch „belgischer Grand Canyon“ genannt.'},
    'ar': {'titre': 'فوندرى دي شين', 'description': 'أخدود جيري مهيب يُلقب باسم «غراند كانيون البلجيكي».'},
  },
};

String _lieuTexte(LieuBelge lieu, String champ) {
  final code = langueActuelle.value;
  return _traductionsLieux[lieu.titre]?[code]?[champ] ??
      _traductionsLieux[lieu.titre]?['fr']?[champ] ?? lieu.titre;
}

class LieuBelge {
  final String titre;
  final String categorie;
  final String image;
  final String description;
  final double x; // Position horizontale sur la carte (0.0 à 1.0)
  final double y; // Position verticale sur la carte (0.0 à 1.0)
  final Widget Function()? pageBuilder;

  const LieuBelge({
    required this.titre,
    required this.categorie,
    required this.image,
    required this.description,
    required this.x,
    required this.y,
    this.pageBuilder,
  });
}

void _ouvrirLieu(BuildContext context, LieuBelge lieu) {
  if (lieu.pageBuilder != null) {
    Navigator.of(context).push(fondu(lieu.pageBuilder!()));
  } else {
    montrerExplication(context, lieu.categorie);
  }
}

final List<LieuBelge> _lieuxBelges = [
  LieuBelge(
    titre: 'Sahara de Lommel',
    categorie: 'dunes',
    image: 'assets/4.jpg',
    description:
    'Vaste étendue de sable entourée de pins, surnommée le désert du Limbourg.',
    x: 0.685,
    y: 0.167,
    pageBuilder: () => const PageSaharaDeLommel(),
  ),
  LieuBelge(
    titre: 'Mechelse Heide – Maasmechelen',
    categorie: 'dunes',
    image: 'assets/6.webp',
    description:
    'Landes de bruyère et points de vue panoramiques dans le parc national.',
    x: 0.769,
    y: 0.280,
    pageBuilder: () => const PageMechelseHeide(),
  ),
  LieuBelge(
    titre: 'Bois de Hal',
    categorie: 'forets',
    image: 'assets/32.jpeg',
    description: 'Forêt célèbre pour son tapis de jacinthes bleues au printemps.',
    x: 0.455,
    y: 0.394,
    pageBuilder: () => const PageBoisDeHal(),
  ),
  LieuBelge(
    titre: 'Hautes Fagnes',
    categorie: 'forets',
    image: 'assets/36.jpg',
    description:
    'Plateau sauvage de tourbières et de caillebotis au relief saisissant.',
    x: 0.855,
    y: 0.475,
    pageBuilder: () => const PageHautesFagnes(),
  ),
  LieuBelge(
    titre: 'Cascade du Bayehon',
    categorie: 'cascades',
    image: 'assets/25.jpg',
    description:
    'L’une des plus hautes chutes d’eau de Belgique, nichée près de Malmedy.',
    x: 0.840,
    y: 0.540,
    pageBuilder: () => const PageCascadeDuBayehon(),
  ),
  LieuBelge(
    titre: 'Vallée du Ninglinspo',
    categorie: 'cascades',
    image: 'assets/28.webp',
    description:
    'Rivière torrentielle et vasques naturelles au cœur des Ardennes.',
    x: 0.785,
    y: 0.505,
    pageBuilder: () => const PageValleeDuNinglinspo(),
  ),
  LieuBelge(
    titre: 'Vallée de la Semois',
    categorie: 'lacs',
    image: 'assets/11.jpg',
    description:
    'Méandres spectaculaires, crêtes boisées et panoramas emblématiques.',
    x: 0.640,
    y: 0.799,
    pageBuilder: () => const PageSemois(),
  ),
  LieuBelge(
    titre: 'Fondry des Chiens',
    categorie: 'lacs',
    image: 'assets/20.jpg',
    description:
    'Impressionnant canyon calcaire surnommé le « Grand Canyon belge ».',
    x: 0.510,
    y: 0.690,
    pageBuilder: () => const PageFondry(),
  ),
];

List<LieuBelge> lieuxParCategorie(String categorie) =>
    _lieuxBelges.where((l) => l.categorie == categorie).toList();

const List<String> _avatarsHommes = [
  '👨', '👨‍🦰', '👨‍🦱', '👨‍🦳', '🧔', '👦', '🤵', '👨‍🚀', '👨‍✈️', '🧑‍💼', '🕵️‍♂️', '🥷',
];

const List<String> _avatarsFemmes = [
  '👩', '👩‍🦰', '👩‍🦱', '👩‍🦳', '👱‍♀️', '👰', '💃', '👸', '👩‍💻', '👩‍🎨', '👩‍🚀', '👩‍🔬',
];

const List<String> _avatars = [..._avatarsHommes, ..._avatarsFemmes];

List<String> _listeGenre(String genre) =>
    genre == 'homme' ? _avatarsHommes : _avatarsFemmes;

/// Les favoris dans l’ordre des clics : le numéro 1 est le premier cœur touché.
List<LieuBelge> _favorisDansLordre(Set<String> ids) => [
  for (final id in ids)
    for (final l in _lieuxBelges)
      if (l.titre == id) l,
];

Widget _boutonCoeurFavori(String titreLieu) {
  return ValueListenableBuilder<Set<String>>(
    valueListenable: favorisActuels,
    builder: (context, ids, _) {
      final bool actif = ids.contains(titreLieu);
      return Material(
        color: Colors.transparent,
        child: InkWell(
          customBorder: const CircleBorder(),
          splashFactory: NoSplash.splashFactory,
          overlayColor: const WidgetStatePropertyAll(Colors.transparent),
          onTap: () {
            basculerFavori(titreLieu);
            final String nom = _lieuTexte(_lieuxBelges.firstWhere((l) => l.titre == titreLieu), 'titre');
            final int numero = _favorisDansLordre(favorisActuels.value).indexWhere((l) => l.titre == titreLieu) + 1;
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(
                backgroundColor: kNuit,
                duration: const Duration(seconds: 2),
                content: Text(numero > 0 ? '❤️ $numero/${_lieuxBelges.length} · $nom' : '💔 $nom', style: texte(15, couleur: kOrClair)),
              ));
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: kNuit.withValues(alpha: 0.82),
              border: Border.all(
                color: actif ? kOr : Colors.white24,
                width: actif ? 1.6 : 1,
              ),
              boxShadow: actif
                  ? [
                BoxShadow(
                  color: kOr.withValues(alpha: 0.35),
                  blurRadius: 10,
                ),
              ]
                  : null,
            ),
            child: Icon(
              actif ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              size: 19,
              color: actif ? kOrClair : Colors.white70,
            ),
          ),
        ),
      );
    },
  );
}

/// Petite carte d’un endroit favori : photo, numéro, cœur et nom.
Widget _vignetteFavori(LieuBelge lieu, String numero, Color rose) {
  return TweenAnimationBuilder<double>(
    tween: Tween(begin: 0.6, end: 1),
    duration: const Duration(milliseconds: 450),
    curve: Curves.easeOutBack,
    builder: (context, echelle, child) => Transform.scale(scale: echelle, child: child),
    child: Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: kNuit,
        borderRadius: BorderRadius.circular(20),
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: rose.withValues(alpha: 0.7), width: 1.4),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Stack(children: [
          Image.asset(
            lieu.image,
            height: 96,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const SizedBox(
              height: 96,
              child: Icon(Icons.landscape_rounded, color: kOr, size: 36),
            ),
          ),
          PositionedDirectional(
            top: 8,
            start: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
              decoration: BoxDecoration(color: kNuit.withValues(alpha: 0.85), borderRadius: BorderRadius.circular(12)),
              child: Text(numero, textDirection: TextDirection.ltr,
                  style: texte(12, couleur: kOrClair, poids: FontWeight.w700)),
            ),
          ),
          PositionedDirectional(
            top: 6,
            end: 6,
            child: GestureDetector(
              onTap: () => basculerFavori(lieu.titre),
              child: CircleAvatar(
                radius: 15,
                backgroundColor: kNuit.withValues(alpha: 0.85),
                child: Icon(Icons.favorite_rounded, color: rose, size: 17),
              ),
            ),
          ),
        ]),
        SizedBox(
          height: 52,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Center(
              child: Text(_lieuTexte(lieu, 'titre'),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: texte(12.5, couleur: kIvoire, poids: FontWeight.w600)),
            ),
          ),
        ),
      ]),
    ),
  );
}

/// Tout ajouter ou tout retirer : un cœur par lieu, qui se remplit.
Widget _boutonsToutFavoris() {
  const Color rose = Color(0xFFFF5C7A);
  return ValueListenableBuilder<Set<String>>(
    valueListenable: favorisActuels,
    builder: (context, ids, _) {
      final int total = _lieuxBelges.length;
      final List<LieuBelge> choisis = _favorisDansLordre(ids);
      final int n = choisis.length;
      Widget pilule(IconData icone, String libelle, List<Color> fond, VoidCallback? action) => Opacity(
        opacity: action == null ? 0.35 : 1,
        child: DecoratedBox(
          decoration: BoxDecoration(gradient: LinearGradient(colors: fond), borderRadius: BorderRadius.circular(30)),
          child: TextButton.icon(
            style: TextButton.styleFrom(
              splashFactory: NoSplash.splashFactory,
              overlayColor: Colors.transparent,
              foregroundColor: Colors.white,
              disabledForegroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 52),
            ),
            onPressed: action,
            icon: Icon(icone),
            label: Text(libelle, style: texte(15, couleur: Colors.white, poids: FontWeight.w700)),
          ),
        ),
      );
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            begin: Alignment.topLeft, end: Alignment.bottomRight,
            colors: [Color(0xFF4A1632), kNuit],
          ),
          border: Border.all(color: rose.withValues(alpha: 0.6)),
          boxShadow: [BoxShadow(color: rose.withValues(alpha: 0.25), blurRadius: 30, offset: const Offset(0, 10))],
        ),
        child: Column(children: [
          Text(_tr('Mes coups de cœur|My favorites|Mijn favorieten|Meine Favoriten|مفضلتي'),
              textAlign: TextAlign.center, style: titre(26, couleur: kOrClair)),
          const SizedBox(height: 12),
          // Le compteur, juste après le titre
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [rose, Color(0xFFE08A2E)]),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [BoxShadow(color: rose.withValues(alpha: 0.45), blurRadius: 16)],
            ),
            child: Row(mainAxisSize: MainAxisSize.min, textDirection: TextDirection.ltr, children: [
              const Icon(Icons.favorite_rounded, color: Colors.white, size: 20),
              const SizedBox(width: 8),
              Text('$n/$total', style: titre(22, couleur: Colors.white)),
            ]),
          ),
          const SizedBox(height: 14),
          // Les cœurs, sur deux rangées
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 232),
            child: Wrap(alignment: WrapAlignment.center, spacing: 4, runSpacing: 4, children: [
              for (final l in _lieuxBelges)
                IconButton(
                  style: ButtonStyle(
                    splashFactory: NoSplash.splashFactory,
                    overlayColor: const WidgetStatePropertyAll(Colors.transparent),
                    backgroundColor: WidgetStatePropertyAll(
                        ids.contains(l.titre) ? rose.withValues(alpha: 0.18) : Colors.white10),
                    fixedSize: const WidgetStatePropertyAll(Size(52, 52)),
                  ),
                  tooltip: _lieuTexte(l, 'titre'),
                  onPressed: () => basculerFavori(l.titre),
                  icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 350),
                    transitionBuilder: (child, a) => ScaleTransition(scale: a, child: child),
                    child: Icon(
                      ids.contains(l.titre) ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                      key: ValueKey(ids.contains(l.titre)),
                      color: ids.contains(l.titre) ? rose : Colors.white38,
                      size: 28,
                    ),
                  ),
                ),
            ]),
          ),
          const SizedBox(height: 14),
          if (n == 0)
            Text(_tr('Touche un cœur|Tap a heart|Tik op een hartje|Tippe auf ein Herz|اضغط على قلب'),
                style: texte(13, couleur: Colors.white70)),
          // Les endroits choisis arrivent un par un, sur deux colonnes
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            alignment: Alignment.topCenter,
            child: LayoutBuilder(builder: (context, box) {
              final double largeur = (box.maxWidth - 10) / 2;
              return SizedBox(
                width: box.maxWidth,
                child: Wrap(spacing: 10, runSpacing: 10, children: [
                  for (final (i, l) in choisis.indexed)
                    SizedBox(
                      key: ValueKey(l.titre),
                      width: largeur,
                      child: _vignetteFavori(l, '${i + 1}/$total', rose),
                    ),
                ]),
              );
            }),
          ),
          const SizedBox(height: 16),
          pilule(
            Icons.favorite_rounded,
            _tr('Tout ajouter|Add all|Alles toevoegen|Alle hinzufügen|إضافة الكل'),
            const [rose, Color(0xFFE08A2E)],
            n == total ? null : () => favorisActuels.value = {...ids, for (final l in _lieuxBelges) l.titre},
          ),
          const SizedBox(height: 10),
          pilule(
            Icons.heart_broken_rounded,
            _tr('Tout retirer|Remove all|Alles verwijderen|Alle entfernen|إزالة الكل'),
            const [Colors.white24, Colors.white10],
            ids.isEmpty ? null : () => favorisActuels.value = <String>{},
          ),
        ]),
      );
    },
  );
}

// Explication : (icône, titre, texte), chaque texte en fr|en|nl|de|ar
const List<(IconData, String, String)> _raisonsWallonie = [
  (Icons.layers_rounded,
  'Un sous-sol différent|A different ground|Een andere ondergrond|Ein anderer Untergrund|أرض مختلفة',
  'Tout commence sous nos pieds. Une grande partie de la Wallonie repose sur des roches très anciennes et dures : schistes, grès et calcaires, surtout en Ardenne. Ces roches résistent différemment à l’eau et au temps, ce qui crée des crêtes, des creux et des parois rocheuses. La Flandre, elle, est surtout couverte de sables et d’argiles tendres, déposés par d’anciennes mers et par les rivières. Ce sol meuble donne des paysages plus doux et plus plats, avec de larges horizons.|'
      'It all starts underfoot. Much of Wallonia rests on very old, hard rock such as slate, sandstone and limestone, especially in the Ardennes. These rocks resist water and time in different ways, which creates ridges, hollows and rocky cliffs. Flanders, by contrast, is mostly covered by soft sand and clay left by ancient seas and rivers. This loose ground gives gentler, flatter landscapes with wide horizons.|'
      'Alles begint onder onze voeten. Een groot deel van Wallonië rust op heel oud en hard gesteente, zoals leisteen, zandsteen en kalksteen, vooral in de Ardennen. Die gesteenten weerstaan water en tijd op verschillende manieren, waardoor kammen, laagtes en rotswanden ontstaan. Vlaanderen is vooral bedekt met zacht zand en klei, achtergelaten door oude zeeën en rivieren. Die losse bodem geeft zachtere, vlakkere landschappen met wijde horizonten.|'
      'Alles beginnt unter unseren Füßen. Große Teile Walloniens ruhen auf sehr altem, hartem Gestein wie Schiefer, Sandstein und Kalkstein, vor allem in den Ardennen. Diese Gesteine trotzen Wasser und Zeit unterschiedlich gut, so entstehen Kämme, Senken und Felswände. Flandern dagegen ist meist von weichem Sand und Ton bedeckt, den alte Meere und Flüsse hinterlassen haben. Dieser lockere Boden ergibt sanftere, flachere Landschaften mit weitem Horizont.|'
      'يبدأ كل شيء تحت أقدامنا. فجزء كبير من والونيا يقوم على صخور قديمة جدا وصلبة مثل الأردواز والحجر الرملي والحجر الجيري، خاصة في الأردين. وتقاوم هذه الصخور الماء والزمن بطرق مختلفة، فتتشكل القمم والمنخفضات والجروف الصخرية. أما فلاندرز فتغطيها غالبا رمال وطين لين خلفتها بحار وأنهار قديمة، وهذه التربة الرخوة تمنحها مناظر أكثر هدوءا واستواء وآفاقا واسعة.'),
  (Icons.terrain_rounded,
  'Du relief et des vallées|Hills and valleys|Reliëf en valleien|Höhen und Täler|مرتفعات ووديان',
  'Il y a très longtemps, les roches ardennaises ont été plissées, comme un tapis que l’on pousse. Bien plus tard, le massif s’est soulevé à nouveau, et les rivières ont dû creuser toujours plus profond pour continuer leur chemin. C’est ainsi que sont nés les vallées encaissées, les grands méandres et les points de vue sur la forêt. Pour le voyageur, chaque virage de la route peut offrir un nouveau panorama, comme le long de la Semois ou de l’Ourthe.|'
      'A very long time ago the Ardennes rocks were folded, like a rug being pushed. Much later the massif rose again, and the rivers had to cut ever deeper to keep flowing. That is how steep valleys, great bends and viewpoints over the forest were born. For travellers, every turn in the road can reveal a new panorama, as along the Semois or the Ourthe.|'
      'Heel lang geleden werden de gesteenten van de Ardennen geplooid, als een tapijt dat je opduwt. Veel later rees het massief opnieuw en moesten de rivieren zich steeds dieper insnijden om te blijven stromen. Zo ontstonden diepe valleien, grote rivierbochten en uitzichtpunten over het bos. Voor de reiziger kan elke bocht in de weg een nieuw panorama bieden, zoals langs de Semois of de Ourthe.|'
      'Vor sehr langer Zeit wurden die Gesteine der Ardennen gefaltet, wie ein Teppich, den man zusammenschiebt. Viel später hob sich das Massiv erneut, und die Flüsse mussten sich immer tiefer eingraben, um weiterzufließen. So entstanden tiefe Täler, große Schleifen und Aussichtspunkte über den Wald. Für Reisende kann jede Kurve ein neues Panorama bieten, etwa entlang der Semois oder der Ourthe.|'
      'منذ زمن سحيق انطوت صخور الأردين مثل سجادة تُدفع من طرفها. وبعد ذلك بوقت طويل ارتفعت الكتلة الجبلية من جديد، فاضطرت الأنهار إلى الحفر أعمق فأعمق لتواصل جريانها. وهكذا نشأت الوديان العميقة والمنعطفات الكبيرة ونقاط المشاهدة المطلة على الغابة. وقد يكشف كل منعطف في الطريق للمسافر منظرا جديدا، كما على ضفاف سيموا أو أورت.'),
  (Icons.water_rounded,
  'Rivières, cascades et grottes|Rivers, waterfalls and caves|Rivieren, watervallen en grotten|Flüsse, Wasserfälle und Höhlen|أنهار وشلالات وكهوف',
  'En Wallonie, l’eau descend des hauteurs avec de l’élan. Elle forme des torrents, des vasques et des cascades, comme au Ninglinspo ou au Bayehon. Dans les régions calcaires, elle s’infiltre dans la roche et la dissout peu à peu : on découvre alors des grottes, des rivières souterraines et des gouffres. Les grottes de Han et le Fondry des Chiens montrent bien ce travail patient de l’eau.|'
      'In Wallonia water rushes down from the heights. It forms torrents, natural pools and waterfalls, as at the Ninglinspo or the Bayehon. In limestone areas it seeps into the rock and slowly dissolves it, creating caves, underground rivers and chasms. The Han Caves and the Fondry des Chiens show this patient work of water.|'
      'In Wallonië stroomt het water met vaart van de hoogten. Het vormt beken, natuurlijke poelen en watervallen, zoals aan de Ninglinspo of de Bayehon. In kalkstreken dringt het in de rots en lost die langzaam op: zo ontstaan grotten, ondergrondse rivieren en kloven. De grotten van Han en de Fondry des Chiens tonen dat geduldige werk van het water.|'
      'In Wallonien stürzt das Wasser mit Schwung von den Höhen. Es bildet Wildbäche, natürliche Becken und Wasserfälle, wie am Ninglinspo oder am Bayehon. In Kalkgebieten dringt es ins Gestein ein und löst es langsam auf: So entstehen Höhlen, unterirdische Flüsse und Schlünde. Die Grotten von Han und der Fondry des Chiens zeigen diese geduldige Arbeit des Wassers.|'
      'في والونيا تنحدر المياه من المرتفعات باندفاع، فتشكل السيول والبرك الطبيعية والشلالات، كما في نينغلينسبو وبايهون. وفي المناطق الجيرية تتسرب إلى الصخر وتذيبه ببطء، فتظهر الكهوف والأنهار الجوفية والهوات. وتُظهر مغارات هان وفوندري دي شين هذا العمل الصبور للماء.'),
  (Icons.explore_rounded,
  'Des régions très différentes|Very different regions|Heel verschillende streken|Sehr unterschiedliche Gegenden|مناطق متنوعة جدا',
  'La Wallonie ne se résume pas à l’Ardenne. Le Condroz alterne les crêtes boisées et les creux cultivés. La Famenne s’étend comme une large dépression aux horizons ouverts. Le pays de Herve est connu pour ses prairies et ses haies. Tout au sud, la Gaume offre un climat plus doux et des villages de pierre aux teintes chaudes. En quelques trajets, on a l’impression de changer complètement de décor.|'
      'Wallonia is more than the Ardennes. The Condroz alternates wooded ridges and farmed hollows. The Famenne spreads out as a broad lowland with open horizons. The Herve country is known for its meadows and hedgerows. In the far south, the Gaume has a milder climate and villages of warm coloured stone. A short drive can feel like a complete change of scenery.|'
      'Wallonië is meer dan de Ardennen. De Condroz wisselt beboste ruggen af met bewerkte laagtes. De Famenne ligt als een brede laagte met open horizonten. Het Land van Herve is bekend om zijn weiden en hagen. Helemaal in het zuiden biedt de Gaume een zachter klimaat en dorpen in warmgekleurde steen. Na een korte rit lijkt het decor helemaal veranderd.|'
      'Wallonien ist mehr als die Ardennen. Im Condroz wechseln bewaldete Rücken mit bewirtschafteten Senken. Die Famenne breitet sich als weite Niederung mit offenem Horizont aus. Das Herver Land ist für seine Wiesen und Hecken bekannt. Ganz im Süden bietet die Gaume ein milderes Klima und Dörfer aus warmfarbigem Stein. Schon eine kurze Fahrt wirkt wie ein völliger Kulissenwechsel.|'
      'والونيا ليست الأردين فقط. ففي كوندروز تتعاقب القمم المشجرة والمنخفضات المزروعة، وتمتد فامين كمنخفض واسع ذي آفاق مفتوحة، ويُعرف إقليم هرف بمروجه وسياجاته النباتية. وفي أقصى الجنوب تتميز غوم بمناخ ألطف وقرى حجرية دافئة الألوان. وبعد رحلة قصيرة تشعر كأن المشهد تغير تماما.'),
  (Icons.forest_rounded,
  'Beaucoup plus de forêts|Far more forests|Veel meer bos|Viel mehr Wald|غابات أكثر بكثير',
  'La grande majorité des forêts belges se trouve en Wallonie. En Ardenne, les sols pauvres, les pentes et le climat rude convenaient mal aux grandes cultures : la forêt y est restée ou a été replantée. On y marche sous les hêtres, les chênes et les épicéas, avec parfois des cerfs et des sangliers. Plus haut, les Hautes Fagnes offrent des tourbières et de la lande, avec une ambiance presque nordique.|'
      'Most of Belgium’s forests are in Wallonia. In the Ardennes, poor soils, slopes and a harsh climate suited large crops badly, so forest stayed or was replanted. You walk beneath beech, oak and spruce, sometimes with deer and wild boar nearby. Higher up, the High Fens offer peat bogs and moorland with an almost northern feel.|'
      'Het grootste deel van het Belgische bos ligt in Wallonië. In de Ardennen waren de arme bodems, de hellingen en het ruwe klimaat slecht voor grote akkers: het bos bleef of werd herplant. Je wandelt onder beuken, eiken en sparren, soms met herten en everzwijnen in de buurt. Hogerop bieden de Hoge Venen veen en heide met een bijna noordse sfeer.|'
      'Der Großteil der belgischen Wälder liegt in Wallonien. In den Ardennen eigneten sich die armen Böden, die Hänge und das raue Klima schlecht für großflächigen Ackerbau: Der Wald blieb oder wurde neu gepflanzt. Man wandert unter Buchen, Eichen und Fichten, manchmal mit Hirschen und Wildschweinen in der Nähe. Weiter oben bietet das Hohe Venn Moore und Heide mit beinahe nordischer Stimmung.|'
      'توجد معظم غابات بلجيكا في والونيا. ففي الأردين لم تكن التربة الفقيرة والمنحدرات والمناخ القاسي ملائمة للزراعة الواسعة، فبقيت الغابة أو أعيد غرسها. تمشي فيها تحت أشجار الزان والبلوط والتنوب، وقد تقترب منك الأيائل والخنازير البرية. وفي الأعلى تقدم المرتفعات العالية مستنقعات الخث والأراضي البرية بأجواء تكاد تكون شمالية.'),
  (Icons.nature_people_rounded,
  'Plus de place pour la nature|More room for nature|Meer ruimte voor de natuur|Mehr Platz für die Natur|مساحة أوسع للطبيعة',
  'La Wallonie est moins densément peuplée que la Flandre, surtout dans le sud. Les villages sont plus espacés, et de vastes étendues de bois et de prairies restent d’un seul tenant. En Flandre, les villes, les routes, les cultures et les activités sont plus rapprochées, et les espaces naturels forment souvent des îlots. Pour une longue randonnée loin du bruit, le sud du pays offre donc plus de choix.|'
      'Wallonia is less densely populated than Flanders, especially in the south. Villages are further apart, and large stretches of woods and meadows remain unbroken. In Flanders, towns, roads, farming and business are closer together, so natural areas often form islands. For a long hike far from noise, the south of the country therefore offers more choice.|'
      'Wallonië is minder dichtbevolkt dan Vlaanderen, vooral in het zuiden. De dorpen liggen verder uit elkaar en grote stukken bos en weiland blijven aaneengesloten. In Vlaanderen liggen steden, wegen, landbouw en bedrijven dichter bij elkaar, waardoor natuurgebieden vaak eilandjes vormen. Voor een lange wandeling ver van het lawaai biedt het zuiden dus meer keuze.|'
      'Wallonien ist weniger dicht besiedelt als Flandern, vor allem im Süden. Die Dörfer liegen weiter auseinander, und große Wald- und Wiesenflächen bleiben zusammenhängend. In Flandern liegen Städte, Straßen, Äcker und Betriebe enger beisammen, sodass Naturgebiete oft Inseln bilden. Für lange Wanderungen fern vom Lärm bietet der Süden daher mehr Auswahl.|'
      'والونيا أقل كثافة سكانية من فلاندرز، خاصة في الجنوب. فالقرى أكثر تباعدا، وتبقى مساحات واسعة من الغابات والمروج متصلة. أما في فلاندرز فالمدن والطرق والزراعة والأنشطة متقاربة، فتظهر المساحات الطبيعية غالبا كجزر صغيرة. لذلك يقدم جنوب البلاد خيارات أكثر لمن يريد نزهة طويلة بعيدا عن الضجيج.'),
  (Icons.waves_rounded,
  'La Flandre a aussi ses trésors|Flanders has treasures too|Ook Vlaanderen heeft schatten|Auch Flandern hat Schätze|ولفلاندرز كنوزها أيضا',
  'Avoir moins de relief ne veut pas dire être sans beauté. La Flandre offre la mer du Nord, ses plages et ses dunes, les polders lumineux, les bruyères de Campine et le parc national de Haute Campine. Au printemps, les vergers de Hesbaye fleurissent et le Bois de Hal se couvre de jacinthes. Les Ardennes flamandes ajoutent même de jolies collines, très appréciées des cyclistes.|'
      'Less relief does not mean less beauty. Flanders offers the North Sea with its beaches and dunes, luminous polders, Campine heathland and Hoge Kempen National Park. In spring the Haspengouw orchards blossom and the Hallerbos is carpeted with bluebells. The Flemish Ardennes even add lovely hills, much loved by cyclists.|'
      'Minder reliëf betekent niet minder schoonheid. Vlaanderen biedt de Noordzee met stranden en duinen, lichtrijke polders, de Kempense heide en het Nationaal Park Hoge Kempen. In de lente bloeien de boomgaarden van Haspengouw en kleurt het Hallerbos van de boshyacinten. De Vlaamse Ardennen voegen er mooie heuvels aan toe, geliefd bij fietsers.|'
      'Weniger Höhen bedeutet nicht weniger Schönheit. Flandern bietet die Nordsee mit Stränden und Dünen, lichtdurchflutete Polder, die Heide der Kempen und den Nationalpark Hoge Kempen. Im Frühling blühen die Obstgärten im Haspengau, und der Hallerbos ist voller Hasenglöckchen. Die Flämischen Ardennen bringen sogar schöne Hügel, die Radfahrer lieben.|'
      'قلة التضاريس لا تعني قلة الجمال. ففلاندرز تقدم بحر الشمال بشواطئه وكثبانه، والأراضي المستصلحة المشرقة، وخلنج كامبين، ومنتزه Hoge Kempen الوطني. وفي الربيع تزهر بساتين هسباي وتكتسي غابة هال بأزهار الجرس الزرقاء. كما تضيف الأردين الفلمنكية تلالا جميلة يحبها راكبو الدراجات.'),
];

// Explication : (icône, titre, texte), chaque texte en fr|en|nl|de|ar
const List<(IconData, String, String)> _raisonsVillesFlandre = [
  (Icons.storefront_rounded,
  'Un riche passé marchand|A rich trading past|Een rijk handelsverleden|Eine reiche Handelsvergangenheit|ماض تجاري غني',
  'Au Moyen Âge, Bruges et Gand comptaient parmi les grandes villes marchandes d’Europe grâce au commerce et au drap. Plus tard, Anvers a brillé grâce à son port. Les marchands et les corporations voulaient montrer leur réussite : ils ont fait construire des beffrois, des halles et des façades décorées. Le visiteur admire encore ce décor, comme sur la Grand-Place d’Anvers ou le long du Graslei à Gand.|'
      'In the Middle Ages, Bruges and Ghent were among the great trading cities of Europe thanks to commerce and cloth. Later Antwerp shone thanks to its port. Merchants and guilds wanted to show their success, so they built belfries, market halls and decorated façades. Visitors still admire this setting, as on Antwerp’s Grote Markt or along the Graslei in Ghent.|'
      'In de middeleeuwen behoorden Brugge en Gent door handel en laken tot de grote handelssteden van Europa. Later schitterde Antwerpen dankzij zijn haven. Kooplieden en gilden wilden hun succes tonen en lieten belforten, hallen en versierde gevels bouwen. Dat decor bewondert men nog altijd, zoals op de Grote Markt van Antwerpen of langs de Graslei in Gent.|'
      'Im Mittelalter zählten Brügge und Gent dank Handel und Tuch zu den großen Handelsstädten Europas. Später glänzte Antwerpen durch seinen Hafen. Kaufleute und Zünfte wollten ihren Erfolg zeigen und ließen Belfriede, Hallen und verzierte Fassaden errichten. Diese Kulisse bewundert man noch heute, etwa auf dem Großen Markt in Antwerpen oder an der Graslei in Gent.|'
      'في العصور الوسطى كانت بروج وغنت من كبرى المدن التجارية في أوروبا بفضل التجارة والأقمشة، ثم تألقت أنتويرب بفضل مينائها. وأراد التجار والنقابات إظهار نجاحهم، فشيدوا أبراج الأجراس والأسواق المسقوفة والواجهات المزخرفة. ولا يزال الزائر يستمتع بهذا المشهد، كما في الساحة الكبرى بأنتويرب أو على رصيف غراسلي في غنت.'),
  (Icons.account_balance_rounded,
  'Des centres historiques préservés|Preserved old centres|Bewaarde historische centra|Erhaltene Altstädte|مراكز تاريخية محفوظة',
  'Dans les villes d’art de Flandre, les monuments ne sont pas isolés : ils forment des ensembles harmonieux. Canaux, béguinages, ponts et ruelles pavées se suivent, et l’on passe de l’un à l’autre à pied. Bruges donne l’impression d’un musée à ciel ouvert. À Gand, le château des Comtes se dresse en pleine ville. À Malines et à Louvain, les places et l’hôtel de ville valent aussi le détour.|'
      'In the art cities of Flanders, monuments do not stand alone: they form harmonious townscapes. Canals, beguinages, bridges and cobbled lanes follow one another, all within walking distance. Bruges feels like an open-air museum. In Ghent the Castle of the Counts rises right in the city. In Mechelen and Leuven, the squares and town halls are also worth the trip.|'
      'In de Vlaamse kunststeden staan monumenten niet op zichzelf: ze vormen harmonieuze stadsgezichten. Reien, begijnhoven, bruggen en kasseistraatjes volgen elkaar op, allemaal te voet bereikbaar. Brugge voelt als een openluchtmuseum. In Gent rijst het Gravensteen midden in de stad op. Ook in Mechelen en Leuven zijn de pleinen en het stadhuis de omweg waard.|'
      'In Flanderns Kunststädten stehen die Denkmäler nicht allein: Sie bilden stimmige Stadtbilder. Kanäle, Beginenhöfe, Brücken und Kopfsteingassen reihen sich aneinander, alles zu Fuß erreichbar. Brügge wirkt wie ein Freilichtmuseum. In Gent ragt die Grafenburg mitten in der Stadt auf. Auch in Mechelen und Löwen lohnen die Plätze und das Rathaus den Abstecher.|'
      'في مدن الفن بفلاندرز لا تقف المعالم منعزلة، بل تشكل مشاهد متناسقة. فالقنوات وأديرة البيغينات والجسور والأزقة المرصوفة تتوالى، ويمكن التنقل بينها سيرا على الأقدام. تبدو بروج كمتحف مفتوح، وفي غنت يرتفع قصر الكونتات وسط المدينة. كما تستحق ساحات ميخلن ولوفان ومبنى البلدية فيهما الزيارة.'),
  (Icons.palette_rounded,
  'Les grands peintres|Great painters|Grote schilders|Große Maler|كبار الرسامين',
  'La richesse des villes a attiré de grands artistes. À Gand, on peut voir L’Agneau mystique des frères Van Eyck dans la cathédrale Saint-Bavon. À Bruges, les tableaux de Memling sont exposés à l’ancien hôpital Saint-Jean. À Anvers, les toiles de Rubens impressionnent dans la cathédrale et au musée des Beaux-Arts. Voir ces œuvres dans la région même où elles sont nées rend la visite très vivante.|'
      'The wealth of the cities drew great artists. In Ghent you can see the Van Eyck brothers’ Adoration of the Mystic Lamb in Saint Bavo’s Cathedral. In Bruges, Memling’s paintings hang in the old Saint John’s Hospital. In Antwerp, Rubens’s canvases impress in the cathedral and the Fine Arts Museum. Seeing these works in the very region where they were made brings the visit to life.|'
      'De rijkdom van de steden trok grote kunstenaars aan. In Gent zie je Het Lam Gods van de gebroeders Van Eyck in de Sint-Baafskathedraal. In Brugge hangen de schilderijen van Memling in het oude Sint-Janshospitaal. In Antwerpen maken de doeken van Rubens indruk in de kathedraal en het museum voor Schone Kunsten. Die werken zien in de streek waar ze ontstonden, brengt het bezoek tot leven.|'
      'Der Reichtum der Städte zog große Künstler an. In Gent kann man den Genter Altar der Brüder Van Eyck in der Sankt-Bavo-Kathedrale sehen. In Brügge hängen Memlings Gemälde im alten Sankt-Johannes-Spital. In Antwerpen beeindrucken die Bilder von Rubens in der Kathedrale und im Museum der Schönen Künste. Die Werke in der Gegend zu sehen, in der sie entstanden, macht den Besuch lebendig.|'
      'جذب ثراء المدن كبار الفنانين. ففي غنت يمكنك مشاهدة لوحة «عبادة الحمل السري» للأخوين فان إيك في كاتدرائية القديس بافو. وفي بروج تُعرض لوحات ميملنغ في مستشفى القديس يوحنا القديم. وفي أنتويرب تبهرك لوحات روبنز في الكاتدرائية ومتحف الفنون الجميلة. ورؤية هذه الأعمال في المنطقة التي أُبدعت فيها تجعل الزيارة أكثر حيوية.'),
  (Icons.local_cafe_rounded,
  'Une ambiance qui donne envie de flâner|A lovely mood for strolling|Sfeer om te slenteren|Atmosphäre zum Bummeln|أجواء تدعو إلى التجول',
  'Une ville agréable, ce n’est pas seulement des monuments. En Flandre, les centres sont souvent accueillants pour les piétons et les vélos. On s’arrête à une terrasse, on goûte du chocolat, des gaufres ou une bière locale, puis on repart le long de l’eau. Anvers attire aussi pour la mode, le design et les boutiques. Le soir, les façades illuminées de Gand et de Bruges sont magnifiques.|'
      'A pleasant city is about more than monuments. In Flanders the centres are often welcoming to walkers and cyclists. You stop at a terrace, taste chocolate, waffles or a local beer, then carry on along the water. Antwerp also draws visitors for fashion, design and shops. In the evening, the floodlit façades of Ghent and Bruges are magnificent.|'
      'Een aangename stad is meer dan monumenten. In Vlaanderen zijn de centra vaak vriendelijk voor voetgangers en fietsers. Je stopt op een terras, proeft chocolade, wafels of een streekbier en wandelt verder langs het water. Antwerpen trekt ook met mode, design en winkels. ’s Avonds zijn de verlichte gevels van Gent en Brugge prachtig.|'
      'Eine angenehme Stadt ist mehr als ihre Denkmäler. In Flandern sind die Zentren oft fußgänger- und fahrradfreundlich. Man rastet auf einer Terrasse, kostet Schokolade, Waffeln oder ein lokales Bier und spaziert dann am Wasser weiter. Antwerpen lockt zudem mit Mode, Design und Geschäften. Abends sind die beleuchteten Fassaden von Gent und Brügge herrlich.|'
      'المدينة الممتعة ليست معالم فقط. ففي فلاندرز تكون المراكز غالبا مريحة للمشاة وراكبي الدراجات. تتوقف في مقهى بالهواء الطلق، وتتذوق الشوكولاتة أو الوافل أو مشروبا محليا، ثم تواصل السير على ضفاف الماء. وتجذب أنتويرب أيضا بالأزياء والتصميم والمتاجر. وفي المساء تبدو الواجهات المضاءة في غنت وبروج رائعة.'),
  (Icons.train_rounded,
  'Des villes proches et reliées|Close and well linked|Dicht bij elkaar en goed verbonden|Nah und gut verbunden|مدن متقاربة ومتصلة',
  'Les grandes villes d’art sont proches les unes des autres et bien reliées par le train. On peut dormir dans une ville et en visiter une autre sans voiture. Un court séjour suffit pour varier les plaisirs : les canaux de Bruges, l’énergie étudiante de Gand ou de Louvain, l’élégance d’Anvers. Cette facilité est un grand avantage pour le voyageur.|'
      'The great art cities are close to one another and well linked by train. You can sleep in one city and visit another without a car. A short stay is enough to enjoy variety: the canals of Bruges, the student energy of Ghent or Leuven, the elegance of Antwerp. This ease is a real advantage for travellers.|'
      'De grote kunststeden liggen dicht bij elkaar en zijn goed per trein verbonden. Je kunt in de ene stad slapen en een andere bezoeken zonder auto. Een kort verblijf volstaat voor veel afwisseling: de reien van Brugge, de studentensfeer van Gent of Leuven, de elegantie van Antwerpen. Dat gemak is een groot voordeel voor de reiziger.|'
      'Die großen Kunststädte liegen nah beieinander und sind gut per Zug verbunden. Man kann in einer Stadt übernachten und ohne Auto eine andere besuchen. Schon ein kurzer Aufenthalt bietet Abwechslung: die Kanäle von Brügge, das Studentenleben in Gent oder Löwen, die Eleganz Antwerpens. Das ist ein großer Vorteil für Reisende.|'
      'كبرى مدن الفن متقاربة ومتصلة جيدا بالقطار. يمكنك المبيت في مدينة وزيارة أخرى دون سيارة. وتكفي إقامة قصيرة للاستمتاع بالتنوع: قنوات بروج، وحيوية الطلاب في غنت أو لوفان، وأناقة أنتويرب. وهذه السهولة ميزة كبيرة للمسافر.'),
  (Icons.favorite_rounded,
  'La Wallonie, un autre charme|Wallonia, another kind of charm|Wallonië, een andere charme|Wallonien, ein anderer Charme|والونيا وسحر من نوع آخر',
  'Beaucoup de grandes villes wallonnes ont grandi avec l’industrie du charbon et de l’acier, ce qui leur donne un autre visage. Elles ont pourtant de belles surprises : Liège et sa chaleur humaine, Namur et sa citadelle, Tournai et sa cathédrale, Mons et son beffroi, Dinant au bord de la Meuse. « Plus intéressant » dépend donc de tes goûts : la Flandre séduit par ses villes d’art, la Wallonie par son caractère et la nature toute proche.|'
      'Many large Walloon cities grew with coal and steel, which gives them a different face. Yet they hold lovely surprises: warm-hearted Liège, Namur and its citadel, Tournai and its cathedral, Mons and its belfry, Dinant on the Meuse. What is more interesting depends on your taste: Flanders charms with its art cities, Wallonia with its character and the nature close by.|'
      'Veel grote Waalse steden groeiden met steenkool en staal, wat hun een ander gezicht geeft. Toch hebben ze mooie verrassingen: het hartelijke Luik, Namen met zijn citadel, Doornik met zijn kathedraal, Bergen met zijn belfort, Dinant aan de Maas. Wat boeiender is, hangt dus van je smaak af: Vlaanderen verleidt met kunststeden, Wallonië met karakter en natuur vlakbij.|'
      'Viele große Städte Walloniens wuchsen mit Kohle und Stahl, was ihnen ein anderes Gesicht gibt. Dennoch bieten sie schöne Überraschungen: das herzliche Lüttich, Namur mit der Zitadelle, Tournai mit der Kathedrale, Mons mit dem Belfried, Dinant an der Maas. Was spannender ist, ist also Geschmackssache: Flandern begeistert mit Kunststädten, Wallonien mit Charakter und naher Natur.|'
      'نمت كثير من المدن الوالونية الكبرى مع صناعة الفحم والصلب، مما منحها وجها مختلفا. لكنها تخفي مفاجآت جميلة: لييج بدفء أهلها، ونامور بقلعتها، وتورناي بكاتدرائيتها، ومونس ببرج أجراسها، ودينان على نهر الميز. فالأكثر تشويقا يعود إلى ذوقك: فلاندرز تجذب بمدنها الفنية، ووالونيا بطابعها وطبيعتها القريبة.'),
];

// ---------- Page « Idées voyage » : présentée comme un magazine

/// Bords en forme de vague pour les grandes images.
class _Vague extends CustomClipper<Path> {
  @override
  Path getClip(Size t) => Path()
    ..moveTo(0, 26)
    ..quadraticBezierTo(t.width * 0.25, 0, t.width * 0.55, 18)
    ..quadraticBezierTo(t.width * 0.82, 34, t.width, 8)
    ..lineTo(t.width, t.height - 28)
    ..quadraticBezierTo(t.width * 0.75, t.height, t.width * 0.45, t.height - 18)
    ..quadraticBezierTo(t.width * 0.18, t.height - 34, 0, t.height - 6)
    ..close();

  @override
  bool shouldReclip(covariant CustomClipper<Path> ancien) => false;
}

/// Une maison à pignon à gradins, avec ses fenêtres éclairées.
void _maison(Canvas canvas, double x, double sol, double largeur, double haut, Color couleur) {
  final double marche = largeur / 7;
  final Path forme = Path()
    ..moveTo(x + 1, sol)
    ..lineTo(x + 1, haut);
  for (int k = 1; k <= 3; k++) {
    forme
      ..lineTo(x + k * marche, haut - (k - 1) * 9)
      ..lineTo(x + k * marche, haut - k * 9);
  }
  for (int k = 4; k <= 6; k++) {
    forme
      ..lineTo(x + k * marche, haut - (7 - k) * 9)
      ..lineTo(x + k * marche, haut - (6 - k) * 9);
  }
  forme
    ..lineTo(x + largeur - 1, haut)
    ..lineTo(x + largeur - 1, sol)
    ..close();
  canvas.drawPath(forme, Paint()..color = couleur);
  for (double y = haut + 10; y < sol - 14; y += 20) {
    for (final double dx in [0.28, 0.62]) {
      canvas.drawRect(Rect.fromLTWH(x + largeur * dx, y, largeur * 0.12, 10),
          Paint()..color = const Color(0xFFFFD98A));
    }
  }
}

/// L’eau au premier plan, avec ses reflets dorés.
void _eau(Canvas canvas, Size t, double sol) {
  canvas.drawRect(Rect.fromLTRB(0, sol, t.width, t.height), Paint()..color = const Color(0xFF153047));
  final Paint reflet = Paint()
    ..color = const Color(0x66FFD98A)
    ..strokeWidth = 2;
  for (int i = 0; i < 26; i++) {
    final double x = (i * 53.0) % t.width;
    final double y = sol + 8 + (i * 17.0) % (t.height - sol - 14);
    canvas.drawLine(Offset(x, y), Offset(x + 18, y), reflet);
  }
}

/// Dessin d’une ville flamande au bord de l’eau : pignons à gradins et beffroi.
class _VilleFlamande extends CustomPainter {
  @override
  void paint(Canvas canvas, Size t) {
    final double sol = t.height * 0.72;
    canvas.drawRect(
      Offset.zero & t,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter, end: Alignment.bottomCenter,
          colors: [Color(0xFF1B2A55), Color(0xFFE08A5A)],
        ).createShader(Rect.fromLTWH(0, 0, t.width, sol)),
    );
    canvas.drawCircle(Offset(t.width * 0.82, t.height * 0.22), 18, Paint()..color = const Color(0xFFFFE3A3));

    // Le beffroi
    final Paint pierre = Paint()..color = const Color(0xFF3A2A3F);
    final double bx = t.width * 0.62;
    canvas.drawRect(Rect.fromLTRB(bx - 17, sol - t.height * 0.46, bx + 17, sol), pierre);
    canvas.drawPath(
      Path()
        ..moveTo(bx - 21, sol - t.height * 0.46)
        ..lineTo(bx, sol - t.height * 0.57)
        ..lineTo(bx + 21, sol - t.height * 0.46)
        ..close(),
      pierre,
    );
    canvas.drawCircle(Offset(bx, sol - t.height * 0.39), 8, Paint()..color = const Color(0xFFFFE3A3));

    // Les maisons à pignons
    const List<Color> facades = [Color(0xFF8C3B32), Color(0xFFB8733F), Color(0xFF6E4A5E), Color(0xFF2F5A63)];
    const List<double> hauteurs = [0.30, 0.38, 0.27, 0.34, 0.25, 0.36, 0.29];
    final double largeur = t.width / hauteurs.length;
    for (int i = 0; i < hauteurs.length; i++) {
      _maison(canvas, i * largeur, sol, largeur, sol - t.height * hauteurs[i], facades[i % facades.length]);
    }

    _eau(canvas, t, sol);
  }

  @override
  bool shouldRepaint(covariant CustomPainter ancien) => false;
}

/// Petite séparation dorée entre deux sujets.
Widget _ornement() {
  Widget trait(List<Color> couleurs) => Container(
    width: 70,
    height: 1.2,
    decoration: BoxDecoration(gradient: LinearGradient(colors: couleurs)),
  );
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 28),
    child: Row(mainAxisAlignment: MainAxisAlignment.center, textDirection: TextDirection.ltr, children: [
      trait([kOr.withValues(alpha: 0), kOr]),
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Icon(Icons.auto_awesome_rounded, color: kOr, size: 16),
      ),
      trait([kOr, kOr.withValues(alpha: 0)]),
    ]),
  );
}

/// Un chapitre : grande image, grande question, puis l’article qui s’ouvre et se ferme.
class _Chapitre extends StatefulWidget {
  final String question;
  final List<(IconData, String, String)> raisons;
  final Widget visuel;
  final Map<int, String> photos; // photo à placer après le sujet de ce rang
  const _Chapitre({required this.question, required this.raisons, required this.visuel, this.photos = const {}});

  @override
  State<_Chapitre> createState() => _ChapitreState();
}

class _ChapitreState extends State<_Chapitre> {
  bool _ouvert = false;

  void _basculer() => setState(() => _ouvert = !_ouvert);

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      GestureDetector(
        onTap: _basculer,
        child: ClipPath(clipper: _Vague(), child: SizedBox(height: 240, child: widget.visuel)),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          GestureDetector(
            onTap: _basculer,
            child: Text(_tr(widget.question), textAlign: TextAlign.center, style: titre(27, couleur: kOrClair)),
          ),
          const SizedBox(height: 16),
          Center(
            child: TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: kNuit,
                backgroundColor: kOr,
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              ),
              onPressed: _basculer,
              icon: Icon(_ouvert ? Icons.keyboard_arrow_up_rounded : Icons.auto_stories_rounded),
              label: Text(
                _ouvert
                    ? _tr('Fermer|Close|Sluiten|Schließen|إغلاق')
                    : _tr('Lire l’histoire|Read the story|Lees het verhaal|Die Geschichte lesen|اقرأ القصة'),
                style: texte(15, couleur: kNuit, poids: FontWeight.w700),
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 450),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: !_ouvert
                ? const SizedBox(width: double.infinity)
                : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              for (final (i, (icone, sujet, detail)) in widget.raisons.indexed) ...[
                _ornement(),
                Icon(icone, color: kOr, size: 34),
                const SizedBox(height: 10),
                Text(_tr(sujet), textAlign: TextAlign.center, style: titre(22, couleur: kIvoire)),
                const SizedBox(height: 14),
                Text(_tr(detail), style: texte(15.5, couleur: Colors.white.withValues(alpha: 0.82), hauteur: 1.85)),
                if (widget.photos[i] != null) ...[
                  const SizedBox(height: 22),
                  ClipRRect(
                    borderRadius: const BorderRadiusDirectional.only(
                      topStart: Radius.circular(90),
                      bottomEnd: Radius.circular(90),
                    ),
                    child: Image.asset(
                      widget.photos[i]!,
                      width: double.infinity,
                      fit: BoxFit.fitWidth,
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                    ),
                  ),
                ],
              ],
            ]),
          ),
        ]),
      ),
    ]);
  }
}

Widget _pourquoiWallonie() => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
  _Chapitre(
    question:
    'Pourquoi la Wallonie a-t-elle plus de paysages que la Flandre ?|Why does Wallonia have more landscapes than Flanders?|Waarom heeft Wallonië meer landschappen dan Vlaanderen?|Warum hat Wallonien mehr Landschaften als Flandern?|لماذا توجد في والونيا مناظر أكثر من فلاندرز؟',
    raisons: _raisonsWallonie,
    visuel: Image.asset('assets/11.jpg', fit: BoxFit.cover),
    photos: const {0: 'assets/20.jpg', 2: 'assets/25.jpg', 4: 'assets/36.jpg', 6: 'assets/32.jpeg'},
  ),
  const SizedBox(height: 56),
  _Chapitre(
    question:
    'Pourquoi les villes de Flandre sont-elles plus intéressantes à visiter ?|Why are the cities of Flanders more interesting to visit?|Waarom zijn de Vlaamse steden boeiender om te bezoeken?|Warum sind Flanderns Städte für Besucher interessanter?|لماذا تعد زيارة مدن فلاندرز أكثر تشويقا؟',
    raisons: _raisonsVillesFlandre,
    visuel: CustomPaint(painter: _VilleFlamande(), size: Size.infinite),
  ),
]);

// Jeu : cet endroit est-il en Flandre ou en Wallonie ?
const Set<String> _lieuxDeFlandre = {'Sahara de Lommel', 'Mechelse Heide – Maasmechelen', 'Bois de Hal'};

/// Ce qu’on apprend après chaque réponse du jeu (fr|en|nl|de|ar).
const Map<String, String> _explicationsJeu = {
  'Sahara de Lommel':
  'C’est en Flandre, dans la province du Limbourg. Ses sables clairs, ses pins et son plan d’eau font penser à un désert. Ce paysage est typique de la Campine, et il a été façonné en partie par l’extraction du sable.|'
      'It is in Flanders, in the province of Limburg. Its pale sand, pine trees and lake feel like a desert. The landscape is typical of the Campine and was partly shaped by sand extraction.|'
      'Het ligt in Vlaanderen, in de provincie Limburg. Het bleke zand, de dennen en de plas doen aan een woestijn denken. Dit landschap is typisch voor de Kempen en werd deels gevormd door zandwinning.|'
      'Er liegt in Flandern, in der Provinz Limburg. Heller Sand, Kiefern und ein See erinnern an eine Wüste. Die Landschaft ist typisch für die Kempen und wurde zum Teil durch den Sandabbau geformt.|'
      'تقع في فلاندرز، في مقاطعة ليمبورغ. رمالها الفاتحة وأشجار الصنوبر وبحيرتها تذكر بالصحراء. وهذا المشهد مألوف في منطقة كامبين، وقد ساهم استخراج الرمل في تشكيله.',
  'Mechelse Heide – Maasmechelen':
  'C’est en Flandre, dans le Limbourg, au cœur du parc national de Haute Campine. On vient pour les grandes landes de bruyère, qui deviennent violettes à la fin de l’été, et pour les points de vue.|'
      'It is in Flanders, in Limburg, at the heart of Hoge Kempen National Park. People come for the wide heathland, which turns purple in late summer, and for the viewpoints.|'
      'Het ligt in Vlaanderen, in Limburg, in het hart van het Nationaal Park Hoge Kempen. Men komt voor de uitgestrekte heide, die aan het einde van de zomer paars kleurt, en voor de uitzichtpunten.|'
      'Sie liegt in Flandern, in Limburg, mitten im Nationalpark Hoge Kempen. Man kommt wegen der weiten Heide, die sich im Spätsommer violett färbt, und wegen der Aussichtspunkte.|'
      'تقع في فلاندرز، في ليمبورغ، في قلب منتزه Hoge Kempen الوطني. يقصدها الناس لأراضي الخلنج الواسعة التي تتلون بالبنفسجي في أواخر الصيف، ولنقاط المشاهدة.',
  'Bois de Hal':
  'C’est en Flandre, dans le Brabant flamand, au sud de Bruxelles. Attention, il est tout près de la Wallonie ! Au printemps, les jacinthes forment un grand tapis bleu sous les arbres.|'
      'It is in Flanders, in Flemish Brabant, south of Brussels. Careful, it is very close to Wallonia! In spring the bluebells form a great blue carpet beneath the trees.|'
      'Het ligt in Vlaanderen, in Vlaams-Brabant, ten zuiden van Brussel. Let op, het is vlak bij Wallonië! In de lente vormen de boshyacinten een groot blauw tapijt onder de bomen.|'
      'Er liegt in Flandern, in Flämisch-Brabant, südlich von Brüssel. Achtung, er ist ganz nah an Wallonien! Im Frühling bilden die Hasenglöckchen einen großen blauen Teppich unter den Bäumen.|'
      'تقع في فلاندرز، في برابانت الفلمنكية، جنوب بروكسل. انتبه، فهي قريبة جدا من والونيا! وفي الربيع تشكل أزهار الجرس سجادة زرقاء كبيرة تحت الأشجار.',
  'Hautes Fagnes':
  'C’est en Wallonie, dans la province de Liège, près de l’Allemagne. Ce haut plateau de tourbières est souvent frais et brumeux. On le traverse sur des caillebotis pour protéger le sol.|'
      'It is in Wallonia, in the province of Liège, near Germany. This high plateau of peat bogs is often cool and misty. You cross it on boardwalks that protect the ground.|'
      'Het ligt in Wallonië, in de provincie Luik, bij Duitsland. Dit hoge veenplateau is vaak fris en mistig. Je steekt het over op vlonderpaden die de bodem beschermen.|'
      'Es liegt in Wallonien, in der Provinz Lüttich, nahe Deutschland. Diese Moorhochebene ist oft kühl und neblig. Man überquert sie auf Holzstegen, die den Boden schützen.|'
      'تقع في والونيا، في مقاطعة لييج، قرب ألمانيا. هذه الهضبة المرتفعة ذات المستنقعات غالبا ما تكون باردة وضبابية، ويعبرها الزوار على ممرات خشبية تحمي التربة.',
  'Cascade du Bayehon':
  'C’est en Wallonie, près de Malmedy, dans la province de Liège. L’eau tombe au milieu des bois, et le sentier qui suit le ruisseau offre une belle promenade ardennaise.|'
      'It is in Wallonia, near Malmedy, in the province of Liège. The water falls in the middle of the woods, and the path along the stream makes a lovely Ardennes walk.|'
      'Het ligt in Wallonië, bij Malmedy, in de provincie Luik. Het water valt midden in het bos, en het pad langs de beek is een mooie wandeling in de Ardennen.|'
      'Er liegt in Wallonien, bei Malmedy, in der Provinz Lüttich. Das Wasser stürzt mitten im Wald herab, und der Weg am Bach ist eine schöne Ardennenwanderung.|'
      'يقع في والونيا، قرب مالميدي، في مقاطعة لييج. تتساقط المياه وسط الغابة، ويشكل المسار المحاذي للجدول نزهة جميلة في الأردين.',
  'Vallée du Ninglinspo':
  'C’est en Wallonie, dans la province de Liège, près de Remouchamps. La rivière saute de rocher en rocher et forme des vasques naturelles. Le relief marqué est typique de l’Ardenne.|'
      'It is in Wallonia, in the province of Liège, near Remouchamps. The river leaps from rock to rock and forms natural pools. The strong relief is typical of the Ardennes.|'
      'Het ligt in Wallonië, in de provincie Luik, bij Remouchamps. De rivier springt van rots tot rots en vormt natuurlijke poelen. Het uitgesproken reliëf is typisch voor de Ardennen.|'
      'Es liegt in Wallonien, in der Provinz Lüttich, bei Remouchamps. Der Bach springt von Fels zu Fels und bildet natürliche Becken. Das starke Relief ist typisch für die Ardennen.|'
      'يقع في والونيا، في مقاطعة لييج، قرب رموشان. يقفز النهر من صخرة إلى أخرى ويشكل بركا طبيعية. وهذه التضاريس البارزة من سمات الأردين.',
  'Vallée de la Semois':
  'C’est en Wallonie, tout au sud du pays. La Semois serpente entre des collines boisées et dessine de grands méandres. Les points de vue y sont parmi les plus connus de l’Ardenne.|'
      'It is in Wallonia, in the far south of the country. The Semois winds between wooded hills in great bends. Its viewpoints are among the best known in the Ardennes.|'
      'Het ligt in Wallonië, helemaal in het zuiden van het land. De Semois kronkelt in grote bochten tussen beboste heuvels. De uitzichtpunten behoren tot de bekendste van de Ardennen.|'
      'Es liegt in Wallonien, ganz im Süden des Landes. Die Semois windet sich in großen Schleifen zwischen bewaldeten Hügeln. Ihre Aussichtspunkte gehören zu den bekanntesten der Ardennen.|'
      'يقع في والونيا، في أقصى جنوب البلاد. يتلوى نهر سيموا بين تلال مشجرة راسما منعطفات كبيرة، ونقاط المشاهدة فيه من أشهر ما في الأردين.',
  'Fondry des Chiens':
  'C’est en Wallonie, à Nismes, dans la province de Namur. L’eau a dissous peu à peu le calcaire et a creusé ce grand gouffre aux rochers étonnants.|'
      'It is in Wallonia, at Nismes, in the province of Namur. Water slowly dissolved the limestone and carved this great chasm with its striking rocks.|'
      'Het ligt in Wallonië, in Nismes, in de provincie Namen. Water loste de kalksteen langzaam op en schuurde deze grote kloof met opvallende rotsen uit.|'
      'Er liegt in Wallonien, in Nismes, in der Provinz Namur. Wasser hat den Kalkstein langsam gelöst und diesen großen Schlund mit eindrucksvollen Felsen geschaffen.|'
      'يقع في والونيا، في نيسم، بمقاطعة نامور. أذاب الماء الحجر الجيري ببطء فحفر هذه الهوة الكبيرة ذات الصخور المدهشة.',
};

class _JeuFlandreWallonie extends StatefulWidget {
  // ignore: prefer_const_constructors_in_immutables
  _JeuFlandreWallonie();

  @override
  State<_JeuFlandreWallonie> createState() => _JeuFlandreWallonieState();
}

class _JeuFlandreWallonieState extends State<_JeuFlandreWallonie> with AutomaticKeepAliveClientMixin {
  List<LieuBelge> _ordre = [..._lieuxBelges]..shuffle(Random());
  int _question = 0;
  int _score = 0;
  final List<bool> _historique = []; // juste ou faux, question par question
  bool? _reponseFlandre; // null tant qu’on n’a pas répondu
  bool _fini = false;

  @override
  bool get wantKeepAlive => true; // la partie continue quand on fait défiler

  void _repondre(bool flandre) {
    if (_reponseFlandre != null) return;
    setState(() {
      _reponseFlandre = flandre;
      final bool juste = flandre == _lieuxDeFlandre.contains(_ordre[_question].titre);
      _historique.add(juste);
      if (juste) _score++;
    });
  }

  void _suivant() => setState(() {
    if (_question == _ordre.length - 1) {
      _fini = true;
    } else {
      _question++;
      _reponseFlandre = null;
    }
  });

  void _rejouer() => setState(() {
    _ordre = [..._lieuxBelges]..shuffle(Random());
    _question = 0;
    _score = 0;
    _historique.clear();
    _reponseFlandre = null;
    _fini = false;
  });

  // Un grand médaillon rond pour chaque région
  Widget _medaillon(bool flandre) {
    final bool repondu = _reponseFlandre != null;
    final bool juste = flandre == _lieuxDeFlandre.contains(_ordre[_question].titre);
    final bool choisi = _reponseFlandre == flandre;
    List<Color> couleurs = flandre
        ? const [Color(0xFFF0A35E), Color(0xFF8C3B32)]
        : const [Color(0xFF6FCBA0), Color(0xFF14463B)];
    IconData icone = flandre ? Icons.location_city_rounded : Icons.forest_rounded;
    if (repondu && juste) {
      couleurs = const [Color(0xFF6EE79A), Color(0xFF1E7A45)];
      icone = Icons.check_rounded;
    } else if (repondu && choisi) {
      couleurs = const [Color(0xFFFF8A8A), Color(0xFF8E2634)];
      icone = Icons.close_rounded;
    }
    return GestureDetector(
      onTap: () => _repondre(flandre),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 300),
        opacity: repondu && !juste && !choisi ? 0.35 : 1,
        child: Column(children: [
          AnimatedScale(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOutBack,
            scale: repondu && juste ? 1.12 : 1,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 112,
              height: 112,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: couleurs),
                border: Border.all(color: choisi ? kOrClair : Colors.white30, width: 3),
                boxShadow: [BoxShadow(color: couleurs.first.withValues(alpha: 0.5), blurRadius: 24)],
              ),
              child: Icon(icone, color: Colors.white, size: 48),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            _tr(flandre
                ? 'Flandre|Flanders|Vlaanderen|Flandern|فلاندرز'
                : 'Wallonie|Wallonia|Wallonië|Wallonien|والونيا'),
            style: titre(19, couleur: kIvoire),
          ),
        ]),
      ),
    );
  }

  // La progression : un point par question, vert ou rouge selon la réponse
  Widget _points() => Row(mainAxisAlignment: MainAxisAlignment.center, children: [
    for (int i = 0; i < _ordre.length; i++)
      AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(horizontal: 3),
        width: i == _question && !_fini ? 26 : 10,
        height: 10,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          color: i < _historique.length
              ? (_historique[i] ? const Color(0xFF4FD18B) : const Color(0xFFFF6B6B))
              : (i == _question ? kOr : Colors.white24),
        ),
      ),
  ]);

  Widget _boutonDore(IconData icone, String libelle, VoidCallback action) => SizedBox(
    height: 52,
    child: ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: kOr,
        foregroundColor: kNuit,
        padding: const EdgeInsets.symmetric(horizontal: 34),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      onPressed: action,
      icon: Icon(icone),
      label: Text(libelle, style: texte(15, couleur: kNuit, poids: FontWeight.w700)),
    ),
  );

  List<Widget> _partie() {
    final LieuBelge lieu = _ordre[_question];
    final bool enFlandre = _lieuxDeFlandre.contains(lieu.titre);
    final bool gagne = _reponseFlandre == enFlandre;
    return [
      _points(),
      const SizedBox(height: 10),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Icon(Icons.star_rounded, color: kOr, size: 22),
        const SizedBox(width: 6),
        Text('$_score/${_ordre.length}', textDirection: TextDirection.ltr,
            style: texte(16, couleur: kOrClair, poids: FontWeight.w700)),
      ]),
      const SizedBox(height: 18),
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 350),
        child: ClipRRect(
          key: ValueKey(lieu.titre),
          borderRadius: BorderRadius.circular(24),
          child: Image.asset(
            lieu.image,
            width: double.infinity,
            fit: BoxFit.fitWidth, // image entière, sans rien couper
            errorBuilder: (_, __, ___) => const SizedBox(
              height: 180,
              child: Icon(Icons.image_rounded, color: kOr, size: 48),
            ),
          ),
        ),
      ),
      const SizedBox(height: 16),
      Text(_lieuTexte(lieu, 'titre'), textAlign: TextAlign.center, style: titre(27, couleur: kOrClair)),
      const SizedBox(height: 22),
      Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [_medaillon(true), _medaillon(false)]),
      if (_reponseFlandre != null) ...[
        _ornement(),
        Text(
          gagne
              ? _tr('Bravo, bien joué !|Well done!|Goed gedaan!|Gut gemacht!|أحسنت!')
              : enFlandre
              ? _tr('Raté, c’est en Flandre.|Not quite, it is in Flanders.|Helaas, het ligt in Vlaanderen.|Leider nein, es liegt in Flandern.|للأسف، إنه في فلاندرز.')
              : _tr('Raté, c’est en Wallonie.|Not quite, it is in Wallonia.|Helaas, het ligt in Wallonië.|Leider nein, es liegt in Wallonien.|للأسف، إنه في والونيا.'),
          textAlign: TextAlign.center,
          style: titre(22, couleur: gagne ? const Color(0xFF7BE3A6) : const Color(0xFFFF9A9A)),
        ),
        const SizedBox(height: 14),
        Text(_tr(_explicationsJeu[lieu.titre]!), textAlign: TextAlign.center,
            style: texte(15.5, couleur: kIvoire, hauteur: 1.8)),
        const SizedBox(height: 24),
        Center(child: _boutonDore(
          Icons.arrow_forward_rounded,
          _question == _ordre.length - 1
              ? _tr('Voir mon score|See my score|Mijn score bekijken|Mein Ergebnis|عرض نتيجتي')
              : _tr('Suivant|Next|Volgende|Weiter|التالي'),
          _suivant,
        )),
      ],
    ];
  }

  List<Widget> _resultat() => [
    _points(),
    const SizedBox(height: 28),
    Center(
      child: Container(
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [kOrClair, kOr]),
          boxShadow: [BoxShadow(color: kOr.withValues(alpha: 0.55), blurRadius: 36)],
        ),
        child: const Icon(Icons.emoji_events_rounded, color: kNuit, size: 82),
      ),
    ),
    const SizedBox(height: 22),
    Text('$_score/${_ordre.length}', textAlign: TextAlign.center, textDirection: TextDirection.ltr,
        style: titre(48, couleur: kOrClair)),
    const SizedBox(height: 8),
    Wrap(alignment: WrapAlignment.center, children: [
      for (int i = 0; i < _ordre.length; i++)
        Icon(i < _score ? Icons.star_rounded : Icons.star_border_rounded, color: kOr, size: 30),
    ]),
    const SizedBox(height: 16),
    Text(
      _score == _ordre.length
          ? _tr('Parfait, tu connais la Belgique !|Perfect, you know Belgium!|Perfect, je kent België!|Perfekt, du kennst Belgien!|ممتاز، أنت تعرف بلجيكا!')
          : _tr('Encore une partie pour progresser ?|Another round to improve?|Nog een rondje om beter te worden?|Noch eine Runde zum Üben?|جولة أخرى لتتحسن؟'),
      textAlign: TextAlign.center,
      style: texte(16, couleur: kIvoire),
    ),
    const SizedBox(height: 24),
    Center(child: _boutonDore(Icons.replay_rounded,
        _tr('Rejouer|Play again|Opnieuw spelen|Noch einmal|العب من جديد'), _rejouer)),
  ];

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(_tr('Flandre ou Wallonie ?|Flanders or Wallonia?|Vlaanderen of Wallonië?|Flandern oder Wallonien?|فلاندرز أم والونيا؟'),
          textAlign: TextAlign.center, style: titre(27, couleur: kIvoire)),
      const SizedBox(height: 6),
      Text(_tr('Où se trouve cet endroit ?|Where is this place?|Waar ligt deze plek?|Wo liegt dieser Ort?|أين يقع هذا المكان؟'),
          textAlign: TextAlign.center, style: texte(14, couleur: Colors.white70)),
      const SizedBox(height: 18),
      ...(_fini ? _resultat() : _partie()),
    ]);
  }
}

/// En-tête animé : un médaillon doré avec de petits symboles qui tournent autour.
class _Embleme extends StatefulWidget {
  final IconData centre;
  final List<IconData> satellites;
  const _Embleme({required this.centre, required this.satellites});

  @override
  State<_Embleme> createState() => _EmblemeState();
}

class _EmblemeState extends State<_Embleme> with SingleTickerProviderStateMixin {
  late final AnimationController _tour =
  AnimationController(vsync: this, duration: const Duration(seconds: 18))..repeat();

  @override
  void dispose() {
    _tour.dispose();
    super.dispose();
  }

  Widget _cercle(double taille, double opacite) => Container(
    width: taille,
    height: taille,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: kOr.withValues(alpha: opacite)),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 230,
      child: AnimatedBuilder(
        animation: _tour,
        builder: (context, _) {
          final double angle = _tour.value * 2 * pi;
          final double souffle = 1 + 0.04 * sin(angle * 5);
          return Stack(alignment: Alignment.center, children: [
            // Halo lumineux
            Container(
              width: 230,
              height: 230,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(colors: [kOr.withValues(alpha: 0.28), kOr.withValues(alpha: 0)]),
              ),
            ),
            _cercle(188, 0.35),
            _cercle(140, 0.18),
            // Le médaillon central qui respire doucement
            Transform.scale(
              scale: souffle,
              child: Container(
                width: 104,
                height: 104,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft, end: Alignment.bottomRight,
                    colors: [kOrClair, kOr],
                  ),
                  boxShadow: [BoxShadow(color: kOr.withValues(alpha: 0.6), blurRadius: 34)],
                ),
                child: Icon(widget.centre, color: kNuit, size: 54),
              ),
            ),
            // Les symboles en orbite
            for (int i = 0; i < widget.satellites.length; i++)
              Transform.translate(
                offset: Offset(
                  94 * cos(angle + i * 2 * pi / widget.satellites.length),
                  94 * sin(angle + i * 2 * pi / widget.satellites.length),
                ),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: kNuit,
                    border: Border.all(color: kOr, width: 1.4),
                  ),
                  child: Icon(widget.satellites[i], color: kOrClair, size: 21),
                ),
              ),
          ]);
        },
      ),
    );
  }
}

/// Page ouverte depuis la barre latérale : tout défile, y compris le haut.
class _PageMenu extends StatelessWidget {
  final String cle; // nom de la page dans _textes
  final EdgeInsets marge;
  final Widget Function() contenu;
  const _PageMenu({required this.cle, required this.contenu, this.marge = EdgeInsets.zero});

  Widget _entete(BuildContext context) {
    final bool jeu = cle == 'jeu';
    return Padding(
      padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top + 10),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Padding(
            padding: const EdgeInsetsDirectional.only(start: 10),
            child: IconButton(
              icon: const Icon(Icons.arrow_back_rounded, color: kOrClair),
              onPressed: () => Navigator.of(context).maybePop(),
            ),
          ),
        ),
        _Embleme(
          centre: jeu ? Icons.sports_esports_rounded : Icons.explore_rounded,
          satellites: jeu
              ? const [Icons.location_city_rounded, Icons.star_rounded, Icons.forest_rounded, Icons.emoji_events_rounded]
              : const [Icons.landscape_rounded, Icons.castle_rounded, Icons.water_rounded, Icons.train_rounded],
        ),
        const SizedBox(height: 14),
        // Titre en dégradé doré
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (zone) => const LinearGradient(colors: [kOr, kIvoire, kOr]).createShader(zone),
          child: Text(_a(cle), textAlign: TextAlign.center, style: titre(38, couleur: Colors.white)),
        ),
        _ornement(),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: langueActuelle,
      builder: (context, code, _) => Directionality(
        textDirection: code == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        child: Fond(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: SingleChildScrollView(
              padding: EdgeInsets.only(bottom: 40 + MediaQuery.paddingOf(context).bottom),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                _entete(context),
                Padding(padding: marge, child: contenu()),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

class Accueil extends StatefulWidget {
  final String prenom;
  final String emoji;
  const Accueil({super.key, required this.prenom, required this.emoji});

  @override
  State<Accueil> createState() => _AccueilState();
}

class _AccueilState extends State<Accueil> {
  late String _prenom = widget.prenom;
  late String _emoji = widget.emoji;
  late String _genre =
  _avatarsFemmes.contains(widget.emoji) ? 'femme' : 'homme';
  int _page = 0; // 0 = accueil, 1 = paramètres

  @override
  void initState() {
    super.initState();
    chargerTampons();
  }

  void _ouvrirCategorie(BuildContext context, String categorie) {
    Navigator.of(context).push(
      fondu(
        PageCategorie(
          categorie: categorie,
          prenom: _prenom,
          emoji: _emoji,
        ),
      ),
    );
  }

  void _ouvrirFavoris(BuildContext context) {
    Navigator.of(context).push(
      fondu(
        PageFavoris(lieuxDisponibles: _lieuxBelges),
      ),
    );
  }

  Future<void> _ouvrirPageParametres(BuildContext context) async {
    final ResultatParametres? resultat =
    await Navigator.of(context).push<ResultatParametres>(
      PageRouteBuilder<ResultatParametres>(
        transitionDuration: const Duration(milliseconds: 700),
        pageBuilder: (context, a, b) => PageParametres(
          prenom: _prenom,
          emoji: _emoji,
          onOuvrirCategorie: (cat) => _ouvrirCategorie(context, cat),
        ),
        transitionsBuilder: (context, a, b, child) {
          final courbe = CurvedAnimation(parent: a, curve: Curves.easeOutCubic);
          return FadeTransition(
            opacity: courbe,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.04),
                end: Offset.zero,
              ).animate(courbe),
              child: child,
            ),
          );
        },
      ),
    );
    if (!mounted) return;
    if (resultat != null) {
      setState(() {
        _prenom = resultat.prenom;
        _emoji = resultat.emoji;
        _genre = _avatarsFemmes.contains(resultat.emoji) ? 'femme' : 'homme';
        _page = 0;
      });
    } else {
      setState(() => _page = 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: langueActuelle,
      builder: (context, code, _) => PopScope(
        canPop: _page == 0,
        onPopInvokedWithResult: (sorti, _) {
          if (!sorti) setState(() => _page = 0);
        },
        child: Directionality(
          textDirection: code == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: Fond(
            child: Scaffold(
              backgroundColor: Colors.transparent,
              drawer: _barreLaterale(),
              body: SafeArea(
                child: _page == 0 ? _accueilSite() : _parametresPage(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _boutonMenuDiscret() {
    return Builder(
      builder: (context) => Tooltip(
        message: _a('menu'),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => Scaffold.of(context).openDrawer(),
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: kOr.withValues(alpha: 0.35),
                width: 1,
              ),
            ),
            child: const Icon(
              Icons.menu_rounded,
              color: kOrClair,
              size: 22,
            ),
          ),
        ),
      ),
    );
  }

  Widget _avatar(double taille) {
    return Container(
      width: taille,
      height: taille,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: kNuit,
        border: Border.all(color: kOr, width: 2),
        boxShadow: [
          BoxShadow(
            color: kOr.withValues(alpha: 0.32),
            blurRadius: 18,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Text(_emoji, style: TextStyle(fontSize: taille * 0.55)),
    );
  }

  Widget _enteteBloc({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            kNuit.withValues(alpha: 0.96),
            kNuit.withValues(alpha: 0.72),
          ],
        ),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(28)),
        border: Border(
          bottom: BorderSide(color: kOr.withValues(alpha: 0.18), width: 1),
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black45,
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _enteteAccueil() {
    return _enteteBloc(
      child: Row(
        children: [
          _avatar(56),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _titrePage().toUpperCase(),
                  style: texte(10.5, couleur: kOr, poids: FontWeight.w700),
                ),
                const SizedBox(height: 3),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    '${_a('bonjour')} $_prenom\u00A0!',
                    style: titre(24, couleur: kOrClair),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          _boutonMenuDiscret(),
        ],
      ),
    );
  }

  Widget _enteteParametres() {
    return _enteteBloc(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _titrePage().toUpperCase(),
                  style: texte(10.5, couleur: kOr, poids: FontWeight.w700),
                ),
                const SizedBox(height: 3),
                Text(_a('parametres'), style: titre(24, couleur: kOrClair)),
              ],
            ),
          ),
          const SizedBox(width: 10),
          _boutonMenuDiscret(),
        ],
      ),
    );
  }

  Widget _accueilSite() {
    final List<String> categories = kPaysages.keys.toList();

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _enteteAccueil()),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(0, 22, 0, 36),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: _sectionCarte(context),
              ),
              const SizedBox(height: 30),
              const Padding(padding: EdgeInsets.symmetric(horizontal: 18), child: _Explorer()),
              const SizedBox(height: 30),
              const Padding(padding: EdgeInsets.symmetric(horizontal: 18), child: _Passeport()),
              const SizedBox(height: 30),
              Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: _boutonsToutFavoris()),
              const SizedBox(height: 24),
              for (final String cat in categories) ...[
                _sectionCategorie(context, cat),
                const SizedBox(height: 28),
              ],
            ]),
          ),
        ),
      ],
    );
  }

  Widget _sectionCarte(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: kOr.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: kOr.withValues(alpha: 0.3)),
              ),
              child: const Icon(Icons.map_rounded, color: kOr, size: 19),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _a('carte'),
                    style: titre(21, couleur: kOrClair),
                  ),
                  Text(
                    _a('toucher'),
                    style: texte(12, couleur: Colors.white60),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        CarteBelgiqueInteractive(lieux: _lieuxBelges),
      ],
    );
  }

  Widget _sectionCategorie(BuildContext context, String categorie) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Column(children: [
      _enteteCategorie(categorie, onTap: () => _ouvrirCategorie(context, categorie)),
      for (final l in lieuxParCategorie(categorie)) ...[
        const SizedBox(height: 16),
        CarteLieu(lieu: l),
      ],
    ]),
  );

  Widget _choixGenre(String genre, String emoji, String libelle) {
    final bool actif = _genre == genre;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          final List<String> liste = _listeGenre(genre);
          setState(() {
            _genre = genre;
            if (!liste.contains(_emoji)) _emoji = liste.first;
          });
          enregistrerProfil(_prenom, _emoji);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: actif
                ? kOr.withValues(alpha: 0.22)
                : kNuit.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: actif ? kOr : Colors.white24,
              width: 2,
            ),
          ),
          child: Column(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 38)),
              const SizedBox(height: 6),
              Text(
                libelle,
                style: texte(
                  15,
                  couleur: actif ? kOrClair : Colors.white70,
                  poids: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _parametresPage() {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _enteteParametres()),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(18, 22, 18, 40),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              Text(_a('profil'), style: titre(19)),
              const SizedBox(height: 14),
              Center(child: _avatar(96)),
              const SizedBox(height: 18),
              Row(
                children: [
                  _choixGenre('homme', '👨', _a('homme')),
                  const SizedBox(width: 12),
                  _choixGenre('femme', '👩', _a('femme')),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                _a('choisir'),
                style: texte(13, couleur: Colors.white70),
              ),
              const SizedBox(height: 10),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final String a in _listeGenre(_genre))
                    GestureDetector(
                      onTap: () {
                        setState(() => _emoji = a);
                        enregistrerProfil(_prenom, _emoji);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 54,
                        height: 54,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: a == _emoji
                              ? kOr.withValues(alpha: 0.35)
                              : kNuit.withValues(alpha: 0.6),
                          border: Border.all(
                            color: a == _emoji ? kOr : Colors.white12,
                            width: 2,
                          ),
                        ),
                        child: Text(a, style: const TextStyle(fontSize: 26)),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 22),
              TextFormField(
                initialValue: _prenom,
                style: texte(16),
                cursorColor: kOr,
                decoration: InputDecoration(
                  labelText: t('prenom'),
                  labelStyle: texte(14, couleur: kOrClair),
                  filled: true,
                  fillColor: kNuit.withValues(alpha: 0.6),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onChanged: (v) {
                  if (v.trim().isEmpty) return;
                  setState(() => _prenom = v.trim());
                  enregistrerProfil(_prenom, _emoji);
                },
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kOr,
                    foregroundColor: kNuit,
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    enregistrerProfil(_prenom, _emoji);
                    setState(() => _page = 0);
                  },
                  child: Text(
                    _a('valider'),
                    style: texte(16, couleur: kNuit, poids: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Text(_a('langue'), style: titre(19)),
              const SizedBox(height: 12),
              for (final Langue l in kLangues) CarteLangue(l),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _barreLaterale() {
    final Langue langue = kLangues.firstWhere((l) => l.code == langueActuelle.value);

    void aller(VoidCallback suite) {
      Navigator.of(context).pop();
      suite();
    }

    BoxDecoration cadre(Color c, {bool actif = false}) => BoxDecoration(
      borderRadius: BorderRadius.circular(22),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [c.withValues(alpha: actif ? 0.45 : 0.2), Colors.white.withValues(alpha: 0.03)],
      ),
      border: Border.all(color: c.withValues(alpha: actif ? 0.9 : 0.3)),
    );

    Widget ligne(IconData i, String s, VoidCallback f, {bool actif = false}) => Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () => aller(f),
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: cadre(kOr, actif: actif),
          child: Row(children: [
            CircleAvatar(backgroundColor: kOr, child: Icon(i, color: kNuit, size: 20)),
            const SizedBox(width: 14),
            Expanded(child: Text(s, style: texte(15, couleur: kIvoire, poids: FontWeight.w600))),
          ]),
        ),
      ),
    );

    Widget tuile(MapEntry<String, IconData> e) => Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () => aller(() => _ouvrirCategorie(context, e.key)),
        child: Container(
          padding: const EdgeInsets.all(8),
          alignment: Alignment.center,
          decoration: cadre(_teintes[e.key] ?? kOr),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(e.value, color: _teintes[e.key] ?? kOr, size: 40),
              const SizedBox(height: 6),
              Text(t(e.key), style: texte(16, couleur: kIvoire, poids: FontWeight.w700)),
              Text('${lieuxParCategorie(e.key).length} ${_a('lieux')}', style: texte(12, couleur: Colors.white60)),
            ]),
          ),
        ),
      ),
    );

    final categories = kPaysages.entries.toList();

    // La colonne remplit toute la hauteur ; les catégories prennent la place libre.
    return Drawer(
      width: 308,
      backgroundColor: kNuit,
      child: SafeArea(
        child: LayoutBuilder(builder: (_, box) {
          final double echelle = (box.maxHeight / 800).clamp(0.1, 1.0).toDouble();
          return FittedBox(
            child: SizedBox(
              width: box.maxWidth / echelle,
              height: box.maxHeight / echelle,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: cadre(kOr, actif: true),
                      child: Row(children: [
                        _avatar(56),
                        const SizedBox(width: 12),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('${_a('bonjour')} $_prenom', style: titre(19, couleur: kOrClair)),
                          Text('${langue.drapeau}  ${t('lang_${langue.code}')}', style: texte(12.5, couleur: Colors.white70)),
                        ])),
                      ]),
                    ),
                    const SizedBox(height: 10),
                    ligne(Icons.home_rounded, _a('accueil'), () => setState(() => _page = 0), actif: _page == 0),
                    ligne(Icons.favorite_rounded, _a('favoris'), () => _ouvrirFavoris(context)),
                    ligne(Icons.sports_esports_rounded, _a('jeu'), () => Navigator.of(context).push(
                        fondu(_PageMenu(
                          cle: 'jeu',
                          marge: const EdgeInsets.symmetric(horizontal: 18),
                          contenu: () => _JeuFlandreWallonie(),
                        )))),
                    ligne(Icons.lightbulb_rounded, _a('idees'), () => Navigator.of(context).push(
                        fondu(_PageMenu(cle: 'idees', contenu: _pourquoiWallonie)))),
                    ligne(Icons.tune_rounded, _a('parametres'), () => _ouvrirPageParametres(context)),
                    const SizedBox(height: 6),
                    Text(_a('decouvrir'), style: titre(18, couleur: kOrClair)),
                    for (var i = 0; i < categories.length; i += 2) ...[
                      const SizedBox(height: 10),
                      Expanded(
                        child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                          tuile(categories[i]),
                          if (i + 1 < categories.length) ...[const SizedBox(width: 10), tuile(categories[i + 1])],
                        ]),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: cadre(kOr),
                      child: const _Passeport(badges: false),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}