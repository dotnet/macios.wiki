#CoreBluetooth.framework

##waleed

``` diff
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h	2019-09-11 21:45:38.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h	2019-09-26 05:50:15.000000000 -0400
@@ -73,6 +73,16 @@
  *				Updates are provided by required delegate method {@link managerDidUpdateState:}.
  *  @seealso	state
  */
-@property(nonatomic, assign, readonly) CBManagerAuthorization authorization;
+@property(nonatomic, assign, readonly) CBManagerAuthorization authorization API_DEPRECATED_WITH_REPLACEMENT("CBManager.authorization", ios(13.0,13.1));
+
+
+/*!
+ *  @property authorization
+ *
+ *  @discussion The current authorization of the manager, initially set to <code>CBManagerAuthorizationNotDetermined</code>.
+ *  			You can check this in your implementation of required delegate method {@link managerDidUpdateState:}. You can also use it to check authorization status before allocating CBManager.
+ *  @seealso	state
+ */
+@property(class, nonatomic, assign, readonly) CBManagerAuthorization authorization API_AVAILABLE(macos(10.15), ios(13.1), watchos(6.0), tvos(13.0));
 
 @end

```
