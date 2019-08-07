#HomeKit.framework
https://github.com/xamarin/xamarin-macios/pull/6710

``` diff
diff -ruN /tmp/59035-583/HomeKit.framework/Headers/HMAccessorySetupPayload.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessorySetupPayload.h
--- /tmp/59035-583/HomeKit.framework/Headers/HMAccessorySetupPayload.h	2019-06-17 14:06:52.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessorySetupPayload.h	2019-06-14 04:57:32.000000000 -0400
@@ -8,10 +8,33 @@
 #import <Foundation/Foundation.h>
 #import <HomeKit/HMDefines.h>
 
-HM_EXTERN API_AVAILABLE(ios(11.3)) API_UNAVAILABLE(macos, watchos, tvos) 
+NS_ASSUME_NONNULL_BEGIN
+
+HM_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface HMAccessoryOwnershipToken : NSObject
+
+- (nullable instancetype)init NS_UNAVAILABLE;
++ (nullable instancetype)new NS_UNAVAILABLE;
+
+/*!
+ * @brief Creates a new accessory ownership token to add an accessory to the home.
+ *
+ * @param data Data to be sent to prove ownership of this accessory.
+ *
+ * @discussion This initializer may return nil if the data provided is not a valid ownership token
+ *             (e.g. if it's too short or determined to be insufficient for some other reason).
+ *
+ * @return Returns an ownership token object.
+ */
+- (nullable instancetype)initWithData:(NSData *)data;
+
+@end
+
+HM_EXTERN API_AVAILABLE(ios(11.3)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface HMAccessorySetupPayload : NSObject
 
 - (nullable instancetype)init NS_UNAVAILABLE;
++ (nullable instancetype)new NS_UNAVAILABLE;
 
 /*!
  * @brief Creates a new accessory setup payload to add an accessory to the home.
@@ -22,4 +45,17 @@
  */
 - (nullable instancetype)initWithURL:(nullable NSURL *)setupPayloadURL;
 
+/*!
+ * @brief Creates a new accessory setup payload to add an accessory to the home.
+ *
+ * @param setupPayloadURL The HomeKit setup payload URL for the accessory being added to the home.`
+ *
+ * @param ownershipToken The token proving ownership of the accessory being added to the home.
+ *
+ * @return Returns an accessory setup payload object if successful or nil on error.
+ */
+- (nullable instancetype)initWithURL:(NSURL *)setupPayloadURL ownershipToken:(nullable HMAccessoryOwnershipToken *)ownershipToken API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos) NS_DESIGNATED_INITIALIZER;
+
 @end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/59035-583/HomeKit.framework/Headers/HMActionSet.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMActionSet.h
--- /tmp/59035-583/HomeKit.framework/Headers/HMActionSet.h	2019-06-17 14:06:52.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMActionSet.h	2019-06-13 23:51:14.000000000 -0400
@@ -118,11 +118,6 @@
 HM_EXTERN HMActionSetType const HMActionSetTypeUserDefined API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Type for action sets that are part of a Shortcut.
- */
-HM_EXTERN HMActionSetType const HMActionSetTypeShortcutsComponent API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);
-
-/*!
  * @brief Type for trigger-owned action sets.
  *
  * @discussion An action set of this type is owned by a trigger and is not listed
@@ -131,6 +126,4 @@
  */
 HM_EXTERN HMActionSetType const HMActionSetTypeTriggerOwned API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
 
-HM_EXTERN HMActionSetType const HMActionSetTypeShortcutsOwned API_DEPRECATED_WITH_REPLACEMENT("HMActionSetTypeTriggerOwned", macos(10.15, 10.15), ios(13.0, 13.0), watchos(6.0, 6.0), tvos(13.0, 13.0));
-
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/59035-583/HomeKit.framework/Headers/HMAddAccessoryRequest.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAddAccessoryRequest.h
--- /tmp/59035-583/HomeKit.framework/Headers/HMAddAccessoryRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAddAccessoryRequest.h	2019-06-14 04:57:32.000000000 -0400
@@ -0,0 +1,67 @@
+//
+//  HMAddAccessoryRequest.h
+//  HomeKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class HMAccessory;
+@class HMAccessoryOwnershipToken;
+@class HMAccessorySetupPayload;
+@class HMHome;
+
+HM_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface HMAddAccessoryRequest : NSObject
+
+/*!
+ * @brief Home that the accessory is to be added to.
+ */
+@property (nonatomic, readonly, strong) HMHome *home;
+
+/*!
+ * @brief Name of the accessory to be added.
+ */
+@property (nonatomic, readonly) NSString *accessoryName;
+
+/*!
+ * @brief Indication if the setup URL needs to be updated in this payload. If this is YES, you must use payloadWithURL:ownershipToken: to create your HMAccessorySetupPayload.
+ */
+@property (nonatomic, assign, readonly) BOOL requiresSetupPayloadURL;
+
+/*!
+ * @brief Indication if the ownership token needs to be updated in this payload. If this is YES, you may either use payloadWithOwnershipToken: or payloadWithURL:ownershipToken:.
+ */
+@property (nonatomic, assign, readonly) BOOL requiresOwnershipToken;
+
+/*!
+ * @brief Creates an accessory setup payload with ownership token
+ *
+ * @param ownershipToken The token proving ownership of the accessory being added to the home.
+ *
+ * @return Returns an accessory setup payload object if successful or nil on error.
+ *
+ * @discussion This method may fail if this request requires a setup payload URL.
+ */
+- (nullable HMAccessorySetupPayload *)payloadWithOwnershipToken:(HMAccessoryOwnershipToken *)ownershipToken NS_SWIFT_NAME(makePayload(ownershipToken:));
+
+/*!
+ * @brief Creates an accessory setup payload with URL and ownership token
+ *
+ * @param setupPayloadURL The HomeKit setup payload for the accessory being added to the home.
+ *
+ * @param ownershipToken The token proving ownership of the accessory being added to the home.
+ *
+ * @return Returns an accessory setup payload object if successful or nil on error.
+ *
+ * @discussion This method may fail if the setup payload URL is not a valid payload URL.
+ */
+- (nullable HMAccessorySetupPayload *)payloadWithURL:(NSURL *)setupPayloadURL ownershipToken:(HMAccessoryOwnershipToken *)ownershipToken NS_SWIFT_NAME(makePayload(url:ownershipToken:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/59035-583/HomeKit.framework/Headers/HMHomeManager.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeManager.h
--- /tmp/59035-583/HomeKit.framework/Headers/HMHomeManager.h	2019-06-17 14:06:52.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeManager.h	2019-06-14 04:56:00.000000000 -0400
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class HMUserActivityInformation;
+@class HMAddAccessoryRequest;
 @class HMHome;
 
 @protocol HMHomeManagerDelegate;
@@ -122,6 +122,16 @@
  */
 - (void)homeManager:(HMHomeManager *)manager didRemoveHome:(HMHome *)home;
 
+/*!
+ * @brief Informs the delegate an accessory needs to be added to the home by using one of the
+ *        HMAccessorySetupPayload factory methods on the request parameter.
+ *
+ * @param manager Sender of this message.
+ *
+ * @param request Information for the add accessory request.
+ */
+- (void)homeManager:(HMHomeManager *)manager didReceiveAddAccessoryRequest:(HMAddAccessoryRequest *)request API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos) NS_SWIFT_NAME(homeManager(_:didReceiveAddAccessoryRequest:));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/59035-583/HomeKit.framework/Headers/HomeKit.apinotes /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.apinotes
--- /tmp/59035-583/HomeKit.framework/Headers/HomeKit.apinotes	2019-05-29 19:02:26.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.apinotes	2019-06-10 01:01:25.000000000 -0400
@@ -62,6 +62,19 @@
   - Selector: 'initWithName:fireDate:timeZone:recurrences:'
     SwiftName: 'init(name:fireDate:timeZone:recurrences:)'
     MethodKind: Instance
+- Name: HMHomeManagerDelegate
+  Methods:
+  - Selector: 'homeManager:didReceiveAddAccessoryRequest:'
+    SwiftName: 'homeManager(_:didReceiveAddAccessoryRequest:)'
+    MethodKind: Instance
+- Name: HMAddAccessoryRequest
+  Methods:
+  - Selector: 'makePayloadWithOwnershipToken:'
+    SwiftName: 'makePayload(ownershipToken:)'
+    MethodKind: Instance
+  - Selector: 'makePayloadWithURL:ownershipToken:'
+    SwiftName: 'makePayload(url:ownershipToken:)'
+    MethodKind: Instance
 Tags:
 - Name: HMErrorCode
   NSErrorDomain: HMErrorDomain
diff -ruN /tmp/59035-583/HomeKit.framework/Headers/HomeKit.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.h
--- /tmp/59035-583/HomeKit.framework/Headers/HomeKit.h	2019-06-17 14:06:52.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.h	2019-06-14 04:57:32.000000000 -0400
@@ -44,6 +44,7 @@
 #import <HomeKit/HMSignificantEvents.h>
 #import <HomeKit/HMPresenceEventDefines.h>
 #import <HomeKit/HMAccessorySetupPayload.h>
+#import <HomeKit/HMAddAccessoryRequest.h>
 
 #import <HomeKit/HMCameraView.h>
 

```