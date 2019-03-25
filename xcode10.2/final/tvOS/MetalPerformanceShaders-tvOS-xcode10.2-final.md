#MetalPerformanceShaders.framework

``` diff
diff -ruN /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.h /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.h
--- /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.h	2019-02-28 08:35:17.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.h	2019-03-06 23:43:58.000000000 -0500
@@ -106,42 +106,6 @@
 void    MPSSetHeapCacheDuration( __nonnull id <MTLCommandBuffer> cmdBuf,
                                  double seconds );
 
-#if defined(DOXYGEN)
-    typedef enum MPSDeviceOptions
-#else
-    typedef NS_OPTIONS( NSUInteger, MPSDeviceOptions )
-#endif
-{
-    /*! Use default options */
-    MPSDeviceOptionsDefault         MPS_ENUM_AVAILABLE_STARTING( macos(10.14.4), ios(12.2), tvos(12.2)) MPS_SWIFT_NAME(Default) = 0UL,
-
-    /*! Prefer a low power device */
-    MPSDeviceOptionsLowPower        MPS_ENUM_AVAILABLE_STARTING( macos(10.14.4), ios(12.2), tvos(12.2)) = 1,
-
-    /*! Skip removable devices */
-    MPSDeviceOptionsSkipRemovable   MPS_ENUM_AVAILABLE_STARTING( macos(10.14.4), ios(12.2), tvos(12.2)) = 2,
-};
-    
-/*! @abstract   Identify the preferred device for MPS computation
- *  @discussion This method identifies a suitable device for MPS operation. By
- *              default, it prefers a headless high performance GPU. Your application
- *              may use the options parameter to adjust this behavior.  If your application
- *              needs a particular device, for example one attached to the display on
- *              which a view resides, then please see:
- *
- *                  https://developer.apple.com/documentation/metal/choosing_gpus_on_mac/device_selection_and_fallback_for_graphics_rendering
- *
- *              ...for preferred methods to get that device.
- *
- *              The choice made by MPSGetPreferredDevice can be overridden by setting the
- *              MPS_PREFERED_DEVICE environment variable to the index of the device. Use -1 to cause a
- *              list of devices to be printed to stderr.
- *
- *  @param      options Customimze the display selection
- *                      If a matching device can not be found, another device will be returned, if available.
- *  @return     A valid MTLDevice supported by MPS or nil if none are available. */
-__nullable id <MTLDevice> MPSGetPreferredDevice( MPSDeviceOptions options ) MPS_AVAILABLE_STARTING(macos(10.14.4), ios(12.2), tvos(12.2));
-
     
 //
 //  These headers contain doxygen formatted documentation. They are human readable as is,

```