# 🍳 Recipe Search App - Flutter Mobile Project

A beautifully designed, responsive Flutter application tailored for mobile view sizes, fully integrated with a live recipe API to fetch and display culinary details in real-time.

---

## ✨ Features

- **Live API Integration:** Fetches real-time recipe data from the official TheMealDB API.
- **Smart Search Component:** Allows dynamic filtering based on meal types (e.g., chicken, beef, cake).
- **Responsive Mobile-First Layout:** Hardcoded container constraints (390px) ensuring a pixel-perfect smartphone experience directly inside web browsers.
- **Advanced Navigation:** Smooth transitions between the main discovery feed and a detailed view screen using Flutter's Native Navigator.
- **Comprehensive Recipe Breakdown:** Visual layout presenting large-scale dish imagery, food classification (category), and detailed step-by-step preparation guidelines.

---

## 🛠️ Tech Stack & Packages

- **Framework:** Flutter (Cross-Platform SDK)
- **Language:** Dart
- **Networking:** http package (For asynchronous REST API communication)
- **Data Parsing:** dart:convert (JSON serialization/deserialization)

---

## 🚀 How to Run the Project Locally

Since this app is fully optimized for web-browser simulation without the heavy dependency of Android Studio or local emulators, you can boot it up in seconds!

1. Clone the repository:
   git clone <https://github.com/tamifalk/ProjectFlutter.git>

2. Navigate into the project directory:
   cd api_app

3. Fetch dependencies:
   flutter pub get

4. Run on Chrome (Mobile Emulation mode recommended):
   flutter run -d chrome

---

## 📖 Project Architecture

The codebase follows a clean and structured Stateful widget lifecycle architecture:

- **MyApp:** Root widget setting up the global Material 3 design system and theme parameters.
- **RecipeHomeScreen:** Manages user input queries, triggers async HTTP GET requests to the API gateway, and handles reactive UI rebuilding during state changes (_isLoading).
- **RecipeDetailScreen:** A decoupled stateless presentation layer utilizing SingleChildScrollView to elegantly map multi-line textual instructions and remote network images.

---
*Developed with ❤️ as a Flutter API Showcase Project.*