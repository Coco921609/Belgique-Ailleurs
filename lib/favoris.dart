import 'package:flutter/material.dart';
import 'accueil.dart';
import 'ouverture.dart';

/// Identifiants stables des lieux favoris (basés sur le titre).
final ValueNotifier<Set<String>> favorisActuels = ValueNotifier<Set<String>>(<String>{});

bool estFavori(String titre) => favorisActuels.value.contains(titre);

void basculerFavori(String titre) {
  final copie = Set<String>.from(favorisActuels.value);
  if (!copie.add(titre)) copie.remove(titre);
  favorisActuels.value = copie;
}

// Les lieux situés en Flandre ; les autres sont en Wallonie
const Set<String> _lieuxFlandre = {'Sahara de Lommel', 'Mechelse Heide – Maasmechelen', 'Bois de Hal'};

// Ordre : fr|en|nl|de|ar
const Map<String, String> _mots = {
  'r0': 'Flandre|Flanders|Vlaanderen|Flandern|فلاندرز',
  'r1': 'Wallonie|Wallonia|Wallonië|Wallonien|والونيا',
  'titre': 'Mes favoris|My favorites|Mijn favorieten|Meine Favoriten|المفضلة',
  'vide': 'Touche le cœur d’un lieu pour le retrouver ici.|Tap the heart on a place to find it here.|Tik op het hartje van een plek om ze hier terug te zien.|Tippe auf das Herz eines Ortes, um ihn hier zu finden.|اضغط على قلب أي مكان لتجده هنا.',
  'brume': 'Brume mystère|Mystery mist|Mysterieuze mist|Geheimnisnebel|ضباب الغموض',
  'duel': 'Duel de cœur|Heart duel|Hartenduel|Herzensduell|مبارزة القلوب',
  'frotte': 'Frotte la brume pour découvrir ta destination|Wipe the mist to reveal your destination|Veeg de mist weg en ontdek je bestemming|Wische den Nebel weg und entdecke dein Ziel|امسح الضباب لتكتشف وجهتك',
  'choisis': 'Lequel te fait le plus envie ?|Which one tempts you more?|Welke trekt je het meest?|Welcher reizt dich mehr?|أيهما يغريك أكثر؟',
  'gagnant': 'Ta prochaine escapade|Your next getaway|Je volgende uitstap|Dein nächster Ausflug|رحلتك القادمة',
};

String _f(String cle) {
  final i = ['fr', 'en', 'nl', 'de', 'ar'].indexOf(langueActuelle.value);
  return _mots[cle]!.split('|')[i < 0 ? 0 : i];
}

Widget _photo(LieuBelge l) => Image.asset(
  l.image, fit: BoxFit.cover, width: double.infinity, height: double.infinity,
  errorBuilder: (_, __, ___) => const ColoredBox(color: kNuit, child: Icon(Icons.landscape_rounded, color: kOr, size: 40)),
);

void _ouvrir(BuildContext context, Widget contenu) => showDialog<void>(
  context: context,
  barrierColor: Colors.black87,
  builder: (_) => Directionality(
    textDirection: langueActuelle.value == 'ar' ? TextDirection.rtl : TextDirection.ltr,
    child: Dialog(
      backgroundColor: kNuit,
      insetPadding: const EdgeInsets.all(20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: SingleChildScrollView(padding: const EdgeInsets.all(16), child: contenu),
      ),
    ),
  ),
);

/// Une photo et un nom, rien d’autre.
class _Vignette extends StatelessWidget {
  final LieuBelge lieu;
  final VoidCallback? onTap;
  final bool coeur;
  const _Vignette(this.lieu, {this.onTap, this.coeur = false});

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(22),
    child: Stack(fit: StackFit.expand, children: [
      _photo(lieu),
      const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(
        begin: Alignment.center, end: Alignment.bottomCenter,
        colors: [Colors.transparent, Colors.black87],
      ))),
      PositionedDirectional(start: 12, end: 12, bottom: 12,
          child: Text(nomLieu(lieu), maxLines: 3, style: titre(17, couleur: Colors.white))),
      Material(color: Colors.transparent, child: InkWell(onTap: onTap)),
      if (coeur)
        PositionedDirectional(top: 6, end: 6, child: IconButton.filled(
          style: IconButton.styleFrom(backgroundColor: Colors.black45),
          icon: const Icon(Icons.favorite_rounded, color: kOr, size: 20),
          onPressed: () => basculerFavori(lieu.titre),
        )),
    ]),
  );
}

/// Nouveauté 1 : un favori tiré au sort, caché sous la brume.
class _BrumeMystere extends StatefulWidget {
  final LieuBelge lieu;
  const _BrumeMystere(this.lieu);
  @override
  State<_BrumeMystere> createState() => _BrumeState();
}

class _BrumeState extends State<_BrumeMystere> {
  final List<Offset> _traces = [];
  final Set<int> _cases = {};
  bool get _revele => _cases.length >= 26; // sur 48 cases

  void _frotter(Offset p, Size t) {
    if (!(Offset.zero & t).contains(p)) return;
    setState(() {
      _traces.add(p);
      _cases.add((p.dx / t.width * 6).floor() + 6 * (p.dy / t.height * 8).floor());
    });
  }

  @override
  Widget build(BuildContext context) => Column(children: [
    Text(_revele ? nomLieu(widget.lieu) : _f('frotte'),
        textAlign: TextAlign.center, style: titre(20, couleur: kOrClair)),
    const SizedBox(height: 14),
    AspectRatio(aspectRatio: 0.75, child: LayoutBuilder(builder: (context, box) {
      final t = box.biggest;
      return GestureDetector(
        onPanDown: (d) => _frotter(d.localPosition, t),
        onPanUpdate: (d) => _frotter(d.localPosition, t),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Stack(fit: StackFit.expand, children: [
            _photo(widget.lieu),
            if (!_revele) CustomPaint(painter: _Brume(_traces)),
          ]),
        ),
      );
    })),
  ]);
}

class _Brume extends CustomPainter {
  final List<Offset> traces;
  _Brume(this.traces);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.saveLayer(Offset.zero & size, Paint());
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFFB9CBD0));
    final gomme = Paint()
      ..blendMode = BlendMode.dstOut
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);
    for (final p in traces) {
      canvas.drawCircle(p, 36, gomme);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_Brume ancien) => true;
}

/// Nouveauté 2 : les favoris s’affrontent deux par deux.
class _Duel extends StatefulWidget {
  final List<LieuBelge> lieux;
  const _Duel(this.lieux);
  @override
  State<_Duel> createState() => _DuelState();
}

class _DuelState extends State<_Duel> {
  late final List<LieuBelge> _reste = [...widget.lieux]..shuffle();
  late LieuBelge _a = _reste.removeLast();
  late LieuBelge? _b = _reste.removeLast();

  void _choisir(LieuBelge gagnant) => setState(() {
    _a = gagnant;
    _b = _reste.isEmpty ? null : _reste.removeLast();
  });

  @override
  Widget build(BuildContext context) => Column(children: [
    Text(_f(_b == null ? 'gagnant' : 'choisis'),
        textAlign: TextAlign.center, style: titre(20, couleur: kOrClair)),
    const SizedBox(height: 14),
    if (_b == null)
      AspectRatio(aspectRatio: 0.8, child: _Vignette(_a))
    else
      for (final l in [_a, _b!])
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: AspectRatio(aspectRatio: 1.5, child: _Vignette(l, onTap: () => _choisir(l))),
        ),
  ]);
}

class PageFavoris extends StatelessWidget {
  final List<LieuBelge> lieuxDisponibles;
  const PageFavoris({super.key, required this.lieuxDisponibles});

  Widget _action(IconData icone, String cle, VoidCallback? f) => Expanded(
    child: FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: kOr, foregroundColor: kNuit,
        disabledBackgroundColor: Colors.white10, disabledForegroundColor: Colors.white38,
        minimumSize: const Size(0, 52),
      ),
      onPressed: f,
      icon: Icon(icone),
      label: Text(_f(cle), textAlign: TextAlign.center),
    ),
  );

  /// Le titre d’une région puis ses favoris, ou rien si elle est vide.
  List<Widget> _region(String cle, List<LieuBelge> lieux) => [
    if (lieux.isNotEmpty) ...[
      SliverToBoxAdapter(child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
        child: Text('${_f(cle)} (${lieux.length})', style: titre(24, couleur: kOrClair)),
      )),
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        sliver: SliverGrid.builder(
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 240, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 0.72,
          ),
          itemCount: lieux.length,
          itemBuilder: (context, i) => _Vignette(lieux[i], coeur: true),
        ),
      ),
    ],
  ];

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([langueActuelle, favorisActuels]),
    builder: (context, _) {
      final favoris = lieuxDisponibles.where((l) => estFavori(l.titre)).toList();
      final wallonie = favoris.where((l) => !_lieuxFlandre.contains(l.titre)).toList();
      final flandre = favoris.where((l) => _lieuxFlandre.contains(l.titre)).toList();
      return Directionality(
        textDirection: langueActuelle.value == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        child: Fond(child: Scaffold(
          backgroundColor: Colors.transparent,
          // Toute la page défile, en-tête compris, comme sur un site
          body: SafeArea(child: CustomScrollView(slivers: [
            SliverAppBar(
              backgroundColor: kNuit.withValues(alpha: 0.9),
              foregroundColor: kOr,
              title: Text('${_f('titre')} (${favoris.length})', style: titre(22, couleur: kOrClair)),
            ),
            if (favoris.isEmpty)
              SliverFillRemaining(hasScrollBody: false, child: Center(child: Padding(
                padding: const EdgeInsets.all(28),
                child: Verre(rayon: 24, child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.favorite_border_rounded, color: kOr, size: 48),
                    const SizedBox(height: 14),
                    Text(_f('vide'), textAlign: TextAlign.center, style: texte(14, couleur: Colors.white70)),
                  ]),
                )),
              )))
            else ...[
              SliverToBoxAdapter(child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Row(children: [
                  _action(Icons.cloud_rounded, 'brume', () => _ouvrir(context,
                      _BrumeMystere(([...favoris]..shuffle()).first))),
                  const SizedBox(width: 12),
                  _action(Icons.compare_arrows_rounded, 'duel',
                      favoris.length < 2 ? null : () => _ouvrir(context, _Duel(favoris))),
                ]),
              )),
              ..._region('r1', wallonie),
              ..._region('r0', flandre),
              const SliverToBoxAdapter(child: SizedBox(height: 32)),
            ],
          ])),
        )),
      );
    },
  );
}