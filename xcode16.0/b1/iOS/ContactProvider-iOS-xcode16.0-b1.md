#ContactProvider.framework
https://github.com/xamarin/xamarin-macios/pull/21160

``` diff
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ContactProvider.framework/Headers/ContactProvider.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ContactProvider.framework/Headers/ContactProvider.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ContactProvider.framework/Headers/ContactProvider.h	1970-01-01 01:00:00
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ContactProvider.framework/Headers/ContactProvider.h	2024-05-30 12:08:54
@@ -0,0 +1,15 @@
+//
+//  ContactProvider.h
+//  ContactProvider
+//
+//  Copyright © 2024 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+//! Project version number for ContactProvider.
+FOUNDATION_EXPORT double ContactProviderVersionNumber;
+
+//! Project version string for ContactProvider.
+FOUNDATION_EXPORT const unsigned char ContactProviderVersionString[];
+

```