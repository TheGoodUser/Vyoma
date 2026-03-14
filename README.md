# Vyoma

[![Flutter](https://img.shields.io/badge/Flutter-3.8+-blue.svg)](https://flutter.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Dart](https://img.shields.io/badge/Dart-3.8+-0175C2.svg)](https://dart.dev)

**A comprehensive news content management system application** built with Flutter, featuring rich text editing capabilities, real-time content management, and offline-first architecture.

## Table of Contents

- [Features](#features)
- [Getting Started](#getting-started)
  - [Prerequisites](#prerequisites)
  - [Installation](#installation)
  - [Configuration](#configuration)
- [Usage](#usage)
- [Project Structure](#project-structure)
- [Technology Stack](#technology-stack)
- [Contributing](#contributing)
- [Support](#support)
- [License](#license)

## Features

- **Rich Text Editor**: Create and edit articles with Flutter Quill, supporting formatted text, media, and more
- **Content Management**: Upload, organize, and manage news articles with filtering and search capabilities
- **Multi-Media Support**: Handle images, videos (via video player), and apply watermarks to content
- **Offline Access**: Local storage with Hive to access articles without internet connection
- **Secure Authentication**: User authentication and account management via Supabase
- **Real-Time Analytics**: Track article performance and channel analytics
- **State Management**: Efficient state management using Provider pattern
- **Localization**: Multi-language support with Flutter localization
- **Responsive Design**: Optimized for various screen sizes and orientations
- **QR Code Generation**: Generate QR codes for content sharing
- **Web Content**: Embedded web view support for rich content display

## Getting Started

### Prerequisites

Ensure you have the following installed:

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.8.0 or higher)
- [Dart SDK](https://dart.dev/get-dart) (3.8.0 or higher)
- [Android Studio](https://developer.android.com/studio) or [VS Code](https://code.visualstudio.com)
- Git

### Installation

1. **Clone the repository**:
   ```bash
   git clone https://github.com/yourusername/vyoma.git
   cd vyoma
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Install platform-specific dependencies** (for Android):
   ```bash
   flutter pub get
   cd android
   ./gradlew clean build
   cd ..
   ```

### Configuration

1. **Set up environment variables**:
   Create a `.env` file in the project root with your Supabase credentials:
   ```
   SUPABASE_BASE_URL=https://your-project.supabase.co
   SUPABASE_ANON_KEY=your-anon-key
   ```

2. **Verify configuration**:
   The app loads these variables in `lib/core/services/api_services.dart` and initializes Supabase on startup.

## Usage

### Running the Application

```bash
# Run on development
flutter run

# Run with specific device
flutter run -d <device-id>

# Build release APK
flutter build apk --release

# Build for other platforms
flutter build ios
flutter build windows
```

### Key App Sections

- **Authentication**: Sign up and log in to access the app
- **Dashboard**: View, search, and filter articles with real-time updates
- **Editor**: Create new articles with rich text formatting, images, and videos
- **Account**: Manage profile, settings, and account preferences
- **Local Storage**: Articles are cached locally for offline access

## Project Structure

```
lib/
├── core/
│   ├── constants/      # App-wide constants and configuration
│   ├── services/       # API and local storage services
│   ├── models/         # Data models shared across features
│   ├── utils/          # Utility functions and helpers
│   ├── extensions/     # Dart extensions
│   └── widgets/        # Reusable UI components
├── features/
│   ├── auth/           # Authentication feature (login, signup)
│   ├── home/           # Main app features
│   │   ├── pages/
│   │   │   ├── dashboard/   # Article listing and viewing
│   │   │   ├── editor/      # Article creation and editing
│   │   │   └── account/     # User account management
│   │   └── providers/       # State management for home features
│   ├── local_storage/  # Hive local database setup
│   └── onboard/        # Onboarding experience
└── main.dart          # App entry point
```

## Technology Stack

| Layer | Technology | Purpose |
|-------|-----------|---------|
| **Framework** | Flutter | Cross-platform mobile development |
| **Language** | Dart | Primary programming language |
| **Backend** | Supabase | Backend-as-a-Service with PostgreSQL |
| **State Management** | Provider | Efficient state management |
| **Local Storage** | Hive | Fast local database |
| **Rich Text** | Flutter Quill | Advanced text editing capabilities |
| **Media** | ImagePicker, VideoPlayer | Media handling |
| **QR Codes** | qr_flutter | QR code generation |
| **Permissions** | permission_handler | Runtime permissions management |
| **Localization** | intl, flutter_localization | Multi-language support |

## Contributing

Contributions are welcome! Please follow these steps:

1. **Fork the repository** and create your feature branch:
   ```bash
   git checkout -b feature/amazing-feature
   ```

2. **Make your changes**:
   - Follow the existing code style and architecture patterns
   - Ensure your code is well-documented
   - Write meaningful commit messages

3. **Test your changes**:
   ```bash
   flutter test
   flutter analyze
   ```

4. **Submit a Pull Request** with a clear description of your changes

For detailed contribution guidelines, see [CONTRIBUTING.md](CONTRIBUTING.md) (if available).

## Support

### Getting Help

- **Documentation**: Check the code comments and inline documentation
- **Issues**: Report bugs and feature requests on the [GitHub Issues page](https://github.com/yourusername/vyoma/issues)
- **Discussions**: Join our community discussions for questions and ideas
- **Flutter Resources**:
  - [Flutter Documentation](https://flutter.dev/docs)
  - [Dart Documentation](https://dart.dev/guides)
  - [Supabase Documentation](https://supabase.io/docs)

### Common Issues

**Build Issues on Android**:
```bash
flutter clean
flutter pub get
cd android && ./gradlew clean build && cd ..
flutter run
```

**Environment Variables Not Loading**:
- Verify `.env` file exists in project root
- Check `flutter_dotenv` is properly imported
- Run `flutter clean` and restart the app

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

**Built with ❤️ by the Vyoma Team**

For more information, visit our [GitHub repository](https://github.com/yourusername/vyoma).
