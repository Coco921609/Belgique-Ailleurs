import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'ouverture.dart';

class PageHautesFagnes extends StatefulWidget {
  final String? languageCode;
  final Color themeColor;

  const PageHautesFagnes({
    super.key,
    this.languageCode,
    this.themeColor = const Color(0xFF4FA7A0),
  });

  @override
  State<PageHautesFagnes> createState() => _PageHautesFagnesState();
}

class _PageHautesFagnesState extends State<PageHautesFagnes> {
  late Color _currentColor;
  late String _currentLanguageCode;
  String? _lastObservedGlobalLanguage;

  static const List<String> _languages = ['fr', 'en', 'nl', 'de', 'ar'];

  String _normalizeLanguageCode(String? code) {
    if (_languages.contains(code)) return code!;
    return 'fr';
  }

  @override
  void initState() {
    super.initState();
    _currentColor = widget.themeColor;
    _lastObservedGlobalLanguage = langueActuelle.value;
    _currentLanguageCode = _normalizeLanguageCode(
      widget.languageCode ?? langueActuelle.value,
    );
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedLanguage = prefs.getString('app_language');
      if (!mounted || savedLanguage == null) return;

      final normalized = _normalizeLanguageCode(savedLanguage);
      setState(() {
        _currentLanguageCode = normalized;
        _lastObservedGlobalLanguage = normalized;
      });
      langueActuelle.value = normalized;
    } catch (e) {
      debugPrint('Erreur lors du chargement de la langue : $e');
    }
  }

  void _syncWithGlobalLanguage(String globalCode) {
    if (_lastObservedGlobalLanguage != globalCode) {
      _lastObservedGlobalLanguage = globalCode;
      _currentLanguageCode = _normalizeLanguageCode(globalCode);
    }
  }

  Future<void> _toggleLanguage() async {
    final index = _languages.indexOf(_currentLanguageCode);
    final nextLanguage = _languages[(index + 1) % _languages.length];

    setState(() {
      _currentLanguageCode = nextLanguage;
      _lastObservedGlobalLanguage = nextLanguage;
    });
    langueActuelle.value = nextLanguage;

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('app_language', nextLanguage);
    } catch (e) {
      debugPrint('Erreur lors de la sauvegarde de la langue : $e');
    }
  }


  List<Map<String, dynamic>> _generateMonths(String lang) {
    // Estimation qualitative : aucune statistique mensuelle officielle n'est utilisée.
    const seasonColors = [
      [Colors.orange, Colors.orange, Colors.orange], // Janvier
      [Colors.orange, Colors.orange, Colors.orange], // Février
      [Colors.green, Colors.green, Colors.green], // Mars
      [Colors.green, Colors.orange, Colors.orange], // Avril
      [Colors.green, Colors.orange, Colors.orange], // Mai
      [Colors.green, Colors.green, Colors.orange], // Juin
      [Colors.orange, Colors.red, Colors.red], // Juillet
      [Colors.red, Colors.red, Colors.orange], // Août
      [Colors.orange, Colors.green, Colors.green], // Septembre
      [Colors.green, Colors.orange, Colors.orange], // Octobre
      [Colors.grey, Colors.grey, Colors.grey], // Novembre
      [Colors.grey, Colors.orange, Colors.red], // Décembre
    ];
    const names = {
      'fr': ['Janvier', 'Février', 'Mars', 'Avril', 'Mai', 'Juin', 'Juillet', 'Août', 'Septembre', 'Octobre', 'Novembre', 'Décembre'],
      'en': ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'],
      'nl': ['Januari', 'Februari', 'Maart', 'April', 'Mei', 'Juni', 'Juli', 'Augustus', 'September', 'Oktober', 'November', 'December'],
      'de': ['Januar', 'Februar', 'März', 'April', 'Mai', 'Juni', 'Juli', 'August', 'September', 'Oktober', 'November', 'Dezember'],
      'ar': ['يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو', 'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'],
    };
    final monthNames = names[lang] ?? names['fr']!;
    return List.generate(12, (i) => {
      'name': monthNames[i],
      'start': seasonColors[i][0],
      'middle': seasonColors[i][1],
      'end': seasonColors[i][2],
    });
  }


  Map<String, dynamic> _content() {
    const translations = {
      'fr': {
        'pageTitle': 'Hautes Fagnes – Waimes, Belgique',
        'introTitle': 'Le toit de la Belgique',
        'intro': 'Tourbières, landes et forêts composent ce haut plateau. ⚠️ Depuis l’incendie d’août 2026, une partie du site reste fermée !',
        'notice': '⚠️ Ne pénétrez jamais dans une zone fermée.',
        'similarTitle': 'Des paysages comparables à l’étranger',
        'photoGalleryTitle': 'Aperçu des Hautes Fagnes',
        'nameMeaningTitle': 'Que signifie le nom « Hautes Fagnes » ?',
        'nameMeaningIntro': 'Le nom décrit l’altitude et le paysage.',
        'meaningMechelse': 'Hautes : le plateau culmine au Signal de Botrange, à 694 mètres.',
        'meaningHeide': 'Fagnes : des terrains humides et tourbeux, typiques de l’Ardenne.',
        'meaningMaasmechelen': 'Botrange : le point le plus élevé de Belgique.',
        'overviewTitle': 'Paysage et nature',
        'overview': 'Une nature fragile de tourbières et de landes, profondément marquée par l’incendie de 2026. La restauration prendra du temps.',
        'accessTitle': 'Accès : gratuit ou payant ?',
        'access': '🟢 La promenade est gratuite. ⚠️ Seuls les chemins ouverts sont autorisés ; la zone brûlée est interdite.',
        'historyTitle': 'Histoire du site',
        'history': 'La réserve protège des milieux uniques. L’incendie parti le 14 août 2026 a détruit des milliers d’hectares et de nombreux caillebotis.',
        'didYouKnowTitle': 'Saviez-vous ?',
        'didYouKnow': '🏔️ Avec ses 694 mètres, le Signal de Botrange est le point culminant du pays.',
        'photoTipTitle': 'Astuce photo',
        'photoTip': '📸 La brume du matin est superbe. Photographiez uniquement depuis les chemins ouverts !',
        'bestMonths': 'Périodes de visite et affluence',
        'early': 'Début du mois',
        'mid': 'Milieu du mois',
        'late': 'Fin du mois',
        'legendNote': 'Estimation qualitative, pas un comptage officiel.',
        'green': '🟢 Vert : généralement plus calme',
        'orange': '🟠 Orange : fréquentation variable ou modérée',
        'red': '🔴 Rouge : période souvent plus fréquentée',
        'grey': '⚪ Gris : période généralement calme',
        'routesTitle': 'Promenades et activités',
        'routes': '• Signal de Botrange : point culminant.\n\n• Maison du Parc : informations sur les sentiers ouverts.\n\n• Autour de la Baraque Michel : suivez uniquement le balisage autorisé.',
        'practicalTitle': 'Conseils pratiques avant la visite',
        'hoursTitle': 'Horaires et accès',
        'hours': 'L’accès change selon la restauration et le risque d’incendie. Vérifiez les fermetures le jour même !',
        'locationTitle': 'Point de départ',
        'location': 'Signal de Botrange\n4950 Waimes, Belgique',
        'photoFallback': 'Ajoutez une photo des Hautes Fagnes dans le dossier assets',
        'similar': [
          {'flag': '🇬🇧', 'name': 'Dartmoor – Royaume-Uni', 'look': 'Landes et tourbières', 'description': 'De grands espaces humides et sauvages.'},
          {'flag': '🇩🇪', 'name': 'Rotes Moor – Allemagne', 'look': 'Tourbière du Rhön', 'description': 'Une tourbière d’altitude protégée.'},
          {'flag': '🇫🇷', 'name': 'Tourbières de Frasne – France', 'look': 'Zones humides', 'description': 'Un ensemble de tourbières dans le Jura.'},
        ],
        'tips': [
          '🚫 Respectez les barrières et les zones brûlées.',
          '🚩 Drapeau rouge : zones interdites à cause du risque d’incendie.',
          '🔥 N’allumez jamais de feu !',
          '🐕 Chiens interdits dans la réserve.',
          '🥾 Portez des chaussures imperméables.',
          '🧥 Prévoyez des vêtements chauds, même hors hiver.',
        ],
      },
      'en': {
        'pageTitle': 'High Fens – Waimes, Belgium',
        'introTitle': 'The roof of Belgium',
        'intro': 'Peat bogs, heaths and forests make up this high plateau. ⚠️ Since the August 2026 fire, part of the site remains closed !',
        'notice': '⚠️ Never enter a closed area.',
        'similarTitle': 'Similar landscapes abroad',
        'photoGalleryTitle': 'High Fens photos',
        'nameMeaningTitle': 'What does the name “High Fens” mean ?',
        'nameMeaningIntro': 'The name describes the altitude and the landscape.',
        'meaningMechelse': 'High : the plateau peaks at the Signal de Botrange, at 694 metres.',
        'meaningHeide': 'Fens : wet, peaty ground typical of the Ardennes.',
        'meaningMaasmechelen': 'Botrange : the highest point in Belgium.',
        'overviewTitle': 'Landscape and nature',
        'overview': 'A fragile landscape of bogs and heaths, deeply marked by the 2026 fire. Restoration will take time.',
        'accessTitle': 'Admission : free or paid ?',
        'access': '🟢 Walking is free. ⚠️ Only open paths may be used; the burnt area is off limits.',
        'historyTitle': 'History of the site',
        'history': 'The reserve protects unique habitats. The fire that started on 14 August 2026 destroyed thousands of hectares and many boardwalks.',
        'didYouKnowTitle': 'Did you know ?',
        'didYouKnow': '🏔️ At 694 metres, the Signal de Botrange is the country’s highest point.',
        'photoTipTitle': 'Photo tip',
        'photoTip': '📸 Morning mist is beautiful. Take pictures only from open paths !',
        'bestMonths': 'Visiting periods and crowds',
        'early': 'Early month',
        'mid': 'Mid-month',
        'late': 'Late month',
        'legendNote': 'A qualitative estimate, not an official count.',
        'green': '🟢 Green : usually quieter',
        'orange': '🟠 Orange : variable or moderate crowds',
        'red': '🔴 Red : often busier',
        'grey': '⚪ Grey : generally quiet',
        'routesTitle': 'Walks and activities',
        'routes': '• Signal de Botrange : the highest point.\n\n• Nature Park Centre : information on open paths.\n\n• Around Baraque Michel : follow only authorised signs.',
        'practicalTitle': 'Practical tips before your visit',
        'hoursTitle': 'Hours and access',
        'hours': 'Access changes with restoration work and fire risk. Check closures on the day !',
        'locationTitle': 'Starting point',
        'location': 'Signal de Botrange\n4950 Waimes, Belgium',
        'photoFallback': 'Add a photo of the High Fens to the assets folder',
        'similar': [
          {'flag': '🇬🇧', 'name': 'Dartmoor – United Kingdom', 'look': 'Moors and bogs', 'description': 'Vast wet and wild spaces.'},
          {'flag': '🇩🇪', 'name': 'Red Moor – Germany', 'look': 'Rhön peat bog', 'description': 'A protected upland bog.'},
          {'flag': '🇫🇷', 'name': 'Frasne Peat Bogs – France', 'look': 'Wetlands', 'description': 'A group of peat bogs in the Jura.'},
        ],
        'tips': [
          '🚫 Respect barriers and burnt areas.',
          '🚩 Red flag : areas closed because of fire risk.',
          '🔥 Never light a fire !',
          '🐕 Dogs are not allowed in the reserve.',
          '🥾 Wear waterproof shoes.',
          '🧥 Bring warm clothes, even outside winter.',
        ],
      },
      'nl': {
        'pageTitle': 'Hoge Venen – Waimes, België',
        'introTitle': 'Het dak van België',
        'intro': 'Venen, heide en bossen vormen dit hoogplateau. ⚠️ Sinds de brand van augustus 2026 blijft een deel gesloten !',
        'notice': '⚠️ Betreed nooit een gesloten zone.',
        'similarTitle': 'Vergelijkbare landschappen in het buitenland',
        'photoGalleryTitle': 'Foto’s van de Hoge Venen',
        'nameMeaningTitle': 'Wat betekent de naam “Hoge Venen” ?',
        'nameMeaningIntro': 'De naam beschrijft de hoogte en het landschap.',
        'meaningMechelse': 'Hoge : het plateau bereikt bij het Signaal van Botrange 694 meter.',
        'meaningHeide': 'Venen : natte, veenachtige gronden, typisch voor de Ardennen.',
        'meaningMaasmechelen': 'Botrange : het hoogste punt van België.',
        'overviewTitle': 'Landschap en natuur',
        'overview': 'Een kwetsbaar landschap van veen en heide, zwaar getekend door de brand van 2026. Herstel vraagt tijd.',
        'accessTitle': 'Toegang : gratis of betalend ?',
        'access': '🟢 Wandelen is gratis. ⚠️ Alleen open paden zijn toegestaan; het verbrande gebied is verboden.',
        'historyTitle': 'Geschiedenis van de plek',
        'history': 'Het reservaat beschermt unieke natuur. De brand die op 14 augustus 2026 begon, vernielde duizenden hectaren en veel knuppelpaden.',
        'didYouKnowTitle': 'Wist je dat ?',
        'didYouKnow': '🏔️ Met 694 meter is het Signaal van Botrange het hoogste punt van het land.',
        'photoTipTitle': 'Fototip',
        'photoTip': '📸 Ochtendmist is prachtig. Fotografeer alleen vanaf open paden !',
        'bestMonths': 'Bezoekperiodes en drukte',
        'early': 'Begin van de maand',
        'mid': 'Midden van de maand',
        'late': 'Einde van de maand',
        'legendNote': 'Een kwalitatieve schatting, geen officiële telling.',
        'green': '🟢 Groen : meestal rustiger',
        'orange': '🟠 Oranje : wisselende of matige drukte',
        'red': '🔴 Rood : vaak drukker',
        'grey': '⚪ Grijs : over het algemeen rustig',
        'routesTitle': 'Wandelingen en activiteiten',
        'routes': '• Signaal van Botrange : het hoogste punt.\n\n• Natuurparkcentrum : informatie over open paden.\n\n• Rond Baraque Michel : volg alleen de toegestane bewegwijzering.',
        'practicalTitle': 'Praktische tips voor je bezoek',
        'hoursTitle': 'Openingstijden en toegang',
        'hours': 'De toegang verandert door herstelwerken en brandgevaar. Controleer de afsluitingen op de dag zelf !',
        'locationTitle': 'Vertrekpunt',
        'location': 'Signaal van Botrange\n4950 Waimes, België',
        'photoFallback': 'Voeg een foto van de Hoge Venen toe aan de map assets',
        'similar': [
          {'flag': '🇬🇧', 'name': 'Dartmoor – Verenigd Koninkrijk', 'look': 'Heide en venen', 'description': 'Uitgestrekte natte en wilde natuur.'},
          {'flag': '🇩🇪', 'name': 'Rotes Moor – Duitsland', 'look': 'Veen in de Rhön', 'description': 'Een beschermd hoogveen.'},
          {'flag': '🇫🇷', 'name': 'Venen van Frasne – Frankrijk', 'look': 'Waterrijk gebied', 'description': 'Een reeks veengebieden in de Jura.'},
        ],
        'tips': [
          '🚫 Respecteer afsluitingen en verbrande zones.',
          '🚩 Rode vlag : gesloten zones wegens brandgevaar.',
          '🔥 Maak nooit vuur !',
          '🐕 Honden zijn verboden in het reservaat.',
          '🥾 Draag waterdichte schoenen.',
          '🧥 Neem warme kleding mee, ook buiten de winter.',
        ],
      },
      'de': {
        'pageTitle': 'Hohes Venn – Waimes, Belgien',
        'introTitle': 'Das Dach Belgiens',
        'intro': 'Moore, Heide und Wälder prägen diese Hochebene. ⚠️ Seit dem Brand im August 2026 ist ein Teil gesperrt !',
        'notice': '⚠️ Betreten Sie nie gesperrte Bereiche.',
        'similarTitle': 'Ähnliche Landschaften im Ausland',
        'photoGalleryTitle': 'Fotos vom Hohen Venn',
        'nameMeaningTitle': 'Was bedeutet der Name „Hohes Venn“ ?',
        'nameMeaningIntro': 'Der Name beschreibt Höhenlage und Landschaft.',
        'meaningMechelse': 'Hoch : Die Hochebene erreicht am Signal de Botrange 694 Meter.',
        'meaningHeide': 'Venn : feuchtes Moorland, typisch für diese Region.',
        'meaningMaasmechelen': 'Botrange : der höchste Punkt Belgiens.',
        'overviewTitle': 'Landschaft und Natur',
        'overview': 'Eine empfindliche Moor- und Heidelandschaft, vom Brand 2026 stark gezeichnet. Die Erholung braucht Zeit.',
        'accessTitle': 'Zugang : kostenlos oder kostenpflichtig ?',
        'access': '🟢 Wandern ist kostenlos. ⚠️ Nur offene Wege sind erlaubt; die Brandfläche ist gesperrt.',
        'historyTitle': 'Geschichte des Ortes',
        'history': 'Das Reservat schützt einzigartige Lebensräume. Der am 14. August 2026 ausgebrochene Brand zerstörte Tausende Hektar und viele Holzstege.',
        'didYouKnowTitle': 'Schon gewusst ?',
        'didYouKnow': '🏔️ Mit 694 Metern ist das Signal de Botrange der höchste Punkt des Landes.',
        'photoTipTitle': 'Fototipp',
        'photoTip': '📸 Morgennebel ist wunderschön. Fotografieren Sie nur von offenen Wegen aus !',
        'bestMonths': 'Besuchszeiten und Andrang',
        'early': 'Anfang des Monats',
        'mid': 'Mitte des Monats',
        'late': 'Ende des Monats',
        'legendNote': 'Eine qualitative Schätzung, keine offizielle Zählung.',
        'green': '🟢 Grün : meist ruhiger',
        'orange': '🟠 Orange : wechselnder oder mäßiger Andrang',
        'red': '🔴 Rot : oft stärker besucht',
        'grey': '⚪ Grau : im Allgemeinen ruhig',
        'routesTitle': 'Spaziergänge und Aktivitäten',
        'routes': '• Signal de Botrange : der höchste Punkt.\n\n• Naturparkzentrum : Infos zu offenen Wegen.\n\n• Rund um Baraque Michel : Folgen Sie nur erlaubten Markierungen.',
        'practicalTitle': 'Praktische Tipps vor dem Besuch',
        'hoursTitle': 'Zeiten und Zugang',
        'hours': 'Der Zugang ändert sich je nach Wiederherstellung und Brandgefahr. Prüfen Sie Sperrungen am selben Tag !',
        'locationTitle': 'Startpunkt',
        'location': 'Signal de Botrange\n4950 Waimes, Belgien',
        'photoFallback': 'Fügen Sie dem Ordner assets ein Foto des Hohen Venns hinzu',
        'similar': [
          {'flag': '🇬🇧', 'name': 'Dartmoor – Vereinigtes Königreich', 'look': 'Heide und Moore', 'description': 'Weite, feuchte und wilde Landschaft.'},
          {'flag': '🇩🇪', 'name': 'Rotes Moor – Deutschland', 'look': 'Moor in der Rhön', 'description': 'Ein geschütztes Hochmoor.'},
          {'flag': '🇫🇷', 'name': 'Moore von Frasne – Frankreich', 'look': 'Feuchtgebiete', 'description': 'Mehrere Moore im Jura.'},
        ],
        'tips': [
          '🚫 Beachten Sie Absperrungen und Brandflächen.',
          '🚩 Rote Flagge : Sperrungen wegen Brandgefahr.',
          '🔥 Machen Sie niemals Feuer !',
          '🐕 Hunde sind im Reservat verboten.',
          '🥾 Tragen Sie wasserdichte Schuhe.',
          '🧥 Nehmen Sie auch außerhalb des Winters warme Kleidung mit.',
        ],
      },
      'ar': {
        'pageTitle': 'الهضاب العالية – ويم، بلجيكا',
        'introTitle': 'سقف بلجيكا',
        'intro': 'مستنقعات خث وأراضٍ برية وغابات تشكل هذه الهضبة. ⚠️ منذ حريق أغسطس 2026 لا يزال جزء من الموقع مغلقاً !',
        'notice': '⚠️ لا تدخلوا أي منطقة مغلقة.',
        'similarTitle': 'مناظر مشابهة في الخارج',
        'photoGalleryTitle': 'صور الهضاب العالية',
        'nameMeaningTitle': 'ما معنى اسم «الهضاب العالية» ؟',
        'nameMeaningIntro': 'يصف الاسم الارتفاع والطبيعة.',
        'meaningMechelse': 'العالية : تبلغ الهضبة أعلى نقطة في بوترانج على ارتفاع 694 متراً.',
        'meaningHeide': 'المستنقعات : أراضٍ رطبة غنية بالخث، مميزة للمنطقة.',
        'meaningMaasmechelen': 'بوترانج : أعلى نقطة في بلجيكا.',
        'overviewTitle': 'المناظر والطبيعة',
        'overview': 'طبيعة هشة من المستنقعات والأراضي البرية، تأثرت بشدة بحريق 2026. وسيستغرق ترميمها وقتاً.',
        'accessTitle': 'الدخول : مجاني أم مدفوع ؟',
        'access': '🟢 المشي مجاني. ⚠️ يسمح بالمسارات المفتوحة فقط، والمنطقة المحترقة ممنوعة.',
        'historyTitle': 'تاريخ المكان',
        'history': 'تحمي المحمية بيئات فريدة. وقد دمر الحريق الذي اندلع في 14 أغسطس 2026 آلاف الهكتارات والكثير من الممرات الخشبية.',
        'didYouKnowTitle': 'هل تعلم ؟',
        'didYouKnow': '🏔️ قمة بوترانج، بارتفاع 694 متراً، هي أعلى نقطة في البلاد.',
        'photoTipTitle': 'نصيحة للتصوير',
        'photoTip': '📸 ضباب الصباح رائع. التقط الصور من المسارات المفتوحة فقط !',
        'bestMonths': 'فترات الزيارة والازدحام',
        'early': 'بداية الشهر',
        'mid': 'منتصف الشهر',
        'late': 'نهاية الشهر',
        'legendNote': 'تقدير تقريبي وليس إحصاءً رسمياً.',
        'green': '🟢 أخضر : أكثر هدوءاً عادةً',
        'orange': '🟠 برتقالي : ازدحام متغير أو متوسط',
        'red': '🔴 أحمر : أكثر ازدحاماً غالباً',
        'grey': '⚪ رمادي : هادئ عموماً',
        'routesTitle': 'المسارات والأنشطة',
        'routes': '• قمة بوترانج : أعلى نقطة.\n\n• مركز المنتزه الطبيعي : معلومات عن المسارات المفتوحة.\n\n• حول باراك ميشيل : اتبعوا العلامات المسموح بها فقط.',
        'practicalTitle': 'نصائح عملية قبل الزيارة',
        'hoursTitle': 'المواعيد والدخول',
        'hours': 'يتغير الدخول حسب أعمال الترميم وخطر الحرائق. تحققوا من الإغلاقات في يوم الزيارة !',
        'locationTitle': 'نقطة الانطلاق',
        'location': 'قمة بوترانج\n4950 ويم، بلجيكا',
        'photoFallback': 'أضف صورة للهضاب العالية إلى مجلد الصور في المشروع',
        'similar': [
          {'flag': '🇬🇧', 'name': 'دارتمور – المملكة المتحدة', 'look': 'أراضٍ برية ومستنقعات', 'description': 'مساحات رطبة وبرية شاسعة.'},
          {'flag': '🇩🇪', 'name': 'المستنقع الأحمر – ألمانيا', 'look': 'مستنقع في جبال رون', 'description': 'مستنقع جبلي محمي.'},
          {'flag': '🇫🇷', 'name': 'مستنقعات فران – فرنسا', 'look': 'أراضٍ رطبة', 'description': 'مجموعة مستنقعات في جبال جورا.'},
        ],
        'tips': [
          '🚫 احترم الحواجز والمناطق المحترقة.',
          '🚩 العلم الأحمر : مناطق مغلقة بسبب خطر الحريق.',
          '🔥 لا تشعل ناراً أبداً !',
          '🐕 الكلاب ممنوعة في المحمية.',
          '🥾 ارتدِ حذاء مقاوماً للماء.',
          '🧥 خذ ملابس دافئة حتى خارج فصل الشتاء.',
        ],
      },
    };

    final selected = translations[_currentLanguageCode] ?? translations['fr']!;
    return {
      ...selected,
      'months': _generateMonths(_currentLanguageCode),
    };
  }


  Map<String, String> _seasonWeatherContent() {
    const content = {
      'fr': {
        'weatherTitle': 'Avant de partir',
        'weatherText': 'Vérifiez la météo et les sentiers ouverts.',
        'seasonTitle': 'Quelle saison choisir ?',
        'springTitle': '🌱 Printemps : avec prudence',
        'springText': 'Sécheresse possible et fermetures.',
        'summerTitle': '☀️ Été : longues journées',
        'summerText': 'Peu d’ombre ; respectez les alertes incendie.',
        'autumnTitle': '🍂 Automne : recommandé',
        'autumnText': 'Brumes et belles lumières.',
        'winterTitle': '❄️ Hiver : selon la neige',
        'winterText': 'Ambiance magique, mais froid et brouillard.',
        'bestText': 'Choisissez un jour calme et un itinéraire officiellement ouvert.',
      },
      'en': {
        'weatherTitle': 'Before setting off',
        'weatherText': 'Check the weather and the open paths.',
        'seasonTitle': 'Which season should you choose ?',
        'springTitle': '🌱 Spring : with care',
        'springText': 'Possible drought and closures.',
        'summerTitle': '☀️ Summer : long days',
        'summerText': 'Little shade; follow fire warnings.',
        'autumnTitle': '🍂 Autumn : recommended',
        'autumnText': 'Mist and lovely light.',
        'winterTitle': '❄️ Winter : depends on snow',
        'winterText': 'Magical, but cold and foggy.',
        'bestText': 'Choose a quiet day and an officially open route.',
      },
      'nl': {
        'weatherTitle': 'Voor vertrek',
        'weatherText': 'Controleer het weer en de open paden.',
        'seasonTitle': 'Welk seizoen kies je ?',
        'springTitle': '🌱 Lente : met voorzichtigheid',
        'springText': 'Mogelijke droogte en afsluitingen.',
        'summerTitle': '☀️ Zomer : lange dagen',
        'summerText': 'Weinig schaduw; volg de brandwaarschuwingen.',
        'autumnTitle': '🍂 Herfst : aanbevolen',
        'autumnText': 'Mist en mooi licht.',
        'winterTitle': '❄️ Winter : afhankelijk van de sneeuw',
        'winterText': 'Betoverend, maar koud en mistig.',
        'bestText': 'Kies een rustige dag en een officieel geopende route.',
      },
      'de': {
        'weatherTitle': 'Vor der Abfahrt',
        'weatherText': 'Prüfen Sie Wetter und offene Wege.',
        'seasonTitle': 'Welche Jahreszeit ist geeignet ?',
        'springTitle': '🌱 Frühling : mit Vorsicht',
        'springText': 'Trockenheit und Sperrungen möglich.',
        'summerTitle': '☀️ Sommer : lange Tage',
        'summerText': 'Wenig Schatten; beachten Sie Brandwarnungen.',
        'autumnTitle': '🍂 Herbst : empfehlenswert',
        'autumnText': 'Nebel und schönes Licht.',
        'winterTitle': '❄️ Winter : je nach Schnee',
        'winterText': 'Zauberhaft, aber kalt und neblig.',
        'bestText': 'Wählen Sie einen ruhigen Tag und eine offiziell geöffnete Route.',
      },
      'ar': {
        'weatherTitle': 'قبل الانطلاق',
        'weatherText': 'تحقق من الطقس ومن المسارات المفتوحة.',
        'seasonTitle': 'ما الفصل الأنسب ؟',
        'springTitle': '🌱 الربيع : بحذر',
        'springText': 'قد يحدث جفاف وإغلاقات.',
        'summerTitle': '☀️ الصيف : أيام طويلة',
        'summerText': 'الظل قليل؛ التزم بتحذيرات الحرائق.',
        'autumnTitle': '🍂 الخريف : موصى به',
        'autumnText': 'ضباب وإضاءة جميلة.',
        'winterTitle': '❄️ الشتاء : حسب الثلج',
        'winterText': 'أجواء ساحرة، لكن مع برد وضباب.',
        'bestText': 'اختر يوماً هادئاً ومساراً مفتوحاً رسمياً.',
      },
    };
    return content[_currentLanguageCode] ?? content['fr']!;
  }

  Widget _weatherAndSeasons(Map<String, String> text) {
    Widget seasonCard(String title, String description, IconData icon) {
      return Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: const Color(0xFF0F1118),
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: Colors.white10),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: _currentColor, size: 21),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                  const SizedBox(height: 5),
                  _bodyText(description, size: 12),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _currentColor.withOpacity(0.10),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _currentColor.withOpacity(0.35)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: _currentColor.withOpacity(0.16),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(Icons.wb_cloudy_outlined, color: _currentColor, size: 23),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _sectionTitle(text['weatherTitle']!),
                    const SizedBox(height: 4),
                    _bodyText(text['weatherText']!),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionTitle(text['seasonTitle']!),
              seasonCard(text['springTitle']!, text['springText']!, Icons.spa_outlined),
              seasonCard(text['summerTitle']!, text['summerText']!, Icons.wb_sunny_outlined),
              seasonCard(text['autumnTitle']!, text['autumnText']!, Icons.eco_outlined),
              seasonCard(text['winterTitle']!, text['winterText']!, Icons.ac_unit_outlined),
              const SizedBox(height: 4),
              _bodyText(text['bestText']!, color: Colors.white),
            ],
          ),
        ),
      ],
    );
  }

  Widget _panel({required Widget child, EdgeInsets padding = const EdgeInsets.all(16)}) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: const Color(0xFF161821),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _currentColor.withOpacity(0.24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.22),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        softWrap: true,
        style: TextStyle(
          color: _currentColor,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          height: 1.35,
        ),
      ),
    );
  }

  Widget _bodyText(String value, {Color color = const Color(0xFFB0B4C3), double size = 13}) {
    return Text(
      value,
      softWrap: true,
      style: TextStyle(color: color, fontSize: size, height: 1.6),
    );
  }

  Widget _similarPlaces(List items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(_content()['similarTitle']),
        ...items.map((place) => Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: const Color(0xFF161821),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.white10),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(place['flag'], style: const TextStyle(fontSize: 27)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(place['name'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14, height: 1.35)),
                    const SizedBox(height: 5),
                    Text(place['look'], style: TextStyle(color: _currentColor, fontWeight: FontWeight.w600, fontSize: 13)),
                    const SizedBox(height: 5),
                    _bodyText(place['description'], size: 12),
                  ],
                ),
              ),
            ],
          ),
        )),
      ],
    );
  }

  Widget _photoPreview(Map<String, dynamic> data) {
    // Ajoutez vos photos dans assets/ avec ces noms de fichiers.
    const photoPaths = [
      'assets/37.webp',
      'assets/38.jpg',
      'assets/39.jpg',
      'assets/41.jpg',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(data['photoGalleryTitle']),
        SizedBox(
          height: 190,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: photoPaths.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: AspectRatio(
                  aspectRatio: 4 / 3,
                  child: Image.asset(
                    photoPaths[index],
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: const Color(0xFF1E2029),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(12),
                      child: const Icon(
                        Icons.image_not_supported_outlined,
                        color: Colors.white38,
                        size: 32,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _monthCalendar(Map<String, dynamic> data) {
    final months = data['months'] as List;
    return _panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(data['bestMonths']),
          ...months.map((month) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            decoration: BoxDecoration(
              color: const Color(0xFF0B0C10),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 82,
                  child: Text(
                    month['name'],
                    style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      _monthLevel(data['early'], month['start']),
                      const SizedBox(width: 4),
                      _monthLevel(data['mid'], month['middle']),
                      const SizedBox(width: 4),
                      _monthLevel(data['late'], month['end']),
                    ],
                  ),
                ),
              ],
            ),
          )),
          const SizedBox(height: 8),
          _bodyText(data['legendNote'], color: Colors.amberAccent, size: 11),
          const SizedBox(height: 8),
          _bodyText(data['green'], size: 11),
          _bodyText(data['orange'], size: 11),
          _bodyText(data['red'], size: 11),
          _bodyText(data['grey'], size: 11),
        ],
      ),
    );
  }

  Widget _monthLevel(String label, Color color) {
    return Expanded(
      child: Column(
        children: [
          Text(
            label,
            textAlign: TextAlign.center,
            softWrap: true,
            style: const TextStyle(color: Colors.white54, fontSize: 9, height: 1.2),
          ),
          const SizedBox(height: 5),
          Container(
            width: 15,
            height: 15,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: langueActuelle,
      builder: (context, globalCode, _) {
        _syncWithGlobalLanguage(globalCode);
        final data = _content();
        final isRtl = _currentLanguageCode == 'ar';
        final similar = data['similar'] as List;
        final tips = data['tips'] as List;

        return Directionality(
          textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            backgroundColor: const Color(0xFF0B0C10),
            body: SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(
                              isRtl ? Icons.arrow_forward_ios : Icons.arrow_back_ios_new,
                              color: Colors.white,
                              size: 20,
                            ),
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              data['pageTitle'],
                              softWrap: true,
                              style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold, height: 1.3),
                            ),
                          ),
                        ],
                      ),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: GestureDetector(
                          onTap: _toggleLanguage,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                            decoration: BoxDecoration(
                              color: const Color(0xFF161821),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: _currentColor.withOpacity(0.45)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.language, color: _currentColor, size: 17),
                                const SizedBox(width: 6),
                                Text(isRtl ? 'عربي' : _currentLanguageCode.toUpperCase(), style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      _panel(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(data['introTitle'], style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold, height: 1.35)),
                            const SizedBox(height: 10),
                            _bodyText(data['intro'], size: 14),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          'assets/41.jpg',
                          height: 225,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            height: 225,
                            width: double.infinity,
                            color: const Color(0xFF1E2029),
                            alignment: Alignment.center,
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.landscape_outlined, color: Colors.white54, size: 42),
                                const SizedBox(height: 10),
                                Text(data['photoFallback'], textAlign: TextAlign.center, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      _photoPreview(data),
                      const SizedBox(height: 18),
                      _weatherAndSeasons(_seasonWeatherContent()),
                      const SizedBox(height: 22),
                      _similarPlaces(similar),
                      const SizedBox(height: 22),
                      _panel(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _sectionTitle(data['nameMeaningTitle']),
                            _bodyText(data['nameMeaningIntro']),
                            const SizedBox(height: 12),
                            _bodyText(data['meaningMechelse'], color: Colors.white),
                            const SizedBox(height: 8),
                            _bodyText(data['meaningHeide'], color: Colors.white),
                            const SizedBox(height: 8),
                            _bodyText(data['meaningMaasmechelen'], color: Colors.white),
                            const SizedBox(height: 20),
                            _sectionTitle(data['accessTitle']),
                            _bodyText(data['access']),
                            const SizedBox(height: 16),
                            _sectionTitle(data['didYouKnowTitle']),
                            _bodyText(data['didYouKnow']),
                            const SizedBox(height: 16),
                            _sectionTitle(data['photoTipTitle']),
                            _bodyText(data['photoTip']),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      _panel(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _sectionTitle(data['overviewTitle']),
                            _bodyText(data['overview']),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      _panel(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _sectionTitle(data['historyTitle']),
                            _bodyText(data['history']),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),
                      _monthCalendar(data),
                      const SizedBox(height: 22),
                      _panel(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _sectionTitle(data['routesTitle']),
                            _bodyText(data['routes']),
                            const SizedBox(height: 16),
                            _sectionTitle(data['hoursTitle']),
                            _bodyText(data['hours']),
                            const SizedBox(height: 16),
                            _sectionTitle(data['locationTitle']),
                            _bodyText(data['location'], color: Colors.white70),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),
                      _sectionTitle(data['practicalTitle']),
                      _panel(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ...tips.map((tip) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: _bodyText(tip, size: 13),
                            )),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}