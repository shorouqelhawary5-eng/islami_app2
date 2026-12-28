# Islami App 🕌

A Flutter app for reading the Quran and Hadith, counting tasbeeh and listening to Quran radio and reciters.

> **About this project:** The UI design was provided as part of a Flutter course. I implemented the app myself in Flutter.

## Screenshots

| Onboarding | Quran | Sura Details | Hadith |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/onboarding.jpeg" width="200"> | <img src="screenshots/quran.jpeg" width="200"> | <img src="screenshots/sura.jpeg" width="200"> | <img src="screenshots/hadith.jpeg" width="200"> |

| Hadith Details | Sebha | Radio | Reciters |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/hadith_details.jpeg" width="200"> | <img src="screenshots/sebha.jpeg" width="200"> | <img src="screenshots/radio.jpeg" width="200"> | <img src="screenshots/reciters.jpeg" width="200"> |

## Features

- **Splash and onboarding** screens
- **Quran:** sura list, search by sura name, verse-by-verse reading and a "Most Recently" read section
- **Hadith:** swipeable carousel with a details screen for each hadith
- **Sebha:** digital tasbeeh counter
- **Radio and Reciters:** streaming Quran radio stations and reciters

## Tech Stack

| Purpose | Package |
|---|---|
| State management | `provider` |
| Networking | `dio` |
| JSON serialization | `json_annotation`, `json_serializable` |
| Audio streaming | `just_audio` |
| Local storage | `shared_preferences` |
| Responsive UI | `flutter_screenutil` |
| UI components | `carousel_slider`, `dots_indicator`, `animated_toggle_switch` |
| Splash screen | `flutter_native_splash` |

## Getting Started

```bash
git clone https://github.com/shorouqelhawary5-eng/islami_app2.git
cd islami_app2
flutter pub get
flutter run
```

An internet connection is required for the radio and reciters.

## Author

**Shorouq El-Hawary**, Flutter Developer
[GitHub](https://github.com/shorouqelhawary5-eng)
