#AppMigrationKit.framework

``` diff
diff -ruN /Applications/Xcode_26.0.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppMigrationKit.framework/Headers/AppMigrationKit.h /Applications/Xcode_26.1.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppMigrationKit.framework/Headers/AppMigrationKit.h
--- /Applications/Xcode_26.0.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppMigrationKit.framework/Headers/AppMigrationKit.h	1969-12-31 19:00:00
+++ /Applications/Xcode_26.1.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppMigrationKit.framework/Headers/AppMigrationKit.h	2025-09-17 02:42:55
@@ -0,0 +1,17 @@
+//
+//  AppMigrationKit.h
+//  AppMigrationKit
+//
+//  Created by Mike Hess on 9/16/24.
+//  Copyright © 2024 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+//! Project version number for AppMigrationKit.
+FOUNDATION_EXPORT double AppMigrationKitVersionNumber;
+
+//! Project version string for AppMigrationKit.
+FOUNDATION_EXPORT const unsigned char AppMigrationKitVersionString[];
+
+// In this header, you should import all the public headers of your framework using statements like #import <AppMigrationKit/PublicHeader.h>

```