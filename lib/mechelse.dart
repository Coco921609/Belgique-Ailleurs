import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'ouverture.dart';

class PageMechelseHeide extends StatefulWidget {
  final String? languageCode;
  final Color themeColor;

  const PageMechelseHeide({
    super.key,
    this.languageCode,
    this.themeColor = const Color(0xFFB58BCB),
  });

  @override
  State<PageMechelseHeide> createState() => _PageMechelseHeideState();
}

class _PageMechelseHeideState extends State<PageMechelseHeide> {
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
    // Estimation qualitative de l'affluence : aucune statistique mensuelle
    // officielle de fréquentation n'est publiée pour ce site.
    const seasonColors = [
      [Colors.grey, Colors.grey, Colors.grey],       // Janvier
      [Colors.grey, Colors.grey, Colors.grey],       // Février
      [Colors.green, Colors.green, Colors.green],    // Mars
      [Colors.green, Colors.green, Colors.orange],   // Avril
      [Colors.green, Colors.orange, Colors.orange],  // Mai
      [Colors.orange, Colors.orange, Colors.orange], // Juin
      [Colors.orange, Colors.orange, Colors.red],    // Juillet
      [Colors.red, Colors.red, Colors.red],          // Août
      [Colors.red, Colors.red, Colors.orange],       // Septembre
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
        'pageTitle': 'Mechelse Heide – Landes fleuries',
        'introTitle': 'Mechelse Heide : une mer de bruyères au cœur du Limbourg',
        'intro': 'Au cœur du Parc national Hoge Kempen, Mechelse Heide dévoile de vastes landes, des dunes de sable, des forêts et d’anciennes carrières. De mi-août à mi-septembre, la bruyère en fleurs colore le paysage de nuances violettes.',
        'notice': '⚠️ Attention : restez sur les sentiers balisés et vérifiez les éventuelles fermetures avant votre départ. La vallée de Kikbeekbron est annoncée fermée aux activités récréatives jusqu’à nouvel ordre indiqué par le parc.',
        'similarTitle': 'Des paysages similaires à l’étranger',
        'similar': [
          {'flag': '🇳🇱', 'name': 'Parc national De Hoge Veluwe – Pays-Bas', 'look': 'Landes, forêts et sable', 'description': 'Un vaste paysage naturel où les landes ouvertes alternent avec les bois et les zones sableuses.'},
          {'flag': '🇩🇪', 'name': 'Lüneburger Heide – Allemagne', 'look': 'Grandes landes violettes', 'description': 'Une région connue pour ses étendues de bruyère, particulièrement colorées pendant la floraison estivale.'},
          {'flag': '🇬🇧', 'name': 'North York Moors – Royaume-Uni', 'look': 'Landes et horizons ouverts', 'description': 'Des collines couvertes de bruyères et de vastes panoramas qui rappellent l’atmosphère des landes.'},
        ],
        'photoGalleryTitle': 'Aperçu des photos du lieu',
        'nameMeaningTitle': 'Que signifie le nom « Mechelse Heide – Maasmechelen » ?',
        'nameMeaningIntro': 'Le nom est composé de trois éléments néerlandais qui décrivent l’origine du lieu et son paysage.',
        'meaningMechelse': 'Mechelse = « de Mechelen » ou « lié à Mechelen » (Malines). C’est un adjectif qui indique une relation avec la ville de Mechelen.',
        'meaningHeide': 'Heide = « lande » ou « terrain de bruyères ». Le mot désigne un paysage naturel ouvert où poussent notamment des bruyères.',
        'meaningMaasmechelen': 'Maasmechelen = nom de la commune. « Maas » désigne la Meuse et « Mechelen » renvoie à Mechelen-aan-de-Maas : l’ensemble évoque Mechelen au bord de la Meuse.',
        'overviewTitle': 'Paysage et nature',
        'overview': 'Le paysage se compose de vastes étendues de bruyères, de sols sablonneux, de pins et de clairières. À la floraison, les bruyères donnent aux landes leurs couleurs violettes. Les espaces ouverts contrastent avec les zones boisées et offrent de larges perspectives sur la nature.',
        'accessTitle': 'Accès : gratuit ou payant ?',
        'access': '🟢 Accès au domaine naturel : gratuit. Les promenades balisées sont accessibles librement entre le lever et le coucher du soleil. Certaines activités guidées ou prestations proposées par des partenaires peuvent être payantes.',
        'historyTitle': 'Histoire du site',
        'history': 'La région de la Campine a longtemps été marquée par les usages ruraux et l’exploitation de ses ressources naturelles. L’extraction du sable et du gravier a ensuite transformé certaines parties du territoire. Avec le développement de la protection de la nature, ces terrains ont progressivement été intégrés à un espace naturel protégé où la gestion vise à préserver les landes et leur biodiversité.',
        'didYouKnowTitle': 'Saviez-vous ?',
        'didYouKnow': '🌸 La floraison de la bruyère atteint généralement son plus bel effet de la mi-août à la mi-septembre. Le site compte sept boucles de randonnée au départ de la porte d’accès principale.',
        'photoTipTitle': 'Astuce photo',
        'photoTip': '📸 Pour faire ressortir les tons violets, photographiez tôt le matin ou en fin de journée, lorsque la lumière est douce. Placez une ligne de sentier ou quelques pins au premier plan pour donner de la profondeur au paysage. Respectez les zones protégées et ne piétinez pas la bruyère.',
        'bestMonths': 'Périodes de visite et affluence',
        'early': 'Début du mois',
        'mid': 'Milieu du mois',
        'late': 'Fin du mois',
        'legendNote': 'Estimation qualitative, pas un comptage officiel : les week-ends, vacances et journées ensoleillées peuvent être plus fréquentés. La floraison dépend de la météo.',
        'green': '🟢 Vert : généralement plus calme (surtout en semaine)',
        'orange': '🟠 Orange : fréquentation variable ou modérée',
        'red': '🔴 Rouge : période souvent plus demandée, surtout pendant la floraison',
        'grey': '⚪ Gris : généralement calme, mais météo plus froide ou humide',
        'routesTitle': 'Promenades et parcours',
        'routes': '• Boucles de randonnée : plusieurs itinéraires balisés d’environ 3,1 à 12,6 km partent de la porte d’accès.\n\n• Boucle jaune : environ 5,6 km, comptez 1 à 2 heures.\n\n• Boucle bleue : environ 5,1 km, avec un point panoramique à environ 104 mètres d’altitude.\n\n• Zandloperpad : parcours pavé de 1,5 km dans une ancienne carrière, adapté aux fauteuils roulants et aux poussettes.',
        'practicalTitle': 'Conseils pratiques avant la visite',
        'tips': [
          '👟 Portez des chaussures adaptées : certains itinéraires sont sableux, vallonnés ou comportent des escaliers.',
          '🌸 Pour voir la bruyère violette, privilégiez généralement la période de mi-août à mi-septembre.',
          '💧 Emportez de l’eau et une protection solaire pendant les journées chaudes.',
          '🧭 Suivez les balises de couleur de votre itinéraire et prévoyez suffisamment de temps pour la boucle choisie.',
          '♿ Le Zandloperpad est un parcours pavé de 1,5 km conçu pour être accessible aux fauteuils roulants et aux poussettes.',
          '🐕 Les chiens doivent être tenus en laisse, sauf dans les zones de liberté prévues à cet effet.',
          '🅿️ Adresse du point d’accès principal : Joseph Smeetslaan 280, 3630 Maasmechelen.',
          '🌿 Ne cueillez pas les plantes et restez sur les chemins afin de protéger les habitats naturels.',
        ],
        'hoursTitle': 'Horaires et accès',
        'hours': 'Le parc naturel est accessible du lever au coucher du soleil. Il ne s’agit pas d’un site clos avec une heure d’ouverture unique. Vérifiez les informations officielles avant votre visite, notamment en cas de travaux ou de fermeture temporaire.',
        'locationTitle': 'Point de départ',
        'location': 'Porte d’accès Mechelse Heide\nJoseph Smeetslaan 280\n3630 Maasmechelen, Belgique',
        'photoFallback': 'Image de Mechelse Heide à ajouter dans les assets',
      },
      'en': {
        'pageTitle': 'Mechelse Heide – Flowering Heathland',
        'introTitle': 'Mechelse Heide : a sea of heather in Limburg',
        'intro': 'In Hoge Kempen National Park, Mechelse Heide reveals wide heathlands, sandy dunes, forests and former quarries. From mid-August to mid-September, flowering heather turns the landscape purple.',
        'notice': '⚠️ Please stay on marked paths and check for temporary closures before setting off. The Kikbeekbron valley is currently listed as closed to recreational activities until further notice from the park.',
        'similarTitle': 'Similar landscapes abroad',
        'similar': [
          {'flag': '🇳🇱', 'name': 'De Hoge Veluwe National Park – Netherlands', 'look': 'Heath, forest and sand', 'description': 'A large natural area where open heathland alternates with woodland and sandy landscapes.'},
          {'flag': '🇩🇪', 'name': 'Lüneburg Heath – Germany', 'look': 'Wide purple heathlands', 'description': 'A region famous for its heather-covered landscapes, especially colourful during the summer bloom.'},
          {'flag': '🇬🇧', 'name': 'North York Moors – United Kingdom', 'look': 'Heather moors and open views', 'description': 'Heather-covered hills and broad panoramas with a similar open-heath atmosphere.'},
        ],
        'photoGalleryTitle': 'Photo gallery of the site',
        'nameMeaningTitle': 'What does “Mechelse Heide – Maasmechelen” mean ?',
        'nameMeaningIntro': 'The name is made up of three Dutch elements describing the place’s connection and landscape.',
        'meaningMechelse': 'Mechelse = “of Mechelen” or “related to Mechelen”. It is an adjective referring to the town of Mechelen.',
        'meaningHeide': 'Heide = “heath” or “heathland”. It describes open countryside where heather and other heathland plants grow.',
        'meaningMaasmechelen': 'Maasmechelen = the name of the municipality. “Maas” refers to the Meuse River, while “Mechelen” refers to Mechelen-aan-de-Maas : together, the name evokes Mechelen by the Meuse.',
        'overviewTitle': 'Landscape and nature',
        'overview': 'The scenery consists of wide stretches of heather, sandy ground, pine trees and open clearings. When the heather blooms, it gives the heathland its purple colours. Open areas contrast with wooded sections and create broad views across nature.',
        'accessTitle': 'Admission : free or paid ?',
        'access': '🟢 Access to the natural area is free. Marked walking routes are freely accessible from sunrise to sunset. Some guided activities or services offered by partners may be chargeable.',
        'historyTitle': 'History of the site',
        'history': 'The Campine region was long shaped by rural life and the use of local natural resources. Sand and gravel extraction later transformed parts of the area. As nature conservation developed, these grounds were progressively incorporated into a protected natural area, where management now aims to preserve heathland habitats and biodiversity.',
        'didYouKnowTitle': 'Did you know ?',
        'didYouKnow': '🌸 Heather usually reaches its most colourful bloom from mid-August to mid-September. Seven hiking loops start from the main entrance gate.',
        'photoTipTitle': 'Photo tip',
        'photoTip': '📸 To bring out the purple tones, take photos early in the morning or late in the day when the light is soft. Use a path or a few pine trees in the foreground to add depth. Respect protected areas and do not walk on the heather.',
        'bestMonths': 'Best visiting periods and visitor levels',
        'early': 'Early month',
        'mid': 'Mid-month',
        'late': 'Late month',
        'legendNote': 'Qualitative estimate, not official visitor counts : weekends, school holidays and sunny days may be busier. Flowering depends on the weather.',
        'green': '🟢 Green : usually quieter (especially weekdays)',
        'orange': '🟠 Orange : variable or moderate visitor levels',
        'red': '🔴 Red : often more popular, especially during heather bloom',
        'grey': '⚪ Grey : usually quiet, but colder or wetter weather',
        'routesTitle': 'Walking routes',
        'routes': '• Hiking loops : several marked routes of approximately 3.1 to 12.6 km start at the main entrance.\n\n• Yellow loop : about 5.6 km; allow 1 to 2 hours.\n\n• Blue loop : about 5.1 km, including a panoramic point at around 104 metres above sea level.\n\n• Zandloperpad : a paved 1.5 km path through a former quarry, suitable for wheelchairs and pushchairs.',
        'practicalTitle': 'Practical tips before your visit',
        'tips': [
          '👟 Wear suitable shoes : some routes are sandy, hilly or include steps.',
          '🌸 For purple heather, the usual best period is mid-August to mid-September.',
          '💧 Bring water and sun protection on warm days.',
          '🧭 Follow the coloured trail markers and allow enough time for your chosen route.',
          '♿ The Zandloperpad is a paved 1.5 km route designed to be accessible to wheelchairs and pushchairs.',
          '🐕 Dogs must be kept on a lead except in designated off-leash areas.',
          '🅿️ Main access point : Joseph Smeetslaan 280, 3630 Maasmechelen.',
          '🌿 Do not pick plants; stay on the paths to protect natural habitats.',
        ],
        'hoursTitle': 'Opening and access',
        'hours': 'The natural park can be visited from sunrise to sunset. It is not an enclosed attraction with one fixed opening time. Check official information before visiting, especially in case of works or temporary closures.',
        'locationTitle': 'Starting point',
        'location': 'Mechelse Heide entrance gate\nJoseph Smeetslaan 280\n3630 Maasmechelen, Belgium',
        'photoFallback': 'Add a Mechelse Heide image to the assets folder',
      },
      'nl': {
        'pageTitle': 'Mechelse Heide – Bloeiende heide',
        'introTitle': 'Mechelse Heide : een paarse zee van heide in Limburg',
        'intro': 'In het Nationaal Park Hoge Kempen vind je op de Mechelse Heide uitgestrekte heidevelden, zandduinen, bossen en voormalige grind- en zandgroeven. Van half augustus tot half september kleurt de bloeiende heide het landschap paars.',
        'notice': '⚠️ Blijf op de aangeduide paden en controleer tijdelijke afsluitingen voor vertrek. De vallei van de Kikbeekbron staat momenteel als gesloten voor recreatie vermeld, tot nader bericht van het park.',
        'similarTitle': 'Gelijkaardige landschappen in het buitenland',
        'similar': [
          {'flag': '🇳🇱', 'name': 'Nationaal Park De Hoge Veluwe – Nederland', 'look': 'Heide, bos en zand', 'description': 'Een groot natuurgebied waar open heide afwisselt met bossen en zandlandschappen.'},
          {'flag': '🇩🇪', 'name': 'Lüneburger Heide – Duitsland', 'look': 'Uitgestrekte paarse heide', 'description': 'Een streek die bekendstaat om haar heidelandschappen, bijzonder kleurrijk tijdens de zomerbloei.'},
          {'flag': '🇬🇧', 'name': 'North York Moors – Verenigd Koninkrijk', 'look': 'Heidevelden en weidse uitzichten', 'description': 'Heuvels met heide en brede panorama’s met dezelfde open sfeer.'},
        ],
        'photoGalleryTitle': 'Foto-impressie van de locatie',
        'nameMeaningTitle': 'Wat betekent “Mechelse Heide – Maasmechelen” ?',
        'nameMeaningIntro': 'De naam bestaat uit drie Nederlandse elementen die verwijzen naar de plaats en het landschap.',
        'meaningMechelse': 'Mechelse = “van Mechelen” of “verbonden met Mechelen”. Het is een bijvoeglijk naamwoord dat naar de stad Mechelen verwijst.',
        'meaningHeide': 'Heide = een open natuurgebied waar heideplanten groeien; in het Frans “lande”.',
        'meaningMaasmechelen': 'Maasmechelen = de naam van de gemeente. “Maas” verwijst naar de rivier de Maas en “Mechelen” naar Mechelen-aan-de-Maas : samen betekent het ongeveer Mechelen aan de Maas.',
        'overviewTitle': 'Landschap en natuur',
        'overview': 'Het landschap bestaat uit uitgestrekte heidevelden, zandige bodems, dennen en open plekken. Tijdens de bloei kleuren de heideplanten de omgeving paars. De open vlaktes vormen een contrast met de beboste delen en bieden ruime uitzichten op de natuur.',
        'accessTitle': 'Toegang : gratis of betalend ?',
        'access': '🟢 De toegang tot het natuurgebied is gratis. De bewegwijzerde wandelroutes zijn vrij toegankelijk van zonsopgang tot zonsondergang. Sommige begeleide activiteiten of diensten van partners kunnen betalend zijn.',
        'historyTitle': 'Geschiedenis van het gebied',
        'history': 'De streek van de Kempen werd lange tijd gekenmerkt door het landelijke leven en het gebruik van natuurlijke grondstoffen. Later veranderde de winning van zand en grind delen van het gebied. Met de groeiende aandacht voor natuurbescherming werden deze gronden geleidelijk opgenomen in een beschermd natuurgebied, waar het beheer de heide en de biodiversiteit helpt behouden.',
        'didYouKnowTitle': 'Wist je dat ?',
        'didYouKnow': '🌸 De heide bloeit meestal het mooist van half augustus tot half september. Vanaf de hoofdtoegang vertrekken zeven wandelroutes.',
        'photoTipTitle': 'Fototip',
        'photoTip': '📸 Fotografeer vroeg in de ochtend of later op de dag voor zacht licht en mooie paarse tinten. Gebruik een pad of enkele dennen op de voorgrond voor diepte. Blijf op de paden en vertrap de heide niet.',
        'bestMonths': 'Beste bezoekperiodes en drukte',
        'early': 'Begin van de maand',
        'mid': 'Midden van de maand',
        'late': 'Einde van de maand',
        'legendNote': 'Kwalitatieve inschatting, geen officiële bezoekcijfers : weekends, schoolvakanties en zonnige dagen kunnen drukker zijn. De bloei hangt af van het weer.',
        'green': '🟢 Groen : meestal rustiger (vooral op weekdagen)',
        'orange': '🟠 Oranje : wisselende of matige drukte',
        'red': '🔴 Rood : vaak populairder, vooral tijdens de heidebloei',
        'grey': '⚪ Grijs : meestal rustig, maar kouder of natter weer',
        'routesTitle': 'Wandelroutes',
        'routes': '• Wandelingen : vanaf de hoofdtoegang vertrekken verschillende bewegwijzerde routes van ongeveer 3,1 tot 12,6 km.\n\n• Gele lus : ongeveer 5,6 km; reken op 1 tot 2 uur.\n\n• Blauwe lus : ongeveer 5,1 km, met een panoramapunt op ongeveer 104 meter hoogte.\n\n• Zandloperpad : een verhard pad van 1,5 km door een voormalige zandgroeve, geschikt voor rolstoelen en kinderwagens.',
        'practicalTitle': 'Praktische tips voor je bezoek',
        'tips': [
          '👟 Draag stevige schoenen : sommige routes zijn zanderig, heuvelachtig of hebben trappen.',
          '🌸 Voor paarse heide is half augustus tot half september doorgaans de beste periode.',
          '💧 Neem water en zonnebescherming mee op warme dagen.',
          '🧭 Volg de gekleurde routebordjes en plan voldoende tijd voor je wandeling.',
          '♿ Het Zandloperpad is een verhard traject van 1,5 km dat toegankelijk is voor rolstoelen en kinderwagens.',
          '🐕 Honden moeten aan de leiband, behalve in de aangeduide losloopzones.',
          '🅿️ Hoofdtoegang : Joseph Smeetslaan 280, 3630 Maasmechelen.',
          '🌿 Pluk geen planten en blijf op de paden om de natuur te beschermen.',
        ],
        'hoursTitle': 'Openingsuren en toegang',
        'hours': 'Het natuurgebied is toegankelijk van zonsopgang tot zonsondergang. Het is geen afgesloten attractie met één vast openingsuur. Controleer de officiële informatie voor je bezoek, vooral bij werken of tijdelijke afsluitingen.',
        'locationTitle': 'Vertrekpunt',
        'location': 'Toegangspoort Mechelse Heide\nJoseph Smeetslaan 280\n3630 Maasmechelen, België',
        'photoFallback': 'Voeg een foto van Mechelse Heide toe aan de assets-map',
      },
      'de': {
        'pageTitle': 'Mechelse Heide – Blühende Heide',
        'introTitle': 'Mechelse Heide : ein Meer aus Heidekraut in Limburg',
        'intro': 'Im Nationalpark Hoge Kempen bietet die Mechelse Heide weite Heideflächen, Binnendünen, Wälder und ehemalige Sand- und Kiesgruben. Von Mitte August bis Mitte September färbt die blühende Heide die Landschaft violett.',
        'notice': '⚠️ Bleiben Sie auf den markierten Wegen und prüfen Sie vor der Abfahrt mögliche Sperrungen. Das Tal der Kikbeekbron ist laut Park derzeit bis auf Weiteres für Freizeitaktivitäten geschlossen.',
        'similarTitle': 'Ähnliche Landschaften im Ausland',
        'similar': [
          {'flag': '🇳🇱', 'name': 'Nationalpark De Hoge Veluwe – Niederlande', 'look': 'Heide, Wald und Sand', 'description': 'Ein großes Naturgebiet mit offenen Heideflächen, Wäldern und sandigen Landschaften.'},
          {'flag': '🇩🇪', 'name': 'Lüneburger Heide – Deutschland', 'look': 'Weite violette Heideflächen', 'description': 'Eine Region, die für ihre Heideflächen bekannt ist, besonders farbenprächtig während der Sommerblüte.'},
          {'flag': '🇬🇧', 'name': 'North York Moors – Vereinigtes Königreich', 'look': 'Heidehügel und weite Ausblicke', 'description': 'Mit Heide bewachsene Hügel und weite Panoramen mit einer ähnlichen offenen Landschaft.'},
        ],
        'photoGalleryTitle': 'Fotovorschau des Ortes',
        'nameMeaningTitle': 'Was bedeutet „Mechelse Heide – Maasmechelen“ ?',
        'nameMeaningIntro': 'Der Name besteht aus drei niederländischen Bestandteilen, die den Ortsbezug und die Landschaft beschreiben.',
        'meaningMechelse': 'Mechelse = „aus Mechelen“ oder „zu Mechelen gehörend“. Es ist ein Adjektiv mit Bezug auf die Stadt Mechelen.',
        'meaningHeide': 'Heide = „Heidelandschaft“ oder „Heidefläche“. Gemeint ist eine offene Landschaft, in der unter anderem Heidekraut wächst.',
        'meaningMaasmechelen': 'Maasmechelen = der Name der Gemeinde. „Maas“ bezeichnet den Fluss Maas, „Mechelen“ bezieht sich auf Mechelen-aan-de-Maas – sinngemäß also Mechelen an der Maas.',
        'overviewTitle': 'Landschaft und Natur',
        'overview': 'Die Landschaft besteht aus weitläufigen Heideflächen, sandigen Böden, Kiefern und offenen Lichtungen. Während der Blüte färbt das Heidekraut die Flächen violett. Offene Bereiche bilden einen Kontrast zu den bewaldeten Abschnitten und ermöglichen weite Naturblicke.',
        'accessTitle': 'Eintritt : kostenlos oder kostenpflichtig ?',
        'access': '🟢 Der Zugang zum Naturgebiet ist kostenlos. Die markierten Wanderwege sind von Sonnenaufgang bis Sonnenuntergang frei zugänglich. Einige geführte Aktivitäten oder Angebote von Partnern können kostenpflichtig sein.',
        'historyTitle': 'Geschichte des Gebiets',
        'history': 'Die Region Kempen war lange von ländlichem Leben und der Nutzung natürlicher Rohstoffe geprägt. Später veränderte der Abbau von Sand und Kies Teile des Gebiets. Mit dem Ausbau des Naturschutzes wurden diese Flächen nach und nach in ein geschütztes Naturgebiet aufgenommen. Heute soll die Pflege vor allem die Heidelebensräume und ihre Artenvielfalt bewahren.',
        'didYouKnowTitle': 'Wussten Sie schon ?',
        'didYouKnow': '🌸 Die Heide blüht gewöhnlich von Mitte August bis Mitte September am schönsten. Am Haupteingang beginnen sieben Wanderrouten.',
        'photoTipTitle': 'Fototipp',
        'photoTip': '📸 Fotografieren Sie früh morgens oder am späten Nachmittag bei weichem Licht, um die violetten Farbtöne hervorzuheben. Ein Weg oder einige Kiefern im Vordergrund geben dem Bild Tiefe. Bleiben Sie auf den Wegen und betreten Sie nicht die Heide.',
        'bestMonths': 'Beste Besuchszeiten und Besucherandrang',
        'early': 'Monatsanfang',
        'mid': 'Monatsmitte',
        'late': 'Monatsende',
        'legendNote': 'Qualitative Einschätzung, keine offiziellen Besucherzahlen : Wochenenden, Ferien und sonnige Tage können voller sein. Die Blüte hängt vom Wetter ab.',
        'green': '🟢 Grün : meist ruhiger (besonders werktags)',
        'orange': '🟠 Orange : wechselnder oder mäßiger Andrang',
        'red': '🔴 Rot : oft stärker nachgefragt, besonders zur Heideblüte',
        'grey': '⚪ Grau : meist ruhig, aber kälter oder nasser',
        'routesTitle': 'Wanderwege',
        'routes': '• Wanderrouten : Am Haupteingang beginnen mehrere markierte Rundwege von etwa 3,1 bis 12,6 km.\n\n• Gelbe Runde : etwa 5,6 km; planen Sie 1 bis 2 Stunden ein.\n\n• Blaue Runde : etwa 5,1 km mit einem Aussichtspunkt auf ungefähr 104 Metern Höhe.\n\n• Zandloperpad : ein 1,5 km langer befestigter Weg durch eine ehemalige Sandgrube, geeignet für Rollstühle und Kinderwagen.',
        'practicalTitle': 'Praktische Tipps für Ihren Besuch',
        'tips': [
          '👟 Tragen Sie festes Schuhwerk : Einige Wege sind sandig, hügelig oder haben Treppen.',
          '🌸 Für die violette Heide ist Mitte August bis Mitte September normalerweise die beste Zeit.',
          '💧 Nehmen Sie an warmen Tagen Wasser und Sonnenschutz mit.',
          '🧭 Folgen Sie den farbigen Wegmarkierungen und planen Sie genügend Zeit ein.',
          '♿ Das Zandloperpad ist ein befestigter, 1,5 km langer Weg für Rollstühle und Kinderwagen.',
          '🐕 Hunde müssen an der Leine bleiben, außer in ausgewiesenen Freilaufzonen.',
          '🅿️ Haupteingang : Joseph Smeetslaan 280, 3630 Maasmechelen.',
          '🌿 Pflücken Sie keine Pflanzen und bleiben Sie zum Schutz der Natur auf den Wegen.',
        ],
        'hoursTitle': 'Öffnungszeiten und Zugang',
        'hours': 'Das Naturgebiet ist von Sonnenaufgang bis Sonnenuntergang zugänglich. Es handelt sich nicht um eine umzäunte Attraktion mit einer festen Öffnungszeit. Prüfen Sie vor dem Besuch die offiziellen Informationen, insbesondere bei Arbeiten oder vorübergehenden Sperrungen.',
        'locationTitle': 'Ausgangspunkt',
        'location': 'Eingang Mechelse Heide\nJoseph Smeetslaan 280\n3630 Maasmechelen, Belgien',
        'photoFallback': 'Fügen Sie ein Foto der Mechelse Heide zum assets-Ordner hinzu',
      },
      'ar': {
        'pageTitle': 'ميخلزه هايده – الأراضي المغطاة بالخلنج',
        'introTitle': 'ميخلزه هايده : بحر من نبات الخلنج في إقليم ليمبورغ',
        'intro': 'في قلب منتزه هوخه كيمبن الوطني، تكشف منطقة ميخلزه هايده عن مساحات واسعة من الأراضي الطبيعية المفتوحة والكثبان الرملية والغابات والمحاجر القديمة. ومن منتصف أغسطس إلى منتصف سبتمبر، تكتسي المنطقة بدرجات اللون البنفسجي مع تفتّح أزهار الخلنج.',
        'notice': '⚠️ تنبيه : التزم بالمسارات المحددة وتحقق من الإغلاقات المؤقتة قبل الانطلاق. ويُشار حالياً إلى أن وادي كيكبيك برون مغلق أمام الأنشطة الترفيهية حتى إشعار آخر من إدارة المنتزه.',
        'similarTitle': 'مناظر طبيعية مشابهة في الخارج',
        'similar': [
          {'flag': '🇳🇱', 'name': 'منتزه دي هوخه فيلوفه الوطني – هولندا', 'look': 'أراضٍ برية وغابات ورمال', 'description': 'منطقة طبيعية واسعة تتناوب فيها الأراضي المفتوحة مع الغابات والمساحات الرملية.'},
          {'flag': '🇩🇪', 'name': 'لونيبورغر هايده – ألمانيا', 'look': 'مساحات واسعة من الخلنج البنفسجي', 'description': 'منطقة مشهورة بمناظر الخلنج التي تصبح زاهية الألوان خلال موسم الإزهار الصيفي.'},
          {'flag': '🇬🇧', 'name': 'مرتفعات نورث يورك – المملكة المتحدة', 'look': 'تلال مغطاة بالخلنج وآفاق مفتوحة', 'description': 'تلال واسعة مغطاة بالخلنج ومناظر بانورامية تشبه أجواء الأراضي البرية المفتوحة.'},
        ],
        'photoGalleryTitle': 'معاينة صور المكان',
        'nameMeaningTitle': 'ما معنى اسم «ميخلزه هايده – ماسميخلن» ؟',
        'nameMeaningIntro': 'يتكوّن الاسم من ثلاثة عناصر هولندية؛ يصف الأول والثاني طبيعة المكان، بينما يشير الثالث إلى اسم البلدية.',
        'meaningMechelse': 'ميخلزه = «من ميخلن» أو «مرتبط بمدينة ميخلن». وهي صفة هولندية تشير إلى مدينة ميخلن، المعروفة بالفرنسية باسم مالين.',
        'meaningHeide': 'هايده = «أرض الخلنج» أو «الأرض البرية المفتوحة»، أي مساحة طبيعية تنمو فيها نباتات الخلنج.',
        'meaningMaasmechelen': 'ماسميخلن = اسم البلدية. تشير كلمة «ماس» إلى نهر الميز، بينما تشير «ميخلن» إلى ميخلن؛ ويُفهم الاسم على أنه «ميخلن الواقعة عند نهر الميز».',
        'overviewTitle': 'المناظر الطبيعية والطبيعة',
        'overview': 'يتكوّن المشهد الطبيعي من مساحات واسعة مغطاة بنبات الخلنج، وتربة رملية، وأشجار الصنوبر، وفسحات مفتوحة. وعندما يزهر الخلنج، يكتسي المكان بدرجات اللون البنفسجي. وتتباين المساحات المفتوحة مع المناطق المشجرة، مما يمنح الزائر إطلالات واسعة على الطبيعة.',
        'accessTitle': 'الدخول : مجاني أم مدفوع ؟',
        'access': '🟢 الدخول إلى المنطقة الطبيعية مجاني. يمكن استخدام مسارات المشي المحددة مجاناً من شروق الشمس حتى غروبها. وقد تكون بعض الجولات الإرشادية أو الخدمات التي يقدمها الشركاء مدفوعة.',
        'historyTitle': 'تاريخ المنطقة',
        'history': 'ارتبط تاريخ منطقة كامبين زمناً طويلاً بالحياة الريفية واستغلال الموارد الطبيعية المحلية. ثم أدى استخراج الرمال والحصى إلى تغيير أجزاء من المنطقة. ومع تطور جهود حماية الطبيعة، أُدرجت هذه الأراضي تدريجياً ضمن منطقة طبيعية محمية، وأصبحت إدارتها تهدف إلى الحفاظ على بيئات الخلنج والتنوع البيولوجي.',
        'didYouKnowTitle': 'هل تعلم ؟',
        'didYouKnow': '🌸 تبلغ أزهار الخلنج عادة أجمل مراحلها من منتصف أغسطس إلى منتصف سبتمبر. وتنطلق سبع حلقات للمشي من المدخل الرئيسي.',
        'photoTipTitle': 'نصيحة للتصوير',
        'photoTip': '📸 التقط الصور في الصباح الباكر أو في نهاية النهار للحصول على ضوء ناعم وإبراز اللون البنفسجي. ضع ممراً أو بعض أشجار الصنوبر في مقدمة الصورة لإضافة العمق. احترم المناطق المحمية ولا تمشِ فوق نباتات الخلنج.',
        'bestMonths': 'أفضل فترات الزيارة ومستويات الازدحام',
        'early': 'بداية الشهر',
        'mid': 'منتصف الشهر',
        'late': 'نهاية الشهر',
        'legendNote': 'تقدير نوعي وليس إحصاءً رسمياً : قد تزداد الزيارات في عطلات نهاية الأسبوع والعطل المدرسية والأيام المشمسة. ويتأثر الإزهار بالطقس.',
        'green': '🟢 أخضر : عادةً أكثر هدوءاً، خاصةً أيام الأسبوع',
        'orange': '🟠 برتقالي : ازدحام متغير أو متوسط',
        'red': '🔴 أحمر : إقبال أكبر غالباً، خاصةً خلال إزهار الخلنج',
        'grey': '⚪ رمادي : هادئة غالباً، لكن الطقس أبرد أو أكثر مطراً',
        'routesTitle': 'مسارات المشي',
        'routes': '• حلقات المشي : تنطلق عدة مسارات محددة من المدخل الرئيسي، وتتراوح أطوالها تقريباً بين 3.1 و12.6 كم.\n\n• المسار الأصفر : نحو 5.6 كم، ويستغرق من ساعة إلى ساعتين.\n\n• المسار الأزرق : نحو 5.1 كم، ويصل إلى نقطة مشاهدة على ارتفاع يقارب 104 أمتار.\n\n• مسار زاندلوبرباد : طريق ممهد بطول 1.5 كم عبر محجر رمال سابق، ومناسب للكراسي المتحركة وعربات الأطفال.',
        'practicalTitle': 'نصائح عملية قبل الزيارة',
        'tips': [
          '👟 ارتدِ أحذية مناسبة؛ فبعض المسارات رملية أو مرتفعة أو تحتوي على درجات.',
          '🌸 لمشاهدة الخلنج البنفسجي، اختر عادة الفترة من منتصف أغسطس إلى منتصف سبتمبر.',
          '💧 أحضر الماء وواقي الشمس في الأيام الحارة.',
          '🧭 اتبع العلامات الملونة للمسار واحسب وقتاً كافياً للمشي.',
          '♿ مسار زاندلوبرباد ممهد بطول 1.5 كم ومناسب للكراسي المتحركة وعربات الأطفال.',
          '🐕 يجب إبقاء الكلاب مقيدة، باستثناء المناطق المخصصة لها.',
          '🅿️ عنوان المدخل الرئيسي : جوزيف سميتسلان 280، 3630 ماسميخلن.',
          '🌿 لا تقطف النباتات والتزم بالمسارات لحماية الطبيعة.',
        ],
        'hoursTitle': 'أوقات الزيارة والدخول',
        'hours': 'يمكن زيارة المنطقة الطبيعية من شروق الشمس حتى غروبها. وهي ليست مرفقاً مغلقاً بساعات افتتاح ثابتة. تحقق من المعلومات الرسمية قبل الزيارة، خاصة عند وجود أعمال أو إغلاقات مؤقتة.',
        'locationTitle': 'نقطة الانطلاق',
        'location': 'مدخل ميخلزه هايده\nجوزيف سميتسلان 280\n3630 ماسميخلن، بلجيكا',
        'photoFallback': 'أضف صورة لمنطقة ميخلزه هايده إلى مجلد الصور في المشروع',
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
        'weatherText': 'Avant de prendre la route, pensez à vérifier la météo : une petite précaution pour profiter pleinement de votre visite.',
        'seasonTitle': 'Quelle saison choisir ?',
        'springTitle': '🌱 Printemps — recommandé',
        'springText': 'Mars à mai : bonne période pour marcher au calme et observer le réveil de la nature. La bruyère n’est pas encore violette. Les chemins peuvent rester humides.',
        'summerTitle': '☀️ Été — recommandé pour la bruyère, plus fréquenté',
        'summerText': 'Juin à août : journées longues et paysages ouverts. La floraison commence généralement en août ; la fin août peut être très demandée. Prévoir eau et protection solaire.',
        'autumnTitle': '🍂 Automne — recommandé pour le calme',
        'autumnText': 'Septembre à novembre : début septembre offre encore souvent la floraison, puis le site devient généralement plus tranquille. Journées plus courtes et risque de pluie ou de boue.',
        'winterTitle': '❄️ Hiver — à choisir selon la météo',
        'winterText': 'Décembre à février : période généralement calme, mais froide, humide et avec peu de lumière. Évitez les longues boucles en cas de gel, de pluie persistante ou de vent fort.',
        'bestText': 'Pour voir les landes violettes : privilégiez la mi-août à la mi-septembre, en sachant que cette période est aussi la plus recherchée. Pour une balade plus tranquille : choisissez plutôt un jour de semaine au printemps ou en octobre, si le temps est sec.',
      },
      'en': {
        'weatherTitle': 'Before setting off',
        'weatherText': 'Before you set off, remember to check the weather — a simple precaution to make the most of your visit.',
        'seasonTitle': 'Which season should you choose ?',
        'springTitle': '🌱 Spring — recommended',
        'springText': 'March to May : a good time for quieter walks and spring nature. The heather is not purple yet. Paths may still be damp.',
        'summerTitle': '☀️ Summer — best for heather, busier',
        'summerText': 'June to August : long days and open landscapes. Heather usually starts blooming in August; late August can be especially popular. Bring water and sun protection.',
        'autumnTitle': '🍂 Autumn — recommended for quieter visits',
        'autumnText': 'September to November : early September often still has heather bloom, then the area generally becomes quieter. Expect shorter days and possible rain or mud.',
        'winterTitle': '❄️ Winter — choose according to the weather',
        'winterText': 'December to February : generally quiet, but cold, wet and with limited daylight. Avoid long loops during frost, persistent rain or strong winds.',
        'bestText': 'For purple heathland, aim for mid-August to mid-September, but expect this to be the most sought-after period too. For a quieter walk, try a dry weekday in spring or October.',
      },
      'nl': {
        'weatherTitle': 'Voor vertrek',
        'weatherText': 'Controleer het weer voordat je vertrekt : een kleine voorzorgsmaatregel om volop van je bezoek te genieten.',
        'seasonTitle': 'Welk seizoen kies je best ?',
        'springTitle': '🌱 Lente — aanbevolen',
        'springText': 'Maart tot mei : een goede periode voor rustig wandelen en de natuur die ontwaakt. De heide is nog niet paars. Paden kunnen vochtig blijven.',
        'summerTitle': '☀️ Zomer — beste voor heidebloei, drukker',
        'summerText': 'Juni tot augustus : lange dagen en open landschappen. De heide begint meestal in augustus te bloeien; eind augustus kan het drukker zijn. Neem water en zonnebescherming mee.',
        'autumnTitle': '🍂 Herfst — aanbevolen voor rust',
        'autumnText': 'September tot november : begin september staat de heide vaak nog in bloei; daarna wordt het doorgaans rustiger. Kortere dagen en kans op regen of modder.',
        'winterTitle': '❄️ Winter — afhankelijk van het weer',
        'winterText': 'December tot februari : meestal rustig, maar koud en nat, met weinig daglicht. Vermijd lange lussen bij vorst, aanhoudende regen of sterke wind.',
        'bestText': 'Voor paarse heide : kies half augustus tot half september, maar weet dat dit ook de populairste periode is. Voor een rustigere wandeling : een droge weekdag in de lente of oktober.',
      },
      'de': {
        'weatherTitle': 'Vor der Abfahrt',
        'weatherText': 'Denken Sie daran, vor der Abfahrt das Wetter zu prüfen – eine kleine Vorsichtsmaßnahme, damit Sie Ihren Besuch genießen können.',
        'seasonTitle': 'Welche Jahreszeit ist geeignet ?',
        'springTitle': '🌱 Frühling — empfehlenswert',
        'springText': 'März bis Mai : gut für ruhigere Spaziergänge und die erwachende Natur. Die Heide ist noch nicht violett. Wege können feucht sein.',
        'summerTitle': '☀️ Sommer — ideal für Heideblüte, stärker besucht',
        'summerText': 'Juni bis August : lange Tage und offene Landschaften. Die Heideblüte beginnt gewöhnlich im August; Ende August ist oft besonders gefragt. Wasser und Sonnenschutz mitnehmen.',
        'autumnTitle': '🍂 Herbst — empfehlenswert für mehr Ruhe',
        'autumnText': 'September bis November : Anfang September blüht die Heide häufig noch; danach wird es meist ruhiger. Kürzere Tage und mögliche Nässe oder Schlamm beachten.',
        'winterTitle': '❄️ Winter — abhängig vom Wetter',
        'winterText': 'Dezember bis Februar : meist ruhig, aber kalt und nass, mit wenig Tageslicht. Lange Rundwege bei Frost, Dauerregen oder starkem Wind vermeiden.',
        'bestText': 'Für violette Heide : Mitte August bis Mitte September wählen, aber dann ist auch am meisten los. Für einen ruhigeren Spaziergang eignet sich ein trockener Wochentag im Frühling oder Oktober.',
      },
      'ar': {
        'weatherTitle': 'قبل الانطلاق',
        'weatherText': 'قبل الانطلاق، تذكّر التحقّق من حالة الطقس؛ خطوة بسيطة تساعدك على الاستمتاع بزيارتك.',
        'seasonTitle': 'ما الفصل الأنسب للزيارة ؟',
        'springTitle': '🌱 الربيع — موصى به',
        'springText': 'من مارس إلى مايو : وقت مناسب للمشي بهدوء ومشاهدة عودة الطبيعة إلى الحياة. لا يكون الخلنج بنفسجياً بعد، وقد تبقى المسارات رطبة.',
        'summerTitle': '☀️ الصيف — الأفضل للخلنج لكنه أكثر ازدحاماً',
        'summerText': 'من يونيو إلى أغسطس : أيام طويلة ومناظر مفتوحة. يبدأ إزهار الخلنج عادةً في أغسطس، وقد تزداد الزيارات في أواخره. أحضر الماء وواقي الشمس.',
        'autumnTitle': '🍂 الخريف — موصى به للهدوء',
        'autumnText': 'من سبتمبر إلى نوفمبر : قد يستمر الإزهار في بداية سبتمبر، ثم تصبح المنطقة أكثر هدوءاً عادةً. انتبه لقصر النهار واحتمال المطر والوحل.',
        'winterTitle': '❄️ الشتاء — اختر الزيارة وفق الطقس',
        'winterText': 'من ديسمبر إلى فبراير : هدوء أكبر عادةً، لكن الطقس بارد ورطب والنهار قصير. تجنّب المسارات الطويلة عند الصقيع أو المطر المستمر أو الرياح القوية.',
        'bestText': 'لمشاهدة الأراضي البنفسجية : اختر الفترة من منتصف أغسطس إلى منتصف سبتمبر، مع العلم أنها أيضاً الفترة الأكثر طلباً. ولزيارة أكثر هدوءاً، اختر يوم عمل جافاً في الربيع أو أكتوبر.',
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
      'assets/5.webp',
      'assets/8.webp',
      'assets/9.webp',
      'assets/10.webp',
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
                          'assets/7.jpg',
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