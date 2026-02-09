#!/bin/bash

echo "=========================================="
echo "SHA-1 Fingerprint Verification"
echo "=========================================="
echo ""

# Firebase Console SHA-1 (from your screenshot)
FIREBASE_SHA1="b3:d1:35:9e:d7:a2:9a:8b:45:d4:a8:98:90:cb:b1:ee:07:d2:72:ee"

echo "SHA-1 in Firebase Console:"
echo "$FIREBASE_SHA1"
echo ""

# Get debug keystore path
DEBUG_KEYSTORE="$HOME/.android/debug.keystore"

if [ ! -f "$DEBUG_KEYSTORE" ]; then
    echo "⚠️  Debug keystore not found at: $DEBUG_KEYSTORE"
    echo ""
    echo "Creating debug keystore..."
    keytool -genkey -v -keystore "$DEBUG_KEYSTORE" -storepass android -alias androiddebugkey -keypass android -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Android Debug,O=Android,C=US"
    echo ""
fi

echo "Your current debug keystore SHA-1:"
CURRENT_SHA1=$(keytool -list -v -keystore "$DEBUG_KEYSTORE" -alias androiddebugkey -storepass android -keypass android 2>/dev/null | grep -A 1 "SHA1:" | grep -o "[0-9A-F:]\{47\}" | head -1)

if [ -z "$CURRENT_SHA1" ]; then
    echo "❌ Could not retrieve SHA-1 from debug keystore"
    echo "Please run manually:"
    echo "keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android"
else
    echo "$CURRENT_SHA1"
    echo ""
    echo "=========================================="
    
    # Normalize both SHA-1s for comparison (remove colons, convert to uppercase)
    FIREBASE_NORM=$(echo "$FIREBASE_SHA1" | tr -d ':' | tr '[:lower:]' '[:upper:]')
    CURRENT_NORM=$(echo "$CURRENT_SHA1" | tr -d ':' | tr '[:lower:]' '[:upper:]')
    
    if [ "$FIREBASE_NORM" = "$CURRENT_NORM" ]; then
        echo "✅ MATCH! Your SHA-1 matches Firebase Console"
        echo ""
        echo "However, your google-services.json still shows empty oauth_client."
        echo "You need to:"
        echo "1. Wait a few minutes for Firebase to propagate changes"
        echo "2. Download the updated google-services.json from Firebase Console"
        echo "3. Replace android/app/google-services.json with the new file"
    else
        echo "❌ MISMATCH! SHA-1 fingerprints don't match"
        echo ""
        echo "Firebase SHA-1: $FIREBASE_SHA1"
        echo "Your SHA-1:     $CURRENT_SHA1"
        echo ""
        echo "Action needed:"
        echo "1. Add your current SHA-1 to Firebase Console"
        echo "2. Download updated google-services.json"
        echo "3. Replace android/app/google-services.json"
    fi
fi

echo ""
echo "=========================================="
echo "Next Steps:"
echo "1. Go to Firebase Console > Project Settings"
echo "2. Find your Android app (com.example.zartek)"
echo "3. Click 'google-services.json' to download"
echo "4. Replace android/app/google-services.json"
echo "5. Make sure OAuth client is configured"
echo "=========================================="
