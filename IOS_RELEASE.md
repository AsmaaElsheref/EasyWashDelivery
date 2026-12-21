# EasyWash Delivery on Codemagic

Run `ios-production` from the root `codemagic.yaml` on the release revision.
Use the existing Apple app **com.easywashdelivery.app** and Runner target.
The shared production scheme archives Release-production using lib/main.dart.
The app displays **غسيل سهل - التوصيل** and uses https://apis.ghaseelsahl.com/api/.

## One-time setup

1. Connect the Git repository with the Flutter project at its root. In the Codemagic team, create the **EasyWash App Store Connect** integration with the Apple team's issuer ID, key ID and .p8 API key with App Manager access to this app.
2. In Code signing identities, generate or import an Apple Distribution certificate with its private key. Fetch or upload a matching App Store provisioning profile for the existing identifier and team. The workflow selects these identities and applies them to the Xcode project.
3. Grant this application access to the **easywash_ios** variable group. Set **APP_STORE_APPLE_ID** to the existing app's numeric Apple ID from App Information. Set **GOOGLE_MAPS_IOS_API_KEY** as a secure variable. Enable billing and Maps SDK for iOS in Google Cloud. Restrict the key to that SDK and the iOS bundle ID above. The key is embedded in the distributed app, so keep these restrictions in place.
4. Keep credentials, profiles and the generated ios/Flutter/Maps.xcconfig outside Git. No Firebase or APNs setup is used. Permissions cover foreground location, camera and photo selection.

## Build and verify

Flutter 3.47.4 uses iOS 15 or later. The workflow keeps CocoaPods, installs the locked Flutter dependencies, and runs endpoint tests before signing. The existing Podfile.lock predates several plugins. Review the lockfile resolved by the first successful Mac build.

Run one upload at a time and wait for the previous build to appear in App Store Connect. Apple build number lookups do not reserve a number. The workflow uses the greatest of the Codemagic project counter and the next integer after each Apple lookup. Keep the marketing version in pubspec.yaml (currently 1.0.0+1).

```bash
flutter build ipa --release --flavor production \
  --build-number="$BUILD_NUMBER" \
  --export-options-plist="$HOME/export_options.plist"
```

The workflow checks the archived bundle ID and embedded Maps key and retains the IPA, archive and dSYMs. Publishing uploads to App Store Connect for TestFlight processing. Both external beta review and App Store Review remain manual. For artifacts alone, omit the publishing block.

On the first run check CocoaPods resolution, signing, asset catalog warnings and Apple's processing result. Install via TestFlight and verify that map tiles load, foreground location works, and camera and gallery prompts appear in Arabic.

## Development

The original Runner scheme has no flavor. The existing unflavored Dart fallback and development flavor use http://92.205.130.158:5052/api/. Keep Runner out of distribution. No separate iOS development scheme or identifier was added. For iOS development supply the Maps key in the ignored ios/Flutter/Maps.xcconfig as `GOOGLE_MAPS_IOS_API_KEY = value`. Use HTTPS or a development-only transport configuration if iOS blocks cleartext traffic. Production has no transport exception.
