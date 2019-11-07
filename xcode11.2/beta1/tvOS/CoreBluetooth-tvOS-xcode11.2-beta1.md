#CoreBluetooth.framework

##waleed

``` diff
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h	2019-08-13 03:24:07.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h	2019-09-27 13:36:26.000000000 -0400
@@ -73,7 +73,7 @@
  *				Updates are provided by required delegate method {@link managerDidUpdateState:}.
  *  @seealso	state
  */
-@property(nonatomic, assign, readonly) CBManagerAuthorization authorization NS_DEPRECATED(10_15, 10_16, 13_0, 14_0, "Use the CBManager class property instead");
+@property(nonatomic, assign, readonly) CBManagerAuthorization authorization API_DEPRECATED_WITH_REPLACEMENT("CBManager.authorization", ios(13.0,13.1));
 
 
 /*!
@@ -83,6 +83,6 @@
  *  			You can check this in your implementation of required delegate method {@link managerDidUpdateState:}. You can also use it to check authorization status before allocating CBManager.
  *  @seealso	state
  */
-@property(class, nonatomic, assign, readonly) CBManagerAuthorization authorization NS_AVAILABLE(10_15, 13_0);
+@property(class, nonatomic, assign, readonly) CBManagerAuthorization authorization API_AVAILABLE(macos(10.15), ios(13.1), watchos(6.0), tvos(13.0));
 
 @end

```
