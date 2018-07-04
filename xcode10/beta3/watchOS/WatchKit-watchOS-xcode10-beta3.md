#WatchKit.framework
https://github.com/xamarin/xamarin-macios/pull/4392

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceVolumeControl.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceVolumeControl.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceVolumeControl.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceVolumeControl.h	2018-06-29 12:41:41.000000000 -0400
@@ -0,0 +1,23 @@
+//
+//  WKInterfaceVolumeControl.h
+//  WatchKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <WatchKit/WKDefines.h>
+#import <WatchKit/WKInterfaceObject.h>
+
+@class UIColor;
+
+NS_ASSUME_NONNULL_BEGIN
+
+WK_AVAILABLE_WATCHOS_ONLY(5.0)
+@interface WKInterfaceVolumeControl : WKInterfaceObject
+
+- (void)setTintColor:(nullable UIColor *)tintColor;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WatchKit.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WatchKit.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WatchKit.h	2018-06-14 05:00:05.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WatchKit.h	2018-06-29 12:41:41.000000000 -0400
@@ -23,6 +23,7 @@
 #import <WatchKit/WKInterfaceSeparator.h>
 #import <WatchKit/WKInterfaceSlider.h>
 #import <WatchKit/WKInterfaceSwitch.h>
+#import <WatchKit/WKInterfaceVolumeControl.h>
 #import <WatchKit/WKAlertAction.h>
 #import <WatchKit/WKExtension.h>
 #import <WatchKit/WKAudioFileAsset.h>

```