import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'ouverture.dart';

class PageBoisDeHal extends StatefulWidget {
  final String? languageCode;
  final Color themeColor;

  const PageBoisDeHal({
    super.key,
    this.languageCode,
    this.themeColor = const Color(0xFF4FA7A0),
  });

  @override
  State<PageBoisDeHal> createState() => _PageBoisDeHalState();
}

class _PageBoisDeHalState extends State<PageBoisDeHal> {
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
      [Colors.grey, Colors.grey, Colors.grey], // Janvier
      [Colors.grey, Colors.grey, Colors.grey], // Février
      [Colors.green, Colors.green, Colors.orange], // Mars
      [Colors.orange, Colors.red, Colors.red], // Avril
      [Colors.orange, Colors.green, Colors.green], // Mai
      [Colors.green, Colors.green, Colors.green], // Juin
      [Colors.green, Colors.green, Colors.green], // Juillet
      [Colors.green, Colors.green, Colors.green], // Août
      [Colors.green, Colors.green, Colors.green], // Septembre
      [Colors.green, Colors.orange, Colors.orange], // Octobre
      [Colors.green, Colors.grey, Colors.grey], // Novembre
      [Colors.grey, Colors.grey, Colors.grey], // Décembre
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
        'pageTitle': 'Bois de Hal – Halle, Belgique',
        'introTitle': 'La célèbre forêt bleue',
        'intro': 'Au sud de Bruxelles, le Bois de Hal se couvre chaque printemps d’un tapis de jacinthes sauvages sous les grands hêtres.',
        'notice': '⚠️ Les fleurs sont fragiles : ne quittez jamais les chemins !',
        'similarTitle': 'Des paysages comparables à l’étranger',
        'photoGalleryTitle': 'Aperçu du Bois de Hal',
        'nameMeaningTitle': 'Pourquoi le nom « Bois de Hal » ?',
        'nameMeaningIntro': 'Le nom relie la forêt à la ville voisine.',
        'meaningMechelse': 'Bois : un espace couvert d’arbres.',
        'meaningHeide': 'Hal : la ville de Halle, en Brabant flamand.',
        'meaningMaasmechelen': 'Hallerbos : nom néerlandais, qui signifie « bois de Halle ».',
        'overviewTitle': 'Paysage et nature',
        'overview': 'Environ 550 hectares de forêt, avec des hêtres, des vallons et des ruisseaux. Les anémones fleurissent avant les jacinthes.',
        'accessTitle': 'Accès : gratuit ou payant ?',
        'access': '🟢 L’accès à la forêt est gratuit, toute l’année.',
        'historyTitle': 'Histoire du site',
        'history': 'Cette forêt ancienne a été fortement exploitée pendant la Première Guerre mondiale, puis replantée.',
        'didYouKnowTitle': 'Saviez-vous ?',
        'didYouKnow': '🌸 Les jacinthes fleurissent généralement de mi-avril à début mai, selon la météo.',
        'photoTipTitle': 'Astuce photo',
        'photoTip': '📸 Venez tôt le matin pour une lumière douce. Photographiez depuis le chemin !',
        'bestMonths': 'Périodes de visite et affluence',
        'early': 'Début du mois',
        'mid': 'Milieu du mois',
        'late': 'Fin du mois',
        'legendNote': 'Estimation qualitative, pas un comptage officiel.',
        'green': '🟢 Vert : généralement plus calme',
        'orange': '🟠 Orange : fréquentation variable ou modérée',
        'red': '🔴 Rouge : forte affluence, pendant les jacinthes',
        'grey': '⚪ Gris : période généralement calme',
        'routesTitle': 'Promenades et activités',
        'routes': '• Promenades balisées à travers la forêt.\n\n• Musée forestier : Vlasmarktdreef 4.\n\n• Observation des jacinthes et des anémones au printemps.',
        'practicalTitle': 'Conseils pratiques avant la visite',
        'hoursTitle': 'Horaires et accès',
        'hours': 'Visitez en journée. En saison, la circulation et les parkings sont réglementés : consultez hallerbos.be avant de partir.',
        'locationTitle': 'Point de départ',
        'location': 'Parking 1a du Bois de Hal\nHogebermweg\n1500 Halle, Belgique',
        'photoFallback': 'Ajoutez une photo du Bois de Hal dans le dossier assets',
        'similar': [
          {'flag': '🇬🇧', 'name': 'Ashridge Estate – Royaume-Uni', 'look': 'Tapis de jacinthes', 'description': 'Des bois de hêtres fleuris au printemps.'},
          {'flag': '🇩🇪', 'name': 'Forêt bleue de Hückelhoven – Allemagne', 'look': 'Sous-bois bleu', 'description': 'Un bois connu pour ses jacinthes au printemps.'},
          {'flag': '🇫🇷', 'name': 'Forêt de Compiègne – France', 'look': 'Grande forêt', 'description': 'De vastes sous-bois où fleurissent aussi des jacinthes.'},
        ],
        'tips': [
          '🌸 Ne cueillez et ne piétinez aucune fleur.',
          '🥾 Portez des chaussures adaptées à la boue.',
          '🚆 En saison, privilégiez le train et vérifiez les navettes.',
          '🐕 Tenez votre chien en laisse.',
          '🗑️ Repartez avec vos déchets.',
        ],
      },
      'en': {
        'pageTitle': 'Hallerbos – Halle, Belgium',
        'introTitle': 'The famous Blue Forest',
        'intro': 'South of Brussels, every spring the Hallerbos is carpeted with wild bluebells beneath tall beeches.',
        'notice': '⚠️ The flowers are fragile : never leave the paths !',
        'similarTitle': 'Similar landscapes abroad',
        'photoGalleryTitle': 'Hallerbos photos',
        'nameMeaningTitle': 'Why the name “Hallerbos” ?',
        'nameMeaningIntro': 'The name links the forest to the neighbouring town.',
        'meaningMechelse': 'Bos : the Dutch word for a wood or forest.',
        'meaningHeide': 'Halle : a town in Flemish Brabant.',
        'meaningMaasmechelen': 'Hallerbos : it means “the wood of Halle”.',
        'overviewTitle': 'Landscape and nature',
        'overview': 'About 550 hectares of forest with beeches, valleys and streams. Wood anemones bloom before the bluebells.',
        'accessTitle': 'Admission : free or paid ?',
        'access': '🟢 Access to the forest is free all year.',
        'historyTitle': 'History of the site',
        'history': 'This ancient forest was heavily felled during the First World War and later replanted.',
        'didYouKnowTitle': 'Did you know ?',
        'didYouKnow': '🌸 Bluebells usually bloom from mid-April to early May, depending on the weather.',
        'photoTipTitle': 'Photo tip',
        'photoTip': '📸 Come early for soft light. Take your pictures from the path !',
        'bestMonths': 'Visiting periods and crowds',
        'early': 'Early month',
        'mid': 'Mid-month',
        'late': 'Late month',
        'legendNote': 'A qualitative estimate, not an official count.',
        'green': '🟢 Green : usually quieter',
        'orange': '🟠 Orange : variable or moderate crowds',
        'red': '🔴 Red : very busy, during bluebell season',
        'grey': '⚪ Grey : generally quiet',
        'routesTitle': 'Walks and activities',
        'routes': '• Waymarked walks through the forest.\n\n• Forest museum : Vlasmarktdreef 4.\n\n• Spotting bluebells and anemones in spring.',
        'practicalTitle': 'Practical tips before your visit',
        'hoursTitle': 'Hours and access',
        'hours': 'Visit in daylight. In season, traffic and parking are restricted : check hallerbos.be before leaving.',
        'locationTitle': 'Starting point',
        'location': 'Hallerbos car park 1a\nHogebermweg\n1500 Halle, Belgium',
        'photoFallback': 'Add a photo of the Hallerbos to the assets folder',
        'similar': [
          {'flag': '🇬🇧', 'name': 'Ashridge Estate – United Kingdom', 'look': 'Bluebell carpets', 'description': 'Beech woods in bloom in spring.'},
          {'flag': '🇩🇪', 'name': 'Hückelhoven Blue Forest – Germany', 'look': 'Blue woodland floor', 'description': 'A wood known for its spring bluebells.'},
          {'flag': '🇫🇷', 'name': 'Compiègne Forest – France', 'look': 'Large forest', 'description': 'Wide woodlands where bluebells also bloom.'},
        ],
        'tips': [
          '🌸 Do not pick or trample any flowers.',
          '🥾 Wear shoes suited to mud.',
          '🚆 In season, take the train and check for shuttles.',
          '🐕 Keep your dog on a lead.',
          '🗑️ Take your litter home.',
        ],
      },
      'nl': {
        'pageTitle': 'Hallerbos – Halle, België',
        'introTitle': 'Het beroemde blauwe bos',
        'intro': 'Ten zuiden van Brussel kleurt het Hallerbos elk voorjaar vol wilde hyacinten onder hoge beuken.',
        'notice': '⚠️ De bloemen zijn kwetsbaar : verlaat nooit de paden !',
        'similarTitle': 'Vergelijkbare landschappen in het buitenland',
        'photoGalleryTitle': 'Foto’s van het Hallerbos',
        'nameMeaningTitle': 'Waarom de naam “Hallerbos” ?',
        'nameMeaningIntro': 'De naam verbindt het bos met de nabije stad.',
        'meaningMechelse': 'Bos : een gebied begroeid met bomen.',
        'meaningHeide': 'Halle : een stad in Vlaams-Brabant.',
        'meaningMaasmechelen': 'Hallerbos : het betekent “het bos van Halle”.',
        'overviewTitle': 'Landschap en natuur',
        'overview': 'Ongeveer 550 hectare bos met beuken, valleien en beekjes. Bosanemonen bloeien vóór de hyacinten.',
        'accessTitle': 'Toegang : gratis of betalend ?',
        'access': '🟢 De toegang tot het bos is het hele jaar gratis.',
        'historyTitle': 'Geschiedenis van de plek',
        'history': 'Dit oude bos werd tijdens de Eerste Wereldoorlog zwaar gekapt en later heraangeplant.',
        'didYouKnowTitle': 'Wist je dat ?',
        'didYouKnow': '🌸 De hyacinten bloeien meestal van half april tot begin mei, afhankelijk van het weer.',
        'photoTipTitle': 'Fototip',
        'photoTip': '📸 Kom vroeg voor zacht licht. Fotografeer vanaf het pad !',
        'bestMonths': 'Bezoekperiodes en drukte',
        'early': 'Begin van de maand',
        'mid': 'Midden van de maand',
        'late': 'Einde van de maand',
        'legendNote': 'Een kwalitatieve schatting, geen officiële telling.',
        'green': '🟢 Groen : meestal rustiger',
        'orange': '🟠 Oranje : wisselende of matige drukte',
        'red': '🔴 Rood : erg druk, tijdens de hyacintenbloei',
        'grey': '⚪ Grijs : over het algemeen rustig',
        'routesTitle': 'Wandelingen en activiteiten',
        'routes': '• Bewegwijzerde wandelingen door het bos.\n\n• Bosmuseum : Vlasmarktdreef 4.\n\n• Hyacinten en anemonen bekijken in de lente.',
        'practicalTitle': 'Praktische tips voor je bezoek',
        'hoursTitle': 'Openingstijden en toegang',
        'hours': 'Kom overdag. In het seizoen gelden verkeers- en parkeerregels : raadpleeg hallerbos.be voor vertrek.',
        'locationTitle': 'Vertrekpunt',
        'location': 'Parking 1a Hallerbos\nHogebermweg\n1500 Halle, België',
        'photoFallback': 'Voeg een foto van het Hallerbos toe aan de map assets',
        'similar': [
          {'flag': '🇬🇧', 'name': 'Ashridge Estate – Verenigd Koninkrijk', 'look': 'Hyacintentapijt', 'description': 'Beukenbossen in bloei in de lente.'},
          {'flag': '🇩🇪', 'name': 'Blauwe bos van Hückelhoven – Duitsland', 'look': 'Blauwe bosbodem', 'description': 'Een bos bekend om zijn voorjaarshyacinten.'},
          {'flag': '🇫🇷', 'name': 'Woud van Compiègne – Frankrijk', 'look': 'Groot woud', 'description': 'Uitgestrekte bossen waar ook hyacinten bloeien.'},
        ],
        'tips': [
          '🌸 Pluk of vertrappel geen bloemen.',
          '🥾 Draag schoenen die tegen modder kunnen.',
          '🚆 Neem in het seizoen de trein en controleer de pendelbussen.',
          '🐕 Houd je hond aan de lijn.',
          '🗑️ Neem je afval mee.',
        ],
      },
      'de': {
        'pageTitle': 'Hallerbos – Halle, Belgien',
        'introTitle': 'Der berühmte blaue Wald',
        'intro': 'Südlich von Brüssel bedecken jedes Frühjahr wilde Hasenglöckchen den Boden unter hohen Buchen.',
        'notice': '⚠️ Die Blumen sind empfindlich : Verlassen Sie nie die Wege !',
        'similarTitle': 'Ähnliche Landschaften im Ausland',
        'photoGalleryTitle': 'Fotos vom Hallerbos',
        'nameMeaningTitle': 'Warum der Name „Hallerbos“ ?',
        'nameMeaningIntro': 'Der Name verbindet den Wald mit der Nachbarstadt.',
        'meaningMechelse': 'Bos : niederländisch für Wald.',
        'meaningHeide': 'Halle : eine Stadt in Flämisch-Brabant.',
        'meaningMaasmechelen': 'Hallerbos : Es bedeutet „Wald von Halle“.',
        'overviewTitle': 'Landschaft und Natur',
        'overview': 'Etwa 550 Hektar Wald mit Buchen, Tälern und Bächen. Buschwindröschen blühen vor den Hasenglöckchen.',
        'accessTitle': 'Zugang : kostenlos oder kostenpflichtig ?',
        'access': '🟢 Der Zugang zum Wald ist ganzjährig kostenlos.',
        'historyTitle': 'Geschichte des Ortes',
        'history': 'Dieser alte Wald wurde im Ersten Weltkrieg stark abgeholzt und später neu bepflanzt.',
        'didYouKnowTitle': 'Schon gewusst ?',
        'didYouKnow': '🌸 Die Blüte dauert meist von Mitte April bis Anfang Mai, je nach Wetter.',
        'photoTipTitle': 'Fototipp',
        'photoTip': '📸 Kommen Sie früh für sanftes Licht. Fotografieren Sie vom Weg aus !',
        'bestMonths': 'Besuchszeiten und Andrang',
        'early': 'Anfang des Monats',
        'mid': 'Mitte des Monats',
        'late': 'Ende des Monats',
        'legendNote': 'Eine qualitative Schätzung, keine offizielle Zählung.',
        'green': '🟢 Grün : meist ruhiger',
        'orange': '🟠 Orange : wechselnder oder mäßiger Andrang',
        'red': '🔴 Rot : sehr voll während der Blüte',
        'grey': '⚪ Grau : im Allgemeinen ruhig',
        'routesTitle': 'Spaziergänge und Aktivitäten',
        'routes': '• Markierte Wege durch den Wald.\n\n• Waldmuseum : Vlasmarktdreef 4.\n\n• Hasenglöckchen und Buschwindröschen im Frühling.',
        'practicalTitle': 'Praktische Tipps vor dem Besuch',
        'hoursTitle': 'Zeiten und Zugang',
        'hours': 'Kommen Sie bei Tageslicht. In der Saison gelten Verkehrs- und Parkregeln : Prüfen Sie vorher hallerbos.be.',
        'locationTitle': 'Startpunkt',
        'location': 'Parkplatz 1a Hallerbos\nHogebermweg\n1500 Halle, Belgien',
        'photoFallback': 'Fügen Sie dem Ordner assets ein Foto des Hallerbos hinzu',
        'similar': [
          {'flag': '🇬🇧', 'name': 'Ashridge Estate – Vereinigtes Königreich', 'look': 'Blütenteppiche', 'description': 'Blühende Buchenwälder im Frühling.'},
          {'flag': '🇩🇪', 'name': 'Blauer Wald in Hückelhoven – Deutschland', 'look': 'Blauer Waldboden', 'description': 'Ein Wald, bekannt für seine Frühlingsblüte.'},
          {'flag': '🇫🇷', 'name': 'Wald von Compiègne – Frankreich', 'look': 'Großer Wald', 'description': 'Weite Wälder, in denen auch Hasenglöckchen blühen.'},
        ],
        'tips': [
          '🌸 Pflücken und zertreten Sie keine Blumen.',
          '🥾 Tragen Sie matschtaugliche Schuhe.',
          '🚆 Nehmen Sie in der Saison den Zug und prüfen Sie die Shuttles.',
          '🐕 Führen Sie Ihren Hund an der Leine.',
          '🗑️ Nehmen Sie Ihren Abfall mit.',
        ],
      },
      'ar': {
        'pageTitle': 'غابة هال – هاله، بلجيكا',
        'introTitle': 'الغابة الزرقاء الشهيرة',
        'intro': 'جنوب بروكسل، تكتسي غابة هال كل ربيع ببساط من الياقوتية البرية تحت أشجار الزان العالية.',
        'notice': '⚠️ الأزهار هشة : لا تغادروا المسارات أبداً !',
        'similarTitle': 'مناظر مشابهة في الخارج',
        'photoGalleryTitle': 'صور غابة هال',
        'nameMeaningTitle': 'لماذا اسم «غابة هال» ؟',
        'nameMeaningIntro': 'يربط الاسم الغابة بالمدينة المجاورة.',
        'meaningMechelse': 'الغابة : مساحة تغطيها الأشجار.',
        'meaningHeide': 'هال : مدينة في برابانت الفلامانية.',
        'meaningMaasmechelen': 'هالربوس : الاسم الهولندي، ومعناه «غابة هال».',
        'overviewTitle': 'المناظر والطبيعة',
        'overview': 'نحو 550 هكتاراً من الغابة، بأشجار الزان والأودية والجداول. وتزهر شقائق الغابة قبل الياقوتية.',
        'accessTitle': 'الدخول : مجاني أم مدفوع ؟',
        'access': '🟢 دخول الغابة مجاني طوال السنة.',
        'historyTitle': 'تاريخ المكان',
        'history': 'قُطعت أشجار كثيرة من هذه الغابة القديمة خلال الحرب العالمية الأولى، ثم أعيد تشجيرها.',
        'didYouKnowTitle': 'هل تعلم ؟',
        'didYouKnow': '🌸 تزهر الياقوتية عادةً من منتصف أبريل إلى أوائل مايو، حسب الطقس.',
        'photoTipTitle': 'نصيحة للتصوير',
        'photoTip': '📸 تعال باكراً للاستفادة من الضوء الناعم. التقط الصور من المسار !',
        'bestMonths': 'فترات الزيارة والازدحام',
        'early': 'بداية الشهر',
        'mid': 'منتصف الشهر',
        'late': 'نهاية الشهر',
        'legendNote': 'تقدير تقريبي وليس إحصاءً رسمياً.',
        'green': '🟢 أخضر : أكثر هدوءاً عادةً',
        'orange': '🟠 برتقالي : ازدحام متغير أو متوسط',
        'red': '🔴 أحمر : ازدحام شديد في موسم الإزهار',
        'grey': '⚪ رمادي : هادئ عموماً',
        'routesTitle': 'المسارات والأنشطة',
        'routes': '• مسارات مشي محددة عبر الغابة.\n\n• متحف الغابة : شارع فلاسماركت، رقم 4.\n\n• مشاهدة الياقوتية وشقائق الغابة في الربيع.',
        'practicalTitle': 'نصائح عملية قبل الزيارة',
        'hoursTitle': 'المواعيد والدخول',
        'hours': 'زوروها نهاراً. في الموسم تخضع حركة السير والمواقف لقيود : راجعوا الموقع الرسمي للغابة قبل الانطلاق.',
        'locationTitle': 'نقطة الانطلاق',
        'location': 'موقف غابة هال 1\nشارع هوغه بيرم\n1500 هاله، بلجيكا',
        'photoFallback': 'أضف صورة لغابة هال إلى مجلد الصور في المشروع',
        'similar': [
          {'flag': '🇬🇧', 'name': 'أملاك آشريدج – المملكة المتحدة', 'look': 'بساط من الأزهار', 'description': 'غابات زان مزهرة في الربيع.'},
          {'flag': '🇩🇪', 'name': 'الغابة الزرقاء في هوكلهوفن – ألمانيا', 'look': 'أرضية غابة زرقاء', 'description': 'غابة معروفة بأزهارها الربيعية.'},
          {'flag': '🇫🇷', 'name': 'غابة كومبيين – فرنسا', 'look': 'غابة كبيرة', 'description': 'مساحات واسعة تزهر فيها الياقوتية أيضاً.'},
        ],
        'tips': [
          '🌸 لا تقطف الأزهار ولا تدسها.',
          '🥾 ارتدِ حذاء مناسباً للوحل.',
          '🚆 في الموسم، استخدم القطار وتحقق من حافلات النقل.',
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
        'weatherText': 'Consultez la météo et l’état de la floraison.',
        'seasonTitle': 'Quelle saison choisir ?',
        'springTitle': '🌱 Printemps : la meilleure saison',
        'springText': 'Jacinthes spectaculaires ; venez en semaine.',
        'summerTitle': '☀️ Été : calme et ombragé',
        'summerText': 'Une promenade fraîche sous les hêtres.',
        'autumnTitle': '🍂 Automne : recommandé',
        'autumnText': 'Belles couleurs et champignons à observer.',
        'winterTitle': '❄️ Hiver : selon la météo',
        'winterText': 'Ambiance paisible, chemins parfois boueux.',
        'bestText': 'Pour les jacinthes, visez la seconde moitié d’avril, un matin de semaine.',
      },
      'en': {
        'weatherTitle': 'Before setting off',
        'weatherText': 'Check the weather and the state of the bloom.',
        'seasonTitle': 'Which season should you choose ?',
        'springTitle': '🌱 Spring : the best season',
        'springText': 'Spectacular bluebells; come on a weekday.',
        'summerTitle': '☀️ Summer : quiet and shady',
        'summerText': 'A cool walk under the beeches.',
        'autumnTitle': '🍂 Autumn : recommended',
        'autumnText': 'Lovely colours and mushrooms to spot.',
        'winterTitle': '❄️ Winter : depends on the weather',
        'winterText': 'Peaceful, with sometimes muddy paths.',
        'bestText': 'For bluebells, aim for a weekday morning in the second half of April.',
      },
      'nl': {
        'weatherTitle': 'Voor vertrek',
        'weatherText': 'Bekijk het weer en de stand van de bloei.',
        'seasonTitle': 'Welk seizoen kies je ?',
        'springTitle': '🌱 Lente : het beste seizoen',
        'springText': 'Prachtige hyacinten; kom op een weekdag.',
        'summerTitle': '☀️ Zomer : rustig en schaduwrijk',
        'summerText': 'Een frisse wandeling onder de beuken.',
        'autumnTitle': '🍂 Herfst : aanbevolen',
        'autumnText': 'Mooie kleuren en paddenstoelen.',
        'winterTitle': '❄️ Winter : afhankelijk van het weer',
        'winterText': 'Vredig, met soms modderige paden.',
        'bestText': 'Kom voor de hyacinten op een weekochtend in de tweede helft van april.',
      },
      'de': {
        'weatherTitle': 'Vor der Abfahrt',
        'weatherText': 'Prüfen Sie das Wetter und den Stand der Blüte.',
        'seasonTitle': 'Welche Jahreszeit ist geeignet ?',
        'springTitle': '🌱 Frühling : die beste Zeit',
        'springText': 'Herrliche Blüte; kommen Sie werktags.',
        'summerTitle': '☀️ Sommer : ruhig und schattig',
        'summerText': 'Ein kühler Spaziergang unter Buchen.',
        'autumnTitle': '🍂 Herbst : empfehlenswert',
        'autumnText': 'Schöne Farben und Pilze.',
        'winterTitle': '❄️ Winter : je nach Wetter',
        'winterText': 'Friedlich, teils matschige Wege.',
        'bestText': 'Für die Blüte kommen Sie in der zweiten Aprilhälfte an einem Werktagmorgen.',
      },
      'ar': {
        'weatherTitle': 'قبل الانطلاق',
        'weatherText': 'تحقق من الطقس ومن حالة الإزهار.',
        'seasonTitle': 'ما الفصل الأنسب ؟',
        'springTitle': '🌱 الربيع : أفضل فصل',
        'springText': 'أزهار رائعة؛ تعال في أيام العمل.',
        'summerTitle': '☀️ الصيف : هادئ وظليل',
        'summerText': 'نزهة منعشة تحت أشجار الزان.',
        'autumnTitle': '🍂 الخريف : موصى به',
        'autumnText': 'ألوان جميلة وفطر يمكن مشاهدته.',
        'winterTitle': '❄️ الشتاء : حسب الطقس',
        'winterText': 'هدوء، مع مسارات موحلة أحياناً.',
        'bestText': 'لمشاهدة الأزهار، تعال صباح يوم عمل في النصف الثاني من أبريل.',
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
      'assets/31.webp',
      'assets/33.webp',
      'assets/35.jpg',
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
                          'assets/34.webp',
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