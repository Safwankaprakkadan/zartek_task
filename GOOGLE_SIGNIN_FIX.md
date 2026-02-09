# Fix Google Sign-In Error (ApiException: 10)

The error `ApiException: 10` (DEVELOPER_ERROR) occurs when Google Sign-In is not properly configured in Firebase Console. Follow these steps to fix it:

## Step 1: Get Your SHA-1 Fingerprint

### Option A: Using the provided script (macOS/Linux)
```bash
./get_sha1.sh
```

### Option B: Manual method
```bash
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
```

Look for the SHA-1 fingerprint in the output (it looks like: `AA:BB:CC:DD:EE:FF:...`)

### Option C: Using Gradle (if you have a release keystore)
```bash
cd android
./gradlew signingReport
```

## Step 2: Add SHA-1 to Firebase Console

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Select your project: **dish-app-e0fe5**
3. Click the gear icon ⚙️ next to "Project Overview"
4. Select **Project Settings**
5. Scroll down to **Your apps** section
6. Find your Android app (package: `com.example.zartek`)
7. Click **Add fingerprint**
8. Paste your SHA-1 fingerprint
9. Click **Save**

## Step 3: Enable Google Sign-In in Firebase

1. In Firebase Console, go to **Authentication**
2. Click **Sign-in method** tab
3. Find **Google** in the list
4. Click on it and **Enable** it
5. Enter your **Support email** (required)
6. Click **Save**

## Step 4: Configure OAuth Client

1. In Firebase Console, go to **Project Settings** > **Your apps**
2. Click on your Android app
3. Make sure the **OAuth client** is configured (it should appear automatically after adding SHA-1)
4. If not visible, wait a few minutes and refresh

## Step 5: Download Updated google-services.json

1. In Firebase Console, go to **Project Settings**
2. Scroll to **Your apps** section
3. Click the **google-services.json** download button
4. Replace `android/app/google-services.json` with the downloaded file

## Step 6: Rebuild the App

```bash
flutter clean
flutter pub get
flutter run
```

## Additional Notes

- The SHA-1 fingerprint is different for debug and release builds
- If you're building a release APK, you'll need to add the release keystore's SHA-1 as well
- It may take a few minutes for Firebase to propagate the changes
- Make sure your package name matches exactly: `com.example.zartek`

## Troubleshooting

If the error persists:

1. **Verify google-services.json**: Check that `oauth_client` array is not empty
2. **Check package name**: Ensure it matches in:
   - `android/app/build.gradle.kts` (applicationId)
   - `google-services.json` (package_name)
   - Firebase Console
3. **Wait a few minutes**: Firebase changes can take 5-10 minutes to propagate
4. **Clear app data**: Uninstall and reinstall the app
5. **Check Firebase project**: Ensure you're using the correct Firebase project

## For Release Builds

When building for production, you'll need to:
1. Generate a release keystore
2. Get the SHA-1 from the release keystore
3. Add it to Firebase Console
4. Download the updated google-services.json
