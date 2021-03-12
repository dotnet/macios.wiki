#Foundation.framework
https://github.com/xamarin/xamarin-macios/pull/10862
``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallGroup.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallGroup.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallGroup.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallGroup.h	2021-01-28 15:30:38.000000000 -0500
@@ -0,0 +1,27 @@
+//
+//  INCallGroup.h
+//  Intents
+//
+//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.5), macos(11.3), watchos(7.3))
+API_UNAVAILABLE(tvos)
+@interface INCallGroup : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+- (instancetype)initWithGroupName:(nullable NSString *)groupName
+                          groupId:(nullable NSString *)groupId NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *groupName;
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *groupId;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecord.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecord.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecord.h	2020-11-30 01:04:23.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecord.h	2021-01-28 15:30:12.000000000 -0500
@@ -22,27 +22,33 @@
 
 - (instancetype)initWithIdentifier:(NSString *)identifier
                        dateCreated:(nullable NSDate *)dateCreated
-                            caller:(nullable INPerson *)caller
                     callRecordType:(INCallRecordType)callRecordType
                     callCapability:(INCallCapability)callCapability
                       callDuration:(nullable NSNumber *)callDuration
                             unseen:(nullable NSNumber *)unseen
-                     numberOfCalls:(nullable NSNumber *)numberOfCalls NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), watchos(6.0), macosx(10.15));
+                      participants:(nullable NSArray<INPerson *> *)participants
+                     numberOfCalls:(nullable NSNumber *)numberOfCalls
+                 isCallerIdBlocked:(nullable NSNumber *)isCallerIdBlocked NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(14.5), watchos(7.3), macosx(11.3));
 
 - (instancetype)initWithIdentifier:(NSString *)identifier
                        dateCreated:(nullable NSDate *)dateCreated
-                            caller:(nullable INPerson *)caller
                     callRecordType:(INCallRecordType)callRecordType
                     callCapability:(INCallCapability)callCapability
                       callDuration:(nullable NSNumber *)callDuration
                             unseen:(nullable NSNumber *)unseen NS_REFINED_FOR_SWIFT;
 
+- (instancetype)initWithIdentifier:(NSString *)identifier
+                       dateCreated:(nullable NSDate *)dateCreated
+                    callRecordType:(INCallRecordType)callRecordType
+                    callCapability:(INCallCapability)callCapability
+                      callDuration:(nullable NSNumber *)callDuration
+                            unseen:(nullable NSNumber *)unseen
+                     numberOfCalls:(nullable NSNumber *)numberOfCalls NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), watchos(6.0), macosx(10.15));
+
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *identifier;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSDate *dateCreated;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPerson *caller;
-
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INCallRecordType callRecordType;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *callDuration NS_REFINED_FOR_SWIFT;
@@ -53,6 +59,10 @@
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *numberOfCalls NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macos);
 
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSNumber *isCallerIdBlocked NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(14.5), watchos(7.3)) API_UNAVAILABLE(macos);
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<INPerson *> *participants API_AVAILABLE(ios(14.5), watchos(7.3)) API_UNAVAILABLE(macos);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecord_Deprecated.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecord_Deprecated.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecord_Deprecated.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INCallRecord_Deprecated.h	2021-01-28 15:30:28.000000000 -0500
@@ -0,0 +1,36 @@
+//
+//  INCallRecord_Deprecated.h
+//  Intents
+//
+//  Created by KRISHNA SHARMA on 12/14/20.
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Intents/INCallRecord.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface INCallRecord (Deprecated)
+
+- (instancetype)initWithIdentifier:(NSString *)identifier
+                       dateCreated:(nullable NSDate *)dateCreated
+                            caller:(nullable INPerson *)caller
+                    callRecordType:(INCallRecordType)callRecordType
+                    callCapability:(INCallCapability)callCapability
+                      callDuration:(nullable NSNumber *)callDuration
+                            unseen:(nullable NSNumber *)unseen NS_REFINED_FOR_SWIFT API_DEPRECATED("Replaced by -initWithIdentifier:dateCreated:callRecordType:callCapability:callDuration:unseen:participants:numberOfCalls:isCallerIdBlocked", ios(11.0, 14.5), watchos(4.0, 7.3), macosx(10.13, 11.3));
+
+- (instancetype)initWithIdentifier:(NSString *)identifier
+                       dateCreated:(nullable NSDate *)dateCreated
+                            caller:(nullable INPerson *)caller
+                    callRecordType:(INCallRecordType)callRecordType
+                    callCapability:(INCallCapability)callCapability
+                      callDuration:(nullable NSNumber *)callDuration
+                            unseen:(nullable NSNumber *)unseen
+                     numberOfCalls:(nullable NSNumber *)numberOfCalls NS_REFINED_FOR_SWIFT API_DEPRECATED("Replaced by -initWithIdentifier:dateCreated:callRecordType:callCapability:callDuration:unseen:participants:numberOfCalls:isCallerIdBlocked", ios(13.0, 14.5), watchos(6.0, 7.3), macosx(10.15, 11.3));
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INPerson *caller API_DEPRECATED("", ios(11.0, 14.5), watchos(4.0, 7.3)) API_UNAVAILABLE(macos);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaReference.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaReference.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaReference.h	2020-11-30 01:04:28.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaReference.h	2021-01-28 15:30:25.000000000 -0500
@@ -14,6 +14,7 @@
 typedef NS_ENUM(NSInteger, INMediaReference) {
     INMediaReferenceUnknown = 0,
     INMediaReferenceCurrentlyPlaying,
+    INMediaReferenceMy API_AVAILABLE(ios(14.5), watchos(7.3), tvos(14.5)) API_UNAVAILABLE(macos),
 } API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos);
 
 #endif // INMediaReference_h
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2020-11-30 00:17:23.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.apinotes	2021-01-29 03:09:08.000000000 -0500
@@ -732,6 +732,29 @@
     - Selector: 'resolveEntitiesForQueryHome:withCompletion:'
       MethodKind: Instance
       SwiftName: 'resolveEntities(forQueryHome:with:)'
+  - Name: INReportIncidentIntentHandling
+    Methods:
+    - Selector: 'confirmReportIncident:completion:'
+      MethodKind: Instance
+      SwiftName: 'confirm(reportIncident:completion:)'
+    - Selector: 'handleReportIncident:completion:'
+      MethodKind: Instance
+      SwiftName: 'handle(reportIncident:completion:)'
+    - Selector: 'resolveAdditionalDetailsForReportIncident:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveAdditionalDetails(forReportIncident:with:)'
+    - Selector: 'resolveIncidentTypeForReportIncident:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveIncidentType(forReportIncident:with:)'
+    - Selector: 'resolveIsClearForReportIncident:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveIsClear(forReportIncident:with:)'
+    - Selector: 'resolveStartTimeForReportIncident:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveStartTime(forReportIncident:with:)'
+    - Selector: 'resolveUserLocationForReportIncident:withCompletion:'
+      MethodKind: Instance
+      SwiftName: 'resolveUserLocation(forReportIncident:with:)'
   - Name: INRequestPaymentIntentHandling
     Methods:
     - Selector: 'confirmRequestPayment:completion:'
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2020-11-30 07:05:21.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2021-01-28 15:33:06.000000000 -0500
@@ -162,3 +162,4 @@
 #import <Intents/INSetTaskAttributeIntent_Deprecated.h>
 #import <Intents/INAddTasksIntent_Deprecated.h>
 #import <Intents/INMediaSearch_Deprecated.h>
+#import <Intents/INCallRecord_Deprecated.h>
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h	2021-01-08 12:20:08.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents_Generated.h	2021-01-28 15:19:05.000000000 -0500
@@ -30,6 +30,7 @@
 #import <Intents/INCallCapabilityResolutionResult.h>
 #import <Intents/INCallDestinationType.h>
 #import <Intents/INCallDestinationTypeResolutionResult.h>
+#import <Intents/INCallGroup.h>
 #import <Intents/INCallRecord.h>
 #import <Intents/INCallRecordFilter.h>
 #import <Intents/INCallRecordResolutionResult.h>

```