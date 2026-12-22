import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'ouverture.dart';

class PageCascadeDuBayehon extends StatefulWidget {
  final String? languageCode;
  final Color themeColor;

  const PageCascadeDuBayehon({
    super.key,
    this.languageCode,
    this.themeColor = const Color(0xFF4FA7A0),
  });

  @override
  State<PageCascadeDuBayehon> createState() => _PageCascadeDuBayehonState();
}

class _PageCascadeDuBayehonState extends State<PageCascadeDuBayehon> {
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
        'pageTitle': 'Cascade du Bayehon – Ovifat, Belgique',
        'introTitle': 'Une cascade au cœur d’une vallée sauvage',
        'intro': 'Près d’Ovifat, aux portes des Hautes Fagnes, le ruisseau du Bayehon tombe d’environ 9 mètres dans un vallon boisé.',
        'notice': '⚠️ Les rochers, les racines et les passerelles peuvent être très glissants. Surveillez les enfants !',
        'similarTitle': 'Des cascades comparables à l’étranger',
        'photoGalleryTitle': 'Aperçu de la cascade du Bayehon',
        'nameMeaningTitle': 'D’où vient le nom « Cascade du Bayehon » ?',
        'nameMeaningIntro': 'La cascade porte le nom du ruisseau qui l’alimente.',
        'meaningMechelse': 'Cascade : chute d’eau créée par une rupture de pente dans le lit du ruisseau.',
        'meaningHeide': 'Bayehon : nom du ruisseau, un affluent de la Warche. L’origine exacte du mot reste à confirmer.',
        'meaningMaasmechelen': 'Ovifat : village de la commune de Waimes, proche de la cascade.',
        'overviewTitle': 'Paysage et nature',
        'overview': 'La vallée associe une eau vive, des rochers moussus et une forêt fraîche. Le débit varie beaucoup selon les pluies tombées sur les Fagnes.',
        'accessTitle': 'Accès : gratuit ou payant ?',
        'access': '🟢 La promenade jusqu’à la cascade est gratuite. Les consommations et activités voisines sont payantes.',
        'historyTitle': 'Histoire du site',
        'history': 'Le ruisseau a façonné cette vallée au fil du temps. Le Moulin du Bayehon, devenu une halte pour les promeneurs, rappelle le lien entre la vallée et l’eau.',
        'didYouKnowTitle': 'Saviez-vous ?',
        'didYouKnow': '💧 Avec environ 9 mètres, elle est souvent présentée comme la deuxième plus haute cascade de Belgique, après celle de Coo.',
        'photoTipTitle': 'Astuce photo',
        'photoTip': '📸 Après la pluie, le débit est plus beau. Utilisez une pose longue avec un appui stable et restez sur le sentier !',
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
        'routes': '• Départ du Moulin du Bayehon : accès court vers la cascade.\n\n• Longue boucle : environ 9 km entre le moulin et la cascade.\n\n• Château de Reinhardstein : découverte possible par une randonnée plus longue.',
        'practicalTitle': 'Conseils pratiques avant la visite',
        'hoursTitle': 'Horaires et accès',
        'hours': 'Site naturel sans billetterie. Privilégiez la journée et vérifiez les fermetures éventuelles des sentiers.',
        'locationTitle': 'Point de départ',
        'location': 'Moulin du Bayehon\nRoute du Bayehon\n4950 Ovifat (Waimes), Belgique',
        'photoFallback': 'Ajoutez une photo de la cascade dans le dossier assets',
        'similar': [
          {'flag': '🇩🇪', 'name': 'Chutes de Triberg – Allemagne', 'look': 'Forêt et eau vive', 'description': 'Une série de chutes en pleine Forêt-Noire.'},
          {'flag': '🇫🇷', 'name': 'Cascade du Nideck – France', 'look': 'Vallon boisé', 'description': 'Une chute entourée de forêt et de rochers dans les Vosges.'},
          {'flag': '🇬🇧', 'name': 'Pistyll Rhaeadr – Royaume-Uni', 'look': 'Grande chute', 'description': 'Une haute cascade dans un paysage vert du pays de Galles.'},
        ],
        'tips': [
          '🥾 Portez des chaussures imperméables avec une bonne adhérence.',
          '⚠️ Ne grimpez pas sur les rochers de la cascade.',
          '🌿 Restez sur les sentiers et respectez la nature.',
          '🐕 Tenez votre chien en laisse.',
          '🗑️ Repartez avec vos déchets.',
        ],
      },
      'en': {
        'pageTitle': 'Bayehon Waterfall – Ovifat, Belgium',
        'introTitle': 'A waterfall in a wild valley',
        'intro': 'Near Ovifat, on the edge of the High Fens, the Bayehon stream drops about 9 metres into a wooded valley.',
        'notice': '⚠️ Rocks, roots and footbridges can be very slippery. Watch children closely !',
        'similarTitle': 'Similar waterfalls abroad',
        'photoGalleryTitle': 'Bayehon Waterfall photos',
        'nameMeaningTitle': 'Where does the name “Bayehon Waterfall” come from ?',
        'nameMeaningIntro': 'The waterfall is named after the stream that feeds it.',
        'meaningMechelse': 'Waterfall : water falling where the stream bed drops sharply.',
        'meaningHeide': 'Bayehon : the name of the stream, a tributary of the Warche. The exact origin of the word remains to be confirmed.',
        'meaningMaasmechelen': 'Ovifat : a village in the municipality of Waimes, near the waterfall.',
        'overviewTitle': 'Landscape and nature',
        'overview': 'The valley combines running water, mossy rocks and cool forest. The flow varies greatly with rainfall on the Fens.',
        'accessTitle': 'Admission : free or paid ?',
        'access': '🟢 The walk to the waterfall is free. Refreshments and nearby activities are paid.',
        'historyTitle': 'History of the site',
        'history': 'The stream has shaped this valley over time. The Bayehon Mill, now a stop for walkers, recalls the valley’s link with water.',
        'didYouKnowTitle': 'Did you know ?',
        'didYouKnow': '💧 At about 9 metres, it is often described as Belgium’s second-highest waterfall, after Coo.',
        'photoTipTitle': 'Photo tip',
        'photoTip': '📸 The flow looks best after rain. Use a long exposure with a steady support and stay on the path !',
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
        'routes': '• From the Bayehon Mill : short access to the waterfall.\n\n• Long loop : about 9 km including the mill and waterfall.\n\n• Reinhardstein Castle : can be reached on a longer hike.',
        'practicalTitle': 'Practical tips before your visit',
        'hoursTitle': 'Hours and access',
        'hours': 'A natural site with no ticket office. Visit in daylight and check for any path closures.',
        'locationTitle': 'Starting point',
        'location': 'Bayehon Mill\nRoute du Bayehon\n4950 Ovifat (Waimes), Belgium',
        'photoFallback': 'Add a photo of the waterfall to the assets folder',
        'similar': [
          {'flag': '🇩🇪', 'name': 'Triberg Falls – Germany', 'look': 'Forest and running water', 'description': 'A series of falls in the Black Forest.'},
          {'flag': '🇫🇷', 'name': 'Nideck Waterfall – France', 'look': 'Wooded valley', 'description': 'A fall surrounded by forest and rocks in the Vosges.'},
          {'flag': '🇬🇧', 'name': 'Pistyll Rhaeadr – United Kingdom', 'look': 'Tall waterfall', 'description': 'A high waterfall in a green Welsh landscape.'},
        ],
        'tips': [
          '🥾 Wear waterproof shoes with good grip.',
          '⚠️ Do not climb on the waterfall rocks.',
          '🌿 Stay on the paths and respect nature.',
          '🐕 Keep your dog on a lead.',
          '🗑️ Take your litter home.',
        ],
      },
      'nl': {
        'pageTitle': 'Waterval van de Bayehon – Ovifat, België',
        'introTitle': 'Een waterval in een wilde vallei',
        'intro': 'Bij Ovifat, aan de rand van de Hoge Venen, valt de beek Bayehon ongeveer 9 meter omlaag in een beboste vallei.',
        'notice': '⚠️ Rotsen, wortels en bruggetjes kunnen erg glad zijn. Houd kinderen goed in de gaten !',
        'similarTitle': 'Vergelijkbare watervallen in het buitenland',
        'photoGalleryTitle': 'Foto’s van de Bayehon-waterval',
        'nameMeaningTitle': 'Waar komt de naam vandaan ?',
        'nameMeaningIntro': 'De waterval is genoemd naar de beek die haar voedt.',
        'meaningMechelse': 'Waterval : water dat valt waar de beekbedding plots daalt.',
        'meaningHeide': 'Bayehon : de naam van de beek, een zijrivier van de Warche. De precieze oorsprong van het woord moet nog bevestigd worden.',
        'meaningMaasmechelen': 'Ovifat : een dorp in de gemeente Waimes, dicht bij de waterval.',
        'overviewTitle': 'Landschap en natuur',
        'overview': 'De vallei combineert stromend water, bemoste rotsen en koel bos. Het debiet hangt sterk af van de regen op de Venen.',
        'accessTitle': 'Toegang : gratis of betalend ?',
        'access': '🟢 De wandeling naar de waterval is gratis. Drankjes en activiteiten in de buurt zijn betalend.',
        'historyTitle': 'Geschiedenis van de plek',
        'history': 'De beek heeft deze vallei in de loop der tijd gevormd. De Moulin du Bayehon, nu een stopplaats voor wandelaars, herinnert aan de band met het water.',
        'didYouKnowTitle': 'Wist je dat ?',
        'didYouKnow': '💧 Met ongeveer 9 meter wordt ze vaak de op een na hoogste waterval van België genoemd, na die van Coo.',
        'photoTipTitle': 'Fototip',
        'photoTip': '📸 Na regen is de waterval het mooist. Gebruik een lange sluitertijd met een stevige steun en blijf op het pad !',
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
        'routes': '• Vanaf de Moulin du Bayehon : korte toegang tot de waterval.\n\n• Lange lus : ongeveer 9 km langs de molen en de waterval.\n\n• Kasteel van Reinhardstein : bereikbaar via een langere tocht.',
        'practicalTitle': 'Praktische tips voor je bezoek',
        'hoursTitle': 'Openingstijden en toegang',
        'hours': 'Een natuurgebied zonder kassa. Kom bij daglicht en controleer of paden afgesloten zijn.',
        'locationTitle': 'Vertrekpunt',
        'location': 'Moulin du Bayehon\nRoute du Bayehon\n4950 Ovifat (Waimes), België',
        'photoFallback': 'Voeg een foto van de waterval toe aan de map assets',
        'similar': [
          {'flag': '🇩🇪', 'name': 'Watervallen van Triberg – Duitsland', 'look': 'Bos en stromend water', 'description': 'Een reeks watervallen in het Zwarte Woud.'},
          {'flag': '🇫🇷', 'name': 'Nideck-waterval – Frankrijk', 'look': 'Beboste vallei', 'description': 'Een waterval tussen bos en rotsen in de Vogezen.'},
          {'flag': '🇬🇧', 'name': 'Pistyll Rhaeadr – Verenigd Koninkrijk', 'look': 'Hoge waterval', 'description': 'Een hoge waterval in een groen landschap in Wales.'},
        ],
        'tips': [
          '🥾 Draag waterdichte schoenen met goede grip.',
          '⚠️ Klim niet op de rotsen van de waterval.',
          '🌿 Blijf op de paden en respecteer de natuur.',
          '🐕 Houd je hond aan de lijn.',
          '🗑️ Neem je afval mee.',
        ],
      },
      'de': {
        'pageTitle': 'Bayehon-Wasserfall – Ovifat, Belgien',
        'introTitle': 'Ein Wasserfall in einem wilden Tal',
        'intro': 'Bei Ovifat, am Rand des Hohen Venns, stürzt der Bayehon-Bach etwa 9 Meter in ein bewaldetes Tal.',
        'notice': '⚠️ Felsen, Wurzeln und Stege können sehr rutschig sein. Achten Sie auf Kinder !',
        'similarTitle': 'Ähnliche Wasserfälle im Ausland',
        'photoGalleryTitle': 'Fotos vom Bayehon-Wasserfall',
        'nameMeaningTitle': 'Woher stammt der Name ?',
        'nameMeaningIntro': 'Der Wasserfall ist nach dem Bach benannt, der ihn speist.',
        'meaningMechelse': 'Wasserfall : Wasser, das an einer steilen Stufe des Bachbetts herabfällt.',
        'meaningHeide': 'Bayehon : Name des Baches, eines Nebenflusses der Warche. Die genaue Herkunft des Wortes ist noch zu klären.',
        'meaningMaasmechelen': 'Ovifat : ein Dorf der Gemeinde Waimes nahe dem Wasserfall.',
        'overviewTitle': 'Landschaft und Natur',
        'overview': 'Das Tal verbindet fließendes Wasser, bemooste Felsen und kühlen Wald. Die Wassermenge hängt stark vom Regen im Venn ab.',
        'accessTitle': 'Zugang : kostenlos oder kostenpflichtig ?',
        'access': '🟢 Der Spaziergang zum Wasserfall ist kostenlos. Verzehr und Aktivitäten in der Nähe sind kostenpflichtig.',
        'historyTitle': 'Geschichte des Ortes',
        'history': 'Der Bach hat dieses Tal im Laufe der Zeit geformt. Die Moulin du Bayehon, heute eine Rast für Wanderer, erinnert an die Verbindung zum Wasser.',
        'didYouKnowTitle': 'Schon gewusst ?',
        'didYouKnow': '💧 Mit etwa 9 Metern gilt er oft als zweithöchster Wasserfall Belgiens nach dem von Coo.',
        'photoTipTitle': 'Fototipp',
        'photoTip': '📸 Nach Regen wirkt er am schönsten. Nutzen Sie eine Langzeitbelichtung mit fester Auflage und bleiben Sie auf dem Weg !',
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
        'routes': '• Ab der Moulin du Bayehon : kurzer Zugang zum Wasserfall.\n\n• Lange Runde : etwa 9 km mit Mühle und Wasserfall.\n\n• Burg Reinhardstein : auf einer längeren Wanderung erreichbar.',
        'practicalTitle': 'Praktische Tipps vor dem Besuch',
        'hoursTitle': 'Zeiten und Zugang',
        'hours': 'Ein Naturgebiet ohne Kasse. Kommen Sie bei Tageslicht und prüfen Sie mögliche Wegsperrungen.',
        'locationTitle': 'Startpunkt',
        'location': 'Moulin du Bayehon\nRoute du Bayehon\n4950 Ovifat (Waimes), Belgien',
        'photoFallback': 'Fügen Sie dem Ordner assets ein Foto des Wasserfalls hinzu',
        'similar': [
          {'flag': '🇩🇪', 'name': 'Triberger Wasserfälle – Deutschland', 'look': 'Wald und Wasser', 'description': 'Eine Reihe von Fällen mitten im Schwarzwald.'},
          {'flag': '🇫🇷', 'name': 'Nideck-Wasserfall – Frankreich', 'look': 'Bewaldetes Tal', 'description': 'Ein Fall zwischen Wald und Felsen in den Vogesen.'},
          {'flag': '🇬🇧', 'name': 'Pistyll Rhaeadr – Vereinigtes Königreich', 'look': 'Hoher Wasserfall', 'description': 'Ein hoher Wasserfall in grüner walisischer Landschaft.'},
        ],
        'tips': [
          '🥾 Tragen Sie wasserdichte Schuhe mit gutem Halt.',
          '⚠️ Klettern Sie nicht auf die Felsen am Wasserfall.',
          '🌿 Bleiben Sie auf den Wegen und achten Sie die Natur.',
          '🐕 Führen Sie Ihren Hund an der Leine.',
          '🗑️ Nehmen Sie Ihren Abfall mit.',
        ],
      },
      'ar': {
        'pageTitle': 'شلال بايهون – أوفيفا، بلجيكا',
        'introTitle': 'شلال في قلب وادٍ بري',
        'intro': 'قرب أوفيفا، على أطراف الهضاب العالية، ينحدر جدول بايهون من ارتفاع نحو 9 أمتار في وادٍ مشجر.',
        'notice': '⚠️ قد تكون الصخور والجذور والجسور الصغيرة زلقة جداً. راقبوا الأطفال !',
        'similarTitle': 'شلالات مشابهة في الخارج',
        'photoGalleryTitle': 'صور شلال بايهون',
        'nameMeaningTitle': 'ما أصل اسم «شلال بايهون» ؟',
        'nameMeaningIntro': 'يحمل الشلال اسم الجدول الذي يغذيه.',
        'meaningMechelse': 'الشلال : ماء يسقط حيث ينحدر مجرى الجدول فجأة.',
        'meaningHeide': 'بايهون : اسم الجدول، وهو أحد روافد نهر وارش. ولا يزال أصل الكلمة بحاجة إلى تأكيد.',
        'meaningMaasmechelen': 'أوفيفا : قرية تابعة لبلدية ويم، قريبة من الشلال.',
        'overviewTitle': 'المناظر والطبيعة',
        'overview': 'يجمع الوادي بين الماء الجاري والصخور المغطاة بالطحالب والغابة المنعشة. ويتغير تدفق الماء كثيراً حسب الأمطار.',
        'accessTitle': 'الدخول : مجاني أم مدفوع ؟',
        'access': '🟢 المشي إلى الشلال مجاني. أما المأكولات والأنشطة المجاورة فمدفوعة.',
        'historyTitle': 'تاريخ المكان',
        'history': 'شكّل الجدول هذا الوادي مع مرور الزمن. وتذكّر طاحونة بايهون، التي أصبحت استراحة للمتنزهين، بصلة الوادي بالماء.',
        'didYouKnowTitle': 'هل تعلم ؟',
        'didYouKnow': '💧 يبلغ ارتفاعه نحو 9 أمتار، وكثيراً ما يوصف بأنه ثاني أعلى شلال في بلجيكا بعد شلال كو.',
        'photoTipTitle': 'نصيحة للتصوير',
        'photoTip': '📸 يبدو الشلال أجمل بعد المطر. استخدم تعريضاً طويلاً مع دعامة ثابتة وابقَ على المسار !',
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
        'routes': '• من طاحونة بايهون : طريق قصير إلى الشلال.\n\n• حلقة طويلة : نحو 9 كم تشمل الطاحونة والشلال.\n\n• قصر راينهاردشتاين : يمكن بلوغه عبر مسار أطول.',
        'practicalTitle': 'نصائح عملية قبل الزيارة',
        'hoursTitle': 'المواعيد والدخول',
        'hours': 'موقع طبيعي بلا شباك تذاكر. زوروه نهاراً وتحققوا من إغلاق المسارات.',
        'locationTitle': 'نقطة الانطلاق',
        'location': 'طاحونة بايهون\nطريق بايهون\n4950 أوفيفا (ويم)، بلجيكا',
        'photoFallback': 'أضف صورة للشلال إلى مجلد الصور في المشروع',
        'similar': [
          {'flag': '🇩🇪', 'name': 'شلالات تريبرغ – ألمانيا', 'look': 'غابة وماء جارٍ', 'description': 'سلسلة شلالات وسط الغابة السوداء.'},
          {'flag': '🇫🇷', 'name': 'شلال نيديك – فرنسا', 'look': 'وادٍ مشجر', 'description': 'شلال تحيط به الغابة والصخور في جبال الفوج.'},
          {'flag': '🇬🇧', 'name': 'شلال بيستيل رايادر – المملكة المتحدة', 'look': 'شلال مرتفع', 'description': 'شلال عالٍ في طبيعة خضراء في ويلز.'},
        ],
        'tips': [
          '🥾 ارتدِ حذاءً مقاوماً للماء وغير قابل للانزلاق.',
          '⚠️ لا تتسلق صخور الشلال.',
          '🌿 التزم بالمسارات واحترم الطبيعة.',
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
        'weatherText': 'Consultez la météo : après de fortes pluies, les sentiers sont boueux.',
        'seasonTitle': 'Quelle saison choisir ?',
        'springTitle': '🌱 Printemps : recommandé',
        'springText': 'Bon débit fréquent et nature qui se réveille.',
        'summerTitle': '☀️ Été : agréable et frais',
        'summerText': 'Vallée ombragée, mais débit parfois faible et plus de monde.',
        'autumnTitle': '🍂 Automne : recommandé',
        'autumnText': 'Belles couleurs ; attention aux feuilles glissantes et aux périodes de chasse.',
        'winterTitle': '❄️ Hiver : selon la météo',
        'winterText': 'Paysage parfois givré ; évitez la visite en cas de verglas.',
        'bestText': 'Pour un beau débit, venez quelques jours après la pluie, en semaine si possible.',
      },
      'en': {
        'weatherTitle': 'Before setting off',
        'weatherText': 'Check the weather : paths get muddy after heavy rain.',
        'seasonTitle': 'Which season should you choose ?',
        'springTitle': '🌱 Spring : recommended',
        'springText': 'Often a good flow and nature waking up.',
        'summerTitle': '☀️ Summer : pleasant and cool',
        'summerText': 'A shaded valley, but sometimes less water and more visitors.',
        'autumnTitle': '🍂 Autumn : recommended',
        'autumnText': 'Lovely colours; watch for slippery leaves and hunting periods.',
        'winterTitle': '❄️ Winter : depends on the weather',
        'winterText': 'Sometimes frosty scenery; avoid icy conditions.',
        'bestText': 'For a good flow, visit a few days after rain, on a weekday if possible.',
      },
      'nl': {
        'weatherTitle': 'Voor vertrek',
        'weatherText': 'Bekijk het weer : na hevige regen zijn de paden modderig.',
        'seasonTitle': 'Welk seizoen kies je ?',
        'springTitle': '🌱 Lente : aanbevolen',
        'springText': 'Vaak veel water en ontwakende natuur.',
        'summerTitle': '☀️ Zomer : aangenaam en fris',
        'summerText': 'Een schaduwrijke vallei, maar soms minder water en meer bezoekers.',
        'autumnTitle': '🍂 Herfst : aanbevolen',
        'autumnText': 'Mooie kleuren; let op gladde bladeren en jachtperiodes.',
        'winterTitle': '❄️ Winter : afhankelijk van het weer',
        'winterText': 'Soms een berijpt landschap; vermijd ijzel.',
        'bestText': 'Kom voor veel water enkele dagen na regen, liefst op een weekdag.',
      },
      'de': {
        'weatherTitle': 'Vor der Abfahrt',
        'weatherText': 'Prüfen Sie das Wetter : Nach starkem Regen sind die Wege matschig.',
        'seasonTitle': 'Welche Jahreszeit ist geeignet ?',
        'springTitle': '🌱 Frühling : empfehlenswert',
        'springText': 'Oft viel Wasser und erwachende Natur.',
        'summerTitle': '☀️ Sommer : angenehm kühl',
        'summerText': 'Ein schattiges Tal, aber teils weniger Wasser und mehr Besucher.',
        'autumnTitle': '🍂 Herbst : empfehlenswert',
        'autumnText': 'Schöne Farben; Vorsicht bei rutschigem Laub und während der Jagd.',
        'winterTitle': '❄️ Winter : je nach Wetter',
        'winterText': 'Manchmal frostige Landschaft; bei Glatteis nicht besuchen.',
        'bestText': 'Für viel Wasser kommen Sie einige Tage nach Regen, möglichst werktags.',
      },
      'ar': {
        'weatherTitle': 'قبل الانطلاق',
        'weatherText': 'تحقق من الطقس : تصبح المسارات موحلة بعد الأمطار الغزيرة.',
        'seasonTitle': 'ما الفصل الأنسب ؟',
        'springTitle': '🌱 الربيع : موصى به',
        'springText': 'تدفق جيد غالباً وطبيعة تستيقظ.',
        'summerTitle': '☀️ الصيف : لطيف ومنعش',
        'summerText': 'وادٍ ظليل، لكن الماء قد يقل والزوار يكثرون.',
        'autumnTitle': '🍂 الخريف : موصى به',
        'autumnText': 'ألوان جميلة؛ انتبه للأوراق الزلقة ومواسم الصيد.',
        'winterTitle': '❄️ الشتاء : حسب الطقس',
        'winterText': 'مناظر يغطيها الصقيع أحياناً؛ تجنب الزيارة عند الجليد.',
        'bestText': 'للاستمتاع بتدفق قوي، زوروه بعد المطر بأيام، ويفضل في أيام العمل.',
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
      'assets/21.jpg',
      'assets/22.jpg',
      'assets/23.jpg',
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
                          'assets/24.jpg',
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