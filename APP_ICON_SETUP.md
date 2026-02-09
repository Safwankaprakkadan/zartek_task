# App Icon Setup Guide

## Current Status
- App Name: **Zartek Menu** (updated in AndroidManifest.xml)
- App Icon: Default Flutter icon (needs to be replaced)

## How to Set a Custom App Icon

### Option 1: Using flutter_launcher_icons (Recommended)

1. **Add the package to `pubspec.yaml`**:
```yaml
dev_dependencies:
  flutter_launcher_icons: ^0.13.1
```

2. **Configure the icon in `pubspec.yaml`**:
```yaml
flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/icon/app_icon.png"  # Path to your icon image
  min_sdk_android: 21
  adaptive_icon_background: "#FEE2E2"  # Pink background matching your theme
  adaptive_icon_foreground: "assets/icon/app_icon_foreground.png"
```

3. **Create the icon image**:
   - Create a folder: `assets/icon/`
   - Add your app icon image (1024x1024px PNG recommended)
   - Name it `app_icon.png`

4. **Run the generator**:
```bash
flutter pub get
flutter pub run flutter_launcher_icons
```

### Option 2: Manual Setup

#### For Android:
1. Replace icons in `android/app/src/main/res/mipmap-*/ic_launcher.png`
2. Sizes needed:
   - `mipmap-mdpi`: 48x48px
   - `mipmap-hdpi`: 72x72px
   - `mipmap-xhdpi`: 96x96px
   - `mipmap-xxhdpi`: 144x144px
   - `mipmap-xxxhdpi`: 192x192px

3. For adaptive icons (Android 8.0+), create:
   - `android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml`
   - Foreground and background images

#### For iOS:
1. Replace icons in `ios/Runner/Assets.xcassets/AppIcon.appiconset/`
2. Sizes needed: 20x20, 29x29, 40x40, 60x60, 76x76, 83.5x83.5, 1024x1024

### Quick Icon Design Suggestions

For a food ordering app like Zartek, consider:
- **Fork and spoon icon** (matching your login screen design)
- **Food/restaurant icon**
- **"Z" letter with food elements**
- **Color scheme**: Pink (#FEE2E2) and Red (#EF4444) matching your app theme

### Online Icon Generators
- [AppIcon.co](https://www.appicon.co/) - Upload one image, get all sizes
- [IconKitchen](https://icon.kitchen/) - Android adaptive icons
- [MakeAppIcon](https://makeappicon.com/) - Generate all sizes

### Current Icon Location
Icons are currently located at:
- Android: `android/app/src/main/res/mipmap-*/ic_launcher.png`
- iOS: `ios/Runner/Assets.xcassets/AppIcon.appiconset/`
