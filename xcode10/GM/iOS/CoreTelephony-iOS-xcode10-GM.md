#CoreTelephony.framework
https://github.com/xamarin/xamarin-macios/pull/4803

``` diff
diff -ruN /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCellularPlanProvisioning.h /Applications/Xcode10GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCellularPlanProvisioning.h
--- /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCellularPlanProvisioning.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCellularPlanProvisioning.h	2018-08-29 07:50:58.000000000 -0400
@@ -0,0 +1,22 @@
+//
+//  CTCellularPlanProvisioning.h
+//  CoreTelephony
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+
+#import <Foundation/Foundation.h>
+#import <CoreTelephony/CoreTelephonyDefines.h>
+#import <CoreTelephony/CTCellularPlanProvisioningRequest.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+CORETELEPHONY_CLASS_AVAILABLE(12_0)
+@interface CTCellularPlanProvisioning : NSObject
+
+- (BOOL)supportsCellularPlan   __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_12_0);
+
+- (void)addPlanWith:(CTCellularPlanProvisioningRequest *)request completionHandler:(void (^)(CTCellularPlanProvisioningAddPlanResult result))completionHandler   __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_12_0);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCellularPlanProvisioningRequest.h /Applications/Xcode10GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCellularPlanProvisioningRequest.h
--- /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCellularPlanProvisioningRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCellularPlanProvisioningRequest.h	2018-08-29 07:50:58.000000000 -0400
@@ -0,0 +1,28 @@
+//
+//  CTCellularPlanProvisioningRequest.h
+//  CFTelephony
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreTelephony/CoreTelephonyDefines.h>
+
+typedef NS_ENUM(NSUInteger, CTCellularPlanProvisioningAddPlanResult) {
+	CTCellularPlanProvisioningAddPlanResultUnknown,
+	CTCellularPlanProvisioningAddPlanResultFail,
+	CTCellularPlanProvisioningAddPlanResultSuccess
+};
+
+CORETELEPHONY_EXTERN_CLASS
+@interface CTCellularPlanProvisioningRequest : NSObject<NSSecureCoding>
+
+@property (nonatomic, strong, nonnull)  NSString *address;
+@property (nonatomic, strong, nullable) NSString *matchingID;
+@property (nonatomic, strong, nullable) NSString *OID;
+@property (nonatomic, strong, nullable) NSString *confirmationCode;
+@property (nonatomic, strong, nullable) NSString *ICCID;
+@property (nonatomic, strong, nullable) NSString *EID;
+
+@end
+
diff -ruN /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h /Applications/Xcode10GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h
--- /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h	2018-08-10 15:06:38.000000000 -0400
+++ /Applications/Xcode10GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h	2018-08-17 19:09:56.000000000 -0400
@@ -13,12 +13,24 @@
 
 
 /*
+ * CTServiceRadioAccessTechnologyDataTechnologyDidChangeNotification
+ *
+ * Description:
+ *     A NSNotification broadcast when radio access technology changes for one of the services.  Only an object is sent with
+ *     this notfication.  The object is an NSString that represents the service identifier of the service whose radio access
+ *     technology has changed.  This NSString should be used as the key in serviceCurrentRadioAccessTechnology to get the
+ *     value of the new radio access technology for the service.
+ */
+CORETELEPHONY_EXTERN NSString * const CTServiceRadioAccessTechnologyDidChangeNotification API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos);
+
+/*
  * CTRadioAccessTechnologyDataTechnologyDidChangeNotification
  *
  * Description:
  *     A NSNotification broadcast when radio access technology changes
  */
-CORETELEPHONY_EXTERN NSString * const CTRadioAccessTechnologyDidChangeNotification __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_7_0);
+CORETELEPHONY_EXTERN NSString * const CTRadioAccessTechnologyDidChangeNotification __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_NA, __MAC_NA,
+    __IPHONE_7_0, __IPHONE_12_0, "Replaced by CTServiceRadioAccessTechnologyDidChangeNotification");
 
 
 /*
@@ -49,33 +61,67 @@
 
 
 /*
+ * serviceSubscriberCellularProviders
+ *
+ * Discussion:
+ *   A dictionary containing CTCarrier objects for each service that contains information about the subscriber's
+ *   home cellular service provider.  The key to the dictionary is an NSString representing the service.
+ */
+@property(readonly, retain, nullable) NSDictionary<NSString *, CTCarrier *> *serviceSubscriberCellularProviders API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos);
+
+/*
  * subscriberCellularProvider
  *
  * Discussion:
  *   A CTCarrier object that contains information about the subscriber's
- *   home cellular service provider.
+ *   home cellular service provider for the service.
  */
-@property(readonly, retain, nullable) CTCarrier *subscriberCellularProvider __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_4_0);
+@property(readonly, retain, nullable) CTCarrier *subscriberCellularProvider __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_NA, __MAC_NA, __IPHONE_4_0, __IPHONE_12_0,
+	"Replaced by serviceSubscriberCellularProviders");
 
 /*
- * subscriberCellularProviderDidUpdateNotifier
+ * serviceSubscriberCellularProvidersDidUpdateNotifier
  *
  * Discussion:
  *   A block that will be dispatched on the default priority global dispatch
- *   queue when the subscriber's cellular provider information updates. Set
- *   this property to a block that is defined in your application to
- *   receive the newly updated information.
+ *   queue when the subscriber's cellular provider information updates for any service. Set
+ *   this property to a block that is defined in your application to receive the newly
+ *   updated information.  The NSString will contain the service identifier of the service
+ *   whose information has changed.  This can be used as the key into serviceSubscriberCellularProvider
+ *   to obtain the new information.
+ */
+@property(nonatomic, copy, nullable) void (^serviceSubscriberCellularProvidersDidUpdateNotifier)(NSString*) API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos);
+
+/*
+ * subscriberCellularProviderDidUpdateNotifier
+ *
+ * Discussion:
+ *   A block that will be dispatched on the default priority global dispatch queue when
+ *   the subscriber's cellular provider information updates for the service. Set this
+ *   property to a block that is defined in your application to receive the newly
+ *   updated information.
+ */
+@property(nonatomic, copy, nullable) void (^subscriberCellularProviderDidUpdateNotifier)(CTCarrier*) __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_NA, __MAC_NA, __IPHONE_4_0, __IPHONE_12_0,
+	"Replaced by serviceSubscriberCellularProvidersDidUpdateNotifier");
+
+/*
+ * serviceCurrentRadioAccessTechnology
+ *
+ * Discussion:
+ *   A dictionary containing the current radio access technology each service is registered. The key to the dictionary
+ *   is an NSString representing the service.  An entry may be nil if the service is not registered on any network.
  */
-@property(nonatomic, copy, nullable) void (^subscriberCellularProviderDidUpdateNotifier)(CTCarrier*) __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_4_0);
+@property (nonatomic, readonly, retain, nullable) NSDictionary<NSString *, NSString *> * serviceCurrentRadioAccessTechnology API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macos, tvos);
 
 /*
  * currentRadioAccessTechnology
  *
  * Discussion:
- *   The current radio access technology the device is registered with. May be NULL
- *   if device is not registered on any network.
+ *   The current radio access technology for each service of the device is registered with. May be nil
+ *   if the device is not registered on any network.
  */
-@property (nonatomic, readonly, retain, nullable) NSString* currentRadioAccessTechnology __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_7_0);
+@property (nonatomic, readonly, retain, nullable) NSString* currentRadioAccessTechnology __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_NA, __MAC_NA, __IPHONE_7_0, __IPHONE_12_0,
+	"Replaced by serviceCurrentRadioAccessTechnology");
 
 
 @end

```