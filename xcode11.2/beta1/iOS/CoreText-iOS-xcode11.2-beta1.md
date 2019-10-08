#CoreText.framework

## waleed

``` diff
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManagerErrors.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManagerErrors.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManagerErrors.h	2019-09-19 11:06:45.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManagerErrors.h	2019-09-27 13:35:57.000000000 -0400
@@ -77,6 +77,9 @@
                 The file could not be registered because of a duplicated font name.
     @constant   kCTFontManagerErrorInvalidFilePath
                 The file is not in an allowed location. It must be either in the application's bundle or an on-demand resource.
+    @constant   kCTFontManagerErrorExceededResourceLimit
+                The operation failed due to a system limitation.
+
 */
 typedef CF_ENUM(CFIndex, CTFontManagerError) {
     kCTFontManagerErrorFileNotFound             = 101,
@@ -84,6 +87,7 @@
     kCTFontManagerErrorUnrecognizedFormat       = 103,
     kCTFontManagerErrorInvalidFontData          = 104,
     kCTFontManagerErrorAlreadyRegistered        = 105,
+    kCTFontManagerErrorExceededResourceLimit    = 106,
     kCTFontManagerErrorNotRegistered            = 201,
     kCTFontManagerErrorInUse                    = 202,
     kCTFontManagerErrorSystemRequired           = 203,

```
