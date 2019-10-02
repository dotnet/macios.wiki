#CoreBluetooth.framework

## pramit

``` diff
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h	2019-09-03 21:28:26.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h	2019-09-19 11:07:20.000000000 -0400
@@ -73,6 +73,16 @@
  *				Updates are provided by required delegate method {@link managerDidUpdateState:}.
  *  @seealso	state
  */
-@property(nonatomic, assign, readonly) CBManagerAuthorization authorization;
+@property(nonatomic, assign, readonly) CBManagerAuthorization authorization NS_DEPRECATED(10_15, 10_16, 13_0, 14_0, "Use the CBManager class property instead");
+
+
+/*!
+ *  @property authorization
+ *
+ *  @discussion The current authorization of the manager, initially set to <code>CBManagerAuthorizationNotDetermined</code>.
+ *  			You can check this in your implementation of required delegate method {@link managerDidUpdateState:}. You can also use it to check authorization status before allocating CBManager.
+ *  @seealso	state
+ */
+@property(class, nonatomic, assign, readonly) CBManagerAuthorization authorization NS_AVAILABLE(10_15, 13_0);
 
 @end

```
