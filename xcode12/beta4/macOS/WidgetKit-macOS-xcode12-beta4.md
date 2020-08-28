#WidgetKit.framework
https://github.com/xamarin/xamarin-macios/pull/9541

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h	2020-07-30 04:40:49.000000000 -0400
@@ -0,0 +1,12 @@
+//
+//  WKDefines.h
+//  WidgetKit
+//
+//  Created by Izzy F on 7/17/20.
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+extern NSString * const WGWidgetUserInfoKeyKind NS_REFINED_FOR_SWIFT;
+extern NSString * const WGWidgetUserInfoKeyFamily NS_REFINED_FOR_SWIFT;
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WidgetKit.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WidgetKit.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WidgetKit.h	2020-07-17 02:24:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WidgetKit.h	2020-07-30 04:40:49.000000000 -0400
@@ -8,5 +8,6 @@
 #ifndef WidgetKit_h
 #define WidgetKit_h
 
+#include <WidgetKit/WGWidgetDefines.h>
 
 #endif /* WidgetKit_h */

```