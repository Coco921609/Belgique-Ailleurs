from pathlib import Path

content = r'''# 🇧🇪 Belgique Ailleurs

## LES PAYSAGES QUI FONT VOYAGER, SANS QUITTER LA BELGIQUE.

Des dunes de sable aux forêts mystérieuses, des cascades aux vallées spectaculaires, découvrez des endroits naturels belges qui donnent parfois l’impression d’être à l’étranger.

[**Code source**](https://github.com/Coco921609/Belgique-Ailleurs)

---

## ✦ L’esprit Belgique Ailleurs

**Belgique Ailleurs** est une application Flutter dédiée à la découverte des paysages naturels de Belgique. Elle invite à explorer des lieux étonnants, à parcourir une carte interactive et à découvrir les particularités de chaque destination.

L’application met en valeur une autre facette du pays : des étendues de sable qui rappellent le désert, des landes, des forêts, des cascades, des rivières et des formations rocheuses impressionnantes.

Son idée est simple : **voyager autrement, sans quitter la Belgique.**

## ✦ Quatre univers à explorer

| UNIVERS | CE QUI VOUS ATTEND |
| --- | --- |
| 🏜️ Dunes & landes | Des étendues de sable, des pins et des paysages de bruyère. |
| 🌊 Eaux & vallées | Des rivières, des méandres et des panoramas au fil de l’eau. |
| 💦 Cascades | Des chutes d’eau, des torrents et des vasques naturelles. |
| 🌲 Forêts & nature | Des forêts remarquables, des tourbières et des paysages sauvages. |

## ✦ Le parcours de l’application

L’application accompagne l’utilisateur dès son premier lancement : choix de la langue, présentation de Belgique Ailleurs, création du profil, puis découverte de la carte et des lieux.

### 01 / Entrer dans l’expérience

*CHOIX DE LA LANGUE · PRÉSENTATION · CRÉATION DU PROFIL*

- Choisir sa langue.
- Découvrir le concept et les paysages.
- Renseigner son prénom et personnaliser son avatar.
- Accéder à l’accueil.

### 02 / Explorer les paysages

*CARTOGRAPHIE · CATÉGORIES · FICHES DES LIEUX*

La carte illustrée de Belgique permet de sélectionner les différents points et d’ouvrir les fiches consacrées aux lieux.

![Carte illustrée de Belgique](assets/carte_belgique.png)

### 03 / Retrouver ses découvertes

*FAVORIS · PROFIL · PARAMÈTRES · JEUX*

Ajoutez des lieux à vos favoris, retrouvez vos endroits préférés et utilisez les expériences ludiques proposées dans l’application.

## ✦ Destinations à découvrir

Les huit lieux actuellement présentés dans l’application :

| DESTINATION | APERÇU |
| --- | --- |
| **Sahara de Lommel** | Une vaste étendue de sable entourée de pins, surnommée le désert du Limbourg. |
| **Mechelse Heide – Maasmechelen** | Des landes de bruyère et des points de vue panoramiques dans le parc national. |
| **Bois de Hal** | Une forêt célèbre pour son tapis de jacinthes bleues au printemps. |
| **Hautes Fagnes** | Un plateau sauvage de tourbières et de caillebotis. |
| **Cascade du Bayehon** | Une cascade nichée près de Malmedy. |
| **Vallée du Ninglinspo** | Une rivière torrentielle et des vasques naturelles au cœur des Ardennes. |
| **Vallée de la Semois** | Des méandres spectaculaires, des crêtes boisées et des panoramas emblématiques. |
| **Fondry des Chiens** | Un impressionnant canyon calcaire surnommé le « Grand Canyon belge ». |

### Quelques paysages de l’application

Les images ci-dessous sont les ressources utilisées par les fiches des destinations dans l’application.

| Sahara de Lommel | Mechelse Heide – Maasmechelen |
| --- | --- |
| ![Sahara de Lommel](assets/4.jpg) | ![Mechelse Heide](assets/6.webp) |

| Bois de Hal | Hautes Fagnes |
| --- | --- |
| ![Bois de Hal](assets/32.jpeg) | ![Hautes Fagnes](assets/36.jpg) |

| Cascade du Bayehon | Vallée du Ninglinspo |
| --- | --- |
| ![Cascade du Bayehon](assets/25.jpg) | ![Vallée du Ninglinspo](assets/28.webp) |

| Vallée de la Semois | Fondry des Chiens |
| --- | --- |
| ![Vallée de la Semois](assets/11.jpg) | ![Fondry des Chiens](assets/20.jpg) |

## ✦ Fonctionnalités

- Carte illustrée et interactive de la Belgique avec des points de découverte.
- Fiches détaillées consacrées aux huit lieux naturels.
- Découverte des paysages par catégories.
- Système de favoris pour retrouver ses lieux préférés.
- Profil personnalisable avec prénom et avatar.
- Paramètres et choix de la langue.
- Expérience ludique « brume mystère » autour des lieux favoris.
- Duel de destinations pour comparer des lieux favoris.
- Interface et contenus traduits en cinq langues.

## ✦ Langues disponibles

| LANGUE | CODE |
| --- | --- |
| 🇫🇷 Français | `fr` |
| 🇬🇧 Anglais | `en` |
| 🇳🇱 Néerlandais | `nl` |
| 🇩🇪 Allemand | `de` |
| 🇸🇦 Arabe | `ar` |

## ✦ Technologies

| TECHNOLOGIE | UTILISATION |
| --- | --- |
| Flutter / Dart | Développement de l’application multiplateforme. |
| Material | Composants et interface Flutter. |
| Shared Preferences | Conservation locale des préférences, de la langue et des informations de profil. |
| URL Launcher | Ouverture de liens externes. |

## ✦ Installer le projet

**Prérequis :** [Flutter](https://docs.flutter.dev/get-started/install) installé et configuré, ainsi que Git.

```bash
git clone https://github.com/Coco921609/Belgique-Ailleurs.git
cd Belgique-Ailleurs
flutter pub get
flutter run
```

Pour générer la version Web :

```bash
flutter build web --base-href "/Belgique-Ailleurs/"
```

## ✦ Télécharger et consulter le projet

- **Code source :** [GitHub – Belgique-Ailleurs](https://github.com/Coco921609/Belgique-Ailleurs)
- **Documentation Flutter :** [docs.flutter.dev](https://docs.flutter.dev/)

---

<div align="center">

**BELGIQUE AILLEURS**

*Les paysages qui font voyager.*

</div>

---

# ✦ Ouvrir ce projet Flutter dans Android Studio

Ce guide explique comment récupérer, configurer et lancer Belgique Ailleurs avec Android Studio sous Windows, macOS (pour iOS) et Linux.

## 1. Installer les outils nécessaires

Installez les outils suivants avant d’ouvrir le projet :

- [Git](https://git-scm.com/downloads)
- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- [Android Studio](https://developer.android.com/studio)

Dans Android Studio, ouvrez **Settings / Preferences → Plugins → Marketplace**, recherchez Flutter et installez le plugin Flutter. Le plugin Dart sera également proposé. Redémarrez Android Studio.

Dans **SDK Manager**, installez un Android SDK récent ainsi que les outils de plateforme et de compilation proposés. Dans **Device Manager**, créez un émulateur Android ou préparez un téléphone avec le débogage USB activé.

## 2. Récupérer le projet

Ouvrez un terminal (PowerShell sous Windows, Terminal sous macOS ou Linux), puis exécutez :

```bash
git clone https://github.com/Coco921609/Belgique-Ailleurs.git
cd Belgique-Ailleurs
```

Vérifiez que vous êtes dans le dossier `Belgique-Ailleurs`, celui qui contient le fichier `pubspec.yaml`.

## 3. Configurer Windows

1. Téléchargez le SDK Flutter pour Windows et décompressez-le dans un emplacement simple, par exemple `C:\src\flutter`.
2. Ajoutez `C:\src\flutter\bin` à la variable d’environnement `Path` de Windows.
3. Fermez puis rouvrez PowerShell et vérifiez l’installation :

   ```powershell
   flutter --version
   flutter doctor
   ```

4. Dans Android Studio, ouvrez **SDK Manager** et installez le SDK Android et les outils nécessaires.
5. Acceptez les licences Android :

   ```powershell
   flutter doctor --android-licenses
   flutter doctor
   ```

6. Pour exécuter l’application Windows en version desktop, installez également Visual Studio avec la charge de travail **Desktop development with C++**. Android Studio seul ne fournit pas le compilateur Windows requis.

## 4. Configurer macOS et iOS

1. Installez Flutter pour macOS et ajoutez le dossier `flutter/bin` à votre `PATH` selon la documentation Flutter.
2. Installez Android Studio si vous souhaitez également lancer l’application sur Android.
3. Pour compiler ou lancer sur iPhone/iOS, installez Xcode depuis le Mac App Store.
4. Ouvrez Terminal et configurez les outils en ligne de commande :

   ```bash
   xcode-select --install
   sudo xcodebuild -runFirstLaunch
   flutter doctor
   ```

5. Ouvrez Xcode une première fois et acceptez ses conditions si cela est demandé.
6. Pour tester, démarrez un simulateur depuis Xcode (**Xcode → Open Developer Tool → Simulator**) ou connectez un iPhone autorisé.

**Important :** la compilation, la signature et l’exécution iOS nécessitent un Mac avec Xcode. Il n’est pas possible de construire une application iOS nativement depuis Windows ou Linux.

## 5. Configurer Linux

1. Installez Git et les dépendances système requises par Flutter pour votre distribution.
2. Téléchargez et installez le SDK Flutter pour Linux, puis ajoutez `flutter/bin` à votre `PATH`.
3. Installez Android Studio et les outils Android SDK.
4. Dans un terminal, vérifiez la configuration et acceptez les licences :

   ```bash
   flutter --version
   flutter doctor
   flutter doctor --android-licenses
   ```

5. Pour exécuter une version Linux desktop, installez également les dépendances de compilation Linux indiquées dans la documentation Flutter.

## 6. Ouvrir Belgique Ailleurs dans Android Studio

1. Lancez Android Studio.
2. Cliquez sur **Open**.
3. Sélectionnez le dossier cloné `Belgique-Ailleurs` (ne sélectionnez pas uniquement le dossier `android`).
4. Attendez l’indexation du projet.
5. Ouvrez le terminal intégré d’Android Studio et exécutez :

   ```bash
   flutter pub get
   ```

Si Android Studio demande de configurer le chemin du SDK Flutter, indiquez le dossier dans lequel vous avez installé Flutter.

## 7. Lancer l’application

1. Démarrez un émulateur depuis **Device Manager**, ou connectez un appareil physique.
2. Vérifiez que Flutter le détecte :

   ```bash
   flutter devices
   ```

3. Dans Android Studio, choisissez l’appareil dans la liste en haut, puis cliquez sur **Run ▶**. Vous pouvez aussi lancer depuis le terminal :

   ```bash
   flutter run
   ```

Pour lancer la version Web dans Chrome :

```bash
flutter run -d chrome
```

Pour générer les fichiers Web :

```bash
flutter build web --base-href "/Belgique-Ailleurs/"
```

## 8. En cas de problème

- Exécutez `flutter doctor -v` pour obtenir un diagnostic détaillé.
- Vérifiez que le dossier Flutter est bien dans le `PATH` et que le chemin du SDK est configuré dans Android Studio.
- Après avoir récupéré le projet ou modifié ses dépendances, relancez `flutter pub get`.
- Si aucun appareil n’apparaît, démarrez l’émulateur ou vérifiez la connexion USB et le débogage USB du téléphone.

Documentation officielle : [Installer Flutter](https://docs.flutter.dev/get-started/install) · [Configurer Android](https://docs.flutter.dev/platform-integration/android/setup) · [Configurer iOS](https://docs.flutter.dev/platform-integration/ios/setup) · [Configurer Linux](https://docs.flutter.dev/platform-integration/linux/setup) · [Configurer Windows](https://docs.flutter.dev/platform-integration/windows/setup)
'''

path = Path("/mnt/data/README_Belgique-Ailleurs.md")
path.write_text(content, encoding="utf-8")
print(f"Fichier créé : {path} ({path.stat().st_size} octets)")
