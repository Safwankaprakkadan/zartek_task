# Logo and Splash Screen Setup Instructions

## Overview
This guide will help you add the ZARTEK logo as both the app icon and splash screen image.

## Step 1: Prepare Your Logo Image

You need to add your ZARTEK logo image file. Based on the description:
- The logo shows "ZARTEK" with the first 5 letters in black and the "K" with a blue gradient
- White background

### Image Requirements:

1. **For App Icon** (`assets/icon/app_icon.png`):
   - Size: **1024x1024 pixels** (PNG format)
   - Transparent or white background
   - High quality, square image

2. **For Splash Screen** (`assets/images/zartek_logo.png`):
   - Size: **512x512 pixels** or larger (PNG format)
   - White or transparent background
   - Will be displayed centered on splash screen

## Step 2: Add the Image Files

1. Place your logo image in the following locations:
   - `assets/icon/app_icon.png` (1024x1024px for app icon)
   - `assets/images/zartek_logo.png` (512x512px or larger for splash screen)

2. If you only have one image, you can use the same image for both:
   ```bash
   # Copy the same image to both locations
   cp assets/icon/app_icon.png assets/images/zartek_logo.png
   ```

## Step 3: Generate App Icons

After adding the image files, run these commands to generate all required icon sizes:

```bash
# Install dependencies
flutter pub get

# Generate app icons for Android and iOS
flutter pub run flutter_launcher_icons
```

This will automatically create all the required icon sizes for:
- Android (various mipmap folders)
- iOS (AppIcon.appiconset)

## Step 4: For Native Android Splash Screen

The native Android splash screen is configured to use `@mipmap/zartek_logo`. After running `flutter_launcher_icons`, the logo will be available in the mipmap folders.

If you want to use a different image specifically for the native splash screen, you can manually add it to:
- `android/app/src/main/res/mipmap-mdpi/zartek_logo.png` (48x48)
- `android/app/src/main/res/mipmap-hdpi/zartek_logo.png` (72x72)
- `android/app/src/main/res/mipmap-xhdpi/zartek_logo.png` (96x96)
- `android/app/src/main/res/mipmap-xxhdpi/zartek_logo.png` (144x144)
- `android/app/src/main/res/mipmap-xxxhdpi/zartek_logo.png` (192x192)

## Step 5: Test the Setup

1. **Test Splash Screen**:
   ```bash
   flutter run
   ```
   The splash screen should show your logo centered on a white background.

2. **Test App Icon**:
   - Build and install the app on a device/emulator
   - Check that the app icon appears correctly on the home screen

## Current Configuration

- **Splash Screen**: Shows logo from `assets/images/zartek_logo.png` in `splash_view.dart`
- **App Icon**: Configured to use `assets/icon/app_icon.png` via `flutter_launcher_icons`
- **Native Android Splash**: Configured to use `@mipmap/zartek_logo` in `launch_background.xml`

## Troubleshooting

- **Image not showing**: Make sure the image files exist in the correct paths and run `flutter pub get`
- **App icon not updating**: After running `flutter_launcher_icons`, do a clean build:
  ```bash
  flutter clean
  flutter pub get
  flutter run
  ```
- **Splash screen shows fallback text**: The image file might not be found. Check the path in `splash_view.dart`

## Notes

- The splash screen has a white background (`#FFFFFF`)
- The app icon uses a white background for adaptive icons
- Both images should have good contrast for visibility
