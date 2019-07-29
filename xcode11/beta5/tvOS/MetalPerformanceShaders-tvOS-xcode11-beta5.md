#MetalPerformanceShaders.framework

``` diff
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.h	2019-07-25 17:55:27.000000000 -0400
@@ -30,7 +30,7 @@
  *  @return     YES             The device is supported.
  *              NO              The device is not supported
  */
-BOOL    MPSSupportsMTLDevice( __nullable id <MTLDevice> device )  MPS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0));
+BOOL    MPSSupportsMTLDevice( __nullable id <MTLDevice> device )  MPS_AVAILABLE_STARTING( macos(10.13), ios(9.0), macCatalyst(13.0), tvos(9.0));
 
     
 /*! @abstract Hint to MPS how much memory your application expects to need for the command buffer
@@ -114,13 +114,13 @@
 #endif
 {
     /*! Use default options */
-    MPSDeviceOptionsDefault         MPS_ENUM_AVAILABLE_STARTING( macos(10.14.4), ios(12.2), uikitformac(13.0), tvos(12.2)) MPS_SWIFT_NAME(Default) = 0UL,
+    MPSDeviceOptionsDefault         MPS_ENUM_AVAILABLE_STARTING( macos(10.14.4), ios(12.2), macCatalyst(13.0), tvos(12.2)) MPS_SWIFT_NAME(Default) = 0UL,
 
     /*! Prefer a low power device */
-    MPSDeviceOptionsLowPower        MPS_ENUM_AVAILABLE_STARTING( macos(10.14.4), ios(12.2), uikitformac(13.0), tvos(12.2)) = 1,
+    MPSDeviceOptionsLowPower        MPS_ENUM_AVAILABLE_STARTING( macos(10.14.4), ios(12.2), macCatalyst(13.0), tvos(12.2)) = 1,
 
     /*! Skip removable devices */
-    MPSDeviceOptionsSkipRemovable   MPS_ENUM_AVAILABLE_STARTING( macos(10.14.4), ios(12.2), uikitformac(13.0), tvos(12.2)) = 2,
+    MPSDeviceOptionsSkipRemovable   MPS_ENUM_AVAILABLE_STARTING( macos(10.14.4), ios(12.2), macCatalyst(13.0), tvos(12.2)) = 2,
 };
     
 /*! @abstract   Identify the preferred device for MPS computation
@@ -145,7 +145,7 @@
  *  @param      options Customimze the display selection
  *                      If a matching device can not be found, another device will be returned, if available.
  *  @return     A valid MTLDevice supported by MPS or nil if none are available. */
-__nullable id <MTLDevice> MPSGetPreferredDevice( MPSDeviceOptions options ) MPS_AVAILABLE_STARTING(macos(10.14.4), ios(12.2), uikitformac(13.0), tvos(12.2));
+__nullable id <MTLDevice> MPSGetPreferredDevice( MPSDeviceOptions options ) MPS_AVAILABLE_STARTING(macos(10.14.4), ios(12.2), macCatalyst(13.0), tvos(12.2));
 
     
 //

```