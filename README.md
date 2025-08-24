# WhatsApp Clone Flutter App

A modern WhatsApp clone built with Flutter using Clean Architecture principles. This application replicates the core features and UI/UX of WhatsApp with dark/light theme support.

## 🚀 Features

- **Complete WhatsApp UI/UX**: Faithful recreation of WhatsApp's design
- **Dark/Light Theme**: Toggle between dark and light modes
- **Chat System**: Send, receive, and delete messages
- **Stories Feature**: View and manage story updates
- **Contact Management**: View contact information and profile details
- **Search Functionality**: Search through chats and messages
- **Filter System**: Filter chats by All, Unread, Favorites, and Groups
- **Voice Messages**: Voice message UI components
- **Responsive Design**: Optimized for different screen sizes

## 📱 Screenshots

The app includes:
- Chat list with archived chats section
- Individual chat pages with message bubbles
- Stories/Updates page with channels
- Communities and Calls sections
- Profile and contact information dialogs

## 🏗️ Architecture

This project follows **Clean Architecture** principles with a feature-based folder structure:

```
lib/
├── core/                    # Core functionality
│   ├── constants/          # App constants and colors
│   └── theme/             # Theme configuration
├── features/              # Feature modules
│   ├── home/             # Home/Chat list feature
│   │   ├── data/         # Data layer
│   │   ├── domain/       # Domain layer
│   │   └── presentation/ # Presentation layer
│   ├── chat/             # Chat feature
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   └── stories/          # Stories feature
│       ├── data/
│       ├── domain/
│       └── presentation/
└── main.dart             # App entry point
```

### Architecture Layers

- **Domain Layer**: Contains entities, repositories (interfaces), and use cases
- **Data Layer**: Contains models, data sources, and repository implementations
- **Presentation Layer**: Contains pages, widgets, and providers (state management)

## 🛠️ Technologies Used

- **Flutter**: UI framework
- **Provider**: State management
- **SQLite**: Local database storage
- **Shared Preferences**: Key-value storage
- **Clean Architecture**: Project structure
- **Material Design**: UI components

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  provider: ^6.1.1          # State management
  sqflite: ^2.3.0          # Local database
  shared_preferences: ^2.2.2 # Local storage
  path: ^1.8.3             # Path utilities
  intl: ^0.19.0            # Internationalization

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0     # Linting rules
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>=3.7.0 <4.0.0)
- Dart SDK
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd whatsapp-main
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Set up assets**
   The app requires asset directories:
   ```
   assets/
   ├── images/
   ├── avatars/
   └── stories/
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

   Or for a specific device:
   ```bash
   flutter run -d <device-id>
   ```

### Building for Production

**Android APK:**
```bash
flutter build apk --release
```

**Android App Bundle:**
```bash
flutter build appbundle --release
```

**iOS:**
```bash
flutter build ios --release
```

## 🎨 Theming

The app supports both light and dark themes with WhatsApp's color scheme:

- **Primary Color**: WhatsApp Green (#25D366)
- **Dark Theme**: Deep blacks and grays
- **Light Theme**: Whites and light grays
- **Theme Toggle**: Available in the app bar menu

## 🧪 Testing

Run the test suite:
```bash
flutter test
```

The project includes unit tests for:
- Use cases
- Repositories
- Business logic

## 📁 Project Structure Details

### Core Module
- `app_colors.dart`: Centralized color definitions
- `app_constants.dart`: App-wide constants
- `app_theme.dart`: Theme configurations
- `theme_provider.dart`: Theme state management

### Home Feature
- Chat list with search and filtering
- Bottom navigation with 4 tabs
- Archived chats section
- Theme-aware UI components

### Chat Feature
- Individual chat pages
- Message bubbles with timestamps
- Message options (copy, delete, reply, etc.)
- Contact information dialogs
- Voice message components

### Stories Feature
- Stories viewer with progress indicators
- Channel updates section
- Find channels functionality
- Story controls and navigation

## 🔧 Configuration

### Android Configuration
- Minimum SDK: 21
- Target SDK: Latest
- Kotlin version: 2.1.0

### iOS Configuration
- Minimum iOS version: 12.0
- Swift support

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Code Style

- Follow Flutter/Dart conventions
- Use provided linting rules
- Maintain clean architecture principles
- Write meaningful commit messages

## 📝 License

This project is for educational purposes. WhatsApp is a trademark of Meta Platforms, Inc.

## 🐛 Known Issues

- Asset loading requires proper directory structure
- Some advanced WhatsApp features are not implemented
- Voice messages are UI-only (no audio functionality)

## 🔮 Future Enhancements

- [ ] Real-time messaging with Firebase
- [ ] Audio/Video calling
- [ ] Media sharing (images, videos)
- [ ] Group chat functionality
- [ ] End-to-end encryption
- [ ] Push notifications
- [ ] Backup and restore
- [ ] Multiple language support

## 📞 Support

If you encounter any issues or have questions:

1. Check the existing issues
2. Create a new issue with detailed description
3. Provide flutter doctor output
4. Include steps to reproduce the problem

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- WhatsApp for the design inspiration
- Material Design for UI components
- Clean Architecture principles by Uncle Bob

---

**Note**: This is a clone project for educational purposes and is not affiliated with WhatsApp or Meta Platforms, Inc.