import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'ouverture.dart';

class PageValleeDuNinglinspo extends StatefulWidget {
  final String? languageCode;
  final Color themeColor;

  const PageValleeDuNinglinspo({
    super.key,
    this.languageCode,
    this.themeColor = const Color(0xFF4FA7A0),
  });

  @override
  State<PageValleeDuNinglinspo> createState() => _PageValleeDuNinglinspoState();
}

class _PageValleeDuNinglinspoState extends State<PageValleeDuNinglinspo> {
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
      [Colors.grey, Colors.grey, Colors.grey],       // Janvier
      [Colors.grey, Colors.grey, Colors.grey],       // Février
      [Colors.green, Colors.green, Colors.green],    // Mars
      [Colors.green, Colors.green, Colors.orange],   // Avril
      [Colors.green, Colors.orange, Colors.orange],  // Mai
      [Colors.orange, Colors.orange, Colors.orange], // Juin
      [Colors.orange, Colors.red, Colors.red],       // Juillet
      [Colors.red, Colors.red, Colors.red],          // Août
      [Colors.orange, Colors.orange, Colors.green],  // Septembre
      [Colors.green, Colors.green, Colors.green],    // Octobre
      [Colors.grey, Colors.grey, Colors.grey],       // Novembre
      [Colors.grey, Colors.grey, Colors.grey],       // Décembre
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
        'pageTitle': 'Vallée du Ninglinspo – Aywaille, Belgique',
        'introTitle': 'Un torrent au cœur de l’Ardenne',
        'intro': 'À Nonceveux, le Ninglinspo dévale une vallée boisée parsemée de rochers, de cascades et de bassins.',
        'notice': '⚠️ Les rochers et les racines sont glissants. Surveillez les enfants !',
        'similarTitle': 'Des paysages comparables à l’étranger',
        'photoGalleryTitle': 'Aperçu de la vallée du Ninglinspo',
        'nameMeaningTitle': 'Que désigne le nom « Vallée du Ninglinspo » ?',
        'nameMeaningIntro': 'La vallée porte le nom du ruisseau qui l’a façonnée.',
        'meaningMechelse': 'Vallée : creux du relief suivi par un cours d’eau.',
        'meaningHeide': 'Ninglinspo : nom du ruisseau, affluent de l’Amblève. L’origine exacte du mot reste à confirmer.',
        'meaningMaasmechelen': 'Nonceveux : village de la commune d’Aywaille, près du départ.',
        'overviewTitle': 'Paysage et nature',
        'overview': 'Eau vive, blocs de quartzite, mousses et forêt composent le décor. On y découvre des bassins comme le Bain du Cerf et le Bain de Vénus.',
        'accessTitle': 'Accès : gratuit ou payant ?',
        'access': '🟢 La promenade est gratuite. Selon l’emplacement, le stationnement peut être payant.',
        'historyTitle': 'Histoire du site',
        'history': 'Au fil du temps, l’eau a sculpté les rochers de la vallée. Le site est aujourd’hui reconnu comme patrimoine exceptionnel de Wallonie.',
        'didYouKnowTitle': 'Saviez-vous ?',
        'didYouKnow': '💧 Le Ninglinspo est souvent présenté comme le seul torrent de Belgique.',
        'photoTipTitle': 'Astuce photo',
        'photoTip': '📸 Après la pluie, les cascades sont plus vives. Utilisez une pose longue avec un appui stable !',
        'bestMonths': 'Périodes de visite et affluence',
        'early': 'Début du mois',
        'mid': 'Milieu du mois',
        'late': 'Fin du mois',
        'legendNote': 'Estimation qualitative, pas un comptage officiel.',
        'green': '🟢 Vert : généralement plus calme',
        'orange': '🟠 Orange : fréquentation variable ou modérée',
        'red': '🔴 Rouge : période souvent plus fréquentée',
        'grey': '⚪ Gris : période généralement plus calme',
        'routesTitle': 'Promenades et activités',
        'routes': '• Le long du ruisseau : montée parmi les bassins et passerelles.\n\n• Cascade de la Chaudière : proche du départ.\n\n• Boucle : environ 6 à 9 km selon le parcours choisi.',
        'practicalTitle': 'Conseils pratiques avant la visite',
        'hoursTitle': 'Horaires et accès',
        'hours': 'Site naturel sans billetterie. Marchez de jour et vérifiez les fermetures éventuelles.',
        'locationTitle': 'Point de départ',
        'location': 'Parking de Sedoz\nN633, Nonceveux\n4920 Aywaille, Belgique',
        'photoFallback': 'Ajoutez une photo de la vallée dans le dossier assets',
        'similar': [
          {'flag': '🇫🇷', 'name': 'Cascades du Hérisson – France', 'look': 'Eau et forêt', 'description': 'Une suite de cascades dans le Jura.'},
          {'flag': '🇩🇪', 'name': 'Gorge de Karlstal – Allemagne', 'look': 'Rochers moussus', 'description': 'Un ruisseau entre blocs rocheux dans la forêt du Palatinat.'},
          {'flag': '🇬🇧', 'name': 'Golitha Falls – Royaume-Uni', 'look': 'Torrent boisé', 'description': 'Des petites chutes au milieu des bois en Cornouailles.'},
        ],
        'tips': [
          '🥾 Portez des chaussures de marche avec une bonne adhérence.',
          '⚠️ Soyez prudent sur les passages rocheux.',
          '🚫 Ne vous baignez pas sans autorisation.',
          '🌿 Respectez la nature et les sentiers.',
          '🐕 Tenez votre chien en laisse.',
          '🗑️ Repartez avec vos déchets.',
        ],
      },
      'en': {
        'pageTitle': 'Ninglinspo Valley – Aywaille, Belgium',
        'introTitle': 'A mountain stream in the Ardennes',
        'intro': 'At Nonceveux, the Ninglinspo rushes down a wooded valley full of rocks, small falls and pools.',
        'notice': '⚠️ Rocks and roots are slippery. Watch children closely !',
        'similarTitle': 'Similar landscapes abroad',
        'photoGalleryTitle': 'Ninglinspo Valley photos',
        'nameMeaningTitle': 'What does the name “Ninglinspo Valley” refer to ?',
        'nameMeaningIntro': 'The valley is named after the stream that shaped it.',
        'meaningMechelse': 'Valley : a low area of land followed by a watercourse.',
        'meaningHeide': 'Ninglinspo : the stream’s name, a tributary of the Amblève. The exact origin of the word remains to be confirmed.',
        'meaningMaasmechelen': 'Nonceveux : a village in Aywaille, near the starting point.',
        'overviewTitle': 'Landscape and nature',
        'overview': 'Rushing water, quartzite blocks, moss and forest make up the scenery. Pools include the Stag’s Bath and Venus’s Bath.',
        'accessTitle': 'Admission : free or paid ?',
        'access': '🟢 The walk is free. Parking may be paid depending on where you stop.',
        'historyTitle': 'History of the site',
        'history': 'Over time, water has carved the valley’s rocks. The site is now listed as exceptional Walloon heritage.',
        'didYouKnowTitle': 'Did you know ?',
        'didYouKnow': '💧 The Ninglinspo is often described as Belgium’s only mountain torrent.',
        'photoTipTitle': 'Photo tip',
        'photoTip': '📸 The falls are livelier after rain. Use a long exposure with a steady support !',
        'bestMonths': 'Visiting periods and crowds',
        'early': 'Early month',
        'mid': 'Mid-month',
        'late': 'Late month',
        'legendNote': 'A qualitative estimate, not an official count.',
        'green': '🟢 Green : usually quieter',
        'orange': '🟠 Orange : variable or moderate crowds',
        'red': '🔴 Red : often busier',
        'grey': '⚪ Grey : generally quieter',
        'routesTitle': 'Walks and activities',
        'routes': '• Along the stream : a climb past pools and footbridges.\n\n• Chaudière Waterfall : close to the start.\n\n• Loop : about 6 to 9 km depending on the route.',
        'practicalTitle': 'Practical tips before your visit',
        'hoursTitle': 'Hours and access',
        'hours': 'A natural site with no ticket office. Walk in daylight and check for closures.',
        'locationTitle': 'Starting point',
        'location': 'Sedoz car park\nN633, Nonceveux\n4920 Aywaille, Belgium',
        'photoFallback': 'Add a photo of the valley to the assets folder',
        'similar': [
          {'flag': '🇫🇷', 'name': 'Hérisson Waterfalls – France', 'look': 'Water and forest', 'description': 'A series of waterfalls in the Jura.'},
          {'flag': '🇩🇪', 'name': 'Karlstal Gorge – Germany', 'look': 'Mossy rocks', 'description': 'A stream among boulders in the Palatinate Forest.'},
          {'flag': '🇬🇧', 'name': 'Golitha Falls – United Kingdom', 'look': 'Wooded torrent', 'description': 'Small falls in the woods of Cornwall.'},
        ],
        'tips': [
          '🥾 Wear walking shoes with good grip.',
          '⚠️ Take care on rocky sections.',
          '🚫 Do not swim without permission.',
          '🌿 Respect nature and stay on the paths.',
          '🐕 Keep your dog on a lead.',
          '🗑️ Take your litter home.',
        ],
      },
      'nl': {
        'pageTitle': 'Vallei van de Ninglinspo – Aywaille, België',
        'introTitle': 'Een bergbeek in de Ardennen',
        'intro': 'In Nonceveux stroomt de Ninglinspo door een beboste vallei vol rotsen, watervalletjes en poelen.',
        'notice': '⚠️ Rotsen en wortels zijn glad. Houd kinderen goed in de gaten !',
        'similarTitle': 'Vergelijkbare landschappen in het buitenland',
        'photoGalleryTitle': 'Foto’s van de Ninglinspo-vallei',
        'nameMeaningTitle': 'Waarnaar verwijst de naam ?',
        'nameMeaningIntro': 'De vallei is genoemd naar de beek die haar vormde.',
        'meaningMechelse': 'Vallei : een laagte in het landschap met een waterloop.',
        'meaningHeide': 'Ninglinspo : de naam van de beek, een zijrivier van de Amblève. De precieze oorsprong moet nog bevestigd worden.',
        'meaningMaasmechelen': 'Nonceveux : een dorp in Aywaille, bij het vertrekpunt.',
        'overviewTitle': 'Landschap en natuur',
        'overview': 'Stromend water, kwartsietblokken, mos en bos vormen het decor. Je vindt er poelen zoals het Hertenbad en het Venusbad.',
        'accessTitle': 'Toegang : gratis of betalend ?',
        'access': '🟢 De wandeling is gratis. Parkeren kan op sommige plaatsen betalend zijn.',
        'historyTitle': 'Geschiedenis van de plek',
        'history': 'Het water heeft in de loop der tijd de rotsen uitgesleten. De plek is erkend als uitzonderlijk Waals erfgoed.',
        'didYouKnowTitle': 'Wist je dat ?',
        'didYouKnow': '💧 De Ninglinspo wordt vaak de enige bergbeek van België genoemd.',
        'photoTipTitle': 'Fototip',
        'photoTip': '📸 Na regen zijn de watervallen levendiger. Gebruik een lange sluitertijd met een stevige steun !',
        'bestMonths': 'Bezoekperiodes en drukte',
        'early': 'Begin van de maand',
        'mid': 'Midden van de maand',
        'late': 'Einde van de maand',
        'legendNote': 'Een kwalitatieve schatting, geen officiële telling.',
        'green': '🟢 Groen : meestal rustiger',
        'orange': '🟠 Oranje : wisselende of matige drukte',
        'red': '🔴 Rood : vaak drukker',
        'grey': '⚪ Grijs : over het algemeen rustiger',
        'routesTitle': 'Wandelingen en activiteiten',
        'routes': '• Langs de beek : een klim langs poelen en bruggetjes.\n\n• Waterval La Chaudière : dicht bij de start.\n\n• Lus : ongeveer 6 tot 9 km, afhankelijk van de route.',
        'practicalTitle': 'Praktische tips voor je bezoek',
        'hoursTitle': 'Openingstijden en toegang',
        'hours': 'Een natuurgebied zonder kassa. Wandel bij daglicht en controleer op afsluitingen.',
        'locationTitle': 'Vertrekpunt',
        'location': 'Parking Sedoz\nN633, Nonceveux\n4920 Aywaille, België',
        'photoFallback': 'Voeg een foto van de vallei toe aan de map assets',
        'similar': [
          {'flag': '🇫🇷', 'name': 'Watervallen van de Hérisson – Frankrijk', 'look': 'Water en bos', 'description': 'Een reeks watervallen in de Jura.'},
          {'flag': '🇩🇪', 'name': 'Karlstalkloof – Duitsland', 'look': 'Bemoste rotsen', 'description': 'Een beek tussen rotsblokken in het Paltserwoud.'},
          {'flag': '🇬🇧', 'name': 'Golitha Falls – Verenigd Koninkrijk', 'look': 'Beek in het bos', 'description': 'Kleine watervallen in de bossen van Cornwall.'},
        ],
        'tips': [
          '🥾 Draag wandelschoenen met goede grip.',
          '⚠️ Wees voorzichtig op rotsachtige stukken.',
          '🚫 Zwem niet zonder toestemming.',
          '🌿 Respecteer de natuur en blijf op de paden.',
          '🐕 Houd je hond aan de lijn.',
          '🗑️ Neem je afval mee.',
        ],
      },
      'de': {
        'pageTitle': 'Ninglinspo-Tal – Aywaille, Belgien',
        'introTitle': 'Ein Wildbach in den Ardennen',
        'intro': 'Bei Nonceveux fließt der Ninglinspo durch ein bewaldetes Tal mit Felsen, kleinen Fällen und Becken.',
        'notice': '⚠️ Felsen und Wurzeln sind rutschig. Achten Sie auf Kinder !',
        'similarTitle': 'Ähnliche Landschaften im Ausland',
        'photoGalleryTitle': 'Fotos vom Ninglinspo-Tal',
        'nameMeaningTitle': 'Worauf verweist der Name ?',
        'nameMeaningIntro': 'Das Tal ist nach dem Bach benannt, der es geformt hat.',
        'meaningMechelse': 'Tal : eine Vertiefung in der Landschaft, der ein Wasserlauf folgt.',
        'meaningHeide': 'Ninglinspo : Name des Baches, eines Nebenflusses der Amel. Die genaue Herkunft ist noch zu klären.',
        'meaningMaasmechelen': 'Nonceveux : ein Dorf in Aywaille nahe dem Startpunkt.',
        'overviewTitle': 'Landschaft und Natur',
        'overview': 'Wildes Wasser, Quarzitblöcke, Moos und Wald prägen die Kulisse. Dazu gehören Becken wie das Hirschbad und das Venusbad.',
        'accessTitle': 'Zugang : kostenlos oder kostenpflichtig ?',
        'access': '🟢 Die Wanderung ist kostenlos. Das Parken kann je nach Ort kostenpflichtig sein.',
        'historyTitle': 'Geschichte des Ortes',
        'history': 'Das Wasser hat die Felsen im Laufe der Zeit geformt. Das Gebiet gilt als außergewöhnliches Kulturerbe der Wallonie.',
        'didYouKnowTitle': 'Schon gewusst ?',
        'didYouKnow': '💧 Der Ninglinspo wird oft als einziger Wildbach Belgiens bezeichnet.',
        'photoTipTitle': 'Fototipp',
        'photoTip': '📸 Nach Regen sind die Fälle lebhafter. Nutzen Sie eine Langzeitbelichtung mit fester Auflage !',
        'bestMonths': 'Besuchszeiten und Andrang',
        'early': 'Anfang des Monats',
        'mid': 'Mitte des Monats',
        'late': 'Ende des Monats',
        'legendNote': 'Eine qualitative Schätzung, keine offizielle Zählung.',
        'green': '🟢 Grün : meist ruhiger',
        'orange': '🟠 Orange : wechselnder oder mäßiger Andrang',
        'red': '🔴 Rot : oft stärker besucht',
        'grey': '⚪ Grau : im Allgemeinen ruhiger',
        'routesTitle': 'Spaziergänge und Aktivitäten',
        'routes': '• Am Bach entlang : Aufstieg vorbei an Becken und Stegen.\n\n• Wasserfall La Chaudière : nahe am Start.\n\n• Rundweg : je nach Route etwa 6 bis 9 km.',
        'practicalTitle': 'Praktische Tipps vor dem Besuch',
        'hoursTitle': 'Zeiten und Zugang',
        'hours': 'Ein Naturgebiet ohne Kasse. Wandern Sie bei Tageslicht und prüfen Sie Sperrungen.',
        'locationTitle': 'Startpunkt',
        'location': 'Parkplatz Sedoz\nN633, Nonceveux\n4920 Aywaille, Belgien',
        'photoFallback': 'Fügen Sie dem Ordner assets ein Foto des Tals hinzu',
        'similar': [
          {'flag': '🇫🇷', 'name': 'Hérisson-Wasserfälle – Frankreich', 'look': 'Wasser und Wald', 'description': 'Eine Folge von Wasserfällen im Jura.'},
          {'flag': '🇩🇪', 'name': 'Karlstalschlucht – Deutschland', 'look': 'Bemooste Felsen', 'description': 'Ein Bach zwischen Felsblöcken im Pfälzerwald.'},
          {'flag': '🇬🇧', 'name': 'Golitha Falls – Vereinigtes Königreich', 'look': 'Bach im Wald', 'description': 'Kleine Fälle in den Wäldern Cornwalls.'},
        ],
        'tips': [
          '🥾 Tragen Sie Wanderschuhe mit gutem Halt.',
          '⚠️ Vorsicht auf felsigen Abschnitten.',
          '🚫 Baden Sie nicht ohne Erlaubnis.',
          '🌿 Achten Sie die Natur und bleiben Sie auf den Wegen.',
          '🐕 Führen Sie Ihren Hund an der Leine.',
          '🗑️ Nehmen Sie Ihren Abfall mit.',
        ],
      },
      'ar': {
        'pageTitle': 'وادي نينغلينسبو – إيواي، بلجيكا',
        'introTitle': 'سيل جبلي في قلب الأردين',
        'intro': 'قرب نونسوفو، ينحدر جدول نينغلينسبو عبر وادٍ مشجر تملؤه الصخور والشلالات الصغيرة والأحواض.',
        'notice': '⚠️ الصخور والجذور زلقة. راقبوا الأطفال !',
        'similarTitle': 'مناظر مشابهة في الخارج',
        'photoGalleryTitle': 'صور وادي نينغلينسبو',
        'nameMeaningTitle': 'إلام يشير اسم «وادي نينغلينسبو» ؟',
        'nameMeaningIntro': 'يحمل الوادي اسم الجدول الذي شكّله.',
        'meaningMechelse': 'الوادي : منخفض في الأرض يسير فيه مجرى مائي.',
        'meaningHeide': 'نينغلينسبو : اسم الجدول، وهو أحد روافد نهر أمبليف. ولا يزال أصل الكلمة بحاجة إلى تأكيد.',
        'meaningMaasmechelen': 'نونسوفو : قرية تابعة لإيواي، قرب نقطة الانطلاق.',
        'overviewTitle': 'المناظر والطبيعة',
        'overview': 'يتكون المشهد من ماء متدفق وكتل صخرية وطحالب وغابة. ومن أحواضه حمام الأيل وحمام فينوس.',
        'accessTitle': 'الدخول : مجاني أم مدفوع ؟',
        'access': '🟢 المشي مجاني. وقد يكون ركن السيارة مدفوعاً حسب المكان.',
        'historyTitle': 'تاريخ المكان',
        'history': 'نحت الماء صخور الوادي مع مرور الزمن. والموقع مصنف اليوم تراثاً استثنائياً في والونيا.',
        'didYouKnowTitle': 'هل تعلم ؟',
        'didYouKnow': '💧 كثيراً ما يوصف نينغلينسبو بأنه السيل الجبلي الوحيد في بلجيكا.',
        'photoTipTitle': 'نصيحة للتصوير',
        'photoTip': '📸 تكون الشلالات أكثر حيوية بعد المطر. استخدم تعريضاً طويلاً مع دعامة ثابتة !',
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
        'routes': '• على طول الجدول : صعود بين الأحواض والجسور الصغيرة.\n\n• شلال لا شوديير : قريب من نقطة البداية.\n\n• مسار دائري : نحو 6 إلى 9 كم حسب الطريق.',
        'practicalTitle': 'نصائح عملية قبل الزيارة',
        'hoursTitle': 'المواعيد والدخول',
        'hours': 'موقع طبيعي بلا شباك تذاكر. امشوا نهاراً وتحققوا من إغلاق المسارات.',
        'locationTitle': 'نقطة الانطلاق',
        'location': 'موقف سيدوز\nالطريق الوطني 633، نونسوفو\n4920 إيواي، بلجيكا',
        'photoFallback': 'أضف صورة للوادي إلى مجلد الصور في المشروع',
        'similar': [
          {'flag': '🇫🇷', 'name': 'شلالات إيريسون – فرنسا', 'look': 'ماء وغابة', 'description': 'سلسلة شلالات في جبال جورا.'},
          {'flag': '🇩🇪', 'name': 'وادي كارلستال – ألمانيا', 'look': 'صخور مغطاة بالطحالب', 'description': 'جدول بين الصخور في غابة بفالتس.'},
          {'flag': '🇬🇧', 'name': 'شلالات غوليثا – المملكة المتحدة', 'look': 'سيل وسط الغابة', 'description': 'شلالات صغيرة في غابات كورنوال.'},
        ],
        'tips': [
          '🥾 ارتدِ حذاء مشي لا ينزلق.',
          '⚠️ احذر في المقاطع الصخرية.',
          '🚫 لا تسبح دون ترخيص.',
          '🌿 احترم الطبيعة والتزم بالمسارات.',
          '🐕 أبقِ كلبك مربوطاً.',
          '🗑️ خذ نفاياتك معك.',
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
        'weatherText': 'Consultez la météo : après de fortes pluies, certains passages deviennent difficiles.',
        'seasonTitle': 'Quelle saison choisir ?',
        'springTitle': '🌱 Printemps : recommandé',
        'springText': 'Eau souvent abondante et nature qui se réveille.',
        'summerTitle': '☀️ Été : frais mais fréquenté',
        'summerText': 'L’ombre est agréable ; le débit peut être faible.',
        'autumnTitle': '🍂 Automne : recommandé',
        'autumnText': 'Belles couleurs, mais feuilles glissantes et périodes de chasse.',
        'winterTitle': '❄️ Hiver : selon la météo',
        'winterText': 'Évitez la promenade en cas de gel ou de neige.',
        'bestText': 'Pour plus de calme, venez tôt un jour de semaine.',
      },
      'en': {
        'weatherTitle': 'Before setting off',
        'weatherText': 'Check the weather : after heavy rain, some sections become difficult.',
        'seasonTitle': 'Which season should you choose ?',
        'springTitle': '🌱 Spring : recommended',
        'springText': 'Often plenty of water and nature waking up.',
        'summerTitle': '☀️ Summer : cool but busy',
        'summerText': 'The shade is pleasant; the flow can be low.',
        'autumnTitle': '🍂 Autumn : recommended',
        'autumnText': 'Lovely colours, but slippery leaves and hunting periods.',
        'winterTitle': '❄️ Winter : depends on the weather',
        'winterText': 'Avoid the walk in ice or snow.',
        'bestText': 'For more peace, come early on a weekday.',
      },
      'nl': {
        'weatherTitle': 'Voor vertrek',
        'weatherText': 'Bekijk het weer : na hevige regen worden sommige stukken moeilijk.',
        'seasonTitle': 'Welk seizoen kies je ?',
        'springTitle': '🌱 Lente : aanbevolen',
        'springText': 'Vaak veel water en ontwakende natuur.',
        'summerTitle': '☀️ Zomer : fris maar druk',
        'summerText': 'De schaduw is aangenaam; er kan weinig water staan.',
        'autumnTitle': '🍂 Herfst : aanbevolen',
        'autumnText': 'Mooie kleuren, maar gladde bladeren en jachtperiodes.',
        'winterTitle': '❄️ Winter : afhankelijk van het weer',
        'winterText': 'Vermijd de wandeling bij vorst of sneeuw.',
        'bestText': 'Kom voor meer rust vroeg op een weekdag.',
      },
      'de': {
        'weatherTitle': 'Vor der Abfahrt',
        'weatherText': 'Prüfen Sie das Wetter : Nach starkem Regen werden manche Abschnitte schwierig.',
        'seasonTitle': 'Welche Jahreszeit ist geeignet ?',
        'springTitle': '🌱 Frühling : empfehlenswert',
        'springText': 'Oft viel Wasser und erwachende Natur.',
        'summerTitle': '☀️ Sommer : kühl, aber gut besucht',
        'summerText': 'Der Schatten ist angenehm; der Wasserstand kann niedrig sein.',
        'autumnTitle': '🍂 Herbst : empfehlenswert',
        'autumnText': 'Schöne Farben, aber rutschiges Laub und Jagdzeiten.',
        'winterTitle': '❄️ Winter : je nach Wetter',
        'winterText': 'Bei Eis oder Schnee nicht wandern.',
        'bestText': 'Für mehr Ruhe kommen Sie früh an einem Werktag.',
      },
      'ar': {
        'weatherTitle': 'قبل الانطلاق',
        'weatherText': 'تحقق من الطقس : تصبح بعض المقاطع صعبة بعد الأمطار الغزيرة.',
        'seasonTitle': 'ما الفصل الأنسب ؟',
        'springTitle': '🌱 الربيع : موصى به',
        'springText': 'ماء وفير غالباً وطبيعة تستيقظ.',
        'summerTitle': '☀️ الصيف : منعش لكنه مزدحم',
        'summerText': 'الظل لطيف، وقد يكون تدفق الماء ضعيفاً.',
        'autumnTitle': '🍂 الخريف : موصى به',
        'autumnText': 'ألوان جميلة، لكن الأوراق زلقة وهناك مواسم صيد.',
        'winterTitle': '❄️ الشتاء : حسب الطقس',
        'winterText': 'تجنب المشي عند الجليد أو الثلج.',
        'bestText': 'لمزيد من الهدوء، تعال باكراً في أيام العمل.',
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
      'assets/26.webp',
      'assets/27.webp',
      'assets/30.webp',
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
                          'assets/29.webp',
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