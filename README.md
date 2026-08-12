# Weather Forecast App — Setup Guide

## 1. File structure (copy exactly like this into `lib/`)

```
lib/
 ├─ main.dart
 ├─ models/
 │   ├─ current_weather.dart
 │   └─ forecast_item.dart
 ├─ services/
 │   ├─ weather_service.dart
 │   ├─ location_service.dart
 │   └─ weather_exception.dart
 ├─ screens/
 │   └─ home_screen.dart
 ├─ widgets/
 │   ├─ current_weather_card.dart
 │   ├─ forecast_list.dart
 │   └─ weather_metric.dart
 └─ utils/
     └─ constants.dart
```

In Android Studio: right-click `lib` → New → Package (folder), name it
`models`, then repeat for `services`, `screens`, `widgets`, `utils`.
Then right-click each folder → New → Dart File, and paste the matching
code.

## 2. Replace `pubspec.yaml`

Copy the given `pubspec.yaml` content over your existing one, then run:

```
flutter pub get
```

## 3. Add Android permissions (important — GPS won't work without this)

Open `android/app/src/main/AndroidManifest.xml` and add these two lines
**above** the `<application>` tag:

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
<uses-permission android:name="android.permission.INTERNET"/>
```

## 4. Minimum SDK version

Open `android/app/build.gradle.kts` (or `build.gradle`) and make sure:

```
minSdk = 21
```

## 5. Run

```
flutter run
```

## Notes

- Your OpenWeatherMap API key is already set in `lib/utils/constants.dart`.
  A brand-new free key can take 10 minutes to a few hours to activate.
- The app defaults to **London** on first launch, then you can search
  any city or tap the location icon (top-right) to use GPS.
- Pull down on the screen to refresh the current city/location.
