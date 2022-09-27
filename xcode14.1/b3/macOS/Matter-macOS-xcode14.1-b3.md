#Matter.framework

``` diff
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRAsyncCallbackWorkQueue.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRAsyncCallbackWorkQueue.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRAsyncCallbackWorkQueue.h	2022-08-29 22:12:44.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRAsyncCallbackWorkQueue.h	2022-09-19 13:51:23.000000000 -0500
@@ -23,22 +23,37 @@
 
 typedef void (^MTRAsyncCallbackReadyHandler)(id context, NSUInteger retryCount);
 
-// How to queue a new work item:
+// MTRAsyncCallbackQueue high level description
+//   The MTRAsyncCallbackQueue was made to call one readyHandler
+//   block at a time asynchronously, and the readyHandler is
+//   expected to start/schedule a task. When the task finishes
+//   asynchronously in the future (at any time, from any queue
+//   or thread), it is expected to ask the workItem object to
+//   either endWork or retryWork.
+
+// Sequence of steps when queuing a work item:
 //   - Create MTRAsyncCallbackQueueWorkItem object
 //   - Create ready handler block (MTRAsyncCallbackReadyHandler)
-//      - block is called when it's the work item's turn to do work
-//      - its body is to do work with the device
+//      - block is called when it's the WorkItem's turn to do work
+//      - its body is to perform a task that is expected to end asynchronously in the future
 //      - at the end of work, call on the work item object:
 //         - endWork for success or failure
 //         - retryWork for temporary failures
-//   - Set the work handler block to the Item object
-//   - Call enqueueWorkItem on the MTRDevice's work queue property
+//   - Set the readyHandler block on the WorkItem object
+//   - Call enqueueWorkItem on a MTRAsyncCallbackQueue
 
 // A serial one-at-a-time queue for performing work items
 @interface MTRAsyncCallbackWorkQueue : NSObject
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
 
+// The context object is only held and passed back as a reference and is opaque to the work queue
+- (instancetype)initWithContext:(id _Nullable)context queue:(dispatch_queue_t)queue;
+
+// Called by the work queue owner to clean up and cancel work items
+- (void)invalidate;
+
+// Work items may be enqueued from any queue or thread
 - (void)enqueueWorkItem:(MTRAsyncCallbackQueueWorkItem *)item;
 
 // TODO: Add a "set concurrency width" method to allow for more than 1 work item at a time
@@ -49,12 +64,17 @@
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
 
+// Both readyHandler and cancelHander will be called on the queue given to initWithQueue
 - (instancetype)initWithQueue:(dispatch_queue_t)queue;
 @property (nonatomic, strong) MTRAsyncCallbackReadyHandler readyHandler;
 @property (nonatomic, strong) dispatch_block_t cancelHandler;
 
-// Called by Cluster object's after async work is done
+// Called by the creater of the work item when async work is done and should
+// be removed from the queue. The work queue will run the next work item.
 - (void)endWork;
+
+// Called by the creater of the work item when async work should be retried.
+// The work queue will call this workItem's readyHandler again.
 - (void)retryWork;
 @end
 
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRAttestationInfo.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRAttestationInfo.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRAttestationInfo.h	1969-12-31 18:00:00.000000000 -0600
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRAttestationInfo.h	2022-09-19 13:51:23.000000000 -0500
@@ -0,0 +1,55 @@
+/**
+ *
+ *    Copyright (c) 2022 Project CHIP Authors
+ *
+ *    Licensed under the Apache License, Version 2.0 (the "License");
+ *    you may not use this file except in compliance with the License.
+ *    You may obtain a copy of the License at
+ *
+ *        http://www.apache.org/licenses/LICENSE-2.0
+ *
+ *    Unless required by applicable law or agreed to in writing, software
+ *    distributed under the License is distributed on an "AS IS" BASIS,
+ *    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
+ *    See the License for the specific language governing permissions and
+ *    limitations under the License.
+ */
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ * Represents information relating to product attestation.
+ *
+ */
+@interface AttestationInfo : NSObject
+
+@property (nonatomic, copy) NSData * challenge;
+
+@property (nonatomic, copy) NSData * nonce;
+
+@property (nonatomic, copy) NSData * elements;
+
+@property (nonatomic, copy) NSData * elementsSignature;
+
+@property (nonatomic, copy) NSData * dac;
+
+@property (nonatomic, copy) NSData * pai;
+
+@property (nonatomic, copy) NSData * certificationDeclaration;
+
+@property (nonatomic, copy) NSData * firmwareInfo;
+
+- (instancetype)initWithChallenge:(NSData *)challenge
+                            nonce:(NSData *)nonce
+                         elements:(NSData *)elements
+                elementsSignature:(NSData *)elementsSignature
+                              dac:(NSData *)dac
+                              pai:(NSData *)pai
+         certificationDeclaration:(NSData *)certificationDeclaration
+                     firmwareInfo:(NSData *)firmwareInfo;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseClusters.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseClusters.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseClusters.h	2022-08-29 22:12:44.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseClusters.h	2022-09-19 04:43:52.000000000 -0500
@@ -12969,23 +12969,24 @@
                                       completionHandler:
                                           (void (^)(NSString * _Nullable value, NSError * _Nullable error))completionHandler;
 
-- (void)readAttributeColorTemperatureWithCompletionHandler:(void (^)(NSNumber * _Nullable value,
-                                                               NSError * _Nullable error))completionHandler;
+- (void)readAttributeColorTemperatureMiredsWithCompletionHandler:(void (^)(NSNumber * _Nullable value,
+                                                                     NSError * _Nullable error))completionHandler;
 /**
  * This API does not support setting autoResubscribe to NO in the
  * MTRSubscribeParams.
  */
-- (void)subscribeAttributeColorTemperatureWithMinInterval:(NSNumber * _Nonnull)minInterval
-                                              maxInterval:(NSNumber * _Nonnull)maxInterval
-                                                   params:(MTRSubscribeParams * _Nullable)params
-                                  subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
-                                            reportHandler:
-                                                (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))reportHandler;
-+ (void)readAttributeColorTemperatureWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
-                                               endpoint:(NSNumber *)endpoint
-                                                  queue:(dispatch_queue_t)queue
-                                      completionHandler:
-                                          (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+- (void)subscribeAttributeColorTemperatureMiredsWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                                    maxInterval:(NSNumber * _Nonnull)maxInterval
+                                                         params:(MTRSubscribeParams * _Nullable)params
+                                        subscriptionEstablished:
+                                            (SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                                  reportHandler:(void (^)(NSNumber * _Nullable value,
+                                                                    NSError * _Nullable error))reportHandler;
++ (void)readAttributeColorTemperatureMiredsWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                                     endpoint:(NSNumber *)endpoint
+                                                        queue:(dispatch_queue_t)queue
+                                            completionHandler:
+                                                (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
 
 - (void)readAttributeColorModeWithCompletionHandler:(void (^)(
                                                         NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
@@ -13792,9 +13793,9 @@
 
 - (void)readAttributeStartUpColorTemperatureMiredsWithCompletionHandler:(void (^)(NSNumber * _Nullable value,
                                                                             NSError * _Nullable error))completionHandler;
-- (void)writeAttributeStartUpColorTemperatureMiredsWithValue:(NSNumber * _Nonnull)value
+- (void)writeAttributeStartUpColorTemperatureMiredsWithValue:(NSNumber * _Nullable)value
                                            completionHandler:(StatusCompletion)completionHandler;
-- (void)writeAttributeStartUpColorTemperatureMiredsWithValue:(NSNumber * _Nonnull)value
+- (void)writeAttributeStartUpColorTemperatureMiredsWithValue:(NSNumber * _Nullable)value
                                                       params:(MTRWriteParams * _Nullable)params
                                            completionHandler:(StatusCompletion)completionHandler;
 /**
@@ -22465,6 +22466,34 @@
     MTREthernetNetworkDiagnosticsPHYRateType400G = 0x09,
 };
 
+typedef NS_ENUM(uint8_t, MTRTimeSynchronizationGranularity) {
+    MTRTimeSynchronizationGranularityNoTimeGranularity = 0x00,
+    MTRTimeSynchronizationGranularityMinutesGranularity = 0x01,
+    MTRTimeSynchronizationGranularitySecondsGranularity = 0x02,
+    MTRTimeSynchronizationGranularityMillisecondsGranularity = 0x03,
+    MTRTimeSynchronizationGranularityMicrosecondsGranularity = 0x04,
+};
+
+typedef NS_ENUM(uint8_t, MTRTimeSynchronizationTimeSource) {
+    MTRTimeSynchronizationTimeSourceNone = 0x00,
+    MTRTimeSynchronizationTimeSourceUnknown = 0x01,
+    MTRTimeSynchronizationTimeSourceAdmin = 0x02,
+    MTRTimeSynchronizationTimeSourceNodeTimeCluster = 0x03,
+    MTRTimeSynchronizationTimeSourceNonFabricSntp = 0x04,
+    MTRTimeSynchronizationTimeSourceNonFabricNtp = 0x05,
+    MTRTimeSynchronizationTimeSourceFabricSntp = 0x06,
+    MTRTimeSynchronizationTimeSourceFabricNtp = 0x07,
+    MTRTimeSynchronizationTimeSourceMixedNtp = 0x08,
+    MTRTimeSynchronizationTimeSourceNonFabricSntpNts = 0x09,
+    MTRTimeSynchronizationTimeSourceNonFabricNtpNts = 0x0A,
+    MTRTimeSynchronizationTimeSourceFabricSntpNts = 0x0B,
+    MTRTimeSynchronizationTimeSourceFabricNtpNts = 0x0C,
+    MTRTimeSynchronizationTimeSourceMixedNtpNts = 0x0D,
+    MTRTimeSynchronizationTimeSourceCloudSource = 0x0E,
+    MTRTimeSynchronizationTimeSourcePtp = 0x0F,
+    MTRTimeSynchronizationTimeSourceGnss = 0x10,
+};
+
 typedef NS_ENUM(uint8_t, MTRAdministratorCommissioningCommissioningWindowStatus) {
     MTRAdministratorCommissioningCommissioningWindowStatusWindowNotOpen = 0x00,
     MTRAdministratorCommissioningCommissioningWindowStatusEnhancedWindowOpen = 0x01,
@@ -22472,9 +22501,9 @@
 };
 
 typedef NS_ENUM(uint8_t, MTRAdministratorCommissioningStatusCode) {
-    MTRAdministratorCommissioningStatusCodeBusy = 0x01,
-    MTRAdministratorCommissioningStatusCodePAKEParameterError = 0x02,
-    MTRAdministratorCommissioningStatusCodeWindowNotOpen = 0x03,
+    MTRAdministratorCommissioningStatusCodeBusy = 0x02,
+    MTRAdministratorCommissioningStatusCodePAKEParameterError = 0x03,
+    MTRAdministratorCommissioningStatusCodeWindowNotOpen = 0x04,
 };
 
 typedef NS_ENUM(uint8_t, MTROperationalCredentialsOperationalCertStatus) {
@@ -23385,4 +23414,12 @@
     MTRTestClusterSimpleBitmapValueC = 0x4,
 };
 
+typedef NS_ENUM(uint8_t, MTRFaultInjectionFaultType) {
+    MTRFaultInjectionFaultTypeUnspecified = 0x00,
+    MTRFaultInjectionFaultTypeSystemFault = 0x01,
+    MTRFaultInjectionFaultTypeInetFault = 0x02,
+    MTRFaultInjectionFaultTypeChipFault = 0x03,
+    MTRFaultInjectionFaultTypeCertFault = 0x04,
+};
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseDevice.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseDevice.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseDevice.h	2022-08-29 22:12:44.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseDevice.h	2022-09-19 04:43:52.000000000 -0500
@@ -30,6 +30,7 @@
  *
  *                MTRAttributePathKey : MTRAttributePath object. Included for attribute value.
  *                MTRCommandPathKey : MTRCommandPath object. Included for command response.
+ *                MTREventPathKey : MTREventPath object. Included for event value.
  *                MTRErrorKey : NSError object. Included to indicate an error.
  *                MTRDataKey: Data-value NSDictionary object.
  *                              Included when there is data and when there is no error.
@@ -67,11 +68,28 @@
  *                MTRDataKey : Data-value NSDictionary object.
  */
 typedef void (^MTRDeviceResponseHandler)(NSArray<NSDictionary<NSString *, id> *> * _Nullable values, NSError * _Nullable error);
+
+/**
+ * Handler for -subscribeWithQueue: attribute and event reports
+ *
+ * @param values This array contains MTRAttributeReport objects for attribute reports, and MTREventReport objects for event reports
+ */
 typedef void (^MTRDeviceReportHandler)(NSArray * values);
 typedef void (^MTRDeviceErrorHandler)(NSError * error);
 
+/**
+ * Handler for subscribeWithQueue: resubscription scheduling notifications.
+ * This will be called when subscription loss is detected.
+ *
+ * @param error An error indicating the reason the subscription has been lost.
+ * @param resubscriptionDelay A delay, in milliseconds, before the next
+ *        automatic resubscription will be attempted.
+ */
+typedef void (^MTRDeviceResubscriptionScheduledHandler)(NSError * error, NSNumber * resubscriptionDelay);
+
 extern NSString * const MTRAttributePathKey;
 extern NSString * const MTRCommandPathKey;
+extern NSString * const MTREventPathKey;
 extern NSString * const MTRDataKey;
 extern NSString * const MTRErrorKey;
 extern NSString * const MTRTypeKey;
@@ -118,15 +136,23 @@
  * instances.  Errors for specific paths, not the whole subscription, will be
  * reported via those objects.
  *
- * errorHandler will be called any time there is an error for the
- * entire subscription (with a non-nil "error"), and terminate the subscription.
+ * errorHandler will be called any time there is an error for the entire
+ * subscription (with a non-nil "error"), and terminate the subscription.  This
+ * will generally not be invoked if auto-resubscription is enabled, unless there
+ * is a fatal error during a resubscription attempt.
  *
  * Both report handlers are not supported over XPC at the moment.
  *
- * subscriptionEstablished block, if not nil, will be called once the
+ * The subscriptionEstablished block, if not nil, will be called once the
  * subscription is established.  This will be _after_ the first (priming) call
  * to both report handlers.  Note that if the MTRSubscribeParams are set to
  * automatically resubscribe this can end up being called more than once.
+ *
+ * The resubscriptionScheduled block, if not nil, will be called if
+ * auto-resubscription is enabled, subscription loss is detected, and a
+ * resubscription is scheduled.  This can be called multiple times in a row
+ * without an intervening subscriptionEstablished call if the resubscription
+ * attempts fail.
  */
 - (void)subscribeWithQueue:(dispatch_queue_t)queue
                 minInterval:(uint16_t)minInterval
@@ -136,7 +162,8 @@
      attributeReportHandler:(MTRDeviceReportHandler _Nullable)attributeReportHandler
          eventReportHandler:(MTRDeviceReportHandler _Nullable)eventReportHandler
                errorHandler:(MTRDeviceErrorHandler)errorHandler
-    subscriptionEstablished:(dispatch_block_t _Nullable)subscriptionEstablishedHandler;
+    subscriptionEstablished:(dispatch_block_t _Nullable)subscriptionEstablishedHandler
+    resubscriptionScheduled:(MTRDeviceResubscriptionScheduledHandler _Nullable)resubscriptionScheduledHandler;
 
 /**
  * Read attribute in a designated attribute path
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCSRInfo.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCSRInfo.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCSRInfo.h	1969-12-31 18:00:00.000000000 -0600
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCSRInfo.h	2022-09-19 13:51:24.000000000 -0500
@@ -0,0 +1,43 @@
+/**
+ *
+ *    Copyright (c) 2022 Project CHIP Authors
+ *
+ *    Licensed under the Apache License, Version 2.0 (the "License");
+ *    you may not use this file except in compliance with the License.
+ *    You may obtain a copy of the License at
+ *
+ *        http://www.apache.org/licenses/LICENSE-2.0
+ *
+ *    Unless required by applicable law or agreed to in writing, software
+ *    distributed under the License is distributed on an "AS IS" BASIS,
+ *    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
+ *    See the License for the specific language governing permissions and
+ *    limitations under the License.
+ */
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ * Represents information relating to NOC CSR.
+ *
+ */
+@interface CSRInfo : NSObject
+
+@property (nonatomic, copy) NSData * nonce;
+
+@property (nonatomic, copy) NSData * elements;
+
+@property (nonatomic, copy) NSData * elementsSignature;
+
+@property (nonatomic, copy) NSData * csr;
+
+- (instancetype)initWithNonce:(NSData *)nonce
+                     elements:(NSData *)elements
+            elementsSignature:(NSData *)elementsSignature
+                          csr:(NSData *)csr;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCertificates.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCertificates.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCertificates.h	2022-09-07 22:55:48.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCertificates.h	2022-09-19 13:51:23.000000000 -0500
@@ -125,6 +125,16 @@
 + (nullable NSData *)generateCertificateSigningRequest:(id<MTRKeypair>)keypair
                                                  error:(NSError * __autoreleasing _Nullable * _Nullable)error;
 
+/**
+ * Convert the given X.509v3 DER encoded certificate to the Matter certificate
+ * format.
+ *
+ * Returns nil if the conversion fails (e.g. if the input data cannot be parsed
+ * as a DER encoded X.509 certificate, or if the certificate cannot be
+ * represented in the Matter certificate format).
+ */
++ (nullable NSData *)convertX509Certificate:(NSData *)x509Certificate;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusterConstants.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusterConstants.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusterConstants.h	2022-08-29 22:12:44.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusterConstants.h	2022-09-19 06:20:38.000000000 -0500
@@ -93,6 +93,7 @@
     MTRClusterAccountLoginID = 0x0000050E,
     MTRClusterElectricalMeasurementID = 0x00000B04,
     MTRClusterTestClusterID = 0xFFF1FC05,
+    MTRClusterFaultInjectionID = 0xFFF1FC06,
 };
 
 #pragma mark - Attributes IDs
@@ -527,6 +528,16 @@
     MTRClusterEthernetNetworkDiagnosticsAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
 
     // Cluster TimeSynchronization attributes
+    MTRClusterTimeSynchronizationAttributeUTCTimeID = 0x00000000,
+    MTRClusterTimeSynchronizationAttributeGranularityID = 0x00000001,
+    MTRClusterTimeSynchronizationAttributeTimeSourceID = 0x00000002,
+    MTRClusterTimeSynchronizationAttributeTrustedTimeNodeIdID = 0x00000003,
+    MTRClusterTimeSynchronizationAttributeDefaultNtpID = 0x00000004,
+    MTRClusterTimeSynchronizationAttributeTimeZoneID = 0x00000005,
+    MTRClusterTimeSynchronizationAttributeDstOffsetID = 0x00000006,
+    MTRClusterTimeSynchronizationAttributeLocalTimeID = 0x00000007,
+    MTRClusterTimeSynchronizationAttributeTimeZoneDatabaseID = 0x00000008,
+    MTRClusterTimeSynchronizationAttributeNtpServerPortID = 0x00000009,
     MTRClusterTimeSynchronizationAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
     MTRClusterTimeSynchronizationAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
     MTRClusterTimeSynchronizationAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
@@ -868,7 +879,7 @@
     MTRClusterColorControlAttributeCurrentYID = 0x00000004,
     MTRClusterColorControlAttributeDriftCompensationID = 0x00000005,
     MTRClusterColorControlAttributeCompensationTextID = 0x00000006,
-    MTRClusterColorControlAttributeColorTemperatureID = 0x00000007,
+    MTRClusterColorControlAttributeColorTemperatureMiredsID = 0x00000007,
     MTRClusterColorControlAttributeColorModeID = 0x00000008,
     MTRClusterColorControlAttributeOptionsID = 0x0000000F,
     MTRClusterColorControlAttributeNumberOfPrimariesID = 0x00000010,
@@ -1356,6 +1367,13 @@
     MTRClusterTestClusterAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
     MTRClusterTestClusterAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
 
+    // Cluster FaultInjection attributes
+    MTRClusterFaultInjectionAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
+    MTRClusterFaultInjectionAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
+    MTRClusterFaultInjectionAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
+    MTRClusterFaultInjectionAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
+    MTRClusterFaultInjectionAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
+
 };
 
 #pragma mark - Commands IDs
@@ -1482,6 +1500,9 @@
     // Cluster EthernetNetworkDiagnostics commands
     MTRClusterEthernetNetworkDiagnosticsCommandResetCountsID = 0x00000000,
 
+    // Cluster TimeSynchronization commands
+    MTRClusterTimeSynchronizationCommandSetUtcTimeID = 0x00000000,
+
     // Cluster AdministratorCommissioning commands
     MTRClusterAdministratorCommissioningCommandOpenCommissioningWindowID = 0x00000000,
     MTRClusterAdministratorCommissioningCommandOpenBasicCommissioningWindowID = 0x00000001,
@@ -1679,6 +1700,10 @@
     MTRClusterTestClusterCommandTestEmitTestEventRequestID = 0x00000014,
     MTRClusterTestClusterCommandTestEmitTestFabricScopedEventRequestID = 0x00000015,
 
+    // Cluster FaultInjection commands
+    MTRClusterFaultInjectionCommandFailAtFaultID = 0x00000000,
+    MTRClusterFaultInjectionCommandFailRandomlyAtFaultID = 0x00000001,
+
 };
 
 #pragma mark - Events IDs
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusters.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusters.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusters.h	2022-08-29 22:12:44.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusters.h	2022-09-19 03:08:39.000000000 -0500
@@ -39,12 +39,12 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)identifyWithParams:(MTRIdentifyClusterIdentifyParams *)params
-            expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+            expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+     expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
          completionHandler:(StatusCompletion)completionHandler;
 - (void)triggerEffectWithParams:(MTRIdentifyClusterTriggerEffectParams *)params
-                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
               completionHandler:(StatusCompletion)completionHandler;
 
 - (NSDictionary<NSString *, id> *)readAttributeIdentifyTimeWithParams:(MTRReadParams * _Nullable)params;
@@ -82,35 +82,35 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)addGroupWithParams:(MTRGroupsClusterAddGroupParams *)params
-            expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+            expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+     expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
          completionHandler:
              (void (^)(MTRGroupsClusterAddGroupResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
 - (void)viewGroupWithParams:(MTRGroupsClusterViewGroupParams *)params
-             expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
           completionHandler:
               (void (^)(MTRGroupsClusterViewGroupResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
 - (void)getGroupMembershipWithParams:(MTRGroupsClusterGetGroupMembershipParams *)params
-                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                    completionHandler:(void (^)(MTRGroupsClusterGetGroupMembershipResponseParams * _Nullable data,
                                          NSError * _Nullable error))completionHandler;
 - (void)removeGroupWithParams:(MTRGroupsClusterRemoveGroupParams *)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:
                 (void (^)(MTRGroupsClusterRemoveGroupResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
 - (void)removeAllGroupsWithParams:(MTRGroupsClusterRemoveAllGroupsParams * _Nullable)params
-                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                 completionHandler:(StatusCompletion)completionHandler;
 - (void)removeAllGroupsWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
                         completionHandler:(StatusCompletion)completionHandler;
 - (void)addGroupIfIdentifyingWithParams:(MTRGroupsClusterAddGroupIfIdentifyingParams *)params
-                         expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                         expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                  expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                       completionHandler:(StatusCompletion)completionHandler;
 
 - (NSDictionary<NSString *, id> *)readAttributeNameSupportWithParams:(MTRReadParams * _Nullable)params;
@@ -141,52 +141,52 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)addSceneWithParams:(MTRScenesClusterAddSceneParams *)params
-            expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+            expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+     expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
          completionHandler:
              (void (^)(MTRScenesClusterAddSceneResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
 - (void)viewSceneWithParams:(MTRScenesClusterViewSceneParams *)params
-             expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
           completionHandler:
               (void (^)(MTRScenesClusterViewSceneResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
 - (void)removeSceneWithParams:(MTRScenesClusterRemoveSceneParams *)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:
                 (void (^)(MTRScenesClusterRemoveSceneResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
 - (void)removeAllScenesWithParams:(MTRScenesClusterRemoveAllScenesParams *)params
-                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                 completionHandler:(void (^)(MTRScenesClusterRemoveAllScenesResponseParams * _Nullable data,
                                       NSError * _Nullable error))completionHandler;
 - (void)storeSceneWithParams:(MTRScenesClusterStoreSceneParams *)params
-              expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+              expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+       expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
            completionHandler:
                (void (^)(MTRScenesClusterStoreSceneResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
 - (void)recallSceneWithParams:(MTRScenesClusterRecallSceneParams *)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:(StatusCompletion)completionHandler;
 - (void)getSceneMembershipWithParams:(MTRScenesClusterGetSceneMembershipParams *)params
-                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                    completionHandler:(void (^)(MTRScenesClusterGetSceneMembershipResponseParams * _Nullable data,
                                          NSError * _Nullable error))completionHandler;
 - (void)enhancedAddSceneWithParams:(MTRScenesClusterEnhancedAddSceneParams *)params
-                    expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                    expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+             expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                  completionHandler:(void (^)(MTRScenesClusterEnhancedAddSceneResponseParams * _Nullable data,
                                        NSError * _Nullable error))completionHandler;
 - (void)enhancedViewSceneWithParams:(MTRScenesClusterEnhancedViewSceneParams *)params
-                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+              expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                   completionHandler:(void (^)(MTRScenesClusterEnhancedViewSceneResponseParams * _Nullable data,
                                         NSError * _Nullable error))completionHandler;
 - (void)copySceneWithParams:(MTRScenesClusterCopySceneParams *)params
-             expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
           completionHandler:
               (void (^)(MTRScenesClusterCopySceneResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
 
@@ -228,40 +228,40 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)offWithParams:(MTROnOffClusterOffParams * _Nullable)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:(StatusCompletion)completionHandler;
 - (void)offWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
             completionHandler:(StatusCompletion)completionHandler;
 - (void)onWithParams:(MTROnOffClusterOnParams * _Nullable)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:(StatusCompletion)completionHandler;
 - (void)onWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
            completionHandler:(StatusCompletion)completionHandler;
 - (void)toggleWithParams:(MTROnOffClusterToggleParams * _Nullable)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:(StatusCompletion)completionHandler;
 - (void)toggleWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
                completionHandler:(StatusCompletion)completionHandler;
 - (void)offWithEffectWithParams:(MTROnOffClusterOffWithEffectParams *)params
-                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
               completionHandler:(StatusCompletion)completionHandler;
 - (void)onWithRecallGlobalSceneWithParams:(MTROnOffClusterOnWithRecallGlobalSceneParams * _Nullable)params
-                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                         completionHandler:(StatusCompletion)completionHandler;
 - (void)onWithRecallGlobalSceneWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
                                 completionHandler:(StatusCompletion)completionHandler;
 - (void)onWithTimedOffWithParams:(MTROnOffClusterOnWithTimedOffParams *)params
-                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+           expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                completionHandler:(StatusCompletion)completionHandler;
 
 - (NSDictionary<NSString *, id> *)readAttributeOnOffWithParams:(MTRReadParams * _Nullable)params;
@@ -349,40 +349,40 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)moveToLevelWithParams:(MTRLevelControlClusterMoveToLevelParams *)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:(StatusCompletion)completionHandler;
 - (void)moveWithParams:(MTRLevelControlClusterMoveParams *)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:(StatusCompletion)completionHandler;
 - (void)stepWithParams:(MTRLevelControlClusterStepParams *)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:(StatusCompletion)completionHandler;
 - (void)stopWithParams:(MTRLevelControlClusterStopParams *)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:(StatusCompletion)completionHandler;
 - (void)moveToLevelWithOnOffWithParams:(MTRLevelControlClusterMoveToLevelWithOnOffParams *)params
-                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                 expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                      completionHandler:(StatusCompletion)completionHandler;
 - (void)moveWithOnOffWithParams:(MTRLevelControlClusterMoveWithOnOffParams *)params
-                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
               completionHandler:(StatusCompletion)completionHandler;
 - (void)stepWithOnOffWithParams:(MTRLevelControlClusterStepWithOnOffParams *)params
-                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
               completionHandler:(StatusCompletion)completionHandler;
 - (void)stopWithOnOffWithParams:(MTRLevelControlClusterStopWithOnOffParams *)params
-                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
               completionHandler:(StatusCompletion)completionHandler;
 - (void)moveToClosestFrequencyWithParams:(MTRLevelControlClusterMoveToClosestFrequencyParams *)params
-                          expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                          expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                   expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                        completionHandler:(StatusCompletion)completionHandler;
 
 - (NSDictionary<NSString *, id> *)readAttributeCurrentLevelWithParams:(MTRReadParams * _Nullable)params;
@@ -657,52 +657,52 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)instantActionWithParams:(MTRActionsClusterInstantActionParams *)params
-                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
               completionHandler:(StatusCompletion)completionHandler;
 - (void)instantActionWithTransitionWithParams:(MTRActionsClusterInstantActionWithTransitionParams *)params
-                               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                             completionHandler:(StatusCompletion)completionHandler;
 - (void)startActionWithParams:(MTRActionsClusterStartActionParams *)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:(StatusCompletion)completionHandler;
 - (void)startActionWithDurationWithParams:(MTRActionsClusterStartActionWithDurationParams *)params
-                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                         completionHandler:(StatusCompletion)completionHandler;
 - (void)stopActionWithParams:(MTRActionsClusterStopActionParams *)params
-              expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+              expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+       expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
            completionHandler:(StatusCompletion)completionHandler;
 - (void)pauseActionWithParams:(MTRActionsClusterPauseActionParams *)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:(StatusCompletion)completionHandler;
 - (void)pauseActionWithDurationWithParams:(MTRActionsClusterPauseActionWithDurationParams *)params
-                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                         completionHandler:(StatusCompletion)completionHandler;
 - (void)resumeActionWithParams:(MTRActionsClusterResumeActionParams *)params
-                expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
              completionHandler:(StatusCompletion)completionHandler;
 - (void)enableActionWithParams:(MTRActionsClusterEnableActionParams *)params
-                expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
              completionHandler:(StatusCompletion)completionHandler;
 - (void)enableActionWithDurationWithParams:(MTRActionsClusterEnableActionWithDurationParams *)params
-                            expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                            expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                     expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                          completionHandler:(StatusCompletion)completionHandler;
 - (void)disableActionWithParams:(MTRActionsClusterDisableActionParams *)params
-                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
               completionHandler:(StatusCompletion)completionHandler;
 - (void)disableActionWithDurationWithParams:(MTRActionsClusterDisableActionWithDurationParams *)params
-                             expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                           completionHandler:(StatusCompletion)completionHandler;
 
 - (NSDictionary<NSString *, id> *)readAttributeActionListWithParams:(MTRReadParams * _Nullable)params;
@@ -737,8 +737,8 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)mfgSpecificPingWithParams:(MTRBasicClusterMfgSpecificPingParams * _Nullable)params
-                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                 completionHandler:(StatusCompletion)completionHandler;
 - (void)mfgSpecificPingWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
@@ -825,18 +825,18 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)queryImageWithParams:(MTROtaSoftwareUpdateProviderClusterQueryImageParams *)params
-              expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+              expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+       expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
            completionHandler:(void (^)(MTROtaSoftwareUpdateProviderClusterQueryImageResponseParams * _Nullable data,
                                  NSError * _Nullable error))completionHandler;
 - (void)applyUpdateRequestWithParams:(MTROtaSoftwareUpdateProviderClusterApplyUpdateRequestParams *)params
-                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                    completionHandler:(void (^)(MTROtaSoftwareUpdateProviderClusterApplyUpdateResponseParams * _Nullable data,
                                          NSError * _Nullable error))completionHandler;
 - (void)notifyUpdateAppliedWithParams:(MTROtaSoftwareUpdateProviderClusterNotifyUpdateAppliedParams *)params
-                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                     completionHandler:(StatusCompletion)completionHandler;
 
 - (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
@@ -865,8 +865,8 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)announceOtaProviderWithParams:(MTROtaSoftwareUpdateRequestorClusterAnnounceOtaProviderParams *)params
-                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                     completionHandler:(StatusCompletion)completionHandler;
 
 - (NSDictionary<NSString *, id> *)readAttributeDefaultOtaProvidersWithParams:(MTRReadParams * _Nullable)params;
@@ -1129,18 +1129,18 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)armFailSafeWithParams:(MTRGeneralCommissioningClusterArmFailSafeParams *)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:(void (^)(MTRGeneralCommissioningClusterArmFailSafeResponseParams * _Nullable data,
                                   NSError * _Nullable error))completionHandler;
 - (void)setRegulatoryConfigWithParams:(MTRGeneralCommissioningClusterSetRegulatoryConfigParams *)params
-                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                     completionHandler:(void (^)(MTRGeneralCommissioningClusterSetRegulatoryConfigResponseParams * _Nullable data,
                                           NSError * _Nullable error))completionHandler;
 - (void)commissioningCompleteWithParams:(MTRGeneralCommissioningClusterCommissioningCompleteParams * _Nullable)params
-                         expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                         expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                  expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                       completionHandler:
                           (void (^)(MTRGeneralCommissioningClusterCommissioningCompleteResponseParams * _Nullable data,
                               NSError * _Nullable error))completionHandler;
@@ -1191,33 +1191,33 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)scanNetworksWithParams:(MTRNetworkCommissioningClusterScanNetworksParams * _Nullable)params
-                expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
              completionHandler:(void (^)(MTRNetworkCommissioningClusterScanNetworksResponseParams * _Nullable data,
                                    NSError * _Nullable error))completionHandler;
 - (void)addOrUpdateWiFiNetworkWithParams:(MTRNetworkCommissioningClusterAddOrUpdateWiFiNetworkParams *)params
-                          expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                          expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                   expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                        completionHandler:(void (^)(MTRNetworkCommissioningClusterNetworkConfigResponseParams * _Nullable data,
                                              NSError * _Nullable error))completionHandler;
 - (void)addOrUpdateThreadNetworkWithParams:(MTRNetworkCommissioningClusterAddOrUpdateThreadNetworkParams *)params
-                            expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                            expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                     expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                          completionHandler:(void (^)(MTRNetworkCommissioningClusterNetworkConfigResponseParams * _Nullable data,
                                                NSError * _Nullable error))completionHandler;
 - (void)removeNetworkWithParams:(MTRNetworkCommissioningClusterRemoveNetworkParams *)params
-                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
               completionHandler:(void (^)(MTRNetworkCommissioningClusterNetworkConfigResponseParams * _Nullable data,
                                     NSError * _Nullable error))completionHandler;
 - (void)connectNetworkWithParams:(MTRNetworkCommissioningClusterConnectNetworkParams *)params
-                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+           expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                completionHandler:(void (^)(MTRNetworkCommissioningClusterConnectNetworkResponseParams * _Nullable data,
                                      NSError * _Nullable error))completionHandler;
 - (void)reorderNetworkWithParams:(MTRNetworkCommissioningClusterReorderNetworkParams *)params
-                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+           expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                completionHandler:(void (^)(MTRNetworkCommissioningClusterNetworkConfigResponseParams * _Nullable data,
                                      NSError * _Nullable error))completionHandler;
 
@@ -1268,8 +1268,8 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)retrieveLogsRequestWithParams:(MTRDiagnosticLogsClusterRetrieveLogsRequestParams *)params
-                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                     completionHandler:(void (^)(MTRDiagnosticLogsClusterRetrieveLogsResponseParams * _Nullable data,
                                           NSError * _Nullable error))completionHandler;
 
@@ -1299,8 +1299,8 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)testEventTriggerWithParams:(MTRGeneralDiagnosticsClusterTestEventTriggerParams *)params
-                    expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                    expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+             expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                  completionHandler:(StatusCompletion)completionHandler;
 
 - (NSDictionary<NSString *, id> *)readAttributeNetworkInterfacesWithParams:(MTRReadParams * _Nullable)params;
@@ -1347,8 +1347,8 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)resetWatermarksWithParams:(MTRSoftwareDiagnosticsClusterResetWatermarksParams * _Nullable)params
-                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                 completionHandler:(StatusCompletion)completionHandler;
 - (void)resetWatermarksWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
@@ -1388,8 +1388,8 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)resetCountsWithParams:(MTRThreadNetworkDiagnosticsClusterResetCountsParams * _Nullable)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:(StatusCompletion)completionHandler;
 - (void)resetCountsWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
@@ -1547,8 +1547,8 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)resetCountsWithParams:(MTRWiFiNetworkDiagnosticsClusterResetCountsParams * _Nullable)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:(StatusCompletion)completionHandler;
 - (void)resetCountsWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
@@ -1606,8 +1606,8 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)resetCountsWithParams:(MTREthernetNetworkDiagnosticsClusterResetCountsParams * _Nullable)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:(StatusCompletion)completionHandler;
 - (void)resetCountsWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
@@ -1748,16 +1748,16 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)openCommissioningWindowWithParams:(MTRAdministratorCommissioningClusterOpenCommissioningWindowParams *)params
-                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                         completionHandler:(StatusCompletion)completionHandler;
 - (void)openBasicCommissioningWindowWithParams:(MTRAdministratorCommissioningClusterOpenBasicCommissioningWindowParams *)params
-                                expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                              completionHandler:(StatusCompletion)completionHandler;
 - (void)revokeCommissioningWithParams:(MTRAdministratorCommissioningClusterRevokeCommissioningParams * _Nullable)params
-                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                     completionHandler:(StatusCompletion)completionHandler;
 - (void)revokeCommissioningWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
@@ -1795,43 +1795,43 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)attestationRequestWithParams:(MTROperationalCredentialsClusterAttestationRequestParams *)params
-                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                    completionHandler:(void (^)(MTROperationalCredentialsClusterAttestationResponseParams * _Nullable data,
                                          NSError * _Nullable error))completionHandler;
 - (void)certificateChainRequestWithParams:(MTROperationalCredentialsClusterCertificateChainRequestParams *)params
-                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                         completionHandler:(void (^)(MTROperationalCredentialsClusterCertificateChainResponseParams * _Nullable data,
                                               NSError * _Nullable error))completionHandler;
 - (void)CSRRequestWithParams:(MTROperationalCredentialsClusterCSRRequestParams *)params
-              expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+              expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+       expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
            completionHandler:(void (^)(MTROperationalCredentialsClusterCSRResponseParams * _Nullable data,
                                  NSError * _Nullable error))completionHandler;
 - (void)addNOCWithParams:(MTROperationalCredentialsClusterAddNOCParams *)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:(void (^)(MTROperationalCredentialsClusterNOCResponseParams * _Nullable data,
                               NSError * _Nullable error))completionHandler;
 - (void)updateNOCWithParams:(MTROperationalCredentialsClusterUpdateNOCParams *)params
-             expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
           completionHandler:(void (^)(MTROperationalCredentialsClusterNOCResponseParams * _Nullable data,
                                 NSError * _Nullable error))completionHandler;
 - (void)updateFabricLabelWithParams:(MTROperationalCredentialsClusterUpdateFabricLabelParams *)params
-                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+              expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                   completionHandler:(void (^)(MTROperationalCredentialsClusterNOCResponseParams * _Nullable data,
                                         NSError * _Nullable error))completionHandler;
 - (void)removeFabricWithParams:(MTROperationalCredentialsClusterRemoveFabricParams *)params
-                expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
              completionHandler:(void (^)(MTROperationalCredentialsClusterNOCResponseParams * _Nullable data,
                                    NSError * _Nullable error))completionHandler;
 - (void)addTrustedRootCertificateWithParams:(MTROperationalCredentialsClusterAddTrustedRootCertificateParams *)params
-                             expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                           completionHandler:(StatusCompletion)completionHandler;
 
 - (NSDictionary<NSString *, id> *)readAttributeNOCsWithParams:(MTRReadParams * _Nullable)params;
@@ -1872,21 +1872,21 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)keySetWriteWithParams:(MTRGroupKeyManagementClusterKeySetWriteParams *)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:(StatusCompletion)completionHandler;
 - (void)keySetReadWithParams:(MTRGroupKeyManagementClusterKeySetReadParams *)params
-              expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+              expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+       expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
            completionHandler:(void (^)(MTRGroupKeyManagementClusterKeySetReadResponseParams * _Nullable data,
                                  NSError * _Nullable error))completionHandler;
 - (void)keySetRemoveWithParams:(MTRGroupKeyManagementClusterKeySetRemoveParams *)params
-                expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
              completionHandler:(StatusCompletion)completionHandler;
 - (void)keySetReadAllIndicesWithParams:(MTRGroupKeyManagementClusterKeySetReadAllIndicesParams *)params
-                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                 expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                      completionHandler:(void (^)(MTRGroupKeyManagementClusterKeySetReadAllIndicesResponseParams * _Nullable data,
                                            NSError * _Nullable error))completionHandler;
 
@@ -2015,8 +2015,8 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)changeToModeWithParams:(MTRModeSelectClusterChangeToModeParams *)params
-                expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
              completionHandler:(StatusCompletion)completionHandler;
 
 - (NSDictionary<NSString *, id> *)readAttributeDescriptionWithParams:(MTRReadParams * _Nullable)params;
@@ -2067,82 +2067,82 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)lockDoorWithParams:(MTRDoorLockClusterLockDoorParams * _Nullable)params
-            expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+            expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+     expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
          completionHandler:(StatusCompletion)completionHandler;
 - (void)unlockDoorWithParams:(MTRDoorLockClusterUnlockDoorParams * _Nullable)params
-              expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+              expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+       expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
            completionHandler:(StatusCompletion)completionHandler;
 - (void)unlockWithTimeoutWithParams:(MTRDoorLockClusterUnlockWithTimeoutParams *)params
-                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+              expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                   completionHandler:(StatusCompletion)completionHandler;
 - (void)setWeekDayScheduleWithParams:(MTRDoorLockClusterSetWeekDayScheduleParams *)params
-                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                    completionHandler:(StatusCompletion)completionHandler;
 - (void)getWeekDayScheduleWithParams:(MTRDoorLockClusterGetWeekDayScheduleParams *)params
-                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                    completionHandler:(void (^)(MTRDoorLockClusterGetWeekDayScheduleResponseParams * _Nullable data,
                                          NSError * _Nullable error))completionHandler;
 - (void)clearWeekDayScheduleWithParams:(MTRDoorLockClusterClearWeekDayScheduleParams *)params
-                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                 expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                      completionHandler:(StatusCompletion)completionHandler;
 - (void)setYearDayScheduleWithParams:(MTRDoorLockClusterSetYearDayScheduleParams *)params
-                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                    completionHandler:(StatusCompletion)completionHandler;
 - (void)getYearDayScheduleWithParams:(MTRDoorLockClusterGetYearDayScheduleParams *)params
-                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                    completionHandler:(void (^)(MTRDoorLockClusterGetYearDayScheduleResponseParams * _Nullable data,
                                          NSError * _Nullable error))completionHandler;
 - (void)clearYearDayScheduleWithParams:(MTRDoorLockClusterClearYearDayScheduleParams *)params
-                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                 expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                      completionHandler:(StatusCompletion)completionHandler;
 - (void)setHolidayScheduleWithParams:(MTRDoorLockClusterSetHolidayScheduleParams *)params
-                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                    completionHandler:(StatusCompletion)completionHandler;
 - (void)getHolidayScheduleWithParams:(MTRDoorLockClusterGetHolidayScheduleParams *)params
-                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                    completionHandler:(void (^)(MTRDoorLockClusterGetHolidayScheduleResponseParams * _Nullable data,
                                          NSError * _Nullable error))completionHandler;
 - (void)clearHolidayScheduleWithParams:(MTRDoorLockClusterClearHolidayScheduleParams *)params
-                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                 expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                      completionHandler:(StatusCompletion)completionHandler;
 - (void)setUserWithParams:(MTRDoorLockClusterSetUserParams *)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:(StatusCompletion)completionHandler;
 - (void)getUserWithParams:(MTRDoorLockClusterGetUserParams *)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:
             (void (^)(MTRDoorLockClusterGetUserResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
 - (void)clearUserWithParams:(MTRDoorLockClusterClearUserParams *)params
-             expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
           completionHandler:(StatusCompletion)completionHandler;
 - (void)setCredentialWithParams:(MTRDoorLockClusterSetCredentialParams *)params
-                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
               completionHandler:(void (^)(MTRDoorLockClusterSetCredentialResponseParams * _Nullable data,
                                     NSError * _Nullable error))completionHandler;
 - (void)getCredentialStatusWithParams:(MTRDoorLockClusterGetCredentialStatusParams *)params
-                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                     completionHandler:(void (^)(MTRDoorLockClusterGetCredentialStatusResponseParams * _Nullable data,
                                           NSError * _Nullable error))completionHandler;
 - (void)clearCredentialWithParams:(MTRDoorLockClusterClearCredentialParams *)params
-                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                 completionHandler:(StatusCompletion)completionHandler;
 
 - (NSDictionary<NSString *, id> *)readAttributeLockStateWithParams:(MTRReadParams * _Nullable)params;
@@ -2333,41 +2333,41 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)upOrOpenWithParams:(MTRWindowCoveringClusterUpOrOpenParams * _Nullable)params
-            expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+            expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+     expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
          completionHandler:(StatusCompletion)completionHandler;
 - (void)upOrOpenWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
                  completionHandler:(StatusCompletion)completionHandler;
 - (void)downOrCloseWithParams:(MTRWindowCoveringClusterDownOrCloseParams * _Nullable)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:(StatusCompletion)completionHandler;
 - (void)downOrCloseWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
                     completionHandler:(StatusCompletion)completionHandler;
 - (void)stopMotionWithParams:(MTRWindowCoveringClusterStopMotionParams * _Nullable)params
-              expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+              expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+       expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
            completionHandler:(StatusCompletion)completionHandler;
 - (void)stopMotionWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
                    completionHandler:(StatusCompletion)completionHandler;
 - (void)goToLiftValueWithParams:(MTRWindowCoveringClusterGoToLiftValueParams *)params
-                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
               completionHandler:(StatusCompletion)completionHandler;
 - (void)goToLiftPercentageWithParams:(MTRWindowCoveringClusterGoToLiftPercentageParams *)params
-                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                    completionHandler:(StatusCompletion)completionHandler;
 - (void)goToTiltValueWithParams:(MTRWindowCoveringClusterGoToTiltValueParams *)params
-                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
               completionHandler:(StatusCompletion)completionHandler;
 - (void)goToTiltPercentageWithParams:(MTRWindowCoveringClusterGoToTiltPercentageParams *)params
-                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                    completionHandler:(StatusCompletion)completionHandler;
 
 - (NSDictionary<NSString *, id> *)readAttributeTypeWithParams:(MTRReadParams * _Nullable)params;
@@ -2445,12 +2445,12 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)barrierControlGoToPercentWithParams:(MTRBarrierControlClusterBarrierControlGoToPercentParams *)params
-                             expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                           completionHandler:(StatusCompletion)completionHandler;
 - (void)barrierControlStopWithParams:(MTRBarrierControlClusterBarrierControlStopParams * _Nullable)params
-                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                    completionHandler:(StatusCompletion)completionHandler;
 - (void)barrierControlStopWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
@@ -2623,21 +2623,21 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)setpointRaiseLowerWithParams:(MTRThermostatClusterSetpointRaiseLowerParams *)params
-                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                    completionHandler:(StatusCompletion)completionHandler;
 - (void)setWeeklyScheduleWithParams:(MTRThermostatClusterSetWeeklyScheduleParams *)params
-                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+              expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                   completionHandler:(StatusCompletion)completionHandler;
 - (void)getWeeklyScheduleWithParams:(MTRThermostatClusterGetWeeklyScheduleParams *)params
-                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+              expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                   completionHandler:(void (^)(MTRThermostatClusterGetWeeklyScheduleResponseParams * _Nullable data,
                                         NSError * _Nullable error))completionHandler;
 - (void)clearWeeklyScheduleWithParams:(MTRThermostatClusterClearWeeklyScheduleParams * _Nullable)params
-                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                     completionHandler:(StatusCompletion)completionHandler;
 - (void)clearWeeklyScheduleWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
@@ -3025,80 +3025,80 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)moveToHueWithParams:(MTRColorControlClusterMoveToHueParams *)params
-             expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
           completionHandler:(StatusCompletion)completionHandler;
 - (void)moveHueWithParams:(MTRColorControlClusterMoveHueParams *)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:(StatusCompletion)completionHandler;
 - (void)stepHueWithParams:(MTRColorControlClusterStepHueParams *)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:(StatusCompletion)completionHandler;
 - (void)moveToSaturationWithParams:(MTRColorControlClusterMoveToSaturationParams *)params
-                    expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                    expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+             expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                  completionHandler:(StatusCompletion)completionHandler;
 - (void)moveSaturationWithParams:(MTRColorControlClusterMoveSaturationParams *)params
-                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+           expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                completionHandler:(StatusCompletion)completionHandler;
 - (void)stepSaturationWithParams:(MTRColorControlClusterStepSaturationParams *)params
-                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+           expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                completionHandler:(StatusCompletion)completionHandler;
 - (void)moveToHueAndSaturationWithParams:(MTRColorControlClusterMoveToHueAndSaturationParams *)params
-                          expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                          expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                   expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                        completionHandler:(StatusCompletion)completionHandler;
 - (void)moveToColorWithParams:(MTRColorControlClusterMoveToColorParams *)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:(StatusCompletion)completionHandler;
 - (void)moveColorWithParams:(MTRColorControlClusterMoveColorParams *)params
-             expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
           completionHandler:(StatusCompletion)completionHandler;
 - (void)stepColorWithParams:(MTRColorControlClusterStepColorParams *)params
-             expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
           completionHandler:(StatusCompletion)completionHandler;
 - (void)moveToColorTemperatureWithParams:(MTRColorControlClusterMoveToColorTemperatureParams *)params
-                          expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                          expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                   expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                        completionHandler:(StatusCompletion)completionHandler;
 - (void)enhancedMoveToHueWithParams:(MTRColorControlClusterEnhancedMoveToHueParams *)params
-                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+              expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                   completionHandler:(StatusCompletion)completionHandler;
 - (void)enhancedMoveHueWithParams:(MTRColorControlClusterEnhancedMoveHueParams *)params
-                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                 completionHandler:(StatusCompletion)completionHandler;
 - (void)enhancedStepHueWithParams:(MTRColorControlClusterEnhancedStepHueParams *)params
-                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                 completionHandler:(StatusCompletion)completionHandler;
 - (void)enhancedMoveToHueAndSaturationWithParams:(MTRColorControlClusterEnhancedMoveToHueAndSaturationParams *)params
-                                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                           expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                                completionHandler:(StatusCompletion)completionHandler;
 - (void)colorLoopSetWithParams:(MTRColorControlClusterColorLoopSetParams *)params
-                expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
              completionHandler:(StatusCompletion)completionHandler;
 - (void)stopMoveStepWithParams:(MTRColorControlClusterStopMoveStepParams *)params
-                expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
              completionHandler:(StatusCompletion)completionHandler;
 - (void)moveColorTemperatureWithParams:(MTRColorControlClusterMoveColorTemperatureParams *)params
-                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                 expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                      completionHandler:(StatusCompletion)completionHandler;
 - (void)stepColorTemperatureWithParams:(MTRColorControlClusterStepColorTemperatureParams *)params
-                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                 expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                      completionHandler:(StatusCompletion)completionHandler;
 
 - (NSDictionary<NSString *, id> *)readAttributeCurrentHueWithParams:(MTRReadParams * _Nullable)params;
@@ -3115,7 +3115,7 @@
 
 - (NSDictionary<NSString *, id> *)readAttributeCompensationTextWithParams:(MTRReadParams * _Nullable)params;
 
-- (NSDictionary<NSString *, id> *)readAttributeColorTemperatureWithParams:(MTRReadParams * _Nullable)params;
+- (NSDictionary<NSString *, id> *)readAttributeColorTemperatureMiredsWithParams:(MTRReadParams * _Nullable)params;
 
 - (NSDictionary<NSString *, id> *)readAttributeColorModeWithParams:(MTRReadParams * _Nullable)params;
 
@@ -3698,17 +3698,17 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)changeChannelWithParams:(MTRChannelClusterChangeChannelParams *)params
-                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
               completionHandler:(void (^)(MTRChannelClusterChangeChannelResponseParams * _Nullable data,
                                     NSError * _Nullable error))completionHandler;
 - (void)changeChannelByNumberWithParams:(MTRChannelClusterChangeChannelByNumberParams *)params
-                         expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                         expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                  expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                       completionHandler:(StatusCompletion)completionHandler;
 - (void)skipChannelWithParams:(MTRChannelClusterSkipChannelParams *)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:(StatusCompletion)completionHandler;
 
 - (NSDictionary<NSString *, id> *)readAttributeChannelListWithParams:(MTRReadParams * _Nullable)params;
@@ -3743,8 +3743,8 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)navigateTargetWithParams:(MTRTargetNavigatorClusterNavigateTargetParams *)params
-                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+           expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                completionHandler:(void (^)(MTRTargetNavigatorClusterNavigateTargetResponseParams * _Nullable data,
                                      NSError * _Nullable error))completionHandler;
 
@@ -3778,8 +3778,8 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)playWithParams:(MTRMediaPlaybackClusterPlayParams * _Nullable)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:
             (void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
 - (void)playWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
@@ -3787,8 +3787,8 @@
              completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
                                    NSError * _Nullable error))completionHandler;
 - (void)pauseWithParams:(MTRMediaPlaybackClusterPauseParams * _Nullable)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:
             (void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
 - (void)pauseWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
@@ -3796,8 +3796,8 @@
               completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
                                     NSError * _Nullable error))completionHandler;
 - (void)stopPlaybackWithParams:(MTRMediaPlaybackClusterStopPlaybackParams * _Nullable)params
-                expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
              completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
                                    NSError * _Nullable error))completionHandler;
 - (void)stopPlaybackWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
@@ -3805,8 +3805,8 @@
                      completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
                                            NSError * _Nullable error))completionHandler;
 - (void)startOverWithParams:(MTRMediaPlaybackClusterStartOverParams * _Nullable)params
-             expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
           completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
                                 NSError * _Nullable error))completionHandler;
 - (void)startOverWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
@@ -3814,8 +3814,8 @@
                   completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
                                         NSError * _Nullable error))completionHandler;
 - (void)previousWithParams:(MTRMediaPlaybackClusterPreviousParams * _Nullable)params
-            expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+            expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+     expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
          completionHandler:
              (void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
 - (void)previousWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
@@ -3823,8 +3823,8 @@
                  completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
                                        NSError * _Nullable error))completionHandler;
 - (void)nextWithParams:(MTRMediaPlaybackClusterNextParams * _Nullable)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:
             (void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
 - (void)nextWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
@@ -3832,8 +3832,8 @@
              completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
                                    NSError * _Nullable error))completionHandler;
 - (void)rewindWithParams:(MTRMediaPlaybackClusterRewindParams * _Nullable)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:
             (void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
 - (void)rewindWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
@@ -3841,8 +3841,8 @@
                completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
                                      NSError * _Nullable error))completionHandler;
 - (void)fastForwardWithParams:(MTRMediaPlaybackClusterFastForwardParams * _Nullable)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
                                   NSError * _Nullable error))completionHandler;
 - (void)fastForwardWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
@@ -3850,18 +3850,18 @@
                     completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
                                           NSError * _Nullable error))completionHandler;
 - (void)skipForwardWithParams:(MTRMediaPlaybackClusterSkipForwardParams *)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
                                   NSError * _Nullable error))completionHandler;
 - (void)skipBackwardWithParams:(MTRMediaPlaybackClusterSkipBackwardParams *)params
-                expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
              completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
                                    NSError * _Nullable error))completionHandler;
 - (void)seekWithParams:(MTRMediaPlaybackClusterSeekParams *)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:
             (void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
 
@@ -3905,26 +3905,26 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)selectInputWithParams:(MTRMediaInputClusterSelectInputParams *)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:(StatusCompletion)completionHandler;
 - (void)showInputStatusWithParams:(MTRMediaInputClusterShowInputStatusParams * _Nullable)params
-                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                 completionHandler:(StatusCompletion)completionHandler;
 - (void)showInputStatusWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
                         completionHandler:(StatusCompletion)completionHandler;
 - (void)hideInputStatusWithParams:(MTRMediaInputClusterHideInputStatusParams * _Nullable)params
-                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                 completionHandler:(StatusCompletion)completionHandler;
 - (void)hideInputStatusWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
                         completionHandler:(StatusCompletion)completionHandler;
 - (void)renameInputWithParams:(MTRMediaInputClusterRenameInputParams *)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:(StatusCompletion)completionHandler;
 
 - (NSDictionary<NSString *, id> *)readAttributeInputListWithParams:(MTRReadParams * _Nullable)params;
@@ -3957,8 +3957,8 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)sleepWithParams:(MTRLowPowerClusterSleepParams * _Nullable)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:(StatusCompletion)completionHandler;
 - (void)sleepWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
@@ -3990,8 +3990,8 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)sendKeyWithParams:(MTRKeypadInputClusterSendKeyParams *)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:
             (void (^)(MTRKeypadInputClusterSendKeyResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
 
@@ -4021,13 +4021,13 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)launchContentWithParams:(MTRContentLauncherClusterLaunchContentParams *)params
-                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
               completionHandler:(void (^)(MTRContentLauncherClusterLaunchResponseParams * _Nullable data,
                                     NSError * _Nullable error))completionHandler;
 - (void)launchURLWithParams:(MTRContentLauncherClusterLaunchURLParams *)params
-             expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
           completionHandler:(void (^)(MTRContentLauncherClusterLaunchResponseParams * _Nullable data,
                                 NSError * _Nullable error))completionHandler;
 
@@ -4066,12 +4066,12 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)selectOutputWithParams:(MTRAudioOutputClusterSelectOutputParams *)params
-                expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
              completionHandler:(StatusCompletion)completionHandler;
 - (void)renameOutputWithParams:(MTRAudioOutputClusterRenameOutputParams *)params
-                expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
              completionHandler:(StatusCompletion)completionHandler;
 
 - (NSDictionary<NSString *, id> *)readAttributeOutputListWithParams:(MTRReadParams * _Nullable)params;
@@ -4104,18 +4104,18 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)launchAppWithParams:(MTRApplicationLauncherClusterLaunchAppParams *)params
-             expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
           completionHandler:(void (^)(MTRApplicationLauncherClusterLauncherResponseParams * _Nullable data,
                                 NSError * _Nullable error))completionHandler;
 - (void)stopAppWithParams:(MTRApplicationLauncherClusterStopAppParams *)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:(void (^)(MTRApplicationLauncherClusterLauncherResponseParams * _Nullable data,
                               NSError * _Nullable error))completionHandler;
 - (void)hideAppWithParams:(MTRApplicationLauncherClusterHideAppParams *)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:(void (^)(MTRApplicationLauncherClusterLauncherResponseParams * _Nullable data,
                               NSError * _Nullable error))completionHandler;
 
@@ -4195,17 +4195,17 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)getSetupPINWithParams:(MTRAccountLoginClusterGetSetupPINParams *)params
-               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
             completionHandler:(void (^)(MTRAccountLoginClusterGetSetupPINResponseParams * _Nullable data,
                                   NSError * _Nullable error))completionHandler;
 - (void)loginWithParams:(MTRAccountLoginClusterLoginParams *)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:(StatusCompletion)completionHandler;
 - (void)logoutWithParams:(MTRAccountLoginClusterLogoutParams * _Nullable)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:(StatusCompletion)completionHandler;
 - (void)logoutWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
@@ -4237,15 +4237,15 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)getProfileInfoCommandWithParams:(MTRElectricalMeasurementClusterGetProfileInfoCommandParams * _Nullable)params
-                         expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                         expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                  expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                       completionHandler:(StatusCompletion)completionHandler;
 - (void)getProfileInfoCommandWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
                           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
                               completionHandler:(StatusCompletion)completionHandler;
 - (void)getMeasurementProfileCommandWithParams:(MTRElectricalMeasurementClusterGetMeasurementProfileCommandParams *)params
-                                expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                              completionHandler:(StatusCompletion)completionHandler;
 
 - (NSDictionary<NSString *, id> *)readAttributeMeasurementTypeWithParams:(MTRReadParams * _Nullable)params;
@@ -4570,22 +4570,22 @@
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
 - (void)testWithParams:(MTRTestClusterClusterTestParams * _Nullable)params
-           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
         completionHandler:(StatusCompletion)completionHandler;
 - (void)testWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
              completionHandler:(StatusCompletion)completionHandler;
 - (void)testNotHandledWithParams:(MTRTestClusterClusterTestNotHandledParams * _Nullable)params
-                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+           expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                completionHandler:(StatusCompletion)completionHandler;
 - (void)testNotHandledWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
                        completionHandler:(StatusCompletion)completionHandler;
 - (void)testSpecificWithParams:(MTRTestClusterClusterTestSpecificParams * _Nullable)params
-                expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
              completionHandler:(void (^)(MTRTestClusterClusterTestSpecificResponseParams * _Nullable data,
                                    NSError * _Nullable error))completionHandler;
 - (void)testSpecificWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
@@ -4593,104 +4593,109 @@
                      completionHandler:(void (^)(MTRTestClusterClusterTestSpecificResponseParams * _Nullable data,
                                            NSError * _Nullable error))completionHandler;
 - (void)testUnknownCommandWithParams:(MTRTestClusterClusterTestUnknownCommandParams * _Nullable)params
-                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                    completionHandler:(StatusCompletion)completionHandler;
 - (void)testUnknownCommandWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
                            completionHandler:(StatusCompletion)completionHandler;
 - (void)testAddArgumentsWithParams:(MTRTestClusterClusterTestAddArgumentsParams *)params
-                    expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                    expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+             expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                  completionHandler:(void (^)(MTRTestClusterClusterTestAddArgumentsResponseParams * _Nullable data,
                                        NSError * _Nullable error))completionHandler;
 - (void)testSimpleArgumentRequestWithParams:(MTRTestClusterClusterTestSimpleArgumentRequestParams *)params
-                             expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                           completionHandler:(void (^)(MTRTestClusterClusterTestSimpleArgumentResponseParams * _Nullable data,
                                                 NSError * _Nullable error))completionHandler;
 - (void)testStructArrayArgumentRequestWithParams:(MTRTestClusterClusterTestStructArrayArgumentRequestParams *)params
-                                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                           expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                                completionHandler:
                                    (void (^)(MTRTestClusterClusterTestStructArrayArgumentResponseParams * _Nullable data,
                                        NSError * _Nullable error))completionHandler;
 - (void)testStructArgumentRequestWithParams:(MTRTestClusterClusterTestStructArgumentRequestParams *)params
-                             expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                           completionHandler:(void (^)(MTRTestClusterClusterBooleanResponseParams * _Nullable data,
                                                 NSError * _Nullable error))completionHandler;
 - (void)testNestedStructArgumentRequestWithParams:(MTRTestClusterClusterTestNestedStructArgumentRequestParams *)params
-                                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                                 completionHandler:(void (^)(MTRTestClusterClusterBooleanResponseParams * _Nullable data,
                                                       NSError * _Nullable error))completionHandler;
 - (void)testListStructArgumentRequestWithParams:(MTRTestClusterClusterTestListStructArgumentRequestParams *)params
-                                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                               completionHandler:(void (^)(MTRTestClusterClusterBooleanResponseParams * _Nullable data,
                                                     NSError * _Nullable error))completionHandler;
 - (void)testListInt8UArgumentRequestWithParams:(MTRTestClusterClusterTestListInt8UArgumentRequestParams *)params
-                                expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                              completionHandler:(void (^)(MTRTestClusterClusterBooleanResponseParams * _Nullable data,
                                                    NSError * _Nullable error))completionHandler;
 - (void)testNestedStructListArgumentRequestWithParams:(MTRTestClusterClusterTestNestedStructListArgumentRequestParams *)params
-                                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       expectedValues:
+                                           (NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                                expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                                     completionHandler:(void (^)(MTRTestClusterClusterBooleanResponseParams * _Nullable data,
                                                           NSError * _Nullable error))completionHandler;
 - (void)testListNestedStructListArgumentRequestWithParams:
             (MTRTestClusterClusterTestListNestedStructListArgumentRequestParams *)params
-                                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                           expectedValues:
+                                               (NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                                    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                                         completionHandler:(void (^)(MTRTestClusterClusterBooleanResponseParams * _Nullable data,
                                                               NSError * _Nullable error))completionHandler;
 - (void)testListInt8UReverseRequestWithParams:(MTRTestClusterClusterTestListInt8UReverseRequestParams *)params
-                               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                             completionHandler:(void (^)(MTRTestClusterClusterTestListInt8UReverseResponseParams * _Nullable data,
                                                   NSError * _Nullable error))completionHandler;
 - (void)testEnumsRequestWithParams:(MTRTestClusterClusterTestEnumsRequestParams *)params
-                    expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                    expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+             expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                  completionHandler:(void (^)(MTRTestClusterClusterTestEnumsResponseParams * _Nullable data,
                                        NSError * _Nullable error))completionHandler;
 - (void)testNullableOptionalRequestWithParams:(MTRTestClusterClusterTestNullableOptionalRequestParams * _Nullable)params
-                               expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                             completionHandler:(void (^)(MTRTestClusterClusterTestNullableOptionalResponseParams * _Nullable data,
                                                   NSError * _Nullable error))completionHandler;
 - (void)testComplexNullableOptionalRequestWithParams:(MTRTestClusterClusterTestComplexNullableOptionalRequestParams *)params
-                                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                      expectedValues:
+                                          (NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                                    completionHandler:
                                        (void (^)(MTRTestClusterClusterTestComplexNullableOptionalResponseParams * _Nullable data,
                                            NSError * _Nullable error))completionHandler;
 - (void)simpleStructEchoRequestWithParams:(MTRTestClusterClusterSimpleStructEchoRequestParams *)params
-                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                         completionHandler:(void (^)(MTRTestClusterClusterSimpleStructResponseParams * _Nullable data,
                                               NSError * _Nullable error))completionHandler;
 - (void)timedInvokeRequestWithParams:(MTRTestClusterClusterTimedInvokeRequestParams * _Nullable)params
-                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                    completionHandler:(StatusCompletion)completionHandler;
 - (void)timedInvokeRequestWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
                            completionHandler:(StatusCompletion)completionHandler;
 - (void)testSimpleOptionalArgumentRequestWithParams:(MTRTestClusterClusterTestSimpleOptionalArgumentRequestParams * _Nullable)params
-                                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                     expectedValues:
+                                         (NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                              expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                                   completionHandler:(StatusCompletion)completionHandler;
 - (void)testEmitTestEventRequestWithParams:(MTRTestClusterClusterTestEmitTestEventRequestParams *)params
-                            expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                            expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                     expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                          completionHandler:(void (^)(MTRTestClusterClusterTestEmitTestEventResponseParams * _Nullable data,
                                                NSError * _Nullable error))completionHandler;
 - (void)testEmitTestFabricScopedEventRequestWithParams:(MTRTestClusterClusterTestEmitTestFabricScopedEventRequestParams *)params
-                                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedDataValueDictionaries
-                                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                        expectedValues:
+                                            (NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                                 expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
                                      completionHandler:
                                          (void (^)(
                                              MTRTestClusterClusterTestEmitTestFabricScopedEventResponseParams * _Nullable data,
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCommandPayloadsObjc.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCommandPayloadsObjc.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCommandPayloadsObjc.h	2022-08-29 22:12:44.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCommandPayloadsObjc.h	2022-09-19 13:51:23.000000000 -0500
@@ -2194,6 +2194,32 @@
 - (instancetype)init;
 - (id)copyWithZone:(nullable NSZone *)zone;
 @end
+@interface MTRTimeSynchronizationClusterSetUtcTimeParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull utcTime;
+
+@property (nonatomic, copy) NSNumber * _Nonnull granularity;
+
+@property (nonatomic, copy) NSNumber * _Nullable timeSource;
+/**
+ * Controls whether the command is a timed command (using Timed Invoke).
+ *
+ * If nil (the default value), a regular invoke is done for commands that do
+ * not require a timed invoke and a timed invoke with some default timed request
+ * timeout is done for commands that require a timed invoke.
+ *
+ * If not nil, a timed invoke is done, with the provided value used as the timed
+ * request timeout.  The value should be chosen small enough to provide the
+ * desired security properties but large enough that it will allow a round-trip
+ * from the sever to the client (for the status response and actual invoke
+ * request) within the timeout window.
+ *
+ */
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
 @interface MTRAdministratorCommissioningClusterOpenCommissioningWindowParams : NSObject <NSCopying>
 
 @property (nonatomic, copy) NSNumber * _Nonnull commissioningTimeout;
@@ -6022,5 +6048,61 @@
 - (instancetype)init;
 - (id)copyWithZone:(nullable NSZone *)zone;
 @end
+@interface MTRFaultInjectionClusterFailAtFaultParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull type;
+
+@property (nonatomic, copy) NSNumber * _Nonnull id;
+
+@property (nonatomic, copy) NSNumber * _Nonnull numCallsToSkip;
+
+@property (nonatomic, copy) NSNumber * _Nonnull numCallsToFail;
+
+@property (nonatomic, copy) NSNumber * _Nonnull takeMutex;
+/**
+ * Controls whether the command is a timed command (using Timed Invoke).
+ *
+ * If nil (the default value), a regular invoke is done for commands that do
+ * not require a timed invoke and a timed invoke with some default timed request
+ * timeout is done for commands that require a timed invoke.
+ *
+ * If not nil, a timed invoke is done, with the provided value used as the timed
+ * request timeout.  The value should be chosen small enough to provide the
+ * desired security properties but large enough that it will allow a round-trip
+ * from the sever to the client (for the status response and actual invoke
+ * request) within the timeout window.
+ *
+ */
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
+@interface MTRFaultInjectionClusterFailRandomlyAtFaultParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull type;
+
+@property (nonatomic, copy) NSNumber * _Nonnull id;
+
+@property (nonatomic, copy) NSNumber * _Nonnull percentage;
+/**
+ * Controls whether the command is a timed command (using Timed Invoke).
+ *
+ * If nil (the default value), a regular invoke is done for commands that do
+ * not require a timed invoke and a timed invoke with some default timed request
+ * timeout is done for commands that require a timed invoke.
+ *
+ * If not nil, a timed invoke is done, with the provided value used as the timed
+ * request timeout.  The value should be chosen small enough to provide the
+ * desired security properties but large enough that it will allow a round-trip
+ * from the sever to the client (for the status response and actual invoke
+ * request) within the timeout window.
+ *
+ */
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRControllerFactory.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRControllerFactory.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRControllerFactory.h	2022-08-29 22:12:44.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRControllerFactory.h	2022-09-19 06:20:38.000000000 -0500
@@ -52,6 +52,12 @@
  */
 @property (nonatomic, copy, nullable) NSArray<NSData *> * paaCerts;
 /*
+ * The Certificate Declaration certificates that are trusted to sign
+ * device attestation information.  Defaults to nil.
+ *
+ */
+@property (nonatomic, copy, nullable) NSArray<NSData *> * cdCerts;
+/*
  * The network port to bind to.  If not specified, an ephemeral port will be
  * used.
  */
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDevice.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDevice.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDevice.h	2022-08-29 22:12:44.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDevice.h	2022-09-19 07:31:16.000000000 -0500
@@ -23,41 +23,61 @@
 @class MTRDeviceController;
 @class MTRAsyncCallbackWorkQueue;
 
-@protocol MTRDeviceSubscriptionDelegate;
+typedef NS_ENUM(NSUInteger, MTRDeviceState) {
+    MTRDeviceStateUnknown = 0,
+    MTRDeviceStateReachable = 1,
+    MTRDeviceStateUnreachable = 2
+};
+
+@protocol MTRDeviceDelegate;
 
 @interface MTRDevice : NSObject
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
 
 /**
+ * TODO: Document usage better
+ *
  * Directly instantiate a MTRDevice with a MTRDeviceController as a shim.
  *
  * All device-specific information would be stored on the device controller, and
  * retrieved when performing actions using a combination of MTRBaseDevice
  * and MTRAsyncCallbackQueue.
  */
-+ (instancetype)deviceWithDeviceID:(uint64_t)deviceID deviceController:(MTRDeviceController *)deviceController;
++ (instancetype)deviceWithNodeID:(uint64_t)nodeID deviceController:(MTRDeviceController *)deviceController;
+
+/**
+ * The current state of the device.
+ *
+ * The three states:
+ *   MTRDeviceStateUnknkown
+ *      Unable to determine the state of the device at the moment.
+ *
+ *   MTRDeviceStateReachable
+ *      Communication with the device is expected to succeed.
+ *
+ *   MTRDeviceStateUnreachable
+ *      The device is currently unreachable.
+ */
+@property (nonatomic, readonly) MTRDeviceState state;
 
 /**
- * Subscribe to receive attribute reports for everything (all endpoints, all
- * clusters, all attributes, all events) on the device.
+ * Set the delegate to receive asynchronous callbacks about the device.
  *
- * The subscriber provides a delegate object conforming to MTRDeviceSubscriptionDelegate
+ * The delegate will be called on the provided queue, for attribute reports, event reports, and device state changes.
  */
-- (void)subscribeWithDelegate:(id<MTRDeviceSubscriptionDelegate>)delegate
-                        queue:(dispatch_queue_t)queue
-                  minInterval:(uint16_t)minInterval
-                  maxInterval:(uint16_t)maxInterval
-                       params:(MTRSubscribeParams * _Nullable)params;
+- (void)setDelegate:(id<MTRDeviceDelegate>)delegate queue:(dispatch_queue_t)queue;
 
 /**
  * Read attribute in a designated attribute path
  *
+ * TODO: Need to document that this returns "the system's best guess" of attribute values.
+ *
  * @return a data-value dictionary of the attribute as described in MTRDeviceResponseHandler
  */
-- (NSDictionary<NSString *, id> *)readAttributeWithEndpointId:(NSNumber * _Nullable)endpointId
-                                                    clusterId:(NSNumber * _Nullable)clusterId
-                                                  attributeId:(NSNumber * _Nullable)attributeId
+- (NSDictionary<NSString *, id> *)readAttributeWithEndpointID:(NSNumber *)endpointID
+                                                    clusterID:(NSNumber *)clusterID
+                                                  attributeID:(NSNumber *)attributeID
                                                        params:(MTRReadParams * _Nullable)params;
 
 /**
@@ -66,20 +86,25 @@
  * @param value       A data-value NSDictionary object as described in
  *                    MTRDeviceResponseHandler.
  *
- * @param expectedValueIntervalMs  interval that the write value is assumed to hold true before actual interaction happens. This
- * value will be clamped to timeoutMs.
+ * @param expectedValueInterval  maximum interval in milliseconds during which reads of the attribute will return the value being
+ * written. This value will be clamped to timeoutMs
  *
- * @param timeoutMs   timeout in milliseconds for timed write, or nil.
- *
- *                    Received values are an NSArray object with response-value element as described in
- *                    readAttributeWithEndpointId:clusterId:attributeId:clientQueue:completion:.
- */
-- (void)writeAttributeWithEndpointId:(NSNumber *)endpointId
-                           clusterId:(NSNumber *)clusterId
-                         attributeId:(NSNumber *)attributeId
+ * TODO: document that -readAttribute... will return the expected value for the [endpoint,cluster,attribute] until one of the
+ * following:
+ *  1. Another write for the same attribute happens.
+ *  2. expectedValueIntervalMs (clamped) expires. Need to figure out phrasing here.
+ *  3. We succeed at writing the attribute.
+ *  4. We fail at writing the attribute and give up on the write
+ *
+ * @param timeout   timeout in milliseconds for timed write, or nil.
+ * TODO: make timeout arguments uniform
+ */
+- (void)writeAttributeWithEndpointID:(NSNumber *)endpointID
+                           clusterID:(NSNumber *)clusterID
+                         attributeID:(NSNumber *)attributeID
                                value:(id)value
-               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
-                   timedWriteTimeout:(NSNumber * _Nullable)timeoutMs;
+               expectedValueInterval:(NSNumber *)expectedValueInterval
+                   timedWriteTimeout:(NSNumber * _Nullable)timeout;
 
 /**
  * Invoke a command with a designated command path
@@ -92,61 +117,55 @@
  * @param expectedValues  array of dictionaries containing the expected values in the same format as
  *                       attribute read completion handler. Requires MTRAttributePathKey values.
  *                       See MTRDeviceResponseHandler definition for dictionary details.
+ * TODO: document better the expectedValues is how this command is expected to change attributes when read, and that the next
+ * readAttribute will get these values
  *
- * @param expectedValueIntervalMs  interval that the write value is assumed to hold true before actual interaction happens. This
- * value will be clamped to timeoutMs.
+ * @param expectedValueInterval  maximum interval in milliseconds during which reads of the attribute will return the value being
+ * written. This value will be clamped to timeout
  *
- * @param timeoutMs   timeout in milliseconds for timed invoke, or nil.
+ * @param timeout   timeout in milliseconds for timed invoke, or nil.
  *
  * @param completion  response handler will receive either values or error.
  */
-- (void)invokeCommandWithEndpointId:(NSNumber *)endpointId
-                          clusterId:(NSNumber *)clusterId
-                          commandId:(NSNumber *)commandId
+- (void)invokeCommandWithEndpointID:(NSNumber *)endpointID
+                          clusterID:(NSNumber *)clusterID
+                          commandID:(NSNumber *)commandID
                       commandFields:(id)commandFields
-                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
-              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
-                 timedInvokeTimeout:(NSNumber * _Nullable)timeoutMs
+                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedValues
+              expectedValueInterval:(NSNumber * _Nullable)expectedValueInterval
+                 timedInvokeTimeout:(NSNumber * _Nullable)timeout
                         clientQueue:(dispatch_queue_t)clientQueue
                          completion:(MTRDeviceResponseHandler)completion;
 
 @end
 
-@protocol MTRDeviceSubscriptionDelegate <NSObject>
+@protocol MTRDeviceDelegate <NSObject>
 @required
 /**
- * subscriptionEstablished
+ * device:stateChanged:
  *
- * Called once the subscription is established.  This will
- * be _after_ the first (priming) call to both report callbacks.
+ * @param state The current state of the device
  */
-- (void)subscriptionEstablished;
+- (void)device:(MTRDevice *)device stateChanged:(MTRDeviceState)state;
 
 /**
- * subscriptionReceivedAttributeReport:
+ * device:receivedAttributeReport:
  *
  * Notifies delegate of attribute reports from the MTRDevice
  *
  * @param attributeReport  An array of response-value objects as described in MTRDeviceResponseHandler
  */
-- (void)subscriptionReceivedAttributeReport:(NSArray *)attributeReport;
+- (void)device:(MTRDevice *)device receivedAttributeReport:(NSArray<NSDictionary<NSString *, id> *> *)attributeReport;
 
 /**
  * subscriptionReceivedEventReport:
  *
  * Notifies delegate of event reports from the MTRDevice
  *
- * @param eventReport  An array of MTREventReport objects
+ * @param eventReport  An array of response-value objects as described in MTRDeviceResponseHandler
  */
-- (void)subscriptionReceivedEventReport:(NSArray *)eventReport;
+- (void)device:(MTRDevice *)device receivedEventReport:(NSArray<NSDictionary<NSString *, id> *> *)eventReport;
 
-/**
- * subscriptionEndedWithError:
- *
- * Called any time there is an error for the
- * entire subscription (with a non-nil "error"), and terminate the subscription
- */
-- (void)subscriptionEndedWithError:(NSError *)error;
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDeviceAttestationDelegate.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDeviceAttestationDelegate.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDeviceAttestationDelegate.h	2022-08-29 22:12:44.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDeviceAttestationDelegate.h	2022-09-19 13:51:22.000000000 -0500
@@ -21,12 +21,48 @@
 
 @class MTRDeviceController;
 
+@interface MTRDeviceAttestationDeviceInfo : NSObject
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+@property (nonatomic, readonly) NSData * dacCertificate;
+@property (nonatomic, readonly) NSData * dacPAICertificate;
+@property (nonatomic, readonly, nullable) NSData * certificateDeclaration;
+@end
+
 /**
  * The protocol definition for the MTRDeviceAttestationDelegate
  *
  * All delegate methods will be called on the callers queue.
  */
 @protocol MTRDeviceAttestationDelegate <NSObject>
+@optional
+/**
+ * Only one of the following delegate callbacks should be implemented.
+ *
+ * If -deviceAttestation:failedForDevice:error: is implemented, then it will be called when device
+ * attestation fails, and the client can decide to continue or stop the commissioning.
+ *
+ * If -deviceAttestation:completedForDevice:attestationDeviceInfo:error: is implemented, then it
+ * will always be called when device attestation completes.
+ */
+
+/**
+ * Notify the delegate when device attestation completed with device info for additional verification. If
+ * this callback is implemented, continueCommissioningDevice on MTRDeviceController is expected
+ * to be called if commisioning should continue.
+ *
+ * This allows the delegate to stop commissioning after examining the device info (DAC, PAI, CD).
+ *
+ * @param controller Controller corresponding to the commissioning process
+ * @param device Handle of device being commissioned
+ * @param attestationDeviceInfo Attestation information for the device
+ * @param error NSError representing the error code on attestation failure. Nil if success.
+ */
+- (void)deviceAttestation:(MTRDeviceController *)controller
+       completedForDevice:(void *)device
+    attestationDeviceInfo:(MTRDeviceAttestationDeviceInfo *)attestationDeviceInfo
+                    error:(NSError * _Nullable)error;
+
 /**
  * Notify the delegate when device attestation fails
  *
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDeviceController.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDeviceController.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDeviceController.h	2022-09-04 23:38:50.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDeviceController.h	2022-09-19 13:51:23.000000000 -0500
@@ -17,6 +17,7 @@
 
 #import <Foundation/Foundation.h>
 
+#import <Matter/MTRNOCChainIssuer.h>
 #import <Matter/MTROnboardingPayloadParser.h>
 
 @class MTRBaseDevice;
@@ -120,6 +121,37 @@
 - (void)setPairingDelegate:(id<MTRDevicePairingDelegate>)delegate queue:(dispatch_queue_t)queue;
 
 /**
+ * Sets this MTRDeviceController to use the given issuer for issuing operational certs. By default, the MTRDeviceController uses an
+ * internal issuer.
+ *
+ * When a nocChainIssuer is set, the device commissioner will delegate verification to the chip::Credentials::PartialDACVerifier so
+ * that DAC chain and CD validation can be performed by custom code triggered by MTRNOCChainIssuer.onNOCChainGenerationNeeded().
+ * Otherwise, the device commissioner uses the chip::Credentials::DefaultDACVerifier
+ *
+ * @param[in] nocChainIssuer the NOC Chain issuer to use for issuer operational certs
+ *
+ * @param[in] queue The queue on which the callbacks will be delivered
+ */
+- (void)setNocChainIssuer:(id<MTRNOCChainIssuer>)nocChainIssuer queue:(dispatch_queue_t)queue;
+
+/**
+ * Return the attestation challenge for the secure session of the device being commissioned.
+ *
+ * Attempts to retrieve the attestation challenge for a commissionee with the given Device ID.
+ * Returns nil if given Device ID does not match an active commissionee, or if a Secure Session is not availale.
+ */
+- (nullable NSData *)fetchAttestationChallengeForDeviceId:(uint64_t)deviceId;
+
+/**
+ * Compute a PASE verifier and passcode ID for the desired setup pincode.
+ *
+ * @param[in] setupPincode    The desired PIN code to use
+ * @param[in] iterations      The number of iterations to use when generating the verifier
+ * @param[in] salt            The 16-byte salt for verifier computation
+ */
+- (nullable NSData *)computePaseVerifier:(uint32_t)setupPincode iterations:(uint32_t)iterations salt:(NSData *)salt;
+
+/**
  * Shutdown the controller. Calls to shutdown after the first one are NO-OPs.
  */
 - (void)shutdown;
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRError.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRError.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRError.h	2022-09-07 23:03:00.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRError.h	2022-09-19 06:20:38.000000000 -0500
@@ -23,12 +23,15 @@
 FOUNDATION_EXPORT NSErrorDomain const MTRInteractionErrorDomain;
 
 /**
- * ChipErrorDomain contains errors caused by data processing the framework
+ * MTRErrorDomain contains errors caused by data processing the framework
  * itself is performing.  These can be caused by invalid values provided to a
  * framework API, failure to decode an incoming message, and so forth.
  *
- * Errors reported by the other side of a Matter interaction use
- * MTRInteractionErrorDomain instead.
+ * This error domain also contains errors that are communicated via success
+ * responses from a server but mapped to an error on the client.
+ *
+ * Errors reported by the server side of a Matter interaction via the normal
+ * Matter error-reporting mechanisms use MTRInteractionErrorDomain instead.
  */
 // clang-format off
 typedef NS_ERROR_ENUM(MTRErrorDomain, MTRErrorCode){
@@ -51,6 +54,11 @@
     MTRErrorCodeIntegrityCheckFailed = 8,
     MTRErrorCodeTimeout              = 9,
     MTRErrorCodeBufferTooSmall       = 10,
+    /**
+     * MTRErrorCodeFabricExists is returned when trying to commission a device
+     * into a fabric when it's already part of that fabric.
+     */
+    MTRErrorCodeFabricExists         = 11,
 };
 // clang-format on
 
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRNOCChainIssuer.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRNOCChainIssuer.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRNOCChainIssuer.h	1969-12-31 18:00:00.000000000 -0600
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRNOCChainIssuer.h	2022-09-19 13:51:23.000000000 -0500
@@ -0,0 +1,53 @@
+/**
+ *
+ *    Copyright (c) 2022 Project CHIP Authors
+ *
+ *    Licensed under the Apache License, Version 2.0 (the "License");
+ *    you may not use this file except in compliance with the License.
+ *    You may obtain a copy of the License at
+ *
+ *        http://www.apache.org/licenses/LICENSE-2.0
+ *
+ *    Unless required by applicable law or agreed to in writing, software
+ *    distributed under the License is distributed on an "AS IS" BASIS,
+ *    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
+ *    See the License for the specific language governing permissions and
+ *    limitations under the License.
+ */
+
+#import <Foundation/Foundation.h>
+
+#import <Matter/MTRAttestationInfo.h>
+#import <Matter/MTRCSRInfo.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef void (^MTRNOCChainGenerationCompleteHandler)(NSData * operationalCertificate, NSData * intermediateCertificate,
+    NSData * rootCertificate, NSData * _Nullable ipk, NSNumber * _Nullable adminSubject, NSError * __autoreleasing * error);
+
+@protocol MTRNOCChainIssuer <NSObject>
+@required
+
+/**
+ * @brief When a MTRNOCChainIssuer is set for the MTRDeviceController, then onNOCChainGenerationNeeded will be
+ * called when the NOC CSR needs to be signed. This allows for custom credentials issuer
+ * implementations, for example, when a proprietary cloud API will perform the CSR signing.
+
+ * The commissioning workflow will stop upon the onNOCChainGenerationNeeded callback and
+ * resume once onNOCChainGenerationComplete is called
+
+ * The following fields MUST be passed to onNOCChainGenerationComplete with non-nil values:
+ * rootCertificate, intermediateCertificate, operationalCertificate.
+ * If ipk and adminSubject are passed, then they will be used in
+ * the AddNOC command sent to the commissionee. If they are not passed, then the values
+ * provided in the MTRDeviceController initialization will be used.
+ *
+ * All csr and attestation fields are provided to allow for custom attestestation checks.
+ */
+- (void)onNOCChainGenerationNeeded:(CSRInfo *)csrInfo
+                   attestationInfo:(AttestationInfo *)attestationInfo
+      onNOCChainGenerationComplete:(MTRNOCChainGenerationCompleteHandler)onNOCChainGenerationComplete;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAProviderDelegate.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAProviderDelegate.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAProviderDelegate.h	2022-08-29 22:12:44.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAProviderDelegate.h	2022-09-19 03:08:39.000000000 -0500
@@ -28,50 +28,68 @@
 @protocol MTROTAProviderDelegate <NSObject>
 @required
 /**
- * Notify the delegate when query image command is received
- *
+ * Notify the delegate when the query image command is received from some node.
+ * The controller identifies the fabric the node is on, and the nodeID
+ * identifies the node within that fabric.
  */
-- (void)handleQueryImage:(MTROtaSoftwareUpdateProviderClusterQueryImageParams *)params
-       completionHandler:(void (^)(MTROtaSoftwareUpdateProviderClusterQueryImageResponseParams * _Nullable data,
-                             NSError * _Nullable error))completionHandler;
+- (void)handleQueryImageForNodeID:(NSNumber *)nodeID
+                       controller:(MTRDeviceController *)controller
+                           params:(MTROtaSoftwareUpdateProviderClusterQueryImageParams *)params
+                completionHandler:(void (^)(MTROtaSoftwareUpdateProviderClusterQueryImageResponseParams * _Nullable data,
+                                      NSError * _Nullable error))completionHandler;
 
 /**
- * Notify the delegate when apply update request command is received
- *
+ * Notify the delegate when the apply update request command is received from
+ * some node.  The controller identifies the fabric the node is on, and the
+ * nodeID identifies the node within that fabric.
  */
-- (void)handleApplyUpdateRequest:(MTROtaSoftwareUpdateProviderClusterApplyUpdateRequestParams *)params
-               completionHandler:(void (^)(MTROtaSoftwareUpdateProviderClusterApplyUpdateResponseParams * _Nullable data,
-                                     NSError * _Nullable error))completionHandler;
+- (void)handleApplyUpdateRequestForNodeID:(NSNumber *)nodeID
+                               controller:(MTRDeviceController *)controller
+                                   params:(MTROtaSoftwareUpdateProviderClusterApplyUpdateRequestParams *)params
+                        completionHandler:(void (^)(MTROtaSoftwareUpdateProviderClusterApplyUpdateResponseParams * _Nullable data,
+                                              NSError * _Nullable error))completionHandler;
 
 /**
- * Notify the delegate when notify update applied command is received
- *
+ * Notify the delegate when the notify update applied command is received from
+ * some node.  The controller identifies the fabric the node is on, and the
+ * nodeID identifies the node within that fabric.
  */
-- (void)handleNotifyUpdateApplied:(MTROtaSoftwareUpdateProviderClusterNotifyUpdateAppliedParams *)params
-                completionHandler:(StatusCompletion)completionHandler;
+- (void)handleNotifyUpdateAppliedForNodeID:(NSNumber *)nodeID
+                                controller:(MTRDeviceController *)controller
+                                    params:(MTROtaSoftwareUpdateProviderClusterNotifyUpdateAppliedParams *)params
+                         completionHandler:(StatusCompletion)completionHandler;
 
 /**
- * Notify the delegate when a BDX Session starts
- *
+ * Notify the delegate when a BDX Session starts for some node.  The controller
+ * identifies the fabric the node is on, and the nodeID identifies the node
+ * within that fabric.
  */
-- (void)handleBDXTransferSessionBegin:(NSString * _Nonnull)fileDesignator
-                               offset:(NSNumber * _Nonnull)offset
-                    completionHandler:(void (^)(NSError * error))completionHandler;
+- (void)handleBDXTransferSessionBeginForNodeID:(NSNumber *)nodeID
+                                    controller:(MTRDeviceController *)controller
+                                fileDesignator:(NSString *)fileDesignator
+                                        offset:(NSNumber *)offset
+                             completionHandler:(void (^)(NSError * error))completionHandler;
 
 /**
- * Notify the delegate when a BDX Session ends
- *
+ * Notify the delegate when a BDX Session ends for some node.  The controller
+ * identifies the fabric the node is on, and the nodeID identifies the node
+ * within that fabric.
  */
-- (void)handleBDXTransferSessionEnd:(NSError * _Nullable)error;
+- (void)handleBDXTransferSessionEndForNodeID:(NSNumber *)nodeID
+                                  controller:(MTRDeviceController *)controller
+                                       error:(NSError * _Nullable)error;
 
 /**
- * Notify the delegate when a BDX Query message has been received
- *
+ * Notify the delegate when a BDX Query message has been received for some node.
+ * The controller identifies the fabric the node is on, and the nodeID
+ * identifies the node within that fabric.
  */
-- (void)handleBDXQuery:(NSNumber * _Nonnull)blockSize
-            blockIndex:(NSNumber * _Nonnull)blockIndex
-           bytesToSkip:(NSNumber * _Nonnull)bytesToSkip
-     completionHandler:(void (^)(NSData * _Nullable data, BOOL isEOF))completionHandler;
+- (void)handleBDXQueryForNodeID:(NSNumber *)nodeID
+                     controller:(MTRDeviceController *)controller
+                      blockSize:(NSNumber *)blockSize
+                     blockIndex:(NSNumber *)blockIndex
+                    bytesToSkip:(NSNumber *)bytesToSkip
+              completionHandler:(void (^)(NSData * _Nullable data, BOOL isEOF))completionHandler;
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROnboardingPayloadParser.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROnboardingPayloadParser.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROnboardingPayloadParser.h	2022-08-29 22:12:44.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROnboardingPayloadParser.h	2022-09-19 13:51:23.000000000 -0500
@@ -24,14 +24,12 @@
 typedef NS_ENUM(NSUInteger, MTROnboardingPayloadType) {
     MTROnboardingPayloadTypeQRCode = 0,
     MTROnboardingPayloadTypeManualCode,
-    MTROnboardingPayloadTypeNFC,
-    MTROnboardingPayloadTypeAdmin,
+    MTROnboardingPayloadTypeNFC
 };
 
 @interface MTROnboardingPayloadParser : NSObject
 
 + (nullable MTRSetupPayload *)setupPayloadForOnboardingPayload:(NSString *)onboardingPayload
-                                                        ofType:(MTROnboardingPayloadType)type
                                                          error:(NSError * __autoreleasing *)error;
 
 @end
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRSetupPayload.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRSetupPayload.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRSetupPayload.h	2022-08-29 22:12:44.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRSetupPayload.h	2022-09-19 13:51:23.000000000 -0500
@@ -49,7 +49,7 @@
 @property (nonatomic, copy) NSString * stringValue;
 @end
 
-@interface MTRSetupPayload : NSObject
+@interface MTRSetupPayload : NSObject <NSSecureCoding>
 
 @property (nonatomic, copy) NSNumber * version;
 @property (nonatomic, copy) NSNumber * vendorID;
@@ -61,7 +61,7 @@
  *
  * Otherwise its value is made up of the MTRDiscoveryCapabilities flags.
  */
-@property (nonatomic, assign, nullable) NSNumber * rendezvousInformation;
+@property (nonatomic, copy, nullable) NSNumber * rendezvousInformation;
 @property (nonatomic, copy) NSNumber * discriminator;
 @property (nonatomic, assign) BOOL hasShortDiscriminator;
 @property (nonatomic, copy) NSNumber * setUpPINCode;
@@ -73,6 +73,10 @@
  * Generate a random Matter-valid setup PIN.
  */
 + (NSUInteger)generateRandomPIN;
+
+/** Get 11 digit manual entry code from the setup payload. */
+- (nullable NSString *)manualEntryCode;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRStructsObjc.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRStructsObjc.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRStructsObjc.h	2022-08-29 22:12:44.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRStructsObjc.h	2022-09-19 03:36:28.000000000 -0500
@@ -449,6 +449,24 @@
 - (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
+@interface MTRTimeSynchronizationClusterDstOffsetType : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull offset;
+@property (nonatomic, copy) NSNumber * _Nonnull validStarting;
+@property (nonatomic, copy) NSNumber * _Nonnull validUntil;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
+
+@interface MTRTimeSynchronizationClusterTimeZoneType : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull offset;
+@property (nonatomic, copy) NSNumber * _Nonnull validAt;
+@property (nonatomic, copy) NSString * _Nullable name;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
+
 @interface MTRBridgedDeviceBasicClusterStartUpEvent : NSObject <NSCopying>
 @property (nonatomic, copy) NSNumber * _Nonnull softwareVersion;
 
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/Matter.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/Matter.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/Matter.h	2022-08-29 22:12:44.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Matter.framework/Headers/Matter.h	2022-09-19 13:51:23.000000000 -0500
@@ -18,9 +18,11 @@
 #import <Foundation/Foundation.h>
 
 #import <Matter/MTRAsyncCallbackWorkQueue.h>
+#import <Matter/MTRAttestationInfo.h>
 #import <Matter/MTRAttributeCacheContainer.h>
 #import <Matter/MTRBaseClusters.h>
 #import <Matter/MTRBaseDevice.h>
+#import <Matter/MTRCSRInfo.h>
 #import <Matter/MTRCertificates.h>
 #import <Matter/MTRCluster.h>
 #import <Matter/MTRClusterConstants.h>
@@ -37,6 +39,7 @@
 #import <Matter/MTRError.h>
 #import <Matter/MTRKeypair.h>
 #import <Matter/MTRManualSetupPayloadParser.h>
+#import <Matter/MTRNOCChainIssuer.h>
 #import <Matter/MTROTAHeaderParser.h>
 #import <Matter/MTROTAProviderDelegate.h>
 #import <Matter/MTRPersistentStorageDelegate.h>

```