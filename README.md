# Magica Sakura Flutter 🌸

A lightweight Flutter package inspired by the Android **MagicaSakura** library.
It provides **runtime theme switching** with custom themed widgets.

This package allows developers to change application themes dynamically without restarting the app.

---

## ✨ Features

* 🎨 Dynamic theme switching
* 🌙 Dark mode support
* ⚡ Runtime UI update
* 🧩 Custom themed widgets
* 📦 Lightweight and easy to integrate

---

## 📦 Installation

Add the dependency in your `pubspec.yaml`.

```yaml
dependencies:
  flutter_magicasakura:
  path : ../
```

Then run:

```bash
flutter pub get
```

---

## 🚀 Getting Started

Import the package:

```dart
import 'package:magica_sakura_flutter/magica_sakura_flutter.dart';
```

---

## 🧠 Create Theme Controller

```dart
final controller = SakuraController(
  SakuraTheme(
    primaryColor: Colors.pink,
    backgroundColor: Colors.white,
    textColor: Colors.black,
  ),
);
```

---

## 🌳 Wrap Your App

Wrap your app using **SakuraManager**.

```dart
runApp(
  SakuraManager(
    controller: controller,
    child: MyApp(controller),
  ),
);
```

---

## 🧩 Use Themed Widgets

Example using **SakuraText** widget.

```dart
SakuraText(
  "Hello Sakura Theme",
  size: 20,
)
```

Example container using theme:

```dart
Container(
  color: SakuraManager.of(context).theme.primaryColor,
)
```

---

## 🔄 Change Theme Dynamically

You can change the theme at runtime.

```dart
controller.changeTheme(
  SakuraTheme(
    primaryColor: Colors.blue,
    backgroundColor: Colors.black,
    textColor: Colors.white,
  ),
);
```

The UI will update instantly.

---

## 📱 Example

```dart
ElevatedButton(
  onPressed: () {
    controller.changeTheme(
      SakuraTheme(
        primaryColor: Colors.green,
        backgroundColor: Colors.white,
        textColor: Colors.black,
      ),
    );
  },
  child: Text("Change Theme"),
)
```

---

## 🧩 Included Widgets

| Widget          | Description             |
| --------------- | ----------------------- |
| SakuraText      | Theme-aware text widget |
| SakuraContainer | Theme-aware container   |

---

## 📌 Use Cases

* Dynamic theme switching
* Multiple color themes
* Dark mode implementation
* Custom UI theme management

---

## 📷 Demo


https://github.com/user-attachments/assets/199f4bf0-d601-445a-a1de-e611e1fe1de2


The example app demonstrates:

* AppBar theme change
* Background theme change
* Text color theme change
* Multiple theme switching buttons

---

## 📄 License

MIT License

Copyright (c) 2026 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.


---

Inspired by the Android **MagicaSakura** theme library.
