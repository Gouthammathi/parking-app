# 🎨 Flutter Snippets & Extensions Guide

## 🔥 Awesome Flutter Snippets

Once you install the recommended extensions, you'll have access to these time-saving shortcuts:

### Stateless Widget
Type: `stless` + Tab
```dart
class WidgetName extends StatelessWidget {
  const WidgetName({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
```

### Stateful Widget
Type: `stful` + Tab
```dart
class WidgetName extends StatefulWidget {
  const WidgetName({Key? key}) : super(key: key);

  @override
  State<WidgetName> createState() => _WidgetNameState();
}

class _WidgetNameState extends State<WidgetName> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
```

### Common Widget Snippets

| Snippet | Description |
|---------|-------------|
| `scaf` | Scaffold widget |
| `appbar` | AppBar widget |
| `cont` | Container widget |
| `col` | Column widget |
| `row` | Row widget |
| `expanded` | Expanded widget |
| `padding` | Padding widget |
| `center` | Center widget |
| `sizedbox` | SizedBox widget |
| `listview` | ListView widget |
| `gridview` | GridView widget |
| `stack` | Stack widget |
| `card` | Card widget |

### Flutter Specific Snippets

| Snippet | Description |
|---------|-------------|
| `futurebuilder` | FutureBuilder widget |
| `streambuilder` | StreamBuilder widget |
| `animatedbuilder` | AnimatedBuilder widget |
| `customscrollview` | CustomScrollView widget |
| `hero` | Hero widget |
| `inkwell` | InkWell widget |
| `gesturedetector` | GestureDetector widget |

### State Management

| Snippet | Description |
|---------|-------------|
| `setstate` | setState function |
| `initstate` | initState method |
| `dispose` | dispose method |
| `build` | build method |

## 🛠️ VS Code Shortcuts

### Essential Shortcuts

| Shortcut | Action |
|----------|--------|
| `Ctrl + Space` | Show suggestions/autocomplete |
| `Ctrl + .` | Quick fix (show code actions) |
| `F12` | Go to definition |
| `Alt + F12` | Peek definition |
| `Shift + F12` | Find all references |
| `F2` | Rename symbol |
| `Ctrl + Shift + R` | Refactor |
| `Ctrl + /` | Toggle comment |
| `Alt + Shift + F` | Format document |
| `Ctrl + K, Ctrl + 0` | Fold all |
| `Ctrl + K, Ctrl + J` | Unfold all |

### Flutter Specific Shortcuts

| Shortcut | Action |
|----------|--------|
| `F5` | Start debugging |
| `Shift + F5` | Stop debugging |
| `Ctrl + F5` | Run without debugging |
| `Ctrl + Shift + F5` | Restart debugging (Hot Restart) |

### Widget Refactoring (Right-click or Ctrl + .)

- **Extract Widget**: Convert selected code into a new widget
- **Extract Method**: Convert code into a method
- **Wrap with Widget**: Wrap widget with another widget
- **Wrap with Column/Row**: Quick layout wrapping
- **Wrap with Container**: Add container wrapper
- **Wrap with Padding**: Add padding
- **Remove this widget**: Remove widget wrapper

## 📦 Pubspec Assist

After installing Pubspec Assist, you can easily add packages:

1. Open `pubspec.yaml`
2. Press `Ctrl + Shift + P`
3. Type "Pubspec Assist: Add Dependency"
4. Search for the package
5. Select it and it will be added automatically

### Popular Packages to Try

```yaml
dependencies:
  # HTTP requests
  http: ^1.1.0
  dio: ^5.3.3
  
  # State Management
  provider: ^6.0.5
  riverpod: ^2.4.0
  bloc: ^8.1.2
  
  # Navigation
  go_router: ^12.0.0
  
  # Local Storage
  shared_preferences: ^2.2.1
  hive: ^2.2.3
  sqflite: ^2.3.0
  
  # UI Components
  google_fonts: ^6.1.0
  flutter_svg: ^2.0.7
  cached_network_image: ^3.3.0
  shimmer: ^3.0.0
  
  # Utils
  intl: ^0.18.1
  path_provider: ^2.1.1
  url_launcher: ^6.1.14
  image_picker: ^1.0.4
```

## 🔍 Error Lens Extension

Error Lens will show errors inline in your code, making it easier to spot issues:

- **Red** = Errors
- **Yellow** = Warnings
- **Blue** = Info

## 🌳 Todo Tree Extension

Mark TODO items in your code:

```dart
// TODO: Implement user authentication
// FIXME: Fix the button alignment
// HACK: Temporary workaround
// NOTE: This is an important note
```

View all TODOs: `Ctrl + Shift + P` → "Todo Tree: Focus on Todo Tree View"

## 🎯 Pro Tips

1. **Use the Flutter Outline**: View → Flutter Outline to see widget tree
2. **Hot Reload**: Save file (Ctrl + S) for instant updates
3. **Widget Inspector**: Click the inspector icon during debugging
4. **Code Actions**: Use `Ctrl + .` on any widget for refactoring options
5. **Multi-cursor editing**: `Alt + Click` to add cursors
6. **Duplicate line**: `Shift + Alt + ↓` or `Shift + Alt + ↑`
7. **Move line**: `Alt + ↓` or `Alt + ↑`
8. **Delete line**: `Ctrl + Shift + K`

## 🚀 Boost Your Productivity

### Enable Auto Save
1. File → Preferences → Settings
2. Search for "auto save"
3. Set to "afterDelay"

### Enable Format on Save
1. File → Preferences → Settings
2. Search for "format on save"
3. Check the box

### Use Multiple Cursors
Hold `Alt` and click to add multiple cursors, then type simultaneously!

### Flutter Widget Wrapping
1. Put cursor on a widget
2. Press `Ctrl + .`
3. Select "Wrap with..." option
4. Choose your wrapper widget

---

**Happy Coding with Flutter! 🎉**

