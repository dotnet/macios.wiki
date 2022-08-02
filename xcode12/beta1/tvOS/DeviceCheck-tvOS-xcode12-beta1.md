# DeviceCheck.framework
https://github.com/xamarin/xamarin-macios/pull/9145

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCAppAttestService.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCAppAttestService.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCAppAttestService.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCAppAttestService.h	2020-06-18 10:49:54.000000000 -0400
@@ -0,0 +1,69 @@
+//
+//  DCAppAttestService.h
+//  DeviceCheck
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+
+#import <DeviceCheck/DeviceCheck.h>
+
+#if TARGET_OS_IOS && !TARGET_OS_MACCATALYST
+
+NS_ASSUME_NONNULL_BEGIN
+
+DC_EXPORT
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
+@interface DCAppAttestService : NSObject
+
+/**
+ * The shared service instance
+ */
+@property (class, readonly) DCAppAttestService *sharedService;
+
+/**
+ * Check if this API is supported on the current device for this application instance
+ */
+@property (getter=isSupported, readonly) BOOL supported;
+
+/**
+ * Generate a new unattested key.  This call generates a new
+ * key every time.  the key identifier keyId is returned.
+ *
+ * @param completionHandler
+ *        The key identifier (KeyId) for the newly generated unattested key upon success, or an error
+ */
+- (void)generateKeyWithCompletionHandler:(void (^)(NSString * _Nullable keyId, NSError * _Nullable error))completionHandler;
+
+/**
+ * Attest the key by keyId.  The same key may be attested more than once, provided that the key has
+ * not been used for generating assertions.
+ *
+ * @param keyId
+ *        The key identifier to be attested
+ * @param clientDataHash
+ *        An arbitrary byte (up to 32 bytes) to be supplied by caller.  It will be used to compute a nonce to be embedded into the certificate that certifies the key.
+ * @param completionHandler
+ *        The completion callback, returning the attestationObject upon success, or an error
+ */
+- (void)attestKey:(NSString *)keyId clientDataHash:(NSData *)clientDataHash completionHandler:(void (^)(NSData * _Nullable attestationObject, NSError * _Nullable error))completionHandler;
+
+/**
+ * Attest the key by keyId.  The same key may be attested more than once, provided that the key has
+ * not been used for generating assertions.
+ *
+ * @param keyId
+ *        The key identifier to the key to generate assertions with
+ * @param clientDataHash
+ *        An arbitrary byte (up to 32 bytes) to be supplied by caller.  It will be used to compute a nonce to be embedded into the certificate that certifies the key.
+ * @param completionHandler
+ *        The completion callback, returning the assertionObject upon success, or an error
+ */
+- (void)generateAssertion:(NSString *)keyId clientDataHash:(NSData *)clientDataHash completionHandler:(void (^)(NSData * _Nullable assertionObject, NSError * _Nullable error))completionHandler;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
+#endif // TARGET_OS_IOS && !TARGET_OS_MACCATALYST
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCDevice.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCDevice.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCDevice.h	2020-03-06 13:47:44.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCDevice.h	2020-06-18 10:46:36.000000000 -0400
@@ -9,6 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+DC_EXPORT
 API_AVAILABLE(ios(11.0), macos(10.15), tvos(11.0)) API_UNAVAILABLE(watchos)
 @interface DCDevice : NSObject
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCError.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCError.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCError.h	2020-03-06 13:47:44.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DCError.h	2020-06-18 10:46:36.000000000 -0400
@@ -13,7 +13,10 @@
 
 typedef NS_ERROR_ENUM(DCErrorDomain, DCError) {
     DCErrorUnknownSystemFailure,
-    DCErrorFeatureUnsupported
+    DCErrorFeatureUnsupported,
+    DCErrorInvalidInput,
+    DCErrorInvalidKey,
+    DCErrorServerUnavailable,
 } API_AVAILABLE(ios(11.0), macos(10.15), tvos(11.0)) API_UNAVAILABLE(watchos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DeviceCheck.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DeviceCheck.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DeviceCheck.h	2020-03-06 13:47:44.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/DeviceCheck.framework/Headers/DeviceCheck.h	2020-06-18 10:46:36.000000000 -0400
@@ -5,6 +5,9 @@
 //  Copyright © 2017 Apple Inc. All rights reserved.
 //
 
+#define DC_EXPORT __attribute__((visibility("default")))
+
 #import <Foundation/Foundation.h>
 #import <DeviceCheck/DCDevice.h>
+#import <DeviceCheck/DCAppAttestService.h>
 #import <DeviceCheck/DCError.h>

```