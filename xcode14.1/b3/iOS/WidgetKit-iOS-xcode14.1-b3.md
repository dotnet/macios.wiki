#WidgetKit.framework

``` diff
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h	2022-09-08 00:03:37.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h	2022-09-23 00:05:18.000000000 -0500
@@ -1,5 +1,5 @@
 //
-//  WKDefines.h
+//  WKWidgetDefines.h
 //  WidgetKit
 //
 //  Copyright © 2020 Apple, Inc. All rights reserved.
@@ -9,3 +9,6 @@
 
 extern NSString * const WGWidgetUserInfoKeyKind NS_REFINED_FOR_SWIFT;
 extern NSString * const WGWidgetUserInfoKeyFamily NS_REFINED_FOR_SWIFT;
+extern NSString * const WGWidgetUserInfoKeyActivityID NS_REFINED_FOR_SWIFT;
+
+extern NSString * const NSUserActivityTypeLiveActivity;

```