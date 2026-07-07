# Running Monetra in VS Code

Flutter has first-class VS Code support. Run every command in the terminal
inside VS Code (`` Ctrl+` ``), from the project root.

---

## Step 1 — Install the Flutter SDK (one time)

winget has no official Flutter package, so install from Git:

```powershell
git clone https://github.com/flutter/flutter.git -b stable "$env:USERPROFILE\flutter"
$flutterBin = "$env:USERPROFILE\flutter\bin"
$userPath = [Environment]::GetEnvironmentVariable("Path","User")
if ($userPath -notlike "*$flutterBin*") {
  [Environment]::SetEnvironmentVariable("Path", "$userPath;$flutterBin", "User")
}
```

Close and reopen VS Code, then verify:

```powershell
flutter --version
flutter doctor
```

## Step 2 — Install the VS Code extensions

VS Code will prompt to install the recommended **Flutter** and **Dart**
extensions — click **Install All**. Or search "Flutter" in the Extensions panel.

## Step 3 — Get packages and run

```powershell
flutter pub get
flutter run -d chrome    # fastest — no Android SDK needed
flutter run -d windows   # Windows desktop app
flutter run              # a connected phone / emulator
```

Press **F5** in VS Code to run with the debugger. While `flutter run` is active,
save a file (or press `r`) for instant **hot reload**.

## Step 4 — Run on a real Android phone

1. Settings → About phone → tap **Build number** 7× to unlock Developer options.
2. Developer options → enable **USB debugging**.
3. Plug in via USB, accept the prompt. It appears in `flutter devices`.
4. `flutter run` (or select it in the VS Code device picker).

To run on Android you also need the Android SDK — the easiest source is
Android Studio's installer (used only for its SDK; keep coding in VS Code):

```powershell
winget install --id Google.AndroidStudio -e
```

Open it once to download the SDK, then run `flutter doctor --android-licenses`
and accept them.

## Step 5 — Tests

```powershell
flutter test
```

Runs the unit and widget tests on your PC — no emulator/device needed.

---

See `README.md` for building release APKs and publishing to GitHub Releases.
