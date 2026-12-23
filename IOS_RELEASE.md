# Easy Wash Delivery on Codemagic

Use the root codemagic.yaml. All three workflows are manual. Select the Delivery repository, revision and workflow in Codemagic. Keep automatic triggers off in the dashboard.

## Delivery identity

- Runner uses com.easywashdelivery.app and displays غسيل سهل - التوصيل. The first iOS release targets iPhone. All six Runner configurations override the inherited device family from 1,2 to 1. Project defaults and RunnerTests are unchanged.
- Flutter 3.47.4, iOS 15.0 minimum, lib/main.dart and version 1.0.0+1 in pubspec.yaml. The workflow supplies the build number only.
- The shared production scheme uses Debug-production, Profile-production and Release-production. Production uses https://apis.ghaseelsahl.com/api/. The development API remains http://92.205.130.158:5052/api/. The unflavored Runner fallback is for development. Keep it out of distribution.

## Manual workflows

| Workflow | Codemagic variable group | Required variables |
| --- | --- | --- |
| iOS Build Validation (ios-validation) | easy_wash_delivery_ios_preview | GOOGLE_MAPS_IOS_API_KEY |
| iOS Simulator Preview (ios-simulator-preview) | easy_wash_delivery_ios_preview | GOOGLE_MAPS_IOS_API_KEY |
| iOS Production Release (ios-production) | easy_wash_delivery_ios_release | GOOGLE_MAPS_IOS_API_KEY, APP_STORE_APPLE_ID, SHOREBIRD_TOKEN |

Grant the Delivery app access to each group. Store Maps keys and the Shorebird token as secure values. Use the numeric Apple ID from Delivery's App Information page. Codemagic supplies PROJECT_BUILD_NUMBER, CM_ENV and the Apple integration credentials. No separate certificate private key variable, Places key or payment variable is required.

1. Start with validation. It enforces pubspec.lock, analyzes the full Flutter project and runs the complete test suite with the production flavor. Analysis errors and test failures stop validation. Warnings and informational diagnostics remain visible without failing analysis. Validation then installs pods, checks the production scheme and compiles an unsigned device release. Review pod resolution on the first Mac run because the existing Podfile.lock predates several plugins.
2. Run preview to produce build/ios/iphonesimulator/Runner.app. The workflow checks its executable before collection. Install in a compatible simulator to check map tiles, navigation and permission prompts. Neither preview nor validation uses Apple signing, Shorebird or publishing.
3. Only run production when ready to create a Shorebird release and upload to Apple. Confirm the checks below first.

## Production setup

- Verify the existing Easy Wash App integration belongs to the correct Apple team and can read Delivery builds and upload to this app. Verify the team, private key availability and expiry of easy_wash_distribution in Codemagic code signing identities. Configure easy_wash_delivery_app_store with an App Store profile for com.easywashdelivery.app matching that certificate. No new integration or certificate is needed.
- The root app_id and production flavor in shorebird.yaml both reference 4f96fd2f-b07d-493a-8f0a-1f794dcf5b99. Verify Delivery ownership and release access for SHOREBIRD_TOKEN. The existing Android production flavor shares this mapping. Do not initialize another app. The workflow installs Shorebird from the official installer, uses its environment authentication and requests Flutter 3.47.4.
- Run one production build at a time. Wait until the preceding upload appears in App Store Connect. Successful empty Apple lookups count as zero. The build number is the maximum of the project counter and the next integer after each App Store and TestFlight result. Failed lookups or malformed values stop the run. Apple lookups cannot reserve numbers across concurrent publishers.
- xcode-project use-profiles supplies the export plist with Xcode version management disabled. Shorebird creates the signed IPA once. Codemagic checks the archive identity, device family, minimum OS and Maps value and collects the IPA, dSYMs and archive. If upload fails after Shorebird succeeds, recover the original signed IPA from artifacts before considering another release.
- Publishing uploads the IPA for App Store Connect processing. Assign internal TestFlight testers manually. External Beta Review and App Store Review remain manual. No tester groups are assigned by CI.

## Maps, permissions and sensitive files

1. Enable billing, **Maps SDK for iOS** for tiles and **Directions API (Legacy)** for driving routes. The installed flutter_polyline_points 2.1.0 calls the Google Directions JSON endpoint. External navigation uses a Google Maps URL. Distance and ETA estimates are calculated locally when routing fails. No active calls to Places, Routes API, Google Geocoding API, Distance Matrix or OSRM were found. The geocoding plugin uses the platform geocoder.
2. Set **GOOGLE_MAPS_IOS_API_KEY** in both Codemagic groups. All three workflows accept the same value used by Android and reject missing, empty or malformed values. CI writes the ignored ios/Flutter/Maps.xcconfig. For development outside CI provide the variable in that file. Runner stops the build if it is missing. AppDelegate initializes the SDK before plugin registration. The client key is readable in the app. Never use a server key. Passing the format check does not verify Google Cloud authorization for com.easywashdelivery.app. Verify tiles and directions on both platforms before release.
3. The app passes the native bundle ID as X-Ios-Bundle-Identifier on Directions requests. Before release, verify the correct ID succeeds and a missing or unrelated ID fails. Check for an actual road polyline, not just an approximate distance. Legacy services may not enforce mobile restrictions. If unsupported, unavailable to your project or unable to reject unauthorized requests, keep the key restricted and arrange an authenticated backend routing proxy or an approved migration. No proxy URL is configured. See [Google's mobile web service guidance](https://developers.google.com/maps/api-security-best-practices).
4. The Android manifest and Dart constants contain the same pre-existing client key. Only the Android branch uses that key for directions. Check Maps SDK for Android, authorized package names and SHA-1 signing fingerprints, actual Directions usage, quotas and historical exposure before changing any restrictions. Android's existing direct Directions requests have no Android identity headers. Plan migration and any rotation separately to avoid disrupting installed apps.

The app requests foreground location at OTP verification on iOS, camera for verification and handoff images, and photo selection for chat. Verify Arabic prompts, disabled services, denial, Settings recovery and returning to the tracking screen. Login still requires a position by design. Confirm the need for mandatory location with the product and privacy owners before review. No background location, Firebase or remote push capability was added.

Runner bundles PrivacyInfo.xcprivacy with CA92.1 for app-local UserDefaults. Check the aggregate Xcode privacy report after CocoaPods resolves the native SDKs. Review the resolved pod lock, confirm required SDK manifests and signatures, and reconcile App Store privacy answers for location, photos, identifiers and any third-party processing with the actual backend retention and sharing policies. The manifest alone does not complete App Store disclosures. Verify the privacy policy URL, review access for OTP, export compliance, screenshots and TestFlight processing in App Store Connect.

Use the latest compatible Codemagic Xcode image. CI checks for iOS SDK 26 or newer. The iOS 15 deployment target is the minimum device OS. Inspect the unsigned validation and simulator results before signing. On a physical TestFlight device check camera capture, limited photo access, map tiles, road routing, fallback estimates, permission recovery and foreground tracking after suspension.

## References

[Codemagic signing](https://docs.codemagic.io/code-signing-yaml/signing/) · [App Store Connect publishing](https://docs.codemagic.io/yaml-publishing/app-store-connect/) · [Shorebird for Codemagic](https://docs.shorebird.dev/code-push/ci/codemagic/) · [Shorebird iOS releases](https://docs.shorebird.dev/code-push/release/)
