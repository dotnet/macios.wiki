#CarPlay.framework

``` diff
diff -ruN /Applications/Xcode_26.2.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h /Applications/Xcode_26.2.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h
--- /Applications/Xcode_26.2.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h	2025-10-25 01:55:43
+++ /Applications/Xcode_26.2.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h	2025-11-12 03:57:07
@@ -13,7 +13,6 @@
 typedef NS_OPTIONS(NSUInteger, CPLimitableUserInterface) {
     CPLimitableUserInterfaceKeyboard        = 1 << 0,
     CPLimitableUserInterfaceLists           = 1 << 1,
-    CPLimitableUserInterfaceLongUserAlert       = 1 << 2,
 } API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 typedef NS_OPTIONS(NSUInteger, CPContentStyle) {

```