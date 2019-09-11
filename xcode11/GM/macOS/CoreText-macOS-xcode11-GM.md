#CoreText.framework
https://github.com/xamarin/xamarin-macios/pull/6976

``` diff
diff -ruN /tmp/4000-14591/CoreText.framework/Headers/CTFontManagerErrors.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManagerErrors.h
--- /tmp/4000-14591/CoreText.framework/Headers/CTFontManagerErrors.h	2019-09-10 16:31:51.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontManagerErrors.h	2019-08-19 23:31:25.000000000 -0400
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