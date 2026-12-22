import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'accueil.dart';

// ============================================================
//  STYLE (couleurs, polices, images)
// ============================================================
const Color kNuit = Color(0xFF04121A);
const Color kIvoire = Color(0xFFFBF6EA);
const Color kOr = Color(0xFFE9BE63);
const Color kOrClair = Color(0xFFFBEAB0);
const Color kOrFonce = Color(0xFFC08A2E);
const LinearGradient kDegradeOr = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [kOrClair, kOr, kOrFonce],
);
const String kLogo = 'assets/logo.png';
const String kFond = 'assets/fond.jpg';

// Texte courant
TextStyle texte(double taille,
    {Color couleur = kIvoire,
      FontWeight poids = FontWeight.w400,
      double? hauteur}) {
  return TextStyle(
    fontFamily: 'Poppins',
    fontSize: taille,
    color: couleur,
    fontWeight: poids,
    height: hauteur,
  );
}

// Titres élégants
TextStyle titre(double taille,
    {Color couleur = kIvoire, bool italique = false, double poids = 700}) {
  // L'arabe : pas d'italique, lignes plus aérées
  final bool arabe = langueActuelle.value == 'ar';
  return TextStyle(
    fontFamily: 'Playfair',
    fontSize: taille,
    color: couleur,
    height: arabe ? 1.5 : 1.2,
    fontStyle: italique && !arabe ? FontStyle.italic : FontStyle.normal,
    fontWeight: poids >= 700 ? FontWeight.w700 : FontWeight.w500,
    fontVariations: [FontVariation('wght', poids)],
  );
}

// ============================================================
//  LANGUES
// ============================================================
class Langue {
  final String code;
  final String nom;
  final String drapeau;
  const Langue(this.code, this.nom, this.drapeau);
}

const List<Langue> kLangues = [
  Langue('fr', 'Français', '🇫🇷'),
  Langue('en', 'English', '🇬🇧'),
  Langue('nl', 'Nederlands', '🇳🇱'),
  Langue('de', 'Deutsch', '🇩🇪'),
  Langue('ar', 'العربية', '🇸🇦'),
];

// Langue choisie, partagée par toutes les pages
final ValueNotifier<String> langueActuelle = ValueNotifier<String>('fr');

const Map<String, Map<String, String>> kTextes = {
  'fr': {
    'astuce': 'Touchez un paysage pour en savoir plus',
    'lang_fr': 'Français',
    'lang_en': 'Anglais',
    'lang_nl': 'Néerlandais',
    'lang_de': 'Allemand',
    'lang_ar': 'Arabe',
    'autrement': 'La Belgique autrement',
    'choisir': 'Choisissez votre langue',
    'commencer': 'Commencer',
    'titre': 'Belgique Ailleurs',
    'sousTitre': 'Découvrez la Belgique autrement\u00A0!',
    'texte1':
    'Partez à la découverte de magnifiques endroits naturels qui ressemblent à des destinations étrangères. Explorez des dunes de sable, des lacs, des cascades, des forêts et des paysages spectaculaires.',
    'texte2':
    'Laissez-vous surprendre par la beauté de la Belgique et voyagez sans quitter le pays\u00A0!',
    'slogan': 'Belgique Ailleurs – Les paysages qui font voyager.',
    'continuer': 'Continuer',
    'profil': 'Faisons connaissance',
    'prenom': 'Votre prénom',
    'avatar': 'Choisissez votre avatar',
    'vousEtes': 'Vous êtes',
    'homme': 'Homme',
    'femme': 'Femme',
    'erreur': 'Écrivez votre prénom et choisissez homme ou femme.',
    'bienvenue': 'Bienvenue',
    'pret': 'Prêt à voyager en Belgique\u00A0?',
    'dunes': 'Dunes',
    'lacs': 'Lacs',
    'cascades': 'Cascades',
    'forets': 'Forêts',
  },
  'en': {
    'astuce': 'Tap a landscape to learn more',
    'lang_fr': 'French',
    'lang_en': 'English',
    'lang_nl': 'Dutch',
    'lang_de': 'German',
    'lang_ar': 'Arabic',
    'autrement': 'Belgium, differently',
    'choisir': 'Choose your language',
    'commencer': 'Start',
    'titre': 'Belgium Elsewhere',
    'sousTitre': 'Discover Belgium differently\u00A0!',
    'texte1':
    'Set off to discover beautiful natural places that look like destinations abroad. Explore sand dunes, lakes, waterfalls, forests and spectacular landscapes.',
    'texte2':
    'Let the beauty of Belgium surprise you, and travel without leaving the country\u00A0!',
    'slogan': 'Belgium Elsewhere – Landscapes that take you places.',
    'continuer': 'Continue',
    'profil': 'Let’s get to know you',
    'prenom': 'Your first name',
    'avatar': 'Choose your avatar',
    'vousEtes': 'You are',
    'homme': 'Man',
    'femme': 'Woman',
    'erreur': 'Enter your first name and choose man or woman.',
    'bienvenue': 'Welcome',
    'pret': 'Ready to travel around Belgium\u00A0?',
    'dunes': 'Dunes',
    'lacs': 'Lakes',
    'cascades': 'Waterfalls',
    'forets': 'Forests',
  },
  'nl': {
    'astuce': 'Tik op een landschap voor meer informatie',
    'lang_fr': 'Frans',
    'lang_en': 'Engels',
    'lang_nl': 'Nederlands',
    'lang_de': 'Duits',
    'lang_ar': 'Arabisch',
    'autrement': 'België, maar dan anders',
    'choisir': 'Kies uw taal',
    'commencer': 'Beginnen',
    'titre': 'België Elders',
    'sousTitre': 'Ontdek België op een andere manier\u00A0!',
    'texte1':
    'Ga op ontdekking naar prachtige natuurplekken die op buitenlandse bestemmingen lijken. Verken zandduinen, meren, watervallen, bossen en spectaculaire landschappen.',
    'texte2':
    'Laat u verrassen door de schoonheid van België en reis zonder het land te verlaten\u00A0!',
    'slogan': 'België Elders – Landschappen die u laten reizen.',
    'continuer': 'Doorgaan',
    'profil': 'Even kennismaken',
    'prenom': 'Uw voornaam',
    'avatar': 'Kies uw avatar',
    'vousEtes': 'U bent',
    'homme': 'Man',
    'femme': 'Vrouw',
    'erreur': 'Vul uw voornaam in en kies man of vrouw.',
    'bienvenue': 'Welkom',
    'pret': 'Klaar om door België te reizen\u00A0?',
    'dunes': 'Duinen',
    'lacs': 'Meren',
    'cascades': 'Watervallen',
    'forets': 'Bossen',
  },
  'de': {
    'astuce': 'Tippen Sie auf eine Landschaft, um mehr zu erfahren',
    'lang_fr': 'Französisch',
    'lang_en': 'Englisch',
    'lang_nl': 'Niederländisch',
    'lang_de': 'Deutsch',
    'lang_ar': 'Arabisch',
    'autrement': 'Belgien einmal anders',
    'choisir': 'Wählen Sie Ihre Sprache',
    'commencer': 'Starten',
    'titre': 'Belgien Anderswo',
    'sousTitre': 'Entdecken Sie Belgien einmal anders\u00A0!',
    'texte1':
    'Entdecken Sie wunderschöne Naturorte, die wie Reiseziele im Ausland aussehen. Erkunden Sie Sanddünen, Seen, Wasserfälle, Wälder, Strände und spektakuläre Landschaften.',
    'texte2':
    'Lassen Sie sich von der Schönheit Belgiens überraschen und verreisen Sie, ohne das Land zu verlassen\u00A0!',
    'slogan': 'Belgien Anderswo – Landschaften, die auf Reisen mitnehmen.',
    'continuer': 'Weiter',
    'profil': 'Lernen wir uns kennen',
    'prenom': 'Ihr Vorname',
    'avatar': 'Wählen Sie Ihren Avatar',
    'vousEtes': 'Sie sind',
    'homme': 'Mann',
    'femme': 'Frau',
    'erreur': 'Geben Sie Ihren Vornamen ein und wählen Sie Mann oder Frau.',
    'bienvenue': 'Willkommen',
    'pret': 'Bereit, durch Belgien zu reisen\u00A0?',
    'dunes': 'Dünen',
    'lacs': 'Seen',
    'cascades': 'Wasserfälle',
    'forets': 'Wälder',
  },
  'ar': {
    'astuce': 'المس أحد المناظر لمعرفة المزيد',
    'lang_fr': 'الفرنسية',
    'lang_en': 'الإنجليزية',
    'lang_nl': 'الهولندية',
    'lang_de': 'الألمانية',
    'lang_ar': 'العربية',
    'autrement': 'بلجيكا بشكل مختلف',
    'choisir': 'اختر لغتك',
    'commencer': 'ابدأ',
    'titre': 'بلجيكا الأخرى',
    'sousTitre': 'اكتشف بلجيكا بطريقة مختلفة\u00A0!',
    'texte1':
    'انطلق لاكتشاف أماكن طبيعية رائعة تشبه الوجهات الأجنبية. استكشف الكثبان الرملية والبحيرات والشلالات والغابات والمناظر الطبيعية الخلابة.',
    'texte2': 'دع جمال بلجيكا يفاجئك، وسافر دون أن تغادر البلاد\u00A0!',
    'slogan': 'بلجيكا الأخرى – مناظر تأخذك في رحلة.',
    'continuer': 'متابعة',
    'profil': 'لنتعرف عليك',
    'prenom': 'اسمك الأول',
    'avatar': 'اختر صورتك الرمزية',
    'vousEtes': 'أنت',
    'homme': 'رجل',
    'femme': 'امرأة',
    'erreur': 'اكتب اسمك الأول واختر رجل أو امرأة.',
    'bienvenue': 'مرحبا',
    'pret': 'هل أنت مستعد للسفر في بلجيكا\u00A0؟',
    'dunes': 'كثبان',
    'lacs': 'بحيرات',
    'cascades': 'شلالات',
    'forets': 'غابات',
  },
};

String t(String cle) => kTextes[langueActuelle.value]![cle]!;

// Paysages de Belgique : assets/dunes.jpg, assets/lacs.jpg, etc.
const Map<String, IconData> kPaysages = {
  'dunes': Icons.terrain_rounded,
  'lacs': Icons.water_rounded,
  'cascades': Icons.waves_rounded,
  'forets': Icons.forest_rounded,
};
final ValueNotifier<int> paysage = ValueNotifier<int>(0);
Timer? _defile;

void demarrerDefile() {
  _defile ??= Timer.periodic(const Duration(seconds: 6),
          (_) => paysage.value = (paysage.value + 1) % kPaysages.length);
}

void choisirPaysage(int i) {
  _defile?.cancel();
  _defile = null;
  paysage.value = i;
  demarrerDefile();
}

// ============================================================
//  MÉMOIRE DU TÉLÉPHONE
// ============================================================
late SharedPreferences _memoire;
bool _memoireChargee = false;

// Peut être appelé depuis main() avant runApp, ou depuis l'écran d'ouverture.
// L'initialisation est idempotente : pas de listener ajouté plusieurs fois.
Future<void> chargerMemoire() async {
  if (_memoireChargee) return;
  _memoire = await SharedPreferences.getInstance();
  final String? code = _memoire.getString('langue');
  if (code != null && kTextes.containsKey(code)) {
    langueActuelle.value = code;
  }
  langueActuelle.removeListener(enregistrerLangue);
  langueActuelle.addListener(enregistrerLangue);
  _memoireChargee = true;
}

void enregistrerLangue() {
  _memoire.setString('langue', langueActuelle.value);
}

void enregistrerProfil(String prenom, String emoji) {
  _memoire.setString('prenom', prenom);
  _memoire.setString('emoji', emoji);
}

// Écran affiché après l'animation d'ouverture
Widget ecranInitial() {
  final String? prenom = _memoire.getString('prenom');
  final String? emoji = _memoire.getString('emoji');
  // Profil existant : accueil
  if (prenom != null && emoji != null) {
    return Accueil(prenom: prenom, emoji: emoji);
  }
  // Langue déjà choisie : présentation
  if (_memoire.containsKey('langue')) return const Presentation();
  // Première installation : choix de la langue
  return const ChoixLangue();
}

// Change de page avec un fondu et un léger glissement
Route<void> fondu(Widget page) {
  return PageRouteBuilder<void>(
    transitionDuration: const Duration(milliseconds: 700),
    pageBuilder: (context, a, b) => page,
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
  );
}

// ============================================================
//  1. OUVERTURE ANIMÉE
// ============================================================
class Ouverture extends StatefulWidget {
  const Ouverture({super.key});

  @override
  State<Ouverture> createState() => _OuvertureState();
}

class _OuvertureState extends State<Ouverture> with TickerProviderStateMixin {
  late final AnimationController _anim;
  late final AnimationController _halo;
  late final AnimationController _rotation;
  late final AnimationController _brillance;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    demarrerDefile();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4800),
    );
    // Respiration douce du halo doré, en boucle tant que l'écran est affiché.
    _halo = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
    // Anneau de lumière qui tourne lentement autour du logo.
    _rotation = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
    // Reflet qui glisse sur le logo, comme un éclat de lumière.
    _brillance = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat();
    _initialiserPuisOuvrir();
  }

  Future<void> _initialiserPuisOuvrir() async {
    try {
      // Évite le LateInitializationError si main() n'a pas chargé les préférences.
      await chargerMemoire();
      if (!mounted) return;
      await _anim.forward();
      if (!mounted) return;
      Navigator.of(context).pushReplacement(fondu(ecranInitial()));
    } catch (erreur, trace) {
      debugPrint('Erreur pendant le démarrage de Belgique Ailleurs : $erreur');
      debugPrintStack(stackTrace: trace);
      if (!mounted) return;
      // En cas d'échec de lecture mémoire, ouvrir quand même le choix de langue.
      Navigator.of(context).pushReplacement(fondu(const ChoixLangue()));
    }
  }

  @override
  void dispose() {
    _anim.dispose();
    _halo.dispose();
    _rotation.dispose();
    _brillance.dispose();
    super.dispose();
  }

  Animation<double> _partie(double debut, double fin, Curve courbe) {
    return CurvedAnimation(
      parent: _anim,
      curve: Interval(debut, fin, curve: courbe),
    );
  }

  // Le logo entouré d'un halo doré qui respire, d'un anneau qui tourne
  // lentement et d'un reflet qui glisse dessus.
  Widget _logoAnime(double taille) {
    return AnimatedBuilder(
      animation: Listenable.merge([_halo, _rotation, _brillance]),
      builder: (context, _) {
        final double respiration = 1 + 0.045 * _halo.value;
        final double eclatHalo = 0.30 + 0.40 * _halo.value;
        return Transform.scale(
          scale: respiration,
          child: SizedBox(
            width: taille * 1.5,
            height: taille * 1.5,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Halo doré qui pulse doucement
                Container(
                  width: taille * 1.3,
                  height: taille * 1.3,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        kOr.withValues(alpha: eclatHalo * 0.5),
                        kOr.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
                // Anneau de lumière en rotation lente
                CustomPaint(
                  size: Size(taille * 1.22, taille * 1.22),
                  painter: _AnneauPeintre(_rotation.value * 2 * math.pi),
                ),
                // Le logo, avec un reflet qui glisse dessus
                ShaderMask(
                  blendMode: BlendMode.srcATop,
                  shaderCallback: (zone) => LinearGradient(
                    colors: [
                      Colors.transparent,
                      Colors.white.withValues(alpha: 0.6),
                      Colors.transparent,
                    ],
                    stops: const [0.35, 0.5, 0.65],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    transform: _Brillance(_brillance.value * 3 - 1.2),
                  ).createShader(zone),
                  child: Logo(taille: taille),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final double taille =
    (MediaQuery.sizeOf(context).width * 0.6).clamp(180, 320);
    return Fond(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FadeTransition(
                  opacity: _partie(0, 0.35, Curves.easeIn),
                  child: ScaleTransition(
                    scale: Tween<double>(begin: 0.7, end: 1)
                        .animate(_partie(0, 0.55, Curves.easeOutBack)),
                    child: _logoAnime(taille),
                  ),
                ),
                const SizedBox(height: 26),
                for (int i = 0; i < kLangues.length; i++)
                  FadeTransition(
                    opacity: _partie(
                        0.3 + i * 0.1, 0.5 + i * 0.1, Curves.easeIn),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: kLangues[i].code == langueActuelle.value
                          ? ShaderMask(
                        blendMode: BlendMode.srcIn,
                        shaderCallback: (zone) =>
                            kDegradeOr.createShader(zone),
                        child: Text(
                          kTextes[kLangues[i].code]!['autrement']!,
                          textAlign: TextAlign.center,
                          textDirection: kLangues[i].code == 'ar'
                              ? TextDirection.rtl
                              : TextDirection.ltr,
                          style: titre(24, italique: true, poids: 500),
                        ),
                      )
                          : Text(
                        kTextes[kLangues[i].code]!['autrement']!,
                        textAlign: TextAlign.center,
                        textDirection: kLangues[i].code == 'ar'
                            ? TextDirection.rtl
                            : TextDirection.ltr,
                        style: texte(14, couleur: kOrClair),
                      ),
                    ),
                  ),
                const SizedBox(height: 24),
                // Ligne dorée de chargement, avec un léger éclat
                AnimatedBuilder(
                  animation: _anim,
                  builder: (context, _) => Container(
                    width: 150,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: _anim.value,
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          gradient: kDegradeOr,
                          borderRadius: BorderRadius.circular(3),
                          boxShadow: [
                            BoxShadow(
                              color: kOr.withValues(alpha: 0.6),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Anneau de lumière doré qui tourne autour du logo pendant l'ouverture
class _AnneauPeintre extends CustomPainter {
  final double angle;
  const _AnneauPeintre(this.angle);

  @override
  void paint(Canvas canvas, Size size) {
    final Rect zone = Offset.zero & size;
    final double epaisseur = size.width * 0.012;
    final Paint trait = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = epaisseur
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        transform: GradientRotation(angle),
        colors: const [
          Colors.transparent,
          kOr,
          Colors.transparent,
          Colors.transparent,
        ],
        stops: const [0, 0.18, 0.5, 1],
      ).createShader(zone);
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width / 2 - epaisseur / 2,
      trait,
    );
  }

  @override
  bool shouldRepaint(covariant _AnneauPeintre ancien) =>
      ancien.angle != angle;
}

// Fait glisser un reflet lumineux horizontalement sur le logo
class _Brillance extends GradientTransform {
  final double glissement;
  const _Brillance(this.glissement);

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(bounds.width * glissement, 0, 0);
  }
}

// ============================================================
//  2. CHOIX DE LA LANGUE
// ============================================================
class ChoixLangue extends StatelessWidget {
  const ChoixLangue({super.key});

  @override
  Widget build(BuildContext context) {
    final double hauteur = MediaQuery.sizeOf(context).height;
    return PageLuxe(
      etape: 0,
      menuLangues: false,
      texteBouton: 'commencer',
      onBouton: () {
        enregistrerLangue();
        Navigator.of(context).push(fondu(const Presentation()));
      },
      builder: (context) => Column(
        children: [
          Apparition(0, Logo(taille: (hauteur * 0.17).clamp(100, 170))),
          const SizedBox(height: 18),
          Apparition(
            1,
            Text(t('choisir'),
                textAlign: TextAlign.center, style: titre(26)),
          ),
          const SizedBox(height: 10),
          const Apparition(1, Separateur()),
          const SizedBox(height: 16),
          for (int i = 0; i < kLangues.length; i++)
            Apparition(i + 2, CarteLangue(kLangues[i])),
        ],
      ),
    );
  }
}

class CarteLangue extends StatelessWidget {
  final Langue langue;
  const CarteLangue(this.langue, {super.key});

  @override
  Widget build(BuildContext context) {
    final bool choisie = langueActuelle.value == langue.code;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Verre(
        choisi: choisie,
        rayon: 18,
        onTap: () => langueActuelle.value = langue.code,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white12,
                ),
                child:
                Text(langue.drapeau, style: const TextStyle(fontSize: 22)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  t('lang_${langue.code}'),
                  style: texte(16,
                      poids: choisie ? FontWeight.w600 : FontWeight.w400),
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: choisie ? kDegradeOr : null,
                  border: choisie ? null : Border.all(color: Colors.white38),
                ),
                child: choisie
                    ? const Icon(Icons.check_rounded, size: 17, color: kNuit)
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
//  3. PRÉSENTATION
// ============================================================
class Presentation extends StatelessWidget {
  const Presentation({super.key});

  @override
  Widget build(BuildContext context) {
    final double hauteur = MediaQuery.sizeOf(context).height;
    return PageLuxe(
      etape: 1,
      defile: false,
      texteBouton: 'continuer',
      onBouton: () => Navigator.of(context).push(fondu(const PageProfil())),
      builder: (context) => Column(
        children: [
          Apparition(0, Logo(taille: (hauteur * 0.13).clamp(90, 140))),
          const SizedBox(height: 12),
          Apparition(
            1,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              textDirection: TextDirection.ltr,
              children: [
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: TexteOr(t('titre'), style: titre(32)),
                  ),
                ),
                const SizedBox(width: 8),
                const Text('🇧🇪', style: TextStyle(fontSize: 26)),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Apparition(
            2,
            Text(
              t('sousTitre'),
              textAlign: TextAlign.center,
              style: titre(18, italique: true, poids: 500),
            ),
          ),
          const SizedBox(height: 8),
          const Apparition(2, Separateur()),
          const SizedBox(height: 10),
          Apparition(
            3,
            Verre(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Text(t('texte1'),
                        textAlign: TextAlign.center,
                        style: texte(13, hauteur: 1.6)),
                    const SizedBox(height: 10),
                    Text(t('texte2'),
                        textAlign: TextAlign.center,
                        style: texte(13,
                            couleur: kOrClair,
                            poids: FontWeight.w500,
                            hauteur: 1.6)),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Apparition(4, Paysages()),
          const SizedBox(height: 6),
          Text(t('astuce'),
              textAlign: TextAlign.center,
              style: texte(11, couleur: Colors.white70)),
          const SizedBox(height: 10),
          Apparition(
            5,
            Text(
              t('slogan'),
              textAlign: TextAlign.center,
              style: titre(15, couleur: kOrClair, italique: true, poids: 500),
            ),
          ),
        ],
      ),
    );
  }
}

// Fiche d'un paysage (sans texte explicatif)
void montrerExplication(BuildContext context, String cle) {
  final String code = langueActuelle.value;
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: kNuit,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (context) => Directionality(
      textDirection: code == 'ar' ? TextDirection.rtl : TextDirection.ltr,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  'assets/$cle.jpg',
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      Icon(kPaysages[cle], color: kOr, size: 56),
                ),
              ),
              const SizedBox(height: 16),
              Text(t(cle), style: titre(24, couleur: kOrClair)),
            ],
          ),
        ),
      ),
    ),
  );
}

// Tuiles des paysages : toucher une tuile change le fond
class Paysages extends StatelessWidget {
  Paysages({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> cles = kPaysages.keys.toList();
    return ValueListenableBuilder<int>(
      valueListenable: paysage,
      builder: (context, actuel, _) => Row(
        children: [
          for (int i = 0; i < cles.length; i++)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: Verre(
                  choisi: i == actuel,
                  rayon: 14,
                  onTap: () {
                    choisirPaysage(i);
                    montrerExplication(context, cles[i]);
                  },
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 3, vertical: 9),
                    child: Column(
                      children: [
                        Icon(kPaysages[cles[i]], color: kOr, size: 22),
                        const SizedBox(height: 5),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(t(cles[i]),
                              style: texte(12, poids: FontWeight.w500)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ============================================================
//  4. PRÉNOM + HOMME / FEMME
// ============================================================
class PageProfil extends StatefulWidget {
  const PageProfil({super.key});

  @override
  State<PageProfil> createState() => _PageProfilState();
}

class _PageProfilState extends State<PageProfil> {
  final TextEditingController _prenom = TextEditingController();
  String? _genre; // 'h' = homme, 'f' = femme
  String? _emoji; // avatar choisi
  final Map<String, String> _choisis = {}; // dernier avatar par genre

  final List<String> _avatarsHommes = [
    '👨', '👨‍🦰', '👨‍🦱', '👨‍🦳', '🧔', '👦', '🤵', '👨‍🚀', '👨‍✈️', '🧑‍💼', '🕵️‍♂️', '🥷',
  ];

  final List<String> _avatarsFemmes = [
    '👩', '👩‍🦰', '👩‍🦱', '👩‍🦳', '👱‍♀️', '👰', '💃', '👸', '👩‍💻', '👩‍🎨', '👩‍🚀', '👩‍🔬',
  ];

  @override
  void dispose() {
    _prenom.dispose();
    super.dispose();
  }

  void _valider() {
    final String prenom = _prenom.text.trim();
    if (prenom.isEmpty || _emoji == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: kNuit,
          content: Text(t('erreur'),
              textDirection: langueActuelle.value == 'ar'
                  ? TextDirection.rtl
                  : TextDirection.ltr,
              style: texte(13, couleur: kOrClair)),
        ),
      );
      return;
    }
    enregistrerProfil(prenom, _emoji!);
    FocusScope.of(context).unfocus();
    Navigator.of(context)
        .push(fondu(Bienvenue(prenom: prenom, emoji: _emoji!)));
  }

  Widget _choix(String genre, String emoji, String nom) {
    final bool choisi = _genre == genre;
    return Expanded(
      child: AnimatedScale(
        scale: choisi ? 1.04 : 1,
        duration: const Duration(milliseconds: 250),
        child: Verre(
          choisi: choisi,
          onTap: () {
            if (_genre == genre) return;
            setState(() {
              _genre = genre;
              _emoji = _choisis[genre] ?? emoji;
            });
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              children: [
                Text(_choisis[genre] ?? emoji,
                    style: const TextStyle(fontSize: 40)),
                const SizedBox(height: 4),
                Text(nom,
                    style: texte(15,
                        couleur: choisi ? kOrClair : kIvoire,
                        poids: FontWeight.w600)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Grille des 12 avatars (hommes ou femmes)
  Widget _avatars() {
    if (_genre == null) return const SizedBox(width: double.infinity);
    final List<String> liste =
    _genre == 'h' ? _avatarsHommes : _avatarsFemmes;
    return Column(
      key: ValueKey<String>(_genre!),
      children: [
        const SizedBox(height: 18),
        Text(t('avatar'), style: titre(17, couleur: kOrClair, poids: 500)),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 6,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          children: [
            for (final String a in liste)
              GestureDetector(
                onTap: () => setState(() {
                  _emoji = a;
                  _choisis[_genre!] = a;
                }),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _emoji == a
                        ? kOr.withValues(alpha: 0.3)
                        : kNuit.withValues(alpha: 0.6),
                    border: Border.all(
                      color: _emoji == a ? kOr : Colors.white24,
                      width: _emoji == a ? 2 : 1,
                    ),
                  ),
                  child: FittedBox(child: Text(a)),
                ),
              ),
          ],
        ),
      ],
    );
  }

  OutlineInputBorder _bord(Color couleur, double epaisseur) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide(color: couleur, width: epaisseur),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageLuxe(
      etape: 2,
      texteBouton: 'continuer',
      onBouton: _valider,
      builder: (context) => Column(
        children: [
          Apparition(
            0,
            _emoji == null
                ? Logo(taille: 90)
                : Container(
              width: 96,
              height: 96,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: kNuit,
                border: Border.all(color: kOr, width: 3),
              ),
              child: Text(_emoji!, style: const TextStyle(fontSize: 52)),
            ),
          ),
          const SizedBox(height: 16),
          Apparition(
            1,
            Text(t('profil'),
                textAlign: TextAlign.center, style: titre(28)),
          ),
          const SizedBox(height: 10),
          const Apparition(1, Separateur()),
          const SizedBox(height: 18),
          Apparition(
            2,
            TextField(
              controller: _prenom,
              textCapitalization: TextCapitalization.words,
              cursorColor: kOr,
              style: texte(16),
              decoration: InputDecoration(
                hintText: t('prenom'),
                hintStyle: texte(15, couleur: Colors.white60),
                prefixIcon:
                const Icon(Icons.person_outline_rounded, color: kOr),
                filled: true,
                fillColor: kNuit.withValues(alpha: 0.6),
                contentPadding: const EdgeInsets.symmetric(vertical: 18),
                enabledBorder: _bord(kOr.withValues(alpha: 0.4), 1),
                focusedBorder: _bord(kOr, 1.8),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Apparition(3, Text(t('vousEtes'), style: titre(19, poids: 500))),
          const SizedBox(height: 12),
          Apparition(
            4,
            Row(
              children: [
                _choix('h', _avatarsHommes.first, t('homme')),
                const SizedBox(width: 14),
                _choix('f', _avatarsFemmes.first, t('femme')),
              ],
            ),
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            child: _avatars(),
          ),
        ],
      ),
    );
  }
}

// ============================================================
//  5. BIENVENUE
// ============================================================
class Bienvenue extends StatelessWidget {
  final String prenom;
  final String emoji;
  const Bienvenue({super.key, required this.prenom, required this.emoji});

  @override
  Widget build(BuildContext context) {
    return PageLuxe(
      etape: 3,
      defile: false,
      texteBouton: 'continuer',
      // Fin de l’inscription : on ouvre l’accueil, sans retour possible
      onBouton: () => Navigator.of(context).pushAndRemoveUntil(
        fondu(Accueil(prenom: prenom, emoji: emoji)),
            (route) => false,
      ),
      builder: (context) => Column(
        children: [
          Apparition(
            0,
            Container(
              width: 150,
              height: 150,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: kDegradeOr,
                boxShadow: [
                  BoxShadow(
                      color: kOr.withValues(alpha: 0.45), blurRadius: 40),
                ],
              ),
              child: Container(
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                    shape: BoxShape.circle, color: kNuit),
                child: Text(emoji, style: const TextStyle(fontSize: 76)),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Apparition(
              1,
              Text(t('bienvenue'),
                  style: titre(24, italique: true, poids: 500))),
          Apparition(
            2,
            FittedBox(
              fit: BoxFit.scaleDown,
              child: TexteOr(prenom, style: titre(44)),
            ),
          ),
          const SizedBox(height: 10),
          const Apparition(2, Separateur()),
          const SizedBox(height: 16),
          Apparition(
            3,
            Text(t('pret'),
                textAlign: TextAlign.center, style: texte(15, hauteur: 1.6)),
          ),
          const SizedBox(height: 22),
          Apparition(4, Paysages()),
        ],
      ),
    );
  }
}

// ============================================================
//  ÉLÉMENTS COMMUNS
// ============================================================

// Modèle de page : barre du haut, contenu, bouton en bas
class PageLuxe extends StatelessWidget {
  final int etape;
  final WidgetBuilder builder;
  final bool menuLangues;
  final bool defile;
  final String? texteBouton;
  final VoidCallback? onBouton;
  const PageLuxe({
    super.key,
    required this.etape,
    required this.builder,
    this.menuLangues = true,
    this.defile = true,
    this.texteBouton,
    this.onBouton,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: langueActuelle,
      builder: (context, code, _) {
        // L'arabe s'écrit de droite à gauche
        final TextDirection sens =
        code == 'ar' ? TextDirection.rtl : TextDirection.ltr;
        return Fond(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SizedBox(
                      height: 60,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Points(etape: etape),
                          if (menuLangues)
                            Align(
                              alignment: Alignment.centerRight,
                              child: MenuLangues(),
                            ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Directionality(
                      textDirection: sens,
                      child: Column(
                        children: [
                          Expanded(
                            child: defile
                                ? Center(
                              child: SingleChildScrollView(
                                padding: const EdgeInsets.fromLTRB(
                                    24, 6, 24, 12),
                                child: Builder(builder: builder),
                              ),
                            )
                            // Tout tient à l'écran : réduit si besoin
                                : LayoutBuilder(
                              builder: (context, zone) => Center(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: SizedBox(
                                    width: zone.maxWidth,
                                    child: Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          24, 4, 24, 4),
                                      child: Builder(builder: builder),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          if (texteBouton != null)
                            Padding(
                              padding:
                              const EdgeInsets.fromLTRB(24, 6, 24, 18),
                              child: BoutonOr(
                                nom: t(texteBouton!),
                                onTap: onBouton!,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// Fond : paysages de Belgique en fondu, avec un zoom très lent
class Fond extends StatefulWidget {
  final Widget child;
  const Fond({super.key, required this.child});

  @override
  State<Fond> createState() => _FondState();
}

class _FondState extends State<Fond> with SingleTickerProviderStateMixin {
  late final AnimationController _zoom = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 14),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _zoom.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Heure, batterie et notifications en blanc
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light, // Android
        statusBarBrightness: Brightness.dark, // iOS
        systemNavigationBarColor: kNuit,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ColoredBox(color: kNuit),
          ScaleTransition(
            scale: Tween<double>(begin: 1, end: 1.1).animate(_zoom),
            child: ValueListenableBuilder<int>(
              valueListenable: paysage,
              builder: (context, i, _) {
                final String cle = kPaysages.keys.elementAt(i);
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 1600),
                  layoutBuilder: (actuel, anciens) => Stack(
                    fit: StackFit.expand,
                    children: [...anciens, if (actuel != null) actuel],
                  ),
                  child: Image.asset(
                    'assets/$cle.jpg',
                    key: ValueKey<String>(cle),
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Image.asset(kFond, fit: BoxFit.cover),
                  ),
                );
              },
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0, 0.2, 0.6, 1],
                colors: [
                  kNuit.withValues(alpha: 0.75),
                  kNuit.withValues(alpha: 0.30),
                  kNuit.withValues(alpha: 0.55),
                  kNuit.withValues(alpha: 0.92),
                ],
              ),
            ),
          ),
          widget.child,
        ],
      ),
    );
  }
}

// Carte en verre dépoli
class Verre extends StatelessWidget {
  final Widget child;
  final bool choisi;
  final double rayon;
  final VoidCallback? onTap;
  const Verre({
    super.key,
    required this.child,
    this.choisi = false,
    this.rayon = 22,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final BorderRadius bord = BorderRadius.circular(rayon);
    return ClipRRect(
      borderRadius: bord,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          decoration: BoxDecoration(
            borderRadius: bord,
            color: choisi
                ? kOr.withValues(alpha: 0.22)
                : kNuit.withValues(alpha: 0.45),
            border: Border.all(
              color: choisi ? kOr : Colors.white.withValues(alpha: 0.16),
              width: choisi ? 1.6 : 1,
            ),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(onTap: onTap, borderRadius: bord, child: child),
          ),
        ),
      ),
    );
  }
}

class BoutonOr extends StatelessWidget {
  final String nom;
  final VoidCallback onTap;
  const BoutonOr({super.key, required this.nom, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final BorderRadius bord = BorderRadius.circular(30);
    return Container(
      height: 58,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: kDegradeOr,
        borderRadius: bord,
        border: Border.all(color: Colors.white54),
        boxShadow: [
          BoxShadow(
            color: kOr.withValues(alpha: 0.35),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: bord,
          onTap: onTap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(nom,
                  style:
                  texte(17, couleur: kNuit, poids: FontWeight.w600)),
              const SizedBox(width: 10),
              const Icon(Icons.arrow_forward_rounded, color: kNuit),
            ],
          ),
        ),
      ),
    );
  }
}

// Bouton des langues en haut à droite
class MenuLangues extends StatelessWidget {
  MenuLangues({super.key});

  @override
  Widget build(BuildContext context) {
    final Langue actuelle =
    kLangues.firstWhere((l) => l.code == langueActuelle.value);
    return PopupMenuButton<String>(
      color: const Color(0xF20A222B),
      offset: const Offset(0, 46),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: kOr.withValues(alpha: 0.5)),
      ),
      tooltip: t('choisir'),
      onSelected: (code) => langueActuelle.value = code,
      itemBuilder: (context) => [
        for (final l in kLangues)
          PopupMenuItem<String>(
            value: l.code,
            child: Text(
              '${l.drapeau}   ${t('lang_${l.code}')}',
              style: texte(14,
                  couleur: l.code == actuelle.code ? kOr : kIvoire),
            ),
          ),
      ],
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: kNuit.withValues(alpha: 0.55),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: kOr.withValues(alpha: 0.6)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          textDirection: TextDirection.ltr,
          children: [
            Text(actuelle.drapeau, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 6),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 70),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(t('lang_${actuelle.code}'),
                    style: texte(12, poids: FontWeight.w600)),
              ),
            ),
            const Icon(Icons.expand_more_rounded, color: kOr, size: 18),
          ],
        ),
      ),
    );
  }
}

// Points qui montrent l'étape
class Points extends StatelessWidget {
  final int etape;
  const Points({super.key, required this.etape});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      textDirection: TextDirection.ltr,
      children: [
        for (int i = 0; i < 4; i++)
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: i == etape ? 22 : 6,
            height: 6,
            decoration: BoxDecoration(
              color: i == etape ? kOr : Colors.white30,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
      ],
    );
  }
}

class Logo extends StatelessWidget {
  final double taille;
  Logo({super.key, required this.taille});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: taille,
      height: taille,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(taille * 0.2),
        boxShadow: [
          BoxShadow(
            color: kOr.withValues(alpha: 0.35),
            blurRadius: taille * 0.18,
          ),
          BoxShadow(
            color: Colors.black54,
            blurRadius: taille * 0.1,
            offset: Offset(0, taille * 0.05),
          ),
        ],
      ),
      child: Image.asset(
        'assets/logo_${langueActuelle.value}.png',
        errorBuilder: (_, __, ___) => Image.asset(kLogo),
      ),
    );
  }
}

class TexteOr extends StatelessWidget {
  final String contenu;
  final TextStyle style;
  const TexteOr(this.contenu, {super.key, required this.style});

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (zone) => kDegradeOr.createShader(zone),
      child: Text(contenu, textAlign: TextAlign.center, style: style),
    );
  }
}

// Trait doré avec un petit sapin
class Separateur extends StatelessWidget {
  const Separateur({super.key});

  @override
  Widget build(BuildContext context) {
    Widget trait(List<Color> couleurs) => Container(
      width: 56,
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: couleurs),
      ),
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      textDirection: TextDirection.ltr,
      children: [
        trait(const [Colors.transparent, kOr]),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Icon(Icons.park_rounded, color: kOr, size: 16),
        ),
        trait(const [kOr, Colors.transparent]),
      ],
    );
  }
}

// Animation : chaque élément monte doucement, l'un après l'autre
class Apparition extends StatelessWidget {
  final int rang;
  final Widget child;
  const Apparition(this.rang, this.child, {super.key});

  @override
  Widget build(BuildContext context) {
    final int duree = 600 + rang * 110;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: duree),
      curve: Interval(rang * 110 / duree, 1, curve: Curves.easeOutCubic),
      child: child,
      builder: (context, v, enfant) => Opacity(
        opacity: v,
        child: Transform.translate(
          offset: Offset(0, 22 * (1 - v)),
          child: enfant,
        ),
      ),
    );
  }
}