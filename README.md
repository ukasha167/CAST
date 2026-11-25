# CAST

A weather app in Flutter with one loud idea: the temperature is the screen. Today, the next six days, hourly cards, air quality and the sun's arc, from Open-Meteo with no API key.

![CAST on an iPhone: today in Malé at 26° with the hourly cards, tomorrow's page, the metrics grid with AQI 56 and the sunrise arc, and city search](docs/collage.jpg)

![Flutter](https://img.shields.io/badge/Flutter-3-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.11-0175C2?logo=dart&logoColor=white)
![Open-Meteo](https://img.shields.io/badge/Open--Meteo-weather_·_air_quality-FF8800)
![ChangeNotifier](https://img.shields.io/badge/state-ChangeNotifier-6E6E6E)
![Android · iOS](https://img.shields.io/badge/Android_·_iOS-3DDC84?logo=android&logoColor=white)

Screens from the iOS simulator in Malé, Maldives, on a rainy night in late November, which is why the hourly cards show clouds with a moon.

## What it does

- Today's temperature, high and low, wind and humidity, with the next 24 hours as cards that scroll sideways
- Swipe sideways for the next 6 days, each with its own hourly cards
- US AQI, UV index, sunrise and sunset on a drawn arc, pressure, visibility and cloud cover
- Search any city (results update 300 ms after you stop typing), or go back to your own location
- °C or °F and km/h or mph, remembered between launches along with the last city

## How it is built

- **One controller, plain widgets.** `WeatherController` (a `ChangeNotifier`) owns fetching, caching and formatting. Screens and widgets only read from it. The first version was one large `main.dart`; it was split into `controllers/`, `screens/` and `widgets/`.
- **Two requests at once.** Weather and air quality come from two Open-Meteo endpoints, fetched in parallel with `Future.wait`.
- **Unit switches never refetch.** The raw JSON stays in the controller. Changing °C to °F re-formats from that cache.
- **The searched city's own clock.** Open-Meteo returns `utc_offset_seconds`, and the app uses it to work out "now" in the searched city. Before that fix, every city showed the phone's local time.
- **Location edge cases.** If location permission is denied for good, the app opens the system settings instead of failing quietly.
- **The sunrise arc** is a `CustomPainter` (`SunrisePainter` in `lib/widgets/detailed_metrics.dart`).

## Run it

```bash
git clone https://github.com/ukasha167/CAST.git
cd CAST
flutter pub get
flutter run
```

No API key is needed. In the iOS simulator, set a location under Features > Location, or search for a city.

## Data

Weather and air quality from [Open-Meteo](https://open-meteo.com/) (CC BY 4.0). City search from the Open-Meteo geocoding API.

## Not done yet

- No tests beyond Flutter's default one, which no longer matches the app
- Two network errors are caught and dropped without telling the user
- The app id is still `com.example.weather_app`
