<div align="center">

# Calculator App

### A polished cross-platform calculator built with Flutter

Modern calculator experience with a clean Material 3 interface, responsive layout, and a single codebase that runs across mobile, desktop, and web.

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-Cross--Platform-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter badge" />
  <img src="https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart badge" />
  <img src="https://img.shields.io/badge/UI-Material%203-1F1F1F?style=for-the-badge&logo=materialdesign&logoColor=white" alt="Material 3 badge" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platforms-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Windows%20%7C%20Linux%20%7C%20macOS-0F172A?style=flat-square" alt="Platforms badge" />
  <img src="https://img.shields.io/badge/Status-Ready%20to%20Extend-166534?style=flat-square" alt="Status badge" />
</p>

</div>

## Overview

This project is a lightweight yet professional Flutter calculator app designed for everyday arithmetic operations. It demonstrates practical Flutter fundamentals such as stateful UI updates, reusable widget patterns, clean interaction flow, and multi-platform project structure.

It is well suited for:

- Flutter learning and practice
- College or hackathon submissions
- Portfolio projects
- Extending into a more advanced calculator product

## Why This Project Stands Out

| Area | Highlights |
|---|---|
| User Experience | Clean layout, large tap targets, readable display, simple flow |
| Functionality | Basic arithmetic, decimals, modulo, clear, backspace, equals |
| Reliability | Handles divide-by-zero gracefully and formats whole-number results |
| Portability | One Flutter codebase targeting mobile, desktop, and web |
| Extensibility | Easy to refactor into services, controllers, or advanced calculator logic |

## Feature Highlights

- Addition, subtraction, multiplication, and division
- Modulo or remainder support using `%`
- Decimal input support
- Clear all action with `C`
- Backspace support for correcting input
- Large display area for better readability
- Material 3 based UI with a dark calculator panel
- Cross-platform Flutter project structure out of the box

## Tech Stack

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform app development |
| Dart | Application logic and UI implementation |
| Material 3 | Modern design language and components |

## Project Structure

```text
calculator_app/
|-- lib/
|   `-- main.dart
|-- test/
|   `-- widget_test.dart
|-- android/
|-- ios/
|-- web/
|-- windows/
|-- linux/
`-- macos/
```

## Core Logic

The calculator currently follows a simple and understandable interaction model:

- `display` stores the current visible value
- `previousValue` stores the first operand
- `operation` stores the selected arithmetic operator
- `shouldResetDisplay` decides when the next input should replace the current display

This keeps the code approachable for beginners while still being clean enough to extend.

## Getting Started

### Prerequisites

Make sure you have:

- Flutter SDK installed
- A device, emulator, browser target, or desktop target configured
- A healthy Flutter setup verified through `flutter doctor`

### Install Dependencies

```bash
flutter pub get
```

### Run the App

```bash
flutter run
```

### Run on Specific Targets

```bash
flutter run -d chrome
flutter run -d windows
flutter run -d android
```

## Build for Production

```bash
flutter build apk
flutter build web
flutter build windows
```

## Current Behavior

- The app evaluates one operation at a time
- The `%` button currently behaves as modulo or remainder
- Whole number results are displayed without trailing `.0`
- Division by zero returns `Error`

## Roadmap

- Add expression chaining support
- Add calculation history
- Add keyboard input handling
- Improve result formatting for long decimal values
- Separate UI and calculator logic into dedicated layers
- Add focused unit tests for arithmetic behavior

## Testing

Run the default Flutter test suite with:

```bash
flutter test
```

## Contribution

If you want to improve this project, a great next step would be:

- Refactoring calculator logic into a separate class
- Adding widget tests for button interactions
- Enhancing the UI with animations or a richer visual theme
- Supporting scientific calculator operations

## License

This project currently does not include a license. If you plan to publish, distribute, or collaborate publicly, consider adding an open-source license such as MIT.
