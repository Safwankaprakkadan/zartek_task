# SHA-1 Certificate Verification

## Current Status

✅ **SHA-1 in Firebase Console**: `b3:d1:35:9e:d7:a2:9a:8b:45:d4:a8:98:90:cb:b1:ee:07:d2:72:ee`
- Added: 1 day ago
- Status: ✅ Added to Firebase

❌ **OAuth Client**: Not configured yet
- Your `google-services.json` shows empty `oauth_client` array
- This is why Google Sign-In is still failing

## How to Verify Your SHA-1 Matches

Run this command to get your current debug keystore SHA-1:

```bash
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android | grep -A 1 "SHA1:"
```

Or use the verification script:
```bash
./verify_sha1.sh
```

## Important: Download Updated google-services.json

Even though the SHA-1 is added, you need to:

1. **Download the updated google-services.json**:
   - Go to Firebase Console
   - Project Settings > Your apps
   - Click the **"google-services.json"** download button
   - This file will have the OAuth client configuration

2. **Replace the file**:
   ```bash
   # Replace android/app/google-services.json with the downloaded file
   ```

3. **Verify OAuth client is populated**:
   - Open the new `google-services.json`
   - Check that `oauth_client` array is NOT empty
   - It should contain client IDs like:
     ```json
     "oauth_client": [
       {
         "client_id": "...apps.googleusercontent.com",
         "client_type": 1,
         ...
       }
     ]
     ```

## Why This Happens

- Adding SHA-1 to Firebase creates the OAuth client configuration
- But you need to **download the updated google-services.json** to get that configuration
- The old file doesn't automatically update - you must download the new one

## Quick Fix Steps

1. ✅ SHA-1 is already added (1 day ago) - Good!
2. ⚠️ Download updated `google-services.json` from Firebase Console
3. ⚠️ Replace `android/app/google-services.json`
4. ⚠️ Verify `oauth_client` array is not empty
5. ⚠️ Rebuild app: `flutter clean && flutter run`

## Expected Result

After downloading the updated `google-services.json`, it should look like:

```json
{
  "client": [
    {
      "client_info": {
        "mobilesdk_app_id": "1:857682971747:android:17f64e957da54bd04bbc56",
        "android_client_info": {
          "package_name": "com.example.zartek"
        }
      },
      "oauth_client": [
        {
          "client_id": "YOUR_CLIENT_ID.apps.googleusercontent.com",
          "client_type": 1
        }
      ],
      ...
    }
  ]
}
```

The `oauth_client` array should NOT be empty!
