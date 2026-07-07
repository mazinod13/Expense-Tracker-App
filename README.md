# Monetra — Expense Tracker (Flutter · Dart)

A premium, dark-themed personal finance tracker. Record income & expenses with
category, asset (Cash / Bank / eSewa / Khalti…) and notes; see Income, Outcome
and Total Balance; and view a category donut chart. Amounts use **Nepali
(South Asian) currency formatting** (`Rs. 3,89,089.00`) and dates display in
**Bikram Sambat** (e.g. `2082 Poush 09`). Runs on Android, iOS, web and desktop
from one codebase — great in **VS Code**. Data is saved locally with
`shared_preferences`, so it works on web too.

## What's inside

```
lib/
├─ main.dart                       App entry point (theme + Nepali locale)
├─ theme.dart                      Monetra dark palette & theme
├─ finance_calculator.dart         Pure math (income/outcome/balance) — unit tested
├─ models/transaction.dart         Transaction model (income/outcome/transfer)
├─ data/transaction_store.dart     Local storage (shared_preferences, JSON)
├─ utils/currency.dart             Nepali currency formatting — unit tested
├─ utils/nepali_date.dart          Bikram Sambat date labels (nepali_utils)
├─ screens/
│  ├─ home_shell.dart              Bottom nav + shared state + add button
│  ├─ dashboard_screen.dart        Summary cards + Daily/Weekly/Monthly feed
│  ├─ stats_screen.dart            Donut chart of spending by category
│  └─ add_transaction_screen.dart  Add form (type, amount, category, asset…)
└─ widgets/                        Reusable cards, tiles, donut painter

test/
├─ finance_calculator_test.dart    Aggregation unit tests
├─ currency_test.dart              Nepali number-formatting tests
└─ widget_test.dart                Widget test for a transaction row
```

## Deferred ideas (from the Monetra concept)
- Biometric / Face ID login screen
- Custom in-app calculator keypad for the amount field
- Bikram Sambat *fiscal-month* boundaries for the period tabs (currently the
  tabs filter on the Gregorian day/week/month; dates still display in B.S.)

> Note: the `android/`, `ios/`, and `web/` platform folders are **not** in this
> repo yet — you generate them with one command below. See `RUN-IN-VSCODE.md`
> for the full step-by-step setup.

## Data storage

All transactions are stored **on the device** using `shared_preferences`
(Android: SharedPreferences, iOS: `NSUserDefaults`). Data persists across app
restarts and updates and is private to the app; it is removed only when the app
is uninstalled. Nothing is sent to any server.

## Quick start (run it)

```bash
flutter pub get
flutter run              # pick a connected device / emulator
flutter run -d chrome    # or run in the browser
```

## Testing

```bash
flutter test             # unit + widget tests, no device needed
```

Full install + device setup: **see [RUN-IN-VSCODE.md](RUN-IN-VSCODE.md)**.

## Download the app (Android)

Prebuilt APKs are published on the **[Releases](../../releases)** page. On your
Android phone, download `app-release.apk` (or `app-arm64-v8a-release.apk` for a
smaller file), allow "install from unknown sources", and open it to install.

## Build it yourself

**Android** (works on Windows/Mac/Linux):
```bash
flutter build apk --release           # -> build/app/outputs/flutter-apk/app-release.apk
flutter build appbundle --release     # .aab for the Google Play Store
```

**iOS** (requires a **Mac** with Xcode + an Apple Developer account for signing;
cannot be built on Windows):
```bash
flutter build ios --release           # then archive/sign in Xcode
```
Set the iOS Bundle Identifier and signing team in Xcode (`ios/Runner.xcworkspace`).

## Publish a release (automated APK build)

This repo has a GitHub Actions workflow that builds signed-with-debug APKs and
attaches them to a Release whenever you push a version tag:

```bash
git tag v1.0.0
git push origin v1.0.0
```

Watch it under the repo's **Actions** tab; when it finishes, the APKs appear on
the Releases page for anyone to download. (`.github/workflows/ci.yml` also runs
`flutter analyze` + `flutter test` on every push/PR.)

> Note: release APKs are currently signed with the **debug** key so they install
> for testing/sideloading. For the Google Play Store you must create your own
> keystore and wire it into `android/app/build.gradle.kts` — ask and I'll add it.

## Ideas for next steps
- Edit an existing transaction (tap-to-edit).
- Biometric / PIN lock on launch.
- Custom in-app calculator keypad for the amount field.
- Cloud sync/backup (e.g. Firebase) on top of local storage.
