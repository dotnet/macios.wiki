#WebKit.framework

``` diff
diff -ruN /tmp/930-3028/WebKit.framework/Headers/NSAttributedString.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WebKit.framework/Headers/NSAttributedString.h
--- /tmp/930-3028/WebKit.framework/Headers/NSAttributedString.h	2019-09-10 16:30:46.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WebKit.framework/Headers/NSAttributedString.h	2019-09-03 21:28:24.000000000 -0400
@@ -32,6 +32,8 @@
 #import <AppKit/NSAttributedString.h>
 #endif
 
+@class NSAttributedString;
+
 NS_ASSUME_NONNULL_BEGIN
 
 /*!
@@ -41,7 +43,7 @@
  directory may be loaded by WebKit.
 */
 WK_EXTERN NSAttributedStringDocumentReadingOptionKey const NSReadAccessURLDocumentOption
-    NS_SWIFT_NAME(NSAttributedStringDocumentReadingOptionKey.readAccessURL) API_AVAILABLE(macos(10.15), ios(13.0));
+    NS_SWIFT_NAME(readAccessURL) API_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!
  @abstract Type definition for the completion handler block used to get asynchronous attributed strings.

```