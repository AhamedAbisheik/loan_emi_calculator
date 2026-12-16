# Loan EMI Calculator – Flutter

A modern mobile Loan EMI Calculator built using Flutter, Dart, BLoC state management, and Clean Architecture.

## Features

- Calculate monthly loan EMI.
- Calculate total interest payable.
- Calculate total repayment amount.
- Support zero-interest calculations.
- Input validation and error handling.
- Principal and interest payment breakdown.
- Reusable Flutter widgets.
- Responsive mobile UI.
- Reset calculator functionality.

## Technology Stack

- Flutter
- Dart
- BLoC (`flutter_bloc`)
- Equatable
- Intl
- Bloc Test
- Mocktail

## Architecture

The project follows Clean Architecture with three main layers.

### 1. Presentation Layer
- Flutter UI screens
- Reusable widgets
- BLoC events and states
- User input validation

### 2. Domain Layer
- Loan EMI entity
- Loan repository contract
- Calculate EMI use case
- Business logic

### 3. Data Layer
- Loan repository implementation
- EMI calculation implementation

## EMI Formula

The standard reducing-balance EMI formula:

EMI = P × R × (1 + R)^N / ((1 + R)^N - 1)

Where:

- P = Principal loan amount
- R = Monthly interest rate (annual rate / 12 / 100)
- N = Loan tenure in months

For zero-interest loans:

EMI = Principal / Tenure

## Sample Calculation

| Parameter | Value |
|---|---:|
| Loan Amount | ₹5,00,000 |
| Annual Interest Rate | 10% |
| Tenure | 60 Months |
| Monthly EMI | ₹10,623.52 |
| Total Interest | ₹1,37,411.20 |
| Total Payment | ₹6,37,411.20 |

## Project Setup

Clone the repository:

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
cd loan_emi_calculator
```

Install dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

## Testing

Run all tests:

```bash
flutter test
```

Analyze the project:

```bash
flutter analyze
```

## Build APK

Generate a release APK:

```bash
flutter build apk --release
```

APK output:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Screenshots

Application screenshots are available in the `screenshots/` directory.
<img width="478" height="1038" alt="image" src="https://github.com/user-attachments/assets/cb0d6854-8cb2-49a1-aa4f-ebaf9f46ce3d" />

<img width="477" height="1036" alt="image" src="https://github.com/user-attachments/assets/b20f7548-2b65-4fb7-aae8-c4f25242ed3e" />


## Author

Flutter Developer

## Disclaimer

This application is a sample technical assignment. EMI values are estimates and do not include lender-specific fees or charges.
