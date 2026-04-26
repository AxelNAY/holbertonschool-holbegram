# Holbegram

A Flutter Instagram-like application built with Firebase and Cloudinary.

## Requirements

- Flutter SDK (>= 3.10.3)
- Dart SDK (>= 3.10.3)
- Google Chrome (for web) or an Android device
- WSL2 with Ubuntu (if running on Windows)

## Dependencies installation

### Linux/WSL2 build dependencies

```bash
sudo apt install cmake ninja-build libgtk-3-dev clang lld binutils
```

### Chrome (for web testing on WSL2)

```bash
wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
sudo apt install ./google-chrome-stable_current_amd64.deb
```

## Setup

### 1. Clone the repository

```bash
git clone https://github.com/AxelNAY/holbertonschool-holbegram.git
cd holbertonschool-holbegram/holbegram
```

### 2. Install Flutter dependencies

```bash
flutter pub get
```

## Run the application

### Web (recommended for WSL2)

```bash
flutter run -d chrome
```

### Linux desktop

```bash
flutter run -d linux
```

### Android

Connect your device with USB debugging enabled, then:

```bash
flutter devices          # verify your device appears
flutter run -d <device-id>
```

## Features

- Sign up with email, password and profile picture
- Login with email and password
- Post images with captions (via Cloudinary)
- Like posts
- Save posts to favorites
- Search posts
- View profile with post grid
- Logout

## Project structure

```
lib/
├── firebase_options.dart       # Firebase configuration
├── main.dart                   # Entry point
├── methods/
│   └── auth_methods.dart       # Firebase Auth (login, signup)
├── models/
│   ├── user.dart               # User model
│   └── posts.dart              # Post model
├── providers/
│   └── user_provider.dart      # User state management
├── screens/
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   ├── upload_image_screen.dart
│   ├── home.dart
│   ├── auth/
│   │   └── methods/
│   │       └── user_storage.dart   # Cloudinary image upload
│   └── pages/
│       ├── feed.dart
│       ├── search.dart
│       ├── add_image.dart
│       ├── favorate.dart
│       ├── profile_screen.dart
│       └── methods/
│           └── post_storage.dart   # Post CRUD + save to favorites
├── utils/
│   └── posts.dart              # Posts feed widget
└── widgets/
    ├── bottom_nav.dart         # Bottom navigation bar
    └── text_field.dart         # Reusable text field
```

## Authors

- Axel NAY
