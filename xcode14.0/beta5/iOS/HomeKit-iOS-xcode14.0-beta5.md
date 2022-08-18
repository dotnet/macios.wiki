#HomeKit.framework
##mandel

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessorySetupRequest.h /Applications/Xcode_14.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessorySetupRequest.h
--- /Applications/Xcode_14.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessorySetupRequest.h	2022-07-25 15:37:30.000000000 -0400
+++ /Applications/Xcode_14.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessorySetupRequest.h	2022-08-05 16:56:28.000000000 -0400
@@ -11,7 +11,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 @class HMAccessorySetupPayload;
-@class CHIPSetupPayload;
+@class MTRSetupPayload;
 
 HM_EXTERN API_AVAILABLE(ios(15.4)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(macos, macCatalyst)
     @interface HMAccessorySetupRequest : NSObject<NSCopying>
@@ -28,7 +28,7 @@
  *  @note       When this is non-nil, the following entitlement is required:
  *                  com.apple.developer.matter.allow-setup-payload
  */
-@property (nullable, strong) CHIPSetupPayload *matterPayload;
+@property (nullable, strong) MTRSetupPayload *matterPayload;
 
 /*!
  *  @abstract   The -[HMHome uniqueIdentifier] that corresponds to the HMHome that the accessory should be

```
