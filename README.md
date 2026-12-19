# 📱 Pokédex App — pokemon_client

Application Flutter connectée à une API REST Node.js/MongoDB, permettant de parcourir et filtrer les Pokémon et de consulter leur fiche détaillée. Interface aux couleurs du Pokédex : coque rouge, lentille bleue et cartes colorées selon le type du Pokémon.

Cette version est une réécriture du projet avec **Bloc** comme gestionnaire d'état.

---

## Aperçu

| Liste                                                           | Filtre par type                                                | Détail                                                       |
| --------------------------------------------------------------- | -------------------------------------------------------------- | ------------------------------------------------------------ |
| ![Liste des Pokémon](assets/screenshot/pokemon_list_screen.png) | ![Filtre par type](assets/screenshot/pokemon_filter_screen.png) | ![Fiche détail](assets/screenshot/pokemon_detail_screen.png) |

---

## Fonctionnalités

- **Liste des Pokémon** avec chargement paginé (infinite scroll, 20 Pokémon par page)
- **Filtre par type** via dropdown (18 types : Eau, Feu, Plante, etc.)
- **Fiche détail** avec stats, types, catégorie, poids et taille
- **États de chargement, vide et erreur** — Poké Ball animée pendant le chargement, message si aucun Pokémon, bouton « Réessayer » en cas d'erreur
- **URL de l'API configurable** au lancement (`--dart-define=API_URL=...`)
- **Design Pokédex** — en-tête rouge avec lentille et voyants, Poké Ball dessinée en code, couleur propre à chacun des 18 types

---

## Stack technique

| Couche           | Technologie                                 |
| ---------------- | ------------------------------------------- |
| Client           | Flutter (Dart) — Web                        |
| State management | Bloc (`flutter_bloc`) + `equatable`         |
| Navigation       | `Navigator` + `MaterialPageRoute`           |
| HTTP client      | `package:http`                              |
| Backend          | Node.js + Express                           |
| Base de données  | MongoDB                                     |

---

## Architecture

```
lib/
├── main.dart
├── core/
│   ├── common/
│   │   └── widgets/
│   │       ├── pokeball.dart
│   │       ├── pokedex_header.dart
│   │       ├── status_views.dart
│   │       └── styled_type.dart
│   ├── config/
│   │   ├── api_config.dart
│   │   └── theme.dart
│   ├── constants/
│   │   └── test_pokemon.dart
│   └── utils/
│       └── delayed_result.dart
└── src/
    ├── app.dart
    └── features/
        └── pokemon/
            ├── data/
            │   ├── pokemon_repository.dart
            │   ├── app_pokemon_repository.dart
            │   ├── local/
            │   │   └── local_pokemon_repository.dart
            │   └── remote/
            │       └── remote_pokemon_repository.dart
            ├── domain/
            │   ├── pokemon.dart
            │   ├── pokemon_page.dart
            │   ├── pokemon_type.dart
            │   ├── sprites.dart
            │   └── stats.dart
            └── presentation/
                ├── bloc/
                │   ├── pokemon_bloc.dart
                │   ├── pokemon_event.dart
                │   ├── pokemon_state.dart
                │   ├── pokemon_details_bloc.dart
                │   ├── pokemon_details_event.dart
                │   └── pokemon_details_state.dart
                ├── pokemon_list/
                │   ├── pokemon_list_screen.dart
                │   └── pokemon_card.dart
                └── pokemon_details/
                    └── pokemon_details_screen.dart
```

### Couche données

- `PokemonRepository` — interface commune (`fetchPokemons`, `fetchPokemonsByType`, `fetchPokemonById`)
- `RemotePokemonRepository` — appels HTTP vers l'API (timeout de 10 s, gestion des 404 et des réponses invalides)
- `AppPokemonRepository` — repository injecté dans l'application via `RepositoryProvider`, délègue à la source distante
- `LocalPokemonRepository` — implémentation locale avec quelques Pokémon de test (`core/constants/test_pokemon.dart`)

### Blocs

| Bloc                 | Événements                                                                   | État                                                                                    |
| -------------------- | ---------------------------------------------------------------------------- | --------------------------------------------------------------------------------------- |
| `PokemonBloc`        | `LoadPokemon`, `LoadMorePokemon`, `FilterPokemonByType`, `ClearErrorPokemon` | `PokemonState` : liste, type sélectionné, page courante / totale, chargement, erreur    |
| `PokemonDetailsBloc` | `LoadPokemonDetails`                                                         | `PokemonDetailsState` : `DelayedResult<Pokemon>`                                        |

`DelayedResult<T>` (`core/utils/delayed_result.dart`) représente un résultat asynchrone : `idle`, `inProgress`, `fromValue` ou `fromError`.

---

## Écrans

### Liste des Pokémon

- En-tête rouge façon Pokédex (lentille bleue, voyants) contenant le filtre
- Grille adaptative (2 colonnes sur mobile, davantage sur grand écran)
- Chaque carte est colorée selon le type principal et affiche le nom, les types, le numéro et le sprite
- **Infinite scroll** : chargement automatique de la page suivante à 300px du bas, ou dès l'affichage si l'écran n'est pas rempli
- **Dropdown de filtre** par type — sélectionner « Tous les types » recharge tous les Pokémon
- Snackbar en cas d'échec du chargement

![Liste](assets/screenshot/pokemon_list_screen.png)

### Filtre par type

- Chaque type du dropdown est précédé d'une pastille à sa couleur
- Le filtre repart de la première page et conserve la pagination

![Filtre](assets/screenshot/pokemon_filter_screen.png)

### Fiche détail

- En-tête dans la couleur du type avec Poké Ball en filigrane, nom, numéro et types
- Sprite qui déborde de l'en-tête sur la fiche blanche
- Barres de stats animées, couleur variable selon la valeur
- Bouton retour translucide sur l'en-tête coloré
- Tuiles « À propos » : catégorie, poids, taille
- Écran d'erreur avec bouton « Réessayer »

![Détail](assets/screenshot/pokemon_detail_screen.png)

---

## Thème Pokédex

Toutes les couleurs sont centralisées dans `core/config/theme.dart` (classe `PokedexTheme`) :

| Token        | Valeur    | Usage                         |
| ------------ | --------- | ----------------------------- |
| `red`        | `#DC0A2D` | Coque du Pokédex, boutons     |
| `lensBlue`   | `#29A9FF` | Lentille de l'en-tête         |
| `ledRed`     | `#FF6B6B` | Voyant rouge                  |
| `ledYellow`  | `#FFCB05` | Voyant jaune, focus du filtre |
| `ledGreen`   | `#3DDC84` | Voyant vert                   |
| `screenBg`   | `#F2F3F8` | Fond de l'écran               |
| `surface`    | `#FFFFFF` | Fiche détail, champs          |
| `ink`        | `#1D1F2B` | Texte principal               |
| `inkMuted`   | `#6B7185` | Texte secondaire              |

Chaque type (18 supportés) a sa couleur : elle sert de fond à la carte du Pokémon
dans la liste et à l'en-tête de sa fiche. La couleur du texte (blanc ou encre) est
choisie automatiquement selon la luminosité du fond. La Poké Ball est dessinée en
code (`core/common/widgets/pokeball.dart`).

---

## API Backend

Base URL par défaut : `https://lauper-dev.ch/api` (définie dans `core/config/api_config.dart`)

| Méthode | Endpoint                                   | Description     |
| ------- | ------------------------------------------ | --------------- |
| `GET`   | `/pokemons?page=N&limit=20`                | Liste paginée   |
| `GET`   | `/pokemons/type?type=Eau&page=N&limit=20`  | Filtre par type |
| `GET`   | `/pokemons/:id`                            | Pokémon par ID  |

La pagination retourne `{ pokemons, currentPage, totalPages }`.

---

## Lancer le projet

### Prérequis

- Flutter SDK ≥ 3.x
- Dart ≥ 3.13
- Node.js + MongoDB (uniquement pour lancer le backend en local)

### Installation

```bash
git clone https://github.com/lauper-dev/pokemon-client.git
cd pokemon-client

flutter pub get

flutter run -d chrome
```

### Utiliser une autre API

Par défaut, l'application utilise l'API déployée. Pour pointer vers un backend local :

```bash
flutter run -d chrome --dart-define=API_URL=http://localhost:3000
```

### Backend

```bash
git clone https://github.com/lauper-dev/pokemon_api.git
cd pokemon_api
npm install
npm start
# API disponible sur http://localhost:3000
```

---

## Dépendances Flutter

```yaml
dependencies:
  flutter_bloc: ^9.1.1
  equatable: ^3.0.0
  http: ^1.6.0
```

---

## Auteur

**Simon Lauper** — Étudiant en développement d'applications @ CEFF, Berne (CH)

[lauper-dev.ch](https://lauper-dev.ch)
