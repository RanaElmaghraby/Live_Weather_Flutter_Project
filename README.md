# 🌤️ Live Weather App
## 🎥 Demo Video
https://drive.google.com/file/d/1H1LNcPLJ-k_zJIfqeH9XpYdPYvLyW_P2/view?usp=sharing

## 📌 Project Overview

Live Weather is a Flutter application that displays real-time weather information for different cities.

Users can select a city and view its current temperature and wind speed. The app uses Open-Meteo API to fetch weather data and Riverpod for state management.

## ✨ Features

- Display current weather information.
- Select between five cities:
  - Cairo
  - Amman
  - Riyadh
  - Dubai
  - London
- Show temperature in Celsius.
- Show wind speed in km/h.
- Animated weather icons based on temperature.
- Refresh weather data.
- Responsive layout for different screen sizes.
- Loading and error states.

## 🛠️ Technologies Used

- **Flutter & Dart:** Application development.
- **Riverpod:** State management.
- **Dio:** HTTP requests and API communication.
- **Open-Meteo API:** Weather data provider.

## 📁 Project Structure

The project follows a simple and organized structure, separating models, providers, repositories, screens, and reusable widgets.

```text
live_weather_app/
│
├── android/                  # Android platform configuration
├── ios/                      # iOS platform configuration
├── linux/                    # Linux desktop configuration
├── macos/                    # macOS desktop configuration
├── web/                      # Web platform files
├── windows/                  # Windows desktop configuration
│
├── assets/
│   └── images/
│       ├── welcome_bg.jpg
│       ├── welcome_bg2.jpg
│       └── welcome_bg3.jpg
│
├── lib/
│   │
│   ├── core/
│   │   └── app_colors.dart
│   │
│   ├── models/
│   │   ├── city.dart
│   │   ├── cities.dart
│   │   └── weather.dart
│   │
│   ├── providers/
│   │   ├── city_provider.dart
│   │   ├── dio_provider.dart
│   │   ├── weather_provider.dart
│   │   └── weather_repo_provider.dart
│   │
│   ├── repo/
│   │   └── weather_repo.dart
│   │
│   ├── screens/
│   │   └── home_screen.dart
│   │
│   ├── widgets/
│   │   ├── city_dropdown.dart
│   │   ├── weather_icon.dart
│   │   └── welcome_panel.dart
│   │
│   └── main.dart
│
├── test/
│   └── widget_test.dart
│
├── pubspec.yaml
├── pubspec.lock
├── analysis_options.yaml
├── .gitignore
├── .metadata
├── Demo_Video.mp4
├── Screenshot 2026-12-06 204203.png
└── Screenshot 2026-12-06 204223.png
```

## 📂 Folder & File Description

### 1. `lib/`

The main source code of the application. It contains all the Dart files responsible for the app's functionality and user interface.

### 2. `core/`

Contains shared application settings and common resources.

- **app_colors.dart:** Defines the application's color palette, including primary, secondary, background, surface, and accent colors.

### 3. `models/`

Contains the data models used throughout the application.

- **city.dart:** Defines the City model, including the city name, latitude, and longitude.
- **cities.dart:** Contains the predefined list of five supported cities and their geographic coordinates.
- **weather.dart:** Defines the Weather model and converts the API JSON response into temperature and wind speed values using a `fromJson` factory constructor.

### 4. `providers/`

Contains Riverpod providers responsible for managing application state and dependencies.

- **city_provider.dart:** Manages the currently selected city and provides a method to change it.
- **dio_provider.dart:** Creates and provides a shared Dio instance for making HTTP requests.
- **weather_repo_provider.dart:** Provides the WeatherRepo instance using the Dio provider.
- **weather_provider.dart:** Fetches weather data based on the currently selected city's coordinates and automatically updates when the selected city changes.

### 5. `repo/`

Contains the repository responsible for communicating with the weather API.

- **weather_repo.dart:** Sends HTTP GET requests to the Open-Meteo API using Dio, passes the city's latitude and longitude, and returns the parsed weather data.

### 6. `screens/`

Contains the main application screens.

- **home_screen.dart:** The main screen of the application. It displays the welcome panel, city selection dropdown, selected city name, temperature, wind speed, and weather icon. It also handles loading and error states and supports refreshing weather data.

### 7. `widgets/`

Contains reusable UI components used by the application.

- **city_dropdown.dart:** Displays the available cities and allows users to select a city.
- **weather_icon.dart:** Displays an animated weather icon based on the current temperature.
- **welcome_panel.dart:** Displays the welcome section with a background image.

### 8. `assets/`

Contains static resources used by the application.

- **images/:** Stores the background images used in the welcome panel.

### 9. `test/`

Contains automated tests for the application.

- **widget_test.dart:** Contains the default Flutter widget test file.

## ⚙️ Root Files

- **main.dart:** Application entry point. Initializes the Flutter app, wraps it with Riverpod's `ProviderScope`, and launches `HomeScreen`.
- **pubspec.yaml:** Defines project metadata, dependencies, SDK requirements, and asset declarations.
- **pubspec.lock:** Stores the exact resolved versions of project dependencies.
- **analysis_options.yaml:** Configures Dart static analysis and lint rules.
- **.gitignore:** Specifies generated files and folders that should not be tracked by Git.
- **.metadata:** Stores Flutter project metadata.

## 🔄 Application Workflow

The application follows this data flow:

```text
          User Opens App
                 |
                 v
             main.dart
                 |
                 v
             HomeScreen
                 |
                 v
          Select a City
                 |
                 v
       selectedCityProvider
                 |
                 v
          weatherProvider
                 |
                 v
       weatherRepoProvider
                 |
                 v
            dioProvider
                 |
                 v
           WeatherRepo
                 |
                 v
          Open-Meteo API
                 |
                 v
           Weather Model
                 |
                 v
       Display Weather Data
```

## 📸 

<img width="1595" height="757" alt="Screenshot 2026-12-06 204203" src="https://github.com/user-attachments/assets/744a5d05-49fa-46ec-9458-df877185f54f" />
<img width="1595" height="756" alt="Screenshot 2026-12-06 204223" src="https://github.com/user-attachments/assets/8e6bbdf2-141b-49e8-b7f2-82d3ef4cf333" />



## 🚀 How to Run the Project

1. Clone the repository:

   ```bash
   git clone YOUR_REPOSITORY_LINK
   ```

2. Navigate to the project directory:

   ```bash
   cd live_weather_app
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run the application:

   ```bash
   flutter run
   ```

## 🌐 API Used

**Open-Meteo API**

The application uses the current weather endpoint to retrieve:

- `temperature_2m`
- `wind_speed_10m`

API URL: https://api.open-meteo.com/v1/forecast

## 👨‍💻 Developer

Developed using Flutter and Dart.
