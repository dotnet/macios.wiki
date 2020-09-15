#WidgetKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h	2020-08-13 09:33:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WGWidgetDefines.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,12 +0,0 @@
-//
-//  WKDefines.h
-//  WidgetKit
-//
-//  Created by Izzy F on 7/17/20.
-//  Copyright © 2020 Apple, Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-extern NSString * const WGWidgetUserInfoKeyKind NS_REFINED_FOR_SWIFT;
-extern NSString * const WGWidgetUserInfoKeyFamily NS_REFINED_FOR_SWIFT;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WidgetKit.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WidgetKit.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WidgetKit.h	2020-08-13 09:33:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/WidgetKit.framework/Headers/WidgetKit.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,13 +0,0 @@
-//
-//  WidgetKit.h
-//  WidgetKit
-//
-//  Copyright © 2020 Apple, Inc. All rights reserved.
-//
-
-#ifndef WidgetKit_h
-#define WidgetKit_h
-
-#include <WidgetKit/WGWidgetDefines.h>
-
-#endif /* WidgetKit_h */

```