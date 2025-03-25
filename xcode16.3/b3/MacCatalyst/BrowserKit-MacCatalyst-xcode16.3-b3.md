#BrowserKit.framework
https://github.com/dotnet/macios/pull/22467

``` diff
diff -ruN /Applications/Xcode_16.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/BrowserKit.framework/Headers/BEAvailability.h /Applications/Xcode_16.3.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/BrowserKit.framework/Headers/BEAvailability.h
--- /Applications/Xcode_16.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/BrowserKit.framework/Headers/BEAvailability.h	2025-02-26 07:14:20
+++ /Applications/Xcode_16.3.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/BrowserKit.framework/Headers/BEAvailability.h	2025-03-13 06:03:36
@@ -7,11 +7,9 @@
 /* @enum BEEligibilityContext
  @abstract The context for which eligibility should be queried.
  @constant BEEligibilityContextWebBrowser   Eligible for alternative Browser Engines in Web browsers.
- @constant BEEligibilityContextApp    Eligble for alternative Browser Engines in regular Apps.
  */
 typedef NS_ENUM(NSInteger, BEEligibilityContext) {
     BEEligibilityContextWebBrowser,
-    BEEligibilityContextApp,
 } NS_SWIFT_NAME(BEAvailability.Context) API_AVAILABLE(ios(18.4));
 
 API_AVAILABLE(ios(18.4))

```