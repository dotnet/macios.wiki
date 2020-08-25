#StoreKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKOverlayConfiguration.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKOverlayConfiguration.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKOverlayConfiguration.h	2020-08-13 13:11:35.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/StoreKit.framework/Headers/SKOverlayConfiguration.h	2020-08-21 13:00:33.000000000 -0400
@@ -66,13 +66,13 @@
 SK_CLASS_FINAL
 API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, macCatalyst) __TVOS_PROHIBITED
 NS_SWIFT_NAME(SKOverlay.AppClipConfiguration)
-/// An overlay configuration that can be used to show an App clip's full app.
+/// An overlay configuration that can be used to show an app clip's full app.
 @interface SKOverlayAppClipConfiguration : SKOverlayConfiguration
 
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
 
-/// Creates a new app overlay configuration that will show an App clip's full app.
+/// Creates a new app overlay configuration that will show an app clip's full app.
 /// @param position the desired position of the overlay.
 - (instancetype)initWithPosition:(SKOverlayPosition)position NS_SWIFT_NAME(init(position:)) NS_DESIGNATED_INITIALIZER;
 

```