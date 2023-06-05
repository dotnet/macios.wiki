#WidgetKit.framework

``` diff
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h	2023-03-04 21:28:14
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h	2023-05-26 22:11:39
@@ -7,8 +7,13 @@
 
 #import <Foundation/Foundation.h>
 
+/// A key you use to access the widget's kind. The value matches the `kind` property specified in the widget’s configuration.
 extern NSString * const WGWidgetUserInfoKeyKind NS_REFINED_FOR_SWIFT;
+
+/// A key you use to access the widget's family.
 extern NSString * const WGWidgetUserInfoKeyFamily NS_REFINED_FOR_SWIFT;
+
+///A key you use to access the activity ID if the widget represents a Live Activity.
 extern NSString * const WGWidgetUserInfoKeyActivityID NS_REFINED_FOR_SWIFT;
 
 /// A string that the system passes to the app on launch from a Live Activity that doesn't provide

```