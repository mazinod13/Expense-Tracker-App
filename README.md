# Expense Tracker (Native Android · Kotlin · Jetpack Compose)

A starter Android expense tracker. Add expenses (title, amount, category),
see a running total, and delete entries. Data is saved locally with Room, so
it survives closing the app.

## What's inside

```
app/src/main/java/com/example/expensetracker/
├─ MainActivity.kt          UI (Jetpack Compose): form + total + list
├─ ExpenseViewModel.kt      Holds state, talks to the database
└─ data/
   ├─ Expense.kt            The data model (a database row)
   ├─ ExpenseDao.kt         Read/write queries
   ├─ ExpenseDatabase.kt    Room database setup
   └─ ExpenseCalculator.kt  Pure math (total, by-category) — unit tested

app/src/test/…              Fast JVM unit tests (no emulator)
app/src/androidTest/…       Instrumented tests (need emulator/device)
```

## 1. Install the tools (one time)

1. Download **Android Studio**: https://developer.android.com/studio
2. Run the installer and accept the defaults. It bundles everything you
   need — the JDK, Android SDK, an emulator, and Gradle. You do **not** need
   to install Java or Gradle separately.

## 2. Open the project

1. Launch Android Studio → **Open** → select this folder (`d:\Expense Tracker`).
2. Wait for "Gradle sync" to finish (first time downloads dependencies — needs
   internet; may take several minutes). If it asks to generate the Gradle
   wrapper, allow it.

## 3. Run the app

Pick one target:

**Option A — Emulator (virtual phone on your PC)**
1. Toolbar → **Device Manager** → **Create Device** → pick e.g. *Pixel 7* →
   choose a system image (download if prompted) → **Finish**.
2. Press the green **Run ▶** button. The emulator boots and the app installs.

**Option B — Your real Android phone**
1. On the phone: Settings → About phone → tap *Build number* 7 times to unlock
   **Developer options**.
2. In Developer options, enable **USB debugging**.
3. Plug the phone into the PC via USB, accept the "Allow debugging?" prompt.
4. Select your phone in the device dropdown → press **Run ▶**.

## 4. Test it

**Manual testing:** run the app, add a few expenses, watch the total update,
delete one, then close and reopen the app to confirm data persisted.

**Automated tests:**

| Type | What it checks | How to run in Android Studio | Terminal |
|------|----------------|------------------------------|----------|
| Unit test (fast) | Total / category math | Right-click `ExpenseCalculatorTest` → **Run** | `gradlew test` |
| Instrumented test | Real database insert/delete | Start an emulator, right-click `ExpenseDaoTest` → **Run** | `gradlew connectedAndroidTest` |

> On Windows, use `gradlew` (or `.\gradlew`) in the terminal, not `./gradlew`.
> The instrumented test needs a running emulator or a connected device.

## Next steps / ideas
- Edit an existing expense (add an `@Update` query to the DAO).
- Show a per-category breakdown using `ExpenseCalculator.byCategory`.
- Add a date picker instead of using the current time.
- Add a UI test in `androidTest` using the Compose test rule and the `testTag`s
  already placed on the inputs (`titleInput`, `amountInput`, `addButton`, …).
