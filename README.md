# 🎯 flutter_curved_navigation_bar

```
flutter_curved_navigation_bar is a modern and customizable curved bottom navigation bar library for Flutter.

It helps developers create beautiful animated bottom navigation bars with curved backgrounds, icon animations and optional labels without writing complex custom painters every time.

The library provides a reusable curved navigation widget, controller support, smooth item animations, customizable colors, labels and icon styling.

Developers can easily build elegant navigation experiences for Android, iOS, Web and Desktop applications using a lightweight and flexible API.
```

---

## ✨ Features

```
- 🌊 Beautiful curved bottom navigation bar
- 🎨 Fully customizable colors
- ✨ Smooth icon selection animations
- 🏷 Optional text labels below icons
- 🎛 CurvedNavigationController support
- 📱 Responsive on Android, iOS, Web & Desktop
- 🧩 Custom navigation items support
- ⚡ Lightweight and high performance
- 🖱 Easy onTap callback handling
- 📦 Clean file structure and reusable API
- 🔥 Animated selected and unselected icon states
- 🛠 Custom animation duration and curve
```

---

## 📦 Installation

Add dependency in your `pubspec.yaml`

```
dependencies:
  flutter_curved_navigation_bar:
    path: https://github.com/Excelsior-Technologies-Community/flutter_curved_navigation_bar/tree/stage 
```
Then run:

```
flutter pub get
```

---

## 🎬 Preview

https://github.com/user-attachments/assets/d4367380-5685-4675-8a0d-5cdd3848ddbc

---

## 🗂 File Structure

```
flutter_curved_navigation_bar/
│
├─ lib/
│   ├─ flutter_curved_navigation_bar.dart
│   │   // Main export file
│   │
│   ├─ main.dart
│   │    // Example application
│   │
│   └─ src/
│       ├─ curved_navigation_bar.dart
│       │   // Main curved navigation widget
│       │
│       ├─ curved_navigation_controller.dart
│       │   // Controller to change selected index
│       │
│       ├─ curved_navigation_item.dart
│       │   // Navigation item model with icon and label
│       │
│       ├─ curved_navigation_animation.dart
│       │   // Animation settings model
│       │
│       └─ curved_navigation_painter.dart
│           // Custom painter for curved background
│
│
├─ test/
│   └─ widget_test.dart
│       // Basic widget test
│
├─ README.md
│   // Package documentation
│
├─ LICENSE
│   // Open source license file
│
└─ pubspec.yaml
    // Package configuration
```

---

## 🚀 How To Use

### 1️⃣ Import Package

```
import 'package:flutter_curved_navigation_bar/flutter_curved_navigation_bar.dart';
```

---

### 2️⃣ Basic Example

```
FlutterCurvedNavigationBar(
  initialIndex: 0,
  onTap: (index) {
    print(index);
  },
  items: const [
    CurvedNavigationItem(
      icon: Icon(Icons.home),
      label: 'Home',
    ),
    CurvedNavigationItem(
      icon: Icon(Icons.search),
      label: 'Search',
    ),
    CurvedNavigationItem(
      icon: Icon(Icons.favorite),
      label: 'Favorite',
    ),
    CurvedNavigationItem(
      icon: Icon(Icons.person),
      label: 'Profile',
    ),
  ],
)
```

---

### 3️⃣ Change Bar Colors

```
FlutterCurvedNavigationBar(
  barColor: Colors.teal,
  selectedItemColor: Colors.white,
  unselectedItemColor: Colors.white70,
  items: const [
    CurvedNavigationItem(icon: Icon(Icons.home)),
    CurvedNavigationItem(icon: Icon(Icons.search)),
  ],
)
```

---

### 4️⃣ Use With Controller

```
final controller = CurvedNavigationController(initialIndex: 1);

FlutterCurvedNavigationBar(
  controller: controller,
  items: const [
    CurvedNavigationItem(icon: Icon(Icons.home)),
    CurvedNavigationItem(icon: Icon(Icons.search)),
    CurvedNavigationItem(icon: Icon(Icons.person)),
  ],
)

controller.changeIndex(2);
```

---

### 5️⃣ Custom Animation

```
FlutterCurvedNavigationBar(
  animation: const CurvedNavigationAnimation(
    duration: Duration(milliseconds: 600),
    curve: Curves.elasticOut,
  ),
  items: const [
    CurvedNavigationItem(icon: Icon(Icons.home)),
    CurvedNavigationItem(icon: Icon(Icons.settings)),
  ],
)
```

---

### 6️⃣ Complete Example

```
import 'package:flutter/material.dart';
import 'package:flutter_curved_navigation_bar/flutter_curved_navigation_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentIndex = 0;

  final pages = const [
    Center(child: Text('Home')),
    Center(child: Text('Search')),
    Center(child: Text('Favorite')),
    Center(child: Text('Profile')),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: pages[currentIndex],
        bottomNavigationBar: FlutterCurvedNavigationBar(
          initialIndex: currentIndex,
          barColor: Colors.teal,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          items: const [
            CurvedNavigationItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            CurvedNavigationItem(
              icon: Icon(Icons.search),
              label: 'Search',
            ),
            CurvedNavigationItem(
              icon: Icon(Icons.favorite),
              label: 'Favorite',
            ),
            CurvedNavigationItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## 🎨 Properties

| Property            | Description                             |
| ------------------- | --------------------------------------- |
| items               | List of navigation items                |
| initialIndex        | Initially selected item index           |
| onTap               | Callback when item is tapped            |
| controller          | Programmatically control selected index |
| barColor            | Background color of navigation bar      |
| selectedItemColor   | Selected icon and label color           |
| unselectedItemColor | Unselected icon and label color         |
| height              | Height of the navigation bar            |
| animation           | Animation duration and curve            |

---

## 🧩 CurvedNavigationItem

```
CurvedNavigationItem(
  icon: Icon(Icons.home),
  label: 'Home',
)
```

| Property | Description                     |
| -------- | ------------------------------- |
| icon     | Widget shown in navigation item |
| label    | Optional label below icon       |

---

## 🎞 CurvedNavigationAnimation

```
CurvedNavigationAnimation(
  duration: Duration(milliseconds: 300),
  curve: Curves.easeInOut,
)
```

---

## 📄 MIT License

```
Copyright (c) 2026

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files to deal in the Software without restriction.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND.
```
