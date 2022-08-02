#PencilKit.framework
https://github.com/xamarin/xamarin-macios/pull/9644

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStroke.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStroke.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStroke.h	2020-08-21 12:59:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStroke.h	2020-09-02 07:06:20.000000000 -0400
@@ -17,7 +17,7 @@
 
 /// The data model value representing a stroke in a `PKDrawing`.
 NS_REFINED_FOR_SWIFT
-// TODO: API_AVAILABLE(ios(14.0), macos(11.0))
+API_AVAILABLE(ios(14.0), macos(11.0))
 @interface PKStroke : NSObject <NSCopying>
 
 /// Create a new stroke.

```