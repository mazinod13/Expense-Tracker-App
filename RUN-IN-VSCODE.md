# Running this Android app from VS Code

VS Code is only an editor — it has no Android tooling built in. To build and run
a native Android app you need the **JDK** and the **Android SDK**, then you run
everything from VS Code's integrated terminal (`` Ctrl+` ``) using `gradlew`.

Run every command below in the **PowerShell** terminal inside VS Code, from the
project root (`d:\Expense Tracker`).

---

## Step 1 — Install the JDK (Java 17)

```powershell
winget install --id EclipseAdoptium.Temurin.17.JDK -e
```

Close and reopen VS Code afterwards so the terminal picks up Java. Verify:

```powershell
java -version
```

## Step 2 — Get the Android SDK

Easiest way: install Android Studio **once, just for its SDK + emulator**. You
don't have to use the Studio editor — keep coding in VS Code.

```powershell
winget install --id Google.AndroidStudio -e
```

Open Android Studio once → it runs a setup wizard that downloads the SDK to:

```
C:\Users\<you>\AppData\Local\Android\Sdk
```

Then close Android Studio.

> Prefer no Android Studio at all? You can install just the "command-line tools"
> and use `sdkmanager` to fetch `platform-tools`, `platforms;android-34`,
> `build-tools;34.0.0`, and an emulator image. It works but is fiddlier — ask me
> and I'll give you those exact commands.

## Step 3 — Point the build at the SDK

Create a `local.properties` file in the project root telling Gradle where the SDK
is (use forward slashes):

```powershell
"sdk.dir=$env:LOCALAPPDATA\Android\Sdk".Replace('\','/') | Out-File -Encoding ascii local.properties
```

Also set `ANDROID_HOME` so `adb` works in the terminal:

```powershell
[Environment]::SetEnvironmentVariable("ANDROID_HOME", "$env:LOCALAPPDATA\Android\Sdk", "User")
```

Close and reopen VS Code after this.

## Step 4 — Generate the Gradle wrapper (one time)

The project ships without the `gradle-wrapper.jar` binary. Install Gradle once to
generate it, after which `gradlew` is self-contained:

```powershell
winget install --id Gradle.Gradle -e
# reopen VS Code, then from the project root:
gradle wrapper --gradle-version 8.9
```

You now have a working `gradlew.bat`. (You can uninstall the system Gradle later
if you like — the wrapper no longer needs it.)

---

## Step 5 — Build

```powershell
.\gradlew.bat assembleDebug
```

First run downloads dependencies (needs internet, a few minutes). Success =
`BUILD SUCCESSFUL` and an APK at `app\build\outputs\apk\debug\app-debug.apk`.

## Step 6 — Run on a device

**Real phone (simplest):**
1. On the phone: Settings → About phone → tap *Build number* 7×  → enables Developer options.
2. Developer options → turn on **USB debugging**. Plug in via USB, accept the prompt.
3. Install and launch:
   ```powershell
   .\gradlew.bat installDebug
   adb shell am start -n com.example.expensetracker/.MainActivity
   ```

**Emulator:** easiest to start it from Android Studio's Device Manager, or from
the terminal once you've created one:
```powershell
adb devices          # confirm a device/emulator is listed
```

## Step 7 — Run the tests

```powershell
.\gradlew.bat test                  # fast unit tests (no device needed)
.\gradlew.bat connectedAndroidTest  # database/UI tests (device or emulator must be running)
```

---

### Reality check
For native Android, Android Studio gives you one-click run, a visual emulator
manager, layout previews, and a debugger — all of which VS Code lacks. Many
people install Android Studio for the SDK/emulator and still write code in
VS Code, running builds from the terminal as above. If you'd rather have the
full one-click experience, just open this same folder in Android Studio instead
(see `README.md`).
