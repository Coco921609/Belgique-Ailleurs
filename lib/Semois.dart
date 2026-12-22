import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'ouverture.dart';

class PageSemois extends StatefulWidget {
  final String? languageCode;
  final Color themeColor;

  const PageSemois({
    super.key,
    this.languageCode,
    this.themeColor = const Color(0xFF4FA7A0),
  });

  @override
  State<PageSemois> createState() => _PageSemoisState();
}

class _PageSemoisState extends State<PageSemois> {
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
        'pageTitle': 'Vallée de la Semois – Ardenne belge',
        'introTitle': 'La Semois : une rivière au cœur des paysages ardennais',
        'intro': 'Au sud de la Belgique, la Semois serpente entre forêts, collines, villages de caractère et prairies. Ses grands méandres, ses panoramas et ses rives offrent un terrain idéal pour les promenades, le vélo et les activités sur l’eau.',
        'notice': '⚠️ Respectez les sentiers balisés et les consignes locales. En période de chasse ou de travaux forestiers, certains chemins peuvent être temporairement fermés. Avant une activité sur l’eau, vérifiez le niveau de la rivière et les conditions de navigation.',
        'similarTitle': 'Des paysages similaires à l’étranger',
        'similar': [
          {'flag': '🇫🇷', 'name': 'Vallée de la Meuse – France', 'look': 'Méandres et falaises', 'description': 'Une vallée fluviale aux paysages boisés, villages et points de vue remarquables.'},
          {'flag': '🇱🇺', 'name': 'Vallée de la Sûre – Luxembourg', 'look': 'Rivières et forêts', 'description': 'Des vallées verdoyantes, des sentiers et des villages au cœur d’un relief vallonné.'},
          {'flag': '🇩🇪', 'name': 'Vallée de la Moselle – Allemagne', 'look': 'Rivière et collines', 'description': 'Un paysage de rivière sinueuse entourée de coteaux et de villages pittoresques.'},
        ],
        'photoGalleryTitle': 'Aperçu des paysages de la Semois',
        'nameMeaningTitle': 'Que signifie le nom « Semois » ?',
        'nameMeaningIntro': 'La Semois est le nom de la rivière qui traverse le sud de la Belgique avant de rejoindre la Meuse en France.',
        'meaningMechelse': 'La rivière prend sa source à Arlon, en province de Luxembourg belge.',
        'meaningHeide': 'Elle traverse notamment la Gaume et l’Ardenne méridionale, en dessinant de nombreux méandres.',
        'meaningMaasmechelen': 'Après avoir franchi la frontière française, son cours est généralement appelé Semoy.',
        'overviewTitle': 'Paysage et nature',
        'overview': 'La vallée associe des forêts anciennes et des versants boisés, des zones humides, des prairies et des villages construits près de la rivière. Les points de vue en hauteur révèlent les boucles de la Semois, tandis que les berges permettent de découvrir le paysage au fil de l’eau.',
        'accessTitle': 'Accès : gratuit ou payant ?',
        'access': '🟢 Les paysages, villages et nombreux points de vue accessibles à pied sont en accès libre. Les activités encadrées, locations de kayak, visites et certains services peuvent être payants. Les conditions varient selon le lieu et le prestataire.',
        'historyTitle': 'Histoire de la vallée',
        'history': 'La Semois a longtemps structuré la vie des villages riverains. La vallée est marquée par les activités rurales, la forêt, les anciens séchoirs à tabac et les constructions traditionnelles en schiste. Aujourd’hui, son patrimoine naturel et culturel est mis en valeur par le Parc national de la Vallée de la Semois et les acteurs touristiques locaux.',
        'didYouKnowTitle': 'Saviez-vous ?',
        'didYouKnow': '🌿 Le Tombeau du Géant, près de Bouillon et Botassart, est l’un des panoramas emblématiques de la vallée : la rivière dessine une grande boucle autour d’un massif boisé.',
        'photoTipTitle': 'Astuce photo',
        'photoTip': '📸 Pour photographier les méandres, privilégiez les belvédères comme le Tombeau du Géant ou le panorama de Frahan à Rochehaut. La lumière du matin et de fin de journée souligne les reliefs et les brumes. Restez sur les zones aménagées.',
        'bestMonths': 'Périodes de visite et affluence',
        'early': 'Début du mois',
        'mid': 'Milieu du mois',
        'late': 'Fin du mois',
        'legendNote': 'Estimation qualitative, pas un comptage officiel. L’affluence dépend des week-ends, vacances, événements et conditions météo ; elle varie aussi d’un village à l’autre.',
        'green': '🟢 Vert : généralement plus calme',
        'orange': '🟠 Orange : fréquentation variable ou modérée',
        'red': '🔴 Rouge : période souvent plus fréquentée',
        'grey': '⚪ Gris : période généralement plus calme, météo parfois moins favorable',
        'routesTitle': 'Promenades et activités',
        'routes': '• Tombeau du Géant : panorama emblématique à Botassart, près de Bouillon.\n\n• Point de vue de Frahan : vue sur la boucle de la Semois depuis Rochehaut.\n\n• Bouillon et Cordemois : promenades le long des rives et découverte du patrimoine.\n\n• Kayak et canoë : plusieurs descentes sont proposées selon le niveau de la rivière et les conditions de navigation.\n\n• Randonnée et vélo : nombreux itinéraires balisés dans les forêts et les villages de la vallée.',
        'practicalTitle': 'Conseils pratiques avant la visite',
        'tips': [
          '🥾 Portez des chaussures adaptées : les sentiers peuvent être escarpés, boueux ou glissants.',
          '🌦️ Vérifiez la météo avant le départ, surtout pour les randonnées sur les crêtes et les activités nautiques.',
          '🚣 Pour le kayak, renseignez-vous sur le niveau de la rivière, les conditions de navigation et les consignes du prestataire.',
          '🧭 Suivez les balises et prévoyez suffisamment de temps pour les dénivelés.',
          '🐕 Tenez votre chien en laisse lorsque cela est demandé et respectez les zones protégées.',
          '🌲 En période de chasse ou de travaux forestiers, vérifiez les éventuelles fermetures de chemins.',
          '🗑️ Repartez avec vos déchets et respectez la tranquillité de la faune.',
          '📍 La vallée est étendue : choisissez un village ou un point de vue comme point de départ avant de préparer votre itinéraire.',
        ],
        'hoursTitle': 'Horaires et accès',
        'hours': 'La vallée est un vaste territoire naturel et habité, et non un site fermé avec des horaires uniques. Les accès aux sentiers, belvédères, activités et parkings dépendent de chaque commune et de chaque prestataire. Vérifiez les informations locales avant votre visite.',
        'locationTitle': 'Point de départ',
        'location': 'La vallée s’étend notamment autour de Bouillon, Vresse-sur-Semois, Florenville, Chiny et Herbeumont. Choisissez votre point de départ selon les paysages et activités souhaités.',
        'photoFallback': 'Ajoutez une photo de la vallée de la Semois dans les assets',
      },
      'en': {
        'pageTitle': 'Semois Valley – Belgian Ardennes',
        'introTitle': 'The Semois : a river at the heart of the Ardennes',
        'intro': 'In southern Belgium, the Semois winds through forests, hills, characterful villages and meadows. Its sweeping bends, viewpoints and riverbanks make the valley ideal for walks, cycling and water activities.',
        'notice': '⚠️ Stay on marked trails and follow local instructions. Some paths may close temporarily during hunting seasons or forestry work. Before water activities, check river levels and navigation conditions.',
        'similarTitle': 'Similar landscapes abroad',
        'similar': [
          {'flag': '🇫🇷', 'name': 'Meuse Valley – France', 'look': 'River bends and cliffs', 'description': 'A wooded river valley with villages and remarkable viewpoints.'},
          {'flag': '🇱🇺', 'name': 'Sûre Valley – Luxembourg', 'look': 'Rivers and forests', 'description': 'Green valleys, walking trails and villages in rolling countryside.'},
          {'flag': '🇩🇪', 'name': 'Moselle Valley – Germany', 'look': 'River and hills', 'description': 'A winding river landscape surrounded by slopes and picturesque villages.'},
        ],
        'photoGalleryTitle': 'A glimpse of the Semois Valley',
        'nameMeaningTitle': 'What does “Semois” mean ?',
        'nameMeaningIntro': 'Semois is the name of the river flowing through southern Belgium before joining the Meuse in France.',
        'meaningMechelse': 'The river rises in Arlon, in the Belgian province of Luxembourg.',
        'meaningHeide': 'It flows through the Gaume and southern Ardennes, forming many bends along the way.',
        'meaningMaasmechelen': 'After crossing into France, the river is generally known as the Semoy.',
        'overviewTitle': 'Landscape and nature',
        'overview': 'The valley combines ancient forests and wooded slopes, wetlands, meadows and villages built close to the river. High viewpoints reveal the Semois bends, while riverside paths let visitors discover the scenery at water level.',
        'accessTitle': 'Admission : free or paid ?',
        'access': '🟢 The landscapes, villages and many walking viewpoints are freely accessible. Guided activities, kayak rentals, visits and some services may charge a fee. Conditions vary by location and provider.',
        'historyTitle': 'History of the valley',
        'history': 'The Semois has long shaped life in the riverside villages. The valley’s heritage reflects rural activities, forestry, traditional slate buildings and former tobacco drying sheds. Today, its natural and cultural heritage is promoted by the Semois Valley National Park and local tourism organisations.',
        'didYouKnowTitle': 'Did you know ?',
        'didYouKnow': '🌿 The Giant’s Tomb (Tombeau du Géant), near Bouillon and Botassart, is one of the valley’s best-known viewpoints : the river forms a large loop around a wooded hill.',
        'photoTipTitle': 'Photo tip',
        'photoTip': '📸 To photograph the river bends, try viewpoints such as Tombeau du Géant or the Frahan panorama from Rochehaut. Morning and late-afternoon light bring out the hills and mist. Stay in designated areas.',
        'bestMonths': 'Best visiting periods and visitor levels',
        'early': 'Early month',
        'mid': 'Mid-month',
        'late': 'Late month',
        'legendNote': 'Qualitative estimate, not official visitor counts. Visitor levels depend on weekends, holidays, events and weather, and vary from village to village.',
        'green': '🟢 Green : usually quieter',
        'orange': '🟠 Orange : variable or moderate visitor levels',
        'red': '🔴 Red : often busier periods',
        'grey': '⚪ Grey : generally quieter, with potentially less favourable weather',
        'routesTitle': 'Walks and activities',
        'routes': '• Tombeau du Géant : iconic viewpoint at Botassart, near Bouillon.\n\n• Frahan viewpoint : views over a bend in the Semois from Rochehaut.\n\n• Bouillon and Cordemois : riverside walks and heritage discoveries.\n\n• Kayaking and canoeing : several trips are offered depending on river levels and navigation conditions.\n\n• Hiking and cycling : many marked routes cross the forests and villages of the valley.',
        'practicalTitle': 'Practical tips before your visit',
        'tips': [
          '🥾 Wear suitable footwear : trails can be steep, muddy or slippery.',
          '🌦️ Check the weather before setting off, especially for ridge walks and water activities.',
          '🚣 For kayaking, check river levels, navigation conditions and the provider’s instructions.',
          '🧭 Follow trail markers and allow enough time for the climbs.',
          '🐕 Keep dogs on a lead where required and respect protected areas.',
          '🌲 Check for temporary trail closures during hunting seasons or forestry work.',
          '🗑️ Take your rubbish with you and respect wildlife.',
          '📍 The valley is extensive : choose a village or viewpoint as your starting point before planning your route.',
        ],
        'hoursTitle': 'Opening and access',
        'hours': 'The valley is a large natural and inhabited area, not an enclosed attraction with one set of opening hours. Access to trails, viewpoints, activities and car parks depends on each municipality and provider. Check local information before visiting.',
        'locationTitle': 'Starting point',
        'location': 'The valley extends around places including Bouillon, Vresse-sur-Semois, Florenville, Chiny and Herbeumont. Choose your starting point according to the scenery and activities you want.',
        'photoFallback': 'Add a Semois Valley photo to the assets folder',
      },
      'nl': {
        'pageTitle': 'Semoisvallei – Belgische Ardennen',
        'introTitle': 'De Semois : een rivier in het hart van de Ardennen',
        'intro': 'In het zuiden van België slingert de Semois langs bossen, heuvels, karaktervolle dorpen en weiden. De grote rivierbochten, uitzichtpunten en oevers maken de vallei ideaal om te wandelen, fietsen en activiteiten op het water te beleven.',
        'notice': '⚠️ Blijf op de bewegwijzerde paden en volg de lokale aanwijzingen. Tijdens het jachtseizoen of boswerken kunnen paden tijdelijk gesloten zijn. Controleer voor wateractiviteiten het waterpeil en de vaaromstandigheden.',
        'similarTitle': 'Gelijkaardige landschappen in het buitenland',
        'similar': [
          {'flag': '🇫🇷', 'name': 'Maasvallei – Frankrijk', 'look': 'Rivierbochten en rotswanden', 'description': 'Een beboste riviervallei met dorpen en bijzondere uitzichtpunten.'},
          {'flag': '🇱🇺', 'name': 'Sûre-vallei – Luxemburg', 'look': 'Rivieren en bossen', 'description': 'Groene valleien, wandelpaden en dorpen in een glooiend landschap.'},
          {'flag': '🇩🇪', 'name': 'Moezelvallei – Duitsland', 'look': 'Rivier en heuvels', 'description': 'Een kronkelende rivier tussen hellingen en pittoreske dorpen.'},
        ],
        'photoGalleryTitle': 'Een indruk van de Semoisvallei',
        'nameMeaningTitle': 'Wat betekent de naam “Semois” ?',
        'nameMeaningIntro': 'Semois is de naam van de rivier die door het zuiden van België stroomt en in Frankrijk uitmondt in de Maas.',
        'meaningMechelse': 'De rivier ontspringt in Aarlen, in de Belgische provincie Luxemburg.',
        'meaningHeide': 'Ze stroomt door de Gaume en de zuidelijke Ardennen en vormt onderweg talrijke meanders.',
        'meaningMaasmechelen': 'Na de grensovergang in Frankrijk wordt de rivier doorgaans Semoy genoemd.',
        'overviewTitle': 'Landschap en natuur',
        'overview': 'De vallei bestaat uit oude bossen en beboste hellingen, vochtige gebieden, weiden en dorpen dicht bij de rivier. Vanaf de uitzichtpunten zie je de bochten van de Semois; langs de oevers ontdek je het landschap van dichtbij.',
        'accessTitle': 'Toegang : gratis of betalend ?',
        'access': '🟢 De landschappen, dorpen en vele uitzichtpunten die te voet bereikbaar zijn, zijn vrij toegankelijk. Begeleide activiteiten, kajakverhuur, bezoeken en sommige diensten kunnen betalend zijn. De voorwaarden verschillen per locatie en aanbieder.',
        'historyTitle': 'Geschiedenis van de vallei',
        'history': 'De Semois heeft het leven in de dorpen langs de rivier lange tijd bepaald. Het erfgoed weerspiegelt het landelijke leven, bosbouw, traditionele gebouwen in leisteen en voormalige tabaksschuren. Vandaag zetten het Nationaal Park Vallée de la Semois en lokale toeristische organisaties het natuurlijke en culturele erfgoed in de kijker.',
        'didYouKnowTitle': 'Wist je dat ?',
        'didYouKnow': '🌿 Het Tombeau du Géant bij Bouillon en Botassart is een van de bekendste uitzichtpunten : de rivier maakt er een grote bocht rond een beboste heuvel.',
        'photoTipTitle': 'Fototip',
        'photoTip': '📸 Fotografeer de rivierbochten vanaf uitzichtpunten zoals het Tombeau du Géant of het panorama van Frahan bij Rochehaut. Het ochtend- en avondlicht accentueert de heuvels en mist. Blijf op de aangewezen plekken.',
        'bestMonths': 'Beste bezoekperiodes en drukte',
        'early': 'Begin van de maand',
        'mid': 'Midden van de maand',
        'late': 'Einde van de maand',
        'legendNote': 'Kwalitatieve inschatting, geen officiële bezoekerscijfers. De drukte hangt af van weekends, vakanties, evenementen en het weer, en verschilt per dorp.',
        'green': '🟢 Groen : meestal rustiger',
        'orange': '🟠 Oranje : wisselende of matige drukte',
        'red': '🔴 Rood : vaak drukkere periodes',
        'grey': '⚪ Grijs : doorgaans rustiger, maar mogelijk minder gunstig weer',
        'routesTitle': 'Wandelingen en activiteiten',
        'routes': '• Tombeau du Géant : iconisch uitzichtpunt in Botassart, nabij Bouillon.\n\n• Uitzichtpunt Frahan : zicht op een meander van de Semois vanaf Rochehaut.\n\n• Bouillon en Cordemois : wandelingen langs de rivier en erfgoed ontdekken.\n\n• Kajak en kano : verschillende afvaarten zijn mogelijk afhankelijk van het waterpeil en de vaaromstandigheden.\n\n• Wandelen en fietsen : talrijke bewegwijzerde routes doorkruisen de bossen en dorpen van de vallei.',
        'practicalTitle': 'Praktische tips voor je bezoek',
        'tips': [
          '🥾 Draag aangepast schoeisel : paden kunnen steil, modderig of glad zijn.',
          '🌦️ Controleer het weer voor vertrek, vooral voor wandelingen op heuvelruggen en wateractiviteiten.',
          '🚣 Informeer voor het kajakken naar het waterpeil, de vaaromstandigheden en de aanwijzingen van de aanbieder.',
          '🧭 Volg de bewegwijzering en voorzie voldoende tijd voor de hoogteverschillen.',
          '🐕 Houd honden aan de leiband waar dat verplicht is en respecteer beschermde zones.',
          '🌲 Controleer tijdelijke afsluitingen tijdens het jachtseizoen of boswerken.',
          '🗑️ Neem je afval mee en respecteer de dieren in het wild.',
          '📍 De vallei is uitgestrekt : kies eerst een dorp of uitzichtpunt als vertrekplaats.',
        ],
        'hoursTitle': 'Openingsuren en toegang',
        'hours': 'De vallei is een uitgestrekt natuurgebied met bewoonde dorpen, geen afgesloten attractie met vaste openingsuren. De toegang tot paden, uitzichtpunten, activiteiten en parkings verschilt per gemeente en aanbieder. Controleer de lokale informatie voor je bezoek.',
        'locationTitle': 'Vertrekpunt',
        'location': 'De vallei strekt zich uit rond onder meer Bouillon, Vresse-sur-Semois, Florenville, Chiny en Herbeumont. Kies je vertrekpunt volgens de landschappen en activiteiten die je wilt ontdekken.',
        'photoFallback': 'Voeg een foto van de Semoisvallei toe aan de assets-map',
      },
      'de': {
        'pageTitle': 'Semois-Tal – Belgische Ardennen',
        'introTitle': 'Die Semois : ein Fluss im Herzen der Ardennen',
        'intro': 'Im Süden Belgiens schlängelt sich die Semois durch Wälder, Hügel, charaktervolle Dörfer und Wiesen. Große Flussschleifen, Aussichtspunkte und Uferwege machen das Tal ideal zum Wandern, Radfahren und für Aktivitäten auf dem Wasser.',
        'notice': '⚠️ Bleiben Sie auf markierten Wegen und beachten Sie die örtlichen Hinweise. Während der Jagdsaison oder bei Forstarbeiten können Wege vorübergehend gesperrt sein. Prüfen Sie vor Aktivitäten auf dem Wasser den Wasserstand und die Bedingungen für die Befahrung.',
        'similarTitle': 'Ähnliche Landschaften im Ausland',
        'similar': [
          {'flag': '🇫🇷', 'name': 'Maas-Tal – Frankreich', 'look': 'Flussschleifen und Felsen', 'description': 'Ein bewaldetes Flusstal mit Dörfern und bemerkenswerten Aussichtspunkten.'},
          {'flag': '🇱🇺', 'name': 'Sauer-Tal – Luxemburg', 'look': 'Flüsse und Wälder', 'description': 'Grüne Täler, Wanderwege und Dörfer in einer hügeligen Landschaft.'},
          {'flag': '🇩🇪', 'name': 'Moseltal – Deutschland', 'look': 'Fluss und Hügel', 'description': 'Eine gewundene Flusslandschaft, umgeben von Hängen und malerischen Dörfern.'},
        ],
        'photoGalleryTitle': 'Einblicke in das Semois-Tal',
        'nameMeaningTitle': 'Was bedeutet der Name „Semois“ ?',
        'nameMeaningIntro': 'Semois ist der Name des Flusses, der durch den Süden Belgiens fließt und in Frankreich in die Maas mündet.',
        'meaningMechelse': 'Der Fluss entspringt in Arlon in der belgischen Provinz Luxemburg.',
        'meaningHeide': 'Er durchquert die Gaume und die südlichen Ardennen und bildet dabei zahlreiche Flussschleifen.',
        'meaningMaasmechelen': 'Nach dem Übertritt nach Frankreich wird der Fluss gewöhnlich Semoy genannt.',
        'overviewTitle': 'Landschaft und Natur',
        'overview': 'Das Tal vereint alte Wälder und bewaldete Hänge, Feuchtgebiete, Wiesen und Dörfer nahe am Fluss. Von den Aussichtspunkten erkennt man die Schleifen der Semois; Uferwege führen direkt durch die Landschaft.',
        'accessTitle': 'Eintritt : kostenlos oder kostenpflichtig ?',
        'access': '🟢 Landschaften, Dörfer und viele zu Fuß erreichbare Aussichtspunkte sind frei zugänglich. Geführte Aktivitäten, Kajakverleih, Besichtigungen und manche Dienstleistungen können kostenpflichtig sein. Die Bedingungen unterscheiden sich je nach Ort und Anbieter.',
        'historyTitle': 'Geschichte des Tals',
        'history': 'Die Semois prägte lange das Leben der Dörfer entlang des Flusses. Das Erbe der Region ist von Landwirtschaft, Forstwirtschaft, traditionellen Schieferbauten und ehemaligen Tabaktrockenschuppen geprägt. Heute fördern der Nationalpark Vallée de la Semois und lokale Tourismusorganisationen das Natur- und Kulturerbe.',
        'didYouKnowTitle': 'Wussten Sie schon ?',
        'didYouKnow': '🌿 Das Tombeau du Géant bei Bouillon und Botassart ist einer der bekanntesten Aussichtspunkte des Tals : Der Fluss bildet dort eine große Schleife um einen bewaldeten Hügel.',
        'photoTipTitle': 'Fototipp',
        'photoTip': '📸 Für Fotos der Flussschleifen eignen sich Aussichtspunkte wie das Tombeau du Géant oder das Panorama von Frahan bei Rochehaut. Morgen- und Abendlicht betonen Hügel und Nebel. Bleiben Sie auf den ausgewiesenen Flächen.',
        'bestMonths': 'Beste Besuchszeiten und Besucherandrang',
        'early': 'Monatsanfang',
        'mid': 'Monatsmitte',
        'late': 'Monatsende',
        'legendNote': 'Qualitative Einschätzung, keine offiziellen Besucherzahlen. Der Andrang hängt von Wochenenden, Ferien, Veranstaltungen und Wetter ab und unterscheidet sich je nach Dorf.',
        'green': '🟢 Grün : meist ruhiger',
        'orange': '🟠 Orange : wechselnder oder mäßiger Andrang',
        'red': '🔴 Rot : häufig stärker besucht',
        'grey': '⚪ Grau : meist ruhiger, aber möglicherweise weniger günstiges Wetter',
        'routesTitle': 'Wanderungen und Aktivitäten',
        'routes': '• Tombeau du Géant : berühmter Aussichtspunkt in Botassart nahe Bouillon.\n\n• Aussichtspunkt Frahan : Blick auf eine Schleife der Semois von Rochehaut aus.\n\n• Bouillon und Cordemois : Spaziergänge am Fluss und kulturelle Entdeckungen.\n\n• Kajak und Kanu : Verschiedene Touren werden je nach Wasserstand und Befahrungsbedingungen angeboten.\n\n• Wandern und Radfahren : Zahlreiche markierte Routen führen durch Wälder und Dörfer des Tals.',
        'practicalTitle': 'Praktische Tipps für Ihren Besuch',
        'tips': [
          '🥾 Tragen Sie geeignetes Schuhwerk : Wege können steil, matschig oder rutschig sein.',
          '🌦️ Prüfen Sie vor der Abfahrt das Wetter, besonders für Höhenwanderungen und Wasseraktivitäten.',
          '🚣 Informieren Sie sich beim Kajakfahren über Wasserstand, Befahrungsbedingungen und Hinweise des Anbieters.',
          '🧭 Folgen Sie den Wegmarkierungen und planen Sie genügend Zeit für Höhenunterschiede ein.',
          '🐕 Führen Sie Hunde dort an der Leine, wo es vorgeschrieben ist, und respektieren Sie Schutzgebiete.',
          '🌲 Achten Sie während der Jagdsaison oder bei Forstarbeiten auf vorübergehende Wegsperrungen.',
          '🗑️ Nehmen Sie Ihren Abfall mit und respektieren Sie die Tierwelt.',
          '📍 Das Tal ist weitläufig : Wählen Sie vor der Routenplanung ein Dorf oder einen Aussichtspunkt als Ausgangspunkt.',
        ],
        'hoursTitle': 'Öffnungszeiten und Zugang',
        'hours': 'Das Tal ist ein großes Natur- und Siedlungsgebiet und keine umzäunte Attraktion mit einheitlichen Öffnungszeiten. Der Zugang zu Wegen, Aussichtspunkten, Aktivitäten und Parkplätzen hängt von der jeweiligen Gemeinde und dem Anbieter ab. Prüfen Sie die örtlichen Informationen vor dem Besuch.',
        'locationTitle': 'Ausgangspunkt',
        'location': 'Das Tal erstreckt sich unter anderem rund um Bouillon, Vresse-sur-Semois, Florenville, Chiny und Herbeumont. Wählen Sie Ihren Ausgangspunkt nach den Landschaften und Aktivitäten, die Sie entdecken möchten.',
        'photoFallback': 'Fügen Sie ein Foto des Semois-Tals zum assets-Ordner hinzu',
      },
      'ar': {
        'pageTitle': 'وادي سيموا – الأردين البلجيكية',
        'introTitle': 'نهر سيموا : قلب الطبيعة في الأردين',
        'intro': 'في جنوب بلجيكا، يشق نهر سيموا طريقه بين الغابات والتلال والقرى الجميلة والمروج. وتمنح منعطفاته الواسعة ونقاط المشاهدة وضفافه مكاناً مثالياً للمشي وركوب الدراجات والأنشطة المائية.',
        'notice': '⚠️ التزم بالمسارات المحددة واتبع التعليمات المحلية. قد تُغلق بعض الطرق مؤقتاً خلال موسم الصيد أو أعمال الغابات. وقبل الأنشطة المائية، تحقق من مستوى النهر وظروف الملاحة.',
        'similarTitle': 'مناظر طبيعية مشابهة في الخارج',
        'similar': [
          {'flag': '🇫🇷', 'name': 'وادي نهر الميز – فرنسا', 'look': 'منعطفات النهر والمنحدرات', 'description': 'وادي نهري تحيط به الغابات والقرى ونقاط المشاهدة المميزة.'},
          {'flag': '🇱🇺', 'name': 'وادي نهر سور – لوكسمبورغ', 'look': 'أنهار وغابات', 'description': 'وديان خضراء ومسارات للمشي وقرى وسط تضاريس متموجة.'},
          {'flag': '🇩🇪', 'name': 'وادي موزيل – ألمانيا', 'look': 'نهر وتلال', 'description': 'مناظر نهرية متعرجة تحيط بها التلال والقرى الخلابة.'},
        ],
        'photoGalleryTitle': 'لمحات من وادي سيموا',
        'nameMeaningTitle': 'ما معنى اسم «سيموا» ؟',
        'nameMeaningIntro': 'سيموا هو اسم النهر الذي يعبر جنوب بلجيكا قبل أن يصب في نهر الميز داخل فرنسا.',
        'meaningMechelse': 'ينبع النهر من مدينة آرلون في مقاطعة لوكسمبورغ البلجيكية.',
        'meaningHeide': 'يمر عبر منطقة غوم والأردين الجنوبية، ويرسم في طريقه العديد من المنعطفات.',
        'meaningMaasmechelen': 'بعد عبوره الحدود إلى فرنسا، يُعرف مجراه عادةً باسم سيموي.',
        'overviewTitle': 'المناظر الطبيعية والطبيعة',
        'overview': 'يجمع الوادي بين الغابات القديمة والمنحدرات المشجرة والمناطق الرطبة والمروج والقرى القريبة من النهر. وتكشف نقاط المشاهدة المرتفعة منعطفات سيموا، بينما تتيح المسارات على الضفاف اكتشاف الطبيعة عن قرب.',
        'accessTitle': 'الدخول : مجاني أم مدفوع ؟',
        'access': '🟢 المناظر الطبيعية والقرى والعديد من نقاط المشاهدة التي يمكن الوصول إليها سيراً مجانية. وقد تكون الأنشطة المصحوبة بمرشدين واستئجار قوارب الكاياك والزيارات وبعض الخدمات مدفوعة. تختلف الشروط حسب المكان ومقدم الخدمة.',
        'historyTitle': 'تاريخ الوادي',
        'history': 'شكّل نهر سيموا حياة القرى الواقعة على ضفافه لزمن طويل. ويعكس تراث المنطقة الأنشطة الريفية والغابات والمباني التقليدية المصنوعة من الأردواز ومجففات التبغ القديمة. واليوم يعمل المنتزه الوطني لوادي سيموا والجهات السياحية المحلية على إبراز التراث الطبيعي والثقافي.',
        'didYouKnowTitle': 'هل تعلم ؟',
        'didYouKnow': '🌿 يُعد موقع «قبر العملاق» قرب بويون وبوتاسار من أشهر نقاط المشاهدة؛ إذ يرسم النهر منعطفاً واسعاً حول تلة مغطاة بالغابات.',
        'photoTipTitle': 'نصيحة للتصوير',
        'photoTip': '📸 لتصوير منعطفات النهر، جرّب نقاط المشاهدة مثل قبر العملاق أو إطلالة فراهان من روشو. يبرز ضوء الصباح أو آخر النهار التلال والضباب. التزم بالمناطق المخصصة.',
        'bestMonths': 'أفضل فترات الزيارة ومستويات الازدحام',
        'early': 'بداية الشهر',
        'mid': 'منتصف الشهر',
        'late': 'نهاية الشهر',
        'legendNote': 'تقدير نوعي وليس إحصاءً رسمياً. يتأثر الازدحام بعطلات نهاية الأسبوع والعطل والفعاليات والطقس، كما يختلف من قرية إلى أخرى.',
        'green': '🟢 أخضر : هدوء أكبر عادةً',
        'orange': '🟠 برتقالي : ازدحام متغير أو متوسط',
        'red': '🔴 أحمر : فترات أكثر ازدحاماً غالباً',
        'grey': '⚪ رمادي : أهدأ عادةً، لكن الطقس قد يكون أقل ملاءمة',
        'routesTitle': 'المشي والأنشطة',
        'routes': '• قبر العملاق : نقطة مشاهدة شهيرة في بوتاسار قرب بويون.\n\n• إطلالة فراهان : منظر على منعطف نهر سيموا من قرية روشو.\n\n• بويون وكوردموا : مسارات للمشي على ضفاف النهر واكتشاف التراث.\n\n• الكاياك والزوارق : تتوفر رحلات متعددة وفق مستوى النهر وظروف الملاحة.\n\n• المشي وركوب الدراجات : مسارات محددة كثيرة تعبر غابات الوادي وقراه.',
        'practicalTitle': 'نصائح عملية قبل الزيارة',
        'tips': [
          '🥾 ارتدِ أحذية مناسبة؛ فقد تكون المسارات شديدة الانحدار أو موحلة أو زلقة.',
          '🌦️ تحقق من الطقس قبل الانطلاق، خاصةً عند المشي على المرتفعات أو ممارسة الأنشطة المائية.',
          '🚣 قبل ركوب الكاياك، استفسر عن مستوى النهر وظروف الملاحة وتعليمات مقدم الخدمة.',
          '🧭 اتبع علامات المسارات وخصص وقتاً كافياً للمنحدرات.',
          '🐕 أبقِ الكلاب مقيدة حيثما يُطلب ذلك واحترم المناطق المحمية.',
          '🌲 تحقق من الإغلاقات المؤقتة خلال موسم الصيد أو أعمال الغابات.',
          '🗑️ خذ نفاياتك معك واحترم الحياة البرية.',
          '📍 الوادي واسع؛ اختر قرية أو نقطة مشاهدة كنقطة انطلاق قبل إعداد مسارك.',
        ],
        'hoursTitle': 'أوقات الزيارة والدخول',
        'hours': 'الوادي منطقة طبيعية واسعة تضم قرى مأهولة، وليس مرفقاً مغلقاً بساعات افتتاح موحدة. ويعتمد الوصول إلى المسارات ونقاط المشاهدة والأنشطة ومواقف السيارات على البلدية ومقدم الخدمة. تحقق من المعلومات المحلية قبل الزيارة.',
        'locationTitle': 'نقطة الانطلاق',
        'location': 'يمتد الوادي حول مناطق منها بويون وفريس-سور-سيموا وفلورنفيل وشيني وهيربومون. اختر نقطة الانطلاق وفق المناظر والأنشطة التي ترغب في اكتشافها.',
        'photoFallback': 'أضف صورة لوادي سيموا إلى مجلد الصور في المشروع',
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
        'weatherText': 'Avant de prendre la route, prenez un instant pour vérifier les prévisions météo et le vent : une petite précaution pour profiter sereinement de la vallée.',
        'seasonTitle': 'Quelle saison choisir ?',
        'springTitle': '🌱 Printemps — recommandé',
        'springText': 'Mars à mai : la nature reprend vie, les paysages sont verdoyants et les sentiers souvent plus tranquilles. Certains chemins peuvent être humides ou boueux.',
        'summerTitle': '☀️ Été — idéal pour les activités, plus fréquenté',
        'summerText': 'Juin à août : journées longues, kayak et terrasses au bord de l’eau. Les week-ends et vacances sont généralement les périodes les plus demandées. Vérifiez les conditions de navigation.',
        'autumnTitle': '🍂 Automne — recommandé pour les paysages',
        'autumnText': 'Septembre à novembre : les forêts prennent des couleurs remarquables et l’affluence baisse souvent après l’été. Attention aux pluies, aux feuilles glissantes et aux journées plus courtes.',
        'winterTitle': '❄️ Hiver — pour une ambiance paisible',
        'winterText': 'Décembre à février : atmosphère calme et beaux paysages parfois brumeux. Le froid, le gel et la boue peuvent rendre certains sentiers difficiles.',
        'bestText': 'Pour les activités nautiques, l’été est généralement le plus adapté, sous réserve du niveau de la rivière et des conditions officielles. Pour les panoramas et les randonnées plus tranquilles, privilégiez le printemps ou l’automne en semaine.',
      },
      'en': {
        'weatherTitle': 'Before setting off',
        'weatherText': 'Before you hit the road, take a moment to check the forecast and wind : a small precaution for a relaxed visit to the valley.',
        'seasonTitle': 'Which season should you choose ?',
        'springTitle': '🌱 Spring — recommended',
        'springText': 'March to May : nature comes back to life, the scenery turns green and trails are often quieter. Some paths may be damp or muddy.',
        'summerTitle': '☀️ Summer — best for activities, busier',
        'summerText': 'June to August : long days, kayaking and riverside terraces. Weekends and holidays are usually the busiest periods. Check navigation conditions.',
        'autumnTitle': '🍂 Autumn — recommended for scenery',
        'autumnText': 'September to November : forests take on beautiful colours and visitor numbers often fall after summer. Watch for rain, slippery leaves and shorter days.',
        'winterTitle': '❄️ Winter — for a peaceful atmosphere',
        'winterText': 'December to February : a quiet atmosphere and sometimes misty scenery. Cold, frost and mud can make some trails difficult.',
        'bestText': 'Summer is generally best for water activities, subject to river levels and official conditions. For viewpoints and quieter walks, choose a weekday in spring or autumn.',
      },
      'nl': {
        'weatherTitle': 'Voor vertrek',
        'weatherText': 'Controleer voor je vertrekt even de weersverwachting en de wind : een kleine voorzorgsmaatregel om zorgeloos van de vallei te genieten.',
        'seasonTitle': 'Welk seizoen kies je best ?',
        'springTitle': '🌱 Lente — aanbevolen',
        'springText': 'Maart tot mei : de natuur ontwaakt, het landschap wordt groen en de paden zijn vaak rustiger. Sommige wegen kunnen vochtig of modderig zijn.',
        'summerTitle': '☀️ Zomer — ideaal voor activiteiten, drukker',
        'summerText': 'Juni tot augustus : lange dagen, kajakken en terrasjes aan het water. Weekends en vakanties zijn doorgaans het drukst. Controleer de vaaromstandigheden.',
        'autumnTitle': '🍂 Herfst — aanbevolen voor het landschap',
        'autumnText': 'September tot november : de bossen krijgen prachtige kleuren en na de zomer wordt het vaak rustiger. Let op regen, gladde bladeren en kortere dagen.',
        'winterTitle': '❄️ Winter — voor een rustige sfeer',
        'winterText': 'December tot februari : een rustige sfeer en soms mistige landschappen. Kou, vorst en modder kunnen sommige paden moeilijk maken.',
        'bestText': 'De zomer is doorgaans het meest geschikt voor wateractiviteiten, afhankelijk van het waterpeil en de officiële voorwaarden. Kies voor uitzichtpunten en rustige wandelingen een weekdag in de lente of herfst.',
      },
      'de': {
        'weatherTitle': 'Vor der Abfahrt',
        'weatherText': 'Prüfen Sie vor der Abfahrt kurz die Wettervorhersage und den Wind – eine kleine Vorsichtsmaßnahme für einen entspannten Besuch im Tal.',
        'seasonTitle': 'Welche Jahreszeit ist geeignet ?',
        'springTitle': '🌱 Frühling — empfehlenswert',
        'springText': 'März bis Mai : Die Natur erwacht, die Landschaft wird grün und die Wege sind oft ruhiger. Einige Pfade können feucht oder matschig sein.',
        'summerTitle': '☀️ Sommer — ideal für Aktivitäten, stärker besucht',
        'summerText': 'Juni bis August : lange Tage, Kajakfahrten und Terrassen am Wasser. Wochenenden und Ferien sind meist am stärksten besucht. Prüfen Sie die Befahrungsbedingungen.',
        'autumnTitle': '🍂 Herbst — empfehlenswert für die Landschaft',
        'autumnText': 'September bis November : Die Wälder färben sich wunderschön und nach dem Sommer wird es oft ruhiger. Achten Sie auf Regen, rutschiges Laub und kürzere Tage.',
        'winterTitle': '❄️ Winter — für eine ruhige Atmosphäre',
        'winterText': 'Dezember bis Februar : ruhige Stimmung und manchmal neblige Landschaften. Kälte, Frost und Schlamm können manche Wege erschweren.',
        'bestText': 'Der Sommer eignet sich meist am besten für Wasseraktivitäten, sofern Wasserstand und offizielle Bedingungen es erlauben. Für Aussichtspunkte und ruhigere Wanderungen empfiehlt sich ein Wochentag im Frühling oder Herbst.',
      },
      'ar': {
        'weatherTitle': 'قبل الانطلاق',
        'weatherText': 'قبل الانطلاق، خصص لحظة للتحقق من توقعات الطقس والرياح؛ خطوة بسيطة للاستمتاع بالوادي براحة واطمئنان.',
        'seasonTitle': 'ما الفصل الأنسب للزيارة ؟',
        'springTitle': '🌱 الربيع — موصى به',
        'springText': 'من مارس إلى مايو : تستيقظ الطبيعة وتخضر المناظر وتكون المسارات أكثر هدوءاً غالباً. قد تكون بعض الطرق رطبة أو موحلة.',
        'summerTitle': '☀️ الصيف — الأفضل للأنشطة لكنه أكثر ازدحاماً',
        'summerText': 'من يونيو إلى أغسطس : أيام طويلة وأنشطة الكاياك والمقاهي المطلة على النهر. تكون عطلات نهاية الأسبوع والعطل الأكثر ازدحاماً عادةً. تحقق من ظروف الملاحة.',
        'autumnTitle': '🍂 الخريف — موصى به لجمال المناظر',
        'autumnText': 'من سبتمبر إلى نوفمبر : تكتسي الغابات بألوان جميلة ويقل الازدحام غالباً بعد الصيف. انتبه للمطر والأوراق الزلقة وقصر النهار.',
        'winterTitle': '❄️ الشتاء — لأجواء هادئة',
        'winterText': 'من ديسمبر إلى فبراير : أجواء هادئة ومناظر قد يغطيها الضباب. قد يجعل البرد والصقيع والوحل بعض المسارات صعبة.',
        'bestText': 'يُعد الصيف مناسباً عادةً للأنشطة المائية، وفق مستوى النهر والظروف الرسمية. ولزيارة نقاط المشاهدة والمشي بهدوء، اختر يوم عمل في الربيع أو الخريف.',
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
      'assets/12.jpg',
      'assets/14.jpg',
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
                          'assets/15.jpg',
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