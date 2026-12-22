import 'package:flutter/material.dart';
import 'ouverture.dart';

const String _kTitrePageParametres = 'Merveilles de Belgique';

const Map<String, Map<String, String>> _textesParametres = {
  'fr': {
    'parametres': 'Paramètres',
    'langue': 'Langue',
    'profil': 'Mon profil',
    'homme': 'Homme',
    'femme': 'Femme',
    'choisir': 'Choisis ton avatar',
    'valider': 'Valider',
  },
  'en': {
    'parametres': 'Settings',
    'langue': 'Language',
    'profil': 'My profile',
    'homme': 'Man',
    'femme': 'Woman',
    'choisir': 'Choose your avatar',
    'valider': 'Save',
  },
  'nl': {
    'parametres': 'Instellingen',
    'langue': 'Taal',
    'profil': 'Mijn profiel',
    'homme': 'Man',
    'femme': 'Vrouw',
    'choisir': 'Kies je avatar',
    'valider': 'Bevestigen',
  },
  'de': {
    'parametres': 'Einstellungen',
    'langue': 'Sprache',
    'profil': 'Mein Profil',
    'homme': 'Mann',
    'femme': 'Frau',
    'choisir': 'Wähle deinen Avatar',
    'valider': 'Bestätigen',
  },
  'ar': {
    'parametres': 'الإعدادات',
    'langue': 'اللغة',
    'profil': 'ملفي الشخصي',
    'homme': 'رجل',
    'femme': 'امرأة',
    'choisir': 'اختر صورتك الرمزية',
    'valider': 'تأكيد',
  },
};

String _p(String cle) => _textesParametres[langueActuelle.value]![cle]!;

const List<String> _avatarsHommesParam = [
  '👨', '👨‍🦰', '👨‍🦱', '👨‍🦳', '🧔', '👦', '🤵', '👨‍🚀', '👨‍✈️', '🧑‍💼', '🕵️‍♂️', '🥷',
];

const List<String> _avatarsFemmesParam = [
  '👩', '👩‍🦰', '👩‍🦱', '👩‍🦳', '👱‍♀️', '👰', '💃', '👸', '👩‍💻', '👩‍🎨', '👩‍🚀', '👩‍🔬',
];

List<String> _listeGenreParam(String genre) =>
    genre == 'homme' ? _avatarsHommesParam : _avatarsFemmesParam;

class ResultatParametres {
  final String prenom;
  final String emoji;
  const ResultatParametres({required this.prenom, required this.emoji});
}

class PageParametres extends StatefulWidget {
  final String prenom;
  final String emoji;
  final void Function(String categorie)? onOuvrirCategorie;

  const PageParametres({
    super.key,
    required this.prenom,
    required this.emoji,
    this.onOuvrirCategorie,
  });

  @override
  State<PageParametres> createState() => _PageParametresState();
}

class _PageParametresState extends State<PageParametres> {
  late String _prenom = widget.prenom;
  late String _emoji = widget.emoji;
  late String _genre =
  _avatarsFemmesParam.contains(widget.emoji) ? 'femme' : 'homme';

  void _fermer() {
    enregistrerProfil(_prenom, _emoji);
    Navigator.of(context).pop(ResultatParametres(prenom: _prenom, emoji: _emoji));
  }

  void _choisirAvatar(String emoji) {
    setState(() => _emoji = emoji);
    enregistrerProfil(_prenom, _emoji);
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
            body: SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(18, 8, 18, 32),
                    children: [
                      Row(children: [
                        IconButton(
                          onPressed: _fermer,
                          icon: const Icon(Icons.arrow_back_rounded, color: kOr),
                        ),
                        Expanded(child: Center(child: TexteOr(_p('parametres'), style: titre(28)))),
                        const SizedBox(width: 48),
                      ]),
                      const SizedBox(height: 14),
                      _carteIdentite(),
                      const SizedBox(height: 18),
                      _section(Icons.face_rounded, _p('profil'), _choixProfil()),
                      const SizedBox(height: 18),
                      _section(
                        Icons.language_rounded,
                        _p('langue'),
                        Column(children: [for (final Langue l in kLangues) CarteLangue(l)]),
                      ),
                      const SizedBox(height: 24),
                      BoutonOr(nom: _p('valider'), onTap: _fermer),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Carte de voyageur : elle change en direct avec le prénom et l'avatar.
  Widget _carteIdentite() {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color.lerp(kNuit, kOr, 0.28)!, kNuit],
        ),
        border: Border.all(color: kOr, width: 1.4),
        boxShadow: [BoxShadow(color: kOr.withValues(alpha: 0.22), blurRadius: 28)],
      ),
      child: Column(children: [
        // Ruban aux couleurs de la Belgique
        Row(children: [
          for (final Color c in const [Colors.black, Color(0xFFFDDA24), Color(0xFFEF3340)])
            Expanded(child: Container(height: 8, color: c)),
        ]),
        Padding(
          padding: const EdgeInsets.all(22),
          child: Row(children: [
            Container(
              width: 96,
              height: 96,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: kNuit,
                border: Border.all(color: kOr, width: 3),
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, a) => ScaleTransition(scale: a, child: child),
                child: Text(_emoji, key: ValueKey(_emoji), style: const TextStyle(fontSize: 50)),
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_prenom, maxLines: 2, overflow: TextOverflow.ellipsis,
                      style: titre(30, couleur: kOrClair)),
                  const SizedBox(height: 4),
                  Text(_kTitrePageParametres, style: texte(12.5, couleur: Colors.white70)),
                ],
              ),
            ),
          ]),
        ),
      ]),
    );
  }

  Widget _section(IconData icone, String libelle, Widget contenu) {
    return Verre(
      rayon: 24,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(children: [
              Icon(icone, color: kOr, size: 22),
              const SizedBox(width: 10),
              Expanded(child: Text(libelle, style: titre(20, couleur: kOrClair))),
            ]),
            const SizedBox(height: 16),
            contenu,
          ],
        ),
      ),
    );
  }

  Widget _choixGenre(String genre, String libelle) {
    final bool actif = _genre == genre;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          final liste = _listeGenreParam(genre);
          setState(() => _genre = genre);
          if (!liste.contains(_emoji)) _choisirAvatar(liste.first);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 11),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: actif ? kDegradeOr : null,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Text(libelle,
              style: texte(14.5, couleur: actif ? kNuit : Colors.white70, poids: FontWeight.w700)),
        ),
      ),
    );
  }

  Widget _choixProfil() {
    OutlineInputBorder bord(Color c) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide(color: c, width: 1.4),
    );
    return Column(children: [
      TextFormField(
        initialValue: _prenom,
        style: texte(16),
        cursorColor: kOr,
        decoration: InputDecoration(
          labelText: t('prenom'),
          labelStyle: texte(14, couleur: kOrClair),
          prefixIcon: const Icon(Icons.edit_rounded, color: kOr),
          filled: true,
          fillColor: kNuit.withValues(alpha: 0.65),
          enabledBorder: bord(kOr.withValues(alpha: 0.35)),
          focusedBorder: bord(kOr),
        ),
        onChanged: (v) {
          if (v.trim().isEmpty) return;
          setState(() => _prenom = v.trim());
          enregistrerProfil(_prenom, _emoji);
        },
      ),
      const SizedBox(height: 14),
      Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: kNuit.withValues(alpha: 0.65),
          borderRadius: BorderRadius.circular(28),
        ),
        child: Row(children: [_choixGenre('homme', _p('homme')), _choixGenre('femme', _p('femme'))]),
      ),
      const SizedBox(height: 18),
      Text(_p('choisir'), style: texte(13, couleur: Colors.white70)),
      const SizedBox(height: 10),
      GridView.count(
        crossAxisCount: 6,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          for (final String a in _listeGenreParam(_genre))
            GestureDetector(
              onTap: () => _choisirAvatar(a),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: a == _emoji ? kOr.withValues(alpha: 0.35) : kNuit.withValues(alpha: 0.65),
                  border: Border.all(color: a == _emoji ? kOr : Colors.white12, width: a == _emoji ? 2.5 : 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: FittedBox(child: Text(a)),
                ),
              ),
            ),
        ],
      ),
    ]);
  }
}