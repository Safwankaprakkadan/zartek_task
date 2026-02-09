# Fix Google Sign-In Error - Step by Step

## Current Problem
✅ SHA-1 fingerprint is added in Firebase Console  
❌ Your local `google-services.json` has empty `oauth_client` array  
❌ This causes the "ApiException: 10" error

## Solution: Download Updated google-services.json

### Step 1: Download from Firebase Console

1. **Go to Firebase Console** (you're already there based on the screenshot)
2. **In the "SDK setup and configuration" section**, you'll see a button labeled **"google-services.json"**
3. **Click that button** to download the updated file
4. The downloaded file will have the OAuth client configuration

### Step 2: Enable Google Sign-In (If Not Done)

1. In Firebase Console, go to **Authentication** (left sidebar)
2. Click **Sign-in method** tab
3. Find **Google** in the list
4. Click on it
5. **Toggle it ON** (Enable)
6. Enter a **Support email** (required)
7. Click **Save**

### Step 3: Replace the File

1. **Locate the downloaded file** (usually in your Downloads folder)
2. **Replace** `android/app/google-services.json` with the downloaded file
3. **Verify** the new file has `oauth_client` array populated (NOT empty)

### Step 4: Verify the File

Open `android/app/google-services.json` and check:

**❌ Current (Wrong):**
```json
"oauth_client": [],
```

**✅ Should be (Correct):**
```json
"oauth_client": [
  {
    "client_id": "YOUR_CLIENT_ID.apps.googleusercontent.com",
    "client_type": 1,
    "android_info": {
      "package_name": "com.example.zartek",
      "certificate_hash": "b3:d1:35:9e:d7:a2:9a:8b:45:d4:a8:98:90:cb:b1:ee:07:d2:72:ee"
    }
  }
]
```

### Step 5: Rebuild the App

```bash
flutter clean
flutter pub get
flutter run
```

## Quick Checklist

- [ ] SHA-1 fingerprint added in Firebase ✅ (Already done)
- [ ] Google Sign-In enabled in Firebase Authentication
- [ ] Updated `google-services.json` downloaded from Firebase
- [ ] `oauth_client` array is NOT empty in the new file
- [ ] File replaced in `android/app/google-services.json`
- [ ] App rebuilt with `flutter clean && flutter run`

## Why This Happens

When you add SHA-1 to Firebase:
- Firebase creates the OAuth client configuration **on their servers**
- But your **local file doesn't auto-update**
- You must **download the new file** to get the OAuth client config

## Still Not Working?

1. **Wait 5-10 minutes** - Firebase changes can take time to propagate
2. **Uninstall the app** completely from your device
3. **Rebuild and reinstall** the app
4. **Check package name** matches exactly: `com.example.zartek`
5. **Verify** Google Sign-In is enabled in Firebase Authentication
