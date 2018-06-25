#HealthKit.framework
https://github.com/xamarin/xamarin-macios/pull/4336

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKClinicalRecord.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKClinicalRecord.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKClinicalRecord.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKClinicalRecord.h	2018-05-31 01:40:30.000000000 -0700
@@ -0,0 +1,48 @@
+//
+//  HKClinicalRecord.h
+//  HealthKit
+//
+//  Copyright (c) 2018 Apple Inc. All rights reserved.
+//
+
+#import <HealthKit/HKSample.h>
+
+@class HKClinicalType;
+@class HKFHIRResource;
+
+NS_ASSUME_NONNULL_BEGIN
+
+HK_EXTERN NSString * const HKPredicateKeyPathClinicalRecordFHIRResourceIdentifier API_AVAILABLE(ios(12.0)) __WATCHOS_PROHIBITED;
+HK_EXTERN NSString * const HKPredicateKeyPathClinicalRecordFHIRResourceType API_AVAILABLE(ios(12.0)) __WATCHOS_PROHIBITED;
+
+/*!
+ @class		   HKClinicalRecord
+ @abstract     An HKObject subclass representing a health record.
+ @discussion   The startDate and endDate properties (inherited from HKSample) are set to the date the sample was
+               added to Health. Unlike other HKObject subclasses, UUID is not a stable identifier
+               for a given sample. Use a combination of HKSource, FHIRResource.resourceType, and
+               FHIRResource.identifier instead.
+*/
+HK_EXTERN
+API_AVAILABLE(ios(12.0))
+__WATCHOS_PROHIBITED
+@interface HKClinicalRecord : HKSample <NSSecureCoding, NSCopying>
+
+@property (readonly, copy) HKClinicalType *clinicalType;
+
+/*!
+ @property     displayName
+ @abstract     The primary display name used in Health.
+ @discussion   The display name is not localized, and is generally expected to be US English.
+ */
+@property (copy, readonly) NSString *displayName;
+
+/*!
+ @property     FHIRResource
+ @abstract     The FHIR resource (where applicable) backing this sample.
+ */
+@property (copy, readonly, nullable) HKFHIRResource *FHIRResource;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKClinicalType.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKClinicalType.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKClinicalType.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKClinicalType.h	2018-05-31 01:40:30.000000000 -0700
@@ -0,0 +1,34 @@
+//
+//  HKClinicalType.h
+//  HealthKit
+//
+//  Copyright (c) 2018 Apple Inc. All rights reserved.
+//
+
+#import <HealthKit/HKDefines.h>
+#import <HealthKit/HKObjectType.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class HKClinicalType;
+
+typedef NSString *HKClinicalTypeIdentifier NS_TYPED_ENUM API_AVAILABLE(ios(12.0), watchos(5.0));
+
+HK_EXTERN HKClinicalTypeIdentifier const HKClinicalTypeIdentifierAllergyRecord API_AVAILABLE(ios(12.0), watchos(5.0));
+HK_EXTERN HKClinicalTypeIdentifier const HKClinicalTypeIdentifierConditionRecord API_AVAILABLE(ios(12.0), watchos(5.0));
+HK_EXTERN HKClinicalTypeIdentifier const HKClinicalTypeIdentifierImmunizationRecord API_AVAILABLE(ios(12.0), watchos(5.0));
+HK_EXTERN HKClinicalTypeIdentifier const HKClinicalTypeIdentifierLabResultRecord API_AVAILABLE(ios(12.0), watchos(5.0));
+HK_EXTERN HKClinicalTypeIdentifier const HKClinicalTypeIdentifierMedicationRecord API_AVAILABLE(ios(12.0), watchos(5.0));
+HK_EXTERN HKClinicalTypeIdentifier const HKClinicalTypeIdentifierProcedureRecord API_AVAILABLE(ios(12.0), watchos(5.0));
+HK_EXTERN HKClinicalTypeIdentifier const HKClinicalTypeIdentifierVitalSignRecord API_AVAILABLE(ios(12.0), watchos(5.0));
+
+@interface HKObjectType (ClinicalType)
++ (nullable HKClinicalType *)clinicalTypeForIdentifier:(HKClinicalTypeIdentifier)identifier API_AVAILABLE(ios(12.0), watchos(5.0));
+@end
+
+HK_EXTERN
+API_AVAILABLE(ios(12.0), watchos(5.0))
+@interface HKClinicalType : HKSampleType
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKCumulativeQuantitySeriesSample.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKCumulativeQuantitySeriesSample.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKCumulativeQuantitySeriesSample.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKCumulativeQuantitySeriesSample.h	2018-05-31 01:40:30.000000000 -0700
@@ -0,0 +1,32 @@
+//
+//  HKCumulativeQuantitySeriesSample.h
+//  HealthKit
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <HealthKit/HKQuantitySample.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class HKQuantity;
+
+/*!
+ @class         HKCumulativeQuantitySeriesSample
+ @abstract      An HKQuantitySample subclass representing a series of cumulative quantity measurements.
+ */
+HK_EXTERN API_AVAILABLE(ios(12.0), watchos(5.0))
+@interface HKCumulativeQuantitySeriesSample : HKQuantitySample
+
+/*!
+ @property      sum
+ @abstract      The sum of quantities in the series represented by the receiver.
+ */
+@property (readonly, copy) HKQuantity *sum;
+
+@end
+
+// Predicate Key Paths
+HK_EXTERN NSString * const HKPredicateKeyPathSum API_AVAILABLE(ios(12.0), watchos(5.0));
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h	2018-03-14 03:12:27.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h	2018-05-31 01:41:06.000000000 -0700
@@ -31,6 +31,8 @@
  @constant  HKErrorUserCanceled                 The user canceled the operation.
  @constant  HKErrorAnotherWorkoutSessionStarted Another workout session was started by this or another application.
  @constant  HKErrorUserExitedWorkoutSession     User exited the application while a workout session was running.
+ @constant  HKErrorRequiredAuthorizationDenied  The user has not granted the application authorization to access
+                                                required data types.
  */
 typedef NS_ENUM(NSInteger, HKErrorCode) {
     HKNoError = 0,
@@ -43,6 +45,7 @@
     HKErrorUserCanceled,
     HKErrorAnotherWorkoutSessionStarted     API_AVAILABLE(ios(9.0), watchos(2.0)),
     HKErrorUserExitedWorkoutSession         API_AVAILABLE(ios(9.0), watchos(2.0)),
+    HKErrorRequiredAuthorizationDenied      API_AVAILABLE(ios(12.0), watchos(5.0)),
 } API_AVAILABLE(ios(8.0), watchos(2.0));
 
 /*!
@@ -72,6 +75,21 @@
 } API_AVAILABLE(ios(8.0), watchos(2.0));
 
 /*!
+ @enum      HKAuthorizationRequestStatus
+ @abstract  This enumerated type is used to indicate whether it is necessary to request authorization from the user.
+ 
+ @constant  HKAuthorizationRequestStatusUnknown         The authorization request status could not be determined because
+                                                        an error occurred.
+ @constant  HKAuthorizationRequestStatusShouldRequest   The application should request authorization from the user.
+ @constant  HKAuthorizationRequestStatusUnnecessary     Requesting authorization from the user is unnecessary.
+ */
+typedef NS_ENUM(NSInteger, HKAuthorizationRequestStatus) {
+    HKAuthorizationRequestStatusUnknown = 0,
+    HKAuthorizationRequestStatusShouldRequest,
+    HKAuthorizationRequestStatusUnnecessary,
+} API_AVAILABLE(ios(12.0), watchos(5.0));
+
+/*!
  @enum       HKBiologicalSex
  @abstract   This enumerated type is used to represent the biological sex of an individual.
  */
@@ -198,7 +216,8 @@
     HKCategoryValueMenstrualFlowUnspecified = 1,
     HKCategoryValueMenstrualFlowLight,
     HKCategoryValueMenstrualFlowMedium,
-    HKCategoryValueMenstrualFlowHeavy
+    HKCategoryValueMenstrualFlowHeavy,
+    HKCategoryValueMenstrualFlowNone API_AVAILABLE(ios(12.0), watchos(5.0)),
 } API_AVAILABLE(ios(9.0), watchos(2.0));
 
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKFHIRResource.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKFHIRResource.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKFHIRResource.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKFHIRResource.h	2018-05-31 01:40:30.000000000 -0700
@@ -0,0 +1,65 @@
+//
+//  HKFHIRResource.h
+//  HealthKit
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <HealthKit/HKDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NSString * HKFHIRResourceType NS_TYPED_ENUM API_AVAILABLE(ios(12.0)) __WATCHOS_PROHIBITED;
+
+HK_EXTERN HKFHIRResourceType const HKFHIRResourceTypeAllergyIntolerance API_AVAILABLE(ios(12.0)) __WATCHOS_PROHIBITED;
+HK_EXTERN HKFHIRResourceType const HKFHIRResourceTypeCondition API_AVAILABLE(ios(12.0)) __WATCHOS_PROHIBITED;
+HK_EXTERN HKFHIRResourceType const HKFHIRResourceTypeImmunization API_AVAILABLE(ios(12.0)) __WATCHOS_PROHIBITED;
+HK_EXTERN HKFHIRResourceType const HKFHIRResourceTypeMedicationDispense API_AVAILABLE(ios(12.0)) __WATCHOS_PROHIBITED;
+HK_EXTERN HKFHIRResourceType const HKFHIRResourceTypeMedicationOrder API_AVAILABLE(ios(12.0)) __WATCHOS_PROHIBITED;
+HK_EXTERN HKFHIRResourceType const HKFHIRResourceTypeMedicationStatement API_AVAILABLE(ios(12.0)) __WATCHOS_PROHIBITED;
+HK_EXTERN HKFHIRResourceType const HKFHIRResourceTypeObservation API_AVAILABLE(ios(12.0)) __WATCHOS_PROHIBITED;
+HK_EXTERN HKFHIRResourceType const HKFHIRResourceTypeProcedure API_AVAILABLE(ios(12.0)) __WATCHOS_PROHIBITED;
+
+/*!
+ @class         HKFHIRResource
+ @abstract      The HKFHIRResource class encapsulates a FHIR (Fast Healthcare Interoperability Resources) resource.
+ */
+HK_EXTERN API_AVAILABLE(ios(12.0)) __WATCHOS_PROHIBITED
+@interface HKFHIRResource : NSObject <NSSecureCoding, NSCopying>
+
+/*!
+ @property      resourceType
+ @abstract      The resource type, corresponding to the 'resourceType' field in the resource's JSON representation.
+ @discussion    May be one of 8 FHIR resource types supported within HealthKit: AllergyIntolerance, Condition,
+                Immunization, MedicationDispense, MedicationOrder, MedicationStatement, Observation, and Procedure.
+ */
+@property (readonly, copy) HKFHIRResourceType resourceType;
+
+/*!
+ @property      identifier
+ @abstract      The identifier of the resource, corresponding to the 'id' field in the resource's JSON representation.
+ @discussion    Unique within a given resource type and FHIR end-point, as represented by an HKSource.
+ */
+@property (readonly, copy) NSString *identifier;
+
+/*!
+ @property      data
+ @abstract      The JSON representation of the FHIR resource.
+ @discussion    Conforms to the HL7 Argonaut Project resource type definitions.
+ */
+@property (readonly, copy) NSData *data;
+
+/*!
+ @property      sourceURL
+ @abstract      The fully specified source URL of the FHIR resource.
+ @discussion    This URL can be used to help determine the provenance of the resource. Direct access is protected by
+                OAuth: querying without suitable authorization will result in an authorization error.
+ */
+@property (readonly, copy, nullable) NSURL *sourceURL;
+
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKHealthStore.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKHealthStore.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKHealthStore.h	2018-04-27 20:09:33.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKHealthStore.h	2018-05-31 01:41:06.000000000 -0700
@@ -2,7 +2,7 @@
 //  HKHealthStore.h
 //  HealthKit
 //
-//  Copyright (c) 2013-2014 Apple Inc. All rights reserved.
+//  Copyright (c) 2013-2018 Apple Inc. All rights reserved.
 //
 
 #import <HealthKit/HKDefines.h>
@@ -22,6 +22,7 @@
 @class HKSourceRevision;
 @class HKUnit;
 @class HKWorkout;
+@class HKWorkoutBuilder;
 @class HKWorkoutConfiguration;
 @class HKWorkoutSession;
 
@@ -69,6 +70,18 @@
                               completion:(void (^)(BOOL success, NSError * _Nullable error))completion;
 
 /*!
+ @method        getRequestStatusForAuthorizationToShareTypes:readTypes:completion:
+ @abstract      Determines whether requesting authorization for the given types is necessary.
+ @discussion    Applications may call this method to determine whether the user would be prompted for authorization if
+                the same collections of types are passed to requestAuthorizationToShareTypes:readTypes:completion:.
+                This determination is performed asynchronously and its completion will be executed on an arbitrary
+                background queue.
+ */
+- (void)getRequestStatusForAuthorizationToShareTypes:(NSSet<HKSampleType *> *)typesToShare
+                                           readTypes:(NSSet<HKObjectType *> *)typesToRead
+                                          completion:(void (^)(HKAuthorizationRequestStatus requestStatus, NSError * _Nullable error))completion API_AVAILABLE(ios(12.0), watchos(5.0));
+
+/*!
  @method        handleAuthorizationForExtensionWithCompletion:
  @abstract      Prompts the user to authorize the application for reading and saving objects.
  @discussion    When an app extension calls requestAuthorizationToShareTypes:readTypes:completion:, the parent application
@@ -238,7 +251,7 @@
  @discussion    This method will asynchronously begin a workout session. The methods on the session's delegate will be 
                 called when the session has successfully started or fails to start.
  */
-- (void)startWorkoutSession:(HKWorkoutSession *)workoutSession API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
+- (void)startWorkoutSession:(HKWorkoutSession *)workoutSession API_DEPRECATED("Use HKWorkoutSession's start method", watchos(2.0, 5.0)) __IOS_PROHIBITED;
 
 /*!
  @method        endWorkoutSession:
@@ -247,7 +260,7 @@
                 transition to HKWorkoutSessionStateEnded. Once a workout session is ended, it cannot be reused to start
                 a new workout session.
  */
-- (void)endWorkoutSession:(HKWorkoutSession *)workoutSession API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
+- (void)endWorkoutSession:(HKWorkoutSession *)workoutSession API_DEPRECATED("Use HKWorkoutSession's end method", watchos(2.0, 5.0)) __IOS_PROHIBITED;
 
 /*!
  @method        pauseWorkoutSession:
@@ -256,7 +269,7 @@
                 will transition to HKWorkoutSessionStatePaused. An HKWorkoutEventTypePause will be generated and
                 delivered to the workout session's delegate.
  */
-- (void)pauseWorkoutSession:(HKWorkoutSession *)workoutSession API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios);
+- (void)pauseWorkoutSession:(HKWorkoutSession *)workoutSession API_DEPRECATED("Use HKWorkoutSession's pause method", watchos(2.0, 5.0)) __IOS_PROHIBITED;
 
 /*!
  @method        resumeWorkoutSession:
@@ -265,7 +278,7 @@
                 will transition to HKWorkoutSessionStateRunning. An HKWorkoutEventTypeResume will be generated and
                 delivered to the workout session's delegate.
  */
-- (void)resumeWorkoutSession:(HKWorkoutSession *)workoutSession API_AVAILABLE(watchos(3.0)) API_UNAVAILABLE(ios);
+- (void)resumeWorkoutSession:(HKWorkoutSession *)workoutSession API_DEPRECATED("Use HKWorkoutSession's resume method", watchos(2.0, 5.0)) __IOS_PROHIBITED;
 
 /*!
  @method        startWatchAppWithWorkoutConfiguration:completion:
@@ -277,6 +290,13 @@
  */
 - (void)startWatchAppWithWorkoutConfiguration:(HKWorkoutConfiguration *)workoutConfiguration completion:(void (^)(BOOL success, NSError * _Nullable error))completion API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(watchos);
 
+/*!
+ @method        recoverActiveWorkoutSessionWithCompletion:
+ @abstract      Recovers an active workout session after a client crash. If no session is available to be re-attached,
+                nil will be returned. If an error occurs, session will be nil and error will be set appropriately.
+ */
+- (void)recoverActiveWorkoutSessionWithCompletion:(void (^)(HKWorkoutSession * _Nullable session, NSError * _Nullable error))completion API_AVAILABLE(watchos(5.0)) __IOS_PROHIBITED;
+
 @end
 
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKLiveWorkoutBuilder.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKLiveWorkoutBuilder.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKLiveWorkoutBuilder.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKLiveWorkoutBuilder.h	2018-05-31 01:40:30.000000000 -0700
@@ -0,0 +1,84 @@
+//
+//  HKLiveWorkoutBuilder.h
+//  HealthKit
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <HealthKit/HealthKit.h>
+#import <HealthKit/HKWorkoutBuilder.h>
+#import <HealthKit/HKLiveWorkoutDataSource.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class HKLiveWorkoutBuilder;
+
+HK_EXTERN API_AVAILABLE(watchos(5.0)) __IOS_PROHIBITED
+@protocol HKLiveWorkoutBuilderDelegate <NSObject>
+
+/*!
+ @method        workoutBuilder:didCollectDataOfTypes:
+ @abstract      Called every time new samples are added to the workout builder.
+ @discussion    With new samples added, statistics for the collectedTypes may have changed and should be read again
+ 
+ @param         workoutBuilder    The workout builder to which samples were added.
+ @param         collectedTypes    The sample types that were added.
+ */
+- (void)workoutBuilder:(HKLiveWorkoutBuilder *)workoutBuilder didCollectDataOfTypes:(NSSet<HKSampleType *> *)collectedTypes;
+
+/*!
+ @method        workoutBuilderDidCollectEvent:
+ @abstract      Called every time a new event is added to the workout builder.
+ 
+ @param         workoutBuilder    The workout builder to which an event was added.
+ */
+- (void)workoutBuilderDidCollectEvent:(HKLiveWorkoutBuilder *)workoutBuilder;
+
+@end
+
+HK_EXTERN API_AVAILABLE(watchos(5.0)) __IOS_PROHIBITED
+@interface HKLiveWorkoutBuilder : HKWorkoutBuilder
+
+- (instancetype)initWithHealthStore:(HKHealthStore *)healthStore
+                      configuration:(HKWorkoutConfiguration *)configuration
+                             device:(nullable HKDevice *)device NS_UNAVAILABLE;
+
+/*!
+ @property      delegate
+ @abstract      The delegate object which will be notified of changes to collected data and elapsed workout time.
+ */
+@property (weak) id<HKLiveWorkoutBuilderDelegate> delegate;
+
+/*!
+ @property      workoutSession
+ @abstract      The workout session with which this builder is associated.
+ */
+@property (weak, readonly) HKWorkoutSession *workoutSession;
+
+/*!
+ @property      shouldCollectWorkoutEvents
+ @abstract      Whether or not the builder should automatically incorporate events generated by the session.
+ @discussion    YES if the builder should automatically incorporate events from the associated session. If NO, the client
+                is expected to add relevant events directly to the builder and those generated by the session will be
+                ignored. Defaults to YES. The result of changing this value after a call to
+                beginCollectionWithStartDate:completion: is undefined.
+ */
+@property (assign) BOOL shouldCollectWorkoutEvents;
+
+/*!
+ @property      dataSource
+ @abstract      The data source that will provide data to this workout builder.
+ */
+@property (strong, nullable) HKLiveWorkoutDataSource *dataSource;
+
+/*!
+ @property      elapsedTime
+ @abstract      The elapsed duration of the workout as constructed thus far, considering paused time. When the builder
+                is reading events from an active session, it is possible for this value to increase or decrease;
+                when this occurs, the workoutBuilderDidCollectEvent: delegate method will be called.
+ */
+@property (assign, readonly) NSTimeInterval elapsedTime;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKLiveWorkoutDataSource.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKLiveWorkoutDataSource.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKLiveWorkoutDataSource.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKLiveWorkoutDataSource.h	2018-05-31 01:40:30.000000000 -0700
@@ -0,0 +1,64 @@
+//
+//  HKLiveWorkoutDataSource.h
+//  HealthKit
+//
+//  Copyright © 2017-2018 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <HealthKit/HKWorkoutBuilder.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class HKWorkoutConfiguration;
+@class HKQuantityType;
+
+/*!
+ @class         HKLiveWorkoutDataSource
+ @discussion    An HKLiveWorkoutDataSource is to be used with an HKWorkoutBuilder to automatically collect samples
+ */
+HK_EXTERN API_AVAILABLE(watchos(5.0)) __IOS_PROHIBITED
+@interface HKLiveWorkoutDataSource : NSObject
+
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ @property      typesToCollect
+ @abstract      The quantity types the receiver is collecting.
+ */
+@property (copy, readonly) NSSet<HKQuantityType *> *typesToCollect;
+
+/*!
+ @method        initWithHealthStore:workoutConfiguration:
+ @abstract      The designated initializer of HKLiveWorkoutDataSource.
+ 
+ @param         healthStore     The HKHealthStore. This should match the one used to create the corresponding
+                                HKWorkoutBuilder.
+ @param         configuration   An optional workout configuration. typesToCollect will be populated with default
+                                types for the workout configuration
+ */
+- (instancetype)initWithHealthStore:(HKHealthStore *)healthStore
+               workoutConfiguration:(nullable HKWorkoutConfiguration *)configuration NS_DESIGNATED_INITIALIZER;
+
+/*!
+ @method        enableCollectionForType:predicate
+ @abstract      Adds a new type of quantity sample to collect.
+ @discussion    Calling this method for a type that is already being collected will override the predicate for that type.
+ 
+ @param         quantityType    The type of sample to collect.
+ @param         predicate       If non-nil, collected samples must match this predicate.
+ */
+- (void)enableCollectionForType:(HKQuantityType *)quantityType
+                      predicate:(nullable NSPredicate *)predicate;
+
+/*!
+ @method        disableCollectionForType:
+ @abstract      Removes the specified quantity type from the types to collect.
+ 
+ @param         quantityType    The type of sample to no longer collect.
+ */
+- (void)disableCollectionForType:(HKQuantityType *)quantityType;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKMetadata.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKMetadata.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKMetadata.h	2018-03-14 01:13:13.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKMetadata.h	2018-05-31 01:39:45.000000000 -0700
@@ -2,7 +2,7 @@
 //  HKMetadata.h
 //  HealthKit
 //
-//  Copyright (c) 2013-2014 Apple Inc. All rights reserved.
+//  Copyright (c) 2013-2018 Apple Inc. All rights reserved.
 //
 
 #import <HealthKit/HKDefines.h>
@@ -462,4 +462,13 @@
  */
 HK_EXTERN NSString * const HKMetadataKeyElevationDescended API_AVAILABLE(ios(11.2), watchos(4.2));
 
+/*!
+ @constant      HKMetadataKeyFitnessMachineDuration
+ @abstract      Represents the workout duration as displayed by a GymKit connected fitness machine.
+ @discussion    The expected value type is an HKQuantity object compatible with a time unit. This key may be set on an
+                HKWorkout object to represent the duration of the workout as displayed by a GymKit connected fitness
+                machine.
+ */
+HK_EXTERN NSString * const HKMetadataKeyFitnessMachineDuration API_AVAILABLE(ios(12.0), watchos(5.0));
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuantityAggregationStyle.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuantityAggregationStyle.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuantityAggregationStyle.h	2018-04-27 20:15:00.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuantityAggregationStyle.h	2018-05-31 01:40:30.000000000 -0700
@@ -2,9 +2,11 @@
 //  HKQuantityAggregationStyle.h
 //  HealthKit
 //
-//  Copyright (c) 2013-2017 Apple Inc. All rights reserved.
+//  Copyright (c) 2013-2018 Apple Inc. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
+
 /*!
  @enum          HKQuantityAggregationStyle
  @discussion    Describes how quantities can be aggregated over time.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuantitySample.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuantitySample.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuantitySample.h	2018-04-27 20:15:00.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuantitySample.h	2018-05-31 01:40:30.000000000 -0700
@@ -2,7 +2,7 @@
 //  HKQuantitySample.h
 //  HealthKit
 //
-//  Copyright (c) 2013-2014 Apple Inc. All rights reserved.
+//  Copyright (c) 2013-2018 Apple Inc. All rights reserved.
 //
 
 #import <HealthKit/HKSample.h>
@@ -19,8 +19,15 @@
 HK_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0))
 @interface HKQuantitySample : HKSample
 
-@property (readonly, strong) HKQuantityType *quantityType;
-@property (readonly, strong) HKQuantity *quantity;
+@property (readonly, copy) HKQuantityType *quantityType;
+@property (readonly, copy) HKQuantity *quantity;
+
+/*!
+ @property      count
+ @abstract      The number of individual values making up the receiver's quantity.
+ @discussion    Requests for the individual series quantities can be made using HKQuantitySeriesSampleQuery.
+ */
+@property (readonly, assign) NSInteger count API_AVAILABLE(ios(12.0), watchos(5.0));
 
 /*!
  @method        quantitySampleWithType:quantity:startDate:endDate:
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuantitySeriesSampleBuilder.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuantitySeriesSampleBuilder.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuantitySeriesSampleBuilder.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuantitySeriesSampleBuilder.h	2018-05-31 01:41:07.000000000 -0700
@@ -0,0 +1,129 @@
+//
+//  HKQuantitySeriesSampleBuilder.h
+//  HealthKit
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <HealthKit/HKDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class HKDevice;
+@class HKHealthStore;
+@class HKQuantity;
+@class HKQuantitySample;
+@class HKQuantityType;
+
+/*!
+ @class         HKQuantitySeriesSampleBuilder
+ @abstract      An HKQuantitySeriesSampleBuilder is used to generate HKQuantitySample(s) with multiple
+                quantities.
+ @discussion    An HKQuantitySeriesSampleBuilder is used to incrementally create a new quantity series
+                sample in the HealthKit database. This class may be used to create long-running quantity
+                series samples that are associated with an activity like a workout. After inserting each
+                of the quantities that make up the series, the series may be finalized by calling
+                -finishSeriesWithMetadata:completion:. Calling -discard invalidates the series and
+                discards any data that was previously associated with it.
+ */
+HK_EXTERN API_AVAILABLE(ios(12.0), watchos(5.0))
+@interface HKQuantitySeriesSampleBuilder : NSObject
+
+/*!
+ @method        initWithHealthStore:quantityType:device:
+ @abstract      The designated initializer to create an HKQuantitySeriesSampleBuilder.
+ @discussion    The HKHealthStore is retained during the life of the object for the saving of the
+                series data and final return of the series sample.
+
+ @param         healthStore     Specifies the HKHealthStore object to use for building the series.
+ @param         quantityType    Specifies the quantity type for which to build the series.
+                                The type can be any HKQuantityType with aggregationStyle
+                                HKQuantityAggregationStyleCumulative.
+ @param         startDate       The date from which the produced sample(s) start.
+ @param         device          The optional device represents the HKDevice from which the data is
+                                provided.
+ */
+- (instancetype)initWithHealthStore:(HKHealthStore *)healthStore
+                       quantityType:(HKQuantityType *)quantityType
+                          startDate:(NSDate *)startDate
+                             device:(nullable HKDevice *)device NS_SWIFT_NAME(init(healthStore:quantityType:startDate:device:));
+
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ @property      quantityType
+ */
+@property (readonly, copy) HKQuantityType *quantityType;
+
+/*!
+ @property      startDate
+ */
+@property (readonly, copy) NSDate *startDate;
+
+/*!
+ @property      device
+ */
+@property (readonly, copy, nullable) HKDevice *device;
+
+
+/*!
+ @method            insertQuantity:date:completion:
+ @abstract          Associate a new quantity with the receiver at a specific date.
+ @discussion        Use this method to add a quantity to the series. The quantity must have a unit
+                    that is compatible with the receiver's quantity type.
+                    See -[HKQuantityType isCompatibleWithUnit:].
+                    Note that quantities may be inserted in any order, but will be sorted according
+                    to date when the series is finished.
+
+ @param             quantity    The quantity to insert.
+ @param             date        The date associated with the quantity. If this is the same date
+                                as a previously-provided quantity, the new value will replace
+                                the old value. An HKErrorInvalidArgument will be returned if date
+                                is earlier than the receiver's startDate.
+ */
+- (BOOL)insertQuantity:(HKQuantity *)quantity
+                  date:(NSDate *)date
+                 error:(NSError **)error NS_SWIFT_NAME(insert(_:at:));
+
+/*!
+ @method            finishSeriesWithMetadata:completion:
+ @abstract          Finalizes the series and returns the resulting HKQuantitySample(s).
+ @discussion        Call this method when all quantities for the series have been inserted.
+                    The completion handler will return the resulting HKQuantitySample(s)
+                    Note that it is possible for a single HKQuantitySeriesSampleBuilder to produce
+                    multiple samples. If no quantity data was added, then samples will be nil and
+                    an error will be returned. After calling this method, the receiver will be
+                    considered invalid and calling any other method will result in an error.
+
+ @param             metadata    Optional metadata may be added to associate with the series.
+                                Predefined keys are found in HKMetadata.h, or custom NSString
+                                keys used by the client are allowed. Acceptable metadata value types
+                                are NSString, NSDate, NSNumber and HKQuantity.
+ @param             completion  The completion handler will return the resulting HKQuantitySample(s)
+                                for the series. Note that it is possible for a single
+                                HKQuantitySeriesSampleBuilder to produce multiple samples.
+                                If data could not be inserted because of an authorization failure,
+                                samples will be nil and and an error with code
+                                HKErrorAuthorizationDenied or HKErrorAuthorizationNotDetermined
+                                will be returned. If the resulting sample(s) could not be accessed
+                                after they have been created, then samples will be nil and an error
+                                with code HKErrorDatabaseInaccessible will be returned. Any other
+                                error indicates the resulting samples could not be returned.
+                                After calling this method, the receiver will be considered invalid
+                                and calling any other method will result in an error.
+ */
+- (void)finishSeriesWithMetadata:(nullable NSDictionary<NSString *, id> *)metadata
+                      completion:(void(^)(NSArray<__kindof HKQuantitySample *> * _Nullable samples, NSError * _Nullable error))completion NS_SWIFT_NAME(finishSeries(metadata:completion:));
+
+/*!
+ @method            discard
+ @abstract          Discards all previously inserted data and invalidates the series.
+ @discussion        Calling this method will delete all quantities that were previously inserted into
+                    the series and invalidate the receiver. Calling other methods on the receiver
+                    after calling -discard will result in an exception.
+ */
+- (void)discard;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuantitySeriesSampleQuery.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuantitySeriesSampleQuery.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuantitySeriesSampleQuery.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuantitySeriesSampleQuery.h	2018-05-31 01:40:30.000000000 -0700
@@ -0,0 +1,44 @@
+//
+//  HKQuantitySeriesSampleQuery.h
+//  HealthKit
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <HealthKit/HKQuery.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class HKQuantity;
+@class HKQuantitySample;
+
+/*!
+ @class         HKQuantitySeriesSampleQuery
+ @abstract      An HKQuantitySeriesSampleQuery is used to access series data associated with an
+                HKQuantitySample.
+ @discussion    Once instantiated, call -[HKHealthStore executeQuery:] to begin enumerating the series data.
+                Call -[HKHealthStore stopQuery:] to discontinue further quantity data reporting.
+ */
+HK_EXTERN API_AVAILABLE(ios(12.0), watchos(5.0))
+@interface HKQuantitySeriesSampleQuery : HKQuery
+
+/*!
+ @method        initWithSample:dataHandler:
+ @abstract      Returns a query that will retrieve HKQuantity objects for the specified sample.
+ 
+ @param         quantitySample      The HKQuantitySample for which the quantity data will
+                                    be returned.
+ @param         quantityHandler     The block to invoke with results from the query. It will be
+                                    called repeatedly with HKQuantity and NSDate objects,
+                                    in ascending date order, until all quantities are returned and
+                                    the done parameter is YES or -[HKHealthStore stopQuery:] is called.
+                                    The stopQuery call can be made within the quantityHandler block.
+                                    Once done is YES, or stopQuery has been called, the query is
+                                    complete and no more calls to quantityHandler will be made.
+ */
+- (instancetype)initWithSample:(HKQuantitySample *)quantitySample
+               quantityHandler:(void(^)(HKQuantitySeriesSampleQuery *query, HKQuantity * _Nullable quantity, NSDate * _Nullable date, BOOL done, NSError * _Nullable error))quantityHandler NS_DESIGNATED_INITIALIZER;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuery.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuery.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuery.h	2018-04-27 20:15:00.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKQuery.h	2018-05-31 01:40:08.000000000 -0700
@@ -7,6 +7,7 @@
 
 #import <Foundation/Foundation.h>
 #import <HealthKit/HKDefines.h>
+#import <HealthKit/HKFHIRResource.h>
 #import <HealthKit/HKWorkout.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -311,4 +312,30 @@
 
 @end
 
+@interface HKQuery (HKClinicalRecordPredicates)
+
+/*!
+ @method        predicateForClinicalRecordsWithFHIRResourceType:
+ @abstract      Creates a predicate for use with HKQuery subclasses.
+ @discussion    Creates a query predicate that matches HKClinicalRecords with a specific FHIR resource type.
+ 
+ @param         resourceType    The FHIR resource type.
+ */
++ (NSPredicate *)predicateForClinicalRecordsWithFHIRResourceType:(HKFHIRResourceType)resourceType API_AVAILABLE(ios(12.0)) __WATCHOS_PROHIBITED;
+
+/*!
+ @method        predicateForClinicalRecordsFromSource:withFHIRResourceType:identifier:
+ @abstract      Creates a predicate for use with HKQuery subclasses.
+ @discussion    Creates a query predicate that matches HKClinicalRecords for a given source, FHIR resource type, and FHIR identifier.
+ 
+ @param         source          The source.
+ @param         resourceType    The FHIR resource type.
+ @param         identifier      The FHIR identifier.
+ */
++ (NSPredicate *)predicateForClinicalRecordsFromSource:(HKSource *)source
+                                      FHIRResourceType:(HKFHIRResourceType)resourceType
+                                            identifier:(NSString *)identifier API_AVAILABLE(ios(12.0)) __WATCHOS_PROHIBITED;
+
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSample.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSample.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSample.h	2018-04-27 20:15:00.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSample.h	2018-05-31 01:40:30.000000000 -0700
@@ -2,7 +2,7 @@
 //  HKSample.h
 //  HealthKit
 //
-//  Copyright (c) 2014 Apple Inc. All rights reserved.
+//  Copyright (c) 2014-2018 Apple Inc. All rights reserved.
 //
 
 #import <HealthKit/HKObject.h>
@@ -18,7 +18,7 @@
 HK_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0))
 @interface HKSample : HKObject
 
-@property (readonly, strong) HKSampleType *sampleType;
+@property (readonly, copy) HKSampleType *sampleType;
 
 @property (readonly, strong) NSDate *startDate;
 @property (readonly, strong) NSDate *endDate;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKStatistics.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKStatistics.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKStatistics.h	2018-03-14 03:12:28.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKStatistics.h	2018-05-31 01:41:07.000000000 -0700
@@ -25,10 +25,11 @@
  
  @constant      HKStatisticsOptionNone
  @constant      HKStatisticsOptionSeparateBySource
- @constant      HKStatisticsOptionDiscreteAverage   Calculate averageQuantity when creating statistics.
- @constant      HKStatisticsOptionDiscreteMin       Calculate minQuantity when creating statistics.
- @constant      HKStatisticsOptionDiscreteMax       Calculate maxQuantity when creating statistics.
- @constant      HKStatisticsOptionCumulativeSum     Calculate sumQuantity when creating statistics.
+ @constant      HKStatisticsOptionDiscreteAverage      Calculate averageQuantity when creating statistics.
+ @constant      HKStatisticsOptionDiscreteMin          Calculate minQuantity when creating statistics.
+ @constant      HKStatisticsOptionDiscreteMax          Calculate maxQuantity when creating statistics.
+ @constant      HKStatisticsOptionCumulativeSum        Calculate sumQuantity when creating statistics.
+ @constant      HKStatisticsOptionDiscreteMostRecent   Calculate mostRecentQuantity when creating statistics.
  */
 typedef NS_OPTIONS(NSUInteger, HKStatisticsOptions) {
     HKStatisticsOptionNone              		= 0,
@@ -37,6 +38,7 @@
     HKStatisticsOptionDiscreteMin               = 1 << 2,
     HKStatisticsOptionDiscreteMax               = 1 << 3,
     HKStatisticsOptionCumulativeSum             = 1 << 4,
+    HKStatisticsOptionDiscreteMostRecent API_AVAILABLE(ios(12.0), watchos(5.0))  = 1 << 5,
 } API_AVAILABLE(ios(8.0), watchos(2.0));
 
 /*!
@@ -94,6 +96,33 @@
  */
 - (nullable HKQuantity *)maximumQuantity;
 
+/*!
+ @method        mostRecentQuantityForSource:
+ @abstract      Returns the most recent quantity for the given source in the time period represented by the receiver.
+ @discussion    If HKStatisticsOptionSeparateBySource is not specified, then this will always be nil.
+ */
+- (nullable HKQuantity *)mostRecentQuantityForSource:(HKSource *)source API_AVAILABLE(ios(12.0), watchos(5.0));
+
+/*!
+ @method        mostRecentQuantity
+ @abstract      Returns the most recent quantity in the time period represented by the receiver.
+ */
+- (nullable HKQuantity *)mostRecentQuantity API_AVAILABLE(ios(12.0), watchos(5.0));
+
+/*!
+ @method        mostRecentQuantityDateIntervalForSource:
+ @abstract      Returns the date interval of the most recent quantity for the given source in the time period
+                represented by the receiver.
+ @discussion    If HKStatisticsOptionSeparateBySource is not specified, then this will always be nil.
+ */
+- (nullable NSDateInterval *)mostRecentQuantityDateIntervalForSource:(HKSource *)source API_AVAILABLE(ios(12.0), watchos(5.0));
+
+/*!
+ @method        mostRecentQuantityDateInterval
+ @abstract      Returns the date interval of the most recent quantity in the time period represented by the receiver.
+ */
+- (nullable NSDateInterval *)mostRecentQuantityDateInterval API_AVAILABLE(ios(12.0), watchos(5.0));
+
 /* Cumulative Quantities */
 
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKUnit.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKUnit.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKUnit.h	2018-04-27 20:09:33.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKUnit.h	2018-05-31 01:39:46.000000000 -0700
@@ -29,6 +29,7 @@
 // J                (joules)  [Energy]
 // K                (kelvin)  [Temperature]
 // S                (siemens) [Electrical Conductance]
+// Hz               (hertz)   [Frequency]
 // mol<molar mass>  (moles)   [Mass] <molar mass> is the number of grams per mole. For example, mol<180.1558>
 
 // SI units can be prefixed as follows:
@@ -87,7 +88,7 @@
 // [Scalar]
 // count = 1
 // %     = 1/100
-
+//
 
 // Units can be combined using multiplication (. or *) and division (/), and raised to integral powers (^).
 // For simplicity, only a single '/' is allowed in a unit string, and multiplication is evaluated first.
@@ -195,7 +196,7 @@
 @end
 
 /* Electrical Conductance Units */
-@interface HKUnit(Conductance)
+@interface HKUnit (Conductance)
 + (instancetype)siemenUnitWithMetricPrefix:(HKMetricPrefix)prefix;     // S
 + (instancetype)siemenUnit; // S
 @end
@@ -211,7 +212,6 @@
 + (instancetype)percentUnit;    // % (0.0 - 1.0)
 @end
 
-
 @interface HKUnit (Math)
 - (HKUnit *)unitMultipliedByUnit:(HKUnit *)unit;
 - (HKUnit *)unitDividedByUnit:(HKUnit *)unit;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutBuilder.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutBuilder.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutBuilder.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutBuilder.h	2018-05-31 01:40:30.000000000 -0700
@@ -0,0 +1,193 @@
+//
+//  HKWorkoutBuilder.h
+//  HealthKit
+//
+//  Copyright © 2017-2018 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <HealthKit/HKObjectType.h>
+#import <HealthKit/HKWorkout.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class HKHealthStore;
+@class HKSeriesBuilder;
+@class HKStatistics;
+@class HKWorkoutConfiguration;
+
+/*!
+ @class         HKWorkoutBuilder
+ @discussion    An HKWorkoutBuilder is used to incrementally create new workouts in the HealthKit database. Samples,
+                events, and metadata may be added to a builder either during a live workout session or to create a
+                workout that occurred in the past. Calling finishWorkoutWithCompletion: will create a new workout
+                with samples, events, and metadata that have been provided.
+ */
+HK_EXTERN API_AVAILABLE(ios(12.0), watchos(5.0))
+@interface HKWorkoutBuilder : NSObject
+
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ @property      device
+ @abstract      The HKDevice to be associated with the workout.
+ */
+@property (copy, nullable, readonly) HKDevice *device;
+
+/*!
+ @property      startDate
+ @abstract      The start date for the workout, as provided by beginCollectionWithStartDate:completion:
+ */
+@property (copy, nullable, readonly) NSDate *startDate;
+
+/*!
+ @property      endDate
+ @abstract      The end date for the workout, as provided by endCollectionWithEndDate:completion:
+ */
+@property (copy, nullable, readonly) NSDate *endDate;
+
+/*!
+ @property      workoutConfiguration
+ @abstract      The configuration for the workout being built.
+ */
+@property (copy, readonly) HKWorkoutConfiguration *workoutConfiguration;
+
+/*!
+ @property      metadata
+ @abstract      The metadata that will be used when the workout is finished.
+ */
+@property (copy, readonly) NSDictionary<NSString *, id> *metadata;
+
+/*!
+ @property      workoutEvents
+ @abstract      Workout events that have been added to the builder.
+ @discussion    New events that are added using addWorkoutEvents:completion: will be appended to this array once the
+                completion is called.
+ */
+@property (copy, readonly) NSArray<HKWorkoutEvent *> *workoutEvents;
+
+/*!
+ @method        initWithHealthStore:configuration:device:
+ @abstract      The designated initializer to create an HKWorkoutBuilder.
+ @discussion    Creates a new HKWorkoutBuilder unconnected to any HKWorkoutSession or any sources of data.
+
+ @param         healthStore     Specifies the HKHealthStore object to use for building the workout. The store is retained
+                                until the builder is finished and a workout has been saved or discarded.
+ @param         configuration   The workout configuration to be used.
+ @param         device          The HKDevice to attach to the resulting HKWorkout.
+ */
+- (instancetype)initWithHealthStore:(HKHealthStore *)healthStore
+                      configuration:(HKWorkoutConfiguration *)configuration
+                             device:(nullable HKDevice *)device;
+
+/*!
+ @method        beginCollectionWithStartDate:error:
+ @abstract      Sets the workout start date and activates the workout builder.
+ @discussion    Calling this method is required before any samples, events or metadata can be added to the builder.
+ 
+ @param         startDate   The start date of the workout.
+ @param         completion  Called once data collection has started or has failed to start.
+ */
+- (void)beginCollectionWithStartDate:(NSDate *)startDate completion:(void(^)(BOOL success, NSError * _Nullable error))completion;
+
+/*!
+ @method        addSamples:completion:
+ @discussion    Adds new samples to the builder instance. This method can be called multiple times to add samples
+                incrementally to the builder. The samples will be saved to the database if they have not already been
+                saved. The constraints of -[HKHealthStore saveObject:withCompletion:] apply to this method as well.
+                The start date of the samples must be later than the start date of the receiver. It is an error to call
+                this method after finishWorkoutWithCompletion: has been called. This operation is performed
+                asynchronously and the completion will be executed on an arbitrary background queue.
+
+ @param         samples     The samples to add to the workout.
+ @param         completion  Block to be called when the insertion is complete. If success is YES, the samples were added
+                            to the builder successfully. If success is NO, error will be non-nil and contain the error
+                            encountered while adding the new samples.
+ */
+- (void)addSamples:(NSArray<HKSample *> *)samples completion:(void(^)(BOOL success, NSError * _Nullable error))completion;
+
+/*!
+ @method        addWorkoutEvents:completion:
+ @discussion    Adds new workout events to the builder instance. This method can be called many times to add workout
+                events incrementally to the builder. It is an error to call this method after
+                finishWorkoutWithCompletion: has been called. This operation is performed asynchronously and the
+                completion will be executed on an arbitrary background queue.
+
+ @param         workoutEvents   The events to add to the builder.
+ @param         completion      Block to be called when the addition of events to the builder is complete. If success is
+                                YES, the events were added to the builder successfully. If success is NO, error will be
+                                non-null and will contain the error encountered during the insertion operation.
+ */
+- (void)addWorkoutEvents:(NSArray<HKWorkoutEvent *> *)workoutEvents completion:(void(^)(BOOL success, NSError * _Nullable error))completion;
+
+/*!
+ @method        addMetadata:completion:
+ @discussion    Adds new metadata to the builder instance. This method can be called more than once; each time the newly
+                provided metadata will be merged with previously added metadata in the same manner as
+                -[NSMutableDictionary addEntriesFromDictionary:]. This operation is performed asynchronously and the
+                completion will be executed on an arbitrary background queue.
+
+ @param         metadata    The metadata to add to the workout.
+ @param         completion  Block to be called when the addition of metadata to the builder is complete. If success is
+                            YES, the metadata has been added to the builder successfully. If success is NO, error will
+                            be non-null and will contain the error encountered during the insertion operation. When an
+                            error occurs, the builder's metadata property will remain unchanged.
+ */
+- (void)addMetadata:(NSDictionary<NSString *, id> *)metadata completion:(void(^)(BOOL success, NSError * _Nullable error))completion;
+
+/*!
+ @method        endCollectionWithEndDate:error:
+ @abstract      Sets the workout end date and deactivates the workout builer.
+ @discussion    Calling this method is required before you finish a workout builder.
+ 
+ @param         endDate     The end date of the workout.
+ @param         completion  Called once data collection has stopped or has failed to stop.
+ */
+- (void)endCollectionWithEndDate:(NSDate *)endDate completion:(void(^)(BOOL success, NSError * _Nullable error))completion;
+
+/*!
+ @method        finishWorkoutWithCompletion:
+ @discussion    Creates and saves an HKWorkout using samples and events that have been added to workout previously.
+ 
+ @param         completion  Block to be called after the HKWorkout object has been created and saved. If success is NO,
+                            then error will be the error encountered during the operation.
+ */
+- (void)finishWorkoutWithCompletion:(void(^)(HKWorkout * _Nullable workout, NSError * _Nullable error))completion;
+
+/*!
+ @method        discardWorkout
+ @discussion    Finishes building the workout and discards ther result instead of saving it. Samples that were added to
+                the workout will not be deleted. Adding samples, events, and metadata to the receiver after
+                discardWorkout has been called is an error.
+ */
+- (void)discardWorkout;
+
+/*!
+ @method        elapsedTimeAtDate:
+ @abstract      The elapsed duration of the workout evaluated at the specified date. The duration does not include
+                periods when the workout was paused, which are the intervals between pause and resume events.
+ */
+- (NSTimeInterval)elapsedTimeAtDate:(NSDate *)date;
+
+/*!
+ @method        statisticsForType:
+ @discussion    Returns an HKStatistics object containing the statistics for all the samples of the given type that
+                have been added to the receiver. If there are no samples of the given type then nil is returned.
+ 
+ @param         quantityType    The quantity type to gather statistics about.
+ */
+- (nullable HKStatistics *)statisticsForType:(HKQuantityType *)quantityType;
+
+/*!
+ @method        seriesBuilderForType:
+ @abstract      Retrieves the associated series builder for the specified type.
+ @discussion    Retrieves, and creates if it does not already exist, the series builder for the specified type. The
+                series constructed with the returned builder will be associated with the workout when it is finished.
+ 
+ @param         seriesType  The series type for which the builder should be retrieved.
+ */
+- (nullable __kindof HKSeriesBuilder *)seriesBuilderForType:(HKSeriesType *)seriesType;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutConfiguration.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutConfiguration.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutConfiguration.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutConfiguration.h	2018-05-31 01:40:30.000000000 -0700
@@ -0,0 +1,59 @@
+//
+//  HKWorkoutConfiguration.h
+//  HealthKit
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <HealthKit/HKMetadata.h>
+#import <HealthKit/HKWorkout.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @enum          HKWorkoutSessionLocationType
+ @abstract      This enumerated type is used to represent the location type of a workout session.
+ @discussion    This value represents whether a workout is performed indoors or outdoors.
+ */
+typedef NS_ENUM(NSInteger, HKWorkoutSessionLocationType) {
+    HKWorkoutSessionLocationTypeUnknown = 1,
+    HKWorkoutSessionLocationTypeIndoor,
+    HKWorkoutSessionLocationTypeOutdoor,
+} API_AVAILABLE(ios(10.0), watchos(2.0));
+
+/*!
+ @class         HKWorkoutConfiguration
+ @abstract      An HKWorkoutConfiguration is an object that can be used to describe the a workout activity.
+ */
+HK_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0))
+@interface HKWorkoutConfiguration : NSObject <NSCopying, NSSecureCoding>
+
+/*!
+ @property      activityType
+ @abstract      Indicates the type of workout for the configuration.
+ */
+@property (assign) HKWorkoutActivityType activityType;
+
+/*!
+ @property      locationType
+ @abstract      Indicates the type of location (indoors vs. outdoors) for the configuration.
+ */
+@property (assign) HKWorkoutSessionLocationType locationType;
+
+/*!
+ @property      swimmingLocationType
+ @abstract      Indicates the type of swimming location (pool vs. open water) where the workout will take place.
+ */
+@property (assign) HKWorkoutSwimmingLocationType swimmingLocationType;
+
+/*!
+ @property      lapLength
+ @abstract      Indicates the length of the pool, when the workout location type is pool.
+ @discussion    This metric represents the length of the pool where the workout takes place. It should be a quantity with
+                a unit representing length.
+ */
+@property (copy, nullable) HKQuantity *lapLength;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutRouteBuilder.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutRouteBuilder.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutRouteBuilder.h	2018-03-14 03:12:28.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutRouteBuilder.h	2018-05-31 01:40:30.000000000 -0700
@@ -17,59 +17,78 @@
 @class CLLocation;
 
 /*!
- @class         HKWorkoutRouteBuilder
- @abstract      An HKWorkoutRouteBuilder is used to generate an HKWorkoutRoute.
- @discussion    This class is intended for generating long-running location data collection such as
-                might be associated with a workout. If the discard method is called, collected data will be deleted.
-                Calling finishRouteWithWorkout:metadata: will stop and complete the route. If the builder is deleted,
-                or the client goes away before calling the finish method, data will be lost.
+ @class              HKWorkoutRouteBuilder
+ @abstract           An HKWorkoutRouteBuilder is used to generate an HKWorkoutRoute.
+ @discussion         This class is intended for generating long-running location data collection such as
+                     might be associated with a workout. If the discard method is called, collected data will be deleted.
+                     Calling finishRouteWithWorkout:metadata: will stop and complete the route. If the builder is deleted,
+                     or the client goes away before calling the finish method, data will be lost.
  */
 HK_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0))
 @interface HKWorkoutRouteBuilder : HKSeriesBuilder
 
 /*!
- @method        initWithHealthStore:device:
- @abstract      The designated initializer to create an HKWorkoutRouteBuilder.
- @discussion    The HKHealthStore is retained during the life of the object for the saving of the series data and final
-                return of the series sample.
+ @method             initWithHealthStore:device:
+ @abstract           The designated initializer to create an HKWorkoutRouteBuilder. If you are using an HKWorkoutBuilder , you
+                     should not create an HKWorkoutRouteBuilder, instead use -[HKWorkoutBuilder seriesBuilderForType:]
+ @discussion         The HKHealthStore is retained during the life of the object for the saving of the series data and final
+                     return of the series sample.
  
- @param healthStore Specifies the HKHealthStore object to use for building the series.
- @param device      The optional device represents the HKDevice from which the data is provided.
+ @param healthStore  Specifies the HKHealthStore object to use for building the series.
+ @param device       The optional device represents the HKDevice from which the data is provided.
  */
 - (instancetype)initWithHealthStore:(HKHealthStore *)healthStore
-                             device:(nullable HKDevice *)device NS_DESIGNATED_INITIALIZER;
+                             device:(nullable HKDevice *)device;
 
 /*!
- @method        insertRouteData:completion:
- @abstract      Associate CLLocation with the receiver.
- @discussion    Use this method to asynchronously add one or more CLLocation to the
-                series. Note that CLLocation may be inserted in any order but will be
-                sorted according to date when the series is finalized.
+ @method             insertRouteData:completion:
+ @abstract           Associate CLLocation with the receiver.
+ @discussion         Use this method to asynchronously add one or more CLLocation to the
+                     series. Note that CLLocation may be inserted in any order but will be
+                     sorted according to date when the series is finalized.
  
- @param routeData  An array of one or more CLLocation.
- @param completion The completion callback handler returns the status of the save. If the completion handler success is
-                   NO, then error is non-nil. An error here is considered fatal and the series builder will be complete.
-                   If data was previously saved, then the HKWorkoutRoute may be retrieved by the
-                   finishRouteWithMetadata: method.
+ @param routeData    An array of one or more CLLocation.
+ @param completion   The completion callback handler returns the status of the save. If the completion handler success is
+                     NO, then error is non-nil. An error here is considered fatal and the series builder will be complete.
+                     If data was previously saved, then the HKWorkoutRoute may be retrieved by the
+                     finishRouteWithMetadata: method.
  */
 - (void)insertRouteData:(NSArray<CLLocation *> *)routeData
              completion:(void(^)(BOOL success, NSError * _Nullable error))completion;
 
 /*!
- @method        finishRouteWithWorkout:Metadata:completion:
- @abstract      Method to stop data collection and return the associated HKWorkoutRoute.
- @discussion    Call this method when the route has been completed. The completion handler will return the saved
-                HKWorkoutRoute. If no series data was added, then workoutRoute will be nil and an error returned. The
-                receiver will be considered invalid afterwards and any further calls to it will result in an error.
+ @method             addMetadata:completion:
+ @discussion         Adds new metadata to the builder instance. This method can be called more than once; each time
+                     the newly provided metadata will be incorporated in the same manner as
+                     -[NSMutableDictionary addEntriesFromDictionary:].
+                     This operation is performed asynchronously and the completion will be executed on an arbitrary
+                     background queue.
  
- @param workout    The HKWorkout object to which the route will be associated. Must be saved to HealthKit
- @param metadata   Optional metadata may be added to associate with the series. Predefined keys are found in
-                   HKMetadata.h, or private NSString keys used by the client are allowed. Acceptable metadata value
-                   types are NSString, NSDate, NSNumber and HKQuantity
- @param completion The completion callback handler returns the saved HKWorkoutRoute object. If workoutRoute is nil, an
-                   error will indicate why the series could not be returned including database inaccessibility during
-                   device lock. Subsequent requests for the HKWorkoutRoute can be made through HKSampleQuery or similar
-                   queries. workoutRoute cannot be associated to another workout.
+ @param metadata     The metadata to add to the builder.
+ @param completion   Block to be called when the addition of metadata to the builder is complete. If success is YES, the
+                     metadata has been added to the builder successfully. If success is NO, error will be non-null and
+                     will contain the error encountered during the insertion operation. When an error occurs, the builder's
+                     metadata will remain unchanged.
+ */
+- (void)addMetadata:(NSDictionary<NSString *, id> *)metadata completion:(void(^)(BOOL success, NSError * _Nullable error))completion;
+
+/*!
+ @method             finishRouteWithWorkout:Metadata:completion:
+ @abstract           Method to stop data collection and return the associated HKWorkoutRoute. If you are using this route
+                     builder with a workout builder, you should never call this method. The route will be finished when you
+                     finish the workout builder.
+ @discussion         Call this method when the route has been completed. The completion handler will return the saved
+ HKWorkoutRoute.     If no series data was added, then workoutRoute will be nil and an error returned. The
+                     receiver will be considered invalid afterwards and any further calls to it will result in an error.
+ 
+ @param workout      The HKWorkout object to which the route will be associated. Must be saved to HealthKit
+ @param metadata     Optional metadata may be added to associate with the series. Predefined keys are found in
+                     HKMetadata.h, or private NSString keys used by the client are allowed. Acceptable metadata value
+                     types are NSString, NSDate, NSNumber and HKQuantity
+ @param completion   The completion callback handler returns the saved HKWorkoutRoute object. If workoutRoute is nil, an
+                     error will indicate why the series could not be returned including database inaccessibility during
+                     device lock. Subsequent requests for the HKWorkoutRoute can be made through HKSampleQuery or similar
+                     queries. workoutRoute cannot be associated to another workout.
  */
 - (void)finishRouteWithWorkout:(HKWorkout *)workout
                       metadata:(nullable NSDictionary<NSString *, id> *)metadata
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutSession.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutSession.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutSession.h	2018-03-14 01:13:13.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutSession.h	2018-05-31 01:40:30.000000000 -0700
@@ -2,14 +2,19 @@
 //  HKWorkoutSession.h
 //  HealthKit
 //
-//  Copyright (c) 2015 Apple. All rights reserved.
+//  Copyright (c) 2015-2018 Apple. All rights reserved.
 //
 
-#import <HealthKit/HKWorkout.h>
+#import <HealthKit/HKLiveWorkoutBuilder.h>
 #import <HealthKit/HKMetadata.h>
+#import <HealthKit/HKWorkout.h>
+#import <HealthKit/HKWorkoutBuilder.h>
+#import <HealthKit/HKWorkoutConfiguration.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class HKHealthStore;
+@class HKLiveWorkoutBuilder;
 @protocol HKWorkoutSessionDelegate;
 
 /*!
@@ -21,62 +26,16 @@
     HKWorkoutSessionStateRunning,
     HKWorkoutSessionStateEnded,
     HKWorkoutSessionStatePaused API_AVAILABLE(watchos(3.0)),
-} API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios);
-
-
-/*!
- @enum          HKWorkoutSessionLocationType
- @abstract      This enumerated type is used to represent the location type of a workout session.
- @discussion    This value represents whether a workout is performed indoors or outdoors.
- */
-typedef NS_ENUM(NSInteger, HKWorkoutSessionLocationType) {
-    HKWorkoutSessionLocationTypeUnknown = 1,
-    HKWorkoutSessionLocationTypeIndoor,
-    HKWorkoutSessionLocationTypeOutdoor,
-} API_AVAILABLE(ios(10.0), watchos(2.0));
-
-
-/*!
- @class         HKWorkoutConfiguration
- @abstract      An HKWorkoutConfiguration is an object that can be used to describe the a workout activity.
- */
-HK_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0))
-@interface HKWorkoutConfiguration : NSObject <NSCopying, NSSecureCoding>
-
-/*!
- @property      activityType
- @abstract      Indicates the type of workout for the configuration.
- */
-@property (assign) HKWorkoutActivityType activityType;
-
-/*!
- @property      locationType
- @abstract      Indicates the type of location (indoors vs. outdoors) for the configuration.
- */
-@property (assign) HKWorkoutSessionLocationType locationType;
-
-/*!
- @property      swimmingLocationType
- @abstract      Indicates the type of swimming location (pool vs. open water) where the workout will take place.
- */
-@property (assign) HKWorkoutSwimmingLocationType swimmingLocationType;
-
-/*!
- @property      lapLength
- @abstract      Indicates the length of the pool, when the workout location type is pool.
- @discussion    This metric represents the length of the pool where the workout takes place. It should be a quantity with
-                a unit representing length.
- */
-@property (copy, nullable) HKQuantity *lapLength;
-
-@end
+    HKWorkoutSessionStatePrepared API_AVAILABLE(watchos(5.0)),
+    HKWorkoutSessionStateStopped API_AVAILABLE(watchos(5.0)),
+} API_AVAILABLE(watchos(2.0)) __IOS_PROHIBITED;
 
 
 /*!
  @class         HKWorkoutSession
  @abstract      An HKWorkoutSession is an object describing the properties of a workout activity session.
  */
-HK_EXTERN API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+HK_EXTERN API_AVAILABLE(watchos(2.0)) __IOS_PROHIBITED
 @interface HKWorkoutSession : NSObject <NSSecureCoding>
 
 /*!
@@ -139,19 +98,99 @@
  @param         locationType    The type of location where the workout will be performed.
  */
 - (instancetype)initWithActivityType:(HKWorkoutActivityType)activityType
-                        locationType:(HKWorkoutSessionLocationType)locationType API_DEPRECATED_WITH_REPLACEMENT("initWithConfiguration:error:", watchos(2.0, 3.0));
+                        locationType:(HKWorkoutSessionLocationType)locationType API_DEPRECATED_WITH_REPLACEMENT("initWithHealthStore:configuration:error:", watchos(2.0, 3.0));
 
 /*!
- @method        initWithConfiguration:
+ @method        initWithConfiguration:error:
+ 
+ @param         workoutConfiguration Configuration object describing the various properties of a workout.
+ @param         error                If the configuration does not specify valid configuration properties, an
+                                     an NSError describing the error is set and nil is returned.
+ */
+- (nullable instancetype)initWithConfiguration:(HKWorkoutConfiguration *)workoutConfiguration error:(NSError **)error API_DEPRECATED_WITH_REPLACEMENT("initWithHealthStore:configuration:error:", watchos(3.0, 5.0));
 
+/*!
+ @method        initWithHealthStore:configuration:error:
+ 
+ @param         healthStore          Specifies the HKHealthStore object to use.
  @param         workoutConfiguration Configuration object describing the various properties of a workout.
  @param         error                If the configuration does not specify valid configuration properties, an
                                      an NSError describing the error is set and nil is returned.
  */
-- (nullable instancetype)initWithConfiguration:(HKWorkoutConfiguration *)workoutConfiguration error:(NSError **)error API_AVAILABLE(watchos(3.0));
+- (nullable instancetype)initWithHealthStore:(HKHealthStore *)healthStore
+                               configuration:(HKWorkoutConfiguration *)workoutConfiguration
+                                       error:(NSError **)error API_AVAILABLE(watchos(5.0));
 
 - (instancetype)init NS_UNAVAILABLE;
 
+/*!
+ @method        prepare
+ @abstract      Prepares the workout session for starting.
+ @discussion    This method will asynchronously prepare the workout session for starting. The state of the workout session
+                will transition to HKWorkoutSessionStatePrepared. A prepared session will put the system in session mode,
+                but will not start the session activity.
+                You might call this methods, for example, prior to displaying a countdown on your application while waiting
+                for the activity to start.
+ */
+- (void)prepare API_AVAILABLE(watchos(5.0));
+
+/*!
+ @method        startActivity
+ @abstract      Starts the workout session activity.
+ @discussion    This method will asynchronously begin the workout session activity. The state of the workout session will
+                transition to HKWorkoutSessionStateRunning. Once a session activity is started the system will be in session
+                mode and sensor algorithms will be applied to generate data for the workout activity.
+ */
+- (void)startActivity API_AVAILABLE(watchos(5.0));
+
+/*!
+ @method        stopActivity
+ @abstract      Stops the workout session activity.
+ @discussion    This method will asynchronously stop the session activity if it is currently running. The state of the workout
+                session will transition to HKWorkoutSessionStateStopped. Once a workout session is stopped, it cannot be reused to
+                start a new workout session. Sensor algorithms will be stopped and no new data will be generated for this session.
+                However, the system will remain in session mode.
+ */
+- (void)stopActivity API_AVAILABLE(watchos(5.0));
+
+/*!
+ @method        end
+ @abstract      Ends the workout session.
+ @discussion    This method will end the session if it is currently running or stopped. The state of the workout session will
+                transition to HKWorkoutSessionStateEnded. Once a workout session is ended, it cannot be reused to start a new
+                workout session. Sensor algorithms will be stopped, no new data will be generated for this session, and the
+                system will exit session mode.
+ */
+- (void)end API_AVAILABLE(watchos(5.0));
+
+/*!
+ @method        pause
+ @abstract      Pauses the workout session.
+ @discussion    This method will pause the session if it is currently running. The state of the workout session
+                will transition to HKWorkoutSessionStatePaused. An HKWorkoutEventTypePause will be generated and
+                delivered to the workout session's delegate.
+ */
+- (void)pause API_AVAILABLE(watchos(5.0));
+
+/*!
+ @method        resume
+ @abstract      Resumes the workout session.
+ @discussion    This method will resume the session if it is currently paused. The state of the workout session
+                will transition to HKWorkoutSessionStateRunning. An HKWorkoutEventTypeResume will be generated and
+                delivered to the workout session's delegate.
+ */
+- (void)resume API_AVAILABLE(watchos(5.0));
+
+/*!
+ @method        associatedWorkoutBuilder
+ @abstract      Retrieves (and creates if necessary) an HKLiveWorkoutBuilder associated with this session.
+ @discussion    A session may have associated with it an HKLiveWorkoutBuilder that will be used to record the workout
+                for this session. This method will return the session's associated builder, creating it if needed.
+                Calling this method more than once will return the previously-created builder. If this session was not
+                initialized with initWithHealthStore:configuration:error:, an exception will be thrown.
+ */
+- (HKLiveWorkoutBuilder *)associatedWorkoutBuilder API_AVAILABLE(watchos(5.0));
+
 @end
 
 
@@ -160,7 +199,7 @@
  @abstract      This protocol should be implemented to be notified when a workout session's state changes.
  @discussion    The methods on this protocol are called on an anonymous serial background queue.
  */
-API_AVAILABLE(watchos(2.0)) API_UNAVAILABLE(ios)
+API_AVAILABLE(watchos(2.0)) __IOS_PROHIBITED
 @protocol HKWorkoutSessionDelegate <NSObject>
 
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HealthKit.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HealthKit.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HealthKit.h	2018-04-27 20:15:00.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HealthKit.h	2018-05-31 01:40:30.000000000 -0700
@@ -2,7 +2,7 @@
 //  HealthKit.h
 //  HealthKit
 //
-//  Copyright (c) 2013-2014 Apple Inc. All rights reserved.
+//  Copyright (c) 2013-2018 Apple Inc. All rights reserved.
 //
 
 #import <HealthKit/HKActivitySummary.h>
@@ -11,20 +11,28 @@
 #import <HealthKit/HKCDADocumentSample.h>
 #import <HealthKit/HKCategorySample.h>
 #import <HealthKit/HKCharacteristicObjects.h>
+#import <HealthKit/HKClinicalRecord.h>
+#import <HealthKit/HKClinicalType.h>
 #import <HealthKit/HKCorrelation.h>
 #import <HealthKit/HKCorrelationQuery.h>
+#import <HealthKit/HKCumulativeQuantitySeriesSample.h>
 #import <HealthKit/HKDefines.h>
 #import <HealthKit/HKDeletedObject.h>
 #import <HealthKit/HKDevice.h>
 #import <HealthKit/HKDocumentQuery.h>
 #import <HealthKit/HKDocumentSample.h>
+#import <HealthKit/HKFHIRResource.h>
 #import <HealthKit/HKHealthStore.h>
+#import <HealthKit/HKLiveWorkoutBuilder.h>
+#import <HealthKit/HKLiveWorkoutDataSource.h>
 #import <HealthKit/HKMetadata.h>
 #import <HealthKit/HKObject.h>
 #import <HealthKit/HKObjectType.h>
 #import <HealthKit/HKObserverQuery.h>
 #import <HealthKit/HKQuantity.h>
 #import <HealthKit/HKQuantitySample.h>
+#import <HealthKit/HKQuantitySeriesSampleBuilder.h>
+#import <HealthKit/HKQuantitySeriesSampleQuery.h>
 #import <HealthKit/HKQuery.h>
 #import <HealthKit/HKSample.h>
 #import <HealthKit/HKSampleQuery.h>
@@ -39,6 +47,8 @@
 #import <HealthKit/HKTypeIdentifiers.h>
 #import <HealthKit/HKUnit.h>
 #import <HealthKit/HKWorkout.h>
+#import <HealthKit/HKWorkoutBuilder.h>
+#import <HealthKit/HKWorkoutConfiguration.h>
 #import <HealthKit/HKWorkoutRoute.h>
 #import <HealthKit/HKWorkoutRouteBuilder.h>
 #import <HealthKit/HKWorkoutRouteQuery.h>

```