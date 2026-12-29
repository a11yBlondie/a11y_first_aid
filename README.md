# Fresh Market

A small grocery demo app built with Flutter 3.47.8.

Everything runs on mock data: no network, no API keys.

| Products | Basket |
|---|---|
| ![Products](docs/screenshots/home.png) | ![Basket](docs/screenshots/cart.png) |

- **Products**: a promo banner, a "Popular this week" carousel and an "All products" grid. You can add products to the basket and mark favourites.
- **Basket**: change quantities, remove items and place an order. There is no payment step: placing the order only clears the basket.

## Getting started

Please do these steps **before the session**. They take about 15 minutes if Flutter is already installed.

### 1. What you need

| Tool | Version | Check with |
|---|---|---|
| Flutter | **3.47.0 or newer** | `flutter --version` |
| Dart | **3.13.0 or newer** (comes with Flutter, no separate install) | `dart --version` |
| Git | any recent version | `git --version` |
| IDE | VS Code with the *Flutter* extension, or Android Studio with the *Flutter* plugin | |
| Device | An Android phone/emulator **or** an iPhone/iOS simulator (iOS needs a Mac with Xcode) | `flutter devices` |

Don't have Flutter yet? Follow the official guide: https://docs.flutter.dev/get-started/install

Have an older Flutter? Update it:

```bash
flutter upgrade
```

### 2. Check your setup

```bash
flutter doctor
```

Fix anything marked with ✗ for the platform you will use (Android toolchain or Xcode).
Warnings for platforms you don't use (for example Chrome or Visual Studio) are fine.

### 3. Clone the project

```bash
git clone https://github.com/a11yBlondie/a11y_first_aid.git
cd a11y_first_aid
```

No Git? Download the project as a ZIP from the repository page, unzip it and open the folder.

### 4. Install dependencies

```bash
flutter pub get
```

If you see an error that says `a11y_first_aid requires Flutter SDK version >=3.47.0`,
your Flutter is too old: run `flutter upgrade` and try again.

### 5. Run the app

Start an emulator or connect your phone (with USB debugging on Android), then:

```bash
flutter devices   # your device should be on the list
flutter run
```

You can also press **Run** (▶) in your IDE.
You should see the Fresh Market home screen with products. 🎉

### 6. Run the tests

```bash
flutter test
```

All tests should pass.

### Troubleshooting

| Problem | Fix |
|---|---|
| `flutter: command not found` | Flutter is not on your `PATH`. See the install guide above |
| Version error during `flutter pub get` | `flutter upgrade` |
| `No devices found` | Start an emulator / simulator, or connect your phone and allow USB debugging |
| Strange build errors after upgrading | `flutter clean && flutter pub get`, then run again |
| iOS: signing error on a real iPhone | Open `ios/Runner.xcworkspace` in Xcode, choose your team under *Signing & Capabilities* |

## Architecture

The app uses a feature-first layout with layered MVVM (`ChangeNotifier` view models + `ListenableBuilder`, no third-party packages).

```
lib/
├── main.dart
├── app/                       # App root, routes, dependency wiring
├── core/
│   ├── formatting/            # PriceFormatter
│   ├── theme/                 # Colors and ThemeData
│   └── widgets/               # AppToast, DecorativeDivider
└── features/
    ├── products/
    │   ├── data/              # Mock data source, DTO, repository impl
    │   ├── domain/            # Product entity, repository contract
    │   └── presentation/      # ProductsViewModel, screen, widgets
    └── cart/
        ├── data/              # In-memory cart repository
        ├── domain/            # CartItem entity, repository contract
        └── presentation/      # CartViewModel, screen, widgets
```
