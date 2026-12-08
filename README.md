# Dev Mobile

Mobile development projects built while learning Android and Flutter at ENSA Fès.

| Project | Tech | Description |
|---------|------|-------------|
| [calculator](./calculator) | Android Studio, Java, XML | Login + standard / scientific calculator + function grapher |
| [movie_app](./movie_app) | Flutter, Dart | Movie discovery app (TMDB) with accounts and a personal watchlist |

---

## 1. Calculator (Android / Java)

An Android calculator inspired by the Windows calculator, with a login screen and a graph mode.

### Screens

| Screen | File | What it does |
|--------|------|--------------|
| Login | `login.java` / `login.xml` | Username + password form. Opens the calculator when the credentials are correct. |
| Calculator | `MainActivity.java` / `activity_calculator.xml` | Display, operation line and button grid. Switch between **Standard** and **Scientifique** from the options menu. |
| Graph | `GraphicActivity.java` / `activity_graph.xml` | Type a formula in `x` (for example `sin(x)`, `x^3 - 2x`, `1/x`), press **Tracer** to draw it, and zoom in or out with `+` / `-`. |

### Features
- Operations: `+`, `−`, `×`, `÷`, `x^y`, `%`, `1/x`, `x²`, `√x`
- Editing: `C`, `CE`, backspace, decimal comma
- Scientific mode: `sin`, `cos`, `tan`, `log`, `ln`, `π`, `e`, `abs`, `n!`
- Trigonometric functions in the calculator work in **degrees**
- Error handling for division by zero, negative square roots, invalid `log` / `ln` and invalid factorials
- Graph mode with a custom expression parser (`ExpressionParser.java`) and a custom drawing view (`CurveView.java`); the graph works in **radians**

### Tech
- Java 11
- XML layouts (ConstraintLayout, LinearLayout)
- Material Components
- `minSdk 29`, `targetSdk 37`

### Project structure
```
calculator/app/src/main/
├── java/com/example/myapplication/
│   ├── login.java              # login screen
│   ├── MainActivity.java       # calculator logic
│   ├── GraphicActivity.java    # graph screen
│   ├── CurveView.java          # custom View that draws the curve
│   └── ExpressionParser.java   # parses formulas like "sin(x)^2 + 1"
└── res/
    ├── layout/                 # login.xml, activity_calculator.xml, activity_graph.xml
    ├── menu/main_menu.xml      # Standard / Scientifique / Graphique
    └── values/                 # colors, strings, themes
```

### Run
1. Open the `calculator` folder in Android Studio
2. Wait for the Gradle sync to finish
3. Run the app on an emulator or a physical device
4. Log in with `admin` / `1234`

## Screenshots

| Login |
|---|
| ![Login](screenshots/login.png) |

| STANDART | SCIENTIFIQUE | GRAPHIQUE |
|---|---|---|
| ![standart](screenshots/standart.png) | ![scientifique](screenshots/scientifique.png) | ![graphique](screenshots/graphique.png) |

Menu:

![Menu](screenshots/menu.png)

---

## 2. Movie App (Flutter)

A movie app that shows popular movies from [The Movie Database (TMDB)](https://www.themoviedb.org/), with local user accounts and a personal "to watch" list.

### Screens

| Screen | File | What it does |
|--------|------|--------------|
| Login | `login_screen.dart` | Email and password with validation. Link to registration. |
| Register | `register_screen.dart` | Name, email and password with validation. |
| Main shell | `main_shell.dart` | App bar, side drawer (user name, email, initials avatar, logout) and bottom navigation between *Découvrir* and *À voir*. |
| Home (Découvrir) | `home_screen.dart` | "Films populaires" wheel at the top, genre dropdown, 2-column movie grid with infinite scroll, loading and error states with a retry button. |
| Watchlist (À voir) | `watchlist_screen.dart` | List of saved movies. Mark a movie as watched or remove it. |

### Features
- Register, log in and log out. The session is kept between launches.
- Popular movies from TMDB (French language)
- Filter movies by genre
- Infinite scroll (loads more pages as you scroll)
- Add or remove a movie from your watchlist with the bookmark button on each card
- A separate watchlist for each account
- Animated movie cards and a scrolling wheel of the top 15 popular movies

### Tech
- Flutter / Dart
- State management: `provider`
- Network: `http`
- Images: `cached_network_image`
- Local storage: `shared_preferences` (accounts and watchlists)
- Password hashing: `crypto` (SHA-256)

> Accounts are stored **locally on the device** for learning purposes. This is not a real authentication system.

### Project structure
```
movie_app/lib/
├── main.dart                  # providers + AuthGate (login or app)
├── core/
│   ├── api_service.dart       # TMDB requests (popular, by genre, genres)
│   └── constants.dart         # base URLs and API key
├── models/                    # movie.dart, genre.dart, user.dart, watch_item.dart
├── providers/                 # auth_provider.dart, watchlist_provider.dart
├── services/                  # auth_service.dart, watchlist_service.dart
├── screens/                   # login, register, main_shell, home, watchlist
└── widgets/                   # movie_card, genre_dropdown, popular_wheel
```

### Run
1. Get a free API key from [TMDB](https://www.themoviedb.org/settings/api)
2. Run the app with your key:
```bash
cd movie_app
flutter pub get
flutter run --dart-define=TMDB_KEY=your_api_key_here
```


---

## Screenshots

| Login | Register |
|---|---|
| ![Login](screenshots/login-1.png) | ![Inscription](screenshots/inscription.png) |

| HOMEPAGE | GENRE | 
|---|---|---|
| ![standart](screenshots/homepage.png) | ![scientifique](screenshots/genre.png) |

| ADD BUTTON | WATCHLIST |
|---|---|
| ![add button](screenshots/add.png) | ![watchlist](screenshots/watchlist.png) |

Menu:

![Menu](screenshots/menu.png)

## Author

Mouad, ENSA Fès
