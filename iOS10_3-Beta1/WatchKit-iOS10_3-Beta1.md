#WatchKit.framework

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAudioFilePlayerItem.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAudioFilePlayerItem.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAudioFilePlayerItem.h	2016-09-23 22:06:15.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAudioFilePlayerItem.h	2017-01-13 05:02:27.000000000 -0500
@@ -43,6 +43,9 @@
 @property (nonatomic, readonly) WKAudioFilePlayerItemStatus status;
 @property (nonatomic, readonly, nullable) NSError *error;
 @property (nonatomic, readonly) NSTimeInterval currentTime;
+
+- (void)setCurrentTime:(NSTimeInterval)currentTime WK_AVAILABLE_WATCHOS_ONLY(3.2);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h	2016-11-03 22:53:05.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h	2017-01-13 05:02:27.000000000 -0500
@@ -51,6 +51,7 @@
 - (void)handleWorkoutConfiguration:(HKWorkoutConfiguration *)workoutConfiguration WK_AVAILABLE_WATCHOS_ONLY(3.0);
 
 - (void)handleUserActivity:(nullable NSDictionary *)userInfo;
+- (void)handleActivity:(NSUserActivity *)userActivity WK_AVAILABLE_WATCHOS_ONLY(3.2);
 
 - (void)handleBackgroundTasks:(NSSet <WKRefreshBackgroundTask *> *)backgroundTasks WK_AVAILABLE_WATCHOS_ONLY(3.0);
 

```