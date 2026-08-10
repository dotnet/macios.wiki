#Messages.framework

``` diff
diff -ruN /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/Messages.framework/Headers/MSUPIRequest.h /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/Messages.framework/Headers/MSUPIRequest.h
--- /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/Messages.framework/Headers/MSUPIRequest.h	2026-07-16 05:13:41
+++ /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/Messages.framework/Headers/MSUPIRequest.h	2026-08-06 04:24:41
@@ -15,7 +15,7 @@
  @abstract      Request for UPI (Unified Payments Interface) device validation.
  @discussion    In order to use this API, you must use the managed entitlement `com.apple.developer.upi-device-validation`. This API is only functional on devices with SMS capability, and only compatible with non-iMessagable recipients.
  */
-API_AVAILABLE(ios(27.0), macCatalyst(27.0), visionos(27.0)) API_UNAVAILABLE(macos, watchos, tvos);
+API_AVAILABLE(ios(27.0), macCatalyst(27.0), visionos(27.0)) API_UNAVAILABLE(macos, watchos, tvos)
 MESSAGES_EXTERN
 @interface MSUPIRequest : NSObject
 

```