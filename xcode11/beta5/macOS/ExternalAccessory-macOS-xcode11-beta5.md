# ExternalAccessory.framework
https://github.com/xamarin/xamarin-macios/pull/6746

``` diff
diff -ruN /tmp/16603-10181/ExternalAccessory.framework/Headers/EAAccessory.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExternalAccessory.framework/Headers/EAAccessory.h
--- /tmp/16603-10181/ExternalAccessory.framework/Headers/EAAccessory.h	2019-07-29 14:46:49.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExternalAccessory.framework/Headers/EAAccessory.h	2019-07-21 16:47:56.000000000 -0400
@@ -37,7 +37,7 @@
 @property(nonatomic, readonly) NSString *serialNumber __OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_3_0) __TVOS_AVAILABLE(10.0);
 @property(nonatomic, readonly) NSString *firmwareRevision __OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_3_0) __TVOS_AVAILABLE(10.0);
 @property(nonatomic, readonly) NSString *hardwareRevision __OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_3_0) __TVOS_AVAILABLE(10.0);
-@property(nonatomic, readonly) NSString *dockType __OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_9_0);
+@property(nonatomic, readonly) NSString *dockType API_DEPRECATED("Not supported", ios(9.3, 13.0), tvos(9.2, 13.0), macos(10.13, 10.14));
 
 // array of strings representing the protocols supported by the accessory
 @property(nonatomic, readonly) NSArray<NSString *> *protocolStrings __OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_3_0) __TVOS_AVAILABLE(10.0);

```