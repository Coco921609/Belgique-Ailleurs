import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'ouverture.dart';

class PageFondry extends StatefulWidget {
  final String? languageCode;
  final Color themeColor;

  const PageFondry({
    super.key,
    this.languageCode,
    this.themeColor = const Color(0xFF4FA7A0),
  });

  @override
  State<PageFondry> createState() => _PageFondryState();
}

class _PageFondryState extends State<PageFondry> {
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
        'pageTitle': 'Fondry des Chiens – Nismes, Belgique',
        'introTitle': 'Un gouffre spectaculaire au cœur de la Calestienne',
        'intro': 'À Nismes, dans la commune de Viroinval, le Fondry des Chiens dévoile un paysage étonnant : un vaste gouffre calcaire, des parois rocheuses, des pelouses sèches et une végétation rare. Ce site naturel protégé est l’un des paysages géologiques les plus remarquables de Belgique.',
        'notice': '⚠️ Le terrain peut être glissant et les bords du gouffre sont dangereux. Surveillez attentivement les enfants, restez prudents près des falaises et respectez les zones protégées.',
        'similarTitle': 'Des paysages comparables à l’étranger',
        'similar': [{'flag': '🇫🇷', 'name': 'Gorges de la Jonte – France', 'look': 'Falaises calcaires', 'description': 'Des reliefs calcaires sculptés par l’érosion et des paysages rocheux spectaculaires.'}, {'flag': '🇫🇷', 'name': 'Cirque de Navacelles – France', 'look': 'Grandes formations', 'description': 'Un paysage de plateau calcaire profondément entaillé par l’eau.'}, {'flag': '🇬🇧', 'name': 'Cheddar Gorge – Royaume-Uni', 'look': 'Gorge rocheuse', 'description': 'Une gorge calcaire impressionnante façonnée par les phénomènes naturels.'}],
        'photoGalleryTitle': 'Aperçu du Fondry des Chiens',
        'nameMeaningTitle': 'Pourquoi le nom « Fondry des Chiens » ?',
        'nameMeaningIntro': 'Le nom possède une histoire ancienne, mais son origine exacte n’est pas établie avec certitude. Les explications proposées mêlent le passé industriel du site et plusieurs traditions locales.',
        'meaningMechelse': '« Fondry » est généralement rapproché de « fonderie ». La région a connu l’exploitation ancienne du minerai de fer et la récupération de résidus de fonte ; le mot évoquerait donc les anciennes activités métallurgiques.',
        'meaningHeide': 'Pour « des Chiens », une explication locale raconte que des animaux morts étaient autrefois jetés dans certains gouffres. Cette tradition est souvent rapportée, mais elle ne constitue pas une preuve historique définitive.',
        'meaningMaasmechelen': 'Une autre tradition associe le mot « chiens » à un ancien sobriquet injurieux visant des populations considérées comme païennes ou étrangères. On raconte aussi la légende d’un seigneur tombé dans le gouffre avec ses chiens pendant une chasse. Ces récits restent des hypothèses : aucune explication unique n’est unanimement confirmée.',
        'overviewTitle': 'Paysage et nature',
        'overview': 'Le Fondry est une doline spectaculaire creusée dans le calcaire par la dissolution progressive de la roche sous l’action de l’eau de pluie. Ses parois peuvent atteindre une vingtaine de mètres. Le calcaire provient d’un ancien récif corallien datant du Dévonien supérieur. Autour du gouffre, les pelouses calcaires accueillent une flore particulière, notamment des orchidées et des plantes adaptées aux sols secs et chauds.',
        'accessTitle': 'Accès : gratuit ou payant ?',
        'access': '🟢 L’accès au site naturel est gratuit. Le parking et les chemins environnants peuvent dépendre des aménagements locaux. Certaines visites guidées ou activités proposées dans la région peuvent être payantes.',
        'historyTitle': 'Histoire du site',
        'history': 'Le paysage témoigne d’une très longue histoire géologique : le calcaire s’est formé dans un ancien milieu marin, riche en récifs et en organismes fossiles. Plus tard, le minerai de fer et les résidus métallurgiques ont été exploités dans la région, notamment à l’époque ancienne. L’érosion de l’eau a ensuite sculpté les formes du gouffre que l’on observe aujourd’hui.',
        'didYouKnowTitle': 'Saviez-vous ?',
        'didYouKnow': '🪨 Le Fondry des Chiens est parfois surnommé le « Grand Canyon belge ». Le gouffre atteint localement environ 20 mètres de profondeur et constitue un site géologique remarquable de la Calestienne.',
        'photoTipTitle': 'Astuce photo',
        'photoTip': '📸 Pour saisir les reliefs, photographiez depuis les points de vue aménagés en hauteur, puis prenez le temps de cadrer les parois depuis le bas lorsque l’accès est sûr. La lumière douce du matin ou de fin de journée fait ressortir les textures calcaires. Ne vous approchez pas du bord pour obtenir une photo.',
        'bestMonths': 'Périodes de visite et affluence',
        'early': 'Début du mois',
        'mid': 'Milieu du mois',
        'late': 'Fin du mois',
        'legendNote': 'Estimation qualitative, pas un comptage officiel. Les week-ends, vacances et journées ensoleillées peuvent être plus fréquentés.',
        'green': '🟢 Vert : généralement plus calme',
        'orange': '🟠 Orange : fréquentation variable ou modérée',
        'red': '🔴 Rouge : période souvent plus fréquentée',
        'grey': '⚪ Gris : période généralement plus calme',
        'routesTitle': 'Promenades et activités',
        'routes': '• Boucle du Fondry des Chiens : randonnée au départ de Nismes, avec découverte du gouffre.\n\n• Roche aux Faucons : point de vue panoramique accessible par les sentiers du plateau des Abannets.\n\n• Réserve naturelle des Abannets : découverte des pelouses calcaires et de leur biodiversité.\n\n• Village de Nismes : promenade dans le village et découverte des paysages du Viroin.',
        'practicalTitle': 'Conseils pratiques avant la visite',
        'tips': ['🥾 Portez des chaussures de marche avec une bonne adhérence : les roches et les chemins peuvent être glissants.', '⚠️ Gardez une distance de sécurité avec les falaises et surveillez les enfants en permanence.', '🌧️ Évitez de descendre sur les rochers après la pluie si le terrain est glissant.', '🌿 Restez sur les chemins et ne cueillez pas les plantes : le site abrite une flore fragile.', '🐕 Tenez les chiens en laisse et ne les laissez pas courir près des falaises.', '💧 Emportez de l’eau, surtout en été : les pelouses calcaires peuvent être très exposées au soleil.', '🗑️ Repartez avec vos déchets et respectez la tranquillité de la réserve.', '📍 Le site se trouve à Nismes, dans la commune de Viroinval, en province de Namur.'],
        'hoursTitle': 'Horaires et accès',
        'hours': 'Le Fondry des Chiens est un site naturel ouvert, et non une attraction fermée avec une billetterie et des horaires uniques. L’accès peut être modifié temporairement pour des raisons de sécurité ou de protection de la nature. Vérifiez les informations locales avant votre visite.',
        'locationTitle': 'Point de départ',
        'location': 'فونْدري دي شيان\n5670 نيسم – فيرونفال\nمقاطعة نامور، بلجيكا',
        'photoFallback': 'Ajoutez une photo du Fondry des Chiens dans le dossier assets',
      },
      'en': {
        'pageTitle': 'Fondry des Chiens – Nismes, Belgium',
        'introTitle': 'A spectacular limestone chasm in the Calestienne',
        'intro': 'Near Nismes, in the municipality of Viroinval, the Fondry des Chiens reveals an unexpected landscape : a large limestone chasm, rocky walls, dry grasslands and rare plants. This protected natural site is one of Belgium’s most remarkable geological landscapes.',
        'notice': '⚠️ The ground can be slippery and the edges of the chasm are dangerous. Watch children closely, keep a safe distance from cliffs and respect protected areas.',
        'similarTitle': 'Similar landscapes abroad',
        'similar': [{'flag': '🇫🇷', 'name': 'Jonte Gorges – France', 'look': 'Limestone cliffs', 'description': 'Limestone formations shaped by erosion and striking rocky scenery.'}, {'flag': '🇫🇷', 'name': 'Cirque de Navacelles – France', 'look': 'Large landforms', 'description': 'A limestone plateau deeply carved by water.'}, {'flag': '🇬🇧', 'name': 'Cheddar Gorge – United Kingdom', 'look': 'Rocky gorge', 'description': 'An impressive limestone gorge shaped by natural processes.'}],
        'photoGalleryTitle': 'Discover the Fondry des Chiens',
        'nameMeaningTitle': 'Why is it called “Fondry des Chiens” ?',
        'nameMeaningIntro': 'The name has a long history, but its exact origin is not firmly established. Suggested explanations combine the site’s industrial past with several local traditions.',
        'meaningMechelse': '“Fondry” is generally linked to the French word “fonderie” (foundry). The area had an old iron-mining and metalworking history, including the recovery of smelting waste, so the name may refer to former metallurgical activity.',
        'meaningHeide': 'One local explanation says that dead animals were once thrown into some of the chasms. This story is often repeated, but it is not definitive historical proof.',
        'meaningMaasmechelen': 'Another tradition connects “dogs” with an old insulting nickname for people considered pagan or foreign. A further legend tells of a lord who fell into the chasm with his hunting dogs. These remain hypotheses; no single explanation is universally confirmed.',
        'overviewTitle': 'Landscape and nature',
        'overview': 'The Fondry is a striking doline formed in limestone as rainwater slowly dissolves the rock. Its walls reach around 20 metres in places. The limestone comes from an ancient coral reef dating to the Late Devonian. The surrounding calcareous grasslands support distinctive plants, including orchids and species adapted to warm, dry soils.',
        'accessTitle': 'Is admission free ?',
        'access': '🟢 Access to the natural site is free. Parking and nearby paths depend on local facilities. Some guided visits or activities in the region may charge a fee.',
        'historyTitle': 'History of the site',
        'history': 'The landscape tells a long geological story : the limestone formed in an ancient marine environment rich in reefs and fossils. Later, iron ore and metallurgical waste were exploited in the region, including in ancient times. Rainwater erosion gradually sculpted the chasm seen today.',
        'didYouKnowTitle': 'Did you know ?',
        'didYouKnow': '🪨 The Fondry des Chiens is sometimes nicknamed the “Belgian Grand Canyon”. The chasm reaches around 20 metres deep in places and is a remarkable geological site in the Calestienne.',
        'photoTipTitle': 'Photo tip',
        'photoTip': '📸 Capture the landforms from the upper viewpoints, then frame the rock walls from below only where access is safe. Soft morning or late-afternoon light brings out the limestone textures. Never approach the edge for a photograph.',
        'bestMonths': 'Best visiting periods and visitor levels',
        'early': 'Early month',
        'mid': 'Mid-month',
        'late': 'Late month',
        'legendNote': 'Qualitative estimate, not official visitor counts. Weekends, holidays and sunny days may be busier.',
        'green': '🟢 Green : usually quieter',
        'orange': '🟠 Orange : variable or moderate visitor levels',
        'red': '🔴 Red : often busier periods',
        'grey': '⚪ Grey : generally quieter periods',
        'routesTitle': 'Walks and activities',
        'routes': '• Fondry des Chiens loop : a walk from Nismes that visits the chasm.\n\n• Roche aux Faucons : panoramic viewpoint reached by trails across the Abannets plateau.\n\n• Abannets nature reserve : discover calcareous grasslands and their biodiversity.\n\n• Nismes village : explore the village and the landscapes of the Viroin.',
        'practicalTitle': 'Practical tips before your visit',
        'tips': ['🥾 Wear hiking shoes with good grip : rocks and paths can be slippery.', '⚠️ Keep a safe distance from cliffs and supervise children at all times.', '🌧️ Avoid descending onto the rocks after rain if the ground is slippery.', '🌿 Stay on paths and do not pick plants : the site has fragile flora.', '🐕 Keep dogs on a lead and away from cliff edges.', '💧 Bring water, especially in summer when the limestone grasslands can be exposed to strong sun.', '🗑️ Take your rubbish with you and respect the reserve.', '📍 The site is in Nismes, within the municipality of Viroinval, Namur Province.'],
        'hoursTitle': 'Opening and access',
        'hours': 'The Fondry des Chiens is an open natural site, not an enclosed attraction with ticketing and one set of opening hours. Access may be temporarily changed for safety or nature-protection reasons. Check local information before visiting.',
        'locationTitle': 'Starting point',
        'location': 'فونْدري دي شيان\n5670 نيسم – فيرونفال\nمقاطعة نامور، بلجيكا',
        'photoFallback': 'Add a Fondry des Chiens photo to the assets folder',
      },
      'nl': {
        'pageTitle': 'Fondry des Chiens – Nismes, België',
        'introTitle': 'Een indrukwekkende kalkstenen kloof in de Calestienne',
        'intro': 'Bij Nismes, in de gemeente Viroinval, ontdek je een verrassend landschap : een grote kalkstenen kloof, rotswanden, droge graslanden en bijzondere planten. Deze beschermde natuurplek is een van de opmerkelijkste geologische landschappen van België.',
        'notice': '⚠️ De ondergrond kan glad zijn en de randen van de kloof zijn gevaarlijk. Houd kinderen goed in de gaten, blijf op veilige afstand van de rotswanden en respecteer de beschermde zones.',
        'similarTitle': 'Vergelijkbare landschappen in het buitenland',
        'similar': [{'flag': '🇫🇷', 'name': 'Gorges de la Jonte – Frankrijk', 'look': 'Kalksteenkliffen', 'description': 'Kalksteenformaties die door erosie zijn gevormd.'}, {'flag': '🇫🇷', 'name': 'Cirque de Navacelles – Frankrijk', 'look': 'Groot reliëf', 'description': 'Een kalksteenplateau dat diep door water is uitgesleten.'}, {'flag': '🇬🇧', 'name': 'Cheddar Gorge – Verenigd Koninkrijk', 'look': 'Rotskloof', 'description': 'Een indrukwekkende kloof in kalksteen.'}],
        'photoGalleryTitle': 'Ontdek de Fondry des Chiens',
        'nameMeaningTitle': 'Waarom heet het “Fondry des Chiens” ?',
        'nameMeaningIntro': 'De naam heeft een lange geschiedenis, maar de precieze oorsprong staat niet met zekerheid vast. Verklaringen verwijzen naar het industriële verleden en verschillende lokale verhalen.',
        'meaningMechelse': '“Fondry” wordt doorgaans in verband gebracht met het Franse “fonderie” (gieterij). De streek kende oude ijzerwinning en metaalbewerking; de naam zou dus naar vroegere metallurgische activiteiten kunnen verwijzen.',
        'meaningHeide': 'Volgens een lokaal verhaal werden vroeger dode dieren in sommige dolines gegooid. Dit verhaal wordt vaak verteld, maar vormt geen sluitend historisch bewijs.',
        'meaningMaasmechelen': 'Een andere traditie verbindt “honden” met een oude beledigende bijnaam voor mensen die als heidens of vreemd werden beschouwd. Een andere legende vertelt over een heer die tijdens de jacht met zijn honden in de kloof viel. Dit blijven hypotheses : één algemeen aanvaarde verklaring bestaat niet.',
        'overviewTitle': 'Landschap en natuur',
        'overview': 'De Fondry is een indrukwekkende doline in kalksteen, ontstaan doordat regenwater de rots langzaam oplost. De wanden bereiken plaatselijk ongeveer 20 meter. De kalksteen is afkomstig van een oud koraalrif uit het Laat-Devoon. De kalkgraslanden rond de kloof herbergen bijzondere planten, waaronder orchideeën en soorten die aangepast zijn aan warme, droge bodems.',
        'accessTitle': 'Gratis of betalend ?',
        'access': '🟢 De toegang tot de natuurlijke site is gratis. Parkeren en de omliggende paden hangen af van de plaatselijke voorzieningen. Sommige rondleidingen of activiteiten in de regio kunnen betalend zijn.',
        'historyTitle': 'Geschiedenis van de site',
        'history': 'Het landschap vertelt een lang geologisch verhaal : de kalksteen ontstond in een oude zee met riffen en fossielen. Later werden in de streek ijzererts en metallurgische resten ontgonnen, ook in de oudheid. Door erosie met regenwater ontstond geleidelijk de kloof die we vandaag zien.',
        'didYouKnowTitle': 'Wist je dat ?',
        'didYouKnow': '🪨 De Fondry des Chiens wordt soms de “Belgische Grand Canyon” genoemd. De kloof is plaatselijk ongeveer 20 meter diep en is een bijzonder geologisch gebied in de Calestienne.',
        'photoTipTitle': 'Fototip',
        'photoTip': '📸 Fotografeer het reliëf vanaf de uitzichtpunten bovenaan. Maak alleen vanaf veilige plekken foto’s van de rotswanden beneden. Het zachte ochtend- of avondlicht benadrukt de kalksteenstructuur. Kom nooit dicht bij de rand voor een foto.',
        'bestMonths': 'Beste bezoekperiodes en drukte',
        'early': 'Begin van de maand',
        'mid': 'Midden van de maand',
        'late': 'Einde van de maand',
        'legendNote': 'Kwalitatieve schatting, geen officiële bezoekersaantallen. Weekends, vakanties en zonnige dagen kunnen drukker zijn.',
        'green': '🟢 Groen : meestal rustiger',
        'orange': '🟠 Oranje : wisselende of gemiddelde drukte',
        'red': '🔴 Rood : vaak drukkere periodes',
        'grey': '⚪ Grijs : doorgaans rustiger',
        'routesTitle': 'Wandelingen en activiteiten',
        'routes': '• Fondry des Chiens-lus : wandeling vanuit Nismes langs de kloof.\n\n• Roche aux Faucons : panoramisch uitzichtpunt via de paden op het plateau van Abannets.\n\n• Natuurreservaat Abannets : ontdek kalkgraslanden en hun biodiversiteit.\n\n• Dorp Nismes : verken het dorp en de landschappen van de Viroin.',
        'practicalTitle': 'Praktische tips voor je bezoek',
        'tips': ['🥾 Draag wandelschoenen met goede grip : rotsen en paden kunnen glad zijn.', '⚠️ Houd afstand van de klifranden en houd kinderen voortdurend in de gaten.', '🌧️ Daal na regen niet af over de rotsen als de ondergrond glad is.', '🌿 Blijf op de paden en pluk geen planten : de flora is kwetsbaar.', '🐕 Houd honden aan de leiband en uit de buurt van de klifranden.', '💧 Neem water mee, vooral in de zomer wanneer de kalkgraslanden sterk aan de zon zijn blootgesteld.', '🗑️ Neem afval mee en respecteer het natuurgebied.', '📍 De site ligt in Nismes, in de gemeente Viroinval, provincie Namen.'],
        'hoursTitle': 'Openingsuren en toegang',
        'hours': 'De Fondry des Chiens is een open natuurgebied en geen afgesloten attractie met één vast openingsuur. De toegang kan tijdelijk worden aangepast om veiligheids- of natuurbeschermingsredenen. Controleer lokale informatie voor je bezoek.',
        'locationTitle': 'Startpunt',
        'location': 'فونْدري دي شيان\n5670 نيسم – فيرونفال\nمقاطعة نامور، بلجيكا',
        'photoFallback': 'Voeg een foto van de Fondry des Chiens toe aan de map assets',
      },
      'de': {
        'pageTitle': 'Fondry des Chiens – Nismes, Belgien',
        'introTitle': 'Eine beeindruckende Kalksteinschlucht in der Calestienne',
        'intro': 'Bei Nismes in der Gemeinde Viroinval eröffnet sich eine überraschende Landschaft : eine große Kalksteindoline, Felswände, Trockenrasen und besondere Pflanzen. Dieses geschützte Naturgebiet gehört zu den bemerkenswertesten geologischen Landschaften Belgiens.',
        'notice': '⚠️ Der Boden kann rutschig sein und die Ränder der Schlucht sind gefährlich. Beaufsichtigen Sie Kinder, halten Sie Abstand zu den Felsabbrüchen und beachten Sie die Schutzgebiete.',
        'similarTitle': 'Ähnliche Landschaften im Ausland',
        'similar': [{'flag': '🇫🇷', 'name': 'Schluchten der Jonte – Frankreich', 'look': 'Kalksteinfelsen', 'description': 'Durch Erosion geformte Kalksteinlandschaften.'}, {'flag': '🇫🇷', 'name': 'Cirque de Navacelles – Frankreich', 'look': 'Große Felsformen', 'description': 'Ein Kalksteinplateau, das tief vom Wasser eingeschnitten wurde.'}, {'flag': '🇬🇧', 'name': 'Cheddar Gorge – Vereinigtes Königreich', 'look': 'Felsenschlucht', 'description': 'Eine beeindruckende Schlucht aus Kalkstein.'}],
        'photoGalleryTitle': 'Einblick in den Fondry des Chiens',
        'nameMeaningTitle': 'Warum heißt es „Fondry des Chiens“ ?',
        'nameMeaningIntro': 'Der Name hat eine lange Geschichte, seine genaue Herkunft ist jedoch nicht zweifelsfrei geklärt. Die Erklärungen verbinden die industrielle Vergangenheit mit mehreren lokalen Überlieferungen.',
        'meaningMechelse': '„Fondry“ wird meist mit dem französischen Wort „fonderie“ (Gießerei) in Verbindung gebracht. Die Gegend war von früher Eisengewinnung und Metallverarbeitung geprägt; der Name könnte auf diese Tätigkeiten hinweisen.',
        'meaningHeide': 'Eine lokale Erzählung besagt, dass früher tote Tiere in manche Dolinen geworfen wurden. Diese Geschichte wird häufig weitergegeben, ist aber kein endgültiger historischer Beweis.',
        'meaningMaasmechelen': 'Eine andere Überlieferung verbindet „Hunde“ mit einem alten Schimpfnamen für Menschen, die als heidnisch oder fremd galten. Eine weitere Legende erzählt von einem Herrn, der bei einer Jagd mit seinen Hunden in die Schlucht stürzte. Dies sind Hypothesen; eine allgemein bestätigte Erklärung gibt es nicht.',
        'overviewTitle': 'Landschaft und Natur',
        'overview': 'Der Fondry ist eine eindrucksvolle Doline im Kalkstein, die entstand, als Regenwasser das Gestein langsam auflöste. Die Felswände erreichen stellenweise etwa 20 Meter. Der Kalkstein stammt von einem alten Korallenriff aus dem Oberdevon. Die umliegenden Kalkmagerrasen beherbergen besondere Pflanzen, darunter Orchideen und Arten, die an warme, trockene Böden angepasst sind.',
        'accessTitle': 'Kostenlos oder kostenpflichtig ?',
        'access': '🟢 Der Zugang zum Naturgebiet ist kostenlos. Parkplätze und Wege hängen von den örtlichen Einrichtungen ab. Einige Führungen oder Aktivitäten in der Region können kostenpflichtig sein.',
        'historyTitle': 'Geschichte des Ortes',
        'history': 'Die Landschaft erzählt eine lange geologische Geschichte : Der Kalkstein entstand in einer urzeitlichen Meeresumgebung mit Riffen und Fossilien. Später wurden in der Region Eisenerz und metallurgische Rückstände abgebaut, auch in der Antike. Durch die Erosion des Regenwassers entstand allmählich die heutige Doline.',
        'didYouKnowTitle': 'Schon gewusst ?',
        'didYouKnow': '🪨 Der Fondry des Chiens wird manchmal als „belgischer Grand Canyon“ bezeichnet. Die Doline ist stellenweise etwa 20 Meter tief und ein bemerkenswerter geologischer Ort der Calestienne.',
        'photoTipTitle': 'Fototipp',
        'photoTip': '📸 Fotografieren Sie die Felsformen von den Aussichtspunkten oberhalb. Bilder der Felswände von unten nur dort aufnehmen, wo der Zugang sicher ist. Weiches Morgen- oder Abendlicht hebt die Kalksteinstrukturen hervor. Gehen Sie für ein Foto niemals nahe an den Rand.',
        'bestMonths': 'Beste Besuchszeiten und Besucheraufkommen',
        'early': 'Monatsanfang',
        'mid': 'Monatsmitte',
        'late': 'Monatsende',
        'legendNote': 'Qualitative Einschätzung, keine offiziellen Besucherzahlen. Wochenenden, Ferien und sonnige Tage können stärker besucht sein.',
        'green': '🟢 Grün : meist ruhiger',
        'orange': '🟠 Orange : wechselnder oder mäßiger Andrang',
        'red': '🔴 Rot : oft stärker besucht',
        'grey': '⚪ Grau : normalerweise ruhiger',
        'routesTitle': 'Wanderungen und Aktivitäten',
        'routes': '• Rundweg Fondry des Chiens : Wanderung ab Nismes zur Doline.\n\n• Roche aux Faucons : Aussichtspunkt über die Wege des Abannets-Plateaus.\n\n• Naturschutzgebiet Abannets : Kalkmagerrasen und ihre Artenvielfalt entdecken.\n\n• Dorf Nismes : das Dorf und die Landschaften des Viroin erkunden.',
        'practicalTitle': 'Praktische Tipps für den Besuch',
        'tips': ['🥾 Tragen Sie Wanderschuhe mit gutem Profil : Felsen und Wege können rutschig sein.', '⚠️ Halten Sie Abstand zu den Klippen und beaufsichtigen Sie Kinder ständig.', '🌧️ Steigen Sie nach Regen nicht auf die Felsen hinab, wenn der Untergrund rutschig ist.', '🌿 Bleiben Sie auf den Wegen und pflücken Sie keine Pflanzen : Die Flora ist empfindlich.', '🐕 Hunde an der Leine führen und von den Felskanten fernhalten.', '💧 Nehmen Sie Wasser mit, besonders im Sommer bei starker Sonneneinstrahlung.', '🗑️ Nehmen Sie Ihren Abfall mit und respektieren Sie das Schutzgebiet.', '📍 Der Ort liegt in Nismes, Gemeinde Viroinval, Provinz Namur.'],
        'hoursTitle': 'Öffnungszeiten und Zugang',
        'hours': 'Der Fondry des Chiens ist ein frei zugängliches Naturgebiet und keine umzäunte Attraktion mit einheitlichen Öffnungszeiten. Der Zugang kann aus Sicherheits- oder Naturschutzgründen vorübergehend geändert werden. Informieren Sie sich vor dem Besuch vor Ort.',
        'locationTitle': 'Ausgangspunkt',
        'location': 'فونْدري دي شيان\n5670 نيسم – فيرونفال\nمقاطعة نامور، بلجيكا',
        'photoFallback': 'Fügen Sie ein Foto des Fondry des Chiens im Ordner assets hinzu',
      },
      'ar': {
        'pageTitle': 'فونْدري دي شيان – نيسم، بلجيكا',
        'introTitle': 'هوة كلسية مذهلة في قلب منطقة كاليستيان',
        'intro': 'بالقرب من قرية نيسم، في بلدية فيرونفال، يكشف موقع فونْدري دي شيان عن منظر طبيعي مدهش : هوة كلسية واسعة وجدران صخرية ومروج جافة ونباتات نادرة. ويُعد هذا الموقع الطبيعي المحمي من أبرز المواقع الجيولوجية في بلجيكا.',
        'notice': '⚠️ قد تكون الأرض زلقة وحواف الهوة خطرة. راقبوا الأطفال جيداً، وابتعدوا عن حواف المنحدرات واحترموا المناطق المحمية.',
        'similarTitle': 'مناظر طبيعية مشابهة في الخارج',
        'similar': [{'flag': '🇫🇷', 'name': 'خوانق جونت – فرنسا', 'look': 'منحدرات كلسية', 'description': 'تكوينات كلسية نحتتها عوامل التعرية.'}, {'flag': '🇫🇷', 'name': 'سيرك نافاسيل – فرنسا', 'look': 'تضاريس واسعة', 'description': 'هضبة كلسية شقّتها المياه بعمق.'}, {'flag': '🇬🇧', 'name': 'خوانق تشيدر – المملكة المتحدة', 'look': 'مضيق صخري', 'description': 'مضيق كلسي مدهش تشكّل بفعل الطبيعة.'}],
        'photoGalleryTitle': 'اكتشفوا فونْدري دي شيان',
        'nameMeaningTitle': 'لماذا سُمّي المكان «فونْدري دي شيان» ؟',
        'nameMeaningIntro': 'للاسم تاريخ طويل، لكن أصله الدقيق غير محسوم. وتربط التفسيرات المتداولة بين الماضي الصناعي للموقع وعدة روايات محلية.',
        'meaningMechelse': 'يُربط الجزء الأول من الاسم عادةً بكلمة «المسبك»، أي المكان الذي تُصهر فيه المعادن. فقد عرفت المنطقة استخراج الحديد ومعالجة المعادن قديماً، وربما يشير الاسم إلى تلك الأنشطة الصناعية.',
        'meaningHeide': 'أما الجزء الذي يعني «الكلاب»، فتقول إحدى الروايات المحلية إن الحيوانات النافقة كانت تُلقى قديماً في بعض الحفر الطبيعية. وتتكرر هذه الحكاية، لكنها لا تشكل دليلاً تاريخياً قاطعاً.',
        'meaningMaasmechelen': 'يربط تفسير آخر كلمة «الكلاب» بلقب مهين قديم أُطلق على أناس اعتُبروا وثنيين أو غرباء. وتروي أسطورة أخرى أن أحد النبلاء سقط في الهوة مع كلابه أثناء الصيد. تبقى هذه روايات واحتمالات، ولا يوجد تفسير واحد مؤكد ومتفق عليه.',
        'overviewTitle': 'الطبيعة والتضاريس',
        'overview': 'هذه الهوة منخفض طبيعي كلسي تشكّل عندما أذابت مياه الأمطار الصخور تدريجياً. ويبلغ عمقها نحو 20 متراً في بعض المواضع. يعود الحجر الكلسي إلى شعاب مرجانية قديمة من العصر الديفوني المتأخر. وتضم المروج الكلسية المحيطة نباتات مميزة، منها أزهار السحلبية وأنواع تتكيف مع التربة الدافئة والجافة.',
        'accessTitle': 'هل الدخول مجاني ؟',
        'access': '🟢 الدخول إلى الموقع الطبيعي مجاني. أما مواقف السيارات والمسارات المحيطة فتتوقف على التجهيزات المحلية. وقد تكون بعض الجولات الإرشادية والأنشطة في المنطقة مدفوعة.',
        'historyTitle': 'تاريخ الموقع',
        'history': 'يحكي المشهد تاريخاً جيولوجياً طويلاً : تكوّن الحجر الكلسي في بيئة بحرية قديمة غنية بالشعاب والمستحاثات. ثم استُخرج خام الحديد وبقايا المعالجة المعدنية في المنطقة، بما في ذلك في العصور القديمة. وبعد ذلك نحتت مياه الأمطار الهوة التي نراها اليوم.',
        'didYouKnowTitle': 'هل تعلم ؟',
        'didYouKnow': '🪨 يُلقّب فونْدري دي شيان أحياناً بـ«الأخدود العظيم البلجيكي». ويصل عمق الهوة في بعض المواضع إلى نحو 20 متراً، وهي موقع جيولوجي مميز في منطقة كاليستيان.',
        'photoTipTitle': 'نصيحة للتصوير',
        'photoTip': '📸 التقط الصور من نقاط المشاهدة العلوية، وصوّر الجدران الصخرية من الأسفل فقط حيث يكون الوصول آمناً. يبرز ضوء الصباح أو آخر النهار تفاصيل الحجر الكلسي. لا تقترب من الحافة من أجل صورة.',
        'bestMonths': 'أفضل فترات الزيارة ومستوى الازدحام',
        'early': 'بداية الشهر',
        'mid': 'منتصف الشهر',
        'late': 'نهاية الشهر',
        'legendNote': 'تقدير نوعي وليس أعداد زوار رسمية. قد تكون عطلات نهاية الأسبوع والإجازات والأيام المشمسة أكثر ازدحاماً.',
        'green': '🟢 أخضر : هدوء نسبي عادةً',
        'orange': '🟠 برتقالي : ازدحام متغير أو متوسط',
        'red': '🔴 أحمر : فترات أكثر ازدحاماً غالباً',
        'grey': '⚪ رمادي : أهدأ عادةً',
        'routesTitle': 'المشي والأنشطة',
        'routes': '• مسار فونْدري دي شيان : نزهة انطلاقاً من نيسم لاكتشاف الهوة.\n\n• صخرة الصقور : نقطة مشاهدة بانورامية عبر مسارات هضبة أبانّيه.\n\n• محمية أبانّيه الطبيعية : اكتشاف المروج الكلسية وتنوعها الحيوي.\n\n• قرية نيسم : جولة في القرية واكتشاف مناظر وادي فيروا.',
        'practicalTitle': 'نصائح عملية قبل الزيارة',
        'tips': ['🥾 ارتدِ أحذية مشي ذات نعل مانع للانزلاق؛ فقد تكون الصخور والمسارات زلقة.', '⚠️ ابتعد عن حواف المنحدرات وراقب الأطفال باستمرار.', '🌧️ تجنب النزول فوق الصخور بعد المطر إذا كانت الأرض زلقة.', '🌿 التزم بالمسارات ولا تقطف النباتات، فالنباتات هنا حساسة.', '🐕 أبقِ الكلاب مقيدة وبعيدة عن حواف المنحدرات.', '💧 أحضر الماء، خصوصاً في الصيف حيث تتعرض المروج الكلسية للشمس مباشرة.', '🗑️ خذ نفاياتك معك واحترم المحمية الطبيعية.', '📍 يقع الموقع في نيسم، ضمن بلدية فيرونفال، مقاطعة نامور.'],
        'hoursTitle': 'ساعات الزيارة والدخول',
        'hours': 'فونْدري دي شيان موقع طبيعي مفتوح، وليس مرفقاً مغلقاً بتذاكر وساعات موحدة. قد يتغير الوصول مؤقتاً لأسباب تتعلق بالسلامة أو حماية الطبيعة. تحقق من المعلومات المحلية قبل الزيارة.',
        'locationTitle': 'نقطة الانطلاق',
        'location': 'فونْدري دي شيان\n5670 نيسم – فيرونفال\nمقاطعة نامور، بلجيكا',
        'photoFallback': 'أضف صورة لموقع فونْدري دي شيان إلى مجلد الصور في التطبيق',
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
        'weatherText': 'Avant de visiter le gouffre, vérifiez la météo : après la pluie, les rochers et les chemins peuvent devenir glissants. En été, prévoyez de l’eau et une protection solaire.',
        'seasonTitle': 'Quelle saison choisir ?',
        'springTitle': '🌱 Printemps — recommandé',
        'springText': 'Mars à mai : les températures sont souvent agréables pour marcher et observer la flore. Les sentiers peuvent toutefois rester humides après les pluies.',
        'summerTitle': '☀️ Été — idéal pour les activités, plus fréquenté',
        'summerText': 'Juin à août : les journées sont longues et les pelouses calcaires sont souvent baignées de soleil. Le site peut être plus fréquenté ; prévoyez de l’eau et évitez les heures les plus chaudes.',
        'autumnTitle': '🍂 Automne — recommandé pour les paysages',
        'autumnText': 'Septembre à novembre : la lumière met en valeur les reliefs et les couleurs changent. Attention aux feuilles mouillées et aux rochers glissants.',
        'winterTitle': '❄️ Hiver — pour une ambiance paisible',
        'winterText': 'Décembre à février : ambiance plus calme, mais le gel, la boue et l’humidité peuvent rendre les accès délicats.',
        'bestText': 'Le printemps et le début de l’automne offrent souvent de bonnes conditions pour la randonnée et l’observation des plantes. En été, visitez plutôt le matin ou en fin de journée.',
      },
      'en': {
        'weatherTitle': 'Before setting off',
        'weatherText': 'Before visiting the chasm, check the weather : after rain, rocks and paths can become slippery. In summer, bring water and sun protection.',
        'seasonTitle': 'Which season should you choose ?',
        'springTitle': '🌱 Spring — recommended',
        'springText': 'March to May : temperatures are often pleasant for walking and observing the flora. Trails may still be damp after rain.',
        'summerTitle': '☀️ Summer — best for activities, busier',
        'summerText': 'June to August : days are long and the limestone grasslands are often sunny. The site may be busier; bring water and avoid the hottest hours.',
        'autumnTitle': '🍂 Autumn — recommended for scenery',
        'autumnText': 'September to November : soft light highlights the landforms and the colours change. Watch for wet leaves and slippery rocks.',
        'winterTitle': '❄️ Winter — for a peaceful atmosphere',
        'winterText': 'December to February : a quieter atmosphere, but frost, mud and damp conditions can make access difficult.',
        'bestText': 'Spring and early autumn often offer good conditions for walking and observing plants. In summer, visit in the morning or late afternoon.',
      },
      'nl': {
        'weatherTitle': 'Voor vertrek',
        'weatherText': 'Controleer het weer voordat je de kloof bezoekt : na regen kunnen rotsen en paden glad worden. Neem in de zomer water en zonnebescherming mee.',
        'seasonTitle': 'Welk seizoen kies je best ?',
        'springTitle': '🌱 Lente — aanbevolen',
        'springText': 'Maart tot mei : de temperaturen zijn vaak aangenaam om te wandelen en planten te bekijken. Na regen kunnen de paden nog vochtig zijn.',
        'summerTitle': '☀️ Zomer — ideaal voor activiteiten, drukker',
        'summerText': 'Juni tot augustus : lange dagen en veel zon op de kalkgraslanden. Het kan drukker zijn; neem water mee en vermijd de heetste uren.',
        'autumnTitle': '🍂 Herfst — aanbevolen voor het landschap',
        'autumnText': 'September tot november : het zachte licht benadrukt het reliëf en de kleuren veranderen. Let op natte bladeren en gladde rotsen.',
        'winterTitle': '❄️ Winter — voor een rustige sfeer',
        'winterText': 'December tot februari : meestal rustiger, maar vorst, modder en vocht kunnen de toegang moeilijk maken.',
        'bestText': 'De lente en het begin van de herfst bieden vaak goede omstandigheden om te wandelen en planten te bekijken. Bezoek de site in de zomer liever ’s ochtends of later op de dag.',
      },
      'de': {
        'weatherTitle': 'Vor der Abfahrt',
        'weatherText': 'Prüfen Sie vor dem Besuch der Doline das Wetter : Nach Regen können Felsen und Wege rutschig sein. Nehmen Sie im Sommer Wasser und Sonnenschutz mit.',
        'seasonTitle': 'Welche Jahreszeit ist geeignet ?',
        'springTitle': '🌱 Frühling — empfehlenswert',
        'springText': 'März bis Mai : Die Temperaturen sind oft angenehm zum Wandern und Beobachten der Pflanzen. Nach Regen können die Wege noch feucht sein.',
        'summerTitle': '☀️ Sommer — ideal für Aktivitäten, stärker besucht',
        'summerText': 'Juni bis August : lange Tage und viel Sonne auf den Kalkmagerrasen. Es kann voller werden; nehmen Sie Wasser mit und meiden Sie die heißesten Stunden.',
        'autumnTitle': '🍂 Herbst — empfehlenswert für die Landschaft',
        'autumnText': 'September bis November : Das weiche Licht hebt die Geländeformen hervor und die Farben verändern sich. Achten Sie auf nasses Laub und rutschige Felsen.',
        'winterTitle': '❄️ Winter — für eine ruhige Atmosphäre',
        'winterText': 'Dezember bis Februar : meist ruhiger, doch Frost, Schlamm und Nässe können den Zugang erschweren.',
        'bestText': 'Frühling und Frühherbst bieten oft gute Bedingungen zum Wandern und Beobachten der Pflanzen. Besuchen Sie den Ort im Sommer lieber morgens oder am späten Nachmittag.',
      },
      'ar': {
        'weatherTitle': 'قبل الانطلاق',
        'weatherText': 'تحقق من الطقس قبل زيارة الهوة؛ فبعد المطر قد تصبح الصخور والمسارات زلقة. في الصيف أحضر الماء ووسائل الحماية من الشمس.',
        'seasonTitle': 'ما الفصل الأنسب للزيارة ؟',
        'springTitle': '🌱 الربيع — موصى به',
        'springText': 'من مارس إلى مايو : تكون درجات الحرارة غالباً مناسبة للمشي ومشاهدة النباتات، لكن المسارات قد تبقى رطبة بعد المطر.',
        'summerTitle': '☀️ الصيف — الأفضل للأنشطة لكنه أكثر ازدحاماً',
        'summerText': 'من يونيو إلى أغسطس : الأيام طويلة وتتعرض المروج الكلسية للشمس. قد يزداد عدد الزوار؛ أحضر الماء وتجنب ساعات الحر الشديد.',
        'autumnTitle': '🍂 الخريف — موصى به لجمال المناظر',
        'autumnText': 'من سبتمبر إلى نوفمبر : يبرز الضوء الهادئ تفاصيل التضاريس وتتغير الألوان. انتبه للأوراق المبللة والصخور الزلقة.',
        'winterTitle': '❄️ الشتاء — لأجواء هادئة',
        'winterText': 'من ديسمبر إلى فبراير : الأجواء أهدأ، لكن الصقيع والطين والرطوبة قد تجعل الوصول صعباً.',
        'bestText': 'يوفر الربيع وبداية الخريف غالباً ظروفاً جيدة للمشي ومشاهدة النباتات. في الصيف يُفضّل الزيارة صباحاً أو في آخر النهار.',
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
      'assets/16.jpg',
      'assets/17.jpg',
      'assets/18.webp',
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
                          'assets/19.webp',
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