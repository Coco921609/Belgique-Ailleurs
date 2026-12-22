part of 'accueil.dart';

int get _i => ['fr','en','nl','de','ar'].indexOf(langueActuelle.value).clamp(0, 4);
String _tr(String s) => s.split('|')[_i];
String _p(String k) => _tr(_mots[k]!);

const _mots = {
  'villes': 'Villes|Cities|Steden|Städte|المدن',
  'provinces': 'Provinces|Provinces|Provincies|Provinzen|المقاطعات',
  'anv': 'Anvers|Antwerp|Antwerpen|Antwerpen|أنتويرب',
  'foc': 'Flandre occidentale|West Flanders|West-Vlaanderen|Westflandern|فلاندرز الغربية',
  'for': 'Flandre orientale|East Flanders|Oost-Vlaanderen|Ostflandern|فلاندرز الشرقية',
  'hai': 'Hainaut|Hainaut|Henegouwen|Hennegau|إينو',
  'brw': 'Brabant wallon|Walloon Brabant|Waals-Brabant|Wallonisch-Brabant|برابانت الوالونية',
  'bxl': 'Bruxelles|Brussels|Brussel|Brüssel|بروكسل',
  'voir': 'À voir et à faire|See and do|Zien en doen|Sehen und erleben|ماذا ترى وتفعل',
  'conseil': 'Conseils pratiques|Practical tips|Praktische tips|Praktische Tipps|نصائح عملية',
  'savoir': 'À savoir|Good to know|Goed om te weten|Gut zu wissen|معلومات مفيدة',
  'zero': 'Remettre à zéro|Reset|Opnieuw beginnen|Zurücksetzen|إعادة الضبط',
  'zeroQ': 'Effacer tous les tampons et les badges ?|Erase all stamps and badges?|Alle stempels en badges wissen?|Alle Stempel und Abzeichen löschen?|هل تريد مسح كل الأختام والأوسمة؟',
  'non': 'Annuler|Cancel|Annuleren|Abbrechen|إلغاء',
  'aide': 'Touche « J’y suis allé » sur un lieu pour gagner un tampon. Termine une catégorie pour débloquer son badge.|Tap “I’ve been there” on a place to earn a stamp. Complete a category to unlock its badge.|Tik bij een plek op “Ik ben er geweest” voor een stempel. Voltooi een categorie om de badge te krijgen.|Tippe bei einem Ort auf „Ich war dort“, um einen Stempel zu erhalten. Schließe eine Kategorie ab, um ihr Abzeichen freizuschalten.|اضغط «زرت المكان» للحصول على ختم. أكمل فئة كاملة لفتح وسامها.',
  'r0': 'Flandre|Flanders|Vlaanderen|Flandern|فلاندرز',
  'r1': 'Wallonie|Wallonia|Wallonië|Wallonien|والونيا',
  'tout': 'Toute la Belgique|All Belgium|Heel België|Ganz Belgien|كل بلجيكا',
  'lim': 'Limbourg|Limburg|Limburg|Limburg|ليمبورغ',
  'bra': 'Brabant flamand|Flemish Brabant|Vlaams-Brabant|Flämisch-Brabant|برابانت الفلامانية',
  'lie': 'Liège|Liège|Luik|Lüttich|لييج',
  'nam': 'Namur|Namur|Namen|Namur|نامور',
  'lux': 'Luxembourg belge|Belgian Luxembourg|Belgisch-Luxemburg|Belgisch-Luxemburg|لوكسمبورغ البلجيكية',
  'n0': 'Facile|Easy|Makkelijk|Leicht|سهل',
  'n1': 'Moyen|Moderate|Gemiddeld|Mittel|متوسط',
  's0': 'Printemps|Spring|Lente|Frühling|الربيع',
  's1': 'Été|Summer|Zomer|Sommer|الصيف',
  's2': 'Automne|Autumn|Herfst|Herbst|الخريف',
  's3': 'Hiver|Winter|Winter|Winter|الشتاء',
  'saison': 'C’est la saison|In season now|Nu in het seizoen|Jetzt Saison|هذا موسمه',
  'maps': 'Ouvrir Maps|Open Maps|Maps openen|Maps öffnen|فتح الخرائط',
  'tampon': 'J’y suis allé|I’ve been there|Ik ben er geweest|Ich war dort|زرت المكان',
  'defi': 'Défi nature|Nature challenge|Natuuruitdaging|Natur-Aufgabe|تحدي الطبيعة',
  'envie': 'Ton envie du jour|Your mood today|Waar heb je zin in?|Worauf hast du Lust?|ما رغبتك اليوم؟',
  'm0': 'Calme|Calm|Rust|Ruhe|هدوء',
  'm1': 'Aventure|Adventure|Avontuur|Abenteuer|مغامرة',
  'm2': 'Photo|Photo|Foto|Foto|تصوير',
  'boussole': 'Boussole surprise|Surprise compass|Verrassingskompas|Überraschungskompass|بوصلة المفاجآت',
  'badges': 'Mes badges|My badges|Mijn badges|Meine Abzeichen|أوسمتي',
  'passeport': 'Passeport nature|Nature passport|Natuurpaspoort|Naturpass|جواز الطبيعة',
};

// région, province, durée, niveau, saison, envie, défi
class _Info {
  final int region, niveau, saison, envie;
  final String province, duree, defi;
  const _Info(this.region, this.province, this.duree, this.niveau, this.saison, this.envie, this.defi);
}

const _infos = {
  'Sahara de Lommel': _Info(0, 'lim', '1–2 h', 0, 1, 2, 'Trouve une empreinte dans le sable.|Find a footprint in the sand.|Zoek een spoor in het zand.|Finde eine Spur im Sand.|ابحث عن أثر قدم في الرمل.'),
  'Mechelse Heide – Maasmechelen': _Info(0, 'lim', '2–3 h', 0, 1, 0, 'Repère trois couleurs dans la bruyère.|Spot three colours in the heather.|Vind drie kleuren in de heide.|Entdecke drei Farben in der Heide.|اكتشف ثلاثة ألوان في الخلنج.'),
  'Bois de Hal': _Info(0, 'bra', '1–2 h', 0, 0, 2, 'Écoute deux chants d’oiseaux différents.|Hear two different bird songs.|Hoor twee verschillende vogelliedjes.|Höre zwei verschiedene Vogelstimmen.|استمع إلى تغريدين مختلفين.'),
  'Hautes Fagnes': _Info(1, 'lie', '3 h', 1, 3, 0, 'Reste une minute en silence sur les caillebotis.|Stand silent for a minute on the boardwalk.|Wees een minuut stil op het vlonderpad.|Sei eine Minute still auf dem Steg.|قف دقيقة صامتا على الممر الخشبي.'),
  'Cascade du Bayehon': _Info(1, 'lie', '2 h', 1, 0, 1, 'Ferme les yeux et écoute la chute.|Close your eyes and hear the falls.|Sluit je ogen en luister naar het water.|Schließe die Augen und lausche.|أغمض عينيك واستمع للشلال.'),
  'Vallée du Ninglinspo': _Info(1, 'lie', '3 h', 1, 1, 1, 'Compte les passerelles traversées.|Count the footbridges you cross.|Tel de bruggetjes die je oversteekt.|Zähle die überquerten Stege.|عُدَّ الجسور التي تعبرها.'),
  'Vallée de la Semois': _Info(1, 'lux', '3 h', 1, 2, 0, 'Dessine la boucle de la rivière.|Sketch the river bend.|Teken de rivierbocht.|Zeichne die Flussschleife.|ارسم منعطف النهر.'),
  'Fondry des Chiens': _Info(1, 'nam', '1–2 h', 1, 2, 1, 'Trouve un rocher à la forme d’animal.|Find a rock shaped like an animal.|Zoek een rots in de vorm van een dier.|Finde einen Fels in Tierform.|ابحث عن صخرة تشبه حيوانا.'),
};

const _teintes = {
  'dunes': Color(0xFFD9A441), 'forets': Color(0xFF5FA777),
  'cascades': Color(0xFF45B7B0), 'lacs': Color(0xFF5B8FD6),
};

int get _saisonActuelle => ((DateTime.now().month + 9) % 12) ~/ 3;

final ValueNotifier<Set<String>> tamponsActuels = ValueNotifier({});

Future<void> chargerTampons() async {
  final p = await SharedPreferences.getInstance();
  tamponsActuels.value = (p.getStringList('tampons') ?? []).toSet();
}

Future<void> _basculerTampon(String id) async {
  final s = {...tamponsActuels.value};
  if (!s.remove(id)) s.add(id);
  tamponsActuels.value = s;
  final p = await SharedPreferences.getInstance();
  await p.setStringList('tampons', s.toList());
}

Future<void> _ouvrirMaps(LieuBelge l) => launchUrl(
  Uri.https('www.google.com', '/maps/search/', {'api': '1', 'query': '${l.titre}, Belgique'}),
  mode: LaunchMode.externalApplication,
);

Widget _puce(IconData i, String s, Color c) => Container(
  padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
  decoration: BoxDecoration(
    color: kNuit.withValues(alpha: 0.85),
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: c.withValues(alpha: 0.7)),
  ),
  child: Row(mainAxisSize: MainAxisSize.min, children: [
    Icon(i, size: 14, color: c),
    const SizedBox(width: 8),
    Flexible(child: Text(s, style: texte(12, couleur: kIvoire))),
  ]),
);

Widget _bouton(IconData i, String s, VoidCallback f, {bool plein = false}) => FilledButton.icon(
  style: FilledButton.styleFrom(
    backgroundColor: plein ? kOr : Colors.white10,
    foregroundColor: plein ? kNuit : kOrClair,
    minimumSize: const Size(0, 44),
  ),
  onPressed: f,
  icon: Icon(i, size: 18),
  label: Text(s),
);

class CarteLieu extends StatelessWidget {
  final LieuBelge lieu;
  final bool compacte;
  const CarteLieu({super.key, required this.lieu, this.compacte = false});

  @override
  Widget build(BuildContext context) {
    final c = _teintes[lieu.categorie] ?? kOr;
    final d = _infos[lieu.titre]!;
    Widget photo(BoxFit f) => Image.asset(lieu.image, fit: f, width: double.infinity,
        errorBuilder: (_, __, ___) => Image.asset(kFond, fit: f, width: double.infinity));
    return Center(child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 480),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
              colors: [Color.lerp(kNuit, c, 0.22)!, kNuit]),
          border: Border.all(color: c.withValues(alpha: 0.55)),
          boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 18, offset: Offset(0, 8))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          // Photo entière à ses proportions d'origine : rien n'est rogné
          Stack(children: [
            photo(BoxFit.fitWidth),
            PositionedDirectional(top: 12, start: 12, child: _puce(Icons.place_rounded, _p('r${d.region}'), c)),
            PositionedDirectional(top: 10, end: 10, child: _boutonCoeurFavori(lieu.titre)),
            if (d.saison == _saisonActuelle)
              PositionedDirectional(bottom: 12, start: 12, child: _puce(Icons.auto_awesome, _p('saison'), kOrClair)),
          ]),
          Padding(padding: const EdgeInsets.all(20), child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(_lieuTexte(lieu, 'titre'), style: titre(20, couleur: kOrClair)),
            const SizedBox(height: 10),
            Text(_lieuTexte(lieu, 'description'), style: texte(13.5, couleur: Colors.white70, hauteur: 1.5)),
            const SizedBox(height: 16),
            Text(_p('savoir'), style: titre(16, couleur: c)),
            const SizedBox(height: 8),
            Text(_tr(_details[lieu.titre]!), style: texte(13.5, couleur: Colors.white70, hauteur: 1.55)),
            const SizedBox(height: 18),
            for (var n = 0; n < 2; n++) ...[
              Text(_p(n == 0 ? 'voir' : 'conseil'), style: titre(16, couleur: c)),
              const SizedBox(height: 8),
              Text(_tr(_plus[lieu.titre]![n]), style: texte(13.5, couleur: Colors.white70, hauteur: 1.55)),
              const SizedBox(height: 18),
            ],
            Wrap(spacing: 10, runSpacing: 10, children: [
              _puce(Icons.location_city, _tr(_villes[lieu.titre]!), c),
              _puce(Icons.map_outlined, _p(d.province), c),
              _puce(Icons.schedule, d.duree, c),
              _puce(Icons.hiking, _p('n${d.niveau}'), c),
              _puce(Icons.wb_sunny_outlined, _p('s${d.saison}'), c),
            ]),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: c.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(14)),
              child: Text('${_p('defi')} : ${_tr(d.defi)}', style: texte(13, couleur: kIvoire, hauteur: 1.4)),
            ),
            const SizedBox(height: 18),
            ValueListenableBuilder<Set<String>>(
              valueListenable: tamponsActuels,
              builder: (context, s, _) => Wrap(spacing: 10, runSpacing: 10, children: [
                _bouton(Icons.explore, _a('decouvrir'), () => _ouvrirLieu(context, lieu), plein: true),
                _bouton(Icons.directions, _p('maps'), () => _ouvrirMaps(lieu)),
                _bouton(s.contains(lieu.titre) ? Icons.verified : Icons.approval_outlined,
                    _p('tampon'), () => _basculerTampon(lieu.titre)),
              ]),
            ),
          ])),
        ]),
      ),
    ));
  }
}

class CarteBelgiqueInteractive extends StatefulWidget {
  final List<LieuBelge> lieux;
  const CarteBelgiqueInteractive({super.key, required this.lieux});
  @override
  State<CarteBelgiqueInteractive> createState() => _CarteState();
}

class _CarteState extends State<CarteBelgiqueInteractive> {
  LieuBelge? _sel;
  int _region = -1;
  bool _provinces = false;

  // Position réelle (longitude, latitude)
  static const _gps = {
    'Sahara de Lommel': Offset(5.36, 51.24), 'Mechelse Heide – Maasmechelen': Offset(5.64, 50.99),
    'Bois de Hal': Offset(4.29, 50.70), 'Hautes Fagnes': Offset(6.07, 50.50),
    'Cascade du Bayehon': Offset(6.08, 50.48), 'Vallée du Ninglinspo': Offset(5.74, 50.47),
    'Vallée de la Semois': Offset(5.07, 49.81), 'Fondry des Chiens': Offset(4.57, 50.07),
  };
  static const _decalages = {
    'Hautes Fagnes': Offset(0.02, -0.08),
    'Cascade du Bayehon': Offset(0, 0.09),
    'Vallée du Ninglinspo': Offset(-0.05, 0.01),
  };

  // Décalage du NOM de certaines villes trop rapprochées géographiquement (le point, lui, reste à la bonne place)
  static const _decalagesVilles = {
    'Mons|Mons|Bergen|Mons|مونس': Offset(-0.03, -0.022),
    'Charleroi|Charleroi|Charleroi|Charleroi|شارلروا': Offset(0.03, 0.03),
    'Namur|Namur|Namen|Namur|نامور': Offset(0.04, -0.022),
  };

  bool _visible(LieuBelge l) => _region < 0 || _infos[l.titre]!.region == _region;

  Widget _filtre(int r, String s) => ChoiceChip(
    label: Text(s), selected: _region == r,
    selectedColor: r < 0 ? kOr : _couleurs[r], backgroundColor: kNuit,
    labelStyle: texte(12.5, couleur: _region == r ? kNuit : kIvoire),
    onSelected: (_) => setState(() { _region = r; _sel = null; }),
  );

  Widget _pose(Offset o, Widget enfant) => Positioned(
    left: o.dx, top: o.dy,
    child: IgnorePointer(child: FractionalTranslation(translation: const Offset(-0.5, -0.5), child: enfant)),
  );

  Widget _etiquetteProvince(String s, double taille) => Text(s, textAlign: TextAlign.center,
      style: texte(taille, couleur: kIvoire, poids: FontWeight.w700, hauteur: 1.15).copyWith(shadows: const [
        Shadow(color: Colors.black, blurRadius: 4), Shadow(color: Colors.black, blurRadius: 10),
      ]));

  Widget _nom(String s, double x, double y, Size t, double taille) => Positioned(
    left: x * t.width, top: y * t.height,
    child: IgnorePointer(child: FractionalTranslation(
      translation: const Offset(-0.5, -0.5),
      child: _etiquetteProvince(s, taille),
    )),
  );

  @override
  Widget build(BuildContext context) => Column(children: [
    Wrap(spacing: 10, runSpacing: 8, children: [_filtre(-1, _p('tout')), _filtre(0, _p('r0')), _filtre(1, _p('r1'))]),
    const SizedBox(height: 14),
    Wrap(spacing: 10, runSpacing: 8, children: [
      for (final (v, k) in [(false, 'villes'), (true, 'provinces')])
        ChoiceChip(
          label: Text(_p(k)), selected: _provinces == v,
          selectedColor: kOr, backgroundColor: kNuit,
          labelStyle: texte(12.5, couleur: _provinces == v ? kNuit : kIvoire),
          onSelected: (_) => setState(() => _provinces = v),
        ),
    ]),
    const SizedBox(height: 22),
    Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
            colors: [Color(0xFF12394A), Color(0xFF071B24)]),
        border: Border.all(color: kOr, width: 1.5),
        boxShadow: const [BoxShadow(color: Colors.black54, blurRadius: 20, offset: Offset(0, 8))],
      ),
      child: AspectRatio(aspectRatio: kRatioCarte, child: LayoutBuilder(builder: (context, box) {
        final t = Size(box.maxWidth, box.maxHeight);
        Offset vrai(LieuBelge l) => _xy(_gps[l.titre]!, t);
        Offset pos(LieuBelge l) {
          final d = _decalages[l.titre] ?? Offset.zero;
          return vrai(l) + Offset(d.dx * t.width, d.dy * t.height);
        }
        return Stack(clipBehavior: Clip.none, children: [
          Positioned.fill(child: Image.asset(kCarteBelgique, fit: BoxFit.fill)),
          Positioned.fill(child: CustomPaint(painter: _Traits([
            for (final l in widget.lieux) (vrai(l), pos(l))]))),
          for (final (r, x, y) in [(0, 0.13, 0.02), (1, 0.22, 0.86)])
            _pose(Offset(x * t.width, y * t.height), Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(color: _couleurs[r], borderRadius: BorderRadius.circular(20)),
              child: Text(_p('r$r'), style: titre(t.width / 22, couleur: kNuit)),
            )),
          if (_provinces) ...[
            for (final (k, lon, lat, r) in _posProvinces)
              if (_region < 0 || _region == r)
                _pose(_xy(Offset(lon, lat), t), _etiquetteProvince(_p(k).replaceAll(' ', '\n'), t.width / 42)),
          ] else ...[
            for (final (v, lon, lat, r) in _posVilles)
              if (_region < 0 || _region == r) ...[
                _pose(_xy(Offset(lon, lat), t), const Icon(Icons.circle, size: 5, color: kIvoire)),
                _pose(_xy(Offset(lon, lat), t) + const Offset(0, 15) + Offset(
                    (_decalagesVilles[v]?.dx ?? 0) * t.width, (_decalagesVilles[v]?.dy ?? 0) * t.height),
                    _etiquetteProvince(_tr(v), t.width / 40)),
              ],
          ],
          if (!_provinces) _nom(_p('bxl'), 0.47, 0.28, t, 11),
          for (var i = 0; i < widget.lieux.length; i++)
            Positioned(
              left: pos(widget.lieux[i]).dx - 14, top: pos(widget.lieux[i]).dy - 14,
              child: GestureDetector(
                onTap: () => setState(() => _sel = widget.lieux[i]),
                child: Opacity(opacity: _visible(widget.lieux[i]) ? 1 : 0.25, child: _numero(i, widget.lieux[i])),
              ),
            ),
        ]);
      })),
    ),
    if (_sel != null) ...[const SizedBox(height: 20), CarteLieu(lieu: _sel!)],
    for (var r = 0; r < 2; r++)
      if (_region < 0 || _region == r) ...[
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 24, 4, 12),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(_p('r$r'), style: titre(22, couleur: _couleurs[r])),
          ),
        ),
        for (var i = 0; i < widget.lieux.length; i++)
          if (_infos[widget.lieux[i].titre]!.region == r) _ligne(i, widget.lieux[i]),
      ],
  ]);

  // Une ligne par lieu : nom entier, puis province
  Widget _ligne(int i, LieuBelge l) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Material(
      color: kNuit.withValues(alpha: 0.92),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: _sel == l ? kOr : Colors.white24, width: _sel == l ? 2 : 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: _numero(i, l),
        title: Text(_lieuTexte(l, 'titre'), style: texte(15, couleur: kIvoire, poids: FontWeight.w600)),
        subtitle: Text('${_tr(_villes[l.titre]!)}, ${_p(_infos[l.titre]!.province)}', style: texte(12.5, couleur: Colors.white70)),
        trailing: const Icon(Icons.chevron_right_rounded, color: kOr),
        onTap: () => setState(() => _sel = l),
      ),
    ),
  );

  Widget _numero(int i, LieuBelge l) => Container(
    width: 28, height: 28, alignment: Alignment.center,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: _sel == l ? kOr : kNuit,
      border: Border.all(color: _teintes[l.categorie] ?? kOr, width: 2.5),
    ),
    child: Text('${i + 1}', style: texte(12, couleur: _sel == l ? kNuit : kOrClair, poids: FontWeight.w700)),
  );
}

// Limite approximative entre la Flandre et la Wallonie (en % de l'image)

class _Traits extends CustomPainter {
  final List<(Offset, Offset)> traits;
  _Traits(this.traits);
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = kNuit..strokeWidth = 1.5;
    for (final (a, b) in traits) {
      canvas.drawLine(a, b, p);
      canvas.drawCircle(a, 3, p);
    }
  }
  @override
  bool shouldRepaint(_Traits old) => true;
}

Widget _enteteCategorie(String cat, {VoidCallback? onTap, VoidCallback? retour}) {
  final c = _teintes[cat] ?? kOr;
  final lieux = lieuxParCategorie(cat);
  final regions = {for (final l in lieux) _p('r${_infos[l.titre]!.region}')};
  return InkWell(onTap: onTap, borderRadius: BorderRadius.circular(26), child: Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(26),
      gradient: LinearGradient(colors: [Color.lerp(kNuit, c, 0.6)!, kNuit]),
      border: Border.all(color: c.withValues(alpha: 0.6)),
    ),
    child: Row(children: [
      if (retour != null) IconButton(onPressed: retour, icon: const BackButtonIcon(), color: kIvoire),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(t(cat), style: titre(25, couleur: kIvoire)),
        const SizedBox(height: 6),
        Text('${regions.join(', ')}\n${lieux.length} ${_a('lieux')}', style: texte(13, couleur: Colors.white70)),
      ])),
      Icon(kPaysages[cat], size: 46, color: c),
    ]),
  ));
}

class PageCategorie extends StatelessWidget {
  final String categorie, prenom, emoji;
  const PageCategorie({super.key, required this.categorie, required this.prenom, required this.emoji});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<String>(
    valueListenable: langueActuelle,
    builder: (context, code, _) => Directionality(
      textDirection: code == 'ar' ? TextDirection.rtl : TextDirection.ltr,
      child: Fond(child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(child: ListView(padding: const EdgeInsets.all(16), children: [
          _enteteCategorie(categorie, retour: () => Navigator.of(context).pop()),
          for (final l in lieuxParCategorie(categorie)) ...[const SizedBox(height: 18), CarteLieu(lieu: l)],
        ])),
      )),
    ),
  );
}

class _Explorer extends StatefulWidget {
  const _Explorer();
  @override
  State<_Explorer> createState() => _ExplorerState();
}

class _ExplorerState extends State<_Explorer> {
  int _envie = 0;
  LieuBelge? _choix;

  @override
  Widget build(BuildContext context) => Column(children: [
    Text(_p('envie'), textAlign: TextAlign.center, style: titre(20, couleur: kOrClair)),
    const SizedBox(height: 10),
    Wrap(spacing: 8, children: [
      for (var m = 0; m < 3; m++)
        ChoiceChip(
          label: Text(_p('m$m')), selected: _envie == m,
          selectedColor: kOr, backgroundColor: kNuit,
          labelStyle: texte(13, couleur: _envie == m ? kNuit : kIvoire),
          onSelected: (_) => setState(() { _envie = m; _choix = null; }),
        ),
    ]),
    const SizedBox(height: 10),
    _bouton(Icons.explore, _p('boussole'), () {
      var l = _lieuxBelges.where((x) => _infos[x.titre]!.envie == _envie).toList();
      final neufs = l.where((x) => !tamponsActuels.value.contains(x.titre) && x != _choix).toList();
      if (neufs.isNotEmpty) l = neufs;
      setState(() => _choix = l[Random().nextInt(l.length)]);
    }, plein: true),
    if (_choix != null) ...[const SizedBox(height: 14), CarteLieu(lieu: _choix!)],
  ]);
}

class _Passeport extends StatelessWidget {
  final bool badges;
  const _Passeport({this.badges = true});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Set<String>>(
    valueListenable: tamponsActuels,
    builder: (context, s, _) {
      bool cat(String c) => lieuxParCategorie(c).every((l) => s.contains(l.titre));
      final liste = [
        ('Roi des sables|Sand King|Zandkoning|Sandkönig|ملك الرمال', 'dunes', cat('dunes')),
        ('Esprit des bois|Forest Spirit|Bosgeest|Waldgeist|روح الغابة', 'forets', cat('forets')),
        ('Dompteur de chutes|Falls Tamer|Watervaltemmer|Wasserfallbezwinger|مروض الشلالات', 'cascades', cat('cascades')),
        ('Maître des vallées|Valley Master|Meester der valleien|Meister der Täler|سيد الوديان', 'lacs', cat('lacs')),
      ];
      return Column(children: [
        Text('${_p(badges ? 'badges' : 'passeport')}  ${s.length}/${_lieuxBelges.length}',
            textAlign: TextAlign.center, style: titre(badges ? 20 : 14, couleur: kOrClair)),
        const SizedBox(height: 10),
        LinearProgressIndicator(value: s.length / _lieuxBelges.length, minHeight: 8,
            color: kOr, backgroundColor: Colors.white12, borderRadius: BorderRadius.circular(8)),
        const SizedBox(height: 10),
        _bouton(Icons.restart_alt_rounded, _p('zero'), () => _remettreAZero(context)),
        if (badges) ...[
          const SizedBox(height: 10),
          Text(_p('aide'), textAlign: TextAlign.center, style: texte(13, couleur: Colors.white70, hauteur: 1.5)),
          const SizedBox(height: 14),
          Wrap(alignment: WrapAlignment.center, spacing: 10, runSpacing: 14, children: [
            for (final (nom, c, ok) in liste)
              SizedBox(width: 140, child: Column(children: [
                Container(
                  width: 76, height: 76,
                  decoration: ShapeDecoration(
                    shape: StarBorder.polygon(sides: 6, pointRounding: 0.3,
                        side: BorderSide(color: ok ? kOrClair : Colors.white24, width: 2)),
                    gradient: LinearGradient(colors: ok ? [_teintes[c]!, kOr] : [kNuit, kNuit]),
                  ),
                  child: Icon(ok ? kPaysages[c] : Icons.lock_outline, color: ok ? kNuit : Colors.white38, size: 30),
                ),
                const SizedBox(height: 6),
                Text(_tr(nom), textAlign: TextAlign.center, style: texte(12, couleur: kIvoire)),
              ])),
          ]),
        ],
      ]);
    },
  );
}

const _details = {
  'Sahara de Lommel': 'Au XIXe siècle, les fumées de l’industrie du zinc ont détruit la végétation et laissé le sable à nu. Prévois de bonnes chaussures : marcher dans le sable fatigue vite.|In the 19th century, fumes from the zinc industry destroyed the vegetation and left the sand bare. Wear good shoes: walking on sand is tiring.|In de 19e eeuw vernielden de dampen van de zinkindustrie de begroeiing, waardoor het zand bloot kwam te liggen. Draag goede schoenen: wandelen in zand is vermoeiend.|Im 19. Jahrhundert zerstörten Abgase der Zinkindustrie die Vegetation und legten den Sand frei. Trage gute Schuhe: Gehen im Sand ist anstrengend.|في القرن التاسع عشر أتلفت أدخنة صناعة الزنك النباتات فانكشفت الرمال. ارتد حذاء مناسبا لأن المشي في الرمل متعب.',
  'Mechelse Heide – Maasmechelen': 'Ces landes font partie du parc national de la Haute Campine. La bruyère devient violette surtout en août et au début de septembre. Reste sur les sentiers balisés.|This heathland is part of the Hoge Kempen National Park. The heather turns purple mainly in August and early September. Stay on the marked paths.|Deze heide hoort bij Nationaal Park Hoge Kempen. De heide kleurt vooral paars in augustus en begin september. Blijf op de gemarkeerde paden.|Die Heide gehört zum Nationalpark Hoge Kempen. Sie blüht vor allem im August und Anfang September violett. Bleibe auf den markierten Wegen.|هذه السهول جزء من الحديقة الوطنية هوخه كيمبن. يزهر الخلنج بالبنفسجي غالبا في أغسطس وبداية سبتمبر. ابق على المسارات المحددة.',
  'Bois de Hal': 'Les jacinthes fleurissent en général de la mi-avril au début de mai, selon la météo. Elles sont fragiles : ne marche jamais dessus.|The bluebells usually flower from mid-April to early May, depending on the weather. They are fragile: never step on them.|De boshyacinten bloeien meestal van half april tot begin mei, afhankelijk van het weer. Ze zijn kwetsbaar: stap er nooit op.|Die Hasenglöckchen blühen je nach Wetter meist von Mitte April bis Anfang Mai. Sie sind empfindlich: Tritt niemals darauf.|تزهر عادة من منتصف أبريل إلى بداية مايو حسب الطقس. الأزهار هشة فلا تدسها أبدا.',
  'Hautes Fagnes': 'C’est ici que se trouve le point le plus haut de Belgique, le Signal de Botrange, à 694 mètres. Certaines zones ferment en cas de risque d’incendie : vérifie avant de partir.|Belgium’s highest point, the Signal de Botrange at 694 metres, is here. Some areas close when there is a fire risk: check before you go.|Hier ligt het hoogste punt van België, het Signaal van Botrange, op 694 meter. Sommige zones sluiten bij brandgevaar: controleer dit vooraf.|Hier liegt Belgiens höchster Punkt, das Signal de Botrange mit 694 Metern. Bei Brandgefahr sind manche Gebiete gesperrt: Informiere dich vorher.|هنا أعلى نقطة في بلجيكا، سينيال دو بوترانج، على ارتفاع 694 مترا. تغلق بعض المناطق عند خطر الحرائق فتحقق قبل الذهاب.',
  'Cascade du Bayehon': 'La chute, haute d’environ 9 mètres, se rejoint par un sentier le long du ruisseau. Elle est plus impressionnante après la pluie, mais les pierres sont alors glissantes.|The fall, about 9 metres high, is reached by a path along the stream. It is more impressive after rain, but the stones are then slippery.|De waterval, ongeveer 9 meter hoog, bereik je via een pad langs de beek. Na regen is hij indrukwekkender, maar de stenen zijn dan glad.|Den etwa 9 Meter hohen Wasserfall erreicht man über einen Pfad am Bach. Nach Regen wirkt er stärker, doch die Steine sind dann rutschig.|يبلغ ارتفاع الشلال نحو 9 أمتار ويوصل إليه مسار بمحاذاة الجدول. يكون أروع بعد المطر لكن الصخور تصبح زلقة.',
  'Vallée du Ninglinspo': 'La promenade remonte la rivière avec des passerelles et des bassins naturels, comme le Bain de Diane. Le sol est inégal : prends des chaussures de marche.|The walk follows the river upstream past footbridges and natural pools such as Diana’s Bath. The ground is uneven: wear hiking shoes.|De wandeling volgt de rivier stroomopwaarts langs bruggetjes en natuurlijke poelen, zoals het Bad van Diana. De bodem is oneffen: draag wandelschoenen.|Der Weg führt flussaufwärts über Stege und vorbei an Becken wie dem Bad der Diana. Der Boden ist uneben: Trage Wanderschuhe.|يصعد المسار مع النهر عبر جسور صغيرة وأحواض طبيعية مثل حمام ديانا. الأرض غير مستوية فارتد حذاء المشي.',
  'Vallée de la Semois': 'La Semois serpente avant de rejoindre la Meuse. Le point de vue du Tombeau du Géant, près de Botassart, montre l’une de ses plus belles boucles.|The Semois winds its way to the Meuse. The Giant’s Tomb viewpoint near Botassart shows one of its finest loops.|De Semois kronkelt naar de Maas. Het uitzichtpunt Graf van de Reus bij Botassart toont een van de mooiste bochten.|Die Semois schlängelt sich zur Maas. Der Aussichtspunkt „Grab des Riesen“ bei Botassart zeigt eine ihrer schönsten Schleifen.|يتعرج نهر سيموا حتى يصب في الموز. تطل نقطة «قبر العملاق» قرب بوتاسار على أحد أجمل منعطفاته.',
  'Fondry des Chiens': 'Près de Nismes, l’eau a creusé le calcaire pendant des milliers d’années. Le site abrite des plantes rares et les rochers peuvent être glissants.|Near Nismes, water has carved the limestone over thousands of years. The site shelters rare plants and the rocks can be slippery.|Bij Nismes heeft water duizenden jaren lang de kalksteen uitgesleten. Er groeien zeldzame planten en de rotsen kunnen glad zijn.|Bei Nismes hat Wasser den Kalkstein über Jahrtausende ausgehöhlt. Hier wachsen seltene Pflanzen, und die Felsen können rutschig sein.|قرب نيسم نحتت المياه الصخر الجيري عبر آلاف السنين. في الموقع نباتات نادرة وقد تكون الصخور زلقة.',
};

Future<void> _remettreAZero(BuildContext context) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (c) => Directionality(
      textDirection: langueActuelle.value == 'ar' ? TextDirection.rtl : TextDirection.ltr,
      child: AlertDialog(
        backgroundColor: kNuit,
        title: Text(_p('zero'), style: titre(20, couleur: kOrClair)),
        content: Text(_p('zeroQ'), style: texte(14, couleur: kIvoire)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(_p('non'))),
          _bouton(Icons.restart_alt_rounded, _p('zero'), () => Navigator.pop(c, true), plein: true),
        ],
      ),
    ),
  );
  if (ok != true) return;
  tamponsActuels.value = {};
  final p = await SharedPreferences.getInstance();
  await p.remove('tampons');
}


const _couleurs = [Color(0xFF5FC2CC), Color(0xFFE5929B)];

Offset _xy(Offset g, Size t) => Offset((g.dx - 2.425) / 4.104 * t.width, (51.581 - g.dy) / 2.160 * t.height);

// [à voir et à faire, conseil pratique]
const _plus = {
  'Sahara de Lommel': [
    'Admire le sable, le plan d’eau et les pins depuis la tour d’observation. Fais le tour à pied et reviens au coucher du soleil pour les photos.|Admire the sand, water and pines from the lookout tower. Walk around and return at sunset for photos.|Bewonder zand, water en dennen vanaf de uitkijktoren. Wandel rond en kom bij zonsondergang terug voor foto’s.|Bewundere Sand, Wasser und Kiefern vom Aussichtsturm. Geh herum und fotografiere bei Sonnenuntergang.|تأمل الرمال والماء والصنوبر من برج المراقبة. تجول حولها وعد عند الغروب للتصوير.',
    'Emporte de l’eau et une casquette : il y a peu d’ombre.|Bring water and a cap: there is little shade.|Neem water en een pet mee: er is weinig schaduw.|Nimm Wasser und eine Kappe mit: Es gibt wenig Schatten.|خذ ماء وقبعة فالظل قليل.',
  ],
  'Mechelse Heide – Maasmechelen': [
    'Découvre les collines, les points de vue et les anciennes carrières devenues des plans d’eau. Plusieurs promenades balisées permettent aussi d’observer les oiseaux.|Discover hills, viewpoints and old quarries turned into lakes. Marked walks are good for birdwatching too.|Ontdek heuvels, uitzichtpunten en oude groeven die plassen werden. Op de wandelroutes kun je ook vogels kijken.|Entdecke Hügel, Aussichtspunkte und alte Gruben, die zu Seen wurden. Auf den Wegen kann man Vögel beobachten.|اكتشف التلال ونقاط المشاهدة والمحاجر القديمة التي صارت بحيرات. المسارات مناسبة أيضا لمراقبة الطيور.',
    'Viens le matin pour la lumière et prends un coupe-vent.|Come in the morning for the light and bring a windbreaker.|Kom ’s ochtends voor het licht en neem een windjack mee.|Komm morgens wegen des Lichts und nimm eine Windjacke mit.|تعال صباحا من أجل الضوء وخذ سترة واقية من الريح.',
  ],
  'Bois de Hal': [
    'Marche sous les grands hêtres au milieu du tapis bleu. Avec de la patience, tu peux apercevoir un chevreuil.|Walk beneath tall beeches amid the blue carpet. With patience you may see a roe deer.|Wandel onder hoge beuken door het blauwe tapijt. Met geduld zie je misschien een ree.|Geh unter hohen Buchen durch den blauen Teppich. Mit Geduld siehst du vielleicht ein Reh.|امش تحت أشجار الزان العالية وسط البساط الأزرق. بالصبر قد ترى أيلا صغيرا.',
    'En avril, préfère un jour de semaine, tôt le matin.|In April, choose an early weekday morning.|Kies in april een vroege weekdag.|Komm im April früh an einem Werktag.|في أبريل اختر صباحا باكرا من أيام العمل.',
  ],
  'Hautes Fagnes': [
    'Parcours les caillebotis entre tourbières et grands horizons. Visite aussi la Maison du Parc naturel à Botrange.|Follow boardwalks across bogs and wide horizons. Also visit the Nature Park centre at Botrange.|Volg de vlonderpaden door het veen met weidse uitzichten. Bezoek ook het natuurparkcentrum in Botrange.|Folge den Stegen durch Moore mit weitem Horizont. Besuche auch das Naturparkzentrum in Botrange.|اسلك الممرات الخشبية بين المستنقعات والآفاق الواسعة. زر أيضا مركز الحديقة الطبيعية في بوترانج.',
    'La météo change vite : prends un pull chaud et une veste de pluie.|The weather changes fast: bring a warm layer and a rain jacket.|Het weer slaat snel om: neem een warme trui en regenjas mee.|Das Wetter wechselt schnell: Nimm Pullover und Regenjacke mit.|الطقس يتغير بسرعة فخذ ملابس دافئة وسترة مطر.',
  ],
  'Cascade du Bayehon': [
    'Suis le ruisseau à travers la forêt moussue jusqu’à la chute. Le château de Reinhardstein, dans la région, complète la sortie.|Follow the stream through mossy forest to the fall. Reinhardstein Castle, in the area, completes the trip.|Volg de beek door het mosrijke bos tot de waterval. Kasteel Reinhardstein in de buurt maakt de uitstap compleet.|Folge dem Bach durch den moosigen Wald zum Wasserfall. Burg Reinhardstein in der Nähe ergänzt den Ausflug.|اتبع الجدول عبر الغابة المكسوة بالطحالب إلى الشلال. تكتمل النزهة بزيارة قلعة راينهاردشتاين القريبة.',
    'Le sentier ne convient pas aux poussettes.|The path is not suitable for pushchairs.|Het pad is niet geschikt voor kinderwagens.|Der Pfad ist nicht für Kinderwagen geeignet.|المسار غير مناسب لعربات الأطفال.',
  ],
  'Vallée du Ninglinspo': [
    'Passe de passerelle en passerelle et découvre les Bains de Diane et de Vénus. La forêt offre de jolis coins pour une pause.|Cross footbridge after footbridge and find the Baths of Diana and Venus. The forest has lovely spots for a break.|Ga van brug tot brug en ontdek de Baden van Diana en Venus. Het bos heeft mooie rustplekjes.|Geh von Steg zu Steg und entdecke die Bäder von Diana und Venus. Im Wald gibt es schöne Rastplätze.|اعبر جسرا بعد آخر واكتشف حمامي ديانا وفينوس. في الغابة أماكن جميلة للاستراحة.',
    'Évite la sortie après de fortes pluies.|Avoid going after heavy rain.|Ga niet na zware regen.|Meide den Weg nach starkem Regen.|تجنب الذهاب بعد الأمطار الغزيرة.',
  ],
  'Vallée de la Semois': [
    'Contemple les méandres depuis les crêtes et visite le château de Bouillon, non loin. En saison, la rivière se découvre aussi en kayak.|Enjoy the meanders from the ridges and visit nearby Bouillon Castle. In season you can also kayak.|Bekijk de rivierbochten vanaf de hoogtes en bezoek het kasteel van Bouillon. In het seizoen kun je ook kajakken.|Genieße die Schleifen von den Höhen und besuche die Burg Bouillon. In der Saison kann man auch Kajak fahren.|استمتع بمنعطفات النهر من المرتفعات وزر قلعة بويون القريبة. وفي الموسم يمكنك التجديف.',
    'Vérifie le niveau de l’eau avant de partir en kayak.|Check the water level before kayaking.|Controleer het waterpeil voor je gaat kajakken.|Prüfe vor dem Kajakfahren den Wasserstand.|تحقق من مستوى الماء قبل التجديف.',
  ],
  'Fondry des Chiens': [
    'Observe le gouffre et les pelouses calcaires, fleuries au printemps. Poursuis la balade vers le village de Nismes.|See the chasm and the limestone grasslands, in bloom in spring. Continue your walk to Nismes village.|Bekijk de kloof en de kalkgraslanden die in de lente bloeien. Wandel verder naar het dorp Nismes.|Sieh dir die Schlucht und die im Frühling blühenden Kalkwiesen an. Spaziere weiter ins Dorf Nismes.|شاهد الأخدود والمروج الكلسية المزهرة في الربيع. ثم تابع نزهتك إلى قرية نيسم.',
    'Surveille les enfants près des bords.|Watch children near the edges.|Houd kinderen bij de randen in het oog.|Achte am Rand auf Kinder.|راقب الأطفال قرب الحواف.',
  ],
};

// (nom, longitude, latitude, région : 0 = Flandre, 1 = Wallonie)
const _posVilles = [
  ('Bruges|Bruges|Brugge|Brügge|بروج', 3.22, 51.21, 0), ('Gand|Ghent|Gent|Gent|غنت', 3.73, 51.05, 0),
  ('Anvers|Antwerp|Antwerpen|Antwerpen|أنتويرب', 4.40, 51.22, 0), ('Hasselt|Hasselt|Hasselt|Hasselt|هاسلت', 5.22, 50.93, 0),
  ('Mons|Mons|Bergen|Mons|مونس', 3.95, 50.45, 1), ('Charleroi|Charleroi|Charleroi|Charleroi|شارلروا', 4.44, 50.41, 1),
  ('Namur|Namur|Namen|Namur|نامور', 4.87, 50.47, 1), ('Liège|Liège|Luik|Lüttich|لييج', 5.57, 50.67, 1),
  ('Arlon|Arlon|Aarlen|Arel|أرلون', 5.75, 49.70, 1),
];
const _posProvinces = [
  ('foc', 3.05, 51.09, 0), ('for', 3.80, 50.94, 0), ('anv', 4.72, 51.20, 0), ('lim', 5.30, 51.06, 0), ('bra', 4.85, 50.91, 0),
  ('hai', 3.95, 50.45, 1), ('brw', 4.60, 50.63, 1), ('nam', 4.80, 50.28, 1), ('lie', 5.50, 50.62, 1), ('lux', 5.45, 49.95, 1),
];

const _villes = {
  'Sahara de Lommel': 'Lommel|Lommel|Lommel|Lommel|لوميل',
  'Mechelse Heide – Maasmechelen': 'Maasmechelen|Maasmechelen|Maasmechelen|Maasmechelen|ماسميخلن',
  'Bois de Hal': 'Hal|Halle|Halle|Halle|هال',
  'Hautes Fagnes': 'Waimes|Waimes|Weismes|Weismes|ويم',
  'Cascade du Bayehon': 'Malmedy|Malmedy|Malmedy|Malmedy|مالميدي',
  'Vallée du Ninglinspo': 'Aywaille|Aywaille|Aywaille|Aywaille|أيواي',
  'Vallée de la Semois': 'Bouillon|Bouillon|Bouillon|Bouillon|بويون',
  'Fondry des Chiens': 'Viroinval|Viroinval|Viroinval|Viroinval|فيروانفال',
};
// Nom traduit d’un lieu, utilisé par la page Favoris
String nomLieu(LieuBelge l) => _lieuTexte(l, 'titre');