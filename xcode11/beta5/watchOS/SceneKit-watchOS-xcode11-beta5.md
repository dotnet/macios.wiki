#SceneKit.framework
https://github.com/xamarin/xamarin-macios/pull/7140

``` diff
diff -ruN /tmp/24068-27779/SceneKit.framework/Headers/SCNLight.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNLight.h
--- /tmp/24068-27779/SceneKit.framework/Headers/SCNLight.h	2019-07-29 14:48:09.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNLight.h	2019-07-25 17:44:46.000000000 -0400
@@ -50,7 +50,6 @@
 } API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
 
 typedef NS_ENUM(NSInteger, SCNLightAreaType) {
-    SCNLightAreaTypeLine      = 0,
     SCNLightAreaTypeRectangle = 1,
     SCNLightAreaTypePolygon   = 4
 } API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
diff -ruN /tmp/24068-27779/SceneKit.framework/Headers/SCNSceneRenderer.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNSceneRenderer.h
--- /tmp/24068-27779/SceneKit.framework/Headers/SCNSceneRenderer.h	2019-07-29 14:48:09.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNSceneRenderer.h	2019-07-25 17:56:58.000000000 -0400
@@ -39,7 +39,7 @@
  */
 typedef NS_ENUM(NSUInteger, SCNRenderingAPI) {
     SCNRenderingAPIMetal,
-    SCNRenderingAPIOpenGLES2 API_UNAVAILABLE(uikitformac)
+    SCNRenderingAPIOpenGLES2 API_UNAVAILABLE(macCatalyst)
 } API_AVAILABLE(macos(10.11), ios(9.0));
 
 /*!
diff -ruN /tmp/24068-27779/SceneKit.framework/Headers/SCNShadable.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNShadable.h
--- /tmp/24068-27779/SceneKit.framework/Headers/SCNShadable.h	2019-07-29 14:48:09.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNShadable.h	2019-07-25 17:47:38.000000000 -0400
@@ -343,7 +343,7 @@
  @param program The queried program.
  @discussion This is deprecated. Use SCNProgram's opaque property instead.
  */
-- (BOOL)programIsOpaque:(SCNProgram *)program API_DEPRECATED("Use SCNProgram.opaque instead", macos(10.8, 10.10)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+- (BOOL)programIsOpaque:(SCNProgram *)program API_DEPRECATED("Use SCNProgram.opaque instead", macos(10.8, 10.10)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 @end
 
diff -ruN /tmp/24068-27779/SceneKit.framework/Headers/SceneKitDeprecated.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SceneKitDeprecated.h
--- /tmp/24068-27779/SceneKit.framework/Headers/SceneKitDeprecated.h	2019-07-29 14:48:09.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SceneKitDeprecated.h	2019-07-25 17:40:17.000000000 -0400
@@ -69,7 +69,7 @@
  @abstract Determines the receiver's border color (CGColorRef or UIColor). Animatable.
  @discussion The border color is ignored on iOS and is always considered as clear color (0,0,0,0) when the texture has an alpha channel and opaque back (0,0,0,1) otherwise.
  */
-@property(nonatomic, retain, nullable) id borderColor API_DEPRECATED("Deprecated", macos(10.8, 10.12), ios(8.0, 10.0)) API_UNAVAILABLE(watchos, tvos, uikitformac);
+@property(nonatomic, retain, nullable) id borderColor API_DEPRECATED("Deprecated", macos(10.8, 10.12), ios(8.0, 10.0)) API_UNAVAILABLE(watchos, tvos, macCatalyst);
 
 @end
 

```