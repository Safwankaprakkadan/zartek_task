#!/bin/bash

# Script to get SHA-1 and SHA-256 fingerprints for Firebase configuration
# Run this script and add the output to Firebase Console

echo "Getting SHA-1 and SHA-256 fingerprints..."
echo ""

# Get debug keystore path
DEBUG_KEYSTORE="$HOME/.android/debug.keystore"

if [ ! -f "$DEBUG_KEYSTORE" ]; then
    echo "Debug keystore not found. Creating one..."
    keytool -genkey -v -keystore "$DEBUG_KEYSTORE" -storepass android -alias androiddebugkey -keypass android -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Android Debug,O=Android,C=US"
fi

echo "SHA-1 Fingerprint:"
keytool -list -v -keystore "$DEBUG_KEYSTORE" -alias androiddebugkey -storepass android -keypass android | grep -A 1 "SHA1:" | grep -o "[0-9A-F:]\{47\}"

echo ""
echo "SHA-256 Fingerprint:"
keytool -list -v -keystore "$DEBUG_KEYSTORE" -alias androiddebugkey -storepass android -keypass android | grep -A 1 "SHA256:" | grep -o "[0-9A-F:]\{95\}"

echo ""
echo "=========================================="
echo "Next steps:"
echo "1. Copy the SHA-1 fingerprint above"
echo "2. Go to Firebase Console: https://console.firebase.google.com"
echo "3. Select your project: dish-app-e0fe5"
echo "4. Go to Project Settings > Your apps > Android app"
echo "5. Click 'Add fingerprint' and paste the SHA-1"
echo "6. Download the updated google-services.json"
echo "7. Replace android/app/google-services.json with the new file"
echo "8. Make sure OAuth client is enabled in Firebase Console"
echo "=========================================="
