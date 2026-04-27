#  SharedPreferences Implementation (Flutter)

A simple Flutter application that demonstrates how to use **SharedPreferences** for local data storage. The app allows users to save, retrieve, and delete data using interactive buttons.

---

##  Features

* 💾 Save data locally using SharedPreferences
* 📥 Retrieve stored data
* 🗑️ Remove/delete saved data
* 🔘 Simple UI with buttons for each action
* 🔄 Instant UI updates

---

##  Tech Stack

* **Framework:** Flutter
* **Language:** Dart
* **Storage:** SharedPreferences

---

##  Project Structure

```id="sharedstruct1"
lib/
 └── main.dart        # Contains UI and SharedPreferences logic
```

---

##  Getting Started

### Prerequisites

* Flutter SDK installed
* Android Studio / VS Code
* Emulator or physical device

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/your-username/shared_preferences_flutter.git
   ```

2. Navigate to the project directory:

   ```bash
   cd shared_preferences_flutter
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run the app:

   ```bash
   flutter run
   ```

---

## ⚙️ Adding Dependency

Add the following package to your `pubspec.yaml`:

```yaml id="dep1"
dependencies:
  flutter:
    sdk: flutter
  shared_preferences: ^2.2.2
```

Then run:

```bash id="dep2"
flutter pub get
```

---

##  How It Works

* **Save Data**

  * User enters text in a `TextField`
  * Pressing the **Save** button stores data locally using SharedPreferences

* **Retrieve Data**

  * Pressing the **Get Data** button fetches stored value
  * Displays the value on the screen

* **Delete Data**

  * Pressing the **Delete** button removes stored data
  * UI updates to reflect changes

---

##  Core Concepts Used

* `SharedPreferences.getInstance()`
* `setString()`, `getString()`, `remove()` methods
* `StatefulWidget` for UI updates
* Button actions with async functions

---

##  Screenshots

*Add screenshots of your app here*

---

##  Future Improvements

* Store multiple values (int, bool, list)
* Add form validation
* Use structured data (JSON)
* Improve UI design and animations

---

##  Contributing

Contributions are welcome! Feel free to fork this repository and submit a pull request.

---
