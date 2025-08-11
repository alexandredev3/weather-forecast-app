# 🌤️ Weather Forecast App

A modern, clean weather forecast application built with Flutter that provides real-time weather information based on your location. The app features user authentication, location-based weather data, and a beautiful, intuitive interface.

## 📱 Screenshots

<div align="center">
  <img src=".github/images/sign_in.png" width="250" alt="Sign In" />
  <img src=".github/images/sign_up.png" width="250" alt="Sign Up" />
  <img src=".github/images/home.png" width="250" alt="Home Screen" />
</div>

## ✨ Features

- **🔐 User Authentication**: Secure sign-in and sign-up functionality
- **📍 Location-Based Weather**: Automatic location detection for accurate weather data
- **🌡️ Comprehensive Weather Info**:
  - Current temperature and "feels like" temperature
  - Humidity levels
  - Wind speed
  - Weather descriptions
  - Daily forecasts with min/max temperatures
  - Sunrise and sunset times
- **🎨 Beautiful UI**: Clean, modern interface with weather-appropriate themes
- **📊 5-Day Forecast**: Extended weather predictions
- **🔄 Real-time Updates**: Current weather conditions using OpenWeather API

## 🏗️ Architecture

This project follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── core/                   # Core utilities and dependency injection
├── data/                   # Data layer (repositories, data sources, DTOs)
├── domain/                 # Business logic (entities, use cases, repositories)
├── ui/                     # Presentation layer (pages, controllers, widgets)
├── services/               # External services (location, etc.)
└── config/                 # App configuration
```

### Key Design Patterns:

- **Repository Pattern**: Clean data access abstraction
- **Dependency Injection**: Using GetIt for dependency management
- **Either/Failure**: Functional error handling with Dartz
- **Clean Architecture**: Separation of business logic from UI

## 🛠️ Technologies & Dependencies

- **Flutter**: `^3.32.4`
- **Dart**: `^3.8.1`

### Key Dependencies:

- `geolocator`: Location services
- `dio`: HTTP client for API calls
- `dartz`: Functional programming (Either, Failure handling)
- `get_it`: Dependency injection
- `flutter_secure_storage`: Secure local storage
- `flutter_dotenv`: Environment variable management
- `equatable`: Value equality comparisons
- `intl`: Internationalization support

### Dev Dependencies:

- `mockito` & `mocktail`: Testing frameworks
- `flutter_test`: Unit and widget testing

## 🚀 Getting Started

### Prerequisites

- Flutter SDK `>=3.8.1`
- Dart SDK `>=3.8.1`
- Android Studio / VS Code
- An OpenWeather API key

### Installation

1. **Clone the repository**

   ```bash
   git clone <repository-url>
   cd weatherforecast
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Set up environment variables**

   Create a `.env` file in the root directory:

   ```env
   OPEN_WEATHER_API_URL=https://api.openweathermap.org
   OPEN_WEATHER_API_KEY=your_openweather_api_key_here
   ```

   > **Get your API key**: Sign up at [OpenWeather](https://openweathermap.org/api) and get your free API key.

4. **Configure permissions**

   The app requires location permissions. These are already configured in the project:

   - **Android**: Location permissions in `android/app/src/main/AndroidManifest.xml`
   - **iOS**: Location permissions in `ios/Runner/Info.plist`

5. **Run the app**
   ```bash
   flutter run
   ```

## 📱 Platform Support

- ✅ **Android** (API 21+)
- ✅ **iOS** (iOS 12.0+)
- ✅ **Web**
- ✅ **Windows**
- ✅ **macOS**
- ✅ **Linux**

## 🧪 Testing

Run the test suite:

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage
```

The project includes comprehensive tests for:

- Data layer (repositories, data sources)
- Domain layer (use cases)
- Services (location, weather)

## 🔧 Development

### Project Structure

```
lib/
├── core/
│   ├── container/          # Dependency injection setup
│   └── exceptions/         # Custom exceptions and failures
├── data/
│   ├── dtos/              # Data transfer objects
│   ├── mappers/           # Data mapping utilities
│   ├── models/            # Data models
│   ├── repositories/      # Repository implementations
│   └── sources/           # External data sources
├── domain/
│   ├── entities/          # Business entities
│   ├── repositories/      # Repository contracts
│   ├── services/          # Service contracts
│   └── usecases/          # Business use cases
├── services/              # Service implementations
└── ui/
    ├── controllers/       # State management
    ├── pages/            # App screens
    ├── styles/           # UI styling
    └── extensions/       # UI extensions
```

### Code Style

This project follows Flutter's recommended linting rules:

- Uses `flutter_lints` for code analysis
- Configured in `analysis_options.yaml`

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is for educational purposes. Please ensure you comply with OpenWeather's API terms of service.

## 🙏 Acknowledgments

- [OpenWeather](https://openweathermap.org/) for providing the weather API
- [Flutter](https://flutter.dev/) team for the amazing framework
- Icons and design inspiration from modern weather apps

---

<div align="center">
  <p>Made with ❤️ using Flutter</p>
</div>
