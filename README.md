# 📱 Mobile Development

Mobile development projects built while learning Android and Flutter at **ENSA Fès**.

## Projects

| Project | Technologies | Description |
|---|---|---|
| [Calculator](./calculator) | Android, Java, XML | Login screen, standard and scientific calculator, and mathematical function grapher. |
| [Movie App](./movie_app) | Flutter, Dart | Movie discovery application using TMDB, with user accounts and personal watchlists. |

---

# 1. Calculator (Android / Java)

An Android calculator inspired by the Windows Calculator, featuring a login screen, standard and scientific calculation modes, and a mathematical function grapher.

## Features

- **Standard calculator:** Addition, subtraction, multiplication, division, powers, percentages and more.
- **Scientific calculator:** Trigonometric functions, logarithms, factorials, constants and advanced operations.
- **Function grapher:** Plot mathematical expressions such as `sin(x)`, `x^3 - 2x` and `1/x`.
- **Login system:** Username and password validation.
- **Error handling:** Handles division by zero, invalid logarithms, negative square roots and invalid factorials.
- **Graph interaction:** Zoom in and out using dedicated buttons.

## Screens

| Screen | File | Description |
|---|---|---|
| Login | `login.java` / `login.xml` | Username and password form. Opens the calculator after successful validation. |
| Calculator | `MainActivity.java` / `activity_calculator.xml` | Calculator interface with operation display and button grid. Switch between Standard and Scientific modes through the options menu. |
| Graph | `GraphicActivity.java` / `activity_graph.xml` | Enter a mathematical expression and press Tracer to draw its curve. Supports zooming. |

## Calculator Operations

**Standard mode**
- `+`, `−`, `×`, `÷`
- `x^y`, `%`, `1/x`, `x²`, `√x`
- Clear, clear entry, backspace and decimal separator.

**Scientific mode**
- `sin`, `cos`, `tan`
- `log`, `ln`
- `π`, `e`, `abs`, `n!`

**Angle conventions:**
- Calculator trigonometric functions use degrees.
- Graph expressions use radians.

## Technologies

- Java 11
- Android Studio
- XML layouts (ConstraintLayout, LinearLayout)
- Material Components
- Minimum SDK: 29
- Target SDK: 37

## Project Structure

```text
calculator/app/src/main/
├── java/com/example/myapplication/
│   ├── login.java
│   ├── MainActivity.java
│   ├── GraphicActivity.java
│   ├── CurveView.java
│   └── ExpressionParser.java
└── res/
    ├── layout/
    ├── menu/
    │   └── main_menu.xml
    └── values/
```

- `MainActivity.java`: Calculator logic.
- `GraphicActivity.java`: Graph screen logic.
- `CurveView.java`: Custom Android View responsible for drawing curves.
- `ExpressionParser.java`: Parses mathematical expressions such as `sin(x)^2 + 1`.

## Screenshots

| Login | Menu |
|:---:|:---:|
| ![Login](screenshots/login.png) | ![Menu](screenshots/menu.png) |

| Standard | Scientific | Graph |
|:---:|:---:|:---:|
| ![Standard](screenshots/standart.png) | ![Scientific](screenshots/scientifique.png) | ![Graph](screenshots/graphique.png) |

## Run the Project

1. Open the `calculator` folder in Android Studio.
2. Wait for Gradle synchronization to finish.
3. Run the application on an emulator or physical Android device.
4. Use the following demo credentials:

   - **Username:** `admin`
   - **Password:** `1234`

---

# 2. Movie App (Flutter / Dart)

A movie discovery application that displays popular movies using the [TMDB API](https://www.themoviedb.org/), with local user accounts and personalized watchlists.

## Features

- **User authentication:** Register, log in and log out.
- **Session persistence:** Stay logged in between application launches.
- **Movie discovery:** Browse popular movies from TMDB in French.
- **Genre filtering:** Filter movies by their genres.
- **Infinite scrolling:** Automatically load additional movie pages while scrolling.
- **Personal watchlist:** Add or remove movies from your watchlist.
- **Watched status:** Mark saved movies as watched.
- **Animated interface:** Animated movie cards and a scrolling wheel featuring the 15 most popular movies.
- **Account management:** Each account has its own watchlist.

## Screens

| Screen | File | Description |
|---|---|---|
| Login | `login_screen.dart` | Email and password fields with validation and registration link. |
| Register | `register_screen.dart` | Registration form with name, email and password validation. |
| Main Shell | `main_shell.dart` | App bar, navigation drawer, user information, logout and bottom navigation. |
| Home | `home_screen.dart` | Popular movies, genre filtering, movie grid, infinite scrolling and loading/error states. |
| Watchlist | `watchlist_screen.dart` | Displays saved movies, with options to mark them as watched or remove them. |

## Technologies

- **Framework:** Flutter
- **Language:** Dart
- **State management:** Provider
- **API requests:** HTTP
- **Image loading and caching:** Cached Network Image
- **Local storage:** Shared Preferences
- **Password hashing:** Crypto (SHA-256)

> **Note:** User accounts and watchlists are stored locally on the device for learning purposes. This project does not implement production-grade authentication or secure server-side account management.

## Project Structure

```text
movie_app/
└── lib/
    ├── main.dart
    ├── core/
    │   ├── api_service.dart
    │   └── constants.dart
    ├── models/
    │   ├── movie.dart
    │   ├── genre.dart
    │   ├── user.dart
    │   └── watch_item.dart
    ├── providers/
    │   ├── auth_provider.dart
    │   └── watchlist_provider.dart
    ├── services/
    │   ├── auth_service.dart
    │   └── watchlist_service.dart
    ├── screens/
    │   ├── login_screen.dart
    │   ├── register_screen.dart
    │   ├── main_shell.dart
    │   ├── home_screen.dart
    │   └── watchlist_screen.dart
    └── widgets/
        ├── movie_card.dart
        ├── genre_dropdown.dart
        └── popular_wheel.dart
```

- `main.dart`: Initializes providers and the authentication gate.
- `api_service.dart`: Handles TMDB API requests.
- `providers/`: Manages authentication and watchlist state.
- `services/`: Handles local authentication and watchlist operations.
- `screens/`: Contains the application's main screens.
- `widgets/`: Reusable UI components.

## Screenshots

### Authentication

| Login | Register |
|:---:|:---:|
| ![Login](screenshots/login-1.png) | ![Register](screenshots/inscription.png) |

### Movie Discovery

| Homepage | Genre Filtering |
|:---:|:---:|
| ![Homepage](screenshots/homepage.png) | ![Genre](screenshots/genre.png) |

### Watchlist

| Add to Watchlist | Watchlist |
|:---:|:---:|
| ![Add Button](screenshots/add.png) | ![Watchlist](screenshots/watchlist.png) |

### Navigation Menu

![Navigation Menu](screenshots/menu-1.png)

## Run the Project

1. Get a free API key from [TMDB](https://www.themoviedb.org/settings/api).
2. Clone the repository.
3. Open a terminal inside the `movie_app` directory.
4. Install dependencies:

```bash
flutter pub get
```

5. Run the application with your API key:

```bash
flutter run --dart-define=TMDB_KEY=your_api_key_here
```

---

## Author

**Mouad**  
Engineering Student at ENSA Fès  
Interested in Software Engineering, Mobile Development and Artificial Intelligence.
