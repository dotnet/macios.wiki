#CoreAudioKit.framework

``` diff
diff -ruN /tmp/13627-3954/CoreAudioKit.framework/Headers/CAInterAppAudioSwitcherView.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CAInterAppAudioSwitcherView.h
--- /tmp/13627-3954/CoreAudioKit.framework/Headers/CAInterAppAudioSwitcherView.h	2019-07-29 14:46:28.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CAInterAppAudioSwitcherView.h	2019-07-25 17:47:34.000000000 -0400
@@ -14,7 +14,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_DEPRECATED("Inter-App Audio API is deprecated in favor of Audio Units", ios(8.0, 13.0)) API_UNAVAILABLE(uikitformac, macos, tvos, watchos)
+API_DEPRECATED("Inter-App Audio API is deprecated in favor of Audio Units", ios(8.0, 13.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos)
 @interface CAInterAppAudioSwitcherView : UIView
 @property (getter = isShowingAppNames) BOOL showingAppNames; // Defaults to NO
 
diff -ruN /tmp/13627-3954/CoreAudioKit.framework/Headers/CAInterAppAudioTransportView.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CAInterAppAudioTransportView.h
--- /tmp/13627-3954/CoreAudioKit.framework/Headers/CAInterAppAudioTransportView.h	2019-07-29 14:46:28.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CAInterAppAudioTransportView.h	2019-07-25 17:47:34.000000000 -0400
@@ -14,7 +14,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_DEPRECATED("Inter-App Audio API is deprecated in favor of Audio Units", ios(8.0, 13.0)) API_UNAVAILABLE(uikitformac, macos, tvos, watchos)
+API_DEPRECATED("Inter-App Audio API is deprecated in favor of Audio Units", ios(8.0, 13.0)) API_UNAVAILABLE(macCatalyst, macos, tvos, watchos)
 @interface CAInterAppAudioTransportView : UIView
 @property(getter=isEnabled)							BOOL enabled;
 

```