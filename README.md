# Brahmastra Gym 💪

A modern, robust, and scalable Gym Management Application built with Flutter. Brahmastra Gym provides a comprehensive solution for managing gym operations, built with state-of-the-art technologies and an intuitive user interface.

## 🚀 Features

- **Authentication**: Secure user login and registration powered by Firebase Auth.
- **Real-time Database**: Cloud Firestore integration for real-time synchronization of members, trainers, and gym data.
- **State Management**: Efficient and scalable state management using the `provider` package.
- **Modern UI**: 
  - Sleek glassmorphism design elements using `glassmorphism`.
  - Beautiful typography via `google_fonts`.
  - Fluid animations and transitions with `animate_do`.
- **Cross-platform**: Fully functional on Android, iOS, and Web.

## 🛠️ Technology Stack

- **Framework**: [Flutter](https://flutter.dev/) (SDK ^3.10.1)
- **State Management**: [Provider](https://pub.dev/packages/provider)
- **Backend & Database**: [Firebase](https://firebase.google.com/) (Core, Auth, Firestore)
- **UI & Animations**: `glassmorphism`, `animate_do`, `google_fonts`
- **Utilities**: `uuid`, `flutter_launcher_icons`

## 📦 Getting Started

These instructions will get you a copy of the project up and running on your local machine for development and testing purposes.

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed (version ^3.10.1 or compatible).
- [Dart SDK](https://dart.dev/get-dart) installed.
- Android Studio / VS Code with Flutter plugins.
- A Firebase project set up with Firestore and Authentication enabled.

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/yourusername/brahmastra-gym.git
   cd brahmastra-gym
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Firebase Configuration:**
   - Make sure you add your `google-services.json` file inside `android/app/`.
   - For iOS, add your `GoogleService-Info.plist` file.
   - For Web, ensure proper Firebase options are initialized.

4. **Run the app:**
   ```bash
   flutter run
   ```

## 🏗️ Project Structure

The project structure follows a feature-driven/modular approach, making it easy to maintain and scale. Key directories include:

- `/lib/models/`: Data models (e.g., `trainer_model.dart`).
- `/lib/theme/`: Custom app theme and styling (e.g., `app_theme.dart`).
- `/lib/screens/`: UI views and screens.
- `/lib/providers/`: State management logic.
- `/lib/services/`: Firebase and external API services.

## 🎨 UI/UX

Brahmastra Gym features a premium, dark-themed UI with glassmorphic elements and neon accents (Theme Color: `#00E5FF`). The application is designed to be highly responsive and visually appealing across all device sizes.

## 🤝 Contributing

Contributions are what make the open-source community such an amazing place to learn, inspire, and create. Any contributions you make are **greatly appreciated**.

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---
*Built with ❤️ using Flutter and Firebase.*
