#WidgetKit.framework
## issoto

``` diff
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h	2022-05-21 08:37:33.000000000 -0400
@@ -0,0 +1,11 @@
+//
+//  WKDefines.h
+//  WidgetKit
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+extern NSString * const WGWidgetUserInfoKeyKind NS_REFINED_FOR_SWIFT;
+extern NSString * const WGWidgetUserInfoKeyFamily NS_REFINED_FOR_SWIFT;
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WidgetKit.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WidgetKit.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WidgetKit.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WidgetKit.h	2022-05-21 08:37:33.000000000 -0400
@@ -0,0 +1,13 @@
+//
+//  WidgetKit.h
+//  WidgetKit
+//
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+#ifndef WidgetKit_h
+#define WidgetKit_h
+
+#include <WidgetKit/WGWidgetDefines.h>
+
+#endif /* WidgetKit_h */

```