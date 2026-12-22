import 'package:flutter/material.dart';
import 'ouverture.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PageSaharaDeLommel extends StatefulWidget {
  final String? languageCode;
  final Color themeColor;

  const PageSaharaDeLommel({
    super.key,
    this.languageCode,
    this.themeColor = const Color(0xFFD9A441),
  });

  @override
  State<PageSaharaDeLommel> createState() => _PageSaharaDeLommelState();
}

class _PageSaharaDeLommelState extends State<PageSaharaDeLommel> {
  late Color _currentColor;
  late String _currentLanguageCode;
  String? _lastObservedGlobalLanguage;

  String _normalizeLanguageCode(String? code) {
    switch (code) {
      case 'ar':
        return 'ar';
      case 'en':
        return 'en';
      case 'nl':
        return 'nl';
      case 'de':
        return 'de';
      case 'fr':
      default:
        return 'fr';
    }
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

  /// Recharge la dernière langue choisie sur cet appareil.
  Future<void> _loadSavedLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedLanguage = prefs.getString('app_language');
      if (!mounted || savedLanguage == null) return;

      final normalizedLanguage = _normalizeLanguageCode(savedLanguage);
      setState(() {
        _currentLanguageCode = normalizedLanguage;
        _lastObservedGlobalLanguage = normalizedLanguage;
      });
      langueActuelle.value = normalizedLanguage;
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
    const langues = ['fr', 'en', 'nl', 'de', 'ar'];

    final indexActuel = langues.indexOf(_currentLanguageCode);
    final nouvelleLangue =
    langues[(indexActuel + 1) % langues.length];

    setState(() {
      _currentLanguageCode = nouvelleLangue;
      _lastObservedGlobalLanguage = nouvelleLangue;
    });

    langueActuelle.value = nouvelleLangue;

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('app_language', nouvelleLangue);
    } catch (e) {
      debugPrint('Erreur lors de la sauvegarde de la langue : $e');
    }
  }

  /// Fréquentation réaliste du Sahara de Lommel (Limbourg, Belgique)
  List<Map<String, dynamic>> _generateDynamicMonths(String lang) {
    final List<Map<String, Color>> baseSeasonData = [
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},       // Janvier
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},       // Février
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.green},     // Mars
      {'top': Colors.green, 'mid': Colors.green, 'bot': Colors.orange},   // Avril
      {'top': Colors.green, 'mid': Colors.orange, 'bot': Colors.orange},  // Mai
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.red},    // Juin
      {'top': Colors.orange, 'mid': Colors.red, 'bot': Colors.red},       // Juillet
      {'top': Colors.red, 'mid': Colors.red, 'bot': Colors.red},          // Août
      {'top': Colors.orange, 'mid': Colors.orange, 'bot': Colors.grey},   // Septembre
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.orange},     // Octobre
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},       // Novembre
      {'top': Colors.grey, 'mid': Colors.grey, 'bot': Colors.grey},       // Décembre
    ];

    final List<String> monthNamesAr = [
      'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
      'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'
    ];

    final List<String> monthNamesEn = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];

    final List<String> monthNamesFr = [
      'Janvier', 'Février', 'Mars', 'Avril', 'Mai', 'Juin',
      'Juillet', 'Août', 'Septembre', 'Octobre', 'Novembre', 'Décembre'
    ];
    final List<String> monthNamesNl = [
      'Januari', 'Februari', 'Maart', 'April', 'Mei', 'Juni',
      'Juli', 'Augustus', 'September', 'Oktober', 'November', 'December'
    ];
    final List<String> monthNamesDe = [
      'Januar', 'Februar', 'März', 'April', 'Mai', 'Juni',
      'Juli', 'August', 'September', 'Oktober', 'November', 'Dezember'
    ];

    List<String> currentNames = monthNamesFr;
    if (lang == 'ar') {
      currentNames = monthNamesAr;
    } else if (lang == 'en') {
      currentNames = monthNamesEn;
    } else if (lang == 'nl') {
      currentNames = monthNamesNl;
    } else if (lang == 'de') {
      currentNames = monthNamesDe;
    }

    return List.generate(12, (index) {
      return {
        'nom': currentNames[index],
        'top': baseSeasonData[index]['top']!,
        'mid': baseSeasonData[index]['mid']!,
        'bot': baseSeasonData[index]['bot']!,
      };
    });
  }

  Map<String, dynamic> _getLocalizedSaharaData() {
    if (_currentLanguageCode == 'ar') {
      return {
        'pageTitle': 'صحراء لوميل : واحة الرمال',
        'introTitle': 'صحراء لوميل : "صحراء" ليمبورغ في قلب بلجيكا',
        'introText':
        'تُعد صحراء لوميل مساحة رملية واسعة تحيط بها أشجار الصنوبر والبحيرة الهادئة في مقاطعة ليمبورغ، وتمنح الزوار إحساساً فورياً بالمناظر الصحراوية وسط الطبيعة البلجيكية.',
        'bestMonthsTitle': 'مستويات الازدحام والفترات المثالية للزيارة',
        'periodStart': 'أول الشهر',
        'periodMid': 'منتصف الشهر',
        'periodEnd': 'آخر الشهر',
        'months': _generateDynamicMonths('ar'),
        'legendeNote': 'هذا تقدير عام وليس إحصاءات رسمية؛ وقد تختلف الازدحامات حسب الطقس والعطلات ونهاية الأسبوع.',
        'legendeVert': '🟢 أخضر : فترة غالباً هادئة ومناسبة للزيارة',
        'legendeOrange': '🟠 برتقالي : ازدحام محتمل، خاصة في الأيام المشمسة',
        'legendeRouge': '🔴 أحمر : فترات يُحتمل أن تكون الأكثر ازدحاماً',
        'legendeGris': '⚪ رمادي : هدوء متوقع، مع طقس أبرد غالباً',
        'hauteSaisonTitle': 'مواعيد الزيارة في الموسم المرتفع (أبريل - سبتمبر)',
        'hauteSaisonContent': '''
• المسارات الرملية والغابة : 
مفتوحة يومياً طوال اليوم (يُنصح بالوصول صباحاً أو قبيل الغروب).

• برج المراقبة الخشبي : 
متاح للزوار خلال ساعات النهار (قد يُغلق مؤقتاً عند العواصف).

• مسارات المشي والدراجات : 
مفتوحة يومياً مع إشارات واضحة حول البحيرة.''',
        'basseSaisonTitle': 'مواعيد الزيارة في الموسم المنخفض (أكتوبر - مارس)',
        'basseSaisonContent': '''
• المسارات الرملية والغابة : 
مفتوحة يومياً طوال اليوم مع مراعاة قصر ساعات النهار.

• البحيرة والمحيط : 
هادئة جداً ومناسبة للتصوير الهادئ والمشي الطويل.''',
        'seasonsTitle': 'الفصول : متى يُنصح بالزيارة ومتى يُفضّل تجنّبها ؟',
        'springTitle': '🌱 الربيع | مارس – مايو',
        'springText': 'موصى به : أجواء ألطف ومسارات أكثر هدوءاً غالباً، مع طبيعة تستعيد خضرتها.\nيُفضّل تجنّب : الأيام الممطرة إذا كنت لا تحب المشي على الرمال والمسارات الرطبة.',
        'summerTitle': '☀️ الصيف | يونيو – أغسطس',
        'summerText': 'موصى به : أفضل خيار للأيام الطويلة والاستمتاع بالبحيرة والكثبان.\nيُفضّل تجنّب : عطلات نهاية الأسبوع المشمسة وفترات العطلات إذا كنت تبحث عن الهدوء؛ فهذه غالباً أكثر الفترات ازدحاماً.',
        'autumnTitle': '🍂 الخريف | سبتمبر – نوفمبر',
        'autumnText': 'موصى به : سبتمبر وأيام أكتوبر الجافة لمن يريد زيارة أكثر هدوءاً وألواناً جميلة.\nيُفضّل تجنّب : الأيام شديدة الرياح أو الممطرة، خصوصاً إذا كنت تخطط للصعود إلى برج المراقبة.',
        'winterTitle': '❄️ الشتاء | ديسمبر – فبراير',
        'winterText': 'موصى به : لمحبي الهدوء والمناظر المفتوحة؛ يكون عدد الزوار عادة أقل.\nيُفضّل تجنّب : الأيام شديدة البرودة أو العاصفة، عندما تكون الإضاءة والراحة أقل ملاءمة.',
        'histoireLabel': 'القصة والتاريخ المفصل',
        'saviezVousLabel': 'هل كنت تعلم ؟',
        'photoAstuceLabel': '📸 نصيحة لأفضل صورة :',
        'galleryTitle': 'معاينة صور المكان',
        'practicalTipsTitle': 'نصائح عملية قبل الزيارة',
        'practicalTips': [
          '👟 ارتدِ أحذية مريحة للمشي على الرمال والمسارات الطبيعية.',
          '🌬️ تحقق من الطقس والرياح قبل الصعود إلى برج المراقبة.',
          '💧 أحضر الماء، خاصة في الأيام الحارة.',
          '🌿 ابقَ على المسارات المحددة واحترم الطبيعة والحياة البرية.',
          '🅿️ تحقق من إمكانية الوصول إلى البرج ومواقف السيارات قبل الانطلاق.',
        ],
        'avertissementMeteo':
        'قبل الانطلاق، ألقِ نظرة على توقعات الطقس والرياح لتستمتع بزيارتك براحة واطمئنان.',
        'quartiers': [
          {
            'nomQuartier': 'أبرز نقاط صحراء لوميل',
            'lieux': [
              {
                'titre': 'Sahara Lommel',
                'titreAffichage': 'الكثبان الرملية الكبرى',
                'image': 'assets/2.webp',
                'typeAcces': 'مجاني',
                'histoire':
                'تشكّلت هذه الكثبان نتيجة النشاط البشري وإزالة الغابات قديماً ثم الرياح، لتصبح اليوم ملاذاً طبيعياً فريداً يجمع بين الرمال الذهبية وأشجار الصنوبر.',
                'saviezVous':
                'رغم اسمها "الصحراء"، فهي محاطة بغابات صنوبرية كثيفة وبحيرة صافية.',
                'photoAstuce':
                'التقط الصورة عند الغروب لإبراز التباين بين الرمال الذهبية وظلال الأشجار.'
              },
              {
                'titre': 'Uitkijktoren Sahara Lommel',
                'titreAffichage': 'برج المراقبة البانورامي',
                'image': 'assets/3.jpg',
                'typeAcces': 'مجاني',
                'histoire':
                'يرتفع البرج الخشبي فوق المنطقة ليمنح رؤية شاملة على البحيرة، الكثبان، والغابات المحيطة بمدينة لوميل.',
                'saviezVous':
                'من الأعلى يمكنك رؤية حدود المسار الدائري الكامل حول البحيرة بوضوح.',
                'photoAstuce':
                'استخدم عدسة واسعة من الطابق العلوي لدمج البحيرة مع خط الأفق.'
              }
            ]
          }
        ]
      };
    } else if (_currentLanguageCode == 'en') {
      return {
        'pageTitle': 'Sahara of Lommel : Sandy Oasis',
        'introTitle': 'Sahara of Lommel : Limburg’s Desert Escape',
        'introText':
        'Surrounded by pine woods and a calm lake in Limburg, the Sahara of Lommel delivers a striking desert-like atmosphere right in northern Belgium.',
        'bestMonthsTitle': 'Crowd Levels & Best Times to Visit',
        'periodStart': 'Early Month',
        'periodMid': 'Mid Month',
        'periodEnd': 'Late Month',
        'months': _generateDynamicMonths('en'),
        'legendeNote': 'These are general estimates, not official visitor statistics. Crowds vary with weather, weekends and school holidays.',
        'legendeVert': '🟢 Green : usually quieter and suitable for a visit',
        'legendeOrange': '🟠 Orange : possible moderate crowds, especially on sunny days',
        'legendeRouge': '🔴 Red : periods that are more likely to be busy',
        'legendeGris': '⚪ Grey : generally quieter, often with cooler weather',
        'hauteSaisonTitle': 'High Season Visiting Hours (April – September)',
        'hauteSaisonContent': '''
• Sand dunes & forest trails : 
Open daily all day (best light early morning or golden hour).

• Wooden watchtower : 
Accessible during daylight (may close in high winds).

• Walking & cycling loops : 
Open year-round around the lake.''',
        'basseSaisonTitle': 'Low Season Visiting Hours (October – March)',
        'basseSaisonContent': '''
• Sand dunes & forest trails : 
Open daily with shorter daylight windows.

• Lake perimeter : 
Very peaceful for photography and brisk walks.''',
        'seasonsTitle': 'Seasons : when to visit and when to avoid',
        'springTitle': '🌱 Spring | March – May',
        'springText': 'Recommended : milder days, fresh greenery and often quieter paths.\nAvoid if possible : rainy days if you dislike damp sand and muddy trails.',
        'summerTitle': '☀️ Summer | June – August',
        'summerText': 'Recommended : long daylight hours for enjoying the lake and dunes.\nAvoid if you prefer quiet : sunny weekends and school-holiday periods, which are generally the busiest.',
        'autumnTitle': '🍂 Autumn | September – November',
        'autumnText': 'Recommended : September and dry days in October for a calmer visit and seasonal colours.\nAvoid if possible : very windy or rainy days, especially if you plan to climb the observation tower.',
        'winterTitle': '❄️ Winter | December – February',
        'winterText': 'Recommended : for peaceful walks and open views; visitor numbers are usually lower.\nAvoid if possible : stormy or very cold days, when daylight and comfort are limited.',
        'histoireLabel': 'Detailed History & Story',
        'saviezVousLabel': 'Did you know ?',
        'photoAstuceLabel': '📸 Best Photo Tip :',
        'galleryTitle': 'Photo preview of the site',
        'practicalTipsTitle': 'Practical tips before your visit',
        'practicalTips': [
          '👟 Wear comfortable shoes for walking on sand and nature trails.',
          '🌬️ Check the weather and wind conditions before climbing the observation tower.',
          '💧 Bring water, especially on warm days.',
          '🌿 Stay on marked paths and respect nature and wildlife.',
          '🅿️ Check tower access and parking availability before setting off.',
        ],
        'avertissementMeteo':
        'Before setting off, take a moment to check the weather and wind forecast so you can enjoy your visit comfortably.',
        'quartiers': [
          {
            'nomQuartier': 'Key Spots at Sahara of Lommel',
            'lieux': [
              {
                'titre': 'Sahara Lommel',
                'titreAffichage': 'The Main Dunes & Lake',
                'image': 'assets/2.webp',
                'typeAcces': 'Free',
                'histoire':
                'Shaped over time by historical land use and wind, this sandy basin now anchors a popular nature reserve framed by evergreens and water.',
                'saviezVous':
                'A marked loop lets you combine soft sand stretches with shaded forest paths.',
                'photoAstuce':
                'Shoot low across the sand ripples toward the pine treeline at sunset.'
              },
              {
                'titre': 'Uitkijktoren Sahara Lommel',
                'titreAffichage': 'Panoramic Watchtower',
                'image': 'assets/3.jpg',
                'typeAcces': 'Free',
                'histoire':
                'The timber tower rises above the reserve, offering an elevated view over the central pond and surrounding Kempen landscapes.',
                'saviezVous':
                'Clear days reveal strong color contrast between pale sand and deep green pines.',
                'photoAstuce':
                'Frame the stairs or railing as a leading line toward the lake.'
              }
            ]
          }
        ]
      };
    } else if (_currentLanguageCode == 'nl') {
      return {
        'pageTitle': 'Sahara van Lommel : Zandige Oase',
        'introTitle': 'De Sahara van Lommel : de woestijn van Limburg',
        'introText': 'Omringd door dennenbossen en een rustige vijver in Belgisch Limburg biedt de Sahara van Lommel een verrassend duinlandschap in het hart van de Kempen.',
        'bestMonthsTitle': 'Drukte en de beste periodes om te bezoeken',
        'periodStart': 'Begin',
        'periodMid': 'Midden',
        'periodEnd': 'Einde',
        'months': _generateDynamicMonths('nl'),
        'legendeNote': 'Dit zijn algemene inschattingen, geen officiële bezoekerscijfers. De drukte hangt af van het weer, weekends en schoolvakanties.',
        'legendeVert': '🟢 Groen : doorgaans rustiger en geschikt voor een bezoek',
        'legendeOrange': '🟠 Oranje : mogelijk matige drukte, vooral op zonnige dagen',
        'legendeRouge': '🔴 Rood : periodes die waarschijnlijk drukker zijn',
        'legendeGris': '⚪ Grijs : doorgaans rustiger, vaak met koeler weer',
        'hauteSaisonTitle': 'Bezoek tijdens het hoogseizoen (april – september)',
        'hauteSaisonContent': '''
• Zandduinen en bospaden :
De hele dag vrij toegankelijk (het mooiste licht is vroeg in de ochtend of bij zonsondergang).

• Houten uitkijktoren :
Overdag toegankelijk (kan tijdelijk sluiten bij harde wind).

• Wandel- en fietsroutes :
Het hele jaar toegankelijk rond de vijver.''',
        'basseSaisonTitle': 'Bezoek tijdens het laagseizoen (oktober – maart)',
        'basseSaisonContent': '''
• Zandduinen en bospaden :
Dagelijks toegankelijk, houd rekening met kortere dagen.

• Oever van de vijver :
Zeer rustig, ideaal voor fotografie en lange wandelingen.''',
        'seasonsTitle': 'Seizoenen : wanneer bezoeken en wanneer liever vermijden ?',
        'springTitle': '🌱 Lente | maart – mei',
        'springText': 'Aanrader : zachtere dagen, fris groen en vaak rustigere paden.\nLiever vermijden : regenachtige dagen als u niet graag over nat zand en modderige paden wandelt.',
        'summerTitle': '☀️ Zomer | juni – augustus',
        'summerText': 'Aanrader : lange dagen om van het meer en de duinen te genieten.\nLiever vermijden als u rust zoekt : zonnige weekends en schoolvakanties; dan is het doorgaans het drukst.',
        'autumnTitle': '🍂 Herfst | september – november',
        'autumnText': 'Aanrader : september en droge dagen in oktober voor een rustiger bezoek en mooie herfstkleuren.\nLiever vermijden : erg winderige of regenachtige dagen, vooral als u de uitkijktoren wilt beklimmen.',
        'winterTitle': '❄️ Winter | december – februari',
        'winterText': 'Aanrader : voor rustige wandelingen en weidse uitzichten; er zijn meestal minder bezoekers.\nLiever vermijden : stormachtige of erg koude dagen, wanneer het vroeg donker wordt.',
        'histoireLabel': 'Geschiedenis en achtergrond',
        'saviezVousLabel': 'Wist u dat ?',
        'photoAstuceLabel': '📸 Fototip :',
        'galleryTitle': 'Fotovoorbeeld van de locatie',
        'practicalTipsTitle': 'Praktische tips voor uw bezoek',
        'practicalTips': [
          '👟 Draag comfortabele schoenen om op zand en natuurpaden te wandelen.',
          '🌬️ Controleer het weer en de wind voordat u de uitkijktoren beklimt.',
          '💧 Neem water mee, vooral op warme dagen.',
          '🌿 Blijf op de aangeduide paden en respecteer de natuur en de dieren.',
          '🅿️ Controleer vooraf of de toren toegankelijk is en of er parkeerplaatsen beschikbaar zijn.',
        ],
        'avertissementMeteo': 'Bekijk vóór vertrek even de weers- en windverwachting, zodat u comfortabel van uw bezoek kunt genieten.',
        'quartiers': [
          {
            'nomQuartier': 'Belangrijkste plekken van de Sahara van Lommel',
            'lieux': [
              {
                'titre': 'Sahara Lommel',
                'titreAffichage': 'De grote duinen en de centrale vijver',
                'image': 'assets/2.webp',
                'typeAcces': 'Gratis',
                'histoire': 'Door vroegere menselijke activiteiten, ontbossing en wind zijn deze duinen gevormd. Vandaag vormen ze een bijzonder natuurgebied met goudkleurig zand, dennen en water.',
                'saviezVous': 'Ondanks de naam Sahara wordt het gebied omringd door uitgestrekte dennenbossen en een heldere vijver.',
                'photoAstuce': 'Maak bij zonsondergang een foto om het contrast tussen het gouden zand en de schaduwen van de bomen vast te leggen.'
              },
              {
                'titre': 'Uitkijktoren Sahara Lommel',
                'titreAffichage': 'De panoramische uitkijktoren',
                'image': 'assets/3.jpg',
                'typeAcces': 'Gratis',
                'histoire': 'De houten toren biedt een panoramisch uitzicht over de vijver, de duinen en de bossen rond Lommel.',
                'saviezVous': 'Vanaf de top kunt u de volledige wandelroute rond de vijver goed overzien.',
                'photoAstuce': 'Gebruik een groothoeklens vanaf het bovenste platform om de vijver en de horizon samen vast te leggen.'
              }
            ]
          }
        ]
      };
    } else if (_currentLanguageCode == 'de') {
      return {
        'pageTitle': 'Sahara von Lommel : Sandige Oase',
        'introTitle': 'Die Sahara von Lommel : die Wüste Limburgs',
        'introText': 'Umgeben von Kiefernwäldern und einem ruhigen See in der belgischen Provinz Limburg bietet die Sahara von Lommel eine überraschende Dünenlandschaft mitten in der Kempenregion.',
        'bestMonthsTitle': 'Besucherandrang und beste Reisezeiten',
        'periodStart': 'Monatsanfang',
        'periodMid': 'Monatsmitte',
        'periodEnd': 'Monatsende',
        'months': _generateDynamicMonths('de'),
        'legendeNote': 'Dies sind allgemeine Einschätzungen, keine offiziellen Besucherzahlen. Das Besucheraufkommen hängt von Wetter, Wochenenden und Schulferien ab.',
        'legendeVert': '🟢 Grün : meist ruhiger und gut für einen Besuch geeignet',
        'legendeOrange': '🟠 Orange : möglicherweise mäßiger Andrang, besonders an sonnigen Tagen',
        'legendeRouge': '🔴 Rot : Zeiträume, in denen es wahrscheinlich voller ist',
        'legendeGris': '⚪ Grau : meist ruhiger, oft bei kühlerem Wetter',
        'hauteSaisonTitle': 'Besuchszeiten in der Hochsaison (April – September)',
        'hauteSaisonContent': '''
• Sanddünen und Waldwege :
Täglich ganztägig zugänglich (das schönste Licht gibt es früh morgens oder zum Sonnenuntergang).

• Hölzerner Aussichtsturm :
Tagsüber zugänglich (kann bei starkem Wind vorübergehend geschlossen werden).

• Wander- und Radwege :
Ganzjährig rund um den See geöffnet.''',
        'basseSaisonTitle': 'Besuchszeiten in der Nebensaison (Oktober – März)',
        'basseSaisonContent': '''
• Sanddünen und Waldwege :
Täglich zugänglich; bitte beachten Sie die kürzeren Tage.

• Seeufer :
Sehr ruhig und ideal zum Fotografieren und für längere Spaziergänge.''',
        'seasonsTitle': 'Jahreszeiten : Wann lohnt sich ein Besuch, wann eher nicht ?',
        'springTitle': '🌱 Frühling | März – Mai',
        'springText': 'Empfehlenswert : mildere Tage, frisches Grün und oft ruhigere Wege.\nMöglichst meiden : Regentage, wenn Sie nassen Sand und matschige Wege vermeiden möchten.',
        'summerTitle': '☀️ Sommer | Juni – August',
        'summerText': 'Empfehlenswert : lange Tage, um See und Dünen zu genießen.\nEher meiden, wenn Sie Ruhe suchen : sonnige Wochenenden und Schulferien; dann ist es meist am vollsten.',
        'autumnTitle': '🍂 Herbst | September – November',
        'autumnText': 'Empfehlenswert : September und trockene Oktobertage für einen ruhigeren Besuch und schöne Herbstfarben.\nMöglichst meiden : sehr windige oder regnerische Tage, besonders wenn Sie den Aussichtsturm besteigen möchten.',
        'winterTitle': '❄️ Winter | Dezember – Februar',
        'winterText': 'Empfehlenswert : für ruhige Spaziergänge und weite Ausblicke; meist sind weniger Besucher unterwegs.\nMöglichst meiden : stürmische oder sehr kalte Tage mit wenig Tageslicht.',
        'histoireLabel': 'Geschichte und Hintergrund',
        'saviezVousLabel': 'Wussten Sie schon ?',
        'photoAstuceLabel': '📸 Fototipp :',
        'galleryTitle': 'Fotovorschau des Ortes',
        'practicalTipsTitle': 'Praktische Tipps für Ihren Besuch',
        'practicalTips': [
          '👟 Tragen Sie bequeme Schuhe für Spaziergänge auf Sand und Naturwegen.',
          '🌬️ Prüfen Sie Wetter und Wind, bevor Sie den Aussichtsturm besteigen.',
          '💧 Nehmen Sie Wasser mit, besonders an warmen Tagen.',
          '🌿 Bleiben Sie auf den markierten Wegen und respektieren Sie Natur und Tierwelt.',
          '🅿️ Prüfen Sie vor der Abfahrt, ob der Turm zugänglich ist und Parkplätze verfügbar sind.',
        ],
        'avertissementMeteo': 'Werfen Sie vor der Abfahrt kurz einen Blick auf die Wetter- und Windvorhersage, damit Sie Ihren Besuch entspannt genießen können.',
        'quartiers': [
          {
            'nomQuartier': 'Die wichtigsten Orte der Sahara von Lommel',
            'lieux': [
              {
                'titre': 'Sahara Lommel',
                'titreAffichage': 'Die großen Dünen und der zentrale See',
                'image': 'assets/2.webp',
                'typeAcces': 'Kostenlos',
                'histoire': 'Durch frühere menschliche Nutzung, Abholzung und Wind entstand diese Dünenlandschaft. Heute ist sie ein besonderes Naturgebiet mit goldenem Sand, Kiefern und Wasser.',
                'saviezVous': 'Trotz des Namens Sahara ist das Gebiet von ausgedehnten Kiefernwäldern und einem klaren See umgeben.',
                'photoAstuce': 'Fotografieren Sie bei Sonnenuntergang, um den Kontrast zwischen goldenem Sand und den Schatten der Bäume einzufangen.'
              },
              {
                'titre': 'Uitkijktoren Sahara Lommel',
                'titreAffichage': 'Der Panoramaturm',
                'image': 'assets/3.jpg',
                'typeAcces': 'Kostenlos',
                'histoire': 'Der Holzturm bietet einen weiten Blick über den See, die Dünen und die Wälder rund um Lommel.',
                'saviezVous': 'Von oben lässt sich der gesamte Rundweg um den See gut überblicken.',
                'photoAstuce': 'Nutzen Sie vom oberen Stockwerk aus ein Weitwinkelobjektiv, um See und Horizont gemeinsam aufzunehmen.'
              }
            ]
          }
        ]
      };
    } else {
      return {
        'pageTitle': 'Sahara de Lommel : Oasis de Sable',
        'introTitle': 'Le Sahara de Lommel : le « désert » du Limbourg',
        'introText':
        'Entouré de pins et d’un étang paisible dans le Limbourg belge, le Sahara de Lommel offre un décor de dunes surprenant au cœur de la Campine.',
        'bestMonthsTitle': 'Calendrier d’affluence et de saisonnalité',
        'periodStart': 'Début de mois',
        'periodMid': 'Mi-mois',
        'periodEnd': 'Fin de mois',
        'months': _generateDynamicMonths('fr'),
        'legendeNote': 'Estimation indicative, sans statistiques officielles de fréquentation. L’affluence varie selon la météo, les week-ends et les vacances scolaires.',
        'legendeVert': '🟢 Vert : période généralement plus calme',
        'legendeOrange': '🟠 Orange : affluence possible, surtout lors des journées ensoleillées',
        'legendeRouge': '🔴 Rouge : périodes probablement les plus fréquentées',
        'legendeGris': '⚪ Gris : période généralement calme, souvent plus fraîche',
        'hauteSaisonTitle': 'Repères Haute Saison (avril - septembre)',
        'hauteSaisonContent': '''
• Dunes & sentiers forestiers : 
Accès libre toute la journée (lumière idéale tôt le matin ou au coucher du soleil).

• Tour panoramique en bois : 
Accessible en journée (fermeture ponctuelle par grand vent).

• Boucle autour de l’étang : 
Praticable à pied ou à vélo selon le balisage local.''',
        'basseSaisonTitle': 'Repères Basse Saison (octobre - mars)',
        'basseSaisonContent': '''
• Dunes & sentiers forestiers : 
Accès libre avec journées plus courtes.

• Rives de l’étang : 
Atmosphère très calme, idéale pour la photo et la marche.''',
        'seasonsTitle': 'Les saisons : quand venir et quand éviter ?',
        'springTitle': '🌱 Printemps | mars – mai',
        'springText': 'Recommandé : les journées plus douces, la végétation qui renaît et des sentiers souvent plus tranquilles.\nÀ éviter si possible : les jours de pluie si vous n’aimez pas le sable humide et les chemins boueux.',
        'summerTitle': '☀️ Été | juin – août',
        'summerText': 'Recommandé : les longues journées pour profiter du lac et des dunes.\nÀ éviter si vous cherchez le calme : les week-ends ensoleillés et les vacances scolaires, généralement les périodes les plus fréquentées.',
        'autumnTitle': '🍂 Automne | septembre – novembre',
        'autumnText': 'Recommandé : septembre et les journées sèches d’octobre pour une visite plus calme et de belles couleurs.\nÀ éviter si possible : les journées très venteuses ou pluvieuses, surtout si vous souhaitez monter dans la tour.',
        'winterTitle': '❄️ Hiver | décembre – février',
        'winterText': 'Recommandé : pour les promenades tranquilles et les paysages dégagés ; la fréquentation est généralement plus faible.\nÀ éviter si possible : les journées de tempête ou de grand froid, où la lumière et le confort sont limités.',
        'histoireLabel': 'Histoire et récit détaillé',
        'saviezVousLabel': 'Saviez-vous ?',
        'photoAstuceLabel': '📸 Astuce photo :',
        'galleryTitle': 'Aperçu des photos du lieu',
        'practicalTipsTitle': 'Conseils pratiques avant la visite',
        'practicalTips': [
          '👟 Portez des chaussures confortables pour marcher sur le sable et les sentiers.',
          '🌬️ Vérifiez la météo et les conditions de vent avant de monter dans la tour.',
          '💧 Prévoyez de l’eau, surtout pendant les journées chaudes.',
          '🌿 Restez sur les chemins balisés et respectez la nature et la faune.',
          '🅿️ Vérifiez l’accès à la tour et la disponibilité du parking avant de partir.',
        ],
        'avertissementMeteo':
        'Avant de prendre la route, prenez un instant pour vérifier les prévisions météo et le vent : une petite précaution pour profiter sereinement de votre visite.',
        'quartiers': [
          {
            'nomQuartier': 'Les Incontournables du Sahara de Lommel',
            'lieux': [
              {
                'titre': 'Sahara Lommel',
                'titreAffichage': 'Les dunes & l’étang central',
                'image': 'assets/2.webp',
                'typeAcces': 'Gratuit',
                'histoire':
                'Façonné par l’histoire des sols et le vent, ce vaste bassin sablonneux forme aujourd’hui une réserve naturelle contrastée entre étendues claires, eau et forêts de résineux.',
                'saviezVous':
                'Le site est un terrain de jeu très apprécié pour combiner marche sur le sable et sous-bois.',
                'photoAstuce':
                'Placez-vous au ras des rides du sable en fin de journée pour capter les reflets sur l’étang.'
              },
              {
                'titre': 'Uitkijktoren Sahara Lommel',
                'titreAffichage': 'La tour d’observation',
                'image': 'assets/3.jpg',
                'typeAcces': 'Gratuit',
                'histoire':
                'Cette tour en bois surplombe le domaine et permet d’embrasser d’un seul regard la boucle de promenade, le plan d’eau et la lisière boisée.',
                'saviezVous':
                'Par temps clair, le contraste entre le sable clair et le vert sombre des pins est saisissant.',
                'photoAstuce':
                'Utilisez les rambardes comme ligne directrice vers le centre de l’étang.'
              }
            ]
          }
        ]
      };
    }
  }


  Map<String, dynamic> _getSimilarPlacesContent() {
    switch (_currentLanguageCode) {
      case 'en':
        return {
          'title': 'Places in Belgium with a foreign feel',
          'items': [
            {'flag': '🇬🇧', 'name': 'Blekerheide', 'look': 'Like the Scottish Highlands', 'description': 'Open purple heathland and quiet paths, especially beautiful in late summer.'},
            {'flag': '🇲🇦', 'name': 'Hechtelse Duinen', 'look': 'Like a little desert', 'description': 'Pale sandy dunes and a wide open landscape that feels far from Belgium.'},
            {'flag': '🇮🇸', 'name': 'Oudsberg', 'look': 'Like an Icelandic sandy wilderness', 'description': 'A striking inland dune landscape with rolling sand and open horizons.'},
          ],
        };
      case 'nl':
        return {
          'title': 'Plekken in België met een buitenlands gevoel',
          'items': [
            {'flag': '🇬🇧', 'name': 'Blekerheide', 'look': 'Zoals de Schotse Hooglanden', 'description': 'Open paarse heide en rustige paden, bijzonder mooi aan het einde van de zomer.'},
            {'flag': '🇲🇦', 'name': 'Hechtelse Duinen', 'look': 'Zoals een kleine woestijn', 'description': 'Lichte zandduinen en een open landschap dat ver van België lijkt.'},
            {'flag': '🇮🇸', 'name': 'Oudsberg', 'look': 'Zoals een IJslands zandlandschap', 'description': 'Een bijzonder landduinlandschap met golvend zand en weidse vergezichten.'},
          ],
        };
      case 'de':
        return {
          'title': 'Orte in Belgien mit einem Gefühl wie im Ausland',
          'items': [
            {'flag': '🇬🇧', 'name': 'Blekerheide', 'look': 'Wie die schottischen Highlands', 'description': 'Weite violette Heideflächen und ruhige Wege, besonders schön im Spätsommer.'},
            {'flag': '🇲🇦', 'name': 'Hechtelse Duinen', 'look': 'Wie eine kleine Wüste', 'description': 'Helle Sanddünen und eine offene Landschaft, die weit weg von Belgien wirkt.'},
            {'flag': '🇮🇸', 'name': 'Oudsberg', 'look': 'Wie eine isländische Sandlandschaft', 'description': 'Eine eindrucksvolle Binnendünenlandschaft mit welligem Sand und weitem Horizont.'},
          ],
        };
      case 'ar':
        return {
          'title': 'أماكن في بلجيكا تمنحك إحساس السفر إلى الخارج',
          'items': [
            {'flag': '🇬🇧', 'name': 'بليكرهايده', 'look': 'تشبه مرتفعات اسكتلندا', 'description': 'مساحات مفتوحة من نبات الخلنج البنفسجي ومسارات هادئة، خاصة في نهاية الصيف.'},
            {'flag': '🇲🇦', 'name': 'كثبان هيختل', 'look': 'تشبه صحراء صغيرة', 'description': 'كثبان رملية فاتحة ومناظر مفتوحة تجعلك تشعر أنك بعيد عن بلجيكا.'},
            {'flag': '🇮🇸', 'name': 'أودسبيرخ', 'look': 'تشبه مشهداً رملياً من آيسلندا', 'description': 'منطقة كثبان داخلية مميزة برمالها المتموجة وأفقها الواسع.'},
          ],
        };
      default:
        return {
          'title': 'Des endroits en Belgique qui ressemblent à l’étranger',
          'items': [
            {'flag': '🇬🇧', 'name': 'Blekerheide', 'look': 'Comme les Highlands écossais', 'description': 'Une grande lande violette et des sentiers paisibles, particulièrement beaux à la fin de l’été.'},
            {'flag': '🇲🇦', 'name': 'Hechtelse Duinen', 'look': 'Comme un petit désert marocain', 'description': 'Des dunes de sable clair et un paysage ouvert qui donne l’impression de voyager loin.'},
            {'flag': '🇮🇸', 'name': 'Oudsberg', 'look': 'Comme un paysage de sable islandais', 'description': 'Un paysage de dunes intérieures avec du sable ondulé et un horizon dégagé.'},
          ],
        };
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: langueActuelle,
      builder: (context, globalCode, _) {
        _syncWithGlobalLanguage(globalCode);

        final bool isRtl = _currentLanguageCode == 'ar';
        final data = _getLocalizedSaharaData();
        final months = data['months'] as List;
        final quartiers = data['quartiers'] as List;

        return Directionality(
          textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            backgroundColor: const Color(0xFF0B0C10),
            body: SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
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
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          GestureDetector(
                            onTap: _toggleLanguage,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: const Color(0xFF161821),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: _currentColor.withOpacity(0.4), width: 1.2),
                                boxShadow: [
                                  BoxShadow(
                                    color: _currentColor.withOpacity(0.15),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.language, color: _currentColor, size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    isRtl ? 'عربي' : _currentLanguageCode.toUpperCase(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xFF161821),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: _currentColor.withOpacity(0.3), width: 1),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.4),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              data['introTitle'],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.3,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              data['introText'],
                              style: const TextStyle(
                                color: Color(0xFFB0B4C3),
                                fontSize: 14,
                                height: 1.6,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          'assets/1.jpg',
                          height: 220,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            height: 220,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E2029),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.white10),
                            ),
                            child: const Center(
                              child: Icon(Icons.image_not_supported, color: Colors.white54, size: 40),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              const Color(0xFF1B2028),
                              _currentColor.withOpacity(0.10),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: _currentColor.withOpacity(0.28)),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.wb_cloudy_outlined, color: _currentColor, size: 23),
                            const SizedBox(width: 11),
                            Expanded(
                              child: Text(
                                data['avertissementMeteo'],
                                style: const TextStyle(
                                  color: Color(0xFFE4E6EB),
                                  fontSize: 12.5,
                                  height: 1.55,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),
                      Builder(
                        builder: (context) {
                          final similar = _getSimilarPlacesContent();
                          final items = similar['items'] as List;
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                similar['title'],
                                style: TextStyle(color: _currentColor, fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 12),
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
                                    Expanded(child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(place['name'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                                        const SizedBox(height: 4),
                                        Text(place['look'], style: TextStyle(color: _currentColor, fontWeight: FontWeight.w600, fontSize: 13)),
                                        const SizedBox(height: 5),
                                        Text(place['description'], style: const TextStyle(color: Color(0xFFB0B4C3), fontSize: 12, height: 1.45)),
                                      ],
                                    )),
                                  ],
                                ),
                              )),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF161821),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              data['bestMonthsTitle'],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 16),
                            ...months.map((m) {
                              return Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF0B0C10),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 80,
                                      child: Text(
                                        m['nom'],
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              children: [
                                                SizedBox(
                                                  width: double.infinity,
                                                  child: FittedBox(
                                                    fit: BoxFit.scaleDown,
                                                    child: Text(
                                                      data['periodStart'],
                                                      maxLines: 1,
                                                      softWrap: false,
                                                      style: const TextStyle(color: Colors.white54, fontSize: 10),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Container(width: 16, height: 16, decoration: BoxDecoration(color: m['top'], shape: BoxShape.circle)),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Column(
                                              children: [
                                                SizedBox(
                                                  width: double.infinity,
                                                  child: FittedBox(
                                                    fit: BoxFit.scaleDown,
                                                    child: Text(
                                                      data['periodMid'],
                                                      maxLines: 1,
                                                      softWrap: false,
                                                      style: const TextStyle(color: Colors.white54, fontSize: 10),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Container(width: 16, height: 16, decoration: BoxDecoration(color: m['mid'], shape: BoxShape.circle)),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Column(
                                              children: [
                                                SizedBox(
                                                  width: double.infinity,
                                                  child: FittedBox(
                                                    fit: BoxFit.scaleDown,
                                                    child: Text(
                                                      data['periodEnd'],
                                                      maxLines: 1,
                                                      softWrap: false,
                                                      style: const TextStyle(color: Colors.white54, fontSize: 10),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Container(width: 16, height: 16, decoration: BoxDecoration(color: m['bot'], shape: BoxShape.circle)),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                            const SizedBox(height: 10),
                            Text(data['legendeNote'], style: const TextStyle(color: Colors.amberAccent, fontSize: 11, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            Text(data['legendeVert'], style: const TextStyle(color: Colors.white70, fontSize: 11)),
                            const SizedBox(height: 4),
                            Text(data['legendeOrange'], style: const TextStyle(color: Colors.white70, fontSize: 11)),
                            const SizedBox(height: 4),
                            Text(data['legendeRouge'], style: const TextStyle(color: Colors.white70, fontSize: 11)),
                            const SizedBox(height: 4),
                            Text(data['legendeGris'], style: const TextStyle(color: Colors.white70, fontSize: 11)),
                            const SizedBox(height: 16),
                            const Divider(color: Colors.white10),
                            const SizedBox(height: 12),
                            Text(
                              data['hauteSaisonTitle'],
                              style: TextStyle(
                                color: _currentColor,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              data['hauteSaisonContent'],
                              style: const TextStyle(
                                color: Color(0xFFB0B4C3),
                                fontSize: 12,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              data['basseSaisonTitle'],
                              style: TextStyle(
                                color: _currentColor,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              data['basseSaisonContent'],
                              style: const TextStyle(
                                color: Color(0xFFB0B4C3),
                                fontSize: 12,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 18),
                            const Divider(color: Colors.white10),
                            const SizedBox(height: 12),
                            Text(
                              data['seasonsTitle'],
                              style: TextStyle(
                                color: _currentColor,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ...[
                              ['springTitle', 'springText'],
                              ['summerTitle', 'summerText'],
                              ['autumnTitle', 'autumnText'],
                              ['winterTitle', 'winterText'],
                            ].map((season) => Container(
                              width: double.infinity,
                              margin: const EdgeInsets.only(bottom: 9),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0B0C10),
                                borderRadius: BorderRadius.circular(11),
                                border: Border.all(color: Colors.white10),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    data[season[0]],
                                    style: TextStyle(
                                      color: _currentColor,
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    data[season[1]],
                                    style: const TextStyle(
                                      color: Color(0xFFB0B4C3),
                                      fontSize: 12,
                                      height: 1.55,
                                    ),
                                  ),
                                ],
                              ),
                            )),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      ...quartiers.map((quartier) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12.0),
                              child: Text(
                                quartier['nomQuartier'],
                                style: TextStyle(
                                  color: _currentColor,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            ...quartier['lieux'].map((lieu) {
                              return Container(
                                margin: const EdgeInsets.only(bottom: 20),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF161821),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(color: Colors.white.withOpacity(0.06)),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ClipRRect(
                                      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                                      child: Image.asset(
                                        lieu['image'],
                                        height: 180,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) => Container(
                                          height: 180,
                                          color: const Color(0xFF1E2029),
                                          child: const Center(
                                            child: Icon(Icons.image_not_supported, color: Colors.white54, size: 30),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            lieu['titreAffichage'],
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: _currentColor.withOpacity(0.15),
                                              borderRadius: BorderRadius.circular(6),
                                            ),
                                            child: Text(
                                              lieu['typeAcces'],
                                              style: TextStyle(
                                                color: _currentColor,
                                                fontSize: 11,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          Text(
                                            data['histoireLabel'],
                                            style: TextStyle(
                                              color: _currentColor,
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            lieu['histoire'],
                                            style: const TextStyle(
                                              color: Color(0xFFB0B4C3),
                                              fontSize: 13,
                                              height: 1.5,
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          Container(
                                            padding: const EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFF0B0C10),
                                              borderRadius: BorderRadius.circular(10),
                                              border: Border.all(color: Colors.white10),
                                            ),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    const Icon(Icons.lightbulb, color: Colors.amber, size: 16),
                                                    const SizedBox(width: 6),
                                                    Text(
                                                      data['saviezVousLabel'],
                                                      style: const TextStyle(
                                                        color: Colors.amber,
                                                        fontSize: 12,
                                                        fontWeight: FontWeight.bold,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  lieu['saviezVous'],
                                                  style: const TextStyle(
                                                    color: Colors.white70,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            '${data['photoAstuceLabel']} ${lieu['photoAstuce']}',
                                            style: const TextStyle(
                                              color: Colors.white60,
                                              fontSize: 12,
                                              fontStyle: FontStyle.italic,
                                            ),
                                          ),
                                          const SizedBox(height: 12),

                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ],
                        );
                      }),
                      const SizedBox(height: 12),
                      Text(
                        data['practicalTipsTitle'],
                        style: TextStyle(
                          color: _currentColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF161821),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: _currentColor.withOpacity(0.25),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ...(data['practicalTips'] as List<String>).map((tip) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('💡', style: TextStyle(fontSize: 17)),
                                    const SizedBox(width: 9),
                                    Expanded(
                                      child: Text(
                                        tip,
                                        style: const TextStyle(
                                          color: Color(0xFFB0B4C3),
                                          fontSize: 13,
                                          height: 1.5,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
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