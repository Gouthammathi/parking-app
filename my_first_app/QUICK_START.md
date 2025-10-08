# ⚡ Quick Start - Your Flutter App

## 🎉 Congratulations!

Your Flutter app is ready to run! Follow these steps to start developing.

## 📱 Your Available Devices

✅ **Windows Desktop** - Run as desktop app  
✅ **Chrome Browser** - Run as web app  
✅ **Edge Browser** - Run as web app  
✅ **RMX3081 (Android)** - Your wireless Android device  

## 🚀 3 Ways to Run Your App

### Method 1: VS Code (Easiest)

1. **Open the project in VS Code**:
   ```powershell
   cd my_first_app
   code .
   ```

2. **Install recommended extensions** when prompted (click "Install All")

3. **Select a device**:
   - Click on the device selector in the bottom right
   - Choose: Chrome, Edge, Windows, or your Android device

4. **Press F5** to run the app!

### Method 2: Terminal (Chrome)

```powershell
cd my_first_app
flutter run -d chrome
```

This will open your app in Chrome browser.

### Method 3: Terminal (Android Device)

```powershell
cd my_first_app
flutter run -d RMX3081
```

This will install and run the app on your Android device.

## 🎨 What You'll See

Your starter app is a counter app that:
- Has a purple app bar
- Shows "You have pushed the button this many times"
- Has a floating action button (+)
- Increments the counter when you tap the button

## ✏️ Your First Edit

Let's make a simple change to see **hot reload** in action:

1. Open `lib/main.dart`
2. Find line 14: `title: 'Flutter Demo',`
3. Change it to: `title: 'My Awesome App',`
4. **Save the file** (Ctrl + S)
5. Watch the app update instantly! 🎉

## 🎯 Next Customizations

### Change the Theme Color

In `lib/main.dart`, line 31, change:
```dart
colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
```
to:
```dart
colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
```

### Change the Home Page Title

Line 33, change:
```dart
home: const MyHomePage(title: 'Flutter Demo Home Page'),
```
to:
```dart
home: const MyHomePage(title: 'My First Flutter App'),
```

### Change the Button Text

Line 107, change:
```dart
const Text('You have pushed the button this many times:'),
```
to:
```dart
const Text('Button Clicks:'),
```

## 🔥 Hot Reload vs Hot Restart

While your app is running:

- **Hot Reload** (r key or Ctrl+S): 
  - Updates UI changes instantly
  - Preserves app state (counter value stays)
  - Use for: UI changes, widget updates

- **Hot Restart** (R key or Shift+F5):
  - Restarts the app completely
  - Resets all state (counter goes back to 0)
  - Use for: Adding new files, changing app initialization

## 📚 Project Files to Know

| File | Purpose |
|------|---------|
| `lib/main.dart` | Your main app code (start here!) |
| `pubspec.yaml` | Package dependencies and app config |
| `test/widget_test.dart` | Widget tests |
| `android/app/src/main/AndroidManifest.xml` | Android app config |
| `web/index.html` | Web app entry point |

## 🛠️ Useful Commands While Developing

```powershell
# Get current devices
flutter devices

# Run app
flutter run

# Run on specific device
flutter run -d chrome
flutter run -d windows
flutter run -d edge

# Clean build files (if issues)
flutter clean

# Get dependencies
flutter pub get

# Check for issues
flutter doctor
flutter analyze
```

## 🐛 If Something Goes Wrong

### App won't start?
```powershell
flutter clean
flutter pub get
flutter run
```

### Device not showing?
```powershell
flutter devices
```

### Want to see more details?
```powershell
flutter doctor -v
```

## 📖 Learning Path

1. ✅ Run the app (you're here!)
2. 📝 Make simple text/color changes
3. 🎨 Add new widgets (Container, Text, Image)
4. 📱 Create new screens
5. 🔄 Learn state management
6. 🌐 Add HTTP requests
7. 💾 Save data locally
8. 🚀 Build for production

## 🎓 Recommended First Tutorial

Follow the official Flutter codelab:
https://docs.flutter.dev/get-started/codelab

It teaches you to build a startup name generator app!

## 💡 Pro Tips

1. **Always save your files** to trigger hot reload
2. **Check the debug console** for errors
3. **Use the widget inspector** (DevTools) to debug UI
4. **Read error messages** - they're usually helpful!
5. **Google is your friend** - Flutter has great Stack Overflow support

## ✨ Ready to Code!

Open VS Code and start building:
```powershell
cd my_first_app
code .
```

Then press **F5** and watch the magic happen! 🎉

---

**Need Help?**
- Check `SETUP_GUIDE.md` for detailed setup instructions
- Check `SNIPPETS_GUIDE.md` for code shortcuts
- Visit [Flutter Documentation](https://docs.flutter.dev/)

