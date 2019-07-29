#CarPlay.framework
https://github.com/xamarin/xamarin-macios/pull/6678

``` diff
diff -ruN /tmp/13627-3954/CarPlay.framework/Headers/CPSessionConfiguration.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h
--- /tmp/13627-3954/CarPlay.framework/Headers/CPSessionConfiguration.h	2019-07-29 14:46:21.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h	2019-07-25 17:46:32.000000000 -0400
@@ -14,9 +14,9 @@
     CPLimitableUserInterfaceLists           = 1 << 1,
 } API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
-typedef NS_OPTIONS(NSUInteger, CPAmbientLightStatus) {
-    CPAmbientLightStatusLight = 1 << 0,
-    CPAmbientLightStatusDark  = 1 << 1,
+typedef NS_OPTIONS(NSUInteger, CPContentStyle) {
+    CPContentStyleLight = 1 << 0,
+    CPContentStyleDark  = 1 << 1,
 } API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @protocol CPSessionConfigurationDelegate;
@@ -31,8 +31,8 @@
 // A bitmask of what type of user interfaces are limited
 @property (nonatomic, readonly) CPLimitableUserInterface limitedUserInterfaces;
 
-// The current ambient light status as provided by the car.
-@property (nonatomic, readonly) CPAmbientLightStatus ambientLightStatus API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
+// The current content style suggested by the connected CarPlay system.
+@property (nonatomic, readonly) CPContentStyle contentStyle API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @property (nonatomic, weak) id<CPSessionConfigurationDelegate> delegate;
 
@@ -44,7 +44,7 @@
 @optional
 // This delegate is called whenever the types of limited user interfaces have changed.
 - (void)sessionConfiguration:(CPSessionConfiguration *)sessionConfiguration limitedUserInterfacesChanged:(CPLimitableUserInterface)limitedUserInterfaces;
-- (void)sessionConfiguration:(CPSessionConfiguration *)sessionConfiguration ambientLightStatusChanged:(CPAmbientLightStatus)ambientLightStatus API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
+- (void)sessionConfiguration:(CPSessionConfiguration *)sessionConfiguration contentStyleChanged:(CPContentStyle)contentStyle API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @end
 

```