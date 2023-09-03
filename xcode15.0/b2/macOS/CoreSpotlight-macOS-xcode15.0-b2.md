#CoreSpotlight.framework
https://github.com/xamarin/xamarin-macios/pull/18918

``` diff
diff -ruN /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSuggestion.h /Applications/Xcode_15.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSuggestion.h
--- /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSuggestion.h	2023-05-26 22:12:48
+++ /Applications/Xcode_15.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSuggestion.h	2023-06-14 01:07:01
@@ -28,6 +28,8 @@
 - (NSComparisonResult)compareByRank:(CSSuggestion *)other;
 
 - (NSComparisonResult)compare:(CSSuggestion *)other;
+- (NSNumber *)score;
+- (NSArray<id> *)suggestionDataSources;
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CoreSpotlight.h /Applications/Xcode_15.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CoreSpotlight.h
--- /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CoreSpotlight.h	2023-05-26 22:12:47
+++ /Applications/Xcode_15.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CoreSpotlight.h	2023-06-14 01:07:01
@@ -13,6 +13,8 @@
 //! Project version string for CoreSpotlight.
 FOUNDATION_EXPORT const unsigned char CoreSpotlightVersionString[];
 
+#define  CoreSpotlightAPIVersion 40
+
 #import <CoreSpotlight/CSBase.h>
 #import <CoreSpotlight/CSImportExtension.h>
 #import <CoreSpotlight/CSIndexExtensionRequestHandler.h>

```
