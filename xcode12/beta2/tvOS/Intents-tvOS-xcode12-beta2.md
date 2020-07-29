#Intents.framework
https://github.com/xamarin/xamarin-macios/pull/9220

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordFilter.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordFilter.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordFilter.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordFilter.h	2020-07-01 15:08:21.000000000 -0400
@@ -0,0 +1,35 @@
+//
+//  INCallRecordFilter.h
+//  Intents
+//
+//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <Intents/INCallCapability.h>
+#import <Intents/INCallRecordTypeOptions.h>
+
+@class INPerson;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.0), watchos(7.0))
+API_UNAVAILABLE(macos, tvos)
+@interface INCallRecordFilter : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+- (instancetype)initWithParticipants:(nullable NSArray<INPerson *> *)participants
+                           callTypes:(INCallRecordTypeOptions)callTypes
+                      callCapability:(INCallCapability)callCapability NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *participants;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallRecordTypeOptions callTypes;
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallCapability callCapability;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordResolutionResult.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordResolutionResult.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecordResolutionResult.h	2020-07-01 15:08:25.000000000 -0400
@@ -0,0 +1,30 @@
+//
+//  INCallRecordResolutionResult.h
+//  Intents
+//
+//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INIntentResolutionResult.h>
+
+@class INCallRecord;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0), watchos(4.0))
+API_UNAVAILABLE(macos, tvos)
+@interface INCallRecordResolutionResult : INIntentResolutionResult
+
+// This resolution result is for when the app extension wants to tell Siri to proceed, with a given INCallRecord. The resolvedCallRecord can be different than the original INCallRecord. This allows app extensions to apply business logic constraints.
+// Use +notRequired to continue with a 'nil' value.
++ (instancetype)successWithResolvedCallRecord:(INCallRecord *)resolvedCallRecord NS_SWIFT_NAME(success(with:));
+
+// This resolution result is to ask Siri to disambiguate between the provided INCallRecord.
++ (instancetype)disambiguationWithCallRecordsToDisambiguate:(NSArray<INCallRecord *> *)callRecordsToDisambiguate NS_SWIFT_NAME(disambiguation(with:));
+
+// This resolution result is to ask Siri to confirm if this is the callRecord with which the user wants to continue.
++ (instancetype)confirmationRequiredWithCallRecordToConfirm:(nullable INCallRecord *)callRecordToConfirm NS_SWIFT_NAME(confirmationRequired(with:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCar.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCar.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCar.h	2020-06-18 10:46:43.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCar.h	2020-07-01 15:08:23.000000000 -0400
@@ -45,9 +45,9 @@
 
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INChargingConnectorTypeOptions supportedChargingConnectors;
 
-- (void)setMaximumPower:(NSMeasurement<NSUnitEnergy *> *)power forChargingConnectorType:(INChargingConnectorTypeOptions)chargingConnectorType;
+- (void)setMaximumPower:(NSMeasurement<NSUnitPower *> *)power forChargingConnectorType:(INChargingConnectorTypeOptions)chargingConnectorType;
 
-- (nullable NSMeasurement<NSUnitEnergy *> *)maximumPowerForChargingConnectorType:(INChargingConnectorTypeOptions)chargingConnectorType;
+- (nullable NSMeasurement<NSUnitPower *> *)maximumPowerForChargingConnectorType:(INChargingConnectorTypeOptions)chargingConnectorType;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallCallRecordToCallBackResolutionResult.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallCallRecordToCallBackResolutionResult.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallCallRecordToCallBackResolutionResult.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallCallRecordToCallBackResolutionResult.h	2020-07-01 15:08:21.000000000 -0400
@@ -0,0 +1,26 @@
+//
+//  INStartCallCallRecordToCallBackResolutionResult.h
+//  Intents
+//
+//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INCallRecordResolutionResult.h>
+
+typedef NS_ENUM(NSInteger, INStartCallCallRecordToCallBackUnsupportedReason) {
+    INStartCallCallRecordToCallBackUnsupportedReasonNoMatchingCall = 1,
+} API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos, tvos);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.0), watchos(7.0))
+API_UNAVAILABLE(macos, tvos)
+@interface INStartCallCallRecordToCallBackResolutionResult : INCallRecordResolutionResult
+
++ (instancetype)unsupportedForReason:(INStartCallCallRecordToCallBackUnsupportedReason)reason NS_SWIFT_NAME(unsupported(forReason:));
+
+- (instancetype)initWithCallRecordResolutionResult:(INCallRecordResolutionResult *)callRecordResolutionResult;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallContactResolutionResult.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallContactResolutionResult.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallContactResolutionResult.h	2020-06-18 10:46:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallContactResolutionResult.h	2020-07-01 15:08:19.000000000 -0400
@@ -13,7 +13,7 @@
     INStartCallContactUnsupportedReasonNoHandleForLabel,
     INStartCallContactUnsupportedReasonInvalidHandle,
     INStartCallContactUnsupportedReasonUnsupportedMmiUssd,
-    INStartCallContactUnsupportedReasonNoCallHistoryForRedial,
+    INStartCallContactUnsupportedReasonNoCallHistoryForRedial API_DEPRECATED("", ios(13.0, 14.0), watchos(6.0, 7.0)) API_UNAVAILABLE(macos),
     INStartCallContactUnsupportedReasonNoUsableHandleForRedial,
 } API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos, tvos);
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntent.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntent.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntent.h	2020-06-18 10:56:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntent.h	2020-07-06 00:31:51.000000000 -0400
@@ -15,6 +15,9 @@
 
 @class INCallCapabilityResolutionResult;
 @class INCallDestinationTypeResolutionResult;
+@class INCallRecord;
+@class INCallRecordFilter;
+@class INCallRecordResolutionResult;
 @class INPerson;
 @class INPersonResolutionResult;
 @class INStartCallCallCapabilityResolutionResult;
@@ -26,11 +29,16 @@
 API_UNAVAILABLE(macos, tvos)
 @interface INStartCallIntent : INIntent
 
-- (instancetype)initWithAudioRoute:(INCallAudioRoute)audioRoute
-                   destinationType:(INCallDestinationType)destinationType
-                          contacts:(nullable NSArray<INPerson *> *)contacts
-            recordTypeForRedialing:(INCallRecordType)recordTypeForRedialing
-                    callCapability:(INCallCapability)callCapability NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithCallRecordFilter:(nullable INCallRecordFilter *)callRecordFilter
+                    callRecordToCallBack:(nullable INCallRecord *)callRecordToCallBack
+                              audioRoute:(INCallAudioRoute)audioRoute
+                         destinationType:(INCallDestinationType)destinationType
+                                contacts:(nullable NSArray<INPerson *> *)contacts
+                          callCapability:(INCallCapability)callCapability NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(14.0), watchos(7.0), macosx(10.16));
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INCallRecordFilter *callRecordFilter API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos);
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INCallRecord *callRecordToCallBack API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos);
 
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallAudioRoute audioRoute;
 
@@ -38,8 +46,6 @@
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *contacts;
 
-@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallRecordType recordTypeForRedialing;
-
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallCapability callCapability;
 
 @end
@@ -95,6 +101,9 @@
  @see INIntentResolutionResult
  */
 
+- (void)resolveCallRecordToCallBackForStartCall:(INStartCallIntent *)intent
+                    withCompletion:(void (^)(INCallRecordResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveCallRecordToCallBack(for:with:)) API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(macos);
+
 - (void)resolveDestinationTypeForStartCall:(INStartCallIntent *)intent
                     withCompletion:(void (^)(INCallDestinationTypeResolutionResult *resolutionResult))completion NS_SWIFT_NAME(resolveDestinationType(for:with:));
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntent_Deprecated.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntent_Deprecated.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntent_Deprecated.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntent_Deprecated.h	2020-07-01 15:08:18.000000000 -0400
@@ -0,0 +1,24 @@
+//
+//  INStartCallIntent_Deprecated.h
+//  Intents
+//
+//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INStartCallIntent.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface INStartCallIntent (Deprecated)
+
+- (instancetype)initWithAudioRoute:(INCallAudioRoute)audioRoute
+                   destinationType:(INCallDestinationType)destinationType
+                          contacts:(nullable NSArray<INPerson *> *)contacts
+            recordTypeForRedialing:(INCallRecordType)recordTypeForRedialing
+                    callCapability:(INCallCapability)callCapability API_DEPRECATED_WITH_REPLACEMENT("-initWithCallRecordFilter:callRecordToCallBack:audioRoute:destinationType:contacts:callCapability:", ios(13.0, 14.0), watchos(6.0, 7.0)) API_UNAVAILABLE(macos);
+
+@property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallRecordType recordTypeForRedialing API_DEPRECATED("", ios(13.0, 14.0), watchos(6.0, 7.0)) API_UNAVAILABLE(macos);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2020-06-09 04:22:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2020-07-01 06:11:46.000000000 -0400
@@ -1609,6 +1609,9 @@
     - Selector: 'resolveCallCapabilityForStartCall:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveCallCapability(forStartCall:with:)'
+    - Selector: 'resolveCallRecordToCallBackForStartCall:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveCallRecordToCallBack(forStartCall:with:)'
     - Selector: 'resolveContactsForStartCall:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveContacts(forStartCall:with:)'
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2020-06-09 04:29:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2020-07-01 15:13:34.000000000 -0400
@@ -151,6 +151,7 @@
 #import <Intents/INSaveProfileInCarIntent_Deprecated.h>
 #import <Intents/INSearchCallHistoryIntent_Deprecated.h>
 #import <Intents/INStartAudioCallIntent_Deprecated.h>
+#import <Intents/INStartCallIntent_Deprecated.h>
 #import <Intents/INSearchForMessagesIntent_Deprecated.h>
 #import <Intents/INSendMessageIntent_Deprecated.h>
 #import <Intents/INSetProfileInCarIntent_Deprecated.h>
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h	2020-06-18 10:55:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h	2020-07-06 00:31:53.000000000 -0400
@@ -31,6 +31,8 @@
 #import <Intents/INCallDestinationType.h>
 #import <Intents/INCallDestinationTypeResolutionResult.h>
 #import <Intents/INCallRecord.h>
+#import <Intents/INCallRecordFilter.h>
+#import <Intents/INCallRecordResolutionResult.h>
 #import <Intents/INCallRecordType.h>
 #import <Intents/INCallRecordTypeOptions.h>
 #import <Intents/INCallRecordTypeOptionsResolutionResult.h>
@@ -127,6 +129,7 @@
 #import <Intents/INSpatialEventTrigger.h>
 #import <Intents/INSpatialEventTriggerResolutionResult.h>
 #import <Intents/INStartCallCallCapabilityResolutionResult.h>
+#import <Intents/INStartCallCallRecordToCallBackResolutionResult.h>
 #import <Intents/INStartCallContactResolutionResult.h>
 #import <Intents/INTask.h>
 #import <Intents/INTaskList.h>

```