# 📰 NewsHub - Premium News Reader & Bookmarking App

![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)
![Flutter](https://img.shields.io/badge/Flutter-^3.10.0-blue.svg?logo=flutter)
![Firebase](https://img.shields.io/badge/Firebase-Certified-orange.svg?logo=firebase)
![License](https://img.shields.io/badge/License-MIT-green.svg)

**NewsHub** is a state-of-the-art Flutter news reader application designed to provide a seamless, modern, and high-performance experience. Built with a focus on aesthetics and user experience, it features real-time news updates, personalized bookmarking, and a stunning dark mode toggle.

---

## ✨ Key Features

- 🔐 **Secure Authentication**: Robust Email & Password login and signup powered by **Firebase Auth**.
- 🌍 **Real-Time News**: Fetches the latest global headlines across multiple categories using **NewsAPI**.
- 🏷️ **Categorized Feeds**: Explore news tailored to your interests: Business, Technology, Entertainment, Sports, Health, and Science.
- 🔖 **Persistent Bookmarks**: Save articles for offline reading or future reference, synchronized via **Cloud Firestore**.
- 🌓 **Dynamic Dark Mode**: A premium dark theme implementation that's easy on the eyes and energy-efficient.
- 🎨 **Premium UI/UX**:
  - **Sliver Headers** for a modern profile look.
  - **Animated Transitions** for smooth navigation.
  - **Glassmorphism** inspired design elements.
  - **Outfitter Typography** from Google Fonts for superior readability.

---

## 🚀 Tech Stack

- **Core Framework**: [Flutter](https://flutter.dev/) (Material 3)
- **State Management**: [GetX](https://pub.dev/packages/get) (High performance and dependency injection)
- **Backend Services**: 
  - [Firebase Auth](https://firebase.google.com/docs/auth)
  - [Cloud Firestore](https://firebase.google.com/docs/firestore)
- **API Integration**: [NewsAPI](https://newsapi.org/)
- **UI & Extras**:
  - `google_fonts` (Outfit font)
  - `cached_network_image` (Image optimization)
  - `flutter_spinkit` (Loading animations)
  - `intl` (Date & Time formatting)

---

## 📸 Screen Previews

| Login & Signup | Home & Categories | Profile & Settings |
| :---: | :---: | :---: |
| *Premium Auth entry* | *Clean News Feed* | *Sliver App Bars* |

*(Screenshots can be added here)*

---

## ⚙️ Installation & Setup

### 1. Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed.
- [Firebase CLI](https://firebase.google.com/docs/cli) installed and logged in.

### 2. Clone the Repository
```bash
git clone https://github.com/yourusername/news_hub.git
cd news_hub
```

### 3. Install Dependencies
```bash
flutter pub get
```

### 4. Configure Firebase
Run the following command and follow the prompts (select android, ios, and web):
```bash
flutterfire configure
```

### 5. API Key Configuration
Obtain a free NewsAPI key from [NewsAPI.org](https://newsapi.org/) and add it to `lib/services/news_service.dart`:
```dart
static const String _apiKey = "YOUR_API_KEY_HERE";
```

### 6. Run the App
```bash
flutter run
```

---

## 📁 Project Structure

```text
lib/
├── controllers/    # GetX Controllers for State Management (Auth, News, Theme)
├── models/         # Article and User Data Models
├── services/       # API and Firebase Service integration
├── utils/          # Global constants, colors, and theme data
├── views/          # UI Screens (Home, Bookmarks, Profile, Auth)
├── widgets/        # Reusable UI components (NewsCard, Custom Fields)
└── main.dart       # App Entry Point & Dependencies
```

---

## ⚖️ License
Distributed under the MIT License. See `LICENSE` for more information.

---

Designed with ❤️ to keep the world informed.
