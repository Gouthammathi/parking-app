# 🚀 Flutter App Setup Guide

## ✅ Your App is Ready!

Your Flutter application `my_first_app` has been successfully created and configured.

## 📦 Required VS Code Extensions

When you open this project in VS Code, you'll be prompted to install recommended extensions. Click **Install All** to get:

1. **Flutter** - Official Flutter support
2. **Dart** - Dart language support
3. **Awesome Flutter Snippets** - Code snippets for faster development
4. **Flutter Widget Snippets** - Quick widget templates
5. **Pubspec Assist** - Easy package management
6. **Error Lens** - Inline error highlighting
7. **Prettier** - Code formatting
8. **Code Spell Checker** - Catch typos
9. **Auto Rename Tag** - Automatically rename paired tags
10. **Todo Tree** - Track TODO comments

## 🏃 Running Your App

### Option 1: Using VS Code (Recommended)
1. Open the project folder in VS Code: `code my_first_app`
2. Press `F5` or click **Run → Start Debugging**
3. Select your target device (Android emulator, Chrome, etc.)

### Option 2: Using Terminal
```bash
cd my_first_app
flutter run
```

### Option 3: For Web Development
```bash
cd my_first_app
flutter run -d chrome
```

## 📱 Available Devices

Check available devices with:
```bash
flutter devices
```

You currently have 4 devices available according to `flutter doctor`.

## 🔧 Useful Flutter Commands

### Development
- `flutter run` - Run the app
- `flutter run --release` - Run in release mode
- `flutter run -d chrome` - Run in Chrome browser
- Press `r` in terminal while app is running for **hot reload**
- Press `R` for **hot restart**

### Build
- `flutter build apk` - Build Android APK
- `flutter build appbundle` - Build Android App Bundle
- `flutter build web` - Build for web

### Package Management
- `flutter pub get` - Get dependencies
- `flutter pub upgrade` - Upgrade dependencies
- `flutter pub add <package_name>` - Add a new package

### Code Quality
- `flutter analyze` - Analyze code for issues
- `flutter test` - Run tests
- `flutter format .` - Format all Dart files

## 📁 Project Structure

```
my_first_app/
├── lib/
│   └── main.dart          # Your main application code
├── test/
│   └── widget_test.dart   # Widget tests
├── android/               # Android-specific code
├── ios/                   # iOS-specific code
├── web/                   # Web-specific code
├── windows/               # Windows-specific code
├── linux/                 # Linux-specific code
├── macos/                 # macOS-specific code
└── pubspec.yaml           # Package dependencies
```

## 🎨 Customizing Your App

### Change App Name
Edit `pubspec.yaml`:
```yaml
name: your_app_name
description: "Your app description"
```

### Add Dependencies
Add packages to `pubspec.yaml` under `dependencies`:
```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.1.0
  provider: ^6.0.0
```

Then run: `flutter pub get`

### Add Assets (Images, Fonts, etc.)
1. Create an `assets` folder in your project root
2. Add files to the folder
3. Update `pubspec.yaml`:
```yaml
flutter:
  assets:
    - assets/images/
    - assets/icons/
```

## 🐛 Debugging Tips

1. **Hot Reload**: Press `r` in terminal or save files with auto-save enabled
2. **DevTools**: Run `flutter pub global activate devtools` then `flutter pub global run devtools`
3. **Flutter Inspector**: Use VS Code's Flutter Inspector (in debug mode)
4. **Print Debugging**: Use `print()` or `debugPrint()` statements

## 📚 Learning Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Widget Catalog](https://flutter.dev/widgets)
- [Flutter YouTube Channel](https://www.youtube.com/c/flutterdev)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)

## 🎯 Next Steps

1. **Open the project**: `code my_first_app` (in VS Code)
2. **Install extensions** when prompted
3. **Run the app**: Press `F5` or use `flutter run`
4. **Explore the code** in `lib/main.dart`
5. **Make changes** and see hot reload in action!

## 🚨 Common Issues

### Flutter command not found
- Ensure Flutter is added to your PATH
- Restart your terminal/PowerShell
- Run: `$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")`

### No devices found
- Start an Android emulator via Android Studio
- Connect a physical device via USB (with USB debugging enabled)
- Use Chrome for web development: `flutter run -d chrome`

### Build errors
- Run `flutter clean` then `flutter pub get`
- Delete `build` folder and rebuild

---

**Happy Coding! 🎉**

