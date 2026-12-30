# News Cloud

A Flutter news reader with headlines by category.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white) ![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)

## Features

- General headlines on the home screen
- Seven categories: business, entertainment, technology, health, science, sports and weather
- Each article shows its image, title and description

## How it works

`NewsService` requests articles from [NewsAPI](https://newsapi.org) with Dio and converts them to `ServiceModel` objects. The home screen uses slivers, so the categories and articles scroll together.

```text
lib/
├── Components/   article and category widgets, request handling
├── Models/       article and category models
├── Screens/      home and category pages
└── Services/     NewsAPI client
```

## Getting started

You need the Flutter SDK (Dart 3.4.3 or newer) and an Android or iOS device or emulator.

```bash
git clone https://github.com/alitoson123/News-app.git
cd News-app
flutter pub get
flutter run
```

Get a free key from [newsapi.org](https://newsapi.org/register) and set it in `lib/Services/news_service.dart`.

## Author

**Ali Toson**, Flutter developer · [Portfolio](https://ali-toson.vercel.app) · [LinkedIn](https://www.linkedin.com/in/ali-toson/) · [GitHub](https://github.com/alitoson123)
