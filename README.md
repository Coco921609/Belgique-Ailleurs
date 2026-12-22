# 🇧🇪 Belgique Ailleurs

<p align="center">
  <strong>LES PAYSAGES QUI FONT VOYAGER, SANS QUITTER LA BELGIQUE.</strong><br>
  Découvrez des lieux naturels belges aux airs de destinations lointaines.
</p>

<p align="center">
  <a href="https://github.com/Coco921609/Belgique-Ailleurs">Code source</a>
</p>

---

## ✦ L'esprit de l'application

**Belgique Ailleurs** est une application mobile développée avec Flutter qui invite à explorer les paysages naturels les plus surprenants de Belgique. Dunes, landes, forêts, cascades, vallées et formations rocheuses : chaque destination révèle une autre facette du pays.

L'application associe une identité visuelle sombre et dorée, des photographies immersives, une carte interactive et des fiches de découverte pensées pour préparer ses escapades.

## ✦ Le parcours de l’application

![Schéma du parcours de Belgique Ailleurs](docs/parcours-application.svg)

1. **Ouverture et choix de la langue** — écran d'accueil animé et sélection de la langue.
2. **Présentation** — découverte du concept et des paysages belges.
3. **Création du profil** — prénom, choix du genre et avatar.
4. **Bienvenue** — transition vers l'exploration.
5. **Accueil et carte interactive** — repérage des lieux grâce aux points de destination.
6. **Fiches des destinations** — photos, informations, conseils et accès aux cartes.
7. **Favoris, défis et paramètres** — retrouver ses lieux, suivre ses visites et personnaliser l'application.

## ✦ Les destinations

L'application propose actuellement huit lieux à découvrir :

| Destination | Paysage |
| --- | --- |
| **Sahara de Lommel** | Étendue de sable et forêt de pins, surnommée le désert du Limbourg. |
| **Mechelse Heide – Maasmechelen** | Landes de bruyère et panoramas du parc national. |
| **Bois de Hal** | Forêt connue pour son tapis de jacinthes bleues au printemps. |
| **Hautes Fagnes** | Haut plateau de tourbières, de landes et de passerelles en bois. |
| **Cascade du Bayehon** | Cascade nichée dans un environnement forestier près de Malmedy. |
| **Vallée du Ninglinspo** | Rivière, passerelles et vasques naturelles dans les Ardennes. |
| **Vallée de la Semois** | Méandres de rivière, crêtes boisées et points de vue. |
| **Fondry des Chiens** | Paysage rocheux calcaire aux allures de canyon. |

## ✦ Fonctionnalités

- **Carte interactive de Belgique** avec des points de repère pour sélectionner les destinations.
- **Fiches détaillées des lieux** avec photographies, informations à connaître et conseils pratiques.
- **Favoris** pour conserver facilement ses destinations préférées.
- **Profil personnalisable** avec prénom, genre et avatar.
- **Paramètres** pour retrouver et modifier ses préférences.
- **Filtres géographiques** par région et province.
- **Informations pratiques** : durée estimée, niveau de difficulté et saison conseillée.
- **Défis nature** associés aux destinations.
- **Passeport nature** avec tampons de visite et badges à débloquer.
- **Boussole surprise** pour choisir une destination inattendue.
- **Envie du jour** : calme, aventure ou photographie.
- **Liens vers Google Maps** pour retrouver un lieu et préparer son trajet.

## ✦ Langues disponibles

L'application prend en charge cinq langues :

| Langue | Code |
| --- | --- |
| 🇫🇷 Français | `fr` |
| 🇬🇧 Anglais | `en` |
| 🇳🇱 Néerlandais | `nl` |
| 🇩🇪 Allemand | `de` |
| 🇸🇦 Arabe | `ar` |

L'interface prévoit également une présentation adaptée à l'écriture arabe de droite à gauche.

## ✦ Aperçu réel de l’application

Les captures doivent montrer les véritables écrans de l'application, une page par image, sans montage ni maquette. Elles seront ajoutées dans `docs/screenshots/` après leur capture depuis les écrans Flutter.

## ✦ Technologies

| Technologie | Utilisation |
| --- | --- |
| **Flutter / Dart** | Développement multiplateforme de l'application. |
| **Material** | Composants d'interface Flutter. |
| **Shared Preferences** | Mémorisation locale de la langue, du profil et des tampons de visite. |
| **URL Launcher** | Ouverture de Google Maps et des liens externes. |

## ✦ Structure du projet

```text
lib/
├── main.dart
├── ouverture.dart
├── accueil.dart
├── premium.dart
├── favoris.dart
├── parametres.dart
├── sahara_de_lommel.dart
├── mechelse.dart
├── Bois de Hal.dart
├── Hautes Fagnes.dart
├── Cascade du Bayehon.dart
├── Vallée du Ninglinspo.dart
├── Semois.dart
└── fondry.dart
```

## ✦ Installation

### Prérequis

- [Flutter](https://docs.flutter.dev/get-started/install)
- [Git](https://git-scm.com/)
- Android Studio ou Visual Studio Code

### Récupérer le projet

```bash
git clone https://github.com/Coco921609/Belgique-Ailleurs.git
cd Belgique-Ailleurs
flutter pub get
flutter run
```

### Lancer dans Chrome

```bash
flutter run -d chrome
```

### Générer la version Web

```bash
flutter build web --base-href "/Belgique-Ailleurs/"
```

## ✦ Ouvrir le projet dans Android Studio

1. Installez Flutter et Android Studio.
2. Dans Android Studio, installez les plugins **Flutter** et **Dart**.
3. Clonez le dépôt ou ouvrez le dossier local `Belgique-Ailleurs`.
4. Sélectionnez le dossier qui contient `pubspec.yaml`.
5. Ouvrez le terminal intégré et exécutez `flutter pub get`.
6. Démarrez un émulateur ou connectez un appareil Android.
7. Cliquez sur **Run ▶** ou lancez `flutter run`.

Pour vérifier votre installation :

```bash
flutter doctor
flutter devices
```

**Pour iOS :** la compilation nécessite un Mac équipé de Xcode.

## ✦ Projet

- **Dépôt GitHub :** [Coco921609/Belgique-Ailleurs](https://github.com/Coco921609/Belgique-Ailleurs)
- **Documentation Flutter :** [docs.flutter.dev](https://docs.flutter.dev/)

---

<p align="center">
  <strong>BELGIQUE AILLEURS</strong><br>
  <em>Les paysages qui font voyager.</em>
</p>
