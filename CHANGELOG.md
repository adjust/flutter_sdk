### Version 5.9.0 (16th December 2026)
#### Added
- Added support for external user ID, a custom value that you can assign to a user. You can set, read and remove it by calling the `setExternalUserId`, `getExternalUserId` and `removeExternalUserId` methods of the `Adjust` API.

#### Changed
- CocoaPods trunk is read-only since 2nd December 2026, so the Adjust iOS SDK `5.9.0` is not published there. If Flutter uses Swift Package Manager for your iOS app (the default in recent Flutter versions), nothing changes for you. If Swift Package Manager is disabled for your app, add the following to the `Runner` target in your `ios/Podfile` and run `pod install`:
  ```ruby
  pod 'Adjust', :git => 'https://github.com/adjust/ios_sdk.git', :tag => 'v5.9.0'
  ```

#### Native SDKs
- **iOS:** [v5.9.0](https://github.com/adjust/ios_sdk/tree/v5.9.0)
- **Android:** [v5.9.0](https://github.com/adjust/android_sdk/tree/v5.9.0)

---

### Version 5.8.2 (3rd December 2026)
#### Added
- Added the `adjust_sdk_odm` plugin, which adds Google On-Device Measurement (ODM) support on iOS, with either Swift Package Manager or CocoaPods. To use it, add it to your app next to the `adjust_sdk` package:
  ```
  flutter pub add adjust_sdk_odm
  ```
  Both packages must always be on the same version.
  The plugin does not include Google's `GoogleAdsOnDeviceConversion` SDK. If your app already includes it (for example, through the `firebase_analytics` package), you don't need to add it. Otherwise, add the following to the `Runner` target in your `ios/Podfile`:
  ```ruby
  pod 'GoogleAdsOnDeviceConversion', '3.0.0'
  ```
  If your app does not use CocoaPods, add the [Google Ads On-Device Conversion iOS SDK](https://github.com/googleads/google-ads-on-device-conversion-ios-sdk) to the `Runner` target as a Swift package in Xcode instead.
  If your `ios/Podfile` has the `pod 'Adjust/AdjustGoogleOdm'` line, remove it and use this plugin instead. Keeping that line breaks the iOS build when Flutter uses Swift Package Manager.

#### Native SDKs
- **iOS:** [v5.8.2](https://github.com/adjust/ios_sdk/tree/v5.8.2)
- **Android:** [v5.8.1](https://github.com/adjust/android_sdk/tree/v5.8.1)

---

### Version 5.8.1 (2nd November 2026)
#### Changed
- Updated the Adjust Signature library version to 5.8.0.

#### Native SDKs
- **iOS:** [v5.8.1](https://github.com/adjust/ios_sdk/tree/v5.8.1)
- **Android:** [v5.8.1](https://github.com/adjust/android_sdk/tree/v5.8.1)

---

### Version 5.8.0 (21st August 2026)
#### Added
- Added `isDeviceIdsReadingEnabled` member to `AdjustConfig` as an umbrella member alternative to setting individual device ID disabling members.
- Added support for Samsung MAPS (Mobile Application Preload System).
- Added support for sending parameters that identify preinstalled Android system apps.

#### Changed
- Updated the Adjust Signature library version to 5.0.0.

#### Native SDKs
- **iOS:** [v5.8.0](https://github.com/adjust/ios_sdk/tree/v5.8.0)
- **Android:** [v5.8.0](https://github.com/adjust/android_sdk/tree/v5.8.0)

---

### Version 5.7.1 (20th July 2026)
#### Fixed
- Fixed handling of the deferred deep links opening on the iOS (https://github.com/adjust/flutter_sdk/issues/188).

#### Native SDKs
- **iOS:** [v5.7.0](https://github.com/adjust/ios_sdk/tree/v5.7.0)
- **Android:** [v5.7.0](https://github.com/adjust/android_sdk/tree/v5.7.0)

---

### Version 5.7.0 (6th July 2026)
#### Added
- Added support for iOS integration via Swift Package Manager.
- Added `Adjust.getThirdPartySharingSettingsWithTimeout` method and the `thirdPartySharingSettingsChangedCallback` member of `AdjustConfig` for reading the current third-party-sharing settings from the Adjust backend and receiving updates when they change.

#### Changed
- Updated the Android plugin's Gradle DSL (`compileSdk`, `minSdk`, `lint`) for compatibility with Android Gradle Plugin (AGP) 9, while remaining backward compatible with earlier AGP versions (https://github.com/adjust/flutter_sdk/issues/195).

#### Native SDKs
- **iOS:** [v5.7.0](https://github.com/adjust/ios_sdk/tree/v5.7.0)
- **Android:** [v5.7.0](https://github.com/adjust/android_sdk/tree/v5.7.0)

---

### Version 5.6.2 (27th April 2026)
#### Changed
- ⚠️ Changed `AdjustRemoteTrigger.payload` to `AdjustRemoteTrigger.payloadJson`, exposing the remote trigger payload as a JSON string instead of `Map<String, dynamic>` to preserve backend payload values across platform bridges. If you used this feature in versions 5.6.0 or 5.6.1, please update to version 5.6.2 or later and switch to the new API.

#### Native SDKs
- **iOS:** [v5.6.2](https://github.com/adjust/ios_sdk/tree/v5.6.2)
- **Android:** [v5.6.1](https://github.com/adjust/android_sdk/tree/v5.6.1)

---

### Version 5.6.1 (17th April 2026)
#### Fixed
- Fixed an iOS issue where cold-start deep link handling could interfere with other plugins that listen for URL opens or universal links.

#### Changed
- Updated the Adjust Signature library version to 3.67.0.

#### Native SDKs
- **iOS:** [v5.6.2](https://github.com/adjust/ios_sdk/tree/v5.6.2)
- **Android:** [v5.6.1](https://github.com/adjust/android_sdk/tree/v5.6.1)

---

### Version 5.6.0 (31st March 2026)
#### Added
- Added support for direct deep link callbacks. You can now receive direct deep links by assigning the `directDeeplinkCallback` member of your `AdjustConfig` instance.
- Added support for remote trigger callbacks. You can now receive remote trigger updates by assigning the `remoteTriggerCallback` member of your `AdjustConfig`
instance.

#### Native SDKs
- **iOS:** [v5.6.0](https://github.com/adjust/ios_sdk/tree/v5.6.0)
- **Android:** [v5.6.0](https://github.com/adjust/android_sdk/tree/v5.6.0)

---

### Version 5.5.1 (9th March 2026)
#### Fixed
- Fixed an Android build failure (`Cannot run Project.afterEvaluate(Action) when the project is already evaluated`) by handling Gradle evaluation order when `:adjust_sdk` is evaluated before the host `:app` project.

#### Changed
- Updated the example app to showcase recommended `app_links` usage for deep link handling with Adjust.

---

### Version 5.5.0 (6th December 2025)
#### Added
- Added `getAdidWithTimeout` method to the `Adjust` API to allow retrieving the ADID with a specified timeout. If the value is not obtained in time, nil is returned.
- Added `getAttributionWithTimeout` method to the `Adjust` API to allow retrieving the current attribution information with a specified timeout. If the value is not obtained in time, nil is returned.
- Added ability to disable the reading of the app set ID. You can do this by setting the `isAppSetIdReadingEnabled` member on your `AdjustConfig` instance to `false`.

#### Changed
- Updated the Adjust Signature library version to 3.62.0.

#### Native SDKs
- **iOS:** [v5.5.0](https://github.com/adjust/ios_sdk/tree/v5.5.0)
- **Android:** [v5.5.0](https://github.com/adjust/android_sdk/tree/v5.5.0)

---

### Version 5.4.5 (23rd October 2025)
#### Changed
- Updated the Adjust Signature library version to 3.61.0.

#### Native SDKs
- **iOS:** [v5.4.6](https://github.com/adjust/ios_sdk/tree/v5.4.6)
- **Android:** [v5.4.5](https://github.com/adjust/android_sdk/tree/v5.4.5)

---

### Version 5.4.4 (25th September 2025)
#### Changed
- Updated Gradle version of the plugin, example and test Android apps to `8.13.0` and `compileSdk` and `targetSdk` to `36` (https://github.com/adjust/flutter_sdk/issues/178).

#### Native SDKs
- **iOS:** [v5.4.4](https://github.com/adjust/ios_sdk/tree/v5.4.4)
- **Android:** [v5.4.4](https://github.com/adjust/android_sdk/tree/v5.4.4)

---

### Version 5.4.3 (23rd September 2025)
#### Added
- Added support for processing deferred deep links in session responses.
- Added support for Google License Verification (LVL). For more details about this feature, refer to the [official documentation](https://dev.adjust.com/en/sdk/flutter/plugins/google-lvl-plugin).

#### Native SDKs
- **iOS:** [v5.4.4](https://github.com/adjust/ios_sdk/tree/v5.4.4)
- **Android:** [v5.4.4](https://github.com/adjust/android_sdk/tree/v5.4.4)

---

### Version 5.4.2 (12th August 2025)
#### Fixed
- Fixed first session delay pre-init actions array lazy initialization.

#### Changed
- Updated purchase verification handler (internal changes).

#### Native SDKs
- **iOS:** [v5.4.3](https://github.com/adjust/ios_sdk/tree/v5.4.3)
- **Android:** [v5.4.2](https://github.com/adjust/android_sdk/tree/v5.4.2)

---

### Version 5.4.1 (1st July 2025)

#### Added
- Added support for Google On-Device-Measurement. For more details about this feature, refer to the [official documentation](https://dev.adjust.com/en/sdk/flutter/plugins/google-odm).
- Optimized the logic behind the `processAndResolveDeeplink` method to immediately return links that have already been resolved.

#### Changed
- Updated the Adjust Signature library version to 3.47.0.
- Updated look & feel of example and test apps.

#### Native SDKs
- **iOS:** [v5.4.1](https://github.com/adjust/ios_sdk/tree/v5.4.1)
- **Android:** [v5.4.1](https://github.com/adjust/android_sdk/tree/v5.4.1)

---

### Version 5.4.0 (13th June 2025)

#### Added
- Added support for configuring store information via the `AdjustStoreInfo` object. You can now specify the store name and store app ID by assigning the `storeInfo` member of your `AdjustConfig` instance. This enables the SDK to record the intended app store source during initialization. For more details about this feature, refer to the [official documentation](https://dev.adjust.com/en/sdk/flutter/setup/store-type).
- Added ability to initialize the SDK for the first session in delayed mode. You can start the SDK in the delayed mode by setting the `isFirstSessionDelayEnabled` member on your `AdjustConfig` instance to `true`. To end the delay, make sure to call `endFirstSessionDelay` method of `Adjust` instance. For more details about this feature, refer to the [official documentation](https://dev.adjust.com/en/sdk/flutter/features/first-session-delay).
- Added ability to send organic search referrer together with deep link. You can send it via `referrer` member of the `AdjustDeeplink` instance. For more details about this feature, refer to the [official documentation](https://dev.adjust.com/en/sdk/flutter/features/deep-links#handling-deeplinks-with-referrer).
- Added ability to disable SDK's interaction with `AppTrackingTransparency.framework` API. You can disable it by setting the `isAppTrackingTransparencyUsageEnabled` member on your `AdjustConfig` instance to `false`. For more details about this feature, refer to the [official documentation](https://dev.adjust.com/en/sdk/flutter/features/att#disable-att-framework).

#### Native SDKs
- **iOS:** [v5.4.0](https://github.com/adjust/ios_sdk/tree/v5.4.0)
- **Android:** [v5.4.0](https://github.com/adjust/android_sdk/tree/v5.4.0)

---

### Version 5.1.1 (March 5th 2025)

#### Fixed
- Fixed crashes happening in cases where native iOS `jsonResponse` is `nil` ([#160](https://github.com/adjust/flutter_sdk/pull/160)).

#### Native SDKs
- **iOS:** [v5.1.1](https://github.com/adjust/ios_sdk/tree/v5.1.1)
- **Android:** [v5.1.0](https://github.com/adjust/android_sdk/tree/v5.1.0)

---

### Version 5.1.0 (25th February 2025)

#### Added
- Added `jsonResponse` field (JSON string) to `AdjustAttribution` where every key-value pair sent by the backend as part of the attribution response can be found.

#### Native SDKs
- **iOS:** [v5.1.1](https://github.com/adjust/ios_sdk/tree/v5.1.1)
- **Android:** [v5.1.0](https://github.com/adjust/android_sdk/tree/v5.1.0)

---

### Version 5.0.4 (6th February 2025)

#### Added
- Added sending of the additional parameter to improve troubleshooting of `SKAdNetwork` related issues.

#### Fixed
- Fixed occasional occurrences in which ATT waiting interval timer was not being started.
- Fixed occasional NPE occurrences when app was entering background ([android_sdk#630](https://github.com/adjust/android_sdk/issues/630)).
- Fixed occasional NPE occurrences when `updateSkanConversionValue` returns `null` as error ([#156](https://github.com/adjust/flutter_sdk/issues/156)).

#### Native SDKs
- **iOS:** [v5.1.0](https://github.com/adjust/ios_sdk/tree/v5.1.0)
- **Android:** [v5.1.0](https://github.com/adjust/android_sdk/tree/v5.1.0)

---

### Version 5.0.3 (6th December 2024)

#### Changed
- Switched to native Android SDK version that depends on a specific version of the signature library.

#### Native SDKs
- **iOS:** [v5.0.1](https://github.com/adjust/ios_sdk/tree/v5.0.1)
- **Android:** [v5.0.2](https://github.com/adjust/android_sdk/tree/v5.0.2)

---

### Version 5.0.2 (23rd September 2024)

#### Fixed
- Fixed `Adjust.modulemap not found` error in certain CocoaPods integration cases.
- Fixed occasional ANRs while reading install referrer from Shared Preferences during the SDK initialization.

#### Native SDKs
- **iOS:** [v5.0.1](https://github.com/adjust/ios_sdk/tree/v5.0.1)
- **Android:** [v5.0.1](https://github.com/adjust/android_sdk/tree/v5.0.1)

---

### Version 5.0.1 (4th September 2024)

#### Fixed
- Added missing `Adjust.getLastDeeplink` implementation on iOS platform.

#### Native SDKs
- **iOS:** [v5.0.0](https://github.com/adjust/ios_sdk/tree/v5.0.0)
- **Android:** [v5.0.0](https://github.com/adjust/android_sdk/tree/v5.0.0)

---

### Version 5.0.0 (30th August 2024)

**Major Release**

We're excited to release our major new SDK version (v5). Among many internal improvements, our spoofing protection solution is now included out of the box, reinforcing our commitment to accurate, actionable, and fraud-free data.

To try out SDK v5 in your app, you can follow our new v4 to v5 [migration guide](https://dev.adjust.com/en/sdk/flutter/migration/v4-to-v5).

If you are a current Adjust client and have questions about SDK v5, please email [sdk-v5@adjust.com](mailto:sdk-v5@adjust.com).

In case you were using beta version of the SDK v5, please switch to the official v5 release.

#### Native SDKs
- **iOS:** [v5.0.0](https://github.com/adjust/ios_sdk/tree/v5.0.0)
- **Android:** [v5.0.0](https://github.com/adjust/android_sdk/tree/v5.0.0)

---

### Version 4.38.2 (10th July 2024)

#### Fixed
- Fixed occasional crashes when processing resolved deep links.

#### Native SDKs
- **iOS:** [v4.38.4](https://github.com/adjust/ios_sdk/tree/v4.38.4)
- **Android:** [v4.38.5](https://github.com/adjust/android_sdk/tree/v4.38.5)

---

### Version 4.38.1 (30th April 2024)

#### Added
- Added sending of the additional iOS SDK observability parameters for debugging purposes.

#### Fixed
- Removed nullability type specifier warnings ([ios_sdk#703](https://github.com/adjust/ios_sdk/issues/703)).

#### Native SDKs
- **iOS:** [v4.38.2](https://github.com/adjust/ios_sdk/tree/v4.38.2)
- **Android:** [v4.38.3](https://github.com/adjust/android_sdk/tree/v4.38.3)

---

### Version 4.38.0 (28th March 2024)

#### Added
- Added iOS Privacy Manifest for the Adjust SDK.
- Added new domains and corresponding payload restrictions for the Adjust SDK to direct the iOS traffic to:
    - `https://consent.adjust.com` - for consented users
    - `https://analytics.adjust.com` - for non-consented users

#### Native SDKs
- **iOS:** [v4.38.0](https://github.com/adjust/ios_sdk/tree/v4.38.0)
- **Android:** [v4.38.3](https://github.com/adjust/android_sdk/tree/v4.38.3)

---

### Version 4.37.1 (21st February 2024)

#### Added
- Added support for `TradPlus` ad revenue tracking.

#### Fixed
- Fixed return type mismatch between native Android and Dart implementation of iOS specific methods ([#122](https://github.com/adjust/flutter_sdk/issues/122)).

#### Native SDKs
- **iOS:** [v4.37.1](https://github.com/adjust/ios_sdk/tree/v4.37.1)
- **Android:** [v4.38.1](https://github.com/adjust/android_sdk/tree/v4.38.1)

---

### Version 4.37.0 (23rd January 2024)

#### Added
- Added ability to process shortened deep links and provide the unshortened link back as a response. You can achieve this by invoking `processDeeplink` method of the `Adjust` instance.

#### Native SDKs
- **iOS:** [v4.37.0](https://github.com/adjust/ios_sdk/tree/v4.37.0)
- **Android:** [v4.38.0](https://github.com/adjust/android_sdk/tree/v4.38.0)

---

### Version 4.36.0 (27th November 2023)

#### Added
- Added getter for obtaining IDFV value of the iOS device.
- Added support for Meta install referrer.
- Added support for Google Play Games on PC.
- Added support for `TopOn` and `AD(X)` ad revenue tracking.
- Added a new type of URL strategy called `AdjustConfig.UrlStrategyCnOnly`. This URL strategy represents `AdjustConfig.UrlStrategyCn` strategy, but without fallback domains.
- Added `readDeviceInfoOnceEnabled` member to `AdjustConfig` to indicate if Android device info should be read only once.

#### Native SDKs
- **iOS:** [v4.36.0](https://github.com/adjust/ios_sdk/tree/v4.36.0)
- **Android:** [v4.37.0](https://github.com/adjust/android_sdk/tree/v4.37.0)

---

### Version 4.35.2 (9th October 2023)

#### Added
- Added sending of `event_callback_id` parameter (if set) with the event payload.

#### Native SDKs
- **iOS:** [v4.35.2](https://github.com/adjust/ios_sdk/tree/v4.35.2)
- **Android:** [v4.35.1](https://github.com/adjust/android_sdk/tree/v4.35.1)

---

### Version 4.35.1 (2nd October 2023)

#### Fixed
- Fixed issue with signing iOS requests post ATT delay timer expiry.

#### Native SDKs
- **iOS:** [v4.35.1](https://github.com/adjust/ios_sdk/tree/v4.35.1)
- **Android:** [v4.35.0](https://github.com/adjust/android_sdk/tree/v4.35.0)

---

### Version 4.35.0 (27th September 2023)

#### Added
- Added support for SigV3 library. Update authorization header building logic to use `adj_signing_id`.
- Added ability to indicate if only final Android attribution is needed in attribution callback (by default attribution callback return intermediate attribution as well before final attribution if not enabled with this setter method) by setting the `androidFinalAttributionEnabled` member of the `AdjustConfig` instance.

#### Native SDKs
- **iOS:** [v4.35.0](https://github.com/adjust/ios_sdk/tree/v4.35.0)
- **Android:** [v4.35.0](https://github.com/adjust/android_sdk/tree/v4.35.0)

---

### Version 4.34.0 (6th September 2023)

#### Added
- Added support for Android apps using Gradle 8.0 or later.
- Added ability to delay SDK start on iOS platform in order to wait for an answer to the ATT dialog. You can set the number of seconds to wait (capped internally to 120) by setting the `attConsentWaitingInterval` member of the `AdjustConfig` instance.
- Added support for purchase verification. In case you are using this feature, you can now use it by calling `verifyAppStorePurchase` (for iOS) and `verifyPlayStorePurchase` (for Android) methods of the `Adjust` instance.

#### Native SDKs
- **iOS:** [v4.34.2](https://github.com/adjust/ios_sdk/tree/v4.34.2)
- **Android:** [v4.34.0](https://github.com/adjust/android_sdk/tree/v4.34.0)

---

### Version 4.33.1 (16th February 2023)

#### Fixed
- Skipped invocation of SKAN 4.0 style callback in case SKAN 4.0 API was not invoked (https://github.com/adjust/flutter_sdk/issues/104).

#### Native SDKs
- **iOS:** [v4.33.4](https://github.com/adjust/ios_sdk/tree/v4.33.4)
- **Android:** [v4.33.3](https://github.com/adjust/android_sdk/tree/v4.33.3)

---

### Version 4.33.0 (9th December 2022)

#### Added
- Added support for SKAN 4.0.
- Added support for setting a new China URL Strategy. You can choose this setting by setting `urlStrategy` member of `AdjustConfig` instance to `AdjustConfig.UrlStrategyCn` value.

#### Native SDKs
- **iOS:** [v4.33.2](https://github.com/adjust/ios_sdk/tree/v4.33.2)
- **Android:** [v4.33.2](https://github.com/adjust/android_sdk/tree/v4.33.2)

---

### Version 4.32.0 (7th October 2022)

#### Added
- Added partner sharing settings to the third party sharing feature.
- Added `getLastDeeplink` getter to `Adjust` API to be able to get last tracked deep link by the SDK for iOS platform.

#### Changed
- Switched to adding permission `com.google.android.gms.permission.AD_ID` in the Android app's mainfest by default.

#### Native SDKs
- **iOS:** [v4.32.1](https://github.com/adjust/ios_sdk/tree/v4.32.1)
- **Android:** [v4.32.0](https://github.com/adjust/android_sdk/tree/v4.32.0)

---

### Version 4.31.0 (3rd August 2022)

#### Added
- Added support for `LinkMe` feature.
- Added support to get Facebook install referrer information in attribution callback.

#### Native SDKs
- **iOS:** [v4.31.0](https://github.com/adjust/ios_sdk/tree/v4.31.0)
- **Android:** [v4.31.0](https://github.com/adjust/android_sdk/tree/v4.31.0)

---

### Version 4.30.0 (9th June 2022)

#### Added
- Added ability to mark your app as COPPA compliant. You can enable this setting by setting `coppaCompliantEnabled` member of `AdjustConfig` instance to `true`.
- Added ability to mark your Android app as app for the kids in accordance to Google Play Families policies. You can enable this setting by setting `playStoreKidsAppEnabled` member of `AdjustConfig` instance to `true`.
- Added `checkForNewAttStatus` method to `Adjust` API to allow iOS apps to instruct to SDK to check if `att_status` might have changed in the meantime.
- Added support for Generic ad revenue tracking.

#### Changed
- Reverted `compileSdkVersion` from `32` to `31` (https://github.com/adjust/flutter_sdk/pull/77).
- Changed responses which is being returned when iOS specific API is being called on Android platform (https://github.com/adjust/flutter_sdk/issues/79 and https://github.com/adjust/flutter_sdk/issues/80).

#### Native SDKs
- **iOS:** [v4.30.0](https://github.com/adjust/ios_sdk/tree/v4.30.0)
- **Android:** [v4.30.1](https://github.com/adjust/android_sdk/tree/v4.30.1)

---

### Version 4.29.2 (18th February 2022)

#### Added
- Added support for `Unity` ad revenue tracking.
- Added support for `Helium Chartboost` ad revenue tracking.

#### Changed
- Removed deprecated v1 way of plugin registration (https://github.com/adjust/flutter_sdk/issues/64).
- Migrated from `jcenter` to `mavenCentral` repository (https://github.com/adjust/flutter_sdk/pull/72).

#### Native SDKs
- **iOS:** [v4.29.7](https://github.com/adjust/ios_sdk/tree/v4.29.7)
- **Android:** [v4.29.1](https://github.com/adjust/android_sdk/tree/v4.29.1)

---

### Version 4.29.1 (23rd September 2021)

#### Added
- Added support for `Admost` ad revenue source.

#### Fixed
- Fixed compile time errors with Xcode 13.

#### Native SDKs
- **iOS:** [v4.29.6](https://github.com/adjust/ios_sdk/tree/v4.29.6)
- **Android:** [v4.28.5](https://github.com/adjust/android_sdk/tree/v4.28.5)

---

### Version 4.29.0 (11th June 2021)

#### Added
- Added support for null safety (thanks to @blaueeiner).
- [beta] Added data residency feature. You can choose this setting by setting `urlStrategy` member of `AdjustConfig` instance to `AdjustConfig.DataResidencyEU` (for EU data residency region), `AdjustConfig.DataResidencyTR` (for TR data residency region) or `AdjustConfig.DataResidencyUS` value (for US data residency region).
- Added support for `Topon` ad revenue tracking.
- Added support for `IronSource` ad revenue tracking.
- Added support for `AppLovin MAX` ad revenue tracking.
- Added preinstall tracking with usage of system installer receiver on Android platform.

#### Fixed
- Fixed attribution value comparison logic which might cause same attribution value to be delivered into attribution callback on iOS platform.

#### Native SDKs
- **iOS:** [v4.29.2](https://github.com/adjust/ios_sdk/tree/v4.29.2)
- **Android:** [v4.28.1](https://github.com/adjust/android_sdk/tree/v4.28.1)

---

### Version 4.28.0 (2nd April 2021)

#### Changed
- Removed native iOS legacy code.

#### Native SDKs
- **iOS:** [v4.28.0](https://github.com/adjust/ios_sdk/tree/v4.28.0)
- **Android:** [v4.27.0](https://github.com/adjust/android_sdk/tree/v4.27.0)

---

### Version 4.26.0 (23rd February 2021)

#### Added
- Added possibility to get cost data information in attribution callback.
- Added `needsCost` member to `AdjustConfig` to indicate if cost data is needed in attribution callback (by default cost data will not be part of attribution callback if not enabled with this setter method).
- Added `AdjustPlayStoreSubscription` class to be used when tracking Play Store subscriptions.
- Added `AdjustAppStoreSubscription` class to be used when tracking App Store subscriptions.
- Added `trackAppStoreSubscription` method to `Adjust` interface to allow tracking of App Store subscriptions.
- Added `trackPlayStoreSubscription` method to `Adjust` interface to allow tracking of Play Store subscriptions.
- Added public constants to be used as sources for ad revenue tracking with `trackAdRevenue` method.

#### Changed
- Updated Gradle version to 6.5 (thanks to @MrtnvM).

#### Fixed
- Fixed occasional NPEs in Android when firing callback methods.

#### Native SDKs
- **iOS:** [v4.26.1](https://github.com/adjust/ios_sdk/tree/v4.26.1)
- **Android:** [v4.26.2](https://github.com/adjust/android_sdk/tree/v4.26.2)

---

### Version 4.23.3 (18th December 2020)

#### Added
- Added URL strategy constants to `AdjustConfig` for more straight forward feature usage.

#### Native SDKs
- **iOS:** [v4.23.2](https://github.com/adjust/ios_sdk/tree/v4.23.2)
- **Android:** [v4.24.1](https://github.com/adjust/android_sdk/tree/v4.24.1)

---

### Version 4.23.2 (11th November 2020)

#### Added
- Added [Flutter 1.2 or later](https://github.com/flutter/flutter/wiki/Upgrading-pre-1.12-Android-projects) support for Android projects.

#### Native SDKs
- **iOS:** [v4.23.2](https://github.com/adjust/ios_sdk/tree/v4.23.2)
- **Android:** [v4.24.1](https://github.com/adjust/android_sdk/tree/v4.24.1)

---

### Version 4.23.1 (31st August 2020)

#### Fixed
- Removed `iosPrefix` from `pubspec.yaml`.
- Removed `ADJ` prefix from Flutter iOS class names.

#### Native SDKs
- **iOS:** [v4.23.0](https://github.com/adjust/ios_sdk/tree/v4.23.0)
- **Android:** [v4.24.0](https://github.com/adjust/android_sdk/tree/v4.24.0)

---

### Version 4.23.0 (28th August 2020)

#### Added
- Added communication with SKAdNetwork framework by default on iOS 14.
- Added method `deactivateSKAdNetworkHandling` method to `AdjustConfig` to switch off default communication with SKAdNetwork framework in iOS 14.
- Added wrapper method `requestTrackingAuthorizationWithCompletionHandler` to `Adjust` to allow asking for user's consent to be tracked in iOS 14 and immediate propagation of user's choice to backend.
- Added handling of new iAd framework error codes introduced in iOS 14.
- Added sending of value of user's consent to be tracked with each package.
- Added `urlStrategy` member to `AdjustConfig` class to allow selection of URL strategy for specific market.

#### Native SDKs
- **iOS:** [v4.23.0](https://github.com/adjust/ios_sdk/tree/v4.23.0)
- **Android:** [v4.24.0](https://github.com/adjust/android_sdk/tree/v4.24.0)

---

### Version 4.22.1 (3rd August 2020)

#### Changed
- Changed referencing of native Android dependency from `implementation` to `api`.

#### Native SDKs
- **iOS:** [v4.22.1](https://github.com/adjust/ios_sdk/tree/v4.22.1)
- **Android:** [v4.22.0](https://github.com/adjust/android_sdk/tree/v4.22.0)

---

### Version 4.22.0 (10th June 2020)

#### Added
- Added subscription tracking feature.
- Added support for Huawei App Gallery install referrer.

#### Changed
- Updated communication flow with `iAd.framework`.

#### Native SDKs
- **iOS:** [v4.22.1](https://github.com/adjust/ios_sdk/tree/v4.22.1)
- **Android:** [v4.22.0](https://github.com/adjust/android_sdk/tree/v4.22.0)

---

### Version 4.21.0 (25th March 2021)

#### Added
- Added `disableThirdPartySharing` method to `Adjust` interface to allow disabling of data sharing with third parties outside of Adjust ecosystem.
- Added support for signature library as a plugin.
- Added more aggressive sending retry logic for install session package.
- Added additional parameters to `ad_revenue` package payload.
- Added external device ID support.

#### Native SDKs
- **iOS:** [v4.21.0](https://github.com/adjust/ios_sdk/tree/v4.21.0)
- **Android:** [v4.21.0](https://github.com/adjust/android_sdk/tree/v4.21.0)

---

### Version 4.18.1 (9th October 2019)

#### Fixed
- Fixed lack of `getAdid` method implementation in native iOS bridge (thanks to @HenriBeck).

#### Native SDKs
- **iOS:** [v4.18.3](https://github.com/adjust/ios_sdk/tree/v4.18.3)
- **Android:** [v4.18.3](https://github.com/adjust/android_sdk/tree/v4.18.3)

---

### Version 4.18.0 (4th July 2019)

#### Added
- Added `trackAdRevenue` method to `Adjust` interface to allow tracking of ad revenue. With this release added support for `MoPub` ad revenue tracking.
- Added reading of Facebook anonymous ID if available on iOS platform.

#### Native SDKs
- **iOS:** [v4.18.0](https://github.com/adjust/ios_sdk/tree/v4.18.0)
- **Android:** [v4.18.0](https://github.com/adjust/android_sdk/tree/v4.18.0)

---

### Version 4.17.1 (5th June 2019)

#### Fixed
- Fixed issue when trying to register Android plugin more than once (https://github.com/adjust/flutter_sdk/issues/7).

#### Native SDKs
- **iOS:** [v4.17.3](https://github.com/adjust/ios_sdk/tree/v4.17.3)
- **Android:** [v4.17.0](https://github.com/adjust/android_sdk/tree/v4.17.0)

---

### Version 4.17.0 (4th December 2018)

#### Added
- Official Flutter SDK release.

#### Native SDKs
- **iOS:** [v4.17.0](https://github.com/adjust/ios_sdk/tree/v4.17.0)
- **Android:** [v4.17.0](https://github.com/adjust/android_sdk/tree/v4.17.0)

---

### Version 0.0.4 (4th December 2018)

#### Changed
- Changed SDK API to be more Dart friendly.

#### Native SDKs
- **iOS:** [v4.17.0](https://github.com/adjust/ios_sdk/tree/v4.17.0)
- **Android:** [v4.17.0](https://github.com/adjust/android_sdk/tree/v4.17.0)

---

### Version 0.0.3 (4th December 2018)

#### Changed
- Changed SDK dependency in example app from local path to Flutter plugin repository.

#### Native SDKs
- **iOS:** [v4.17.0](https://github.com/adjust/ios_sdk/tree/v4.17.0)
- **Android:** [v4.17.0](https://github.com/adjust/android_sdk/tree/v4.17.0)

---

### Version 0.0.2 (4th December 2018)

#### Added
- Added example app to repo.
- Added handling of process name for Android platform.

#### Native SDKs
- **iOS:** [v4.17.0](https://github.com/adjust/ios_sdk/tree/v4.17.0)
- **Android:** [v4.17.0](https://github.com/adjust/android_sdk/tree/v4.17.0)

---

### Version 0.0.1 (4th December 2018)

#### Added
- Test release of Flutter SDK.
- Package available at: https://pub.dartlang.org/packages/adjust_sdk

#### Native SDKs
- **iOS:** [v4.17.0](https://github.com/adjust/ios_sdk/tree/v4.17.0)
- **Android:** [v4.17.0](https://github.com/adjust/android_sdk/tree/v4.17.0)
