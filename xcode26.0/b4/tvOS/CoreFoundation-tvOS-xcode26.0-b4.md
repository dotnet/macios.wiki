#CoreFoundation.framework
https://github.com/dotnet/macios/pull/23469

``` diff
diff -ruN /Applications/Xcode_26.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/CFLocale.h /Applications/Xcode_26.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/CFLocale.h
--- /Applications/Xcode_26.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/CFLocale.h	2025-06-26 01:32:14
+++ /Applications/Xcode_26.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/CFLocale.h	2025-07-11 22:59:23
@@ -194,17 +194,17 @@
 CF_EXPORT const CFCalendarIdentifier kCFISO8601Calendar API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0));
 CF_EXPORT const CFCalendarIdentifier kCFIslamicTabularCalendar API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0));
 CF_EXPORT const CFCalendarIdentifier kCFIslamicUmmAlQuraCalendar API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0));
-CF_EXPORT const CFCalendarIdentifier kCFBanglaCalendar API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), watchos(26.0), visionos(26.0));
-CF_EXPORT const CFCalendarIdentifier kCFGujaratiCalendar API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), watchos(26.0), visionos(26.0));
-CF_EXPORT const CFCalendarIdentifier kCFKannadaCalendar API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), watchos(26.0), visionos(26.0));
-CF_EXPORT const CFCalendarIdentifier kCFMalayalamCalendar API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), watchos(26.0), visionos(26.0));
-CF_EXPORT const CFCalendarIdentifier kCFMarathiCalendar API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), watchos(26.0), visionos(26.0));
-CF_EXPORT const CFCalendarIdentifier kCFOdiaCalendar API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), watchos(26.0), visionos(26.0));
-CF_EXPORT const CFCalendarIdentifier kCFTamilCalendar API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), watchos(26.0), visionos(26.0));
-CF_EXPORT const CFCalendarIdentifier kCFTeluguCalendar API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), watchos(26.0), visionos(26.0));
-CF_EXPORT const CFCalendarIdentifier kCFVikramCalendar API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), watchos(26.0), visionos(26.0));
-CF_EXPORT const CFCalendarIdentifier kCFDangiCalendar API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), watchos(26.0), visionos(26.0));
-CF_EXPORT const CFCalendarIdentifier kCFVietnameseCalendar API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), watchos(26.0), visionos(26.0));
+CF_EXPORT const CFCalendarIdentifier kCFBanglaCalendar API_AVAILABLE(macos(26.0), ios(26.0), watchos(26.0), tvos(26.0), visionos(26.0));
+CF_EXPORT const CFCalendarIdentifier kCFGujaratiCalendar API_AVAILABLE(macos(26.0), ios(26.0), watchos(26.0), tvos(26.0), visionos(26.0));
+CF_EXPORT const CFCalendarIdentifier kCFKannadaCalendar API_AVAILABLE(macos(26.0), ios(26.0), watchos(26.0), tvos(26.0), visionos(26.0));
+CF_EXPORT const CFCalendarIdentifier kCFMalayalamCalendar API_AVAILABLE(macos(26.0), ios(26.0), watchos(26.0), tvos(26.0), visionos(26.0));
+CF_EXPORT const CFCalendarIdentifier kCFMarathiCalendar API_AVAILABLE(macos(26.0), ios(26.0), watchos(26.0), tvos(26.0), visionos(26.0));
+CF_EXPORT const CFCalendarIdentifier kCFOdiaCalendar API_AVAILABLE(macos(26.0), ios(26.0), watchos(26.0), tvos(26.0), visionos(26.0));
+CF_EXPORT const CFCalendarIdentifier kCFTamilCalendar API_AVAILABLE(macos(26.0), ios(26.0), watchos(26.0), tvos(26.0), visionos(26.0));
+CF_EXPORT const CFCalendarIdentifier kCFTeluguCalendar API_AVAILABLE(macos(26.0), ios(26.0), watchos(26.0), tvos(26.0), visionos(26.0));
+CF_EXPORT const CFCalendarIdentifier kCFVikramCalendar API_AVAILABLE(macos(26.0), ios(26.0), watchos(26.0), tvos(26.0), visionos(26.0));
+CF_EXPORT const CFCalendarIdentifier kCFDangiCalendar API_AVAILABLE(macos(26.0), ios(26.0), watchos(26.0), tvos(26.0), visionos(26.0));
+CF_EXPORT const CFCalendarIdentifier kCFVietnameseCalendar API_AVAILABLE(macos(26.0), ios(26.0), watchos(26.0), tvos(26.0), visionos(26.0));
 
 CF_EXTERN_C_END
 CF_IMPLICIT_BRIDGING_DISABLED

```