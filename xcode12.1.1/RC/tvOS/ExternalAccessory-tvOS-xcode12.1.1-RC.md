#ExternalAccessory.framework

``` diff
diff -ruN /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExternalAccessory.framework/Headers/EAAccessoryManager.h /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExternalAccessory.framework/Headers/EAAccessoryManager.h
--- /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExternalAccessory.framework/Headers/EAAccessoryManager.h	2020-09-29 16:17:55.000000000 -0400
+++ /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ExternalAccessory.framework/Headers/EAAccessoryManager.h	2020-10-13 05:29:37.000000000 -0400
@@ -37,7 +37,7 @@
 
 + (EAAccessoryManager *)sharedAccessoryManager __OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_3_0) __TVOS_AVAILABLE(10.0);
 
-- (void)showBluetoothAccessoryPickerWithNameFilter:(nullable NSPredicate *)predicate completion:(nullable EABluetoothAccessoryPickerCompletion)completion API_AVAILABLE(ios(6)) API_UNAVAILABLE(macCatalyst, macos);
+- (void)showBluetoothAccessoryPickerWithNameFilter:(nullable NSPredicate *)predicate completion:(nullable EABluetoothAccessoryPickerCompletion)completion API_AVAILABLE(ios(6), macCatalyst(14)) API_UNAVAILABLE(macos);
 
 - (void)registerForLocalNotifications __OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_3_0) __TVOS_AVAILABLE(10.0);
 - (void)unregisterForLocalNotifications __OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_3_0) __TVOS_AVAILABLE(10.0);

```