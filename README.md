from pathlib import Path

readme = r'''# 🇧🇪 Belgique Ailleurs

## LES PAYSAGES QUI FONT VOYAGER, SANS QUITTER LA BELGIQUE.

**Belgique Ailleurs** est une application mobile Flutter qui invite à découvrir des lieux naturels remarquables en Belgique : dunes, landes, forêts, cascades, rivières et vallées.

L'application propose une exploration visuelle autour d'une carte interactive, des fiches de destinations, des favoris et plusieurs expériences ludiques.

[**Voir le code source sur GitHub**](https://github.com/Coco921609/Belgique-Ailleurs)

---

## ✦ L'esprit Belgique Ailleurs

L'objectif de Belgique Ailleurs est de faire découvrir une Belgique inattendue, à travers des paysages qui peuvent rappeler d'autres régions du monde.

L'expérience est pensée pour être immersive : une identité visuelle sombre et dorée, des photographies de paysages en arrière-plan, des animations et une navigation simple.

## ✦ Quatre univers à explorer

| UNIVERS | CE QUI VOUS ATTEND |
| --- | --- |
| 🏜️ Dunes & landes | Des étendues de sable, des pins et des paysages de bruyère. |
| 🌊 Eaux & vallées | Des rivières, des méandres et des panoramas au fil de l'eau. |
| 💦 Cascades | Des chutes d'eau, des torrents et des vasques naturelles. |
| 🌲 Forêts & nature | Des forêts remarquables, des tourbières et des paysages sauvages. |

## ✦ Le parcours de l’application

Le parcours ci-dessous est présenté à partir de l'organisation réelle du code dans le dossier `lib/`.

![Schéma du parcours de l'application Belgique Ailleurs](docs/parcours-application.svg)

### 01 / Bienvenue et choix de la langue

Au premier lancement, l'utilisateur découvre l'univers de l'application et peut choisir sa langue parmi cinq possibilités : français, anglais, néerlandais, allemand et arabe.

### 02 / Présentation et création du profil

L'application présente son concept, puis propose de renseigner un prénom et de choisir un avatar. Une page de bienvenue confirme la fin de cette première configuration.

### 03 / Accueil et carte interactive

L'utilisateur arrive sur l'écran d'accueil. Une carte illustrée de la Belgique permet de repérer les destinations et de sélectionner un point pour découvrir un lieu. L'accueil donne également accès aux catégories et aux différentes rubriques de l'application.

### 04 / Découverte des destinations

Chaque destination possède sa propre page avec ses informations et ses visuels. Les lieux actuellement intégrés sont le Sahara de Lommel, la Mechelse Heide, le Bois de Hal, les Hautes Fagnes, la Cascade du Bayehon, la Vallée du Ninglinspo, la Vallée de la Semois et le Fondry des Chiens.

### 05 / Favoris et expériences ludiques

Les lieux ajoutés aux favoris sont regroupés pour être retrouvés facilement. Cette rubrique propose également deux expériences :
- **Brume mystère** : frotter l'écran pour révéler une destination favorite.
- **Duel de cœur** : choisir entre deux lieux favoris pour déterminer sa prochaine escapade.

### 06 / Profil et paramètres

L'utilisateur peut retrouver les espaces de profil et de paramètres, notamment pour gérer ses préférences et la langue de l'application.

## ✦ Destinations à découvrir

| DESTINATION | APERÇU |
| --- | --- |
| **Sahara de Lommel** | Une vaste étendue de sable entourée de pins, surnommée le désert du Limbourg. |
| **Mechelse Heide – Maasmechelen** | Des landes de bruyère et des points de vue panoramiques. |
| **Bois de Hal** | Une forêt connue pour son tapis de jacinthes bleues au printemps. |
| **Hautes Fagnes** | Un plateau de tourbières et de caillebotis au relief remarquable. |
| **Cascade du Bayehon** | Une cascade nichée près de Malmedy. |
| **Vallée du Ninglinspo** | Une rivière torrentielle et des vasques naturelles au cœur des Ardennes. |
| **Vallée de la Semois** | Des méandres, des crêtes boisées et des panoramas ardennais. |
| **Fondry des Chiens** | Une formation rocheuse calcaire surnommée le « Grand Canyon belge ». |

## ✦ Fonctionnalités

- Carte illustrée et interactive de la Belgique.
- Huit destinations naturelles avec leurs pages dédiées.
- Découverte des lieux et navigation par catégories.
- Favoris pour conserver ses destinations préférées.
- Profil personnalisable avec prénom et avatar.
- Paramètres et sélection de la langue.
- **Brume mystère** : révélation interactive d'un lieu favori.
- **Duel de cœur** : comparaison ludique de deux destinations.
- Interface multilingue avec prise en charge de l'arabe et de son sens d'écriture de droite à gauche.

## ✦ Langues disponibles

| LANGUE | CODE |
| --- | --- |
| 🇫🇷 Français | `fr` |
| 🇬🇧 Anglais | `en` |
| 🇳🇱 Néerlandais | `nl` |
| 🇩🇪 Allemand | `de` |
| 🇸🇦 Arabe | `ar` |

## ✦ Organisation du code (`lib/`)

| FICHIER | RÔLE |
| --- | --- |
| `main.dart` | Point d'entrée et lancement de l'application. |
| `ouverture.dart` | Écrans d'ouverture, choix de langue, présentation, profil et bienvenue. |
| `accueil.dart` | Accueil, carte, navigation et accès aux destinations. |
| `favoris.dart` | Gestion des favoris, Brume mystère et Duel de cœur. |
| `parametres.dart` | Écran des paramètres. |
| `premium.dart` | Éléments de l'expérience visuelle et composants associés. |
| Fichiers des destinations | Pages dédiées aux huit lieux naturels. |

## ✦ Technologies

| TECHNOLOGIE | UTILISATION |
| --- | --- |
| Flutter / Dart | Développement de l'application. |
| Material | Composants et interface Flutter. |
| Shared Preferences | Conservation locale de certaines préférences et informations utilisateur. |
| URL Launcher | Ouverture de liens externes. |

## ✦ Installer le projet

**Prérequis :** [Flutter](https://docs.flutter.dev/get-started/install) et Git installés sur votre ordinateur.

```bash
git clone https://github.com/Coco921609/Belgique-Ailleurs.git
cd Belgique-Ailleurs
flutter pub get
flutter run
```

Pour lancer la version Web :

```bash
flutter run -d chrome
```

Pour générer la version Web :

```bash
flutter build web --base-href "/Belgique-Ailleurs/"
```

## ✦ Projet

- **Code source :** [GitHub – Belgique-Ailleurs](https://github.com/Coco921609/Belgique-Ailleurs)
- **Documentation Flutter :** [docs.flutter.dev](https://docs.flutter.dev/)

---

<div align="center">

**BELGIQUE AILLEURS**

*Les paysages qui font voyager.*

</div>

---

# ✦ Ouvrir ce projet Flutter dans Android Studio

Ce guide explique comment récupérer, configurer et lancer Belgique Ailleurs avec Android Studio sous Windows, macOS et Linux.

## 1. Installer les outils nécessaires

Installez [Git](https://git-scm.com/downloads), le [SDK Flutter](https://docs.flutter.dev/get-started/install) et [Android Studio](https://developer.android.com/studio).

Dans Android Studio, ouvrez **Settings / Preferences → Plugins → Marketplace**, recherchez Flutter et installez le plugin Flutter. Le plugin Dart sera également proposé. Redémarrez Android Studio.

Dans **SDK Manager**, installez un Android SDK récent et les outils de plateforme proposés. Dans **Device Manager**, créez un émulateur Android ou préparez un téléphone avec le débogage USB activé.

## 2. Récupérer le projet

Ouvrez un terminal, puis exécutez :

```bash
git clone https://github.com/Coco921609/Belgique-Ailleurs.git
cd Belgique-Ailleurs
```

Vérifiez que vous êtes dans le dossier qui contient `pubspec.yaml`.

## 3. Configurer Windows

1. Téléchargez le SDK Flutter pour Windows et décompressez-le, par exemple dans `C:\src\flutter`.
2. Ajoutez `C:\src\flutter\bin` à la variable d'environnement `Path`.
3. Rouvrez PowerShell et vérifiez l'installation :

   ```powershell
   flutter --version
   flutter doctor
   ```

4. Dans Android Studio, installez le SDK Android et les outils nécessaires depuis **SDK Manager**.
5. Acceptez les licences Android :

   ```powershell
   flutter doctor --android-licenses
   flutter doctor
   ```

## 4. Configurer macOS et iOS

1. Installez Flutter pour macOS et ajoutez `flutter/bin` au `PATH`.
2. Installez Xcode depuis le Mac App Store pour compiler ou lancer l'application sur iOS.
3. Dans Terminal, exécutez :

   ```bash
   xcode-select --install
   sudo xcodebuild -runFirstLaunch
   flutter doctor
   ```

4. Démarrez un simulateur depuis Xcode ou connectez un iPhone autorisé.

**Important :** la compilation et l'exécution iOS nécessitent un Mac avec Xcode. Elles ne peuvent pas être réalisées nativement depuis Windows ou Linux.

## 5. Configurer Linux

1. Installez Git et les dépendances système requises par Flutter.
2. Téléchargez le SDK Flutter pour Linux et ajoutez `flutter/bin` au `PATH`.
3. Installez Android Studio et les outils Android SDK.
4. Vérifiez la configuration :

   ```bash
   flutter --version
   flutter doctor
   flutter doctor --android-licenses
   ```

## 6. Ouvrir le projet dans Android Studio

1. Lancez Android Studio.
2. Cliquez sur **Open**.
3. Sélectionnez le dossier `Belgique-Ailleurs` (pas uniquement le dossier `android`).
4. Attendez l'indexation du projet.
5. Ouvrez le terminal intégré et exécutez :

   ```bash
   flutter pub get
   ```

Si Android Studio demande le chemin du SDK Flutter, indiquez le dossier dans lequel vous l'avez installé.

## 7. Lancer l'application

1. Démarrez un émulateur depuis **Device Manager** ou connectez un appareil.
2. Vérifiez que Flutter le détecte :

   ```bash
   flutter devices
   ```

3. Sélectionnez l'appareil dans Android Studio, puis cliquez sur **Run ▶**. Vous pouvez aussi lancer :

   ```bash
   flutter run
   ```

Pour lancer l'application dans Chrome :

```bash
flutter run -d chrome
```

## 8. En cas de problème

- Exécutez `flutter doctor -v` pour obtenir un diagnostic détaillé.
- Vérifiez que le dossier Flutter est dans le `PATH`.
- Après une modification des dépendances, relancez `flutter pub get`.
- Si aucun appareil n'apparaît, démarrez l'émulateur ou vérifiez la connexion USB et le débogage USB.

Documentation officielle : [Installer Flutter](https://docs.flutter.dev/get-started/install) · [Configurer Android](https://docs.flutter.dev/platform-integration/android/setup) · [Configurer iOS](https://docs.flutter.dev/platform-integration/ios/setup) · [Configurer Linux](https://docs.flutter.dev/platform-integration/linux/setup) · [Configurer Windows](https://docs.flutter.dev/platform-integration/windows/setup)
'''

svg = '''<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="1640" viewBox="0 0 1200 1640">
<defs>
  <linearGradient id="bg" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#071923"/><stop offset="1" stop-color="#12323a"/></linearGradient>
  <linearGradient id="gold" x1="0" y1="0" x2="1" y2="0"><stop offset="0" stop-color="#b8873c"/><stop offset="1" stop-color="#f4d28a"/></linearGradient>
  <filter id="shadow" x="-20%" y="-20%" width="140%" height="140%"><feDropShadow dx="0" dy="8" stdDeviation="9" flood-color="#000" flood-opacity=".28"/></filter>
</defs>
<rect width="1200" height="1640" rx="38" fill="url(#bg)"/>
<text x="600" y="92" text-anchor="middle" fill="#f3d28b" font-family="Arial,sans-serif" font-size="38" font-weight="bold" letter-spacing="3">BELGIQUE AILLEURS</text>
<text x="600" y="142" text-anchor="middle" fill="#e8eef0" font-family="Arial,sans-serif" font-size="25">Le parcours de l’application</text>
<path d="M600 220 V1490" stroke="#c69b52" stroke-width="5" stroke-dasharray="10 14" opacity=".8"/>
'''
steps = [
("01","OUVERTURE & LANGUE","Écran d’ouverture, puis choix parmi 5 langues : français, anglais, néerlandais, allemand et arabe.","🌐"),
("02","PRÉSENTATION","Découverte du concept et de l’univers naturel de Belgique Ailleurs.","✦"),
("03","CRÉATION DU PROFIL","Saisie du prénom, choix d’un avatar, puis écran de bienvenue.","👤"),
("04","ACCUEIL & CARTE","Arrivée sur l’accueil et exploration de la carte illustrée de Belgique.","🗺"),
("05","FICHES DESTINATIONS","Sélection d’un point et ouverture de la page dédiée au lieu choisi.","⌖"),
("06","FAVORIS & JEUX","Retrouver ses lieux favoris, révéler une destination sous la brume ou jouer au duel de destinations.","♡"),
("07","PARAMÈTRES","Accéder aux préférences et modifier notamment la langue de l’application.","⚙"),
]
y=195
for i,(num,title,desc,ico) in enumerate(steps):
    cy=y+i*198
    x=115 if i%2==0 else 685
    w=400
    svg += f'''<circle cx="600" cy="{cy+68}" r="34" fill="#d2a85e" stroke="#fff0c9" stroke-width="3"/>
<text x="600" y="{cy+78}" text-anchor="middle" fill="#10232a" font-family="Arial,sans-serif" font-size="25" font-weight="bold">{num}</text>
<rect x="{x}" y="{cy}" width="{w}" height="145" rx="24" fill="#102832" stroke="#c89d55" stroke-width="2" filter="url(#shadow)"/>
<text x="{x+25}" y="{cy+43}" fill="#f2d18a" font-family="Arial,sans-serif" font-size="23" font-weight="bold">{title}</text>
<text x="{x+25}" y="{cy+82}" fill="#edf2f2" font-family="Arial,sans-serif" font-size="18">{desc[:48]}</text>
<text x="{x+25}" y="{cy+108}" fill="#edf2f2" font-family="Arial,sans-serif" font-size="18">{desc[48:96]}</text>
<text x="{x+w-52}" y="{cy+128}" text-anchor="middle" fill="#d8b46e" font-family="Arial,sans-serif" font-size="25">{ico}</text>
'''
svg += '''<text x="600" y="1600" text-anchor="middle" fill="#cbd8da" font-family="Arial,sans-serif" font-size="17">Schéma reconstitué à partir des écrans et fonctionnalités présents dans lib/</text></svg>'''

base = Path("/mnt/data")
(base/"README_Belgique-Ailleurs.md").write_text(readme, encoding="utf-8")
(base/"parcours-application.svg").write_text(svg, encoding="utf-8")
print("README créé :", len(readme), "caractères")
print("Schéma SVG créé :", len(svg), "caractères")
