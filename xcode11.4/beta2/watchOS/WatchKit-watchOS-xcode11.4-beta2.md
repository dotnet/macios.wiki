#WatchKit.framework
https://github.com/xamarin/xamarin-macios/pull/7965

``` diff
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h	2020-02-03 01:23:38.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h	2020-02-13 14:42:57.000000000 -0500
@@ -89,6 +89,9 @@
 // Audio Streaming is supported on Apple Watch Series 3 and later.
 @property (nonatomic,readonly) BOOL supportsAudioStreaming WK_AVAILABLE_WATCHOS_ONLY(6.0);
 
+// a UUID that may be used to uniquely identify the device, same across apps from a single vendor.
+@property (nullable, nonatomic, readonly, strong) NSUUID *identifierForVendor WK_AVAILABLE_WATCHOS_ONLY(6.2);
+
 - (void)playHaptic:(WKHapticType)type WK_AVAILABLE_WATCHOS_ONLY(2.0);
 
 // Only an application which is in an active workout or location session and is foreground is allowed to enable water lock

```