#CarPlay.framework

``` diff
diff -ruN /tmp/59035-583/CarPlay.framework/Headers/CPInterfaceController.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h
--- /tmp/59035-583/CarPlay.framework/Headers/CPInterfaceController.h	2019-06-17 14:06:55.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2019-06-14 04:57:19.000000000 -0400
@@ -28,7 +28,7 @@
 
 /**
  Set the preferred interface style to UIUserInterfaceStyleDark for all templates. Set this value to YES prior to setting a root template
- or pushing any templates for first appearance to have style UIUserInterfaceStyleDark.
+ or pushing any templates for first appearance to have style UIUserInterfaceStyleDark. The default value is NO which will allow templates to change between light and dark styles.
  */
 @property (nonatomic, assign) BOOL prefersDarkUserInterfaceStyle API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
 

```