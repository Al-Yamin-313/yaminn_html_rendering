# Yamin HTML Rendering

A Flutter application that demonstrates HTML rendering using a WebView and custom navigation based on user interactions with webpage content. The application injects JavaScript into the loaded webpage to detect specific user clicks and redirects users to different screens accordingly.

---

## Features

- 🌐 Display web content using `webview_flutter`
- 🖱️ Intercept webpage click events with JavaScript
- 🧭 Navigate between Flutter screens based on clicked content
- 🏗️ Simple Clean Architecture-inspired folder structure
- 📱 Cross-platform Flutter application

---

## Project Structure

```
lib/
│── main.dart
│
├── core/
│   └── routes.dart
│
├── domain/
│   └── usecases/
│       └── url_interceptor_usecase.dart
│
└── presentation/
    └── pages/
        ├── argentina_page.dart
        ├── unavailable_page.dart
        └── webview_page.dart
```

---

## Technologies Used

- Flutter
- Dart
- webview_flutter
- JavaScript Injection
- Navigator 1.0

---

## Getting Started

### Prerequisites

- Flutter SDK 3.44.4 or later
- Android Studio
- Android SDK

### Installation

Clone the repository:

```bash
git clone <repository-url>
```

Navigate to the project folder:

```bash
cd yamin_html_rendering_local
```

Install dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

---

## Application Workflow

1. Launches the ESPN website inside a Flutter WebView.
2. Injects JavaScript after the page has finished loading.
3. Detects click events on webpage elements.
4. If the user selects the **Football** or **Soccer** section, the app navigates to the **Argentina** page.
5. All other selections navigate to the **Unavailable** page.

---

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter

  webview_flutter: ^4.13.0
```

---

## Screens

- WebView Page
- Argentina Page
- Unavailable Page

---

## Author

**Abdullah Al-Yamin**

- Flutter Developer
- Bangladesh University of Professionals (BUP)