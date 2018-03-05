#Metal.framework

``` diff
diff -ruN /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2018-02-09 20:05:38.000000000 -0500
+++ /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2018-02-26 01:28:36.000000000 -0500
@@ -77,9 +77,8 @@
 MTL_EXTERN MTLDeviceNotificationName const MTLDeviceRemovalRequestedNotification NS_AVAILABLE_MAC(10_13);
 
 /*!
- @brief This notification is posted once the device has been removed.  Applications must expect that any attempt to use
- the device at this point will fail.  This includes creating new device specific objects of any kind.   Also, this notification
- may be posted without a prior MTLDeviceRemovalRequestedNotification notification in the case of unexpected removal.
+ @brief This notification is posted if the device is removed while there are still outstanding references to it, due to either a surprise
+  or forced disconnect by the user.  Applications must expect that any attempt to use the device after this point will fail.
 */
 MTL_EXTERN MTLDeviceNotificationName const MTLDeviceWasRemovedNotification NS_AVAILABLE_MAC(10_13);
 
diff -ruN /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h
--- /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h	2018-02-10 21:06:48.000000000 -0500
+++ /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h	2018-02-26 01:28:37.000000000 -0500
@@ -142,10 +142,6 @@
 #define MTLResourceHazardTrackingModeShift      8
 #define MTLResourceHazardTrackingModeMask       (0x1UL << MTLResourceHazardTrackingModeShift)
 
-#define MTLResourceReservedPrivateBitsShift     16
-#define MTLResourceReservedPrivateBit1         (0x1UL << MTLResourceReservedPrivateBitsShift)
-#define MTLResourceReservedPrivateBitsMask     (0xfUL << MTLResourceReservedPrivateBitsShift)
-
 typedef NS_OPTIONS(NSUInteger, MTLResourceOptions)
 {
     MTLResourceCPUCacheModeDefaultCache  = MTLCPUCacheModeDefaultCache  << MTLResourceCPUCacheModeShift,

```