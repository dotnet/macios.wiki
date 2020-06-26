# AppClip.framework
https://github.com/xamarin/xamarin-macios/pull/8964

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppClip.framework/Headers/APActivationPayload.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppClip.framework/Headers/APActivationPayload.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppClip.framework/Headers/APActivationPayload.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppClip.framework/Headers/APActivationPayload.h	2020-06-18 10:43:38.000000000 -0400
@@ -0,0 +1,45 @@
+// Copyright © 2020 Apple Inc. All rights reserved.
+
+#import <AppClip/APBase.h>
+#import <Foundation/Foundation.h>
+
+@class CLRegion;
+
+NS_ASSUME_NONNULL_BEGIN
+
+AP_EXTERN API_AVAILABLE(ios(14.0))
+NSErrorDomain const APActivationPayloadErrorDomain;
+
+/*! @enum APActivationPayloadErrorCode
+ @abstract Error code of the NSError object passed in completionHandler for location confirmation.
+ @constant APActivationPayloadErrorCodeDisallowed The location confirmation request is disalllowed by user or system; or the code is not acquired by QR/NFC scanning.
+ @constant APActivationPayloadErrorCodeDoesNotMatch The payload passed in by the application doesn't match the payload it was launched with.
+ */
+typedef NS_ERROR_ENUM(APActivationPayloadErrorDomain, APActivationPayloadErrorCode) {
+    APActivationPayloadErrorCodeDisallowed = 1,
+    APActivationPayloadErrorCodeDoesNotMatch = 2,
+} API_AVAILABLE(ios(14.0));
+
+/*!
+@class APActivationPayload
+ An APActivationPayload object is an object passed to application within NSUserActity when it is launched by a physical code scan. Upon receiving
+ the payload, application can inspect its content. Application can also check whether the payload was acquired at an expected location.
+*/
+AP_EXTERN API_AVAILABLE(ios(14.0))
+@interface APActivationPayload : NSObject <NSSecureCoding, NSCopying>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@property (nonatomic, strong, readonly, nullable) NSURL *URL;
+
+/*! @abstract checks if the payload was acquired at an expected region.
+ @param region the region this paylaod is expected to be acquired.
+ @param completionHandler the completion handler which is called when the system confirms weather the payload was acquired in expected region.
+ @discussion For the system to accept this request, application needs to specify sub-key NSAppClipRequestLocationConfirmation to true in NSAppClip section in Info.plist.
+*/
+- (void)confirmAcquiredInRegion:(CLRegion *)region completionHandler:(void (^)(BOOL inRegion, NSError *_Nullable error))completionHandler;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppClip.framework/Headers/APBase.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppClip.framework/Headers/APBase.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppClip.framework/Headers/APBase.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppClip.framework/Headers/APBase.h	2020-06-18 10:43:38.000000000 -0400
@@ -0,0 +1,7 @@
+// Copyright © 2020 Apple Inc. All rights reserved.
+
+#ifdef __cplusplus
+#define AP_EXTERN extern "C" __attribute__((visibility ("default")))
+#else
+#define AP_EXTERN extern __attribute__((visibility ("default")))
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppClip.framework/Headers/AppClip.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppClip.framework/Headers/AppClip.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppClip.framework/Headers/AppClip.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppClip.framework/Headers/AppClip.h	2020-06-18 10:43:38.000000000 -0400
@@ -0,0 +1,5 @@
+// Copyright © 2020 Apple Inc. All rights reserved.
+
+#import <AppClip/APBase.h>
+#import <AppClip/APActivationPayload.h>
+#import <AppClip/NSUserActivity+AppClip.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppClip.framework/Headers/NSUserActivity+AppClip.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppClip.framework/Headers/NSUserActivity+AppClip.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppClip.framework/Headers/NSUserActivity+AppClip.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AppClip.framework/Headers/NSUserActivity+AppClip.h	2020-06-18 10:43:38.000000000 -0400
@@ -0,0 +1,25 @@
+// Copyright © 2020 Apple Inc. All rights reserved.
+
+#import <Foundation/Foundation.h>
+
+@class APActivationPayload;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+* @category    NSUserActivity
+*
+* @discussion  App Clip category for NSUserActivity.
+*/
+@interface NSUserActivity (AppClip)
+
+/*!
+*  @property appClipActivationPayload
+*
+*  @discussion The activation payload object that triggers the app clip launch.
+*/
+@property (nonatomic, strong, readonly, nullable) APActivationPayload *appClipActivationPayload API_AVAILABLE(ios(14.0));
+
+@end
+
+NS_ASSUME_NONNULL_END

```