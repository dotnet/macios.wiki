#Accessibility.framework

``` diff
diff -ruN /Applications/Xcode_12.3.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXColorUtilities.h /Applications/Xcode_12.4.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXColorUtilities.h
--- /Applications/Xcode_12.3.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXColorUtilities.h	2020-11-30 05:09:37.000000000 -0500
+++ /Applications/Xcode_12.4.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Accessibility.framework/Headers/AXColorUtilities.h	2021-01-08 12:25:55.000000000 -0500
@@ -5,6 +5,8 @@
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //
 
+#import <Accessibility/AXFoundation.h>
+
 NS_ASSUME_NONNULL_BEGIN
 
 // Returns a localized description of the CGColorRef for use in accessibility attributes.

```