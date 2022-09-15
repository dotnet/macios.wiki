#Matter.framework

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRAsyncCallbackWorkQueue.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRAsyncCallbackWorkQueue.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRAsyncCallbackWorkQueue.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRAsyncCallbackWorkQueue.h	2022-09-08 00:03:00.000000000 -0400
@@ -0,0 +1,81 @@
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
+@class MTRAsyncCallbackQueueWorkItem;
+
+typedef void (^MTRAsyncCallbackReadyHandler)(id context, NSUInteger retryCount);
+
+// MTRAsyncCallbackQueue high level description
+//   The MTRAsyncCallbackQueue was made to call one readyHandler
+//   block at a time asynchronously, and the readyHandler is
+//   expected to start/schedule a task. When the task finishes
+//   asynchronously in the future (at any time, from any queue
+//   or thread), it is expected to ask the workItem object to
+//   either endWork or retryWork.
+
+// Sequence of steps when queuing a work item:
+//   - Create MTRAsyncCallbackQueueWorkItem object
+//   - Create ready handler block (MTRAsyncCallbackReadyHandler)
+//      - block is called when it's the WorkItem's turn to do work
+//      - its body is to perform a task that is expected to end asynchronously in the future
+//      - at the end of work, call on the work item object:
+//         - endWork for success or failure
+//         - retryWork for temporary failures
+//   - Set the readyHandler block on the WorkItem object
+//   - Call enqueueWorkItem on a MTRAsyncCallbackQueue
+
+// A serial one-at-a-time queue for performing work items
+@interface MTRAsyncCallbackWorkQueue : NSObject
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+// The context object is only held and passed back as a reference and is opaque to the work queue
+- (instancetype)initWithContext:(id _Nullable)context queue:(dispatch_queue_t)queue;
+
+// Called by the work queue owner to clean up and cancel work items
+- (void)invalidate;
+
+// Work items may be enqueued from any queue or thread
+- (void)enqueueWorkItem:(MTRAsyncCallbackQueueWorkItem *)item;
+
+// TODO: Add a "set concurrency width" method to allow for more than 1 work item at a time
+@end
+
+// An item in the work queue
+@interface MTRAsyncCallbackQueueWorkItem : NSObject
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+// Both readyHandler and cancelHander will be called on the queue given to initWithQueue
+- (instancetype)initWithQueue:(dispatch_queue_t)queue;
+@property (nonatomic, strong) MTRAsyncCallbackReadyHandler readyHandler;
+@property (nonatomic, strong) dispatch_block_t cancelHandler;
+
+// Called by the creater of the work item when async work is done and should
+// be removed from the queue. The work queue will run the next work item.
+- (void)endWork;
+
+// Called by the creater of the work item when async work should be retried.
+// The work queue will call this workItem's readyHandler again.
+- (void)retryWork;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseClusters.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseClusters.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseClusters.h	2022-07-29 14:42:19.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseClusters.h	2022-09-08 00:03:00.000000000 -0400
@@ -24,10 +24,6 @@
 #import <Matter/MTRCluster.h>
 #import <Matter/MTRCommandPayloadsObjc.h>
 
-typedef void (^ResponseHandler)(id _Nullable value, NSError * _Nullable error);
-typedef void (^StatusCompletion)(NSError * _Nullable error);
-typedef void (^SubscriptionEstablishedHandler)(void);
-
 NS_ASSUME_NONNULL_BEGIN
 
 /**
@@ -941,9 +937,8 @@
               completionHandler:(StatusCompletion)completionHandler;
 - (void)stepWithOnOffWithParams:(MTRLevelControlClusterStepWithOnOffParams *)params
               completionHandler:(StatusCompletion)completionHandler;
-- (void)stopWithOnOffWithParams:(MTRLevelControlClusterStopWithOnOffParams * _Nullable)params
+- (void)stopWithOnOffWithParams:(MTRLevelControlClusterStopWithOnOffParams *)params
               completionHandler:(StatusCompletion)completionHandler;
-- (void)stopWithOnOffWithCompletionHandler:(StatusCompletion)completionHandler;
 - (void)moveToClosestFrequencyWithParams:(MTRLevelControlClusterMoveToClosestFrequencyParams *)params
                        completionHandler:(StatusCompletion)completionHandler;
 
@@ -2104,38 +2099,33 @@
 @end
 
 /**
- * Cluster Bridged Actions
+ * Cluster Actions
  *
  */
-@interface MTRBaseClusterBridgedActions : MTRCluster
+@interface MTRBaseClusterActions : MTRCluster
 
 - (nullable instancetype)initWithDevice:(MTRBaseDevice *)device
                                endpoint:(uint16_t)endpoint
                                   queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
 
-- (void)instantActionWithParams:(MTRBridgedActionsClusterInstantActionParams *)params
+- (void)instantActionWithParams:(MTRActionsClusterInstantActionParams *)params
               completionHandler:(StatusCompletion)completionHandler;
-- (void)instantActionWithTransitionWithParams:(MTRBridgedActionsClusterInstantActionWithTransitionParams *)params
+- (void)instantActionWithTransitionWithParams:(MTRActionsClusterInstantActionWithTransitionParams *)params
                             completionHandler:(StatusCompletion)completionHandler;
-- (void)startActionWithParams:(MTRBridgedActionsClusterStartActionParams *)params
-            completionHandler:(StatusCompletion)completionHandler;
-- (void)startActionWithDurationWithParams:(MTRBridgedActionsClusterStartActionWithDurationParams *)params
+- (void)startActionWithParams:(MTRActionsClusterStartActionParams *)params completionHandler:(StatusCompletion)completionHandler;
+- (void)startActionWithDurationWithParams:(MTRActionsClusterStartActionWithDurationParams *)params
                         completionHandler:(StatusCompletion)completionHandler;
-- (void)stopActionWithParams:(MTRBridgedActionsClusterStopActionParams *)params
-           completionHandler:(StatusCompletion)completionHandler;
-- (void)pauseActionWithParams:(MTRBridgedActionsClusterPauseActionParams *)params
-            completionHandler:(StatusCompletion)completionHandler;
-- (void)pauseActionWithDurationWithParams:(MTRBridgedActionsClusterPauseActionWithDurationParams *)params
+- (void)stopActionWithParams:(MTRActionsClusterStopActionParams *)params completionHandler:(StatusCompletion)completionHandler;
+- (void)pauseActionWithParams:(MTRActionsClusterPauseActionParams *)params completionHandler:(StatusCompletion)completionHandler;
+- (void)pauseActionWithDurationWithParams:(MTRActionsClusterPauseActionWithDurationParams *)params
                         completionHandler:(StatusCompletion)completionHandler;
-- (void)resumeActionWithParams:(MTRBridgedActionsClusterResumeActionParams *)params
-             completionHandler:(StatusCompletion)completionHandler;
-- (void)enableActionWithParams:(MTRBridgedActionsClusterEnableActionParams *)params
-             completionHandler:(StatusCompletion)completionHandler;
-- (void)enableActionWithDurationWithParams:(MTRBridgedActionsClusterEnableActionWithDurationParams *)params
+- (void)resumeActionWithParams:(MTRActionsClusterResumeActionParams *)params completionHandler:(StatusCompletion)completionHandler;
+- (void)enableActionWithParams:(MTRActionsClusterEnableActionParams *)params completionHandler:(StatusCompletion)completionHandler;
+- (void)enableActionWithDurationWithParams:(MTRActionsClusterEnableActionWithDurationParams *)params
                          completionHandler:(StatusCompletion)completionHandler;
-- (void)disableActionWithParams:(MTRBridgedActionsClusterDisableActionParams *)params
+- (void)disableActionWithParams:(MTRActionsClusterDisableActionParams *)params
               completionHandler:(StatusCompletion)completionHandler;
-- (void)disableActionWithDurationWithParams:(MTRBridgedActionsClusterDisableActionWithDurationParams *)params
+- (void)disableActionWithDurationWithParams:(MTRActionsClusterDisableActionWithDurationParams *)params
                           completionHandler:(StatusCompletion)completionHandler;
 
 - (void)readAttributeActionListWithCompletionHandler:(void (^)(
@@ -2154,35 +2144,36 @@
                                             queue:(dispatch_queue_t)queue
                                 completionHandler:(void (^)(NSArray * _Nullable value, NSError * _Nullable error))completionHandler;
 
-- (void)readAttributeEndpointListWithCompletionHandler:(void (^)(
-                                                           NSArray * _Nullable value, NSError * _Nullable error))completionHandler;
+- (void)readAttributeEndpointListsWithCompletionHandler:(void (^)(
+                                                            NSArray * _Nullable value, NSError * _Nullable error))completionHandler;
 /**
  * This API does not support setting autoResubscribe to NO in the
  * MTRSubscribeParams.
  */
-- (void)subscribeAttributeEndpointListWithMinInterval:(NSNumber * _Nonnull)minInterval
-                                          maxInterval:(NSNumber * _Nonnull)maxInterval
-                                               params:(MTRSubscribeParams * _Nullable)params
-                              subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
-                                        reportHandler:(void (^)(NSArray * _Nullable value, NSError * _Nullable error))reportHandler;
-+ (void)readAttributeEndpointListWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
-                                           endpoint:(NSNumber *)endpoint
-                                              queue:(dispatch_queue_t)queue
-                                  completionHandler:
-                                      (void (^)(NSArray * _Nullable value, NSError * _Nullable error))completionHandler;
+- (void)subscribeAttributeEndpointListsWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                           maxInterval:(NSNumber * _Nonnull)maxInterval
+                                                params:(MTRSubscribeParams * _Nullable)params
+                               subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                         reportHandler:
+                                             (void (^)(NSArray * _Nullable value, NSError * _Nullable error))reportHandler;
++ (void)readAttributeEndpointListsWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                            endpoint:(NSNumber *)endpoint
+                                               queue:(dispatch_queue_t)queue
+                                   completionHandler:
+                                       (void (^)(NSArray * _Nullable value, NSError * _Nullable error))completionHandler;
 
-- (void)readAttributeSetupUrlWithCompletionHandler:(void (^)(
+- (void)readAttributeSetupURLWithCompletionHandler:(void (^)(
                                                        NSString * _Nullable value, NSError * _Nullable error))completionHandler;
 /**
  * This API does not support setting autoResubscribe to NO in the
  * MTRSubscribeParams.
  */
-- (void)subscribeAttributeSetupUrlWithMinInterval:(NSNumber * _Nonnull)minInterval
+- (void)subscribeAttributeSetupURLWithMinInterval:(NSNumber * _Nonnull)minInterval
                                       maxInterval:(NSNumber * _Nonnull)maxInterval
                                            params:(MTRSubscribeParams * _Nullable)params
                           subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
                                     reportHandler:(void (^)(NSString * _Nullable value, NSError * _Nullable error))reportHandler;
-+ (void)readAttributeSetupUrlWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
++ (void)readAttributeSetupURLWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
                                        endpoint:(NSNumber *)endpoint
                                           queue:(dispatch_queue_t)queue
                               completionHandler:(void (^)(NSString * _Nullable value, NSError * _Nullable error))completionHandler;
@@ -6427,21 +6418,23 @@
                                     completionHandler:(void (^)(MTRThreadNetworkDiagnosticsClusterSecurityPolicy * _Nullable value,
                                                           NSError * _Nullable error))completionHandler;
 
-- (void)readAttributeChannelMaskWithCompletionHandler:(void (^)(
-                                                          NSData * _Nullable value, NSError * _Nullable error))completionHandler;
+- (void)readAttributeChannelPage0MaskWithCompletionHandler:(void (^)(NSData * _Nullable value,
+                                                               NSError * _Nullable error))completionHandler;
 /**
  * This API does not support setting autoResubscribe to NO in the
  * MTRSubscribeParams.
  */
-- (void)subscribeAttributeChannelMaskWithMinInterval:(NSNumber * _Nonnull)minInterval
-                                         maxInterval:(NSNumber * _Nonnull)maxInterval
-                                              params:(MTRSubscribeParams * _Nullable)params
-                             subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
-                                       reportHandler:(void (^)(NSData * _Nullable value, NSError * _Nullable error))reportHandler;
-+ (void)readAttributeChannelMaskWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
-                                          endpoint:(NSNumber *)endpoint
-                                             queue:(dispatch_queue_t)queue
-                                 completionHandler:(void (^)(NSData * _Nullable value, NSError * _Nullable error))completionHandler;
+- (void)subscribeAttributeChannelPage0MaskWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                              maxInterval:(NSNumber * _Nonnull)maxInterval
+                                                   params:(MTRSubscribeParams * _Nullable)params
+                                  subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                            reportHandler:
+                                                (void (^)(NSData * _Nullable value, NSError * _Nullable error))reportHandler;
++ (void)readAttributeChannelPage0MaskWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                               endpoint:(NSNumber *)endpoint
+                                                  queue:(dispatch_queue_t)queue
+                                      completionHandler:
+                                          (void (^)(NSData * _Nullable value, NSError * _Nullable error))completionHandler;
 
 - (void)readAttributeOperationalDatasetComponentsWithCompletionHandler:
     (void (^)(MTRThreadNetworkDiagnosticsClusterOperationalDatasetComponents * _Nullable value,
@@ -13918,6 +13911,404 @@
 @end
 
 /**
+ * Cluster Ballast Configuration
+ *
+ */
+@interface MTRBaseClusterBallastConfiguration : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRBaseDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)readAttributePhysicalMinLevelWithCompletionHandler:(void (^)(NSNumber * _Nullable value,
+                                                               NSError * _Nullable error))completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributePhysicalMinLevelWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                              maxInterval:(NSNumber * _Nonnull)maxInterval
+                                                   params:(MTRSubscribeParams * _Nullable)params
+                                  subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                            reportHandler:
+                                                (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))reportHandler;
++ (void)readAttributePhysicalMinLevelWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                               endpoint:(NSNumber *)endpoint
+                                                  queue:(dispatch_queue_t)queue
+                                      completionHandler:
+                                          (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (void)readAttributePhysicalMaxLevelWithCompletionHandler:(void (^)(NSNumber * _Nullable value,
+                                                               NSError * _Nullable error))completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributePhysicalMaxLevelWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                              maxInterval:(NSNumber * _Nonnull)maxInterval
+                                                   params:(MTRSubscribeParams * _Nullable)params
+                                  subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                            reportHandler:
+                                                (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))reportHandler;
++ (void)readAttributePhysicalMaxLevelWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                               endpoint:(NSNumber *)endpoint
+                                                  queue:(dispatch_queue_t)queue
+                                      completionHandler:
+                                          (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (void)readAttributeBallastStatusWithCompletionHandler:(void (^)(NSNumber * _Nullable value,
+                                                            NSError * _Nullable error))completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributeBallastStatusWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                           maxInterval:(NSNumber * _Nonnull)maxInterval
+                                                params:(MTRSubscribeParams * _Nullable)params
+                               subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                         reportHandler:
+                                             (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))reportHandler;
++ (void)readAttributeBallastStatusWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                            endpoint:(NSNumber *)endpoint
+                                               queue:(dispatch_queue_t)queue
+                                   completionHandler:
+                                       (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (void)readAttributeMinLevelWithCompletionHandler:(void (^)(
+                                                       NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+- (void)writeAttributeMinLevelWithValue:(NSNumber * _Nonnull)value completionHandler:(StatusCompletion)completionHandler;
+- (void)writeAttributeMinLevelWithValue:(NSNumber * _Nonnull)value
+                                 params:(MTRWriteParams * _Nullable)params
+                      completionHandler:(StatusCompletion)completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributeMinLevelWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                      maxInterval:(NSNumber * _Nonnull)maxInterval
+                                           params:(MTRSubscribeParams * _Nullable)params
+                          subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                    reportHandler:(void (^)(NSNumber * _Nullable value, NSError * _Nullable error))reportHandler;
++ (void)readAttributeMinLevelWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                       endpoint:(NSNumber *)endpoint
+                                          queue:(dispatch_queue_t)queue
+                              completionHandler:(void (^)(NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (void)readAttributeMaxLevelWithCompletionHandler:(void (^)(
+                                                       NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+- (void)writeAttributeMaxLevelWithValue:(NSNumber * _Nonnull)value completionHandler:(StatusCompletion)completionHandler;
+- (void)writeAttributeMaxLevelWithValue:(NSNumber * _Nonnull)value
+                                 params:(MTRWriteParams * _Nullable)params
+                      completionHandler:(StatusCompletion)completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributeMaxLevelWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                      maxInterval:(NSNumber * _Nonnull)maxInterval
+                                           params:(MTRSubscribeParams * _Nullable)params
+                          subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                    reportHandler:(void (^)(NSNumber * _Nullable value, NSError * _Nullable error))reportHandler;
++ (void)readAttributeMaxLevelWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                       endpoint:(NSNumber *)endpoint
+                                          queue:(dispatch_queue_t)queue
+                              completionHandler:(void (^)(NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (void)readAttributeIntrinsicBalanceFactorWithCompletionHandler:(void (^)(NSNumber * _Nullable value,
+                                                                     NSError * _Nullable error))completionHandler;
+- (void)writeAttributeIntrinsicBalanceFactorWithValue:(NSNumber * _Nullable)value
+                                    completionHandler:(StatusCompletion)completionHandler;
+- (void)writeAttributeIntrinsicBalanceFactorWithValue:(NSNumber * _Nullable)value
+                                               params:(MTRWriteParams * _Nullable)params
+                                    completionHandler:(StatusCompletion)completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributeIntrinsicBalanceFactorWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                                    maxInterval:(NSNumber * _Nonnull)maxInterval
+                                                         params:(MTRSubscribeParams * _Nullable)params
+                                        subscriptionEstablished:
+                                            (SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                                  reportHandler:(void (^)(NSNumber * _Nullable value,
+                                                                    NSError * _Nullable error))reportHandler;
++ (void)readAttributeIntrinsicBalanceFactorWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                                     endpoint:(NSNumber *)endpoint
+                                                        queue:(dispatch_queue_t)queue
+                                            completionHandler:
+                                                (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (void)readAttributeBallastFactorAdjustmentWithCompletionHandler:(void (^)(NSNumber * _Nullable value,
+                                                                      NSError * _Nullable error))completionHandler;
+- (void)writeAttributeBallastFactorAdjustmentWithValue:(NSNumber * _Nullable)value
+                                     completionHandler:(StatusCompletion)completionHandler;
+- (void)writeAttributeBallastFactorAdjustmentWithValue:(NSNumber * _Nullable)value
+                                                params:(MTRWriteParams * _Nullable)params
+                                     completionHandler:(StatusCompletion)completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributeBallastFactorAdjustmentWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                                     maxInterval:(NSNumber * _Nonnull)maxInterval
+                                                          params:(MTRSubscribeParams * _Nullable)params
+                                         subscriptionEstablished:
+                                             (SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                                   reportHandler:(void (^)(NSNumber * _Nullable value,
+                                                                     NSError * _Nullable error))reportHandler;
++ (void)readAttributeBallastFactorAdjustmentWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                                      endpoint:(NSNumber *)endpoint
+                                                         queue:(dispatch_queue_t)queue
+                                             completionHandler:
+                                                 (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (void)readAttributeLampQuantityWithCompletionHandler:(void (^)(
+                                                           NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributeLampQuantityWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                          maxInterval:(NSNumber * _Nonnull)maxInterval
+                                               params:(MTRSubscribeParams * _Nullable)params
+                              subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                        reportHandler:
+                                            (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))reportHandler;
++ (void)readAttributeLampQuantityWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                           endpoint:(NSNumber *)endpoint
+                                              queue:(dispatch_queue_t)queue
+                                  completionHandler:
+                                      (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (void)readAttributeLampTypeWithCompletionHandler:(void (^)(
+                                                       NSString * _Nullable value, NSError * _Nullable error))completionHandler;
+- (void)writeAttributeLampTypeWithValue:(NSString * _Nonnull)value completionHandler:(StatusCompletion)completionHandler;
+- (void)writeAttributeLampTypeWithValue:(NSString * _Nonnull)value
+                                 params:(MTRWriteParams * _Nullable)params
+                      completionHandler:(StatusCompletion)completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributeLampTypeWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                      maxInterval:(NSNumber * _Nonnull)maxInterval
+                                           params:(MTRSubscribeParams * _Nullable)params
+                          subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                    reportHandler:(void (^)(NSString * _Nullable value, NSError * _Nullable error))reportHandler;
++ (void)readAttributeLampTypeWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                       endpoint:(NSNumber *)endpoint
+                                          queue:(dispatch_queue_t)queue
+                              completionHandler:(void (^)(NSString * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (void)readAttributeLampManufacturerWithCompletionHandler:(void (^)(NSString * _Nullable value,
+                                                               NSError * _Nullable error))completionHandler;
+- (void)writeAttributeLampManufacturerWithValue:(NSString * _Nonnull)value completionHandler:(StatusCompletion)completionHandler;
+- (void)writeAttributeLampManufacturerWithValue:(NSString * _Nonnull)value
+                                         params:(MTRWriteParams * _Nullable)params
+                              completionHandler:(StatusCompletion)completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributeLampManufacturerWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                              maxInterval:(NSNumber * _Nonnull)maxInterval
+                                                   params:(MTRSubscribeParams * _Nullable)params
+                                  subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                            reportHandler:
+                                                (void (^)(NSString * _Nullable value, NSError * _Nullable error))reportHandler;
++ (void)readAttributeLampManufacturerWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                               endpoint:(NSNumber *)endpoint
+                                                  queue:(dispatch_queue_t)queue
+                                      completionHandler:
+                                          (void (^)(NSString * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (void)readAttributeLampRatedHoursWithCompletionHandler:(void (^)(NSNumber * _Nullable value,
+                                                             NSError * _Nullable error))completionHandler;
+- (void)writeAttributeLampRatedHoursWithValue:(NSNumber * _Nullable)value completionHandler:(StatusCompletion)completionHandler;
+- (void)writeAttributeLampRatedHoursWithValue:(NSNumber * _Nullable)value
+                                       params:(MTRWriteParams * _Nullable)params
+                            completionHandler:(StatusCompletion)completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributeLampRatedHoursWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                            maxInterval:(NSNumber * _Nonnull)maxInterval
+                                                 params:(MTRSubscribeParams * _Nullable)params
+                                subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                          reportHandler:
+                                              (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))reportHandler;
++ (void)readAttributeLampRatedHoursWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                             endpoint:(NSNumber *)endpoint
+                                                queue:(dispatch_queue_t)queue
+                                    completionHandler:
+                                        (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (void)readAttributeLampBurnHoursWithCompletionHandler:(void (^)(NSNumber * _Nullable value,
+                                                            NSError * _Nullable error))completionHandler;
+- (void)writeAttributeLampBurnHoursWithValue:(NSNumber * _Nullable)value completionHandler:(StatusCompletion)completionHandler;
+- (void)writeAttributeLampBurnHoursWithValue:(NSNumber * _Nullable)value
+                                      params:(MTRWriteParams * _Nullable)params
+                           completionHandler:(StatusCompletion)completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributeLampBurnHoursWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                           maxInterval:(NSNumber * _Nonnull)maxInterval
+                                                params:(MTRSubscribeParams * _Nullable)params
+                               subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                         reportHandler:
+                                             (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))reportHandler;
++ (void)readAttributeLampBurnHoursWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                            endpoint:(NSNumber *)endpoint
+                                               queue:(dispatch_queue_t)queue
+                                   completionHandler:
+                                       (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (void)readAttributeLampAlarmModeWithCompletionHandler:(void (^)(NSNumber * _Nullable value,
+                                                            NSError * _Nullable error))completionHandler;
+- (void)writeAttributeLampAlarmModeWithValue:(NSNumber * _Nonnull)value completionHandler:(StatusCompletion)completionHandler;
+- (void)writeAttributeLampAlarmModeWithValue:(NSNumber * _Nonnull)value
+                                      params:(MTRWriteParams * _Nullable)params
+                           completionHandler:(StatusCompletion)completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributeLampAlarmModeWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                           maxInterval:(NSNumber * _Nonnull)maxInterval
+                                                params:(MTRSubscribeParams * _Nullable)params
+                               subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                         reportHandler:
+                                             (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))reportHandler;
++ (void)readAttributeLampAlarmModeWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                            endpoint:(NSNumber *)endpoint
+                                               queue:(dispatch_queue_t)queue
+                                   completionHandler:
+                                       (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (void)readAttributeLampBurnHoursTripPointWithCompletionHandler:(void (^)(NSNumber * _Nullable value,
+                                                                     NSError * _Nullable error))completionHandler;
+- (void)writeAttributeLampBurnHoursTripPointWithValue:(NSNumber * _Nullable)value
+                                    completionHandler:(StatusCompletion)completionHandler;
+- (void)writeAttributeLampBurnHoursTripPointWithValue:(NSNumber * _Nullable)value
+                                               params:(MTRWriteParams * _Nullable)params
+                                    completionHandler:(StatusCompletion)completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributeLampBurnHoursTripPointWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                                    maxInterval:(NSNumber * _Nonnull)maxInterval
+                                                         params:(MTRSubscribeParams * _Nullable)params
+                                        subscriptionEstablished:
+                                            (SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                                  reportHandler:(void (^)(NSNumber * _Nullable value,
+                                                                    NSError * _Nullable error))reportHandler;
++ (void)readAttributeLampBurnHoursTripPointWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                                     endpoint:(NSNumber *)endpoint
+                                                        queue:(dispatch_queue_t)queue
+                                            completionHandler:
+                                                (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (void)readAttributeGeneratedCommandListWithCompletionHandler:(void (^)(NSArray * _Nullable value,
+                                                                   NSError * _Nullable error))completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributeGeneratedCommandListWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                                  maxInterval:(NSNumber * _Nonnull)maxInterval
+                                                       params:(MTRSubscribeParams * _Nullable)params
+                                      subscriptionEstablished:
+                                          (SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                                reportHandler:
+                                                    (void (^)(NSArray * _Nullable value, NSError * _Nullable error))reportHandler;
++ (void)readAttributeGeneratedCommandListWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                                   endpoint:(NSNumber *)endpoint
+                                                      queue:(dispatch_queue_t)queue
+                                          completionHandler:
+                                              (void (^)(NSArray * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (void)readAttributeAcceptedCommandListWithCompletionHandler:(void (^)(NSArray * _Nullable value,
+                                                                  NSError * _Nullable error))completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributeAcceptedCommandListWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                                 maxInterval:(NSNumber * _Nonnull)maxInterval
+                                                      params:(MTRSubscribeParams * _Nullable)params
+                                     subscriptionEstablished:
+                                         (SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                               reportHandler:
+                                                   (void (^)(NSArray * _Nullable value, NSError * _Nullable error))reportHandler;
++ (void)readAttributeAcceptedCommandListWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                                  endpoint:(NSNumber *)endpoint
+                                                     queue:(dispatch_queue_t)queue
+                                         completionHandler:
+                                             (void (^)(NSArray * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (void)readAttributeAttributeListWithCompletionHandler:(void (^)(
+                                                            NSArray * _Nullable value, NSError * _Nullable error))completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributeAttributeListWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                           maxInterval:(NSNumber * _Nonnull)maxInterval
+                                                params:(MTRSubscribeParams * _Nullable)params
+                               subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                         reportHandler:
+                                             (void (^)(NSArray * _Nullable value, NSError * _Nullable error))reportHandler;
++ (void)readAttributeAttributeListWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                            endpoint:(NSNumber *)endpoint
+                                               queue:(dispatch_queue_t)queue
+                                   completionHandler:
+                                       (void (^)(NSArray * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (void)readAttributeFeatureMapWithCompletionHandler:(void (^)(
+                                                         NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributeFeatureMapWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                        maxInterval:(NSNumber * _Nonnull)maxInterval
+                                             params:(MTRSubscribeParams * _Nullable)params
+                            subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                      reportHandler:(void (^)(NSNumber * _Nullable value, NSError * _Nullable error))reportHandler;
++ (void)readAttributeFeatureMapWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                         endpoint:(NSNumber *)endpoint
+                                            queue:(dispatch_queue_t)queue
+                                completionHandler:
+                                    (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (void)readAttributeClusterRevisionWithCompletionHandler:(void (^)(NSNumber * _Nullable value,
+                                                              NSError * _Nullable error))completionHandler;
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributeClusterRevisionWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                             maxInterval:(NSNumber * _Nonnull)maxInterval
+                                                  params:(MTRSubscribeParams * _Nullable)params
+                                 subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                           reportHandler:
+                                               (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))reportHandler;
++ (void)readAttributeClusterRevisionWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                              endpoint:(NSNumber *)endpoint
+                                                 queue:(dispatch_queue_t)queue
+                                     completionHandler:
+                                         (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))completionHandler;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
  * Cluster Illuminance Measurement
  *
  */
@@ -21674,51 +22065,6 @@
     MTRLevelControlFeatureFrequency = 0x4,
 };
 
-typedef NS_ENUM(uint8_t, MTRApplianceControlApplianceStatus) {
-    MTRApplianceControlApplianceStatusOff = 0x01,
-    MTRApplianceControlApplianceStatusStandBy = 0x02,
-    MTRApplianceControlApplianceStatusProgrammed = 0x03,
-    MTRApplianceControlApplianceStatusProgrammedWaitingToStart = 0x04,
-    MTRApplianceControlApplianceStatusRunning = 0x05,
-    MTRApplianceControlApplianceStatusPause = 0x06,
-    MTRApplianceControlApplianceStatusEndProgrammed = 0x07,
-    MTRApplianceControlApplianceStatusFailure = 0x08,
-    MTRApplianceControlApplianceStatusProgrammeInterrupted = 0x09,
-    MTRApplianceControlApplianceStatusIdle = 0x0A,
-    MTRApplianceControlApplianceStatusRinseHold = 0x0B,
-    MTRApplianceControlApplianceStatusService = 0x0C,
-    MTRApplianceControlApplianceStatusSuperfreezing = 0x0D,
-    MTRApplianceControlApplianceStatusSupercooling = 0x0E,
-    MTRApplianceControlApplianceStatusSuperheating = 0x0F,
-};
-
-typedef NS_ENUM(uint8_t, MTRApplianceControlCommandIdentification) {
-    MTRApplianceControlCommandIdentificationStart = 0x01,
-    MTRApplianceControlCommandIdentificationStop = 0x02,
-    MTRApplianceControlCommandIdentificationPause = 0x03,
-    MTRApplianceControlCommandIdentificationStartSuperfreezing = 0x04,
-    MTRApplianceControlCommandIdentificationStopSuperfreezing = 0x05,
-    MTRApplianceControlCommandIdentificationStartSupercooling = 0x06,
-    MTRApplianceControlCommandIdentificationStopSupercooling = 0x07,
-    MTRApplianceControlCommandIdentificationDisableGas = 0x08,
-    MTRApplianceControlCommandIdentificationEnableGas = 0x09,
-    MTRApplianceControlCommandIdentificationEnableEnergyControl = 0x0A,
-    MTRApplianceControlCommandIdentificationDisableEnergyControl = 0x0B,
-};
-
-typedef NS_ENUM(uint8_t, MTRApplianceControlWarningEvent) {
-    MTRApplianceControlWarningEventWarning1OverallPowerAboveAvailablePowerLevel = 0x00,
-    MTRApplianceControlWarningEventWarning2OverallPowerAbovePowerThresholdLevel = 0x01,
-    MTRApplianceControlWarningEventWarning3OverallPowerBackBelowTheAvailablePowerLevel = 0x02,
-    MTRApplianceControlWarningEventWarning4OverallPowerBackBelowThePowerThresholdLevel = 0x03,
-    MTRApplianceControlWarningEventWarning5OverallPowerWillBePotentiallyAboveAvailablePowerLevelIfTheApplianceStarts = 0x04,
-};
-
-typedef NS_OPTIONS(uint8_t, MTRApplianceControlRemoteEnableFlagsAndDeviceStatus2) {
-    MTRApplianceControlRemoteEnableFlagsAndDeviceStatus2RemoteEnableFlags = 0xF,
-    MTRApplianceControlRemoteEnableFlagsAndDeviceStatus2DeviceStatus2Structure = 0xF0,
-};
-
 typedef NS_ENUM(uint8_t, MTRAccessControlAuthMode) {
     MTRAccessControlAuthModePASE = 0x01,
     MTRAccessControlAuthModeCASE = 0x02,
@@ -21739,47 +22085,47 @@
     MTRAccessControlPrivilegeAdminister = 0x05,
 };
 
-typedef NS_ENUM(uint8_t, MTRBridgedActionsActionError) {
-    MTRBridgedActionsActionErrorUnknown = 0x00,
-    MTRBridgedActionsActionErrorInterrupted = 0x01,
-};
-
-typedef NS_ENUM(uint8_t, MTRBridgedActionsActionState) {
-    MTRBridgedActionsActionStateInactive = 0x00,
-    MTRBridgedActionsActionStateActive = 0x01,
-    MTRBridgedActionsActionStatePaused = 0x02,
-    MTRBridgedActionsActionStateDisabled = 0x03,
-};
-
-typedef NS_ENUM(uint8_t, MTRBridgedActionsActionType) {
-    MTRBridgedActionsActionTypeOther = 0x00,
-    MTRBridgedActionsActionTypeScene = 0x01,
-    MTRBridgedActionsActionTypeSequence = 0x02,
-    MTRBridgedActionsActionTypeAutomation = 0x03,
-    MTRBridgedActionsActionTypeException = 0x04,
-    MTRBridgedActionsActionTypeNotification = 0x05,
-    MTRBridgedActionsActionTypeAlarm = 0x06,
-};
-
-typedef NS_ENUM(uint8_t, MTRBridgedActionsEndpointListType) {
-    MTRBridgedActionsEndpointListTypeOther = 0x00,
-    MTRBridgedActionsEndpointListTypeRoom = 0x01,
-    MTRBridgedActionsEndpointListTypeZone = 0x02,
-};
-
-typedef NS_OPTIONS(uint16_t, MTRBridgedActionsCommandBits) {
-    MTRBridgedActionsCommandBitsInstantAction = 0x1,
-    MTRBridgedActionsCommandBitsInstantActionWithTransition = 0x2,
-    MTRBridgedActionsCommandBitsStartAction = 0x4,
-    MTRBridgedActionsCommandBitsStartActionWithDuration = 0x8,
-    MTRBridgedActionsCommandBitsStopAction = 0x10,
-    MTRBridgedActionsCommandBitsPauseAction = 0x20,
-    MTRBridgedActionsCommandBitsPauseActionWithDuration = 0x40,
-    MTRBridgedActionsCommandBitsResumeAction = 0x80,
-    MTRBridgedActionsCommandBitsEnableAction = 0x100,
-    MTRBridgedActionsCommandBitsEnableActionWithDuration = 0x200,
-    MTRBridgedActionsCommandBitsDisableAction = 0x400,
-    MTRBridgedActionsCommandBitsDisableActionWithDuration = 0x800,
+typedef NS_ENUM(uint8_t, MTRActionsActionError) {
+    MTRActionsActionErrorUnknown = 0x00,
+    MTRActionsActionErrorInterrupted = 0x01,
+};
+
+typedef NS_ENUM(uint8_t, MTRActionsActionState) {
+    MTRActionsActionStateInactive = 0x00,
+    MTRActionsActionStateActive = 0x01,
+    MTRActionsActionStatePaused = 0x02,
+    MTRActionsActionStateDisabled = 0x03,
+};
+
+typedef NS_ENUM(uint8_t, MTRActionsActionType) {
+    MTRActionsActionTypeOther = 0x00,
+    MTRActionsActionTypeScene = 0x01,
+    MTRActionsActionTypeSequence = 0x02,
+    MTRActionsActionTypeAutomation = 0x03,
+    MTRActionsActionTypeException = 0x04,
+    MTRActionsActionTypeNotification = 0x05,
+    MTRActionsActionTypeAlarm = 0x06,
+};
+
+typedef NS_ENUM(uint8_t, MTRActionsEndpointListType) {
+    MTRActionsEndpointListTypeOther = 0x00,
+    MTRActionsEndpointListTypeRoom = 0x01,
+    MTRActionsEndpointListTypeZone = 0x02,
+};
+
+typedef NS_OPTIONS(uint16_t, MTRActionsCommandBits) {
+    MTRActionsCommandBitsInstantAction = 0x1,
+    MTRActionsCommandBitsInstantActionWithTransition = 0x2,
+    MTRActionsCommandBitsStartAction = 0x4,
+    MTRActionsCommandBitsStartActionWithDuration = 0x8,
+    MTRActionsCommandBitsStopAction = 0x10,
+    MTRActionsCommandBitsPauseAction = 0x20,
+    MTRActionsCommandBitsPauseActionWithDuration = 0x40,
+    MTRActionsCommandBitsResumeAction = 0x80,
+    MTRActionsCommandBitsEnableAction = 0x100,
+    MTRActionsCommandBitsEnableActionWithDuration = 0x200,
+    MTRActionsCommandBitsDisableAction = 0x400,
+    MTRActionsCommandBitsDisableActionWithDuration = 0x800,
 };
 
 typedef NS_ENUM(uint8_t, MTROtaSoftwareUpdateProviderOTAApplyUpdateAction) {
@@ -22119,6 +22465,34 @@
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
@@ -22126,9 +22500,9 @@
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
@@ -22139,7 +22513,6 @@
     MTROperationalCredentialsOperationalCertStatusMissingCsr = 0x04,
     MTROperationalCredentialsOperationalCertStatusTableFull = 0x05,
     MTROperationalCredentialsOperationalCertStatusInvalidAdminSubject = 0x06,
-    MTROperationalCredentialsOperationalCertStatusInsufficientPrivilege = 0x08,
     MTROperationalCredentialsOperationalCertStatusFabricConflict = 0x09,
     MTROperationalCredentialsOperationalCertStatusLabelConflict = 0x0A,
     MTROperationalCredentialsOperationalCertStatusInvalidFabricIndex = 0x0B,
@@ -22473,12 +22846,14 @@
     MTRDoorLockFeatureRFIDCredentials = 0x2,
     MTRDoorLockFeatureFingerCredentials = 0x4,
     MTRDoorLockFeatureLogging = 0x8,
-    MTRDoorLockFeatureAccessSchedules = 0x10,
+    MTRDoorLockFeatureWeekDaySchedules = 0x10,
     MTRDoorLockFeatureDoorPositionSensor = 0x20,
     MTRDoorLockFeatureFaceCredentials = 0x40,
     MTRDoorLockFeatureCredentialsOTA = 0x80,
     MTRDoorLockFeatureUsersManagement = 0x100,
     MTRDoorLockFeatureNotifications = 0x200,
+    MTRDoorLockFeatureYearDaySchedules = 0x400,
+    MTRDoorLockFeatureHolidaySchedules = 0x800,
 };
 
 typedef NS_ENUM(uint8_t, MTRWindowCoveringEndProductType) {
@@ -22997,149 +23372,6 @@
     MTRApplicationBasicApplicationStatusActiveVisibleNotFocus = 0x03,
 };
 
-typedef NS_ENUM(uint8_t, MTRMessagingEventId) {
-    MTRMessagingEventIdMeterCoverRemoved = 0x00,
-    MTRMessagingEventIdMeterCoverClosed = 0x01,
-    MTRMessagingEventIdStrongMagneticField = 0x02,
-    MTRMessagingEventIdNoStrongMagneticField = 0x03,
-    MTRMessagingEventIdBatteryFailure = 0x04,
-    MTRMessagingEventIdLowBattery = 0x05,
-    MTRMessagingEventIdProgramMemoryError = 0x06,
-    MTRMessagingEventIdRamError = 0x07,
-    MTRMessagingEventIdNvMemoryError = 0x08,
-    MTRMessagingEventIdMeasurementSystemError = 0x09,
-    MTRMessagingEventIdWatchdogError = 0x0A,
-    MTRMessagingEventIdSupplyDisconnectFailure = 0x0B,
-    MTRMessagingEventIdSupplyConnectFailure = 0x0C,
-    MTRMessagingEventIdMeasurmentSoftwareChanged = 0x0D,
-    MTRMessagingEventIdDstEnabled = 0x0E,
-    MTRMessagingEventIdDstDisabled = 0x0F,
-    MTRMessagingEventIdClockAdjBackward = 0x10,
-    MTRMessagingEventIdClockAdjForward = 0x11,
-    MTRMessagingEventIdClockInvalid = 0x12,
-    MTRMessagingEventIdCommsErrorHan = 0x13,
-    MTRMessagingEventIdCommsOkHan = 0x14,
-    MTRMessagingEventIdFraudAttempt = 0x15,
-    MTRMessagingEventIdPowerLoss = 0x16,
-    MTRMessagingEventIdIncorrectProtocol = 0x17,
-    MTRMessagingEventIdUnusualHanTraffic = 0x18,
-    MTRMessagingEventIdUnexpectedClockChange = 0x19,
-    MTRMessagingEventIdCommsUsingUnauthenticatedComponent = 0x1A,
-    MTRMessagingEventIdErrorRegClear = 0x1B,
-    MTRMessagingEventIdAlarmRegClear = 0x1C,
-    MTRMessagingEventIdUnexpectedHwReset = 0x1D,
-    MTRMessagingEventIdUnexpectedProgramExecution = 0x1E,
-    MTRMessagingEventIdEventLogCleared = 0x1F,
-    MTRMessagingEventIdManualDisconnect = 0x20,
-    MTRMessagingEventIdManualConnect = 0x21,
-    MTRMessagingEventIdRemoteDisconnection = 0x22,
-    MTRMessagingEventIdLocalDisconnection = 0x23,
-    MTRMessagingEventIdLimitThresholdExceeded = 0x24,
-    MTRMessagingEventIdLimitThresholdOk = 0x25,
-    MTRMessagingEventIdLimitThresholdChanged = 0x26,
-    MTRMessagingEventIdMaximumDemandExceeded = 0x27,
-    MTRMessagingEventIdProfileCleared = 0x28,
-    MTRMessagingEventIdFirmwareReadyForActivation = 0x29,
-    MTRMessagingEventIdFirmwareActivated = 0x2A,
-    MTRMessagingEventIdPatchFailure = 0x2B,
-    MTRMessagingEventIdTouTariffActivation = 0x2C,
-    MTRMessagingEventId8x8Tariffactivated = 0x2D,
-    MTRMessagingEventIdSingleTariffRateActivated = 0x2E,
-    MTRMessagingEventIdAsynchronousBillingOccurred = 0x2F,
-    MTRMessagingEventIdSynchronousBillingOccurred = 0x30,
-    MTRMessagingEventIdIncorrectPolarity = 0x80,
-    MTRMessagingEventIdCurrentNoVoltage = 0x81,
-    MTRMessagingEventIdUnderVoltage = 0x82,
-    MTRMessagingEventIdOverVoltage = 0x83,
-    MTRMessagingEventIdNormalVoltage = 0x84,
-    MTRMessagingEventIdPfBelowThreshold = 0x85,
-    MTRMessagingEventIdPfAboveThreshold = 0x86,
-    MTRMessagingEventIdTerminalCoverRemoved = 0x87,
-    MTRMessagingEventIdTerminalCoverClosed = 0x88,
-    MTRMessagingEventIdReverseFlow = 0xA0,
-    MTRMessagingEventIdTiltTamper = 0xA1,
-    MTRMessagingEventIdBatteryCoverRemoved = 0xA2,
-    MTRMessagingEventIdBatteryCoverClosed = 0xA3,
-    MTRMessagingEventIdExcessFlow = 0xA4,
-    MTRMessagingEventIdCreditOk = 0xC0,
-    MTRMessagingEventIdLowCredit = 0xC1,
-    MTRMessagingEventIdEmergencyCreditInUse = 0xC0,
-    MTRMessagingEventIdEmergencyCreditExhausted = 0xC1,
-    MTRMessagingEventIdZeroCreditEcNotSelected = 0xC2,
-    MTRMessagingEventIdSupplyOn = 0xC3,
-    MTRMessagingEventIdSupplyOffAarmed = 0xC4,
-    MTRMessagingEventIdSupplyOff = 0xC5,
-    MTRMessagingEventIdDiscountApplied = 0xC6,
-    MTRMessagingEventIdManufacturerSpecificA = 0xE0,
-    MTRMessagingEventIdManufacturerSpecificB = 0xE1,
-    MTRMessagingEventIdManufacturerSpecificC = 0xE2,
-    MTRMessagingEventIdManufacturerSpecificD = 0xE3,
-    MTRMessagingEventIdManufacturerSpecificE = 0xE4,
-    MTRMessagingEventIdManufacturerSpecificF = 0xE5,
-    MTRMessagingEventIdManufacturerSpecificG = 0xE6,
-    MTRMessagingEventIdManufacturerSpecificH = 0xE7,
-    MTRMessagingEventIdManufacturerSpecificI = 0xE8,
-};
-
-typedef NS_ENUM(uint8_t, MTRMessagingControlConfirmation) {
-    MTRMessagingControlConfirmationNotRequired = 0x00,
-    MTRMessagingControlConfirmationRequired = 0x80,
-};
-
-typedef NS_ENUM(uint8_t, MTRMessagingControlEnhancedConfirmation) {
-    MTRMessagingControlEnhancedConfirmationNotRequired = 0x00,
-    MTRMessagingControlEnhancedConfirmationRequired = 0x20,
-};
-
-typedef NS_ENUM(uint8_t, MTRMessagingControlImportance) {
-    MTRMessagingControlImportanceLow = 0x00,
-    MTRMessagingControlImportanceMedium = 0x04,
-    MTRMessagingControlImportanceHigh = 0x08,
-    MTRMessagingControlImportanceCritical = 0x0C,
-};
-
-typedef NS_ENUM(uint8_t, MTRMessagingControlTransmission) {
-    MTRMessagingControlTransmissionNormal = 0x00,
-    MTRMessagingControlTransmissionNormalAndAnonymous = 0x01,
-    MTRMessagingControlTransmissionAnonymous = 0x02,
-    MTRMessagingControlTransmissionReserved = 0x03,
-};
-
-typedef NS_OPTIONS(uint8_t, MTRMessagingConfirmationControl) {
-    MTRMessagingConfirmationControlNoReturned = 0x1,
-    MTRMessagingConfirmationControlYesReturned = 0x2,
-};
-
-typedef NS_OPTIONS(uint8_t, MTRMessagingControlMask) {
-    MTRMessagingControlMaskTransMechanism = 0x3,
-    MTRMessagingControlMaskMessageUrgency = 0xC,
-    MTRMessagingControlMaskEnhancedConfirmationRequest = 0x20,
-    MTRMessagingControlMaskMessageConfirmation = 0x80,
-};
-
-typedef NS_OPTIONS(uint8_t, MTRMessagingExtendedControlMask) {
-    MTRMessagingExtendedControlMaskMessageConfirmationStatus = 0x1,
-};
-
-typedef NS_ENUM(uint8_t, MTRApplianceEventsAndAlertEventIdentification) {
-    MTRApplianceEventsAndAlertEventIdentificationEndOfCycle = 0x01,
-    MTRApplianceEventsAndAlertEventIdentificationTemperatureReached = 0x04,
-    MTRApplianceEventsAndAlertEventIdentificationEndOfCooking = 0x05,
-    MTRApplianceEventsAndAlertEventIdentificationSwitchingOff = 0x06,
-    MTRApplianceEventsAndAlertEventIdentificationWrongData = 0x07,
-};
-
-typedef NS_OPTIONS(uint8_t, MTRApplianceEventsAndAlertAlertCount) {
-    MTRApplianceEventsAndAlertAlertCountNumberOfAlerts = 0xF,
-    MTRApplianceEventsAndAlertAlertCountTypeOfAlert = 0xF0,
-};
-
-typedef NS_OPTIONS(uint32_t, MTRApplianceEventsAndAlertAlertStructure) {
-    MTRApplianceEventsAndAlertAlertStructureAlertId = 0xFF,
-    MTRApplianceEventsAndAlertAlertStructureCategory = 0xF00,
-    MTRApplianceEventsAndAlertAlertStructurePresenceRecovery = 0x3000,
-};
-
 typedef NS_ENUM(uint8_t, MTRTestClusterSimple) {
     MTRTestClusterSimpleUnspecified = 0x00,
     MTRTestClusterSimpleValueA = 0x01,
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseDevice.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseDevice.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseDevice.h	2022-08-01 11:45:07.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseDevice.h	2022-09-07 23:55:48.000000000 -0400
@@ -30,6 +30,7 @@
  *
  *                MTRAttributePathKey : MTRAttributePath object. Included for attribute value.
  *                MTRCommandPathKey : MTRCommandPath object. Included for command response.
+ *                MTREventPathKey : MTREventPath object. Included for event value.
  *                MTRErrorKey : NSError object. Included to indicate an error.
  *                MTRDataKey: Data-value NSDictionary object.
  *                              Included when there is data and when there is no error.
@@ -68,8 +69,17 @@
  */
 typedef void (^MTRDeviceResponseHandler)(NSArray<NSDictionary<NSString *, id> *> * _Nullable values, NSError * _Nullable error);
 
+/**
+ * Handler for -subscribeWithQueue: attribute and event reports
+ *
+ * @param values This array contains MTRAttributeReport objects for attribute reports, and MTREventReport objects for event reports
+ */
+typedef void (^MTRDeviceReportHandler)(NSArray * values);
+typedef void (^MTRDeviceErrorHandler)(NSError * error);
+
 extern NSString * const MTRAttributePathKey;
 extern NSString * const MTRCommandPathKey;
+extern NSString * const MTREventPathKey;
 extern NSString * const MTRDataKey;
 extern NSString * const MTRErrorKey;
 extern NSString * const MTRTypeKey;
@@ -129,12 +139,12 @@
 - (void)subscribeWithQueue:(dispatch_queue_t)queue
                 minInterval:(uint16_t)minInterval
                 maxInterval:(uint16_t)maxInterval
-                     params:(nullable MTRSubscribeParams *)params
+                     params:(MTRSubscribeParams * _Nullable)params
              cacheContainer:(MTRAttributeCacheContainer * _Nullable)attributeCacheContainer
-     attributeReportHandler:(nullable void (^)(NSArray * value))attributeReportHandler
-         eventReportHandler:(nullable void (^)(NSArray * value))eventReportHandler
-               errorHandler:(void (^)(NSError * error))errorHandler
-    subscriptionEstablished:(nullable void (^)(void))subscriptionEstablishedHandler;
+     attributeReportHandler:(MTRDeviceReportHandler _Nullable)attributeReportHandler
+         eventReportHandler:(MTRDeviceReportHandler _Nullable)eventReportHandler
+               errorHandler:(MTRDeviceErrorHandler)errorHandler
+    subscriptionEstablished:(dispatch_block_t _Nullable)subscriptionEstablishedHandler;
 
 /**
  * Read attribute in a designated attribute path
@@ -211,7 +221,7 @@
 
 @end
 
-@interface MTRAttributePath : NSObject
+@interface MTRAttributePath : NSObject <NSCopying>
 @property (nonatomic, readonly, strong, nonnull) NSNumber * endpoint;
 @property (nonatomic, readonly, strong, nonnull) NSNumber * cluster;
 @property (nonatomic, readonly, strong, nonnull) NSNumber * attribute;
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCluster.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCluster.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCluster.h	2022-08-03 19:10:50.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCluster.h	2022-09-08 00:03:00.000000000 -0400
@@ -17,6 +17,10 @@
 
 #import <Foundation/Foundation.h>
 
+typedef void (^ResponseHandler)(id _Nullable value, NSError * _Nullable error);
+typedef void (^StatusCompletion)(NSError * _Nullable error);
+typedef void (^SubscriptionEstablishedHandler)(void);
+
 @class MTRBaseDevice;
 
 NS_ASSUME_NONNULL_BEGIN
@@ -31,12 +35,12 @@
 @end
 
 /**
- * CHIPWriteParams
+ * MTRWriteParams
  *    This is used to control the behavior of cluster writes.
  *    If not provided (i.e. nil passed for the CHIPWriteParams argument), will be
  *    treated as if a default-initialized object was passed in.
  */
-@interface MTRWriteParams : NSObject
+@interface MTRWriteParams : NSObject <NSCopying>
 
 /**
  * Controls whether the write is a timed write.
@@ -54,7 +58,7 @@
  * This value is specified in milliseconds
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedWriteTimeout;
+@property (nonatomic, copy, nullable) NSNumber * timedWriteTimeout;
 
 /**
  * Sets the data version for the Write Request for the interaction.
@@ -62,9 +66,10 @@
  * If not nil, the write will only succeed if the current data version of
  * the cluster matches the provided data version.
  */
-@property (strong, nonatomic, nullable) NSNumber * dataVersion;
+@property (nonatomic, copy, nullable) NSNumber * dataVersion;
 
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 
 @end
 
@@ -74,7 +79,7 @@
  *    If not provided (i.e. nil passed for the MTRReadParams argument), will be
  *    treated as if a default-initialized object was passed in.
  */
-@interface MTRReadParams : NSObject
+@interface MTRReadParams : NSObject <NSCopying>
 
 /**
  * Whether the read/subscribe is fabric-filtered. nil (the default value) is
@@ -86,9 +91,10 @@
  * If NO, the read/subscribe is not fabric-filtered and will see all
  * non-fabric-sensitive data for the given attribute path.
  */
-@property (strong, nonatomic, nullable) NSNumber * fabricFiltered;
+@property (nonatomic, copy, nullable) NSNumber * fabricFiltered;
 
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 
 @end
 
@@ -109,7 +115,7 @@
  *
  * If YES, the subscribe will allow any previous subscriptions to remain.
  */
-@property (strong, nonatomic, nullable) NSNumber * keepPreviousSubscriptions;
+@property (nonatomic, copy, nullable) NSNumber * keepPreviousSubscriptions;
 
 /**
  * Whether the subscription should automatically try to re-establish if it
@@ -123,9 +129,10 @@
  * called again.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * autoResubscribe;
+@property (nonatomic, copy, nullable) NSNumber * autoResubscribe;
 
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 
 @end
 
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusterConstants.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusterConstants.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusterConstants.h	2022-08-03 19:10:50.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusterConstants.h	2022-09-08 00:02:59.000000000 -0400
@@ -23,25 +23,18 @@
 #pragma mark - Clusters IDs
 
 typedef NS_ENUM(uint32_t, MTRClusterIDType) {
-    MTRClusterPowerConfigurationID = 0x00000001,
-    MTRClusterDeviceTemperatureConfigurationID = 0x00000002,
     MTRClusterIdentifyID = 0x00000003,
     MTRClusterGroupsID = 0x00000004,
     MTRClusterScenesID = 0x00000005,
     MTRClusterOnOffID = 0x00000006,
     MTRClusterOnOffSwitchConfigurationID = 0x00000007,
     MTRClusterLevelControlID = 0x00000008,
-    MTRClusterAlarmsID = 0x00000009,
-    MTRClusterTimeID = 0x0000000A,
     MTRClusterBinaryInputBasicID = 0x0000000F,
-    MTRClusterPowerProfileID = 0x0000001A,
-    MTRClusterApplianceControlID = 0x0000001B,
     MTRClusterPulseWidthModulationID = 0x0000001C,
     MTRClusterDescriptorID = 0x0000001D,
     MTRClusterBindingID = 0x0000001E,
     MTRClusterAccessControlID = 0x0000001F,
-    MTRClusterPollControlID = 0x00000020,
-    MTRClusterBridgedActionsID = 0x00000025,
+    MTRClusterActionsID = 0x00000025,
     MTRClusterBasicID = 0x00000028,
     MTRClusterOtaSoftwareUpdateProviderID = 0x00000029,
     MTRClusterOtaSoftwareUpdateRequestorID = 0x0000002A,
@@ -71,14 +64,12 @@
     MTRClusterProxyValidID = 0x00000044,
     MTRClusterBooleanStateID = 0x00000045,
     MTRClusterModeSelectID = 0x00000050,
-    MTRClusterShadeConfigurationID = 0x00000100,
     MTRClusterDoorLockID = 0x00000101,
     MTRClusterWindowCoveringID = 0x00000102,
     MTRClusterBarrierControlID = 0x00000103,
     MTRClusterPumpConfigurationAndControlID = 0x00000200,
     MTRClusterThermostatID = 0x00000201,
     MTRClusterFanControlID = 0x00000202,
-    MTRClusterDehumidificationControlID = 0x00000203,
     MTRClusterThermostatUserInterfaceConfigurationID = 0x00000204,
     MTRClusterColorControlID = 0x00000300,
     MTRClusterBallastConfigurationID = 0x00000301,
@@ -88,36 +79,6 @@
     MTRClusterFlowMeasurementID = 0x00000404,
     MTRClusterRelativeHumidityMeasurementID = 0x00000405,
     MTRClusterOccupancySensingID = 0x00000406,
-    MTRClusterCarbonMonoxideConcentrationMeasurementID = 0x0000040C,
-    MTRClusterCarbonDioxideConcentrationMeasurementID = 0x0000040D,
-    MTRClusterEthyleneConcentrationMeasurementID = 0x0000040E,
-    MTRClusterEthyleneOxideConcentrationMeasurementID = 0x0000040F,
-    MTRClusterHydrogenConcentrationMeasurementID = 0x00000410,
-    MTRClusterHydrogenSulphideConcentrationMeasurementID = 0x00000411,
-    MTRClusterNitricOxideConcentrationMeasurementID = 0x00000412,
-    MTRClusterNitrogenDioxideConcentrationMeasurementID = 0x00000413,
-    MTRClusterOxygenConcentrationMeasurementID = 0x00000414,
-    MTRClusterOzoneConcentrationMeasurementID = 0x00000415,
-    MTRClusterSulfurDioxideConcentrationMeasurementID = 0x00000416,
-    MTRClusterDissolvedOxygenConcentrationMeasurementID = 0x00000417,
-    MTRClusterBromateConcentrationMeasurementID = 0x00000418,
-    MTRClusterChloraminesConcentrationMeasurementID = 0x00000419,
-    MTRClusterChlorineConcentrationMeasurementID = 0x0000041A,
-    MTRClusterFecalColiformAndEColiConcentrationMeasurementID = 0x0000041B,
-    MTRClusterFluorideConcentrationMeasurementID = 0x0000041C,
-    MTRClusterHaloaceticAcidsConcentrationMeasurementID = 0x0000041D,
-    MTRClusterTotalTrihalomethanesConcentrationMeasurementID = 0x0000041E,
-    MTRClusterTotalColiformBacteriaConcentrationMeasurementID = 0x0000041F,
-    MTRClusterTurbidityConcentrationMeasurementID = 0x00000420,
-    MTRClusterCopperConcentrationMeasurementID = 0x00000421,
-    MTRClusterLeadConcentrationMeasurementID = 0x00000422,
-    MTRClusterManganeseConcentrationMeasurementID = 0x00000423,
-    MTRClusterSulfateConcentrationMeasurementID = 0x00000424,
-    MTRClusterBromodichloromethaneConcentrationMeasurementID = 0x00000425,
-    MTRClusterBromoformConcentrationMeasurementID = 0x00000426,
-    MTRClusterChlorodibromomethaneConcentrationMeasurementID = 0x00000427,
-    MTRClusterChloroformConcentrationMeasurementID = 0x00000428,
-    MTRClusterSodiumConcentrationMeasurementID = 0x00000429,
     MTRClusterWakeOnLanID = 0x00000503,
     MTRClusterChannelID = 0x00000504,
     MTRClusterTargetNavigatorID = 0x00000505,
@@ -130,11 +91,6 @@
     MTRClusterApplicationLauncherID = 0x0000050C,
     MTRClusterApplicationBasicID = 0x0000050D,
     MTRClusterAccountLoginID = 0x0000050E,
-    MTRClusterMessagingID = 0x00000703,
-    MTRClusterApplianceIdentificationID = 0x00000B00,
-    MTRClusterMeterIdentificationID = 0x00000B01,
-    MTRClusterApplianceEventsAndAlertID = 0x00000B02,
-    MTRClusterApplianceStatisticsID = 0x00000B03,
     MTRClusterElectricalMeasurementID = 0x00000B04,
     MTRClusterTestClusterID = 0xFFF1FC05,
 };
@@ -149,86 +105,6 @@
     MTRClusterGlobalAttributeFeatureMapID = 0x0000FFFC,
     MTRClusterGlobalAttributeClusterRevisionID = 0x0000FFFD,
 
-    // Cluster PowerConfiguration attributes
-    MTRClusterPowerConfigurationAttributeMainsVoltageID = 0x00000000,
-    MTRClusterPowerConfigurationAttributeMainsFrequencyID = 0x00000001,
-    MTRClusterPowerConfigurationAttributeMainsAlarmMaskID = 0x00000010,
-    MTRClusterPowerConfigurationAttributeMainsVoltageMinThresholdID = 0x00000011,
-    MTRClusterPowerConfigurationAttributeMainsVoltageMaxThresholdID = 0x00000012,
-    MTRClusterPowerConfigurationAttributeMainsVoltageDwellTripID = 0x00000013,
-    MTRClusterPowerConfigurationAttributeBatteryVoltageID = 0x00000020,
-    MTRClusterPowerConfigurationAttributeBatteryPercentageRemainingID = 0x00000021,
-    MTRClusterPowerConfigurationAttributeBatteryManufacturerID = 0x00000030,
-    MTRClusterPowerConfigurationAttributeBatterySizeID = 0x00000031,
-    MTRClusterPowerConfigurationAttributeBatteryAhrRatingID = 0x00000032,
-    MTRClusterPowerConfigurationAttributeBatteryQuantityID = 0x00000033,
-    MTRClusterPowerConfigurationAttributeBatteryRatedVoltageID = 0x00000034,
-    MTRClusterPowerConfigurationAttributeBatteryAlarmMaskID = 0x00000035,
-    MTRClusterPowerConfigurationAttributeBatteryVoltageMinThresholdID = 0x00000036,
-    MTRClusterPowerConfigurationAttributeBatteryVoltageThreshold1ID = 0x00000037,
-    MTRClusterPowerConfigurationAttributeBatteryVoltageThreshold2ID = 0x00000038,
-    MTRClusterPowerConfigurationAttributeBatteryVoltageThreshold3ID = 0x00000039,
-    MTRClusterPowerConfigurationAttributeBatteryPercentageMinThresholdID = 0x0000003A,
-    MTRClusterPowerConfigurationAttributeBatteryPercentageThreshold1ID = 0x0000003B,
-    MTRClusterPowerConfigurationAttributeBatteryPercentageThreshold2ID = 0x0000003C,
-    MTRClusterPowerConfigurationAttributeBatteryPercentageThreshold3ID = 0x0000003D,
-    MTRClusterPowerConfigurationAttributeBatteryAlarmStateID = 0x0000003E,
-    MTRClusterPowerConfigurationAttributeBattery2VoltageID = 0x00000040,
-    MTRClusterPowerConfigurationAttributeBattery2PercentageRemainingID = 0x00000041,
-    MTRClusterPowerConfigurationAttributeBattery2ManufacturerID = 0x00000050,
-    MTRClusterPowerConfigurationAttributeBattery2SizeID = 0x00000051,
-    MTRClusterPowerConfigurationAttributeBattery2AhrRatingID = 0x00000052,
-    MTRClusterPowerConfigurationAttributeBattery2QuantityID = 0x00000053,
-    MTRClusterPowerConfigurationAttributeBattery2RatedVoltageID = 0x00000054,
-    MTRClusterPowerConfigurationAttributeBattery2AlarmMaskID = 0x00000055,
-    MTRClusterPowerConfigurationAttributeBattery2VoltageMinThresholdID = 0x00000056,
-    MTRClusterPowerConfigurationAttributeBattery2VoltageThreshold1ID = 0x00000057,
-    MTRClusterPowerConfigurationAttributeBattery2VoltageThreshold2ID = 0x00000058,
-    MTRClusterPowerConfigurationAttributeBattery2VoltageThreshold3ID = 0x00000059,
-    MTRClusterPowerConfigurationAttributeBattery2PercentageMinThresholdID = 0x0000005A,
-    MTRClusterPowerConfigurationAttributeBattery2PercentageThreshold1ID = 0x0000005B,
-    MTRClusterPowerConfigurationAttributeBattery2PercentageThreshold2ID = 0x0000005C,
-    MTRClusterPowerConfigurationAttributeBattery2PercentageThreshold3ID = 0x0000005D,
-    MTRClusterPowerConfigurationAttributeBattery2AlarmStateID = 0x0000005E,
-    MTRClusterPowerConfigurationAttributeBattery3VoltageID = 0x00000060,
-    MTRClusterPowerConfigurationAttributeBattery3PercentageRemainingID = 0x00000061,
-    MTRClusterPowerConfigurationAttributeBattery3ManufacturerID = 0x00000070,
-    MTRClusterPowerConfigurationAttributeBattery3SizeID = 0x00000071,
-    MTRClusterPowerConfigurationAttributeBattery3AhrRatingID = 0x00000072,
-    MTRClusterPowerConfigurationAttributeBattery3QuantityID = 0x00000073,
-    MTRClusterPowerConfigurationAttributeBattery3RatedVoltageID = 0x00000074,
-    MTRClusterPowerConfigurationAttributeBattery3AlarmMaskID = 0x00000075,
-    MTRClusterPowerConfigurationAttributeBattery3VoltageMinThresholdID = 0x00000076,
-    MTRClusterPowerConfigurationAttributeBattery3VoltageThreshold1ID = 0x00000077,
-    MTRClusterPowerConfigurationAttributeBattery3VoltageThreshold2ID = 0x00000078,
-    MTRClusterPowerConfigurationAttributeBattery3VoltageThreshold3ID = 0x00000079,
-    MTRClusterPowerConfigurationAttributeBattery3PercentageMinThresholdID = 0x0000007A,
-    MTRClusterPowerConfigurationAttributeBattery3PercentageThreshold1ID = 0x0000007B,
-    MTRClusterPowerConfigurationAttributeBattery3PercentageThreshold2ID = 0x0000007C,
-    MTRClusterPowerConfigurationAttributeBattery3PercentageThreshold3ID = 0x0000007D,
-    MTRClusterPowerConfigurationAttributeBattery3AlarmStateID = 0x0000007E,
-    MTRClusterPowerConfigurationAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterPowerConfigurationAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterPowerConfigurationAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterPowerConfigurationAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterPowerConfigurationAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster DeviceTemperatureConfiguration attributes
-    MTRClusterDeviceTemperatureConfigurationAttributeCurrentTemperatureID = 0x00000000,
-    MTRClusterDeviceTemperatureConfigurationAttributeMinTempExperiencedID = 0x00000001,
-    MTRClusterDeviceTemperatureConfigurationAttributeMaxTempExperiencedID = 0x00000002,
-    MTRClusterDeviceTemperatureConfigurationAttributeOverTempTotalDwellID = 0x00000003,
-    MTRClusterDeviceTemperatureConfigurationAttributeDeviceTempAlarmMaskID = 0x00000010,
-    MTRClusterDeviceTemperatureConfigurationAttributeLowTempThresholdID = 0x00000011,
-    MTRClusterDeviceTemperatureConfigurationAttributeHighTempThresholdID = 0x00000012,
-    MTRClusterDeviceTemperatureConfigurationAttributeLowTempDwellTripPointID = 0x00000013,
-    MTRClusterDeviceTemperatureConfigurationAttributeHighTempDwellTripPointID = 0x00000014,
-    MTRClusterDeviceTemperatureConfigurationAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterDeviceTemperatureConfigurationAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterDeviceTemperatureConfigurationAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterDeviceTemperatureConfigurationAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterDeviceTemperatureConfigurationAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
     // Cluster Identify attributes
     MTRClusterIdentifyAttributeIdentifyTimeID = 0x00000000,
     MTRClusterIdentifyAttributeIdentifyTypeID = 0x00000001,
@@ -301,31 +177,6 @@
     MTRClusterLevelControlAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
     MTRClusterLevelControlAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
 
-    // Cluster Alarms attributes
-    MTRClusterAlarmsAttributeAlarmCountID = 0x00000000,
-    MTRClusterAlarmsAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterAlarmsAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterAlarmsAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterAlarmsAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterAlarmsAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster Time attributes
-    MTRClusterTimeAttributeTimeID = 0x00000000,
-    MTRClusterTimeAttributeTimeStatusID = 0x00000001,
-    MTRClusterTimeAttributeTimeZoneID = 0x00000002,
-    MTRClusterTimeAttributeDstStartID = 0x00000003,
-    MTRClusterTimeAttributeDstEndID = 0x00000004,
-    MTRClusterTimeAttributeDstShiftID = 0x00000005,
-    MTRClusterTimeAttributeStandardTimeID = 0x00000006,
-    MTRClusterTimeAttributeLocalTimeID = 0x00000007,
-    MTRClusterTimeAttributeLastSetTimeID = 0x00000008,
-    MTRClusterTimeAttributeValidUntilTimeID = 0x00000009,
-    MTRClusterTimeAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterTimeAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterTimeAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterTimeAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterTimeAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
     // Cluster BinaryInputBasic attributes
     MTRClusterBinaryInputBasicAttributeActiveTextID = 0x00000004,
     MTRClusterBinaryInputBasicAttributeDescriptionID = 0x0000001C,
@@ -342,28 +193,6 @@
     MTRClusterBinaryInputBasicAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
     MTRClusterBinaryInputBasicAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
 
-    // Cluster PowerProfile attributes
-    MTRClusterPowerProfileAttributeTotalProfileNumID = 0x00000000,
-    MTRClusterPowerProfileAttributeMultipleSchedulingID = 0x00000001,
-    MTRClusterPowerProfileAttributeEnergyFormattingID = 0x00000002,
-    MTRClusterPowerProfileAttributeEnergyRemoteID = 0x00000003,
-    MTRClusterPowerProfileAttributeScheduleModeID = 0x00000004,
-    MTRClusterPowerProfileAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterPowerProfileAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterPowerProfileAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterPowerProfileAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterPowerProfileAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster ApplianceControl attributes
-    MTRClusterApplianceControlAttributeStartTimeID = 0x00000000,
-    MTRClusterApplianceControlAttributeFinishTimeID = 0x00000001,
-    MTRClusterApplianceControlAttributeRemainingTimeID = 0x00000002,
-    MTRClusterApplianceControlAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterApplianceControlAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterApplianceControlAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterApplianceControlAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterApplianceControlAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
     // Cluster PulseWidthModulation attributes
     MTRClusterPulseWidthModulationAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
     MTRClusterPulseWidthModulationAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
@@ -402,29 +231,15 @@
     MTRClusterAccessControlAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
     MTRClusterAccessControlAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
 
-    // Cluster PollControl attributes
-    MTRClusterPollControlAttributeCheckInIntervalID = 0x00000000,
-    MTRClusterPollControlAttributeLongPollIntervalID = 0x00000001,
-    MTRClusterPollControlAttributeShortPollIntervalID = 0x00000002,
-    MTRClusterPollControlAttributeFastPollTimeoutID = 0x00000003,
-    MTRClusterPollControlAttributeCheckInIntervalMinID = 0x00000004,
-    MTRClusterPollControlAttributeLongPollIntervalMinID = 0x00000005,
-    MTRClusterPollControlAttributeFastPollTimeoutMaxID = 0x00000006,
-    MTRClusterPollControlAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterPollControlAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterPollControlAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterPollControlAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterPollControlAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster BridgedActions attributes
-    MTRClusterBridgedActionsAttributeActionListID = 0x00000000,
-    MTRClusterBridgedActionsAttributeEndpointListID = 0x00000001,
-    MTRClusterBridgedActionsAttributeSetupUrlID = 0x00000002,
-    MTRClusterBridgedActionsAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterBridgedActionsAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterBridgedActionsAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterBridgedActionsAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterBridgedActionsAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
+    // Cluster Actions attributes
+    MTRClusterActionsAttributeActionListID = 0x00000000,
+    MTRClusterActionsAttributeEndpointListsID = 0x00000001,
+    MTRClusterActionsAttributeSetupURLID = 0x00000002,
+    MTRClusterActionsAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
+    MTRClusterActionsAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
+    MTRClusterActionsAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
+    MTRClusterActionsAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
+    MTRClusterActionsAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
 
     // Cluster Basic attributes
     MTRClusterBasicAttributeDataModelRevisionID = 0x00000000,
@@ -666,7 +481,7 @@
     MTRClusterThreadNetworkDiagnosticsAttributePendingTimestampID = 0x00000039,
     MTRClusterThreadNetworkDiagnosticsAttributeDelayID = 0x0000003A,
     MTRClusterThreadNetworkDiagnosticsAttributeSecurityPolicyID = 0x0000003B,
-    MTRClusterThreadNetworkDiagnosticsAttributeChannelMaskID = 0x0000003C,
+    MTRClusterThreadNetworkDiagnosticsAttributeChannelPage0MaskID = 0x0000003C,
     MTRClusterThreadNetworkDiagnosticsAttributeOperationalDatasetComponentsID = 0x0000003D,
     MTRClusterThreadNetworkDiagnosticsAttributeActiveNetworkFaultsListID = 0x0000003E,
     MTRClusterThreadNetworkDiagnosticsAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
@@ -712,6 +527,16 @@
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
@@ -842,18 +667,6 @@
     MTRClusterModeSelectAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
     MTRClusterModeSelectAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
 
-    // Cluster ShadeConfiguration attributes
-    MTRClusterShadeConfigurationAttributePhysicalClosedLimitID = 0x00000000,
-    MTRClusterShadeConfigurationAttributeMotorStepSizeID = 0x00000001,
-    MTRClusterShadeConfigurationAttributeStatusID = 0x00000002,
-    MTRClusterShadeConfigurationAttributeClosedLimitID = 0x00000010,
-    MTRClusterShadeConfigurationAttributeModeID = 0x00000011,
-    MTRClusterShadeConfigurationAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterShadeConfigurationAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterShadeConfigurationAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterShadeConfigurationAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterShadeConfigurationAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
     // Cluster DoorLock attributes
     MTRClusterDoorLockAttributeLockStateID = 0x00000000,
     MTRClusterDoorLockAttributeLockTypeID = 0x00000001,
@@ -1047,21 +860,6 @@
     MTRClusterFanControlAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
     MTRClusterFanControlAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
 
-    // Cluster DehumidificationControl attributes
-    MTRClusterDehumidificationControlAttributeRelativeHumidityID = 0x00000000,
-    MTRClusterDehumidificationControlAttributeDehumidificationCoolingID = 0x00000001,
-    MTRClusterDehumidificationControlAttributeRhDehumidificationSetpointID = 0x00000010,
-    MTRClusterDehumidificationControlAttributeRelativeHumidityModeID = 0x00000011,
-    MTRClusterDehumidificationControlAttributeDehumidificationLockoutID = 0x00000012,
-    MTRClusterDehumidificationControlAttributeDehumidificationHysteresisID = 0x00000013,
-    MTRClusterDehumidificationControlAttributeDehumidificationMaxCoolID = 0x00000014,
-    MTRClusterDehumidificationControlAttributeRelativeHumidityDisplayID = 0x00000015,
-    MTRClusterDehumidificationControlAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterDehumidificationControlAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterDehumidificationControlAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterDehumidificationControlAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterDehumidificationControlAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
     // Cluster ThermostatUserInterfaceConfiguration attributes
     MTRClusterThermostatUserInterfaceConfigurationAttributeTemperatureDisplayModeID = 0x00000000,
     MTRClusterThermostatUserInterfaceConfigurationAttributeKeypadLockoutID = 0x00000001,
@@ -1137,11 +935,9 @@
     MTRClusterBallastConfigurationAttributeBallastStatusID = 0x00000002,
     MTRClusterBallastConfigurationAttributeMinLevelID = 0x00000010,
     MTRClusterBallastConfigurationAttributeMaxLevelID = 0x00000011,
-    MTRClusterBallastConfigurationAttributePowerOnLevelID = 0x00000012,
-    MTRClusterBallastConfigurationAttributePowerOnFadeTimeID = 0x00000013,
-    MTRClusterBallastConfigurationAttributeIntrinsicBallastFactorID = 0x00000014,
+    MTRClusterBallastConfigurationAttributeIntrinsicBalanceFactorID = 0x00000014,
     MTRClusterBallastConfigurationAttributeBallastFactorAdjustmentID = 0x00000015,
-    MTRClusterBallastConfigurationAttributeLampQualityID = 0x00000020,
+    MTRClusterBallastConfigurationAttributeLampQuantityID = 0x00000020,
     MTRClusterBallastConfigurationAttributeLampTypeID = 0x00000030,
     MTRClusterBallastConfigurationAttributeLampManufacturerID = 0x00000031,
     MTRClusterBallastConfigurationAttributeLampRatedHoursID = 0x00000032,
@@ -1234,358 +1030,6 @@
     MTRClusterOccupancySensingAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
     MTRClusterOccupancySensingAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
 
-    // Cluster CarbonMonoxideConcentrationMeasurement attributes
-    MTRClusterCarbonMonoxideConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterCarbonMonoxideConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterCarbonMonoxideConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterCarbonMonoxideConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterCarbonMonoxideConcentrationMeasurementAttributeGeneratedCommandListID
-    = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterCarbonMonoxideConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterCarbonMonoxideConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterCarbonMonoxideConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterCarbonMonoxideConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster CarbonDioxideConcentrationMeasurement attributes
-    MTRClusterCarbonDioxideConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterCarbonDioxideConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterCarbonDioxideConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterCarbonDioxideConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterCarbonDioxideConcentrationMeasurementAttributeGeneratedCommandListID
-    = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterCarbonDioxideConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterCarbonDioxideConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterCarbonDioxideConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterCarbonDioxideConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster EthyleneConcentrationMeasurement attributes
-    MTRClusterEthyleneConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterEthyleneConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterEthyleneConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterEthyleneConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterEthyleneConcentrationMeasurementAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterEthyleneConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterEthyleneConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterEthyleneConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterEthyleneConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster EthyleneOxideConcentrationMeasurement attributes
-    MTRClusterEthyleneOxideConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterEthyleneOxideConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterEthyleneOxideConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterEthyleneOxideConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterEthyleneOxideConcentrationMeasurementAttributeGeneratedCommandListID
-    = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterEthyleneOxideConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterEthyleneOxideConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterEthyleneOxideConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterEthyleneOxideConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster HydrogenConcentrationMeasurement attributes
-    MTRClusterHydrogenConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterHydrogenConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterHydrogenConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterHydrogenConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterHydrogenConcentrationMeasurementAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterHydrogenConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterHydrogenConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterHydrogenConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterHydrogenConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster HydrogenSulphideConcentrationMeasurement attributes
-    MTRClusterHydrogenSulphideConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterHydrogenSulphideConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterHydrogenSulphideConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterHydrogenSulphideConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterHydrogenSulphideConcentrationMeasurementAttributeGeneratedCommandListID
-    = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterHydrogenSulphideConcentrationMeasurementAttributeAcceptedCommandListID
-    = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterHydrogenSulphideConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterHydrogenSulphideConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterHydrogenSulphideConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster NitricOxideConcentrationMeasurement attributes
-    MTRClusterNitricOxideConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterNitricOxideConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterNitricOxideConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterNitricOxideConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterNitricOxideConcentrationMeasurementAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterNitricOxideConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterNitricOxideConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterNitricOxideConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterNitricOxideConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster NitrogenDioxideConcentrationMeasurement attributes
-    MTRClusterNitrogenDioxideConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterNitrogenDioxideConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterNitrogenDioxideConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterNitrogenDioxideConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterNitrogenDioxideConcentrationMeasurementAttributeGeneratedCommandListID
-    = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterNitrogenDioxideConcentrationMeasurementAttributeAcceptedCommandListID
-    = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterNitrogenDioxideConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterNitrogenDioxideConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterNitrogenDioxideConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster OxygenConcentrationMeasurement attributes
-    MTRClusterOxygenConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterOxygenConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterOxygenConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterOxygenConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterOxygenConcentrationMeasurementAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterOxygenConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterOxygenConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterOxygenConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterOxygenConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster OzoneConcentrationMeasurement attributes
-    MTRClusterOzoneConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterOzoneConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterOzoneConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterOzoneConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterOzoneConcentrationMeasurementAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterOzoneConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterOzoneConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterOzoneConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterOzoneConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster SulfurDioxideConcentrationMeasurement attributes
-    MTRClusterSulfurDioxideConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterSulfurDioxideConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterSulfurDioxideConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterSulfurDioxideConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterSulfurDioxideConcentrationMeasurementAttributeGeneratedCommandListID
-    = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterSulfurDioxideConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterSulfurDioxideConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterSulfurDioxideConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterSulfurDioxideConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster DissolvedOxygenConcentrationMeasurement attributes
-    MTRClusterDissolvedOxygenConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterDissolvedOxygenConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterDissolvedOxygenConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterDissolvedOxygenConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterDissolvedOxygenConcentrationMeasurementAttributeGeneratedCommandListID
-    = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterDissolvedOxygenConcentrationMeasurementAttributeAcceptedCommandListID
-    = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterDissolvedOxygenConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterDissolvedOxygenConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterDissolvedOxygenConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster BromateConcentrationMeasurement attributes
-    MTRClusterBromateConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterBromateConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterBromateConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterBromateConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterBromateConcentrationMeasurementAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterBromateConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterBromateConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterBromateConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterBromateConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster ChloraminesConcentrationMeasurement attributes
-    MTRClusterChloraminesConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterChloraminesConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterChloraminesConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterChloraminesConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterChloraminesConcentrationMeasurementAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterChloraminesConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterChloraminesConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterChloraminesConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterChloraminesConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster ChlorineConcentrationMeasurement attributes
-    MTRClusterChlorineConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterChlorineConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterChlorineConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterChlorineConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterChlorineConcentrationMeasurementAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterChlorineConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterChlorineConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterChlorineConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterChlorineConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster FecalColiformAndEColiConcentrationMeasurement attributes
-    MTRClusterFecalColiformAndEColiConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterFecalColiformAndEColiConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterFecalColiformAndEColiConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterFecalColiformAndEColiConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterFecalColiformAndEColiConcentrationMeasurementAttributeGeneratedCommandListID
-    = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterFecalColiformAndEColiConcentrationMeasurementAttributeAcceptedCommandListID
-    = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterFecalColiformAndEColiConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterFecalColiformAndEColiConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterFecalColiformAndEColiConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster FluorideConcentrationMeasurement attributes
-    MTRClusterFluorideConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterFluorideConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterFluorideConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterFluorideConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterFluorideConcentrationMeasurementAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterFluorideConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterFluorideConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterFluorideConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterFluorideConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster HaloaceticAcidsConcentrationMeasurement attributes
-    MTRClusterHaloaceticAcidsConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterHaloaceticAcidsConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterHaloaceticAcidsConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterHaloaceticAcidsConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterHaloaceticAcidsConcentrationMeasurementAttributeGeneratedCommandListID
-    = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterHaloaceticAcidsConcentrationMeasurementAttributeAcceptedCommandListID
-    = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterHaloaceticAcidsConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterHaloaceticAcidsConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterHaloaceticAcidsConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster TotalTrihalomethanesConcentrationMeasurement attributes
-    MTRClusterTotalTrihalomethanesConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterTotalTrihalomethanesConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterTotalTrihalomethanesConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterTotalTrihalomethanesConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterTotalTrihalomethanesConcentrationMeasurementAttributeGeneratedCommandListID
-    = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterTotalTrihalomethanesConcentrationMeasurementAttributeAcceptedCommandListID
-    = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterTotalTrihalomethanesConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterTotalTrihalomethanesConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterTotalTrihalomethanesConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster TotalColiformBacteriaConcentrationMeasurement attributes
-    MTRClusterTotalColiformBacteriaConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterTotalColiformBacteriaConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterTotalColiformBacteriaConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterTotalColiformBacteriaConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterTotalColiformBacteriaConcentrationMeasurementAttributeGeneratedCommandListID
-    = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterTotalColiformBacteriaConcentrationMeasurementAttributeAcceptedCommandListID
-    = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterTotalColiformBacteriaConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterTotalColiformBacteriaConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterTotalColiformBacteriaConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster TurbidityConcentrationMeasurement attributes
-    MTRClusterTurbidityConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterTurbidityConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterTurbidityConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterTurbidityConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterTurbidityConcentrationMeasurementAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterTurbidityConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterTurbidityConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterTurbidityConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterTurbidityConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster CopperConcentrationMeasurement attributes
-    MTRClusterCopperConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterCopperConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterCopperConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterCopperConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterCopperConcentrationMeasurementAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterCopperConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterCopperConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterCopperConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterCopperConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster LeadConcentrationMeasurement attributes
-    MTRClusterLeadConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterLeadConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterLeadConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterLeadConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterLeadConcentrationMeasurementAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterLeadConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterLeadConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterLeadConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterLeadConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster ManganeseConcentrationMeasurement attributes
-    MTRClusterManganeseConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterManganeseConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterManganeseConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterManganeseConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterManganeseConcentrationMeasurementAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterManganeseConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterManganeseConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterManganeseConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterManganeseConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster SulfateConcentrationMeasurement attributes
-    MTRClusterSulfateConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterSulfateConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterSulfateConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterSulfateConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterSulfateConcentrationMeasurementAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterSulfateConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterSulfateConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterSulfateConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterSulfateConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster BromodichloromethaneConcentrationMeasurement attributes
-    MTRClusterBromodichloromethaneConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterBromodichloromethaneConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterBromodichloromethaneConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterBromodichloromethaneConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterBromodichloromethaneConcentrationMeasurementAttributeGeneratedCommandListID
-    = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterBromodichloromethaneConcentrationMeasurementAttributeAcceptedCommandListID
-    = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterBromodichloromethaneConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterBromodichloromethaneConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterBromodichloromethaneConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster BromoformConcentrationMeasurement attributes
-    MTRClusterBromoformConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterBromoformConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterBromoformConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterBromoformConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterBromoformConcentrationMeasurementAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterBromoformConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterBromoformConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterBromoformConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterBromoformConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster ChlorodibromomethaneConcentrationMeasurement attributes
-    MTRClusterChlorodibromomethaneConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterChlorodibromomethaneConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterChlorodibromomethaneConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterChlorodibromomethaneConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterChlorodibromomethaneConcentrationMeasurementAttributeGeneratedCommandListID
-    = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterChlorodibromomethaneConcentrationMeasurementAttributeAcceptedCommandListID
-    = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterChlorodibromomethaneConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterChlorodibromomethaneConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterChlorodibromomethaneConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster ChloroformConcentrationMeasurement attributes
-    MTRClusterChloroformConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterChloroformConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterChloroformConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterChloroformConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterChloroformConcentrationMeasurementAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterChloroformConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterChloroformConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterChloroformConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterChloroformConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster SodiumConcentrationMeasurement attributes
-    MTRClusterSodiumConcentrationMeasurementAttributeMeasuredValueID = 0x00000000,
-    MTRClusterSodiumConcentrationMeasurementAttributeMinMeasuredValueID = 0x00000001,
-    MTRClusterSodiumConcentrationMeasurementAttributeMaxMeasuredValueID = 0x00000002,
-    MTRClusterSodiumConcentrationMeasurementAttributeToleranceID = 0x00000003,
-    MTRClusterSodiumConcentrationMeasurementAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterSodiumConcentrationMeasurementAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterSodiumConcentrationMeasurementAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterSodiumConcentrationMeasurementAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterSodiumConcentrationMeasurementAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
     // Cluster WakeOnLan attributes
     MTRClusterWakeOnLanAttributeMACAddressID = 0x00000000,
     MTRClusterWakeOnLanAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
@@ -1699,67 +1143,6 @@
     MTRClusterAccountLoginAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
     MTRClusterAccountLoginAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
 
-    // Cluster Messaging attributes
-    MTRClusterMessagingAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterMessagingAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterMessagingAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterMessagingAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterMessagingAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster ApplianceIdentification attributes
-    MTRClusterApplianceIdentificationAttributeBasicIdentificationID = 0x00000000,
-    MTRClusterApplianceIdentificationAttributeCompanyNameID = 0x00000010,
-    MTRClusterApplianceIdentificationAttributeCompanyIdID = 0x00000011,
-    MTRClusterApplianceIdentificationAttributeBrandNameID = 0x00000012,
-    MTRClusterApplianceIdentificationAttributeBrandIdID = 0x00000013,
-    MTRClusterApplianceIdentificationAttributeModelID = 0x00000014,
-    MTRClusterApplianceIdentificationAttributePartNumberID = 0x00000015,
-    MTRClusterApplianceIdentificationAttributeProductRevisionID = 0x00000016,
-    MTRClusterApplianceIdentificationAttributeSoftwareRevisionID = 0x00000017,
-    MTRClusterApplianceIdentificationAttributeProductTypeNameID = 0x00000018,
-    MTRClusterApplianceIdentificationAttributeProductTypeIdID = 0x00000019,
-    MTRClusterApplianceIdentificationAttributeCecedSpecificationVersionID = 0x0000001A,
-    MTRClusterApplianceIdentificationAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterApplianceIdentificationAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterApplianceIdentificationAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterApplianceIdentificationAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterApplianceIdentificationAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster MeterIdentification attributes
-    MTRClusterMeterIdentificationAttributeCompanyNameID = 0x00000000,
-    MTRClusterMeterIdentificationAttributeMeterTypeIdID = 0x00000001,
-    MTRClusterMeterIdentificationAttributeDataQualityIdID = 0x00000004,
-    MTRClusterMeterIdentificationAttributeCustomerNameID = 0x00000005,
-    MTRClusterMeterIdentificationAttributeModelID = 0x00000006,
-    MTRClusterMeterIdentificationAttributePartNumberID = 0x00000007,
-    MTRClusterMeterIdentificationAttributeProductRevisionID = 0x00000008,
-    MTRClusterMeterIdentificationAttributeSoftwareRevisionID = 0x0000000A,
-    MTRClusterMeterIdentificationAttributeUtilityNameID = 0x0000000B,
-    MTRClusterMeterIdentificationAttributePodID = 0x0000000C,
-    MTRClusterMeterIdentificationAttributeAvailablePowerID = 0x0000000D,
-    MTRClusterMeterIdentificationAttributePowerThresholdID = 0x0000000E,
-    MTRClusterMeterIdentificationAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterMeterIdentificationAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterMeterIdentificationAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterMeterIdentificationAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterMeterIdentificationAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster ApplianceEventsAndAlert attributes
-    MTRClusterApplianceEventsAndAlertAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterApplianceEventsAndAlertAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterApplianceEventsAndAlertAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterApplianceEventsAndAlertAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterApplianceEventsAndAlertAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
-    // Cluster ApplianceStatistics attributes
-    MTRClusterApplianceStatisticsAttributeLogMaxSizeID = 0x00000000,
-    MTRClusterApplianceStatisticsAttributeLogQueueMaxSizeID = 0x00000001,
-    MTRClusterApplianceStatisticsAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
-    MTRClusterApplianceStatisticsAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
-    MTRClusterApplianceStatisticsAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
-    MTRClusterApplianceStatisticsAttributeFeatureMapID = MTRClusterGlobalAttributeFeatureMapID,
-    MTRClusterApplianceStatisticsAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
-
     // Cluster ElectricalMeasurement attributes
     MTRClusterElectricalMeasurementAttributeMeasurementTypeID = 0x00000000,
     MTRClusterElectricalMeasurementAttributeDcVoltageID = 0x00000100,
@@ -2044,67 +1427,19 @@
     MTRClusterLevelControlCommandStopWithOnOffID = 0x00000007,
     MTRClusterLevelControlCommandMoveToClosestFrequencyID = 0x00000008,
 
-    // Cluster Alarms commands
-    MTRClusterAlarmsCommandResetAlarmID = 0x00000000,
-    MTRClusterAlarmsCommandAlarmID = 0x00000000,
-    MTRClusterAlarmsCommandResetAllAlarmsID = 0x00000001,
-    MTRClusterAlarmsCommandGetAlarmResponseID = 0x00000001,
-    MTRClusterAlarmsCommandGetAlarmID = 0x00000002,
-    MTRClusterAlarmsCommandResetAlarmLogID = 0x00000003,
-
-    // Cluster PowerProfile commands
-    MTRClusterPowerProfileCommandPowerProfileRequestID = 0x00000000,
-    MTRClusterPowerProfileCommandPowerProfileNotificationID = 0x00000000,
-    MTRClusterPowerProfileCommandPowerProfileStateRequestID = 0x00000001,
-    MTRClusterPowerProfileCommandPowerProfileResponseID = 0x00000001,
-    MTRClusterPowerProfileCommandGetPowerProfilePriceResponseID = 0x00000002,
-    MTRClusterPowerProfileCommandPowerProfileStateResponseID = 0x00000002,
-    MTRClusterPowerProfileCommandGetOverallSchedulePriceResponseID = 0x00000003,
-    MTRClusterPowerProfileCommandGetPowerProfilePriceID = 0x00000003,
-    MTRClusterPowerProfileCommandEnergyPhasesScheduleNotificationID = 0x00000004,
-    MTRClusterPowerProfileCommandPowerProfilesStateNotificationID = 0x00000004,
-    MTRClusterPowerProfileCommandEnergyPhasesScheduleResponseID = 0x00000005,
-    MTRClusterPowerProfileCommandGetOverallSchedulePriceID = 0x00000005,
-    MTRClusterPowerProfileCommandPowerProfileScheduleConstraintsRequestID = 0x00000006,
-    MTRClusterPowerProfileCommandEnergyPhasesScheduleRequestID = 0x00000006,
-    MTRClusterPowerProfileCommandEnergyPhasesScheduleStateRequestID = 0x00000007,
-    MTRClusterPowerProfileCommandEnergyPhasesScheduleStateResponseID = 0x00000007,
-    MTRClusterPowerProfileCommandGetPowerProfilePriceExtendedResponseID = 0x00000008,
-    MTRClusterPowerProfileCommandEnergyPhasesScheduleStateNotificationID = 0x00000008,
-    MTRClusterPowerProfileCommandPowerProfileScheduleConstraintsNotificationID = 0x00000009,
-    MTRClusterPowerProfileCommandPowerProfileScheduleConstraintsResponseID = 0x0000000A,
-    MTRClusterPowerProfileCommandGetPowerProfilePriceExtendedID = 0x0000000B,
-
-    // Cluster ApplianceControl commands
-    MTRClusterApplianceControlCommandExecutionOfACommandID = 0x00000000,
-    MTRClusterApplianceControlCommandSignalStateResponseID = 0x00000000,
-    MTRClusterApplianceControlCommandSignalStateID = 0x00000001,
-    MTRClusterApplianceControlCommandSignalStateNotificationID = 0x00000001,
-    MTRClusterApplianceControlCommandWriteFunctionsID = 0x00000002,
-    MTRClusterApplianceControlCommandOverloadPauseResumeID = 0x00000003,
-    MTRClusterApplianceControlCommandOverloadPauseID = 0x00000004,
-    MTRClusterApplianceControlCommandOverloadWarningID = 0x00000005,
-
-    // Cluster PollControl commands
-    MTRClusterPollControlCommandCheckInID = 0x00000000,
-    MTRClusterPollControlCommandCheckInResponseID = 0x00000000,
-    MTRClusterPollControlCommandFastPollStopID = 0x00000001,
-    MTRClusterPollControlCommandSetLongPollIntervalID = 0x00000002,
-    MTRClusterPollControlCommandSetShortPollIntervalID = 0x00000003,
-
-    // Cluster BridgedActions commands
-    MTRClusterBridgedActionsCommandInstantActionID = 0x00000000,
-    MTRClusterBridgedActionsCommandInstantActionWithTransitionID = 0x00000001,
-    MTRClusterBridgedActionsCommandStartActionID = 0x00000002,
-    MTRClusterBridgedActionsCommandStartActionWithDurationID = 0x00000003,
-    MTRClusterBridgedActionsCommandStopActionID = 0x00000004,
-    MTRClusterBridgedActionsCommandPauseActionID = 0x00000005,
-    MTRClusterBridgedActionsCommandPauseActionWithDurationID = 0x00000006,
-    MTRClusterBridgedActionsCommandResumeActionID = 0x00000007,
-    MTRClusterBridgedActionsCommandEnableActionID = 0x00000008,
-    MTRClusterBridgedActionsCommandEnableActionWithDurationID = 0x00000009,
-    MTRClusterBridgedActionsCommandDisableActionID = 0x0000000A,
-    MTRClusterBridgedActionsCommandDisableActionWithDurationID = 0x0000000B,
+    // Cluster Actions commands
+    MTRClusterActionsCommandInstantActionID = 0x00000000,
+    MTRClusterActionsCommandInstantActionWithTransitionID = 0x00000001,
+    MTRClusterActionsCommandStartActionID = 0x00000002,
+    MTRClusterActionsCommandStartActionWithDurationID = 0x00000003,
+    MTRClusterActionsCommandStopActionID = 0x00000004,
+    MTRClusterActionsCommandPauseActionID = 0x00000005,
+    MTRClusterActionsCommandPauseActionWithDurationID = 0x00000006,
+    MTRClusterActionsCommandResumeActionID = 0x00000007,
+    MTRClusterActionsCommandEnableActionID = 0x00000008,
+    MTRClusterActionsCommandEnableActionWithDurationID = 0x00000009,
+    MTRClusterActionsCommandDisableActionID = 0x0000000A,
+    MTRClusterActionsCommandDisableActionWithDurationID = 0x0000000B,
 
     // Cluster Basic commands
     MTRClusterBasicCommandMfgSpecificPingID = 0x10020000,
@@ -2157,6 +1492,9 @@
     // Cluster EthernetNetworkDiagnostics commands
     MTRClusterEthernetNetworkDiagnosticsCommandResetCountsID = 0x00000000,
 
+    // Cluster TimeSynchronization commands
+    MTRClusterTimeSynchronizationCommandSetUtcTimeID = 0x00000000,
+
     // Cluster AdministratorCommissioning commands
     MTRClusterAdministratorCommissioningCommandOpenCommissioningWindowID = 0x00000000,
     MTRClusterAdministratorCommissioningCommandOpenBasicCommissioningWindowID = 0x00000001,
@@ -2312,29 +1650,6 @@
     MTRClusterAccountLoginCommandLoginID = 0x00000002,
     MTRClusterAccountLoginCommandLogoutID = 0x00000003,
 
-    // Cluster Messaging commands
-    MTRClusterMessagingCommandDisplayMessageID = 0x00000000,
-    MTRClusterMessagingCommandGetLastMessageID = 0x00000000,
-    MTRClusterMessagingCommandCancelMessageID = 0x00000001,
-    MTRClusterMessagingCommandMessageConfirmationID = 0x00000001,
-    MTRClusterMessagingCommandDisplayProtectedMessageID = 0x00000002,
-    MTRClusterMessagingCommandGetMessageCancellationID = 0x00000002,
-    MTRClusterMessagingCommandCancelAllMessagesID = 0x00000003,
-
-    // Cluster ApplianceEventsAndAlert commands
-    MTRClusterApplianceEventsAndAlertCommandGetAlertsID = 0x00000000,
-    MTRClusterApplianceEventsAndAlertCommandGetAlertsResponseID = 0x00000000,
-    MTRClusterApplianceEventsAndAlertCommandAlertsNotificationID = 0x00000001,
-    MTRClusterApplianceEventsAndAlertCommandEventsNotificationID = 0x00000002,
-
-    // Cluster ApplianceStatistics commands
-    MTRClusterApplianceStatisticsCommandLogNotificationID = 0x00000000,
-    MTRClusterApplianceStatisticsCommandLogRequestID = 0x00000000,
-    MTRClusterApplianceStatisticsCommandLogResponseID = 0x00000001,
-    MTRClusterApplianceStatisticsCommandLogQueueRequestID = 0x00000001,
-    MTRClusterApplianceStatisticsCommandLogQueueResponseID = 0x00000002,
-    MTRClusterApplianceStatisticsCommandStatisticsAvailableID = 0x00000003,
-
     // Cluster ElectricalMeasurement commands
     MTRClusterElectricalMeasurementCommandGetProfileInfoResponseCommandID = 0x00000000,
     MTRClusterElectricalMeasurementCommandGetProfileInfoCommandID = 0x00000000,
@@ -2386,9 +1701,9 @@
     MTRClusterAccessControlEventAccessControlEntryChangedID = 0x00000000,
     MTRClusterAccessControlEventAccessControlExtensionChangedID = 0x00000001,
 
-    // Cluster BridgedActions events
-    MTRClusterBridgedActionsEventStateChangedID = 0x00000000,
-    MTRClusterBridgedActionsEventActionFailedID = 0x00000001,
+    // Cluster Actions events
+    MTRClusterActionsEventStateChangedID = 0x00000000,
+    MTRClusterActionsEventActionFailedID = 0x00000001,
 
     // Cluster Basic events
     MTRClusterBasicEventStartUpID = 0x00000000,
@@ -2412,6 +1727,7 @@
 
     // Cluster ThreadNetworkDiagnostics events
     MTRClusterThreadNetworkDiagnosticsEventConnectionStatusID = 0x00000000,
+    MTRClusterThreadNetworkDiagnosticsEventNetworkFaultChangeID = 0x00000001,
 
     // Cluster WiFiNetworkDiagnostics events
     MTRClusterWiFiNetworkDiagnosticsEventDisconnectionID = 0x00000000,
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusters.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusters.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusters.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusters.h	2022-09-07 23:55:48.000000000 -0400
@@ -0,0 +1,5286 @@
+/*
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
+// THIS FILE IS GENERATED BY ZAP
+
+#import <Foundation/Foundation.h>
+
+#import <Matter/MTRAttributeCacheContainer.h>
+
+#import <Matter/MTRBaseClusters.h>
+#import <Matter/MTRCluster.h>
+#import <Matter/MTRCommandPayloadsObjc.h>
+#import <Matter/MTRDevice.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ * Cluster Identify
+ *
+ */
+@interface MTRClusterIdentify : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)identifyWithParams:(MTRIdentifyClusterIdentifyParams *)params
+            expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+     expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+         completionHandler:(StatusCompletion)completionHandler;
+- (void)triggerEffectWithParams:(MTRIdentifyClusterTriggerEffectParams *)params
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+              completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeIdentifyTimeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeIdentifyTimeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeIdentifyTimeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeIdentifyTypeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Groups
+ *
+ */
+@interface MTRClusterGroups : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)addGroupWithParams:(MTRGroupsClusterAddGroupParams *)params
+            expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+     expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+         completionHandler:
+             (void (^)(MTRGroupsClusterAddGroupResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
+- (void)viewGroupWithParams:(MTRGroupsClusterViewGroupParams *)params
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+          completionHandler:
+              (void (^)(MTRGroupsClusterViewGroupResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
+- (void)getGroupMembershipWithParams:(MTRGroupsClusterGetGroupMembershipParams *)params
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                   completionHandler:(void (^)(MTRGroupsClusterGetGroupMembershipResponseParams * _Nullable data,
+                                         NSError * _Nullable error))completionHandler;
+- (void)removeGroupWithParams:(MTRGroupsClusterRemoveGroupParams *)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:
+                (void (^)(MTRGroupsClusterRemoveGroupResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
+- (void)removeAllGroupsWithParams:(MTRGroupsClusterRemoveAllGroupsParams * _Nullable)params
+                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                completionHandler:(StatusCompletion)completionHandler;
+- (void)removeAllGroupsWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                        completionHandler:(StatusCompletion)completionHandler;
+- (void)addGroupIfIdentifyingWithParams:(MTRGroupsClusterAddGroupIfIdentifyingParams *)params
+                         expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                  expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                      completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeNameSupportWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Scenes
+ *
+ */
+@interface MTRClusterScenes : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)addSceneWithParams:(MTRScenesClusterAddSceneParams *)params
+            expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+     expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+         completionHandler:
+             (void (^)(MTRScenesClusterAddSceneResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
+- (void)viewSceneWithParams:(MTRScenesClusterViewSceneParams *)params
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+          completionHandler:
+              (void (^)(MTRScenesClusterViewSceneResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
+- (void)removeSceneWithParams:(MTRScenesClusterRemoveSceneParams *)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:
+                (void (^)(MTRScenesClusterRemoveSceneResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
+- (void)removeAllScenesWithParams:(MTRScenesClusterRemoveAllScenesParams *)params
+                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                completionHandler:(void (^)(MTRScenesClusterRemoveAllScenesResponseParams * _Nullable data,
+                                      NSError * _Nullable error))completionHandler;
+- (void)storeSceneWithParams:(MTRScenesClusterStoreSceneParams *)params
+              expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+       expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+           completionHandler:
+               (void (^)(MTRScenesClusterStoreSceneResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
+- (void)recallSceneWithParams:(MTRScenesClusterRecallSceneParams *)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:(StatusCompletion)completionHandler;
+- (void)getSceneMembershipWithParams:(MTRScenesClusterGetSceneMembershipParams *)params
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                   completionHandler:(void (^)(MTRScenesClusterGetSceneMembershipResponseParams * _Nullable data,
+                                         NSError * _Nullable error))completionHandler;
+- (void)enhancedAddSceneWithParams:(MTRScenesClusterEnhancedAddSceneParams *)params
+                    expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+             expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                 completionHandler:(void (^)(MTRScenesClusterEnhancedAddSceneResponseParams * _Nullable data,
+                                       NSError * _Nullable error))completionHandler;
+- (void)enhancedViewSceneWithParams:(MTRScenesClusterEnhancedViewSceneParams *)params
+                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+              expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                  completionHandler:(void (^)(MTRScenesClusterEnhancedViewSceneResponseParams * _Nullable data,
+                                        NSError * _Nullable error))completionHandler;
+- (void)copySceneWithParams:(MTRScenesClusterCopySceneParams *)params
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+          completionHandler:
+              (void (^)(MTRScenesClusterCopySceneResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeSceneCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentSceneWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentGroupWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSceneValidWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNameSupportWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLastConfiguredByWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster On/Off
+ *
+ */
+@interface MTRClusterOnOff : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)offWithParams:(MTROnOffClusterOffParams * _Nullable)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:(StatusCompletion)completionHandler;
+- (void)offWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+            completionHandler:(StatusCompletion)completionHandler;
+- (void)onWithParams:(MTROnOffClusterOnParams * _Nullable)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:(StatusCompletion)completionHandler;
+- (void)onWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+           completionHandler:(StatusCompletion)completionHandler;
+- (void)toggleWithParams:(MTROnOffClusterToggleParams * _Nullable)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:(StatusCompletion)completionHandler;
+- (void)toggleWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               completionHandler:(StatusCompletion)completionHandler;
+- (void)offWithEffectWithParams:(MTROnOffClusterOffWithEffectParams *)params
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+              completionHandler:(StatusCompletion)completionHandler;
+- (void)onWithRecallGlobalSceneWithParams:(MTROnOffClusterOnWithRecallGlobalSceneParams * _Nullable)params
+                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                        completionHandler:(StatusCompletion)completionHandler;
+- (void)onWithRecallGlobalSceneWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                completionHandler:(StatusCompletion)completionHandler;
+- (void)onWithTimedOffWithParams:(MTROnOffClusterOnWithTimedOffParams *)params
+                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+           expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+               completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeOnOffWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGlobalSceneControlWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOnTimeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeOnTimeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeOnTimeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOffWaitTimeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeOffWaitTimeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeOffWaitTimeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeStartUpOnOffWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeStartUpOnOffWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeStartUpOnOffWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster On/off Switch Configuration
+ *
+ */
+@interface MTRClusterOnOffSwitchConfiguration : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeSwitchTypeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSwitchActionsWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeSwitchActionsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeSwitchActionsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                      params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Level Control
+ *
+ */
+@interface MTRClusterLevelControl : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)moveToLevelWithParams:(MTRLevelControlClusterMoveToLevelParams *)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:(StatusCompletion)completionHandler;
+- (void)moveWithParams:(MTRLevelControlClusterMoveParams *)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:(StatusCompletion)completionHandler;
+- (void)stepWithParams:(MTRLevelControlClusterStepParams *)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:(StatusCompletion)completionHandler;
+- (void)stopWithParams:(MTRLevelControlClusterStopParams *)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:(StatusCompletion)completionHandler;
+- (void)moveToLevelWithOnOffWithParams:(MTRLevelControlClusterMoveToLevelWithOnOffParams *)params
+                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                 expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                     completionHandler:(StatusCompletion)completionHandler;
+- (void)moveWithOnOffWithParams:(MTRLevelControlClusterMoveWithOnOffParams *)params
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+              completionHandler:(StatusCompletion)completionHandler;
+- (void)stepWithOnOffWithParams:(MTRLevelControlClusterStepWithOnOffParams *)params
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+              completionHandler:(StatusCompletion)completionHandler;
+- (void)stopWithOnOffWithParams:(MTRLevelControlClusterStopWithOnOffParams *)params
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+              completionHandler:(StatusCompletion)completionHandler;
+- (void)moveToClosestFrequencyWithParams:(MTRLevelControlClusterMoveToClosestFrequencyParams *)params
+                          expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                   expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                       completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentLevelWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRemainingTimeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinLevelWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxLevelWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentFrequencyWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinFrequencyWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxFrequencyWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOptionsWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeOptionsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeOptionsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOnOffTransitionTimeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeOnOffTransitionTimeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeOnOffTransitionTimeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                            params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOnLevelWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeOnLevelWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeOnLevelWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOnTransitionTimeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeOnTransitionTimeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeOnTransitionTimeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                         params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOffTransitionTimeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeOffTransitionTimeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                           expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeOffTransitionTimeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                          params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDefaultMoveRateWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeDefaultMoveRateWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeDefaultMoveRateWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                        params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeStartUpCurrentLevelWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeStartUpCurrentLevelWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeStartUpCurrentLevelWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                            params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Binary Input (Basic)
+ *
+ */
+@interface MTRClusterBinaryInputBasic : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeActiveTextWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeActiveTextWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeActiveTextWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                   params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDescriptionWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeDescriptionWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeDescriptionWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInactiveTextWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeInactiveTextWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeInactiveTextWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOutOfServiceWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeOutOfServiceWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeOutOfServiceWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePolarityWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePresentValueWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributePresentValueWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributePresentValueWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeReliabilityWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeReliabilityWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeReliabilityWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeStatusFlagsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeApplicationTypeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Descriptor
+ *
+ */
+@interface MTRClusterDescriptor : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeDeviceListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeServerListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClientListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePartsListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Binding
+ *
+ */
+@interface MTRClusterBinding : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeBindingWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeBindingWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeBindingWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Access Control
+ *
+ */
+@interface MTRClusterAccessControl : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeAclWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeAclWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+             expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeAclWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                            params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeExtensionWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeExtensionWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeExtensionWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                  params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSubjectsPerAccessControlEntryWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTargetsPerAccessControlEntryWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAccessControlEntriesPerFabricWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Actions
+ *
+ */
+@interface MTRClusterActions : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)instantActionWithParams:(MTRActionsClusterInstantActionParams *)params
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+              completionHandler:(StatusCompletion)completionHandler;
+- (void)instantActionWithTransitionWithParams:(MTRActionsClusterInstantActionWithTransitionParams *)params
+                               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                            completionHandler:(StatusCompletion)completionHandler;
+- (void)startActionWithParams:(MTRActionsClusterStartActionParams *)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:(StatusCompletion)completionHandler;
+- (void)startActionWithDurationWithParams:(MTRActionsClusterStartActionWithDurationParams *)params
+                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                        completionHandler:(StatusCompletion)completionHandler;
+- (void)stopActionWithParams:(MTRActionsClusterStopActionParams *)params
+              expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+       expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+           completionHandler:(StatusCompletion)completionHandler;
+- (void)pauseActionWithParams:(MTRActionsClusterPauseActionParams *)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:(StatusCompletion)completionHandler;
+- (void)pauseActionWithDurationWithParams:(MTRActionsClusterPauseActionWithDurationParams *)params
+                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                        completionHandler:(StatusCompletion)completionHandler;
+- (void)resumeActionWithParams:(MTRActionsClusterResumeActionParams *)params
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+             completionHandler:(StatusCompletion)completionHandler;
+- (void)enableActionWithParams:(MTRActionsClusterEnableActionParams *)params
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+             completionHandler:(StatusCompletion)completionHandler;
+- (void)enableActionWithDurationWithParams:(MTRActionsClusterEnableActionWithDurationParams *)params
+                            expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                     expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                         completionHandler:(StatusCompletion)completionHandler;
+- (void)disableActionWithParams:(MTRActionsClusterDisableActionParams *)params
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+              completionHandler:(StatusCompletion)completionHandler;
+- (void)disableActionWithDurationWithParams:(MTRActionsClusterDisableActionWithDurationParams *)params
+                             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                          completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeActionListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeEndpointListsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSetupURLWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Basic
+ *
+ */
+@interface MTRClusterBasic : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)mfgSpecificPingWithParams:(MTRBasicClusterMfgSpecificPingParams * _Nullable)params
+                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                completionHandler:(StatusCompletion)completionHandler;
+- (void)mfgSpecificPingWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                        completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeDataModelRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeVendorNameWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeVendorIDWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeProductNameWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeProductIDWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNodeLabelWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNodeLabelWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNodeLabelWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                  params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLocationWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeLocationWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeLocationWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                 params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeHardwareVersionWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeHardwareVersionStringWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSoftwareVersionWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSoftwareVersionStringWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeManufacturingDateWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePartNumberWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeProductURLWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeProductLabelWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSerialNumberWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLocalConfigDisabledWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeLocalConfigDisabledWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeLocalConfigDisabledWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                            params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeReachableWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeUniqueIDWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCapabilityMinimaWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster OTA Software Update Provider
+ *
+ */
+@interface MTRClusterOtaSoftwareUpdateProvider : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)queryImageWithParams:(MTROtaSoftwareUpdateProviderClusterQueryImageParams *)params
+              expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+       expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+           completionHandler:(void (^)(MTROtaSoftwareUpdateProviderClusterQueryImageResponseParams * _Nullable data,
+                                 NSError * _Nullable error))completionHandler;
+- (void)applyUpdateRequestWithParams:(MTROtaSoftwareUpdateProviderClusterApplyUpdateRequestParams *)params
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                   completionHandler:(void (^)(MTROtaSoftwareUpdateProviderClusterApplyUpdateResponseParams * _Nullable data,
+                                         NSError * _Nullable error))completionHandler;
+- (void)notifyUpdateAppliedWithParams:(MTROtaSoftwareUpdateProviderClusterNotifyUpdateAppliedParams *)params
+                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                    completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster OTA Software Update Requestor
+ *
+ */
+@interface MTRClusterOtaSoftwareUpdateRequestor : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)announceOtaProviderWithParams:(MTROtaSoftwareUpdateRequestorClusterAnnounceOtaProviderParams *)params
+                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                    completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeDefaultOtaProvidersWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeDefaultOtaProvidersWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeDefaultOtaProvidersWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                            params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeUpdatePossibleWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeUpdateStateWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeUpdateStateProgressWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Localization Configuration
+ *
+ */
+@interface MTRClusterLocalizationConfiguration : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeActiveLocaleWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeActiveLocaleWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeActiveLocaleWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSupportedLocalesWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Time Format Localization
+ *
+ */
+@interface MTRClusterTimeFormatLocalization : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeHourFormatWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeHourFormatWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeHourFormatWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                   params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActiveCalendarTypeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeActiveCalendarTypeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                            expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeActiveCalendarTypeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                           params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSupportedCalendarTypesWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Unit Localization
+ *
+ */
+@interface MTRClusterUnitLocalization : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeTemperatureUnitWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeTemperatureUnitWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeTemperatureUnitWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                        params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Power Source Configuration
+ *
+ */
+@interface MTRClusterPowerSourceConfiguration : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeSourcesWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Power Source
+ *
+ */
+@interface MTRClusterPowerSource : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeStatusWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOrderWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDescriptionWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeWiredAssessedInputVoltageWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeWiredAssessedInputFrequencyWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeWiredCurrentTypeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeWiredAssessedCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeWiredNominalVoltageWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeWiredMaximumCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeWiredPresentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActiveWiredFaultsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBatVoltageWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBatPercentRemainingWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBatTimeRemainingWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBatChargeLevelWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBatReplacementNeededWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBatReplaceabilityWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBatPresentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActiveBatFaultsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBatReplacementDescriptionWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBatCommonDesignationWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBatANSIDesignationWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBatIECDesignationWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBatApprovedChemistryWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBatCapacityWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBatQuantityWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBatChargeStateWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBatTimeToFullChargeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBatFunctionalWhileChargingWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBatChargingCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActiveBatChargeFaultsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster General Commissioning
+ *
+ */
+@interface MTRClusterGeneralCommissioning : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)armFailSafeWithParams:(MTRGeneralCommissioningClusterArmFailSafeParams *)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:(void (^)(MTRGeneralCommissioningClusterArmFailSafeResponseParams * _Nullable data,
+                                  NSError * _Nullable error))completionHandler;
+- (void)setRegulatoryConfigWithParams:(MTRGeneralCommissioningClusterSetRegulatoryConfigParams *)params
+                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                    completionHandler:(void (^)(MTRGeneralCommissioningClusterSetRegulatoryConfigResponseParams * _Nullable data,
+                                          NSError * _Nullable error))completionHandler;
+- (void)commissioningCompleteWithParams:(MTRGeneralCommissioningClusterCommissioningCompleteParams * _Nullable)params
+                         expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                  expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                      completionHandler:
+                          (void (^)(MTRGeneralCommissioningClusterCommissioningCompleteResponseParams * _Nullable data,
+                              NSError * _Nullable error))completionHandler;
+- (void)commissioningCompleteWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                              completionHandler:
+                                  (void (^)(MTRGeneralCommissioningClusterCommissioningCompleteResponseParams * _Nullable data,
+                                      NSError * _Nullable error))completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeBreadcrumbWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeBreadcrumbWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeBreadcrumbWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                   params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBasicCommissioningInfoWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRegulatoryConfigWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLocationCapabilityWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSupportsConcurrentConnectionWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Network Commissioning
+ *
+ */
+@interface MTRClusterNetworkCommissioning : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)scanNetworksWithParams:(MTRNetworkCommissioningClusterScanNetworksParams * _Nullable)params
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+             completionHandler:(void (^)(MTRNetworkCommissioningClusterScanNetworksResponseParams * _Nullable data,
+                                   NSError * _Nullable error))completionHandler;
+- (void)addOrUpdateWiFiNetworkWithParams:(MTRNetworkCommissioningClusterAddOrUpdateWiFiNetworkParams *)params
+                          expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                   expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                       completionHandler:(void (^)(MTRNetworkCommissioningClusterNetworkConfigResponseParams * _Nullable data,
+                                             NSError * _Nullable error))completionHandler;
+- (void)addOrUpdateThreadNetworkWithParams:(MTRNetworkCommissioningClusterAddOrUpdateThreadNetworkParams *)params
+                            expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                     expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                         completionHandler:(void (^)(MTRNetworkCommissioningClusterNetworkConfigResponseParams * _Nullable data,
+                                               NSError * _Nullable error))completionHandler;
+- (void)removeNetworkWithParams:(MTRNetworkCommissioningClusterRemoveNetworkParams *)params
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+              completionHandler:(void (^)(MTRNetworkCommissioningClusterNetworkConfigResponseParams * _Nullable data,
+                                    NSError * _Nullable error))completionHandler;
+- (void)connectNetworkWithParams:(MTRNetworkCommissioningClusterConnectNetworkParams *)params
+                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+           expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+               completionHandler:(void (^)(MTRNetworkCommissioningClusterConnectNetworkResponseParams * _Nullable data,
+                                     NSError * _Nullable error))completionHandler;
+- (void)reorderNetworkWithParams:(MTRNetworkCommissioningClusterReorderNetworkParams *)params
+                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+           expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+               completionHandler:(void (^)(MTRNetworkCommissioningClusterNetworkConfigResponseParams * _Nullable data,
+                                     NSError * _Nullable error))completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxNetworksWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNetworksWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeScanMaxTimeSecondsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeConnectMaxTimeSecondsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInterfaceEnabledWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeInterfaceEnabledWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeInterfaceEnabledWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                         params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLastNetworkingStatusWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLastNetworkIDWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLastConnectErrorValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Diagnostic Logs
+ *
+ */
+@interface MTRClusterDiagnosticLogs : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)retrieveLogsRequestWithParams:(MTRDiagnosticLogsClusterRetrieveLogsRequestParams *)params
+                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                    completionHandler:(void (^)(MTRDiagnosticLogsClusterRetrieveLogsResponseParams * _Nullable data,
+                                          NSError * _Nullable error))completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster General Diagnostics
+ *
+ */
+@interface MTRClusterGeneralDiagnostics : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)testEventTriggerWithParams:(MTRGeneralDiagnosticsClusterTestEventTriggerParams *)params
+                    expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+             expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                 completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeNetworkInterfacesWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRebootCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeUpTimeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTotalOperationalHoursWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBootReasonsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActiveHardwareFaultsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActiveRadioFaultsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActiveNetworkFaultsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTestEventTriggersEnabledWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Software Diagnostics
+ *
+ */
+@interface MTRClusterSoftwareDiagnostics : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)resetWatermarksWithParams:(MTRSoftwareDiagnosticsClusterResetWatermarksParams * _Nullable)params
+                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                completionHandler:(StatusCompletion)completionHandler;
+- (void)resetWatermarksWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                        completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeThreadMetricsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentHeapFreeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentHeapUsedWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentHeapHighWatermarkWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Thread Network Diagnostics
+ *
+ */
+@interface MTRClusterThreadNetworkDiagnostics : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)resetCountsWithParams:(MTRThreadNetworkDiagnosticsClusterResetCountsParams * _Nullable)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:(StatusCompletion)completionHandler;
+- (void)resetCountsWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                    completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeChannelWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRoutingRoleWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNetworkNameWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePanIdWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeExtendedPanIdWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeshLocalPrefixWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOverrunCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNeighborTableListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRouteTableListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePartitionIdWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeWeightingWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDataVersionWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeStableDataVersionWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLeaderRouterIdWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDetachedRoleCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeChildRoleCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRouterRoleCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLeaderRoleCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttachAttemptCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePartitionIdChangeCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBetterPartitionAttachAttemptCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeParentChangeCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTxTotalCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTxUnicastCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTxBroadcastCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTxAckRequestedCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTxAckedCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTxNoAckRequestedCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTxDataCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTxDataPollCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTxBeaconCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTxBeaconRequestCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTxOtherCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTxRetryCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTxDirectMaxRetryExpiryCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTxIndirectMaxRetryExpiryCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTxErrCcaCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTxErrAbortCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTxErrBusyChannelCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRxTotalCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRxUnicastCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRxBroadcastCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRxDataCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRxDataPollCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRxBeaconCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRxBeaconRequestCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRxOtherCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRxAddressFilteredCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRxDestAddrFilteredCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRxDuplicatedCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRxErrNoFrameCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRxErrUnknownNeighborCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRxErrInvalidSrcAddrCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRxErrSecCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRxErrFcsCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRxErrOtherCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActiveTimestampWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePendingTimestampWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDelayWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSecurityPolicyWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeChannelPage0MaskWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOperationalDatasetComponentsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActiveNetworkFaultsListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster WiFi Network Diagnostics
+ *
+ */
+@interface MTRClusterWiFiNetworkDiagnostics : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)resetCountsWithParams:(MTRWiFiNetworkDiagnosticsClusterResetCountsParams * _Nullable)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:(StatusCompletion)completionHandler;
+- (void)resetCountsWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                    completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeBssidWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSecurityTypeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeWiFiVersionWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeChannelNumberWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRssiWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBeaconLostCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBeaconRxCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePacketMulticastRxCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePacketMulticastTxCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePacketUnicastRxCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePacketUnicastTxCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentMaxRateWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOverrunCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Ethernet Network Diagnostics
+ *
+ */
+@interface MTRClusterEthernetNetworkDiagnostics : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)resetCountsWithParams:(MTREthernetNetworkDiagnosticsClusterResetCountsParams * _Nullable)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:(StatusCompletion)completionHandler;
+- (void)resetCountsWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                    completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributePHYRateWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFullDuplexWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePacketRxCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePacketTxCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTxErrCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCollisionCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOverrunCountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCarrierDetectWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTimeSinceResetWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Bridged Device Basic
+ *
+ */
+@interface MTRClusterBridgedDeviceBasic : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeVendorNameWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeVendorIDWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeProductNameWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNodeLabelWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNodeLabelWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNodeLabelWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                  params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeHardwareVersionWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeHardwareVersionStringWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSoftwareVersionWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSoftwareVersionStringWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeManufacturingDateWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePartNumberWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeProductURLWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeProductLabelWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSerialNumberWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeReachableWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeUniqueIDWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Switch
+ *
+ */
+@interface MTRClusterSwitch : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeNumberOfPositionsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentPositionWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMultiPressMaxWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster AdministratorCommissioning
+ *
+ */
+@interface MTRClusterAdministratorCommissioning : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)openCommissioningWindowWithParams:(MTRAdministratorCommissioningClusterOpenCommissioningWindowParams *)params
+                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                        completionHandler:(StatusCompletion)completionHandler;
+- (void)openBasicCommissioningWindowWithParams:(MTRAdministratorCommissioningClusterOpenBasicCommissioningWindowParams *)params
+                                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                             completionHandler:(StatusCompletion)completionHandler;
+- (void)revokeCommissioningWithParams:(MTRAdministratorCommissioningClusterRevokeCommissioningParams * _Nullable)params
+                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                    completionHandler:(StatusCompletion)completionHandler;
+- (void)revokeCommissioningWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                            completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeWindowStatusWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAdminFabricIndexWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAdminVendorIdWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Operational Credentials
+ *
+ */
+@interface MTRClusterOperationalCredentials : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)attestationRequestWithParams:(MTROperationalCredentialsClusterAttestationRequestParams *)params
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                   completionHandler:(void (^)(MTROperationalCredentialsClusterAttestationResponseParams * _Nullable data,
+                                         NSError * _Nullable error))completionHandler;
+- (void)certificateChainRequestWithParams:(MTROperationalCredentialsClusterCertificateChainRequestParams *)params
+                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                        completionHandler:(void (^)(MTROperationalCredentialsClusterCertificateChainResponseParams * _Nullable data,
+                                              NSError * _Nullable error))completionHandler;
+- (void)CSRRequestWithParams:(MTROperationalCredentialsClusterCSRRequestParams *)params
+              expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+       expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+           completionHandler:(void (^)(MTROperationalCredentialsClusterCSRResponseParams * _Nullable data,
+                                 NSError * _Nullable error))completionHandler;
+- (void)addNOCWithParams:(MTROperationalCredentialsClusterAddNOCParams *)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:(void (^)(MTROperationalCredentialsClusterNOCResponseParams * _Nullable data,
+                              NSError * _Nullable error))completionHandler;
+- (void)updateNOCWithParams:(MTROperationalCredentialsClusterUpdateNOCParams *)params
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+          completionHandler:(void (^)(MTROperationalCredentialsClusterNOCResponseParams * _Nullable data,
+                                NSError * _Nullable error))completionHandler;
+- (void)updateFabricLabelWithParams:(MTROperationalCredentialsClusterUpdateFabricLabelParams *)params
+                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+              expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                  completionHandler:(void (^)(MTROperationalCredentialsClusterNOCResponseParams * _Nullable data,
+                                        NSError * _Nullable error))completionHandler;
+- (void)removeFabricWithParams:(MTROperationalCredentialsClusterRemoveFabricParams *)params
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+             completionHandler:(void (^)(MTROperationalCredentialsClusterNOCResponseParams * _Nullable data,
+                                   NSError * _Nullable error))completionHandler;
+- (void)addTrustedRootCertificateWithParams:(MTROperationalCredentialsClusterAddTrustedRootCertificateParams *)params
+                             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                          completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeNOCsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFabricsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSupportedFabricsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCommissionedFabricsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTrustedRootCertificatesWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentFabricIndexWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Group Key Management
+ *
+ */
+@interface MTRClusterGroupKeyManagement : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)keySetWriteWithParams:(MTRGroupKeyManagementClusterKeySetWriteParams *)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:(StatusCompletion)completionHandler;
+- (void)keySetReadWithParams:(MTRGroupKeyManagementClusterKeySetReadParams *)params
+              expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+       expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+           completionHandler:(void (^)(MTRGroupKeyManagementClusterKeySetReadResponseParams * _Nullable data,
+                                 NSError * _Nullable error))completionHandler;
+- (void)keySetRemoveWithParams:(MTRGroupKeyManagementClusterKeySetRemoveParams *)params
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+             completionHandler:(StatusCompletion)completionHandler;
+- (void)keySetReadAllIndicesWithParams:(MTRGroupKeyManagementClusterKeySetReadAllIndicesParams *)params
+                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                 expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                     completionHandler:(void (^)(MTRGroupKeyManagementClusterKeySetReadAllIndicesResponseParams * _Nullable data,
+                                           NSError * _Nullable error))completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeGroupKeyMapWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeGroupKeyMapWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeGroupKeyMapWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGroupTableWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxGroupsPerFabricWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxGroupKeysPerFabricWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Fixed Label
+ *
+ */
+@interface MTRClusterFixedLabel : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeLabelListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster User Label
+ *
+ */
+@interface MTRClusterUserLabel : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeLabelListWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeLabelListWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeLabelListWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                  params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Boolean State
+ *
+ */
+@interface MTRClusterBooleanState : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeStateValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Mode Select
+ *
+ */
+@interface MTRClusterModeSelect : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)changeToModeWithParams:(MTRModeSelectClusterChangeToModeParams *)params
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+             completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeDescriptionWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeStandardNamespaceWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSupportedModesWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentModeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeStartUpModeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeStartUpModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeStartUpModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOnModeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeOnModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeOnModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Door Lock
+ *
+ */
+@interface MTRClusterDoorLock : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)lockDoorWithParams:(MTRDoorLockClusterLockDoorParams * _Nullable)params
+            expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+     expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+         completionHandler:(StatusCompletion)completionHandler;
+- (void)unlockDoorWithParams:(MTRDoorLockClusterUnlockDoorParams * _Nullable)params
+              expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+       expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+           completionHandler:(StatusCompletion)completionHandler;
+- (void)unlockWithTimeoutWithParams:(MTRDoorLockClusterUnlockWithTimeoutParams *)params
+                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+              expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                  completionHandler:(StatusCompletion)completionHandler;
+- (void)setWeekDayScheduleWithParams:(MTRDoorLockClusterSetWeekDayScheduleParams *)params
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                   completionHandler:(StatusCompletion)completionHandler;
+- (void)getWeekDayScheduleWithParams:(MTRDoorLockClusterGetWeekDayScheduleParams *)params
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                   completionHandler:(void (^)(MTRDoorLockClusterGetWeekDayScheduleResponseParams * _Nullable data,
+                                         NSError * _Nullable error))completionHandler;
+- (void)clearWeekDayScheduleWithParams:(MTRDoorLockClusterClearWeekDayScheduleParams *)params
+                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                 expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                     completionHandler:(StatusCompletion)completionHandler;
+- (void)setYearDayScheduleWithParams:(MTRDoorLockClusterSetYearDayScheduleParams *)params
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                   completionHandler:(StatusCompletion)completionHandler;
+- (void)getYearDayScheduleWithParams:(MTRDoorLockClusterGetYearDayScheduleParams *)params
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                   completionHandler:(void (^)(MTRDoorLockClusterGetYearDayScheduleResponseParams * _Nullable data,
+                                         NSError * _Nullable error))completionHandler;
+- (void)clearYearDayScheduleWithParams:(MTRDoorLockClusterClearYearDayScheduleParams *)params
+                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                 expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                     completionHandler:(StatusCompletion)completionHandler;
+- (void)setHolidayScheduleWithParams:(MTRDoorLockClusterSetHolidayScheduleParams *)params
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                   completionHandler:(StatusCompletion)completionHandler;
+- (void)getHolidayScheduleWithParams:(MTRDoorLockClusterGetHolidayScheduleParams *)params
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                   completionHandler:(void (^)(MTRDoorLockClusterGetHolidayScheduleResponseParams * _Nullable data,
+                                         NSError * _Nullable error))completionHandler;
+- (void)clearHolidayScheduleWithParams:(MTRDoorLockClusterClearHolidayScheduleParams *)params
+                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                 expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                     completionHandler:(StatusCompletion)completionHandler;
+- (void)setUserWithParams:(MTRDoorLockClusterSetUserParams *)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:(StatusCompletion)completionHandler;
+- (void)getUserWithParams:(MTRDoorLockClusterGetUserParams *)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:
+            (void (^)(MTRDoorLockClusterGetUserResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
+- (void)clearUserWithParams:(MTRDoorLockClusterClearUserParams *)params
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+          completionHandler:(StatusCompletion)completionHandler;
+- (void)setCredentialWithParams:(MTRDoorLockClusterSetCredentialParams *)params
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+              completionHandler:(void (^)(MTRDoorLockClusterSetCredentialResponseParams * _Nullable data,
+                                    NSError * _Nullable error))completionHandler;
+- (void)getCredentialStatusWithParams:(MTRDoorLockClusterGetCredentialStatusParams *)params
+                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                    completionHandler:(void (^)(MTRDoorLockClusterGetCredentialStatusResponseParams * _Nullable data,
+                                          NSError * _Nullable error))completionHandler;
+- (void)clearCredentialWithParams:(MTRDoorLockClusterClearCredentialParams *)params
+                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeLockStateWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLockTypeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActuatorEnabledWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDoorStateWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDoorOpenEventsWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeDoorOpenEventsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeDoorOpenEventsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDoorClosedEventsWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeDoorClosedEventsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeDoorClosedEventsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                         params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOpenPeriodWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeOpenPeriodWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeOpenPeriodWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                   params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNumberOfTotalUsersSupportedWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNumberOfPINUsersSupportedWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNumberOfRFIDUsersSupportedWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNumberOfWeekDaySchedulesSupportedPerUserWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNumberOfYearDaySchedulesSupportedPerUserWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNumberOfHolidaySchedulesSupportedWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxPINCodeLengthWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinPINCodeLengthWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxRFIDCodeLengthWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinRFIDCodeLengthWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCredentialRulesSupportWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNumberOfCredentialsSupportedPerUserWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLanguageWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeLanguageWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeLanguageWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                 params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLEDSettingsWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeLEDSettingsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeLEDSettingsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAutoRelockTimeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeAutoRelockTimeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeAutoRelockTimeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSoundVolumeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeSoundVolumeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeSoundVolumeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOperatingModeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeOperatingModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeOperatingModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                      params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSupportedOperatingModesWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDefaultConfigurationRegisterWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeEnableLocalProgrammingWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeEnableLocalProgrammingWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeEnableLocalProgrammingWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeEnableOneTouchLockingWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeEnableOneTouchLockingWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                               expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeEnableOneTouchLockingWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                              params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeEnableInsideStatusLEDWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeEnableInsideStatusLEDWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                               expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeEnableInsideStatusLEDWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                              params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeEnablePrivacyModeButtonWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeEnablePrivacyModeButtonWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeEnablePrivacyModeButtonWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLocalProgrammingFeaturesWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeLocalProgrammingFeaturesWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeLocalProgrammingFeaturesWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                 params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeWrongCodeEntryLimitWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeWrongCodeEntryLimitWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeWrongCodeEntryLimitWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                            params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeUserCodeTemporaryDisableTimeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeUserCodeTemporaryDisableTimeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeUserCodeTemporaryDisableTimeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSendPINOverTheAirWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeSendPINOverTheAirWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                           expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeSendPINOverTheAirWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                          params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRequirePINforRemoteOperationWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeRequirePINforRemoteOperationWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeRequirePINforRemoteOperationWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeExpiringUserTimeoutWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeExpiringUserTimeoutWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeExpiringUserTimeoutWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                            params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Window Covering
+ *
+ */
+@interface MTRClusterWindowCovering : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)upOrOpenWithParams:(MTRWindowCoveringClusterUpOrOpenParams * _Nullable)params
+            expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+     expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+         completionHandler:(StatusCompletion)completionHandler;
+- (void)upOrOpenWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                 completionHandler:(StatusCompletion)completionHandler;
+- (void)downOrCloseWithParams:(MTRWindowCoveringClusterDownOrCloseParams * _Nullable)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:(StatusCompletion)completionHandler;
+- (void)downOrCloseWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                    completionHandler:(StatusCompletion)completionHandler;
+- (void)stopMotionWithParams:(MTRWindowCoveringClusterStopMotionParams * _Nullable)params
+              expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+       expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+           completionHandler:(StatusCompletion)completionHandler;
+- (void)stopMotionWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                   completionHandler:(StatusCompletion)completionHandler;
+- (void)goToLiftValueWithParams:(MTRWindowCoveringClusterGoToLiftValueParams *)params
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+              completionHandler:(StatusCompletion)completionHandler;
+- (void)goToLiftPercentageWithParams:(MTRWindowCoveringClusterGoToLiftPercentageParams *)params
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                   completionHandler:(StatusCompletion)completionHandler;
+- (void)goToTiltValueWithParams:(MTRWindowCoveringClusterGoToTiltValueParams *)params
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+              completionHandler:(StatusCompletion)completionHandler;
+- (void)goToTiltPercentageWithParams:(MTRWindowCoveringClusterGoToTiltPercentageParams *)params
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                   completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeTypeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePhysicalClosedLimitLiftWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePhysicalClosedLimitTiltWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentPositionLiftWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentPositionTiltWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNumberOfActuationsLiftWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNumberOfActuationsTiltWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeConfigStatusWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentPositionLiftPercentageWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentPositionTiltPercentageWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOperationalStatusWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTargetPositionLiftPercent100thsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTargetPositionTiltPercent100thsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeEndProductTypeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentPositionLiftPercent100thsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentPositionTiltPercent100thsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInstalledOpenLimitLiftWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInstalledClosedLimitLiftWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInstalledOpenLimitTiltWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInstalledClosedLimitTiltWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeModeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+              expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                             params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSafetyStatusWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Barrier Control
+ *
+ */
+@interface MTRClusterBarrierControl : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)barrierControlGoToPercentWithParams:(MTRBarrierControlClusterBarrierControlGoToPercentParams *)params
+                             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                          completionHandler:(StatusCompletion)completionHandler;
+- (void)barrierControlStopWithParams:(MTRBarrierControlClusterBarrierControlStopParams * _Nullable)params
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                   completionHandler:(StatusCompletion)completionHandler;
+- (void)barrierControlStopWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                           completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeBarrierMovingStateWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBarrierSafetyStatusWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBarrierCapabilitiesWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBarrierOpenEventsWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeBarrierOpenEventsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                           expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeBarrierOpenEventsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                          params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBarrierCloseEventsWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeBarrierCloseEventsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                            expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeBarrierCloseEventsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                           params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBarrierCommandOpenEventsWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeBarrierCommandOpenEventsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeBarrierCommandOpenEventsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                 params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBarrierCommandCloseEventsWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeBarrierCommandCloseEventsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeBarrierCommandCloseEventsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                  params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBarrierOpenPeriodWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeBarrierOpenPeriodWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                           expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeBarrierOpenPeriodWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                          params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBarrierClosePeriodWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeBarrierClosePeriodWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                            expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeBarrierClosePeriodWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                           params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBarrierPositionWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Pump Configuration and Control
+ *
+ */
+@interface MTRClusterPumpConfigurationAndControl : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxPressureWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxSpeedWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxFlowWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinConstPressureWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxConstPressureWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinCompPressureWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxCompPressureWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinConstSpeedWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxConstSpeedWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinConstFlowWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxConstFlowWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinConstTempWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxConstTempWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePumpStatusWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeEffectiveOperationModeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeEffectiveControlModeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCapacityWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSpeedWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLifetimeRunningHoursWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeLifetimeRunningHoursWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeLifetimeRunningHoursWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                             params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePowerWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLifetimeEnergyConsumedWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeLifetimeEnergyConsumedWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeLifetimeEnergyConsumedWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOperationModeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeOperationModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeOperationModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                      params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeControlModeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeControlModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeControlModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Thermostat
+ *
+ */
+@interface MTRClusterThermostat : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)setpointRaiseLowerWithParams:(MTRThermostatClusterSetpointRaiseLowerParams *)params
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                   completionHandler:(StatusCompletion)completionHandler;
+- (void)setWeeklyScheduleWithParams:(MTRThermostatClusterSetWeeklyScheduleParams *)params
+                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+              expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                  completionHandler:(StatusCompletion)completionHandler;
+- (void)getWeeklyScheduleWithParams:(MTRThermostatClusterGetWeeklyScheduleParams *)params
+                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+              expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                  completionHandler:(void (^)(MTRThermostatClusterGetWeeklyScheduleResponseParams * _Nullable data,
+                                        NSError * _Nullable error))completionHandler;
+- (void)clearWeeklyScheduleWithParams:(MTRThermostatClusterClearWeeklyScheduleParams * _Nullable)params
+                       expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                    completionHandler:(StatusCompletion)completionHandler;
+- (void)clearWeeklyScheduleWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                            completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeLocalTemperatureWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOutdoorTemperatureWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOccupancyWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAbsMinHeatSetpointLimitWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAbsMaxHeatSetpointLimitWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAbsMinCoolSetpointLimitWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAbsMaxCoolSetpointLimitWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePICoolingDemandWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePIHeatingDemandWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeHVACSystemTypeConfigurationWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeHVACSystemTypeConfigurationWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeHVACSystemTypeConfigurationWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLocalTemperatureCalibrationWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeLocalTemperatureCalibrationWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeLocalTemperatureCalibrationWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOccupiedCoolingSetpointWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeOccupiedCoolingSetpointWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeOccupiedCoolingSetpointWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOccupiedHeatingSetpointWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeOccupiedHeatingSetpointWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeOccupiedHeatingSetpointWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeUnoccupiedCoolingSetpointWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeUnoccupiedCoolingSetpointWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeUnoccupiedCoolingSetpointWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                  params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeUnoccupiedHeatingSetpointWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeUnoccupiedHeatingSetpointWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeUnoccupiedHeatingSetpointWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                  params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinHeatSetpointLimitWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeMinHeatSetpointLimitWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeMinHeatSetpointLimitWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                             params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxHeatSetpointLimitWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeMaxHeatSetpointLimitWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeMaxHeatSetpointLimitWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                             params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinCoolSetpointLimitWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeMinCoolSetpointLimitWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeMinCoolSetpointLimitWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                             params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxCoolSetpointLimitWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeMaxCoolSetpointLimitWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeMaxCoolSetpointLimitWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                             params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinSetpointDeadBandWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeMinSetpointDeadBandWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeMinSetpointDeadBandWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                            params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRemoteSensingWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeRemoteSensingWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeRemoteSensingWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                      params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeControlSequenceOfOperationWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeControlSequenceOfOperationWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeControlSequenceOfOperationWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                   params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSystemModeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeSystemModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeSystemModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                   params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeThermostatRunningModeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeStartOfWeekWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNumberOfWeeklyTransitionsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNumberOfDailyTransitionsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTemperatureSetpointHoldWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeTemperatureSetpointHoldWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeTemperatureSetpointHoldWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTemperatureSetpointHoldDurationWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeTemperatureSetpointHoldDurationWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeTemperatureSetpointHoldDurationWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                        params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeThermostatProgrammingOperationModeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeThermostatProgrammingOperationModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                            expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeThermostatProgrammingOperationModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                           params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeThermostatRunningStateWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSetpointChangeSourceWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSetpointChangeAmountWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSetpointChangeSourceTimestampWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOccupiedSetbackWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeOccupiedSetbackWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeOccupiedSetbackWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                        params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOccupiedSetbackMinWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOccupiedSetbackMaxWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeUnoccupiedSetbackWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeUnoccupiedSetbackWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                           expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeUnoccupiedSetbackWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                          params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeUnoccupiedSetbackMinWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeUnoccupiedSetbackMaxWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeEmergencyHeatDeltaWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeEmergencyHeatDeltaWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                            expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeEmergencyHeatDeltaWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                           params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeACTypeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeACTypeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeACTypeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeACCapacityWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeACCapacityWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeACCapacityWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                   params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeACRefrigerantTypeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeACRefrigerantTypeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                           expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeACRefrigerantTypeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                          params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeACCompressorTypeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeACCompressorTypeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeACCompressorTypeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                         params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeACErrorCodeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeACErrorCodeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeACErrorCodeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeACLouverPositionWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeACLouverPositionWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeACLouverPositionWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                         params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeACCoilTemperatureWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeACCapacityformatWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeACCapacityformatWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeACCapacityformatWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                         params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Fan Control
+ *
+ */
+@interface MTRClusterFanControl : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeFanModeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeFanModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeFanModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFanModeSequenceWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeFanModeSequenceWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeFanModeSequenceWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                        params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePercentSettingWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributePercentSettingWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributePercentSettingWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePercentCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSpeedMaxWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSpeedSettingWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeSpeedSettingWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeSpeedSettingWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSpeedCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRockSupportWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRockSettingWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeRockSettingWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeRockSettingWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeWindSupportWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeWindSettingWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeWindSettingWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeWindSettingWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Thermostat User Interface Configuration
+ *
+ */
+@interface MTRClusterThermostatUserInterfaceConfiguration : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeTemperatureDisplayModeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeTemperatureDisplayModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeTemperatureDisplayModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeKeypadLockoutWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeKeypadLockoutWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeKeypadLockoutWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                      params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeScheduleProgrammingVisibilityWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeScheduleProgrammingVisibilityWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeScheduleProgrammingVisibilityWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                      params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Color Control
+ *
+ */
+@interface MTRClusterColorControl : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)moveToHueWithParams:(MTRColorControlClusterMoveToHueParams *)params
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+          completionHandler:(StatusCompletion)completionHandler;
+- (void)moveHueWithParams:(MTRColorControlClusterMoveHueParams *)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:(StatusCompletion)completionHandler;
+- (void)stepHueWithParams:(MTRColorControlClusterStepHueParams *)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:(StatusCompletion)completionHandler;
+- (void)moveToSaturationWithParams:(MTRColorControlClusterMoveToSaturationParams *)params
+                    expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+             expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                 completionHandler:(StatusCompletion)completionHandler;
+- (void)moveSaturationWithParams:(MTRColorControlClusterMoveSaturationParams *)params
+                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+           expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+               completionHandler:(StatusCompletion)completionHandler;
+- (void)stepSaturationWithParams:(MTRColorControlClusterStepSaturationParams *)params
+                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+           expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+               completionHandler:(StatusCompletion)completionHandler;
+- (void)moveToHueAndSaturationWithParams:(MTRColorControlClusterMoveToHueAndSaturationParams *)params
+                          expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                   expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                       completionHandler:(StatusCompletion)completionHandler;
+- (void)moveToColorWithParams:(MTRColorControlClusterMoveToColorParams *)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:(StatusCompletion)completionHandler;
+- (void)moveColorWithParams:(MTRColorControlClusterMoveColorParams *)params
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+          completionHandler:(StatusCompletion)completionHandler;
+- (void)stepColorWithParams:(MTRColorControlClusterStepColorParams *)params
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+          completionHandler:(StatusCompletion)completionHandler;
+- (void)moveToColorTemperatureWithParams:(MTRColorControlClusterMoveToColorTemperatureParams *)params
+                          expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                   expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                       completionHandler:(StatusCompletion)completionHandler;
+- (void)enhancedMoveToHueWithParams:(MTRColorControlClusterEnhancedMoveToHueParams *)params
+                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+              expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                  completionHandler:(StatusCompletion)completionHandler;
+- (void)enhancedMoveHueWithParams:(MTRColorControlClusterEnhancedMoveHueParams *)params
+                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                completionHandler:(StatusCompletion)completionHandler;
+- (void)enhancedStepHueWithParams:(MTRColorControlClusterEnhancedStepHueParams *)params
+                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                completionHandler:(StatusCompletion)completionHandler;
+- (void)enhancedMoveToHueAndSaturationWithParams:(MTRColorControlClusterEnhancedMoveToHueAndSaturationParams *)params
+                                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                           expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                               completionHandler:(StatusCompletion)completionHandler;
+- (void)colorLoopSetWithParams:(MTRColorControlClusterColorLoopSetParams *)params
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+             completionHandler:(StatusCompletion)completionHandler;
+- (void)stopMoveStepWithParams:(MTRColorControlClusterStopMoveStepParams *)params
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+             completionHandler:(StatusCompletion)completionHandler;
+- (void)moveColorTemperatureWithParams:(MTRColorControlClusterMoveColorTemperatureParams *)params
+                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                 expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                     completionHandler:(StatusCompletion)completionHandler;
+- (void)stepColorTemperatureWithParams:(MTRColorControlClusterStepColorTemperatureParams *)params
+                        expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                 expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                     completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentHueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentSaturationWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRemainingTimeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentXWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentYWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDriftCompensationWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCompensationTextWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorTemperatureWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorModeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOptionsWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeOptionsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeOptionsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNumberOfPrimariesWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePrimary1XWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePrimary1YWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePrimary1IntensityWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePrimary2XWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePrimary2YWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePrimary2IntensityWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePrimary3XWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePrimary3YWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePrimary3IntensityWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePrimary4XWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePrimary4YWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePrimary4IntensityWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePrimary5XWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePrimary5YWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePrimary5IntensityWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePrimary6XWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePrimary6YWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePrimary6IntensityWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeWhitePointXWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeWhitePointXWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeWhitePointXWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeWhitePointYWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeWhitePointYWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeWhitePointYWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorPointRXWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeColorPointRXWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeColorPointRXWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorPointRYWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeColorPointRYWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeColorPointRYWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorPointRIntensityWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeColorPointRIntensityWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeColorPointRIntensityWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                             params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorPointGXWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeColorPointGXWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeColorPointGXWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorPointGYWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeColorPointGYWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeColorPointGYWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorPointGIntensityWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeColorPointGIntensityWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeColorPointGIntensityWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                             params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorPointBXWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeColorPointBXWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeColorPointBXWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorPointBYWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeColorPointBYWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeColorPointBYWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorPointBIntensityWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeColorPointBIntensityWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeColorPointBIntensityWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                             params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeEnhancedCurrentHueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeEnhancedColorModeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorLoopActiveWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorLoopDirectionWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorLoopTimeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorLoopStartEnhancedHueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorLoopStoredEnhancedHueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorCapabilitiesWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorTempPhysicalMinMiredsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeColorTempPhysicalMaxMiredsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCoupleColorTempToLevelMinMiredsWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeStartUpColorTemperatureMiredsWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeStartUpColorTemperatureMiredsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeStartUpColorTemperatureMiredsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                      params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Ballast Configuration
+ *
+ */
+@interface MTRClusterBallastConfiguration : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributePhysicalMinLevelWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePhysicalMaxLevelWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBallastStatusWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinLevelWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeMinLevelWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeMinLevelWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                 params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxLevelWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeMaxLevelWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeMaxLevelWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                 params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeIntrinsicBalanceFactorWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeIntrinsicBalanceFactorWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeIntrinsicBalanceFactorWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBallastFactorAdjustmentWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeBallastFactorAdjustmentWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeBallastFactorAdjustmentWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLampQuantityWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLampTypeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeLampTypeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeLampTypeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                 params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLampManufacturerWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeLampManufacturerWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeLampManufacturerWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                         params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLampRatedHoursWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeLampRatedHoursWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeLampRatedHoursWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLampBurnHoursWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeLampBurnHoursWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeLampBurnHoursWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                      params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLampAlarmModeWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeLampAlarmModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeLampAlarmModeWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                      params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLampBurnHoursTripPointWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeLampBurnHoursTripPointWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeLampBurnHoursTripPointWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Illuminance Measurement
+ *
+ */
+@interface MTRClusterIlluminanceMeasurement : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeasuredValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinMeasuredValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxMeasuredValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeToleranceWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLightSensorTypeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Temperature Measurement
+ *
+ */
+@interface MTRClusterTemperatureMeasurement : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeasuredValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinMeasuredValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxMeasuredValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeToleranceWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Pressure Measurement
+ *
+ */
+@interface MTRClusterPressureMeasurement : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeasuredValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinMeasuredValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxMeasuredValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeToleranceWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeScaledValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinScaledValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxScaledValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeScaledToleranceWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeScaleWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Flow Measurement
+ *
+ */
+@interface MTRClusterFlowMeasurement : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeasuredValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinMeasuredValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxMeasuredValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeToleranceWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Relative Humidity Measurement
+ *
+ */
+@interface MTRClusterRelativeHumidityMeasurement : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeasuredValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMinMeasuredValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMaxMeasuredValueWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeToleranceWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Occupancy Sensing
+ *
+ */
+@interface MTRClusterOccupancySensing : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeOccupancyWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOccupancySensorTypeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOccupancySensorTypeBitmapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePirOccupiedToUnoccupiedDelayWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributePirOccupiedToUnoccupiedDelayWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributePirOccupiedToUnoccupiedDelayWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePirUnoccupiedToOccupiedDelayWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributePirUnoccupiedToOccupiedDelayWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributePirUnoccupiedToOccupiedDelayWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePirUnoccupiedToOccupiedThresholdWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributePirUnoccupiedToOccupiedThresholdWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributePirUnoccupiedToOccupiedThresholdWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                         params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeUltrasonicOccupiedToUnoccupiedDelayWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeUltrasonicOccupiedToUnoccupiedDelayWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeUltrasonicOccupiedToUnoccupiedDelayWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                            params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeUltrasonicUnoccupiedToOccupiedDelayWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeUltrasonicUnoccupiedToOccupiedDelayWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeUltrasonicUnoccupiedToOccupiedDelayWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                            params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeUltrasonicUnoccupiedToOccupiedThresholdWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeUltrasonicUnoccupiedToOccupiedThresholdWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeUltrasonicUnoccupiedToOccupiedThresholdWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                                params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePhysicalContactOccupiedToUnoccupiedDelayWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributePhysicalContactOccupiedToUnoccupiedDelayWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributePhysicalContactOccupiedToUnoccupiedDelayWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                                 params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePhysicalContactUnoccupiedToOccupiedDelayWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributePhysicalContactUnoccupiedToOccupiedDelayWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributePhysicalContactUnoccupiedToOccupiedDelayWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                                 params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePhysicalContactUnoccupiedToOccupiedThresholdWithParams:
+    (MTRReadParams * _Nullable)params;
+- (void)writeAttributePhysicalContactUnoccupiedToOccupiedThresholdWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributePhysicalContactUnoccupiedToOccupiedThresholdWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Wake on LAN
+ *
+ */
+@interface MTRClusterWakeOnLan : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeMACAddressWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Channel
+ *
+ */
+@interface MTRClusterChannel : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)changeChannelWithParams:(MTRChannelClusterChangeChannelParams *)params
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+              completionHandler:(void (^)(MTRChannelClusterChangeChannelResponseParams * _Nullable data,
+                                    NSError * _Nullable error))completionHandler;
+- (void)changeChannelByNumberWithParams:(MTRChannelClusterChangeChannelByNumberParams *)params
+                         expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                  expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                      completionHandler:(StatusCompletion)completionHandler;
+- (void)skipChannelWithParams:(MTRChannelClusterSkipChannelParams *)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeChannelListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLineupWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentChannelWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Target Navigator
+ *
+ */
+@interface MTRClusterTargetNavigator : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)navigateTargetWithParams:(MTRTargetNavigatorClusterNavigateTargetParams *)params
+                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+           expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+               completionHandler:(void (^)(MTRTargetNavigatorClusterNavigateTargetResponseParams * _Nullable data,
+                                     NSError * _Nullable error))completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeTargetListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentTargetWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Media Playback
+ *
+ */
+@interface MTRClusterMediaPlayback : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)playWithParams:(MTRMediaPlaybackClusterPlayParams * _Nullable)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:
+            (void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
+- (void)playWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+             completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
+                                   NSError * _Nullable error))completionHandler;
+- (void)pauseWithParams:(MTRMediaPlaybackClusterPauseParams * _Nullable)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:
+            (void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
+- (void)pauseWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+              completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
+                                    NSError * _Nullable error))completionHandler;
+- (void)stopPlaybackWithParams:(MTRMediaPlaybackClusterStopPlaybackParams * _Nullable)params
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+             completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
+                                   NSError * _Nullable error))completionHandler;
+- (void)stopPlaybackWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                     completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
+                                           NSError * _Nullable error))completionHandler;
+- (void)startOverWithParams:(MTRMediaPlaybackClusterStartOverParams * _Nullable)params
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+          completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
+                                NSError * _Nullable error))completionHandler;
+- (void)startOverWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                  completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
+                                        NSError * _Nullable error))completionHandler;
+- (void)previousWithParams:(MTRMediaPlaybackClusterPreviousParams * _Nullable)params
+            expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+     expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+         completionHandler:
+             (void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
+- (void)previousWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                 completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
+                                       NSError * _Nullable error))completionHandler;
+- (void)nextWithParams:(MTRMediaPlaybackClusterNextParams * _Nullable)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:
+            (void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
+- (void)nextWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+             completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
+                                   NSError * _Nullable error))completionHandler;
+- (void)rewindWithParams:(MTRMediaPlaybackClusterRewindParams * _Nullable)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:
+            (void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
+- (void)rewindWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
+                                     NSError * _Nullable error))completionHandler;
+- (void)fastForwardWithParams:(MTRMediaPlaybackClusterFastForwardParams * _Nullable)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
+                                  NSError * _Nullable error))completionHandler;
+- (void)fastForwardWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                    completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
+                                          NSError * _Nullable error))completionHandler;
+- (void)skipForwardWithParams:(MTRMediaPlaybackClusterSkipForwardParams *)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
+                                  NSError * _Nullable error))completionHandler;
+- (void)skipBackwardWithParams:(MTRMediaPlaybackClusterSkipBackwardParams *)params
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+             completionHandler:(void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data,
+                                   NSError * _Nullable error))completionHandler;
+- (void)seekWithParams:(MTRMediaPlaybackClusterSeekParams *)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:
+            (void (^)(MTRMediaPlaybackClusterPlaybackResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentStateWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeStartTimeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDurationWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSampledPositionWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePlaybackSpeedWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSeekRangeEndWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSeekRangeStartWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Media Input
+ *
+ */
+@interface MTRClusterMediaInput : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)selectInputWithParams:(MTRMediaInputClusterSelectInputParams *)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:(StatusCompletion)completionHandler;
+- (void)showInputStatusWithParams:(MTRMediaInputClusterShowInputStatusParams * _Nullable)params
+                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                completionHandler:(StatusCompletion)completionHandler;
+- (void)showInputStatusWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                        completionHandler:(StatusCompletion)completionHandler;
+- (void)hideInputStatusWithParams:(MTRMediaInputClusterHideInputStatusParams * _Nullable)params
+                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                completionHandler:(StatusCompletion)completionHandler;
+- (void)hideInputStatusWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                        completionHandler:(StatusCompletion)completionHandler;
+- (void)renameInputWithParams:(MTRMediaInputClusterRenameInputParams *)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeInputListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentInputWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Low Power
+ *
+ */
+@interface MTRClusterLowPower : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)sleepWithParams:(MTRLowPowerClusterSleepParams * _Nullable)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:(StatusCompletion)completionHandler;
+- (void)sleepWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+              completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Keypad Input
+ *
+ */
+@interface MTRClusterKeypadInput : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)sendKeyWithParams:(MTRKeypadInputClusterSendKeyParams *)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:
+            (void (^)(MTRKeypadInputClusterSendKeyResponseParams * _Nullable data, NSError * _Nullable error))completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Content Launcher
+ *
+ */
+@interface MTRClusterContentLauncher : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)launchContentWithParams:(MTRContentLauncherClusterLaunchContentParams *)params
+                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+              completionHandler:(void (^)(MTRContentLauncherClusterLaunchResponseParams * _Nullable data,
+                                    NSError * _Nullable error))completionHandler;
+- (void)launchURLWithParams:(MTRContentLauncherClusterLaunchURLParams *)params
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+          completionHandler:(void (^)(MTRContentLauncherClusterLaunchResponseParams * _Nullable data,
+                                NSError * _Nullable error))completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptHeaderWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeSupportedStreamingProtocolsWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeSupportedStreamingProtocolsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeSupportedStreamingProtocolsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Audio Output
+ *
+ */
+@interface MTRClusterAudioOutput : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)selectOutputWithParams:(MTRAudioOutputClusterSelectOutputParams *)params
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+             completionHandler:(StatusCompletion)completionHandler;
+- (void)renameOutputWithParams:(MTRAudioOutputClusterRenameOutputParams *)params
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+             completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeOutputListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentOutputWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Application Launcher
+ *
+ */
+@interface MTRClusterApplicationLauncher : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)launchAppWithParams:(MTRApplicationLauncherClusterLaunchAppParams *)params
+             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+          completionHandler:(void (^)(MTRApplicationLauncherClusterLauncherResponseParams * _Nullable data,
+                                NSError * _Nullable error))completionHandler;
+- (void)stopAppWithParams:(MTRApplicationLauncherClusterStopAppParams *)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:(void (^)(MTRApplicationLauncherClusterLauncherResponseParams * _Nullable data,
+                              NSError * _Nullable error))completionHandler;
+- (void)hideAppWithParams:(MTRApplicationLauncherClusterHideAppParams *)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:(void (^)(MTRApplicationLauncherClusterLauncherResponseParams * _Nullable data,
+                              NSError * _Nullable error))completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeCatalogListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentAppWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeCurrentAppWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeCurrentAppWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                   params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Application Basic
+ *
+ */
+@interface MTRClusterApplicationBasic : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (NSDictionary<NSString *, id> *)readAttributeVendorNameWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeVendorIDWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeApplicationNameWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeProductIDWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeApplicationWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeStatusWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeApplicationVersionWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAllowedVendorListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Account Login
+ *
+ */
+@interface MTRClusterAccountLogin : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)getSetupPINWithParams:(MTRAccountLoginClusterGetSetupPINParams *)params
+               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+            completionHandler:(void (^)(MTRAccountLoginClusterGetSetupPINResponseParams * _Nullable data,
+                                  NSError * _Nullable error))completionHandler;
+- (void)loginWithParams:(MTRAccountLoginClusterLoginParams *)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:(StatusCompletion)completionHandler;
+- (void)logoutWithParams:(MTRAccountLoginClusterLogoutParams * _Nullable)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:(StatusCompletion)completionHandler;
+- (void)logoutWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+               completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Electrical Measurement
+ *
+ */
+@interface MTRClusterElectricalMeasurement : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)getProfileInfoCommandWithParams:(MTRElectricalMeasurementClusterGetProfileInfoCommandParams * _Nullable)params
+                         expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                  expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                      completionHandler:(StatusCompletion)completionHandler;
+- (void)getProfileInfoCommandWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                              completionHandler:(StatusCompletion)completionHandler;
+- (void)getMeasurementProfileCommandWithParams:(MTRElectricalMeasurementClusterGetMeasurementProfileCommandParams *)params
+                                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                             completionHandler:(StatusCompletion)completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeasurementTypeWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDcVoltageWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDcVoltageMinWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDcVoltageMaxWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDcCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDcCurrentMinWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDcCurrentMaxWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDcPowerWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDcPowerMinWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDcPowerMaxWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDcVoltageMultiplierWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDcVoltageDivisorWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDcCurrentMultiplierWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDcCurrentDivisorWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDcPowerMultiplierWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeDcPowerDivisorWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcFrequencyWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcFrequencyMinWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcFrequencyMaxWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNeutralCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTotalActivePowerWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTotalReactivePowerWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTotalApparentPowerWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeasured1stHarmonicCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeasured3rdHarmonicCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeasured5thHarmonicCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeasured7thHarmonicCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeasured9thHarmonicCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeasured11thHarmonicCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeasuredPhase1stHarmonicCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeasuredPhase3rdHarmonicCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeasuredPhase5thHarmonicCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeasuredPhase7thHarmonicCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeasuredPhase9thHarmonicCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeMeasuredPhase11thHarmonicCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcFrequencyMultiplierWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcFrequencyDivisorWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePowerMultiplierWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePowerDivisorWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeHarmonicCurrentMultiplierWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePhaseHarmonicCurrentMultiplierWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInstantaneousVoltageWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInstantaneousLineCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInstantaneousActiveCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInstantaneousReactiveCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInstantaneousPowerWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsVoltageWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsVoltageMinWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsVoltageMaxWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsCurrentWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsCurrentMinWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsCurrentMaxWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActivePowerWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActivePowerMinWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActivePowerMaxWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeReactivePowerWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeApparentPowerWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePowerFactorWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAverageRmsVoltageMeasurementPeriodWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeAverageRmsVoltageMeasurementPeriodWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                            expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeAverageRmsVoltageMeasurementPeriodWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                           params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAverageRmsUnderVoltageCounterWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeAverageRmsUnderVoltageCounterWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeAverageRmsUnderVoltageCounterWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                      params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsExtremeOverVoltagePeriodWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeRmsExtremeOverVoltagePeriodWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeRmsExtremeOverVoltagePeriodWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsExtremeUnderVoltagePeriodWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeRmsExtremeUnderVoltagePeriodWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeRmsExtremeUnderVoltagePeriodWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsVoltageSagPeriodWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeRmsVoltageSagPeriodWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeRmsVoltageSagPeriodWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                            params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsVoltageSwellPeriodWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeRmsVoltageSwellPeriodWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                               expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeRmsVoltageSwellPeriodWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                              params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcVoltageMultiplierWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcVoltageDivisorWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcCurrentMultiplierWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcCurrentDivisorWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcPowerMultiplierWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcPowerDivisorWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOverloadAlarmsMaskWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeOverloadAlarmsMaskWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                            expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeOverloadAlarmsMaskWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                           params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeVoltageOverloadWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCurrentOverloadWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcOverloadAlarmsMaskWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeAcOverloadAlarmsMaskWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeAcOverloadAlarmsMaskWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                             params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcVoltageOverloadWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcCurrentOverloadWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcActivePowerOverloadWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcReactivePowerOverloadWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAverageRmsOverVoltageWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAverageRmsUnderVoltageWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsExtremeOverVoltageWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsExtremeUnderVoltageWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsVoltageSagWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsVoltageSwellWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLineCurrentPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActiveCurrentPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeReactiveCurrentPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsVoltagePhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsVoltageMinPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsVoltageMaxPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsCurrentPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsCurrentMinPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsCurrentMaxPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActivePowerPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActivePowerMinPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActivePowerMaxPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeReactivePowerPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeApparentPowerPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePowerFactorPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAverageRmsVoltageMeasurementPeriodPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAverageRmsOverVoltageCounterPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAverageRmsUnderVoltageCounterPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsExtremeOverVoltagePeriodPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsExtremeUnderVoltagePeriodPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsVoltageSagPeriodPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsVoltageSwellPeriodPhaseBWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLineCurrentPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActiveCurrentPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeReactiveCurrentPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsVoltagePhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsVoltageMinPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsVoltageMaxPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsCurrentPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsCurrentMinPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsCurrentMaxPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActivePowerPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActivePowerMinPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeActivePowerMaxPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeReactivePowerPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeApparentPowerPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributePowerFactorPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAverageRmsVoltageMeasurementPeriodPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAverageRmsOverVoltageCounterPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAverageRmsUnderVoltageCounterPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsExtremeOverVoltagePeriodPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsExtremeUnderVoltagePeriodPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsVoltageSagPeriodPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRmsVoltageSwellPeriodPhaseCWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+/**
+ * Cluster Test Cluster
+ *
+ */
+@interface MTRClusterTestCluster : MTRCluster
+
+- (nullable instancetype)initWithDevice:(MTRDevice *)device
+                               endpoint:(uint16_t)endpoint
+                                  queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+- (void)testWithParams:(MTRTestClusterClusterTestParams * _Nullable)params
+           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+        completionHandler:(StatusCompletion)completionHandler;
+- (void)testWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+             completionHandler:(StatusCompletion)completionHandler;
+- (void)testNotHandledWithParams:(MTRTestClusterClusterTestNotHandledParams * _Nullable)params
+                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+           expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+               completionHandler:(StatusCompletion)completionHandler;
+- (void)testNotHandledWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                       completionHandler:(StatusCompletion)completionHandler;
+- (void)testSpecificWithParams:(MTRTestClusterClusterTestSpecificParams * _Nullable)params
+                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+             completionHandler:(void (^)(MTRTestClusterClusterTestSpecificResponseParams * _Nullable data,
+                                   NSError * _Nullable error))completionHandler;
+- (void)testSpecificWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                     completionHandler:(void (^)(MTRTestClusterClusterTestSpecificResponseParams * _Nullable data,
+                                           NSError * _Nullable error))completionHandler;
+- (void)testUnknownCommandWithParams:(MTRTestClusterClusterTestUnknownCommandParams * _Nullable)params
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                   completionHandler:(StatusCompletion)completionHandler;
+- (void)testUnknownCommandWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                           completionHandler:(StatusCompletion)completionHandler;
+- (void)testAddArgumentsWithParams:(MTRTestClusterClusterTestAddArgumentsParams *)params
+                    expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+             expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                 completionHandler:(void (^)(MTRTestClusterClusterTestAddArgumentsResponseParams * _Nullable data,
+                                       NSError * _Nullable error))completionHandler;
+- (void)testSimpleArgumentRequestWithParams:(MTRTestClusterClusterTestSimpleArgumentRequestParams *)params
+                             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                          completionHandler:(void (^)(MTRTestClusterClusterTestSimpleArgumentResponseParams * _Nullable data,
+                                                NSError * _Nullable error))completionHandler;
+- (void)testStructArrayArgumentRequestWithParams:(MTRTestClusterClusterTestStructArrayArgumentRequestParams *)params
+                                  expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                           expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                               completionHandler:
+                                   (void (^)(MTRTestClusterClusterTestStructArrayArgumentResponseParams * _Nullable data,
+                                       NSError * _Nullable error))completionHandler;
+- (void)testStructArgumentRequestWithParams:(MTRTestClusterClusterTestStructArgumentRequestParams *)params
+                             expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                      expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                          completionHandler:(void (^)(MTRTestClusterClusterBooleanResponseParams * _Nullable data,
+                                                NSError * _Nullable error))completionHandler;
+- (void)testNestedStructArgumentRequestWithParams:(MTRTestClusterClusterTestNestedStructArgumentRequestParams *)params
+                                   expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                            expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                                completionHandler:(void (^)(MTRTestClusterClusterBooleanResponseParams * _Nullable data,
+                                                      NSError * _Nullable error))completionHandler;
+- (void)testListStructArgumentRequestWithParams:(MTRTestClusterClusterTestListStructArgumentRequestParams *)params
+                                 expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                          expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                              completionHandler:(void (^)(MTRTestClusterClusterBooleanResponseParams * _Nullable data,
+                                                    NSError * _Nullable error))completionHandler;
+- (void)testListInt8UArgumentRequestWithParams:(MTRTestClusterClusterTestListInt8UArgumentRequestParams *)params
+                                expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                         expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                             completionHandler:(void (^)(MTRTestClusterClusterBooleanResponseParams * _Nullable data,
+                                                   NSError * _Nullable error))completionHandler;
+- (void)testNestedStructListArgumentRequestWithParams:(MTRTestClusterClusterTestNestedStructListArgumentRequestParams *)params
+                                       expectedValues:
+                                           (NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                                expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                                    completionHandler:(void (^)(MTRTestClusterClusterBooleanResponseParams * _Nullable data,
+                                                          NSError * _Nullable error))completionHandler;
+- (void)testListNestedStructListArgumentRequestWithParams:
+            (MTRTestClusterClusterTestListNestedStructListArgumentRequestParams *)params
+                                           expectedValues:
+                                               (NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                                    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                                        completionHandler:(void (^)(MTRTestClusterClusterBooleanResponseParams * _Nullable data,
+                                                              NSError * _Nullable error))completionHandler;
+- (void)testListInt8UReverseRequestWithParams:(MTRTestClusterClusterTestListInt8UReverseRequestParams *)params
+                               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                            completionHandler:(void (^)(MTRTestClusterClusterTestListInt8UReverseResponseParams * _Nullable data,
+                                                  NSError * _Nullable error))completionHandler;
+- (void)testEnumsRequestWithParams:(MTRTestClusterClusterTestEnumsRequestParams *)params
+                    expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+             expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                 completionHandler:(void (^)(MTRTestClusterClusterTestEnumsResponseParams * _Nullable data,
+                                       NSError * _Nullable error))completionHandler;
+- (void)testNullableOptionalRequestWithParams:(MTRTestClusterClusterTestNullableOptionalRequestParams * _Nullable)params
+                               expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                        expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                            completionHandler:(void (^)(MTRTestClusterClusterTestNullableOptionalResponseParams * _Nullable data,
+                                                  NSError * _Nullable error))completionHandler;
+- (void)testComplexNullableOptionalRequestWithParams:(MTRTestClusterClusterTestComplexNullableOptionalRequestParams *)params
+                                      expectedValues:
+                                          (NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                                   completionHandler:
+                                       (void (^)(MTRTestClusterClusterTestComplexNullableOptionalResponseParams * _Nullable data,
+                                           NSError * _Nullable error))completionHandler;
+- (void)simpleStructEchoRequestWithParams:(MTRTestClusterClusterSimpleStructEchoRequestParams *)params
+                           expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                    expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                        completionHandler:(void (^)(MTRTestClusterClusterSimpleStructResponseParams * _Nullable data,
+                                              NSError * _Nullable error))completionHandler;
+- (void)timedInvokeRequestWithParams:(MTRTestClusterClusterTimedInvokeRequestParams * _Nullable)params
+                      expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+               expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                   completionHandler:(StatusCompletion)completionHandler;
+- (void)timedInvokeRequestWithExpectedValues:(NSArray<NSDictionary<NSString *, id> *> *)expectedValues
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                           completionHandler:(StatusCompletion)completionHandler;
+- (void)testSimpleOptionalArgumentRequestWithParams:(MTRTestClusterClusterTestSimpleOptionalArgumentRequestParams * _Nullable)params
+                                     expectedValues:
+                                         (NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                              expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                                  completionHandler:(StatusCompletion)completionHandler;
+- (void)testEmitTestEventRequestWithParams:(MTRTestClusterClusterTestEmitTestEventRequestParams *)params
+                            expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                     expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                         completionHandler:(void (^)(MTRTestClusterClusterTestEmitTestEventResponseParams * _Nullable data,
+                                               NSError * _Nullable error))completionHandler;
+- (void)testEmitTestFabricScopedEventRequestWithParams:(MTRTestClusterClusterTestEmitTestFabricScopedEventRequestParams *)params
+                                        expectedValues:
+                                            (NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedDataValueDictionaries
+                                 expectedValueInterval:(NSNumber * _Nullable)expectedValueIntervalMs
+                                     completionHandler:
+                                         (void (^)(
+                                             MTRTestClusterClusterTestEmitTestFabricScopedEventResponseParams * _Nullable data,
+                                             NSError * _Nullable error))completionHandler;
+
+- (NSDictionary<NSString *, id> *)readAttributeBooleanWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeBooleanWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeBooleanWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBitmap8WithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeBitmap8WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeBitmap8WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBitmap16WithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeBitmap16WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeBitmap16WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                 params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBitmap32WithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeBitmap32WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeBitmap32WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                 params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeBitmap64WithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeBitmap64WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeBitmap64WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                 params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInt8uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeInt8uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+               expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeInt8uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                              params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInt16uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeInt16uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeInt16uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInt24uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeInt24uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeInt24uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInt32uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeInt32uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeInt32uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInt40uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeInt40uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeInt40uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInt48uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeInt48uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeInt48uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInt56uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeInt56uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeInt56uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInt64uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeInt64uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeInt64uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInt8sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeInt8sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+               expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeInt8sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                              params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInt16sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeInt16sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeInt16sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInt24sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeInt24sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeInt24sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInt32sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeInt32sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeInt32sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInt40sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeInt40sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeInt40sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInt48sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeInt48sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeInt48sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInt56sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeInt56sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeInt56sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeInt64sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeInt64sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeInt64sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeEnum8WithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeEnum8WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+               expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeEnum8WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                              params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeEnum16WithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeEnum16WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeEnum16WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFloatSingleWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeFloatSingleWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeFloatSingleWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFloatDoubleWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeFloatDoubleWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeFloatDoubleWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeOctetStringWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeOctetStringWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeOctetStringWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeListInt8uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeListInt8uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeListInt8uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                   expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                  params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeListOctetStringWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeListOctetStringWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeListOctetStringWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                        params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeListStructOctetStringWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeListStructOctetStringWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                               expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeListStructOctetStringWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                              params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLongOctetStringWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeLongOctetStringWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeLongOctetStringWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                        params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeCharStringWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeCharStringWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeCharStringWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                   params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeLongCharStringWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeLongCharStringWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeLongCharStringWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeEpochUsWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeEpochUsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeEpochUsWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                 expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeEpochSWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeEpochSWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeEpochSWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                               params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeVendorIdWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeVendorIdWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeVendorIdWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                 params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeListNullablesAndOptionalsStructWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeListNullablesAndOptionalsStructWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeListNullablesAndOptionalsStructWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                        params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeEnumAttrWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeEnumAttrWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeEnumAttrWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                  expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                 params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeStructAttrWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeStructAttrWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeStructAttrWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                    expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                   params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRangeRestrictedInt8uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeRangeRestrictedInt8uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeRangeRestrictedInt8uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                             params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRangeRestrictedInt8sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeRangeRestrictedInt8sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeRangeRestrictedInt8sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                              expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                             params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRangeRestrictedInt16uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeRangeRestrictedInt16uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                               expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeRangeRestrictedInt16uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                              params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeRangeRestrictedInt16sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeRangeRestrictedInt16sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                               expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeRangeRestrictedInt16sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                               expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                              params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeListLongOctetStringWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeListLongOctetStringWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeListLongOctetStringWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                            params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeListFabricScopedWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeListFabricScopedWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeListFabricScopedWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                         params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeTimedWriteBooleanWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeTimedWriteBooleanWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                           expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeTimedWriteBooleanWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                           expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                          params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneralErrorBooleanWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeGeneralErrorBooleanWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeGeneralErrorBooleanWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                            params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterErrorBooleanWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeClusterErrorBooleanWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeClusterErrorBooleanWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                            params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeUnsupportedWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeUnsupportedWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeUnsupportedWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                     expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                    params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableBooleanWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableBooleanWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableBooleanWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                        params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableBitmap8WithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableBitmap8WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableBitmap8WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                         expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                        params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableBitmap16WithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableBitmap16WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableBitmap16WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                         params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableBitmap32WithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableBitmap32WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableBitmap32WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                         params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableBitmap64WithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableBitmap64WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableBitmap64WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                         params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableInt8uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableInt8uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableInt8uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                      params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableInt16uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableInt16uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableInt16uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableInt24uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableInt24uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableInt24uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableInt32uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableInt32uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableInt32uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableInt40uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableInt40uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableInt40uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableInt48uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableInt48uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableInt48uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableInt56uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableInt56uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableInt56uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableInt64uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableInt64uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableInt64uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableInt8sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableInt8sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableInt8sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                      params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableInt16sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableInt16sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableInt16sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableInt24sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableInt24sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableInt24sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableInt32sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableInt32sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableInt32sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableInt40sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableInt40sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableInt40sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableInt48sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableInt48sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableInt48sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableInt56sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableInt56sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableInt56sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableInt64sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableInt64sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableInt64sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableEnum8WithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableEnum8WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableEnum8WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                      params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableEnum16WithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableEnum16WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableEnum16WithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableFloatSingleWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableFloatSingleWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableFloatSingleWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                            params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableFloatDoubleWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableFloatDoubleWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableFloatDoubleWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                            params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableOctetStringWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableOctetStringWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableOctetStringWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                             expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                            params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableCharStringWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableCharStringWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                            expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableCharStringWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                            expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                           params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableEnumAttrWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableEnumAttrWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableEnumAttrWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                          expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                         params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableStructWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableStructWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableStructWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableRangeRestrictedInt8uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableRangeRestrictedInt8uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableRangeRestrictedInt8uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableRangeRestrictedInt8sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableRangeRestrictedInt8sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableRangeRestrictedInt8sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                      expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                     params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableRangeRestrictedInt16uWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableRangeRestrictedInt16uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableRangeRestrictedInt16uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                      params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeNullableRangeRestrictedInt16sWithParams:(MTRReadParams * _Nullable)params;
+- (void)writeAttributeNullableRangeRestrictedInt16sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs;
+- (void)writeAttributeNullableRangeRestrictedInt16sWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                                       expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                                      params:(MTRWriteParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeAttributeListWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeFeatureMapWithParams:(MTRReadParams * _Nullable)params;
+
+- (NSDictionary<NSString *, id> *)readAttributeClusterRevisionWithParams:(MTRReadParams * _Nullable)params;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCommandPayloadsObjc.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCommandPayloadsObjc.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCommandPayloadsObjc.h	2022-08-03 19:10:50.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCommandPayloadsObjc.h	2022-09-07 23:55:48.000000000 -0400
@@ -22,9 +22,9 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-@interface MTRIdentifyClusterIdentifyParams : NSObject
+@interface MTRIdentifyClusterIdentifyParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull identifyTime;
+@property (nonatomic, copy) NSNumber * _Nonnull identifyTime;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -39,16 +39,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRIdentifyClusterTriggerEffectParams : NSObject
+@interface MTRIdentifyClusterTriggerEffectParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull effectIdentifier;
+@property (nonatomic, copy) NSNumber * _Nonnull effectIdentifier;
 
-@property (strong, nonatomic) NSNumber * _Nonnull effectVariant;
+@property (nonatomic, copy) NSNumber * _Nonnull effectVariant;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -63,16 +63,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGroupsClusterAddGroupParams : NSObject
+@interface MTRGroupsClusterAddGroupParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 
-@property (strong, nonatomic) NSString * _Nonnull groupName;
+@property (nonatomic, copy) NSString * _Nonnull groupName;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -87,16 +87,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGroupsClusterAddGroupResponseParams : NSObject
+@interface MTRGroupsClusterAddGroupResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -111,14 +111,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGroupsClusterViewGroupParams : NSObject
+@interface MTRGroupsClusterViewGroupParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -133,18 +133,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGroupsClusterViewGroupResponseParams : NSObject
+@interface MTRGroupsClusterViewGroupResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 
-@property (strong, nonatomic) NSString * _Nonnull groupName;
+@property (nonatomic, copy) NSString * _Nonnull groupName;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -159,14 +159,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGroupsClusterGetGroupMembershipParams : NSObject
+@interface MTRGroupsClusterGetGroupMembershipParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSArray * _Nonnull groupList;
+@property (nonatomic, copy) NSArray * _Nonnull groupList;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -181,16 +181,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGroupsClusterGetGroupMembershipResponseParams : NSObject
+@interface MTRGroupsClusterGetGroupMembershipResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nullable capacity;
+@property (nonatomic, copy) NSNumber * _Nullable capacity;
 
-@property (strong, nonatomic) NSArray * _Nonnull groupList;
+@property (nonatomic, copy) NSArray * _Nonnull groupList;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -205,14 +205,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGroupsClusterRemoveGroupParams : NSObject
+@interface MTRGroupsClusterRemoveGroupParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -227,16 +227,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGroupsClusterRemoveGroupResponseParams : NSObject
+@interface MTRGroupsClusterRemoveGroupResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -251,12 +251,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGroupsClusterRemoveAllGroupsParams : NSObject
+@interface MTRGroupsClusterRemoveAllGroupsParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -271,16 +271,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGroupsClusterAddGroupIfIdentifyingParams : NSObject
+@interface MTRGroupsClusterAddGroupIfIdentifyingParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 
-@property (strong, nonatomic) NSString * _Nonnull groupName;
+@property (nonatomic, copy) NSString * _Nonnull groupName;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -295,22 +295,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterAddSceneParams : NSObject
+@interface MTRScenesClusterAddSceneParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 
-@property (strong, nonatomic) NSNumber * _Nonnull sceneId;
+@property (nonatomic, copy) NSNumber * _Nonnull sceneId;
 
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
+@property (nonatomic, copy) NSNumber * _Nonnull transitionTime;
 
-@property (strong, nonatomic) NSString * _Nonnull sceneName;
+@property (nonatomic, copy) NSString * _Nonnull sceneName;
 
-@property (strong, nonatomic) NSArray * _Nonnull extensionFieldSets;
+@property (nonatomic, copy) NSArray * _Nonnull extensionFieldSets;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -325,18 +325,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterAddSceneResponseParams : NSObject
+@interface MTRScenesClusterAddSceneResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 
-@property (strong, nonatomic) NSNumber * _Nonnull sceneId;
+@property (nonatomic, copy) NSNumber * _Nonnull sceneId;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -351,16 +351,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterViewSceneParams : NSObject
+@interface MTRScenesClusterViewSceneParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 
-@property (strong, nonatomic) NSNumber * _Nonnull sceneId;
+@property (nonatomic, copy) NSNumber * _Nonnull sceneId;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -375,24 +375,24 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterViewSceneResponseParams : NSObject
+@interface MTRScenesClusterViewSceneResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 
-@property (strong, nonatomic) NSNumber * _Nonnull sceneId;
+@property (nonatomic, copy) NSNumber * _Nonnull sceneId;
 
-@property (strong, nonatomic) NSNumber * _Nullable transitionTime;
+@property (nonatomic, copy) NSNumber * _Nullable transitionTime;
 
-@property (strong, nonatomic) NSString * _Nullable sceneName;
+@property (nonatomic, copy) NSString * _Nullable sceneName;
 
-@property (strong, nonatomic) NSArray * _Nullable extensionFieldSets;
+@property (nonatomic, copy) NSArray * _Nullable extensionFieldSets;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -407,16 +407,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterRemoveSceneParams : NSObject
+@interface MTRScenesClusterRemoveSceneParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 
-@property (strong, nonatomic) NSNumber * _Nonnull sceneId;
+@property (nonatomic, copy) NSNumber * _Nonnull sceneId;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -431,18 +431,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterRemoveSceneResponseParams : NSObject
+@interface MTRScenesClusterRemoveSceneResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 
-@property (strong, nonatomic) NSNumber * _Nonnull sceneId;
+@property (nonatomic, copy) NSNumber * _Nonnull sceneId;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -457,14 +457,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterRemoveAllScenesParams : NSObject
+@interface MTRScenesClusterRemoveAllScenesParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -479,16 +479,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterRemoveAllScenesResponseParams : NSObject
+@interface MTRScenesClusterRemoveAllScenesResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -503,16 +503,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterStoreSceneParams : NSObject
+@interface MTRScenesClusterStoreSceneParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 
-@property (strong, nonatomic) NSNumber * _Nonnull sceneId;
+@property (nonatomic, copy) NSNumber * _Nonnull sceneId;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -527,18 +527,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterStoreSceneResponseParams : NSObject
+@interface MTRScenesClusterStoreSceneResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 
-@property (strong, nonatomic) NSNumber * _Nonnull sceneId;
+@property (nonatomic, copy) NSNumber * _Nonnull sceneId;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -553,18 +553,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterRecallSceneParams : NSObject
+@interface MTRScenesClusterRecallSceneParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 
-@property (strong, nonatomic) NSNumber * _Nonnull sceneId;
+@property (nonatomic, copy) NSNumber * _Nonnull sceneId;
 
-@property (strong, nonatomic) NSNumber * _Nullable transitionTime;
+@property (nonatomic, copy) NSNumber * _Nullable transitionTime;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -579,14 +579,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterGetSceneMembershipParams : NSObject
+@interface MTRScenesClusterGetSceneMembershipParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -601,20 +601,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterGetSceneMembershipResponseParams : NSObject
+@interface MTRScenesClusterGetSceneMembershipResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
-@property (strong, nonatomic) NSNumber * _Nullable capacity;
+@property (nonatomic, copy) NSNumber * _Nullable capacity;
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 
-@property (strong, nonatomic) NSArray * _Nullable sceneList;
+@property (nonatomic, copy) NSArray * _Nullable sceneList;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -629,22 +629,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterEnhancedAddSceneParams : NSObject
+@interface MTRScenesClusterEnhancedAddSceneParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 
-@property (strong, nonatomic) NSNumber * _Nonnull sceneId;
+@property (nonatomic, copy) NSNumber * _Nonnull sceneId;
 
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
+@property (nonatomic, copy) NSNumber * _Nonnull transitionTime;
 
-@property (strong, nonatomic) NSString * _Nonnull sceneName;
+@property (nonatomic, copy) NSString * _Nonnull sceneName;
 
-@property (strong, nonatomic) NSArray * _Nonnull extensionFieldSets;
+@property (nonatomic, copy) NSArray * _Nonnull extensionFieldSets;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -659,18 +659,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterEnhancedAddSceneResponseParams : NSObject
+@interface MTRScenesClusterEnhancedAddSceneResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 
-@property (strong, nonatomic) NSNumber * _Nonnull sceneId;
+@property (nonatomic, copy) NSNumber * _Nonnull sceneId;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -685,16 +685,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterEnhancedViewSceneParams : NSObject
+@interface MTRScenesClusterEnhancedViewSceneParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 
-@property (strong, nonatomic) NSNumber * _Nonnull sceneId;
+@property (nonatomic, copy) NSNumber * _Nonnull sceneId;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -709,24 +709,24 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterEnhancedViewSceneResponseParams : NSObject
+@interface MTRScenesClusterEnhancedViewSceneResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
 
-@property (strong, nonatomic) NSNumber * _Nonnull sceneId;
+@property (nonatomic, copy) NSNumber * _Nonnull sceneId;
 
-@property (strong, nonatomic) NSNumber * _Nullable transitionTime;
+@property (nonatomic, copy) NSNumber * _Nullable transitionTime;
 
-@property (strong, nonatomic) NSString * _Nullable sceneName;
+@property (nonatomic, copy) NSString * _Nullable sceneName;
 
-@property (strong, nonatomic) NSArray * _Nullable extensionFieldSets;
+@property (nonatomic, copy) NSArray * _Nullable extensionFieldSets;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -741,22 +741,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterCopySceneParams : NSObject
+@interface MTRScenesClusterCopySceneParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull mode;
+@property (nonatomic, copy) NSNumber * _Nonnull mode;
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupIdFrom;
+@property (nonatomic, copy) NSNumber * _Nonnull groupIdFrom;
 
-@property (strong, nonatomic) NSNumber * _Nonnull sceneIdFrom;
+@property (nonatomic, copy) NSNumber * _Nonnull sceneIdFrom;
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupIdTo;
+@property (nonatomic, copy) NSNumber * _Nonnull groupIdTo;
 
-@property (strong, nonatomic) NSNumber * _Nonnull sceneIdTo;
+@property (nonatomic, copy) NSNumber * _Nonnull sceneIdTo;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -771,18 +771,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRScenesClusterCopySceneResponseParams : NSObject
+@interface MTRScenesClusterCopySceneResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupIdFrom;
+@property (nonatomic, copy) NSNumber * _Nonnull groupIdFrom;
 
-@property (strong, nonatomic) NSNumber * _Nonnull sceneIdFrom;
+@property (nonatomic, copy) NSNumber * _Nonnull sceneIdFrom;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -797,12 +797,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTROnOffClusterOffParams : NSObject
+@interface MTROnOffClusterOffParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -817,12 +817,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTROnOffClusterOnParams : NSObject
+@interface MTROnOffClusterOnParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -837,12 +837,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTROnOffClusterToggleParams : NSObject
+@interface MTROnOffClusterToggleParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -857,16 +857,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTROnOffClusterOffWithEffectParams : NSObject
+@interface MTROnOffClusterOffWithEffectParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull effectId;
+@property (nonatomic, copy) NSNumber * _Nonnull effectId;
 
-@property (strong, nonatomic) NSNumber * _Nonnull effectVariant;
+@property (nonatomic, copy) NSNumber * _Nonnull effectVariant;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -881,12 +881,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTROnOffClusterOnWithRecallGlobalSceneParams : NSObject
+@interface MTROnOffClusterOnWithRecallGlobalSceneParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -901,18 +901,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTROnOffClusterOnWithTimedOffParams : NSObject
+@interface MTROnOffClusterOnWithTimedOffParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull onOffControl;
+@property (nonatomic, copy) NSNumber * _Nonnull onOffControl;
 
-@property (strong, nonatomic) NSNumber * _Nonnull onTime;
+@property (nonatomic, copy) NSNumber * _Nonnull onTime;
 
-@property (strong, nonatomic) NSNumber * _Nonnull offWaitTime;
+@property (nonatomic, copy) NSNumber * _Nonnull offWaitTime;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -927,20 +927,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRLevelControlClusterMoveToLevelParams : NSObject
+@interface MTRLevelControlClusterMoveToLevelParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull level;
+@property (nonatomic, copy) NSNumber * _Nonnull level;
 
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
+@property (nonatomic, copy) NSNumber * _Nullable transitionTime;
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionMask;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionOverride;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -955,20 +955,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRLevelControlClusterMoveParams : NSObject
+@interface MTRLevelControlClusterMoveParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull moveMode;
+@property (nonatomic, copy) NSNumber * _Nonnull moveMode;
 
-@property (strong, nonatomic) NSNumber * _Nonnull rate;
+@property (nonatomic, copy) NSNumber * _Nullable rate;
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionMask;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionOverride;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -983,22 +983,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRLevelControlClusterStepParams : NSObject
+@interface MTRLevelControlClusterStepParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull stepMode;
+@property (nonatomic, copy) NSNumber * _Nonnull stepMode;
 
-@property (strong, nonatomic) NSNumber * _Nonnull stepSize;
+@property (nonatomic, copy) NSNumber * _Nonnull stepSize;
 
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
+@property (nonatomic, copy) NSNumber * _Nullable transitionTime;
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionMask;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionOverride;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1013,16 +1013,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRLevelControlClusterStopParams : NSObject
+@interface MTRLevelControlClusterStopParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionMask;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionOverride;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1037,16 +1037,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRLevelControlClusterMoveToLevelWithOnOffParams : NSObject
+@interface MTRLevelControlClusterMoveToLevelWithOnOffParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull level;
 
-@property (strong, nonatomic) NSNumber * _Nonnull level;
+@property (nonatomic, copy) NSNumber * _Nullable transitionTime;
 
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1061,16 +1065,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRLevelControlClusterMoveWithOnOffParams : NSObject
+@interface MTRLevelControlClusterMoveWithOnOffParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull moveMode;
+@property (nonatomic, copy) NSNumber * _Nonnull moveMode;
 
-@property (strong, nonatomic) NSNumber * _Nonnull rate;
+@property (nonatomic, copy) NSNumber * _Nullable rate;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1085,18 +1093,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRLevelControlClusterStepWithOnOffParams : NSObject
+@interface MTRLevelControlClusterStepWithOnOffParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull stepMode;
 
-@property (strong, nonatomic) NSNumber * _Nonnull stepMode;
+@property (nonatomic, copy) NSNumber * _Nonnull stepSize;
 
-@property (strong, nonatomic) NSNumber * _Nonnull stepSize;
+@property (nonatomic, copy) NSNumber * _Nullable transitionTime;
 
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1111,12 +1123,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRLevelControlClusterStopWithOnOffParams : NSObject
+@interface MTRLevelControlClusterStopWithOnOffParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1131,14 +1147,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRLevelControlClusterMoveToClosestFrequencyParams : NSObject
+@interface MTRLevelControlClusterMoveToClosestFrequencyParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull frequency;
+@property (nonatomic, copy) NSNumber * _Nonnull frequency;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1153,16 +1169,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRAlarmsClusterResetAlarmParams : NSObject
+@interface MTRActionsClusterInstantActionParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull alarmCode;
+@property (nonatomic, copy) NSNumber * _Nonnull actionID;
 
-@property (strong, nonatomic) NSNumber * _Nonnull clusterId;
+@property (nonatomic, copy) NSNumber * _Nullable invokeID;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1177,16 +1193,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRAlarmsClusterAlarmParams : NSObject
+@interface MTRActionsClusterInstantActionWithTransitionParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull actionID;
 
-@property (strong, nonatomic) NSNumber * _Nonnull alarmCode;
+@property (nonatomic, copy) NSNumber * _Nullable invokeID;
 
-@property (strong, nonatomic) NSNumber * _Nonnull clusterId;
+@property (nonatomic, copy) NSNumber * _Nonnull transitionTime;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1201,12 +1219,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRAlarmsClusterResetAllAlarmsParams : NSObject
+@interface MTRActionsClusterStartActionParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull actionID;
+
+@property (nonatomic, copy) NSNumber * _Nullable invokeID;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1221,20 +1243,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRAlarmsClusterGetAlarmResponseParams : NSObject
+@interface MTRActionsClusterStartActionWithDurationParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@property (nonatomic, copy) NSNumber * _Nonnull actionID;
 
-@property (strong, nonatomic) NSNumber * _Nonnull alarmCode;
+@property (nonatomic, copy) NSNumber * _Nullable invokeID;
 
-@property (strong, nonatomic) NSNumber * _Nonnull clusterId;
-
-@property (strong, nonatomic) NSNumber * _Nonnull timeStamp;
+@property (nonatomic, copy) NSNumber * _Nonnull duration;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1249,12 +1269,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRAlarmsClusterGetAlarmParams : NSObject
+@interface MTRActionsClusterStopActionParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull actionID;
+
+@property (nonatomic, copy) NSNumber * _Nullable invokeID;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1269,12 +1293,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRAlarmsClusterResetAlarmLogParams : NSObject
+@interface MTRActionsClusterPauseActionParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull actionID;
+
+@property (nonatomic, copy) NSNumber * _Nullable invokeID;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1289,14 +1317,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterPowerProfileRequestParams : NSObject
+@interface MTRActionsClusterPauseActionWithDurationParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileId;
+@property (nonatomic, copy) NSNumber * _Nonnull actionID;
+
+@property (nonatomic, copy) NSNumber * _Nullable invokeID;
+
+@property (nonatomic, copy) NSNumber * _Nonnull duration;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1311,20 +1343,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterPowerProfileNotificationParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull totalProfileNum;
+@interface MTRActionsClusterResumeActionParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileId;
+@property (nonatomic, copy) NSNumber * _Nonnull actionID;
 
-@property (strong, nonatomic) NSNumber * _Nonnull numOfTransferredPhases;
-
-@property (strong, nonatomic) NSArray * _Nonnull transferredPhases;
+@property (nonatomic, copy) NSNumber * _Nullable invokeID;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1339,12 +1367,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterPowerProfileStateRequestParams : NSObject
+@interface MTRActionsClusterEnableActionParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull actionID;
+
+@property (nonatomic, copy) NSNumber * _Nullable invokeID;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1359,20 +1391,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterPowerProfileResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull totalProfileNum;
+@interface MTRActionsClusterEnableActionWithDurationParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileId;
+@property (nonatomic, copy) NSNumber * _Nonnull actionID;
 
-@property (strong, nonatomic) NSNumber * _Nonnull numOfTransferredPhases;
+@property (nonatomic, copy) NSNumber * _Nullable invokeID;
 
-@property (strong, nonatomic) NSArray * _Nonnull transferredPhases;
+@property (nonatomic, copy) NSNumber * _Nonnull duration;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1387,20 +1417,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterGetPowerProfilePriceResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileId;
+@interface MTRActionsClusterDisableActionParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull currency;
+@property (nonatomic, copy) NSNumber * _Nonnull actionID;
 
-@property (strong, nonatomic) NSNumber * _Nonnull price;
-
-@property (strong, nonatomic) NSNumber * _Nonnull priceTrailingDigit;
+@property (nonatomic, copy) NSNumber * _Nullable invokeID;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1415,16 +1441,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterPowerProfileStateResponseParams : NSObject
+@interface MTRActionsClusterDisableActionWithDurationParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileCount;
+@property (nonatomic, copy) NSNumber * _Nonnull actionID;
 
-@property (strong, nonatomic) NSArray * _Nonnull powerProfileRecords;
+@property (nonatomic, copy) NSNumber * _Nullable invokeID;
+
+@property (nonatomic, copy) NSNumber * _Nonnull duration;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1439,18 +1467,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterGetOverallSchedulePriceResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull currency;
-
-@property (strong, nonatomic) NSNumber * _Nonnull price;
-
-@property (strong, nonatomic) NSNumber * _Nonnull priceTrailingDigit;
+@interface MTRBasicClusterMfgSpecificPingParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1465,14 +1487,28 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterGetPowerProfilePriceParams : NSObject
+@interface MTROtaSoftwareUpdateProviderClusterQueryImageParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileId;
+@property (nonatomic, copy) NSNumber * _Nonnull vendorId;
+
+@property (nonatomic, copy) NSNumber * _Nonnull productId;
+
+@property (nonatomic, copy) NSNumber * _Nonnull softwareVersion;
+
+@property (nonatomic, copy) NSArray * _Nonnull protocolsSupported;
+
+@property (nonatomic, copy) NSNumber * _Nullable hardwareVersion;
+
+@property (nonatomic, copy) NSString * _Nullable location;
+
+@property (nonatomic, copy) NSNumber * _Nullable requestorCanConsent;
+
+@property (nonatomic, copy) NSData * _Nullable metadataForProvider;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1487,18 +1523,28 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterEnergyPhasesScheduleNotificationParams : NSObject
+@interface MTROtaSoftwareUpdateProviderClusterQueryImageResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileId;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
-@property (strong, nonatomic) NSNumber * _Nonnull numOfScheduledPhases;
+@property (nonatomic, copy) NSNumber * _Nullable delayedActionTime;
 
-@property (strong, nonatomic) NSArray * _Nonnull scheduledPhases;
+@property (nonatomic, copy) NSString * _Nullable imageURI;
+
+@property (nonatomic, copy) NSNumber * _Nullable softwareVersion;
+
+@property (nonatomic, copy) NSString * _Nullable softwareVersionString;
+
+@property (nonatomic, copy) NSData * _Nullable updateToken;
+
+@property (nonatomic, copy) NSNumber * _Nullable userConsentNeeded;
+
+@property (nonatomic, copy) NSData * _Nullable metadataForRequestor;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1513,16 +1559,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterPowerProfilesStateNotificationParams : NSObject
+@interface MTROtaSoftwareUpdateProviderClusterApplyUpdateRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileCount;
+@property (nonatomic, copy) NSData * _Nonnull updateToken;
 
-@property (strong, nonatomic) NSArray * _Nonnull powerProfileRecords;
+@property (nonatomic, copy, getter=getNewVersion) NSNumber * _Nonnull newVersion;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1537,18 +1583,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterEnergyPhasesScheduleResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileId;
+@interface MTROtaSoftwareUpdateProviderClusterApplyUpdateResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull numOfScheduledPhases;
+@property (nonatomic, copy) NSNumber * _Nonnull action;
 
-@property (strong, nonatomic) NSArray * _Nonnull scheduledPhases;
+@property (nonatomic, copy) NSNumber * _Nonnull delayedActionTime;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1563,12 +1607,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterGetOverallSchedulePriceParams : NSObject
+@interface MTROtaSoftwareUpdateProviderClusterNotifyUpdateAppliedParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSData * _Nonnull updateToken;
+
+@property (nonatomic, copy) NSNumber * _Nonnull softwareVersion;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1583,14 +1631,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterPowerProfileScheduleConstraintsRequestParams : NSObject
+@interface MTROtaSoftwareUpdateRequestorClusterAnnounceOtaProviderParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull providerNodeId;
+
+@property (nonatomic, copy) NSNumber * _Nonnull vendorId;
+
+@property (nonatomic, copy) NSNumber * _Nonnull announcementReason;
+
+@property (nonatomic, copy) NSData * _Nullable metadataForNode;
 
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileId;
+@property (nonatomic, copy) NSNumber * _Nonnull endpoint;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1605,14 +1661,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterEnergyPhasesScheduleRequestParams : NSObject
+@interface MTRGeneralCommissioningClusterArmFailSafeParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull expiryLengthSeconds;
 
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileId;
+@property (nonatomic, copy) NSNumber * _Nonnull breadcrumb;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1627,14 +1685,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterEnergyPhasesScheduleStateRequestParams : NSObject
+@interface MTRGeneralCommissioningClusterArmFailSafeResponseParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull errorCode;
 
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileId;
+@property (nonatomic, copy) NSString * _Nonnull debugText;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1649,18 +1709,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterEnergyPhasesScheduleStateResponseParams : NSObject
+@interface MTRGeneralCommissioningClusterSetRegulatoryConfigParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileId;
+@property (nonatomic, copy, getter=getNewRegulatoryConfig) NSNumber * _Nonnull newRegulatoryConfig;
 
-@property (strong, nonatomic) NSNumber * _Nonnull numOfScheduledPhases;
+@property (nonatomic, copy) NSString * _Nonnull countryCode;
 
-@property (strong, nonatomic) NSArray * _Nonnull scheduledPhases;
+@property (nonatomic, copy) NSNumber * _Nonnull breadcrumb;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1675,20 +1735,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterGetPowerProfilePriceExtendedResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileId;
-
-@property (strong, nonatomic) NSNumber * _Nonnull currency;
+@interface MTRGeneralCommissioningClusterSetRegulatoryConfigResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull price;
+@property (nonatomic, copy) NSNumber * _Nonnull errorCode;
 
-@property (strong, nonatomic) NSNumber * _Nonnull priceTrailingDigit;
+@property (nonatomic, copy) NSString * _Nonnull debugText;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1703,18 +1759,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterEnergyPhasesScheduleStateNotificationParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileId;
-
-@property (strong, nonatomic) NSNumber * _Nonnull numOfScheduledPhases;
-
-@property (strong, nonatomic) NSArray * _Nonnull scheduledPhases;
+@interface MTRGeneralCommissioningClusterCommissioningCompleteParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1729,18 +1779,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterPowerProfileScheduleConstraintsNotificationParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileId;
+@interface MTRGeneralCommissioningClusterCommissioningCompleteResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull startAfter;
+@property (nonatomic, copy) NSNumber * _Nonnull errorCode;
 
-@property (strong, nonatomic) NSNumber * _Nonnull stopBefore;
+@property (nonatomic, copy) NSString * _Nonnull debugText;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1755,18 +1803,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterPowerProfileScheduleConstraintsResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileId;
+@interface MTRNetworkCommissioningClusterScanNetworksParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull startAfter;
+@property (nonatomic, copy) NSData * _Nullable ssid;
 
-@property (strong, nonatomic) NSNumber * _Nonnull stopBefore;
+@property (nonatomic, copy) NSNumber * _Nullable breadcrumb;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1781,18 +1827,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPowerProfileClusterGetPowerProfilePriceExtendedParams : NSObject
+@interface MTRNetworkCommissioningClusterScanNetworksResponseParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull networkingStatus;
 
-@property (strong, nonatomic) NSNumber * _Nonnull options;
+@property (nonatomic, copy) NSString * _Nullable debugText;
 
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileId;
+@property (nonatomic, copy) NSArray * _Nullable wiFiScanResults;
 
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileStartTime;
+@property (nonatomic, copy) NSArray * _Nullable threadScanResults;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1807,14 +1855,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplianceControlClusterExecutionOfACommandParams : NSObject
+@interface MTRNetworkCommissioningClusterAddOrUpdateWiFiNetworkParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSData * _Nonnull ssid;
 
-@property (strong, nonatomic) NSNumber * _Nonnull commandId;
+@property (nonatomic, copy) NSData * _Nonnull credentials;
+
+@property (nonatomic, copy) NSNumber * _Nullable breadcrumb;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1829,18 +1881,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplianceControlClusterSignalStateResponseParams : NSObject
+@interface MTRNetworkCommissioningClusterAddOrUpdateThreadNetworkParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull applianceStatus;
+@property (nonatomic, copy) NSData * _Nonnull operationalDataset;
 
-@property (strong, nonatomic) NSNumber * _Nonnull remoteEnableFlagsAndDeviceStatus2;
-
-@property (strong, nonatomic) NSNumber * _Nonnull applianceStatus2;
+@property (nonatomic, copy) NSNumber * _Nullable breadcrumb;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1855,12 +1905,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplianceControlClusterSignalStateParams : NSObject
+@interface MTRNetworkCommissioningClusterRemoveNetworkParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSData * _Nonnull networkID;
+
+@property (nonatomic, copy) NSNumber * _Nullable breadcrumb;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1875,18 +1929,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplianceControlClusterSignalStateNotificationParams : NSObject
+@interface MTRNetworkCommissioningClusterNetworkConfigResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull applianceStatus;
+@property (nonatomic, copy) NSNumber * _Nonnull networkingStatus;
 
-@property (strong, nonatomic) NSNumber * _Nonnull remoteEnableFlagsAndDeviceStatus2;
+@property (nonatomic, copy) NSString * _Nullable debugText;
 
-@property (strong, nonatomic) NSNumber * _Nonnull applianceStatus2;
+@property (nonatomic, copy) NSNumber * _Nullable networkIndex;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1901,18 +1955,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplianceControlClusterWriteFunctionsParams : NSObject
+@interface MTRNetworkCommissioningClusterConnectNetworkParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull functionId;
+@property (nonatomic, copy) NSData * _Nonnull networkID;
 
-@property (strong, nonatomic) NSNumber * _Nonnull functionDataType;
-
-@property (strong, nonatomic) NSArray * _Nonnull functionData;
+@property (nonatomic, copy) NSNumber * _Nullable breadcrumb;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1927,12 +1979,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplianceControlClusterOverloadPauseResumeParams : NSObject
+@interface MTRNetworkCommissioningClusterConnectNetworkResponseParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull networkingStatus;
+
+@property (nonatomic, copy) NSString * _Nullable debugText;
+
+@property (nonatomic, copy) NSNumber * _Nullable errorValue;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1947,12 +2005,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplianceControlClusterOverloadPauseParams : NSObject
+@interface MTRNetworkCommissioningClusterReorderNetworkParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSData * _Nonnull networkID;
+
+@property (nonatomic, copy) NSNumber * _Nonnull networkIndex;
+
+@property (nonatomic, copy) NSNumber * _Nullable breadcrumb;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1967,14 +2031,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplianceControlClusterOverloadWarningParams : NSObject
+@interface MTRDiagnosticLogsClusterRetrieveLogsRequestParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull intent;
+
+@property (nonatomic, copy) NSNumber * _Nonnull requestedProtocol;
 
-@property (strong, nonatomic) NSNumber * _Nonnull warningEvent;
+@property (nonatomic, copy) NSData * _Nonnull transferFileDesignator;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -1989,12 +2057,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPollControlClusterCheckInParams : NSObject
+@interface MTRDiagnosticLogsClusterRetrieveLogsResponseParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull status;
+
+@property (nonatomic, copy) NSData * _Nonnull content;
+
+@property (nonatomic, copy) NSNumber * _Nonnull timeStamp;
+
+@property (nonatomic, copy) NSNumber * _Nonnull timeSinceBoot;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2009,16 +2085,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPollControlClusterCheckInResponseParams : NSObject
+@interface MTRGeneralDiagnosticsClusterTestEventTriggerParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull startFastPolling;
+@property (nonatomic, copy) NSData * _Nonnull enableKey;
 
-@property (strong, nonatomic) NSNumber * _Nonnull fastPollTimeout;
+@property (nonatomic, copy) NSNumber * _Nonnull eventTrigger;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2033,12 +2109,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPollControlClusterFastPollStopParams : NSObject
+@interface MTRSoftwareDiagnosticsClusterResetWatermarksParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2053,14 +2129,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPollControlClusterSetLongPollIntervalParams : NSObject
-
-@property (strong, nonatomic, getter=getNewLongPollInterval) NSNumber * _Nonnull newLongPollInterval;
+@interface MTRThreadNetworkDiagnosticsClusterResetCountsParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2075,14 +2149,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRPollControlClusterSetShortPollIntervalParams : NSObject
-
-@property (strong, nonatomic, getter=getNewShortPollInterval) NSNumber * _Nonnull newShortPollInterval;
+@interface MTRWiFiNetworkDiagnosticsClusterResetCountsParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2097,16 +2169,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRBridgedActionsClusterInstantActionParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull actionID;
-
-@property (strong, nonatomic) NSNumber * _Nullable invokeID;
+@interface MTREthernetNetworkDiagnosticsClusterResetCountsParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2121,18 +2189,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRBridgedActionsClusterInstantActionWithTransitionParams : NSObject
+@interface MTRTimeSynchronizationClusterSetUtcTimeParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull actionID;
+@property (nonatomic, copy) NSNumber * _Nonnull utcTime;
 
-@property (strong, nonatomic) NSNumber * _Nullable invokeID;
+@property (nonatomic, copy) NSNumber * _Nonnull granularity;
 
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
+@property (nonatomic, copy) NSNumber * _Nullable timeSource;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2147,16 +2215,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRBridgedActionsClusterStartActionParams : NSObject
+@interface MTRAdministratorCommissioningClusterOpenCommissioningWindowParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull actionID;
+@property (nonatomic, copy) NSNumber * _Nonnull commissioningTimeout;
 
-@property (strong, nonatomic) NSNumber * _Nullable invokeID;
+@property (nonatomic, copy) NSData * _Nonnull pakeVerifier;
+
+@property (nonatomic, copy) NSNumber * _Nonnull discriminator;
+
+@property (nonatomic, copy) NSNumber * _Nonnull iterations;
+
+@property (nonatomic, copy) NSData * _Nonnull salt;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2171,18 +2245,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRBridgedActionsClusterStartActionWithDurationParams : NSObject
+@interface MTRAdministratorCommissioningClusterOpenBasicCommissioningWindowParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull actionID;
-
-@property (strong, nonatomic) NSNumber * _Nullable invokeID;
-
-@property (strong, nonatomic) NSNumber * _Nonnull duration;
+@property (nonatomic, copy) NSNumber * _Nonnull commissioningTimeout;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2197,16 +2267,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRBridgedActionsClusterStopActionParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull actionID;
-
-@property (strong, nonatomic) NSNumber * _Nullable invokeID;
+@interface MTRAdministratorCommissioningClusterRevokeCommissioningParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2221,16 +2287,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRBridgedActionsClusterPauseActionParams : NSObject
+@interface MTROperationalCredentialsClusterAttestationRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull actionID;
-
-@property (strong, nonatomic) NSNumber * _Nullable invokeID;
+@property (nonatomic, copy) NSData * _Nonnull attestationNonce;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2245,18 +2309,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRBridgedActionsClusterPauseActionWithDurationParams : NSObject
+@interface MTROperationalCredentialsClusterAttestationResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull actionID;
+@property (nonatomic, copy) NSData * _Nonnull attestationElements;
 
-@property (strong, nonatomic) NSNumber * _Nullable invokeID;
-
-@property (strong, nonatomic) NSNumber * _Nonnull duration;
+@property (nonatomic, copy) NSData * _Nonnull signature;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2271,16 +2333,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRBridgedActionsClusterResumeActionParams : NSObject
+@interface MTROperationalCredentialsClusterCertificateChainRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull actionID;
-
-@property (strong, nonatomic) NSNumber * _Nullable invokeID;
+@property (nonatomic, copy) NSNumber * _Nonnull certificateType;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2295,16 +2355,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRBridgedActionsClusterEnableActionParams : NSObject
+@interface MTROperationalCredentialsClusterCertificateChainResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull actionID;
-
-@property (strong, nonatomic) NSNumber * _Nullable invokeID;
+@property (nonatomic, copy) NSData * _Nonnull certificate;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2319,18 +2377,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRBridgedActionsClusterEnableActionWithDurationParams : NSObject
+@interface MTROperationalCredentialsClusterCSRRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull actionID;
+@property (nonatomic, copy) NSData * _Nonnull csrNonce;
 
-@property (strong, nonatomic) NSNumber * _Nullable invokeID;
-
-@property (strong, nonatomic) NSNumber * _Nonnull duration;
+@property (nonatomic, copy) NSNumber * _Nullable isForUpdateNOC;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2345,16 +2401,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRBridgedActionsClusterDisableActionParams : NSObject
+@interface MTROperationalCredentialsClusterCSRResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull actionID;
+@property (nonatomic, copy) NSData * _Nonnull nocsrElements;
 
-@property (strong, nonatomic) NSNumber * _Nullable invokeID;
+@property (nonatomic, copy) NSData * _Nonnull attestationSignature;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2369,18 +2425,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRBridgedActionsClusterDisableActionWithDurationParams : NSObject
+@interface MTROperationalCredentialsClusterAddNOCParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSData * _Nonnull nocValue;
 
-@property (strong, nonatomic) NSNumber * _Nonnull actionID;
+@property (nonatomic, copy) NSData * _Nullable icacValue;
 
-@property (strong, nonatomic) NSNumber * _Nullable invokeID;
+@property (nonatomic, copy) NSData * _Nonnull ipkValue;
 
-@property (strong, nonatomic) NSNumber * _Nonnull duration;
+@property (nonatomic, copy) NSNumber * _Nonnull caseAdminSubject;
+
+@property (nonatomic, copy) NSNumber * _Nonnull adminVendorId;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2395,12 +2455,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRBasicClusterMfgSpecificPingParams : NSObject
+@interface MTROperationalCredentialsClusterUpdateNOCParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSData * _Nonnull nocValue;
+
+@property (nonatomic, copy) NSData * _Nullable icacValue;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2415,28 +2479,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTROtaSoftwareUpdateProviderClusterQueryImageParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull vendorId;
-
-@property (strong, nonatomic) NSNumber * _Nonnull productId;
-
-@property (strong, nonatomic) NSNumber * _Nonnull softwareVersion;
-
-@property (strong, nonatomic) NSArray * _Nonnull protocolsSupported;
-
-@property (strong, nonatomic) NSNumber * _Nullable hardwareVersion;
+@interface MTROperationalCredentialsClusterNOCResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSString * _Nullable location;
+@property (nonatomic, copy) NSNumber * _Nonnull statusCode;
 
-@property (strong, nonatomic) NSNumber * _Nullable requestorCanConsent;
+@property (nonatomic, copy) NSNumber * _Nullable fabricIndex;
 
-@property (strong, nonatomic) NSData * _Nullable metadataForProvider;
+@property (nonatomic, copy) NSString * _Nullable debugText;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2451,28 +2505,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTROtaSoftwareUpdateProviderClusterQueryImageResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull status;
-
-@property (strong, nonatomic) NSNumber * _Nullable delayedActionTime;
-
-@property (strong, nonatomic) NSString * _Nullable imageURI;
-
-@property (strong, nonatomic) NSNumber * _Nullable softwareVersion;
-
-@property (strong, nonatomic) NSString * _Nullable softwareVersionString;
-
-@property (strong, nonatomic) NSData * _Nullable updateToken;
-
-@property (strong, nonatomic) NSNumber * _Nullable userConsentNeeded;
+@interface MTROperationalCredentialsClusterUpdateFabricLabelParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSData * _Nullable metadataForRequestor;
+@property (nonatomic, copy) NSString * _Nonnull label;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2487,16 +2527,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTROtaSoftwareUpdateProviderClusterApplyUpdateRequestParams : NSObject
-
-@property (strong, nonatomic) NSData * _Nonnull updateToken;
+@interface MTROperationalCredentialsClusterRemoveFabricParams : NSObject <NSCopying>
 
-@property (strong, nonatomic, getter=getNewVersion) NSNumber * _Nonnull newVersion;
+@property (nonatomic, copy) NSNumber * _Nonnull fabricIndex;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2511,16 +2549,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTROtaSoftwareUpdateProviderClusterApplyUpdateResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull action;
+@interface MTROperationalCredentialsClusterAddTrustedRootCertificateParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull delayedActionTime;
+@property (nonatomic, copy) NSData * _Nonnull rootCertificate;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2535,16 +2571,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTROtaSoftwareUpdateProviderClusterNotifyUpdateAppliedParams : NSObject
-
-@property (strong, nonatomic) NSData * _Nonnull updateToken;
+@interface MTRGroupKeyManagementClusterKeySetWriteParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull softwareVersion;
+@property (nonatomic, copy) MTRGroupKeyManagementClusterGroupKeySetStruct * _Nonnull groupKeySet;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2559,22 +2593,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTROtaSoftwareUpdateRequestorClusterAnnounceOtaProviderParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull providerNodeId;
+@interface MTRGroupKeyManagementClusterKeySetReadParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull vendorId;
-
-@property (strong, nonatomic) NSNumber * _Nonnull announcementReason;
-
-@property (strong, nonatomic) NSData * _Nullable metadataForNode;
-
-@property (strong, nonatomic) NSNumber * _Nonnull endpoint;
+@property (nonatomic, copy) NSNumber * _Nonnull groupKeySetID;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2589,16 +2615,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGeneralCommissioningClusterArmFailSafeParams : NSObject
+@interface MTRGroupKeyManagementClusterKeySetReadResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull expiryLengthSeconds;
-
-@property (strong, nonatomic) NSNumber * _Nonnull breadcrumb;
+@property (nonatomic, copy) MTRGroupKeyManagementClusterGroupKeySetStruct * _Nonnull groupKeySet;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2613,16 +2637,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGeneralCommissioningClusterArmFailSafeResponseParams : NSObject
+@interface MTRGroupKeyManagementClusterKeySetRemoveParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull errorCode;
-
-@property (strong, nonatomic) NSString * _Nonnull debugText;
+@property (nonatomic, copy) NSNumber * _Nonnull groupKeySetID;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2637,18 +2659,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGeneralCommissioningClusterSetRegulatoryConfigParams : NSObject
+@interface MTRGroupKeyManagementClusterKeySetReadAllIndicesParams : NSObject <NSCopying>
 
-@property (strong, nonatomic, getter=getNewRegulatoryConfig) NSNumber * _Nonnull newRegulatoryConfig;
-
-@property (strong, nonatomic) NSString * _Nonnull countryCode;
-
-@property (strong, nonatomic) NSNumber * _Nonnull breadcrumb;
+@property (nonatomic, copy) NSArray * _Nonnull groupKeySetIDs;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2663,16 +2681,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGeneralCommissioningClusterSetRegulatoryConfigResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull errorCode;
+@interface MTRGroupKeyManagementClusterKeySetReadAllIndicesResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSString * _Nonnull debugText;
+@property (nonatomic, copy) NSArray * _Nonnull groupKeySetIDs;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2687,12 +2703,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGeneralCommissioningClusterCommissioningCompleteParams : NSObject
+@interface MTRModeSelectClusterChangeToModeParams : NSObject <NSCopying>
+
+@property (nonatomic, copy, getter=getNewMode) NSNumber * _Nonnull newMode;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2707,16 +2725,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGeneralCommissioningClusterCommissioningCompleteResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull errorCode;
+@interface MTRDoorLockClusterLockDoorParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSString * _Nonnull debugText;
+@property (nonatomic, copy) NSData * _Nullable pinCode;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2731,16 +2747,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRNetworkCommissioningClusterScanNetworksParams : NSObject
-
-@property (strong, nonatomic) NSData * _Nullable ssid;
+@interface MTRDoorLockClusterUnlockDoorParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nullable breadcrumb;
+@property (nonatomic, copy) NSData * _Nullable pinCode;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2755,20 +2769,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRNetworkCommissioningClusterScanNetworksResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull networkingStatus;
+@interface MTRDoorLockClusterUnlockWithTimeoutParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSString * _Nullable debugText;
+@property (nonatomic, copy) NSNumber * _Nonnull timeout;
 
-@property (strong, nonatomic) NSArray * _Nullable wiFiScanResults;
-
-@property (strong, nonatomic) NSArray * _Nullable threadScanResults;
+@property (nonatomic, copy) NSData * _Nullable pinCode;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2783,18 +2793,26 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRNetworkCommissioningClusterAddOrUpdateWiFiNetworkParams : NSObject
+@interface MTRDoorLockClusterSetWeekDayScheduleParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull weekDayIndex;
+
+@property (nonatomic, copy) NSNumber * _Nonnull userIndex;
 
-@property (strong, nonatomic) NSData * _Nonnull ssid;
+@property (nonatomic, copy) NSNumber * _Nonnull daysMask;
 
-@property (strong, nonatomic) NSData * _Nonnull credentials;
+@property (nonatomic, copy) NSNumber * _Nonnull startHour;
 
-@property (strong, nonatomic) NSNumber * _Nullable breadcrumb;
+@property (nonatomic, copy) NSNumber * _Nonnull startMinute;
+
+@property (nonatomic, copy) NSNumber * _Nonnull endHour;
+
+@property (nonatomic, copy) NSNumber * _Nonnull endMinute;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2809,16 +2827,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRNetworkCommissioningClusterAddOrUpdateThreadNetworkParams : NSObject
+@interface MTRDoorLockClusterGetWeekDayScheduleParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSData * _Nonnull operationalDataset;
+@property (nonatomic, copy) NSNumber * _Nonnull weekDayIndex;
 
-@property (strong, nonatomic) NSNumber * _Nullable breadcrumb;
+@property (nonatomic, copy) NSNumber * _Nonnull userIndex;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2833,16 +2851,28 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRNetworkCommissioningClusterRemoveNetworkParams : NSObject
+@interface MTRDoorLockClusterGetWeekDayScheduleResponseParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull weekDayIndex;
+
+@property (nonatomic, copy) NSNumber * _Nonnull userIndex;
+
+@property (nonatomic, copy) NSNumber * _Nonnull status;
+
+@property (nonatomic, copy) NSNumber * _Nullable daysMask;
 
-@property (strong, nonatomic) NSData * _Nonnull networkID;
+@property (nonatomic, copy) NSNumber * _Nullable startHour;
 
-@property (strong, nonatomic) NSNumber * _Nullable breadcrumb;
+@property (nonatomic, copy) NSNumber * _Nullable startMinute;
+
+@property (nonatomic, copy) NSNumber * _Nullable endHour;
+
+@property (nonatomic, copy) NSNumber * _Nullable endMinute;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2857,18 +2887,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRNetworkCommissioningClusterNetworkConfigResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull networkingStatus;
+@interface MTRDoorLockClusterClearWeekDayScheduleParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSString * _Nullable debugText;
+@property (nonatomic, copy) NSNumber * _Nonnull weekDayIndex;
 
-@property (strong, nonatomic) NSNumber * _Nullable networkIndex;
+@property (nonatomic, copy) NSNumber * _Nonnull userIndex;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2883,16 +2911,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRNetworkCommissioningClusterConnectNetworkParams : NSObject
+@interface MTRDoorLockClusterSetYearDayScheduleParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull yearDayIndex;
 
-@property (strong, nonatomic) NSData * _Nonnull networkID;
+@property (nonatomic, copy) NSNumber * _Nonnull userIndex;
 
-@property (strong, nonatomic) NSNumber * _Nullable breadcrumb;
+@property (nonatomic, copy) NSNumber * _Nonnull localStartTime;
+
+@property (nonatomic, copy) NSNumber * _Nonnull localEndTime;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2907,18 +2939,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRNetworkCommissioningClusterConnectNetworkResponseParams : NSObject
+@interface MTRDoorLockClusterGetYearDayScheduleParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull networkingStatus;
+@property (nonatomic, copy) NSNumber * _Nonnull yearDayIndex;
 
-@property (strong, nonatomic) NSString * _Nullable debugText;
-
-@property (strong, nonatomic) NSNumber * _Nullable errorValue;
+@property (nonatomic, copy) NSNumber * _Nonnull userIndex;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2933,44 +2963,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRNetworkCommissioningClusterReorderNetworkParams : NSObject
-
-@property (strong, nonatomic) NSData * _Nonnull networkID;
-
-@property (strong, nonatomic) NSNumber * _Nonnull networkIndex;
-
-@property (strong, nonatomic) NSNumber * _Nullable breadcrumb;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@interface MTRDoorLockClusterGetYearDayScheduleResponseParams : NSObject <NSCopying>
 
-- (instancetype)init;
+@property (nonatomic, copy) NSNumber * _Nonnull yearDayIndex;
 
-@end
-@interface MTRDiagnosticLogsClusterRetrieveLogsRequestParams : NSObject
+@property (nonatomic, copy) NSNumber * _Nonnull userIndex;
 
-@property (strong, nonatomic) NSNumber * _Nonnull intent;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
-@property (strong, nonatomic) NSNumber * _Nonnull requestedProtocol;
+@property (nonatomic, copy) NSNumber * _Nullable localStartTime;
 
-@property (strong, nonatomic) NSData * _Nonnull transferFileDesignator;
+@property (nonatomic, copy) NSNumber * _Nullable localEndTime;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -2985,20 +2993,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRDiagnosticLogsClusterRetrieveLogsResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull status;
-
-@property (strong, nonatomic) NSData * _Nonnull content;
+@interface MTRDoorLockClusterClearYearDayScheduleParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull timeStamp;
+@property (nonatomic, copy) NSNumber * _Nonnull yearDayIndex;
 
-@property (strong, nonatomic) NSNumber * _Nonnull timeSinceBoot;
+@property (nonatomic, copy) NSNumber * _Nonnull userIndex;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -3013,56 +3017,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGeneralDiagnosticsClusterTestEventTriggerParams : NSObject
-
-@property (strong, nonatomic) NSData * _Nonnull enableKey;
-
-@property (strong, nonatomic) NSNumber * _Nonnull eventTrigger;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@interface MTRDoorLockClusterSetHolidayScheduleParams : NSObject <NSCopying>
 
-- (instancetype)init;
+@property (nonatomic, copy) NSNumber * _Nonnull holidayIndex;
 
-@end
-@interface MTRSoftwareDiagnosticsClusterResetWatermarksParams : NSObject
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy) NSNumber * _Nonnull localStartTime;
 
-- (instancetype)init;
+@property (nonatomic, copy) NSNumber * _Nonnull localEndTime;
 
-@end
-@interface MTRThreadNetworkDiagnosticsClusterResetCountsParams : NSObject
+@property (nonatomic, copy) NSNumber * _Nonnull operatingMode;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -3077,32 +3045,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRWiFiNetworkDiagnosticsClusterResetCountsParams : NSObject
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
+@interface MTRDoorLockClusterGetHolidayScheduleParams : NSObject <NSCopying>
 
-@end
-@interface MTREthernetNetworkDiagnosticsClusterResetCountsParams : NSObject
+@property (nonatomic, copy) NSNumber * _Nonnull holidayIndex;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -3117,22 +3067,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRAdministratorCommissioningClusterOpenCommissioningWindowParams : NSObject
+@interface MTRDoorLockClusterGetHolidayScheduleResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull commissioningTimeout;
+@property (nonatomic, copy) NSNumber * _Nonnull holidayIndex;
 
-@property (strong, nonatomic) NSData * _Nonnull pakeVerifier;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
-@property (strong, nonatomic) NSNumber * _Nonnull discriminator;
+@property (nonatomic, copy) NSNumber * _Nullable localStartTime;
 
-@property (strong, nonatomic) NSNumber * _Nonnull iterations;
+@property (nonatomic, copy) NSNumber * _Nullable localEndTime;
 
-@property (strong, nonatomic) NSData * _Nonnull salt;
+@property (nonatomic, copy) NSNumber * _Nullable operatingMode;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -3147,34 +3097,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRAdministratorCommissioningClusterOpenBasicCommissioningWindowParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull commissioningTimeout;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
+@interface MTRDoorLockClusterClearHolidayScheduleParams : NSObject <NSCopying>
 
-@end
-@interface MTRAdministratorCommissioningClusterRevokeCommissioningParams : NSObject
+@property (nonatomic, copy) NSNumber * _Nonnull holidayIndex;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -3189,60 +3119,26 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTROperationalCredentialsClusterAttestationRequestParams : NSObject
-
-@property (strong, nonatomic) NSData * _Nonnull attestationNonce;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@interface MTRDoorLockClusterSetUserParams : NSObject <NSCopying>
 
-- (instancetype)init;
+@property (nonatomic, copy) NSNumber * _Nonnull operationType;
 
-@end
-@interface MTROperationalCredentialsClusterAttestationResponseParams : NSObject
+@property (nonatomic, copy) NSNumber * _Nonnull userIndex;
 
-@property (strong, nonatomic) NSData * _Nonnull attestationElements;
+@property (nonatomic, copy) NSString * _Nullable userName;
 
-@property (strong, nonatomic) NSData * _Nonnull signature;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy) NSNumber * _Nullable userUniqueId;
 
-- (instancetype)init;
+@property (nonatomic, copy) NSNumber * _Nullable userStatus;
 
-@end
-@interface MTROperationalCredentialsClusterCertificateChainRequestParams : NSObject
+@property (nonatomic, copy) NSNumber * _Nullable userType;
 
-@property (strong, nonatomic) NSNumber * _Nonnull certificateType;
+@property (nonatomic, copy) NSNumber * _Nullable credentialRule;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -3257,14 +3153,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTROperationalCredentialsClusterCertificateChainResponseParams : NSObject
+@interface MTRDoorLockClusterGetUserParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSData * _Nonnull certificate;
+@property (nonatomic, copy) NSNumber * _Nonnull userIndex;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -3279,70 +3175,32 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTROperationalCredentialsClusterCSRRequestParams : NSObject
-
-@property (strong, nonatomic) NSData * _Nonnull csrNonce;
-
-@property (strong, nonatomic) NSNumber * _Nullable isForUpdateNOC;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
+@interface MTRDoorLockClusterGetUserResponseParams : NSObject <NSCopying>
 
-@end
-@interface MTROperationalCredentialsClusterCSRResponseParams : NSObject
+@property (nonatomic, copy) NSNumber * _Nonnull userIndex;
 
-@property (strong, nonatomic) NSData * _Nonnull nocsrElements;
+@property (nonatomic, copy) NSString * _Nullable userName;
 
-@property (strong, nonatomic) NSData * _Nonnull attestationSignature;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy) NSNumber * _Nullable userUniqueId;
 
-- (instancetype)init;
+@property (nonatomic, copy) NSNumber * _Nullable userStatus;
 
-@end
-@interface MTROperationalCredentialsClusterAddNOCParams : NSObject
+@property (nonatomic, copy) NSNumber * _Nullable userType;
 
-@property (strong, nonatomic) NSData * _Nonnull nocValue;
+@property (nonatomic, copy) NSNumber * _Nullable credentialRule;
 
-@property (strong, nonatomic) NSData * _Nullable icacValue;
+@property (nonatomic, copy) NSArray * _Nullable credentials;
 
-@property (strong, nonatomic) NSData * _Nonnull ipkValue;
+@property (nonatomic, copy) NSNumber * _Nullable creatorFabricIndex;
 
-@property (strong, nonatomic) NSNumber * _Nonnull caseAdminSubject;
+@property (nonatomic, copy) NSNumber * _Nullable lastModifiedFabricIndex;
 
-@property (strong, nonatomic) NSNumber * _Nonnull adminVendorId;
+@property (nonatomic, copy) NSNumber * _Nullable nextUserIndex;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -3357,16 +3215,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTROperationalCredentialsClusterUpdateNOCParams : NSObject
-
-@property (strong, nonatomic) NSData * _Nonnull nocValue;
+@interface MTRDoorLockClusterClearUserParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSData * _Nullable icacValue;
+@property (nonatomic, copy) NSNumber * _Nonnull userIndex;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -3381,40 +3237,24 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTROperationalCredentialsClusterNOCResponseParams : NSObject
+@interface MTRDoorLockClusterSetCredentialParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull statusCode;
+@property (nonatomic, copy) NSNumber * _Nonnull operationType;
 
-@property (strong, nonatomic) NSNumber * _Nullable fabricIndex;
+@property (nonatomic, copy) MTRDoorLockClusterDlCredential * _Nonnull credential;
 
-@property (strong, nonatomic) NSString * _Nullable debugText;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy) NSData * _Nonnull credentialData;
 
-- (instancetype)init;
+@property (nonatomic, copy) NSNumber * _Nullable userIndex;
 
-@end
-@interface MTROperationalCredentialsClusterUpdateFabricLabelParams : NSObject
+@property (nonatomic, copy) NSNumber * _Nullable userStatus;
 
-@property (strong, nonatomic) NSString * _Nonnull label;
+@property (nonatomic, copy) NSNumber * _Nullable userType;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -3429,36 +3269,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTROperationalCredentialsClusterRemoveFabricParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull fabricIndex;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@interface MTRDoorLockClusterSetCredentialResponseParams : NSObject <NSCopying>
 
-- (instancetype)init;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
-@end
-@interface MTROperationalCredentialsClusterAddTrustedRootCertificateParams : NSObject
+@property (nonatomic, copy) NSNumber * _Nullable userIndex;
 
-@property (strong, nonatomic) NSData * _Nonnull rootCertificate;
+@property (nonatomic, copy) NSNumber * _Nullable nextCredentialIndex;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -3473,14 +3295,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGroupKeyManagementClusterKeySetWriteParams : NSObject
+@interface MTRDoorLockClusterGetCredentialStatusParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) MTRGroupKeyManagementClusterGroupKeySetStruct * _Nonnull groupKeySet;
+@property (nonatomic, copy) MTRDoorLockClusterDlCredential * _Nonnull credential;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -3495,58 +3317,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGroupKeyManagementClusterKeySetReadParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull groupKeySetID;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
+@interface MTRDoorLockClusterGetCredentialStatusResponseParams : NSObject <NSCopying>
 
-@end
-@interface MTRGroupKeyManagementClusterKeySetReadResponseParams : NSObject
+@property (nonatomic, copy) NSNumber * _Nonnull credentialExists;
 
-@property (strong, nonatomic) MTRGroupKeyManagementClusterGroupKeySetStruct * _Nonnull groupKeySet;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy) NSNumber * _Nullable userIndex;
 
-- (instancetype)init;
+@property (nonatomic, copy) NSNumber * _Nullable creatorFabricIndex;
 
-@end
-@interface MTRGroupKeyManagementClusterKeySetRemoveParams : NSObject
+@property (nonatomic, copy) NSNumber * _Nullable lastModifiedFabricIndex;
 
-@property (strong, nonatomic) NSNumber * _Nonnull groupKeySetID;
+@property (nonatomic, copy) NSNumber * _Nullable nextCredentialIndex;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -3561,14 +3347,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGroupKeyManagementClusterKeySetReadAllIndicesParams : NSObject
+@interface MTRDoorLockClusterClearCredentialParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSArray * _Nonnull groupKeySetIDs;
+@property (nonatomic, copy) MTRDoorLockClusterDlCredential * _Nullable credential;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -3583,14 +3369,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRGroupKeyManagementClusterKeySetReadAllIndicesResponseParams : NSObject
-
-@property (strong, nonatomic) NSArray * _Nonnull groupKeySetIDs;
+@interface MTRWindowCoveringClusterUpOrOpenParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -3605,14 +3389,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRModeSelectClusterChangeToModeParams : NSObject
-
-@property (strong, nonatomic, getter=getNewMode) NSNumber * _Nonnull newMode;
+@interface MTRWindowCoveringClusterDownOrCloseParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -3627,14 +3409,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRDoorLockClusterLockDoorParams : NSObject
-
-@property (strong, nonatomic) NSData * _Nullable pinCode;
+@interface MTRWindowCoveringClusterStopMotionParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -3649,14 +3429,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRDoorLockClusterUnlockDoorParams : NSObject
+@interface MTRWindowCoveringClusterGoToLiftValueParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSData * _Nullable pinCode;
+@property (nonatomic, copy) NSNumber * _Nonnull liftValue;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -3669,1142 +3449,16 @@
  * desired security properties but large enough that it will allow a round-trip
  * from the sever to the client (for the status response and actual invoke
  * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterUnlockWithTimeoutParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull timeout;
-
-@property (strong, nonatomic) NSData * _Nullable pinCode;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterSetWeekDayScheduleParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull weekDayIndex;
-
-@property (strong, nonatomic) NSNumber * _Nonnull userIndex;
-
-@property (strong, nonatomic) NSNumber * _Nonnull daysMask;
-
-@property (strong, nonatomic) NSNumber * _Nonnull startHour;
-
-@property (strong, nonatomic) NSNumber * _Nonnull startMinute;
-
-@property (strong, nonatomic) NSNumber * _Nonnull endHour;
-
-@property (strong, nonatomic) NSNumber * _Nonnull endMinute;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterGetWeekDayScheduleParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull weekDayIndex;
-
-@property (strong, nonatomic) NSNumber * _Nonnull userIndex;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterGetWeekDayScheduleResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull weekDayIndex;
-
-@property (strong, nonatomic) NSNumber * _Nonnull userIndex;
-
-@property (strong, nonatomic) NSNumber * _Nonnull status;
-
-@property (strong, nonatomic) NSNumber * _Nullable daysMask;
-
-@property (strong, nonatomic) NSNumber * _Nullable startHour;
-
-@property (strong, nonatomic) NSNumber * _Nullable startMinute;
-
-@property (strong, nonatomic) NSNumber * _Nullable endHour;
-
-@property (strong, nonatomic) NSNumber * _Nullable endMinute;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterClearWeekDayScheduleParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull weekDayIndex;
-
-@property (strong, nonatomic) NSNumber * _Nonnull userIndex;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterSetYearDayScheduleParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull yearDayIndex;
-
-@property (strong, nonatomic) NSNumber * _Nonnull userIndex;
-
-@property (strong, nonatomic) NSNumber * _Nonnull localStartTime;
-
-@property (strong, nonatomic) NSNumber * _Nonnull localEndTime;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterGetYearDayScheduleParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull yearDayIndex;
-
-@property (strong, nonatomic) NSNumber * _Nonnull userIndex;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterGetYearDayScheduleResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull yearDayIndex;
-
-@property (strong, nonatomic) NSNumber * _Nonnull userIndex;
-
-@property (strong, nonatomic) NSNumber * _Nonnull status;
-
-@property (strong, nonatomic) NSNumber * _Nullable localStartTime;
-
-@property (strong, nonatomic) NSNumber * _Nullable localEndTime;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterClearYearDayScheduleParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull yearDayIndex;
-
-@property (strong, nonatomic) NSNumber * _Nonnull userIndex;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterSetHolidayScheduleParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull holidayIndex;
-
-@property (strong, nonatomic) NSNumber * _Nonnull localStartTime;
-
-@property (strong, nonatomic) NSNumber * _Nonnull localEndTime;
-
-@property (strong, nonatomic) NSNumber * _Nonnull operatingMode;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterGetHolidayScheduleParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull holidayIndex;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterGetHolidayScheduleResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull holidayIndex;
-
-@property (strong, nonatomic) NSNumber * _Nonnull status;
-
-@property (strong, nonatomic) NSNumber * _Nullable localStartTime;
-
-@property (strong, nonatomic) NSNumber * _Nullable localEndTime;
-
-@property (strong, nonatomic) NSNumber * _Nullable operatingMode;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterClearHolidayScheduleParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull holidayIndex;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterSetUserParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull operationType;
-
-@property (strong, nonatomic) NSNumber * _Nonnull userIndex;
-
-@property (strong, nonatomic) NSString * _Nullable userName;
-
-@property (strong, nonatomic) NSNumber * _Nullable userUniqueId;
-
-@property (strong, nonatomic) NSNumber * _Nullable userStatus;
-
-@property (strong, nonatomic) NSNumber * _Nullable userType;
-
-@property (strong, nonatomic) NSNumber * _Nullable credentialRule;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterGetUserParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull userIndex;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterGetUserResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull userIndex;
-
-@property (strong, nonatomic) NSString * _Nullable userName;
-
-@property (strong, nonatomic) NSNumber * _Nullable userUniqueId;
-
-@property (strong, nonatomic) NSNumber * _Nullable userStatus;
-
-@property (strong, nonatomic) NSNumber * _Nullable userType;
-
-@property (strong, nonatomic) NSNumber * _Nullable credentialRule;
-
-@property (strong, nonatomic) NSArray * _Nullable credentials;
-
-@property (strong, nonatomic) NSNumber * _Nullable creatorFabricIndex;
-
-@property (strong, nonatomic) NSNumber * _Nullable lastModifiedFabricIndex;
-
-@property (strong, nonatomic) NSNumber * _Nullable nextUserIndex;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterClearUserParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull userIndex;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterSetCredentialParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull operationType;
-
-@property (strong, nonatomic) MTRDoorLockClusterDlCredential * _Nonnull credential;
-
-@property (strong, nonatomic) NSData * _Nonnull credentialData;
-
-@property (strong, nonatomic) NSNumber * _Nullable userIndex;
-
-@property (strong, nonatomic) NSNumber * _Nullable userStatus;
-
-@property (strong, nonatomic) NSNumber * _Nullable userType;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterSetCredentialResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull status;
-
-@property (strong, nonatomic) NSNumber * _Nullable userIndex;
-
-@property (strong, nonatomic) NSNumber * _Nullable nextCredentialIndex;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterGetCredentialStatusParams : NSObject
-
-@property (strong, nonatomic) MTRDoorLockClusterDlCredential * _Nonnull credential;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterGetCredentialStatusResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull credentialExists;
-
-@property (strong, nonatomic) NSNumber * _Nullable userIndex;
-
-@property (strong, nonatomic) NSNumber * _Nullable creatorFabricIndex;
-
-@property (strong, nonatomic) NSNumber * _Nullable lastModifiedFabricIndex;
-
-@property (strong, nonatomic) NSNumber * _Nullable nextCredentialIndex;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRDoorLockClusterClearCredentialParams : NSObject
-
-@property (strong, nonatomic) MTRDoorLockClusterDlCredential * _Nullable credential;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRWindowCoveringClusterUpOrOpenParams : NSObject
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRWindowCoveringClusterDownOrCloseParams : NSObject
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRWindowCoveringClusterStopMotionParams : NSObject
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRWindowCoveringClusterGoToLiftValueParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull liftValue;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRWindowCoveringClusterGoToLiftPercentageParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull liftPercent100thsValue;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRWindowCoveringClusterGoToTiltValueParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull tiltValue;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRWindowCoveringClusterGoToTiltPercentageParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull tiltPercent100thsValue;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRBarrierControlClusterBarrierControlGoToPercentParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull percentOpen;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRBarrierControlClusterBarrierControlStopParams : NSObject
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRThermostatClusterSetpointRaiseLowerParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull mode;
-
-@property (strong, nonatomic) NSNumber * _Nonnull amount;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRThermostatClusterGetWeeklyScheduleResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull numberOfTransitionsForSequence;
-
-@property (strong, nonatomic) NSNumber * _Nonnull dayOfWeekForSequence;
-
-@property (strong, nonatomic) NSNumber * _Nonnull modeForSequence;
-
-@property (strong, nonatomic) NSArray * _Nonnull transitions;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRThermostatClusterSetWeeklyScheduleParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull numberOfTransitionsForSequence;
-
-@property (strong, nonatomic) NSNumber * _Nonnull dayOfWeekForSequence;
-
-@property (strong, nonatomic) NSNumber * _Nonnull modeForSequence;
-
-@property (strong, nonatomic) NSArray * _Nonnull transitions;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRThermostatClusterGetWeeklyScheduleParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull daysToReturn;
-
-@property (strong, nonatomic) NSNumber * _Nonnull modeToReturn;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRThermostatClusterClearWeeklyScheduleParams : NSObject
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRColorControlClusterMoveToHueParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull hue;
-
-@property (strong, nonatomic) NSNumber * _Nonnull direction;
-
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRColorControlClusterMoveHueParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull moveMode;
-
-@property (strong, nonatomic) NSNumber * _Nonnull rate;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRColorControlClusterStepHueParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull stepMode;
-
-@property (strong, nonatomic) NSNumber * _Nonnull stepSize;
-
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRColorControlClusterMoveToSaturationParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull saturation;
-
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRColorControlClusterMoveSaturationParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull moveMode;
-
-@property (strong, nonatomic) NSNumber * _Nonnull rate;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRColorControlClusterStepSaturationParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull stepMode;
-
-@property (strong, nonatomic) NSNumber * _Nonnull stepSize;
-
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRColorControlClusterMoveToHueAndSaturationParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull hue;
-
-@property (strong, nonatomic) NSNumber * _Nonnull saturation;
-
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
-/**
- * Controls whether the command is a timed command (using Timed Invoke).
- *
- * If nil (the default value), a regular invoke is done for commands that do
- * not require a timed invoke and a timed invoke with some default timed request
- * timeout is done for commands that require a timed invoke.
- *
- * If not nil, a timed invoke is done, with the provided value used as the timed
- * request timeout.  The value should be chosen small enough to provide the
- * desired security properties but large enough that it will allow a round-trip
- * from the sever to the client (for the status response and actual invoke
- * request) within the timeout window.
- *
- */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
-
-- (instancetype)init;
-
-@end
-@interface MTRColorControlClusterMoveToColorParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull colorX;
-
-@property (strong, nonatomic) NSNumber * _Nonnull colorY;
-
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
+ *
+ */
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
+@interface MTRWindowCoveringClusterGoToLiftPercentageParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
+@property (nonatomic, copy) NSNumber * _Nonnull liftPercent100thsValue;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -4819,20 +3473,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRColorControlClusterMoveColorParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull rateX;
-
-@property (strong, nonatomic) NSNumber * _Nonnull rateY;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
+@interface MTRWindowCoveringClusterGoToTiltValueParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
+@property (nonatomic, copy) NSNumber * _Nonnull tiltValue;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -4847,22 +3495,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRColorControlClusterStepColorParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull stepX;
-
-@property (strong, nonatomic) NSNumber * _Nonnull stepY;
-
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
+@interface MTRWindowCoveringClusterGoToTiltPercentageParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
+@property (nonatomic, copy) NSNumber * _Nonnull tiltPercent100thsValue;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -4877,20 +3517,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRColorControlClusterMoveToColorTemperatureParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull colorTemperature;
-
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
+@interface MTRBarrierControlClusterBarrierControlGoToPercentParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
+@property (nonatomic, copy) NSNumber * _Nonnull percentOpen;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -4905,22 +3539,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRColorControlClusterEnhancedMoveToHueParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull enhancedHue;
-
-@property (strong, nonatomic) NSNumber * _Nonnull direction;
-
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
+@interface MTRBarrierControlClusterBarrierControlStopParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -4935,20 +3559,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRColorControlClusterEnhancedMoveHueParams : NSObject
+@interface MTRThermostatClusterSetpointRaiseLowerParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull moveMode;
+@property (nonatomic, copy) NSNumber * _Nonnull mode;
 
-@property (strong, nonatomic) NSNumber * _Nonnull rate;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
+@property (nonatomic, copy) NSNumber * _Nonnull amount;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -4963,22 +3583,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRColorControlClusterEnhancedStepHueParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull stepMode;
+@interface MTRThermostatClusterGetWeeklyScheduleResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull stepSize;
+@property (nonatomic, copy) NSNumber * _Nonnull numberOfTransitionsForSequence;
 
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
+@property (nonatomic, copy) NSNumber * _Nonnull dayOfWeekForSequence;
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
+@property (nonatomic, copy) NSNumber * _Nonnull modeForSequence;
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
+@property (nonatomic, copy) NSArray * _Nonnull transitions;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -4993,22 +3611,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRColorControlClusterEnhancedMoveToHueAndSaturationParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull enhancedHue;
+@interface MTRThermostatClusterSetWeeklyScheduleParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull saturation;
+@property (nonatomic, copy) NSNumber * _Nonnull numberOfTransitionsForSequence;
 
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
+@property (nonatomic, copy) NSNumber * _Nonnull dayOfWeekForSequence;
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
+@property (nonatomic, copy) NSNumber * _Nonnull modeForSequence;
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
+@property (nonatomic, copy) NSArray * _Nonnull transitions;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5023,26 +3639,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRColorControlClusterColorLoopSetParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull updateFlags;
+@interface MTRThermostatClusterGetWeeklyScheduleParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull action;
+@property (nonatomic, copy) NSNumber * _Nonnull daysToReturn;
 
-@property (strong, nonatomic) NSNumber * _Nonnull direction;
-
-@property (strong, nonatomic) NSNumber * _Nonnull time;
-
-@property (strong, nonatomic) NSNumber * _Nonnull startHue;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
+@property (nonatomic, copy) NSNumber * _Nonnull modeToReturn;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5057,16 +3663,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRColorControlClusterStopMoveStepParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
+@interface MTRThermostatClusterClearWeeklyScheduleParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5081,24 +3683,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRColorControlClusterMoveColorTemperatureParams : NSObject
+@interface MTRColorControlClusterMoveToHueParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull moveMode;
+@property (nonatomic, copy) NSNumber * _Nonnull hue;
 
-@property (strong, nonatomic) NSNumber * _Nonnull rate;
+@property (nonatomic, copy) NSNumber * _Nonnull direction;
 
-@property (strong, nonatomic) NSNumber * _Nonnull colorTemperatureMinimumMireds;
+@property (nonatomic, copy) NSNumber * _Nonnull transitionTime;
 
-@property (strong, nonatomic) NSNumber * _Nonnull colorTemperatureMaximumMireds;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5113,26 +3713,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRColorControlClusterStepColorTemperatureParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull stepMode;
-
-@property (strong, nonatomic) NSNumber * _Nonnull stepSize;
+@interface MTRColorControlClusterMoveHueParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
+@property (nonatomic, copy) NSNumber * _Nonnull moveMode;
 
-@property (strong, nonatomic) NSNumber * _Nonnull colorTemperatureMinimumMireds;
+@property (nonatomic, copy) NSNumber * _Nonnull rate;
 
-@property (strong, nonatomic) NSNumber * _Nonnull colorTemperatureMaximumMireds;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionsMask;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionsOverride;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5147,14 +3741,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRChannelClusterChangeChannelParams : NSObject
+@interface MTRColorControlClusterStepHueParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull stepMode;
+
+@property (nonatomic, copy) NSNumber * _Nonnull stepSize;
 
-@property (strong, nonatomic) NSString * _Nonnull match;
+@property (nonatomic, copy) NSNumber * _Nonnull transitionTime;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5169,16 +3771,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRChannelClusterChangeChannelResponseParams : NSObject
+@interface MTRColorControlClusterMoveToSaturationParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull saturation;
 
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@property (nonatomic, copy) NSNumber * _Nonnull transitionTime;
 
-@property (strong, nonatomic) NSString * _Nullable data;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5193,16 +3799,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRChannelClusterChangeChannelByNumberParams : NSObject
+@interface MTRColorControlClusterMoveSaturationParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull moveMode;
+
+@property (nonatomic, copy) NSNumber * _Nonnull rate;
 
-@property (strong, nonatomic) NSNumber * _Nonnull majorNumber;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
 
-@property (strong, nonatomic) NSNumber * _Nonnull minorNumber;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5217,14 +3827,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRChannelClusterSkipChannelParams : NSObject
+@interface MTRColorControlClusterStepSaturationParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull stepMode;
+
+@property (nonatomic, copy) NSNumber * _Nonnull stepSize;
+
+@property (nonatomic, copy) NSNumber * _Nonnull transitionTime;
 
-@property (strong, nonatomic, getter=getCount) NSNumber * _Nonnull count;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5239,16 +3857,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTargetNavigatorClusterNavigateTargetParams : NSObject
+@interface MTRColorControlClusterMoveToHueAndSaturationParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull hue;
+
+@property (nonatomic, copy) NSNumber * _Nonnull saturation;
 
-@property (strong, nonatomic) NSNumber * _Nonnull target;
+@property (nonatomic, copy) NSNumber * _Nonnull transitionTime;
 
-@property (strong, nonatomic) NSString * _Nullable data;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5263,16 +3887,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTargetNavigatorClusterNavigateTargetResponseParams : NSObject
+@interface MTRColorControlClusterMoveToColorParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull colorX;
+
+@property (nonatomic, copy) NSNumber * _Nonnull colorY;
 
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@property (nonatomic, copy) NSNumber * _Nonnull transitionTime;
 
-@property (strong, nonatomic) NSString * _Nullable data;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5287,12 +3917,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMediaPlaybackClusterPlayParams : NSObject
+@interface MTRColorControlClusterMoveColorParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull rateX;
+
+@property (nonatomic, copy) NSNumber * _Nonnull rateY;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5307,12 +3945,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMediaPlaybackClusterPauseParams : NSObject
+@interface MTRColorControlClusterStepColorParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull stepX;
+
+@property (nonatomic, copy) NSNumber * _Nonnull stepY;
+
+@property (nonatomic, copy) NSNumber * _Nonnull transitionTime;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5327,12 +3975,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMediaPlaybackClusterStopPlaybackParams : NSObject
+@interface MTRColorControlClusterMoveToColorTemperatureParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull colorTemperature;
+
+@property (nonatomic, copy) NSNumber * _Nonnull transitionTime;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5347,12 +4003,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMediaPlaybackClusterStartOverParams : NSObject
+@interface MTRColorControlClusterEnhancedMoveToHueParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull enhancedHue;
+
+@property (nonatomic, copy) NSNumber * _Nonnull direction;
+
+@property (nonatomic, copy) NSNumber * _Nonnull transitionTime;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5367,12 +4033,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMediaPlaybackClusterPreviousParams : NSObject
+@interface MTRColorControlClusterEnhancedMoveHueParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull moveMode;
+
+@property (nonatomic, copy) NSNumber * _Nonnull rate;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5387,12 +4061,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMediaPlaybackClusterNextParams : NSObject
+@interface MTRColorControlClusterEnhancedStepHueParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull stepMode;
+
+@property (nonatomic, copy) NSNumber * _Nonnull stepSize;
+
+@property (nonatomic, copy) NSNumber * _Nonnull transitionTime;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5407,12 +4091,22 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMediaPlaybackClusterRewindParams : NSObject
+@interface MTRColorControlClusterEnhancedMoveToHueAndSaturationParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull enhancedHue;
+
+@property (nonatomic, copy) NSNumber * _Nonnull saturation;
+
+@property (nonatomic, copy) NSNumber * _Nonnull transitionTime;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5427,12 +4121,26 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMediaPlaybackClusterFastForwardParams : NSObject
+@interface MTRColorControlClusterColorLoopSetParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull updateFlags;
+
+@property (nonatomic, copy) NSNumber * _Nonnull action;
+
+@property (nonatomic, copy) NSNumber * _Nonnull direction;
+
+@property (nonatomic, copy) NSNumber * _Nonnull time;
+
+@property (nonatomic, copy) NSNumber * _Nonnull startHue;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5447,14 +4155,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMediaPlaybackClusterSkipForwardParams : NSObject
+@interface MTRColorControlClusterStopMoveStepParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
 
-@property (strong, nonatomic) NSNumber * _Nonnull deltaPositionMilliseconds;
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5469,14 +4179,24 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMediaPlaybackClusterSkipBackwardParams : NSObject
+@interface MTRColorControlClusterMoveColorTemperatureParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull moveMode;
 
-@property (strong, nonatomic) NSNumber * _Nonnull deltaPositionMilliseconds;
+@property (nonatomic, copy) NSNumber * _Nonnull rate;
+
+@property (nonatomic, copy) NSNumber * _Nonnull colorTemperatureMinimumMireds;
+
+@property (nonatomic, copy) NSNumber * _Nonnull colorTemperatureMaximumMireds;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5491,16 +4211,26 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMediaPlaybackClusterPlaybackResponseParams : NSObject
+@interface MTRColorControlClusterStepColorTemperatureParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull stepMode;
+
+@property (nonatomic, copy) NSNumber * _Nonnull stepSize;
+
+@property (nonatomic, copy) NSNumber * _Nonnull transitionTime;
 
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@property (nonatomic, copy) NSNumber * _Nonnull colorTemperatureMinimumMireds;
 
-@property (strong, nonatomic) NSString * _Nullable data;
+@property (nonatomic, copy) NSNumber * _Nonnull colorTemperatureMaximumMireds;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsMask;
+
+@property (nonatomic, copy) NSNumber * _Nonnull optionsOverride;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5515,14 +4245,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMediaPlaybackClusterSeekParams : NSObject
+@interface MTRChannelClusterChangeChannelParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull position;
+@property (nonatomic, copy) NSString * _Nonnull match;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5537,14 +4267,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMediaInputClusterSelectInputParams : NSObject
+@interface MTRChannelClusterChangeChannelResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull index;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
+
+@property (nonatomic, copy) NSString * _Nullable data;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5559,12 +4291,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMediaInputClusterShowInputStatusParams : NSObject
+@interface MTRChannelClusterChangeChannelByNumberParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull majorNumber;
+
+@property (nonatomic, copy) NSNumber * _Nonnull minorNumber;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5579,12 +4315,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMediaInputClusterHideInputStatusParams : NSObject
+@interface MTRChannelClusterSkipChannelParams : NSObject <NSCopying>
+
+@property (nonatomic, copy, getter=getCount) NSNumber * _Nonnull count;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5599,16 +4337,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMediaInputClusterRenameInputParams : NSObject
+@interface MTRTargetNavigatorClusterNavigateTargetParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull index;
+@property (nonatomic, copy) NSNumber * _Nonnull target;
 
-@property (strong, nonatomic) NSString * _Nonnull name;
+@property (nonatomic, copy) NSString * _Nullable data;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5623,12 +4361,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRLowPowerClusterSleepParams : NSObject
+@interface MTRTargetNavigatorClusterNavigateTargetResponseParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull status;
+
+@property (nonatomic, copy) NSString * _Nullable data;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5643,14 +4385,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRKeypadInputClusterSendKeyParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull keyCode;
+@interface MTRMediaPlaybackClusterPlayParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5665,14 +4405,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRKeypadInputClusterSendKeyResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@interface MTRMediaPlaybackClusterPauseParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5687,18 +4425,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRContentLauncherClusterLaunchContentParams : NSObject
-
-@property (strong, nonatomic) MTRContentLauncherClusterContentSearch * _Nonnull search;
-
-@property (strong, nonatomic) NSNumber * _Nonnull autoPlay;
-
-@property (strong, nonatomic) NSString * _Nullable data;
+@interface MTRMediaPlaybackClusterStopPlaybackParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5713,18 +4445,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRContentLauncherClusterLaunchURLParams : NSObject
-
-@property (strong, nonatomic) NSString * _Nonnull contentURL;
-
-@property (strong, nonatomic) NSString * _Nullable displayString;
-
-@property (strong, nonatomic) MTRContentLauncherClusterBrandingInformation * _Nullable brandingInformation;
+@interface MTRMediaPlaybackClusterStartOverParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5739,16 +4465,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRContentLauncherClusterLaunchResponseParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull status;
-
-@property (strong, nonatomic) NSString * _Nullable data;
+@interface MTRMediaPlaybackClusterPreviousParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5763,14 +4485,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRAudioOutputClusterSelectOutputParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull index;
+@interface MTRMediaPlaybackClusterNextParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5785,16 +4505,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRAudioOutputClusterRenameOutputParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull index;
-
-@property (strong, nonatomic) NSString * _Nonnull name;
+@interface MTRMediaPlaybackClusterRewindParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5809,16 +4525,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplicationLauncherClusterLaunchAppParams : NSObject
-
-@property (strong, nonatomic) MTRApplicationLauncherClusterApplication * _Nonnull application;
-
-@property (strong, nonatomic) NSData * _Nullable data;
+@interface MTRMediaPlaybackClusterFastForwardParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5833,14 +4545,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplicationLauncherClusterStopAppParams : NSObject
+@interface MTRMediaPlaybackClusterSkipForwardParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) MTRApplicationLauncherClusterApplication * _Nonnull application;
+@property (nonatomic, copy) NSNumber * _Nonnull deltaPositionMilliseconds;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5855,14 +4567,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplicationLauncherClusterHideAppParams : NSObject
+@interface MTRMediaPlaybackClusterSkipBackwardParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) MTRApplicationLauncherClusterApplication * _Nonnull application;
+@property (nonatomic, copy) NSNumber * _Nonnull deltaPositionMilliseconds;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5877,16 +4589,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplicationLauncherClusterLauncherResponseParams : NSObject
+@interface MTRMediaPlaybackClusterPlaybackResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
-@property (strong, nonatomic) NSData * _Nonnull data;
+@property (nonatomic, copy) NSString * _Nullable data;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5901,14 +4613,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRAccountLoginClusterGetSetupPINParams : NSObject
+@interface MTRMediaPlaybackClusterSeekParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSString * _Nonnull tempAccountIdentifier;
+@property (nonatomic, copy) NSNumber * _Nonnull position;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5923,14 +4635,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRAccountLoginClusterGetSetupPINResponseParams : NSObject
+@interface MTRMediaInputClusterSelectInputParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSString * _Nonnull setupPIN;
+@property (nonatomic, copy) NSNumber * _Nonnull index;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5945,16 +4657,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRAccountLoginClusterLoginParams : NSObject
-
-@property (strong, nonatomic) NSString * _Nonnull tempAccountIdentifier;
-
-@property (strong, nonatomic) NSString * _Nonnull setupPIN;
+@interface MTRMediaInputClusterShowInputStatusParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5969,12 +4677,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRAccountLoginClusterLogoutParams : NSObject
+@interface MTRMediaInputClusterHideInputStatusParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -5989,24 +4697,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMessagingClusterDisplayMessageParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull messageId;
+@interface MTRMediaInputClusterRenameInputParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull messageControl;
+@property (nonatomic, copy) NSNumber * _Nonnull index;
 
-@property (strong, nonatomic) NSNumber * _Nonnull startTime;
-
-@property (strong, nonatomic) NSNumber * _Nonnull durationInMinutes;
-
-@property (strong, nonatomic) NSString * _Nonnull message;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionalExtendedMessageControl;
+@property (nonatomic, copy) NSString * _Nonnull name;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6021,12 +4721,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMessagingClusterGetLastMessageParams : NSObject
+@interface MTRLowPowerClusterSleepParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6041,16 +4741,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMessagingClusterCancelMessageParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull messageId;
+@interface MTRKeypadInputClusterSendKeyParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull messageControl;
+@property (nonatomic, copy) NSNumber * _Nonnull keyCode;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6065,20 +4763,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMessagingClusterMessageConfirmationParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull messageId;
+@interface MTRKeypadInputClusterSendKeyResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull confirmationTime;
-
-@property (strong, nonatomic) NSNumber * _Nonnull messageConfirmationControl;
-
-@property (strong, nonatomic) NSData * _Nonnull messageResponse;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6093,24 +4785,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMessagingClusterDisplayProtectedMessageParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull messageId;
+@interface MTRContentLauncherClusterLaunchContentParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull messageControl;
+@property (nonatomic, copy) MTRContentLauncherClusterContentSearch * _Nonnull search;
 
-@property (strong, nonatomic) NSNumber * _Nonnull startTime;
+@property (nonatomic, copy) NSNumber * _Nonnull autoPlay;
 
-@property (strong, nonatomic) NSNumber * _Nonnull durationInMinutes;
-
-@property (strong, nonatomic) NSString * _Nonnull message;
-
-@property (strong, nonatomic) NSNumber * _Nonnull optionalExtendedMessageControl;
+@property (nonatomic, copy) NSString * _Nullable data;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6125,14 +4811,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMessagingClusterGetMessageCancellationParams : NSObject
+@interface MTRContentLauncherClusterLaunchURLParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSString * _Nonnull contentURL;
 
-@property (strong, nonatomic) NSNumber * _Nonnull earliestImplementationTime;
+@property (nonatomic, copy) NSString * _Nullable displayString;
+
+@property (nonatomic, copy) MTRContentLauncherClusterBrandingInformation * _Nullable brandingInformation;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6147,14 +4837,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRMessagingClusterCancelAllMessagesParams : NSObject
+@interface MTRContentLauncherClusterLaunchResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull implementationDateTime;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
+
+@property (nonatomic, copy) NSString * _Nullable data;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6169,12 +4861,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplianceEventsAndAlertClusterGetAlertsParams : NSObject
+@interface MTRAudioOutputClusterSelectOutputParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSNumber * _Nonnull index;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6189,16 +4883,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplianceEventsAndAlertClusterGetAlertsResponseParams : NSObject
+@interface MTRAudioOutputClusterRenameOutputParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull alertsCount;
+@property (nonatomic, copy) NSNumber * _Nonnull index;
 
-@property (strong, nonatomic) NSArray * _Nonnull alertStructures;
+@property (nonatomic, copy) NSString * _Nonnull name;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6213,16 +4907,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplianceEventsAndAlertClusterAlertsNotificationParams : NSObject
+@interface MTRApplicationLauncherClusterLaunchAppParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull alertsCount;
+@property (nonatomic, copy) MTRApplicationLauncherClusterApplication * _Nonnull application;
 
-@property (strong, nonatomic) NSArray * _Nonnull alertStructures;
+@property (nonatomic, copy) NSData * _Nullable data;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6237,16 +4931,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplianceEventsAndAlertClusterEventsNotificationParams : NSObject
+@interface MTRApplicationLauncherClusterStopAppParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull eventHeader;
-
-@property (strong, nonatomic) NSNumber * _Nonnull eventId;
+@property (nonatomic, copy) MTRApplicationLauncherClusterApplication * _Nonnull application;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6261,20 +4953,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplianceStatisticsClusterLogNotificationParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull timeStamp;
-
-@property (strong, nonatomic) NSNumber * _Nonnull logId;
+@interface MTRApplicationLauncherClusterHideAppParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull logLength;
-
-@property (strong, nonatomic) NSArray * _Nonnull logPayload;
+@property (nonatomic, copy) MTRApplicationLauncherClusterApplication * _Nonnull application;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6289,14 +4975,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplianceStatisticsClusterLogRequestParams : NSObject
+@interface MTRApplicationLauncherClusterLauncherResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull logId;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
+
+@property (nonatomic, copy) NSData * _Nonnull data;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6311,20 +4999,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplianceStatisticsClusterLogResponseParams : NSObject
+@interface MTRAccountLoginClusterGetSetupPINParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull timeStamp;
-
-@property (strong, nonatomic) NSNumber * _Nonnull logId;
-
-@property (strong, nonatomic) NSNumber * _Nonnull logLength;
-
-@property (strong, nonatomic) NSArray * _Nonnull logPayload;
+@property (nonatomic, copy) NSString * _Nonnull tempAccountIdentifier;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6339,12 +5021,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplianceStatisticsClusterLogQueueRequestParams : NSObject
+@interface MTRAccountLoginClusterGetSetupPINResponseParams : NSObject <NSCopying>
+
+@property (nonatomic, copy) NSString * _Nonnull setupPIN;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6359,16 +5043,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplianceStatisticsClusterLogQueueResponseParams : NSObject
+@interface MTRAccountLoginClusterLoginParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull logQueueSize;
+@property (nonatomic, copy) NSString * _Nonnull tempAccountIdentifier;
 
-@property (strong, nonatomic) NSArray * _Nonnull logIds;
+@property (nonatomic, copy) NSString * _Nonnull setupPIN;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6383,16 +5067,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRApplianceStatisticsClusterStatisticsAvailableParams : NSObject
-
-@property (strong, nonatomic) NSNumber * _Nonnull logQueueSize;
-
-@property (strong, nonatomic) NSArray * _Nonnull logIds;
+@interface MTRAccountLoginClusterLogoutParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6407,20 +5087,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRElectricalMeasurementClusterGetProfileInfoResponseCommandParams : NSObject
+@interface MTRElectricalMeasurementClusterGetProfileInfoResponseCommandParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull profileCount;
+@property (nonatomic, copy) NSNumber * _Nonnull profileCount;
 
-@property (strong, nonatomic) NSNumber * _Nonnull profileIntervalPeriod;
+@property (nonatomic, copy) NSNumber * _Nonnull profileIntervalPeriod;
 
-@property (strong, nonatomic) NSNumber * _Nonnull maxNumberOfIntervals;
+@property (nonatomic, copy) NSNumber * _Nonnull maxNumberOfIntervals;
 
-@property (strong, nonatomic) NSArray * _Nonnull listOfAttributes;
+@property (nonatomic, copy) NSArray * _Nonnull listOfAttributes;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6435,12 +5115,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRElectricalMeasurementClusterGetProfileInfoCommandParams : NSObject
+@interface MTRElectricalMeasurementClusterGetProfileInfoCommandParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6455,24 +5135,24 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRElectricalMeasurementClusterGetMeasurementProfileResponseCommandParams : NSObject
+@interface MTRElectricalMeasurementClusterGetMeasurementProfileResponseCommandParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull startTime;
+@property (nonatomic, copy) NSNumber * _Nonnull startTime;
 
-@property (strong, nonatomic) NSNumber * _Nonnull status;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
-@property (strong, nonatomic) NSNumber * _Nonnull profileIntervalPeriod;
+@property (nonatomic, copy) NSNumber * _Nonnull profileIntervalPeriod;
 
-@property (strong, nonatomic) NSNumber * _Nonnull numberOfIntervalsDelivered;
+@property (nonatomic, copy) NSNumber * _Nonnull numberOfIntervalsDelivered;
 
-@property (strong, nonatomic) NSNumber * _Nonnull attributeId;
+@property (nonatomic, copy) NSNumber * _Nonnull attributeId;
 
-@property (strong, nonatomic) NSArray * _Nonnull intervals;
+@property (nonatomic, copy) NSArray * _Nonnull intervals;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6487,18 +5167,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRElectricalMeasurementClusterGetMeasurementProfileCommandParams : NSObject
+@interface MTRElectricalMeasurementClusterGetMeasurementProfileCommandParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull attributeId;
+@property (nonatomic, copy) NSNumber * _Nonnull attributeId;
 
-@property (strong, nonatomic) NSNumber * _Nonnull startTime;
+@property (nonatomic, copy) NSNumber * _Nonnull startTime;
 
-@property (strong, nonatomic) NSNumber * _Nonnull numberOfIntervals;
+@property (nonatomic, copy) NSNumber * _Nonnull numberOfIntervals;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6513,12 +5193,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestParams : NSObject
+@interface MTRTestClusterClusterTestParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6533,14 +5213,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestSpecificResponseParams : NSObject
+@interface MTRTestClusterClusterTestSpecificResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull returnValue;
+@property (nonatomic, copy) NSNumber * _Nonnull returnValue;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6555,12 +5235,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestNotHandledParams : NSObject
+@interface MTRTestClusterClusterTestNotHandledParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6575,14 +5255,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestAddArgumentsResponseParams : NSObject
+@interface MTRTestClusterClusterTestAddArgumentsResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull returnValue;
+@property (nonatomic, copy) NSNumber * _Nonnull returnValue;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6597,12 +5277,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestSpecificParams : NSObject
+@interface MTRTestClusterClusterTestSpecificParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6617,14 +5297,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestSimpleArgumentResponseParams : NSObject
+@interface MTRTestClusterClusterTestSimpleArgumentResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull returnValue;
+@property (nonatomic, copy) NSNumber * _Nonnull returnValue;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6639,12 +5319,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestUnknownCommandParams : NSObject
+@interface MTRTestClusterClusterTestUnknownCommandParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6659,24 +5339,24 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestStructArrayArgumentResponseParams : NSObject
+@interface MTRTestClusterClusterTestStructArrayArgumentResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSArray * _Nonnull arg1;
+@property (nonatomic, copy) NSArray * _Nonnull arg1;
 
-@property (strong, nonatomic) NSArray * _Nonnull arg2;
+@property (nonatomic, copy) NSArray * _Nonnull arg2;
 
-@property (strong, nonatomic) NSArray * _Nonnull arg3;
+@property (nonatomic, copy) NSArray * _Nonnull arg3;
 
-@property (strong, nonatomic) NSArray * _Nonnull arg4;
+@property (nonatomic, copy) NSArray * _Nonnull arg4;
 
-@property (strong, nonatomic) NSNumber * _Nonnull arg5;
+@property (nonatomic, copy) NSNumber * _Nonnull arg5;
 
-@property (strong, nonatomic) NSNumber * _Nonnull arg6;
+@property (nonatomic, copy) NSNumber * _Nonnull arg6;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6691,16 +5371,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestAddArgumentsParams : NSObject
+@interface MTRTestClusterClusterTestAddArgumentsParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull arg1;
+@property (nonatomic, copy) NSNumber * _Nonnull arg1;
 
-@property (strong, nonatomic) NSNumber * _Nonnull arg2;
+@property (nonatomic, copy) NSNumber * _Nonnull arg2;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6715,14 +5395,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestListInt8UReverseResponseParams : NSObject
+@interface MTRTestClusterClusterTestListInt8UReverseResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSArray * _Nonnull arg1;
+@property (nonatomic, copy) NSArray * _Nonnull arg1;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6737,14 +5417,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestSimpleArgumentRequestParams : NSObject
+@interface MTRTestClusterClusterTestSimpleArgumentRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull arg1;
+@property (nonatomic, copy) NSNumber * _Nonnull arg1;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6759,16 +5439,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestEnumsResponseParams : NSObject
+@interface MTRTestClusterClusterTestEnumsResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull arg1;
+@property (nonatomic, copy) NSNumber * _Nonnull arg1;
 
-@property (strong, nonatomic) NSNumber * _Nonnull arg2;
+@property (nonatomic, copy) NSNumber * _Nonnull arg2;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6783,24 +5463,24 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestStructArrayArgumentRequestParams : NSObject
+@interface MTRTestClusterClusterTestStructArrayArgumentRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSArray * _Nonnull arg1;
+@property (nonatomic, copy) NSArray * _Nonnull arg1;
 
-@property (strong, nonatomic) NSArray * _Nonnull arg2;
+@property (nonatomic, copy) NSArray * _Nonnull arg2;
 
-@property (strong, nonatomic) NSArray * _Nonnull arg3;
+@property (nonatomic, copy) NSArray * _Nonnull arg3;
 
-@property (strong, nonatomic) NSArray * _Nonnull arg4;
+@property (nonatomic, copy) NSArray * _Nonnull arg4;
 
-@property (strong, nonatomic) NSNumber * _Nonnull arg5;
+@property (nonatomic, copy) NSNumber * _Nonnull arg5;
 
-@property (strong, nonatomic) NSNumber * _Nonnull arg6;
+@property (nonatomic, copy) NSNumber * _Nonnull arg6;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6815,20 +5495,20 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestNullableOptionalResponseParams : NSObject
+@interface MTRTestClusterClusterTestNullableOptionalResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull wasPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull wasPresent;
 
-@property (strong, nonatomic) NSNumber * _Nullable wasNull;
+@property (nonatomic, copy) NSNumber * _Nullable wasNull;
 
-@property (strong, nonatomic) NSNumber * _Nullable value;
+@property (nonatomic, copy) NSNumber * _Nullable value;
 
-@property (strong, nonatomic) NSNumber * _Nullable originalValue;
+@property (nonatomic, copy) NSNumber * _Nullable originalValue;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6843,14 +5523,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestStructArgumentRequestParams : NSObject
+@interface MTRTestClusterClusterTestStructArgumentRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) MTRTestClusterClusterSimpleStruct * _Nonnull arg1;
+@property (nonatomic, copy) MTRTestClusterClusterSimpleStruct * _Nonnull arg1;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6865,68 +5545,68 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestComplexNullableOptionalResponseParams : NSObject
+@interface MTRTestClusterClusterTestComplexNullableOptionalResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull nullableIntWasNull;
+@property (nonatomic, copy) NSNumber * _Nonnull nullableIntWasNull;
 
-@property (strong, nonatomic) NSNumber * _Nullable nullableIntValue;
+@property (nonatomic, copy) NSNumber * _Nullable nullableIntValue;
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionalIntWasPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull optionalIntWasPresent;
 
-@property (strong, nonatomic) NSNumber * _Nullable optionalIntValue;
+@property (nonatomic, copy) NSNumber * _Nullable optionalIntValue;
 
-@property (strong, nonatomic) NSNumber * _Nonnull nullableOptionalIntWasPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull nullableOptionalIntWasPresent;
 
-@property (strong, nonatomic) NSNumber * _Nullable nullableOptionalIntWasNull;
+@property (nonatomic, copy) NSNumber * _Nullable nullableOptionalIntWasNull;
 
-@property (strong, nonatomic) NSNumber * _Nullable nullableOptionalIntValue;
+@property (nonatomic, copy) NSNumber * _Nullable nullableOptionalIntValue;
 
-@property (strong, nonatomic) NSNumber * _Nonnull nullableStringWasNull;
+@property (nonatomic, copy) NSNumber * _Nonnull nullableStringWasNull;
 
-@property (strong, nonatomic) NSString * _Nullable nullableStringValue;
+@property (nonatomic, copy) NSString * _Nullable nullableStringValue;
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionalStringWasPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull optionalStringWasPresent;
 
-@property (strong, nonatomic) NSString * _Nullable optionalStringValue;
+@property (nonatomic, copy) NSString * _Nullable optionalStringValue;
 
-@property (strong, nonatomic) NSNumber * _Nonnull nullableOptionalStringWasPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull nullableOptionalStringWasPresent;
 
-@property (strong, nonatomic) NSNumber * _Nullable nullableOptionalStringWasNull;
+@property (nonatomic, copy) NSNumber * _Nullable nullableOptionalStringWasNull;
 
-@property (strong, nonatomic) NSString * _Nullable nullableOptionalStringValue;
+@property (nonatomic, copy) NSString * _Nullable nullableOptionalStringValue;
 
-@property (strong, nonatomic) NSNumber * _Nonnull nullableStructWasNull;
+@property (nonatomic, copy) NSNumber * _Nonnull nullableStructWasNull;
 
-@property (strong, nonatomic) MTRTestClusterClusterSimpleStruct * _Nullable nullableStructValue;
+@property (nonatomic, copy) MTRTestClusterClusterSimpleStruct * _Nullable nullableStructValue;
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionalStructWasPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull optionalStructWasPresent;
 
-@property (strong, nonatomic) MTRTestClusterClusterSimpleStruct * _Nullable optionalStructValue;
+@property (nonatomic, copy) MTRTestClusterClusterSimpleStruct * _Nullable optionalStructValue;
 
-@property (strong, nonatomic) NSNumber * _Nonnull nullableOptionalStructWasPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull nullableOptionalStructWasPresent;
 
-@property (strong, nonatomic) NSNumber * _Nullable nullableOptionalStructWasNull;
+@property (nonatomic, copy) NSNumber * _Nullable nullableOptionalStructWasNull;
 
-@property (strong, nonatomic) MTRTestClusterClusterSimpleStruct * _Nullable nullableOptionalStructValue;
+@property (nonatomic, copy) MTRTestClusterClusterSimpleStruct * _Nullable nullableOptionalStructValue;
 
-@property (strong, nonatomic) NSNumber * _Nonnull nullableListWasNull;
+@property (nonatomic, copy) NSNumber * _Nonnull nullableListWasNull;
 
-@property (strong, nonatomic) NSArray * _Nullable nullableListValue;
+@property (nonatomic, copy) NSArray * _Nullable nullableListValue;
 
-@property (strong, nonatomic) NSNumber * _Nonnull optionalListWasPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull optionalListWasPresent;
 
-@property (strong, nonatomic) NSArray * _Nullable optionalListValue;
+@property (nonatomic, copy) NSArray * _Nullable optionalListValue;
 
-@property (strong, nonatomic) NSNumber * _Nonnull nullableOptionalListWasPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull nullableOptionalListWasPresent;
 
-@property (strong, nonatomic) NSNumber * _Nullable nullableOptionalListWasNull;
+@property (nonatomic, copy) NSNumber * _Nullable nullableOptionalListWasNull;
 
-@property (strong, nonatomic) NSArray * _Nullable nullableOptionalListValue;
+@property (nonatomic, copy) NSArray * _Nullable nullableOptionalListValue;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6941,14 +5621,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestNestedStructArgumentRequestParams : NSObject
+@interface MTRTestClusterClusterTestNestedStructArgumentRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) MTRTestClusterClusterNestedStruct * _Nonnull arg1;
+@property (nonatomic, copy) MTRTestClusterClusterNestedStruct * _Nonnull arg1;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6963,14 +5643,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterBooleanResponseParams : NSObject
+@interface MTRTestClusterClusterBooleanResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull value;
+@property (nonatomic, copy) NSNumber * _Nonnull value;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -6985,14 +5665,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestListStructArgumentRequestParams : NSObject
+@interface MTRTestClusterClusterTestListStructArgumentRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSArray * _Nonnull arg1;
+@property (nonatomic, copy) NSArray * _Nonnull arg1;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -7007,14 +5687,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterSimpleStructResponseParams : NSObject
+@interface MTRTestClusterClusterSimpleStructResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) MTRTestClusterClusterSimpleStruct * _Nonnull arg1;
+@property (nonatomic, copy) MTRTestClusterClusterSimpleStruct * _Nonnull arg1;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -7029,14 +5709,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestListInt8UArgumentRequestParams : NSObject
+@interface MTRTestClusterClusterTestListInt8UArgumentRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSArray * _Nonnull arg1;
+@property (nonatomic, copy) NSArray * _Nonnull arg1;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -7051,14 +5731,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestEmitTestEventResponseParams : NSObject
+@interface MTRTestClusterClusterTestEmitTestEventResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull value;
+@property (nonatomic, copy) NSNumber * _Nonnull value;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -7073,14 +5753,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestNestedStructListArgumentRequestParams : NSObject
+@interface MTRTestClusterClusterTestNestedStructListArgumentRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) MTRTestClusterClusterNestedStructList * _Nonnull arg1;
+@property (nonatomic, copy) MTRTestClusterClusterNestedStructList * _Nonnull arg1;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -7095,14 +5775,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestEmitTestFabricScopedEventResponseParams : NSObject
+@interface MTRTestClusterClusterTestEmitTestFabricScopedEventResponseParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull value;
+@property (nonatomic, copy) NSNumber * _Nonnull value;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -7117,14 +5797,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestListNestedStructListArgumentRequestParams : NSObject
+@interface MTRTestClusterClusterTestListNestedStructListArgumentRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSArray * _Nonnull arg1;
+@property (nonatomic, copy) NSArray * _Nonnull arg1;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -7139,14 +5819,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestListInt8UReverseRequestParams : NSObject
+@interface MTRTestClusterClusterTestListInt8UReverseRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSArray * _Nonnull arg1;
+@property (nonatomic, copy) NSArray * _Nonnull arg1;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -7161,16 +5841,16 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestEnumsRequestParams : NSObject
+@interface MTRTestClusterClusterTestEnumsRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull arg1;
+@property (nonatomic, copy) NSNumber * _Nonnull arg1;
 
-@property (strong, nonatomic) NSNumber * _Nonnull arg2;
+@property (nonatomic, copy) NSNumber * _Nonnull arg2;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -7185,14 +5865,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestNullableOptionalRequestParams : NSObject
+@interface MTRTestClusterClusterTestNullableOptionalRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nullable arg1;
+@property (nonatomic, copy) NSNumber * _Nullable arg1;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -7207,36 +5887,36 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestComplexNullableOptionalRequestParams : NSObject
+@interface MTRTestClusterClusterTestComplexNullableOptionalRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nullable nullableInt;
+@property (nonatomic, copy) NSNumber * _Nullable nullableInt;
 
-@property (strong, nonatomic) NSNumber * _Nullable optionalInt;
+@property (nonatomic, copy) NSNumber * _Nullable optionalInt;
 
-@property (strong, nonatomic) NSNumber * _Nullable nullableOptionalInt;
+@property (nonatomic, copy) NSNumber * _Nullable nullableOptionalInt;
 
-@property (strong, nonatomic) NSString * _Nullable nullableString;
+@property (nonatomic, copy) NSString * _Nullable nullableString;
 
-@property (strong, nonatomic) NSString * _Nullable optionalString;
+@property (nonatomic, copy) NSString * _Nullable optionalString;
 
-@property (strong, nonatomic) NSString * _Nullable nullableOptionalString;
+@property (nonatomic, copy) NSString * _Nullable nullableOptionalString;
 
-@property (strong, nonatomic) MTRTestClusterClusterSimpleStruct * _Nullable nullableStruct;
+@property (nonatomic, copy) MTRTestClusterClusterSimpleStruct * _Nullable nullableStruct;
 
-@property (strong, nonatomic) MTRTestClusterClusterSimpleStruct * _Nullable optionalStruct;
+@property (nonatomic, copy) MTRTestClusterClusterSimpleStruct * _Nullable optionalStruct;
 
-@property (strong, nonatomic) MTRTestClusterClusterSimpleStruct * _Nullable nullableOptionalStruct;
+@property (nonatomic, copy) MTRTestClusterClusterSimpleStruct * _Nullable nullableOptionalStruct;
 
-@property (strong, nonatomic) NSArray * _Nullable nullableList;
+@property (nonatomic, copy) NSArray * _Nullable nullableList;
 
-@property (strong, nonatomic) NSArray * _Nullable optionalList;
+@property (nonatomic, copy) NSArray * _Nullable optionalList;
 
-@property (strong, nonatomic) NSArray * _Nullable nullableOptionalList;
+@property (nonatomic, copy) NSArray * _Nullable nullableOptionalList;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -7251,14 +5931,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterSimpleStructEchoRequestParams : NSObject
+@interface MTRTestClusterClusterSimpleStructEchoRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) MTRTestClusterClusterSimpleStruct * _Nonnull arg1;
+@property (nonatomic, copy) MTRTestClusterClusterSimpleStruct * _Nonnull arg1;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -7273,12 +5953,12 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTimedInvokeRequestParams : NSObject
+@interface MTRTestClusterClusterTimedInvokeRequestParams : NSObject <NSCopying>
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -7293,14 +5973,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestSimpleOptionalArgumentRequestParams : NSObject
+@interface MTRTestClusterClusterTestSimpleOptionalArgumentRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nullable arg1;
+@property (nonatomic, copy) NSNumber * _Nullable arg1;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -7315,18 +5995,18 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestEmitTestEventRequestParams : NSObject
+@interface MTRTestClusterClusterTestEmitTestEventRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull arg1;
+@property (nonatomic, copy) NSNumber * _Nonnull arg1;
 
-@property (strong, nonatomic) NSNumber * _Nonnull arg2;
+@property (nonatomic, copy) NSNumber * _Nonnull arg2;
 
-@property (strong, nonatomic) NSNumber * _Nonnull arg3;
+@property (nonatomic, copy) NSNumber * _Nonnull arg3;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -7341,14 +6021,14 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
-@interface MTRTestClusterClusterTestEmitTestFabricScopedEventRequestParams : NSObject
+@interface MTRTestClusterClusterTestEmitTestFabricScopedEventRequestParams : NSObject <NSCopying>
 
-@property (strong, nonatomic) NSNumber * _Nonnull arg1;
+@property (nonatomic, copy) NSNumber * _Nonnull arg1;
 /**
  * Controls whether the command is a timed command (using Timed Invoke).
  *
@@ -7363,10 +6043,10 @@
  * request) within the timeout window.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * timedInvokeTimeoutMs;
+@property (nonatomic, copy, nullable) NSNumber * timedInvokeTimeoutMs;
 
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCommissioningParameters.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCommissioningParameters.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCommissioningParameters.h	2022-07-29 14:42:19.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRCommissioningParameters.h	2022-09-08 00:03:00.000000000 -0400
@@ -30,31 +30,32 @@
 /**
  *  The CSRNonce
  */
-@property (nonatomic, nullable, copy, readwrite) NSData * CSRNonce;
+@property (nonatomic, copy, nullable) NSData * CSRNonce;
 /**
  *  The AttestationNonce
  */
-@property (nonatomic, nullable, copy, readwrite) NSData * attestationNonce;
+@property (nonatomic, copy, nullable) NSData * attestationNonce;
 /**
- *  The Wi-Fi SSID
+ *  The Wi-Fi SSID, if available.
  */
-@property (nonatomic, nullable, copy, readwrite) NSData * wifiSSID;
+@property (nonatomic, copy, nullable) NSData * wifiSSID;
 /**
- *  The Wi-Fi Credentials
+ *  The Wi-Fi Credentials.  Allowed to be nil or 0-length data for an open
+ *  network, as long as wifiSSID is not nil.
  */
-@property (nonatomic, nullable, copy, readwrite) NSData * wifiCredentials;
+@property (nonatomic, copy, nullable) NSData * wifiCredentials;
 /**
- *  The Thread operational dataset
+ *  The Thread operational dataset, if available.
  */
-@property (nonatomic, nullable, copy, readwrite) NSData * threadOperationalDataset;
+@property (nonatomic, copy, nullable) NSData * threadOperationalDataset;
 /**
  *  The Device Attestation status delegate
  */
-@property (nonatomic, nullable, strong, readwrite) id<MTRDeviceAttestationDelegate> deviceAttestationDelegate;
+@property (nonatomic, strong, nullable) id<MTRDeviceAttestationDelegate> deviceAttestationDelegate;
 /**
  *  The timeout in secs to set for fail-safe when attestation fails
  */
-@property (nonatomic, nullable, copy, readwrite) NSNumber * failSafeExpiryTimeoutSecs;
+@property (nonatomic, copy, nullable) NSNumber * failSafeExpiryTimeoutSecs;
 
 @end
 
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRControllerFactory.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRControllerFactory.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRControllerFactory.h	2022-07-29 14:42:19.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRControllerFactory.h	2022-09-08 00:03:00.000000000 -0400
@@ -25,6 +25,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 @protocol MTRPersistentStorageDelegate;
+@protocol MTROTAProviderDelegate;
 @protocol MTRKeypair;
 
 @class MTRDeviceController;
@@ -36,23 +37,30 @@
  * controllers.  It is used to store persistent information for the fabrics the
  * controllers ends up interacting with.
  */
-@property (strong, nonatomic, readonly) id<MTRPersistentStorageDelegate> storageDelegate;
+@property (nonatomic, strong, readonly) id<MTRPersistentStorageDelegate> storageDelegate;
+
+/*
+ * OTA Provider delegate to be called when an OTA Requestor is requesting a software update.
+ * Defaults to nil.
+ */
+@property (nonatomic, strong, nullable) id<MTROTAProviderDelegate> otaProviderDelegate;
+
 /*
  * The Product Attestation Authority certificates that are trusted to sign
  * device attestation information.  Defaults to nil.
  *
  */
-@property (strong, nonatomic, nullable) NSArray<NSData *> * paaCerts;
+@property (nonatomic, copy, nullable) NSArray<NSData *> * paaCerts;
 /*
  * The network port to bind to.  If not specified, an ephemeral port will be
  * used.
  */
-@property (strong, nonatomic, nullable) NSNumber * port;
+@property (nonatomic, copy, nullable) NSNumber * port;
 /*
  * Whether to run a server capable of accepting incoming CASE
  * connections.  Defaults to NO.
  */
-@property (nonatomic) BOOL startServer;
+@property (nonatomic, assign) BOOL startServer;
 
 - (instancetype)init NS_UNAVAILABLE;
 - (instancetype)initWithStorage:(id<MTRPersistentStorageDelegate>)storageDelegate;
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDevice.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDevice.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDevice.h	2022-09-08 00:02:59.000000000 -0400
@@ -0,0 +1,171 @@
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
+#import <Matter/MTRBaseDevice.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class MTRDeviceController;
+@class MTRAsyncCallbackWorkQueue;
+
+typedef NS_ENUM(NSUInteger, MTRDeviceState) {
+    MTRDeviceStateUnknown = 0,
+    MTRDeviceStateReachable = 1,
+    MTRDeviceStateUnreachable = 2
+};
+
+@protocol MTRDeviceDelegate;
+
+@interface MTRDevice : NSObject
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/**
+ * TODO: Document usage better
+ *
+ * Directly instantiate a MTRDevice with a MTRDeviceController as a shim.
+ *
+ * All device-specific information would be stored on the device controller, and
+ * retrieved when performing actions using a combination of MTRBaseDevice
+ * and MTRAsyncCallbackQueue.
+ */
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
+
+/**
+ * Set the delegate to receive asynchronous callbacks about the device.
+ *
+ * The delegate will be called on the provided queue, for attribute reports, event reports, and device state changes.
+ */
+- (void)setDelegate:(id<MTRDeviceDelegate>)delegate queue:(dispatch_queue_t)queue;
+
+/**
+ * Read attribute in a designated attribute path
+ *
+ * TODO: Need to document that this returns "the system's best guess" of attribute values.
+ *
+ * @return a data-value dictionary of the attribute as described in MTRDeviceResponseHandler
+ */
+- (NSDictionary<NSString *, id> *)readAttributeWithEndpointID:(NSNumber *)endpointID
+                                                    clusterID:(NSNumber *)clusterID
+                                                  attributeID:(NSNumber *)attributeID
+                                                       params:(MTRReadParams * _Nullable)params;
+
+/**
+ * Write to attribute in a designated attribute path
+ *
+ * @param value       A data-value NSDictionary object as described in
+ *                    MTRDeviceResponseHandler.
+ *
+ * @param expectedValueInterval  maximum interval in milliseconds during which reads of the attribute will return the value being
+ * written. This value will be clamped to timeoutMs
+ *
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
+                               value:(id)value
+               expectedValueInterval:(NSNumber *)expectedValueInterval
+                   timedWriteTimeout:(NSNumber * _Nullable)timeout;
+
+/**
+ * Invoke a command with a designated command path
+ *
+ * @param commandFields   command fields object. The object must be a data-value NSDictionary object
+ *                      as described in the MTRDeviceResponseHandler.
+ *                      The attribute must be a Structure, i.e.,
+ *                      the NSDictionary MTRTypeKey key must have the value MTRStructureValueType.
+ *
+ * @param expectedValues  array of dictionaries containing the expected values in the same format as
+ *                       attribute read completion handler. Requires MTRAttributePathKey values.
+ *                       See MTRDeviceResponseHandler definition for dictionary details.
+ * TODO: document better the expectedValues is how this command is expected to change attributes when read, and that the next
+ * readAttribute will get these values
+ *
+ * @param expectedValueInterval  maximum interval in milliseconds during which reads of the attribute will return the value being
+ * written. This value will be clamped to timeout
+ *
+ * @param timeout   timeout in milliseconds for timed invoke, or nil.
+ *
+ * @param completion  response handler will receive either values or error.
+ */
+- (void)invokeCommandWithEndpointID:(NSNumber *)endpointID
+                          clusterID:(NSNumber *)clusterID
+                          commandID:(NSNumber *)commandID
+                      commandFields:(id)commandFields
+                     expectedValues:(NSArray<NSDictionary<NSString *, id> *> * _Nullable)expectedValues
+              expectedValueInterval:(NSNumber * _Nullable)expectedValueInterval
+                 timedInvokeTimeout:(NSNumber * _Nullable)timeout
+                        clientQueue:(dispatch_queue_t)clientQueue
+                         completion:(MTRDeviceResponseHandler)completion;
+
+@end
+
+@protocol MTRDeviceDelegate <NSObject>
+@required
+/**
+ * device:stateChanged:
+ *
+ * @param state The current state of the device
+ */
+- (void)device:(MTRDevice *)device stateChanged:(MTRDeviceState)state;
+
+/**
+ * device:receivedAttributeReport:
+ *
+ * Notifies delegate of attribute reports from the MTRDevice
+ *
+ * @param attributeReport  An array of response-value objects as described in MTRDeviceResponseHandler
+ */
+- (void)device:(MTRDevice *)device receivedAttributeReport:(NSArray<NSDictionary<NSString *, id> *> *)attributeReport;
+
+/**
+ * subscriptionReceivedEventReport:
+ *
+ * Notifies delegate of event reports from the MTRDevice
+ *
+ * @param eventReport  An array of response-value objects as described in MTRDeviceResponseHandler
+ */
+- (void)device:(MTRDevice *)device receivedEventReport:(NSArray<NSDictionary<NSString *, id> *> *)eventReport;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDeviceControllerStartupParams.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDeviceControllerStartupParams.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDeviceControllerStartupParams.h	2022-07-29 14:42:19.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDeviceControllerStartupParams.h	2022-09-05 00:38:50.000000000 -0400
@@ -30,7 +30,7 @@
  * must be initialized using initWithOperationalKeypair (to provide the
  * operational credentials for the controller itself).
  */
-@property (strong, nonatomic, readonly, nullable) id<MTRKeypair> nocSigner;
+@property (nonatomic, copy, readonly, nullable) id<MTRKeypair> nocSigner;
 /**
  * Fabric id for the controller.  Must be set to a nonzero value.  This is
  * scoped by the root public key, which is determined as follows:
@@ -42,13 +42,13 @@
  *   key of the nocSigner keypair, since in this case we are not using an
  *   intermediate certificate.
  */
-@property (nonatomic, readonly) uint64_t fabricId;
+@property (nonatomic, assign, readonly) uint64_t fabricId;
 /**
  * IPK to use for the controller's fabric.  Allowed to change from the last time
  * a controller was started on this fabric if a new IPK has been distributed to
  * all the devices the controller wants to interact with.
  */
-@property (strong, nonatomic, readonly) NSData * ipk;
+@property (nonatomic, copy, readonly) NSData * ipk;
 
 /**
  * Vendor ID (allocated by the Connectivity Standards Alliance) for
@@ -65,7 +65,7 @@
  * * Will override existing value if not nil. Otherwise existing value will be
  *   used.
  */
-@property (strong, nonatomic, nullable) NSNumber * vendorId;
+@property (nonatomic, copy, nullable) NSNumber * vendorId;
 
 /**
  * Node id for this controller.
@@ -95,7 +95,7 @@
  *    generated operational key.
  *
  */
-@property (strong, nonatomic, nullable) NSNumber * nodeId;
+@property (nonatomic, copy, nullable) NSNumber * nodeId;
 
 // TODO: Add something here for CATs?
 
@@ -130,7 +130,7 @@
  *   2) The subject DN must match the subject DN of the existing root
  *      certificate.
  */
-@property (strong, nonatomic, nullable) NSData * rootCertificate;
+@property (nonatomic, copy, nullable) NSData * rootCertificate;
 
 /**
  * Intermediate certificate, in X.509 DER form, to use.
@@ -162,7 +162,7 @@
  *     allows switching from using an intermediate CA to not using one.
  *
  */
-@property (strong, nonatomic, nullable) NSData * intermediateCertificate;
+@property (nonatomic, copy, nullable) NSData * intermediateCertificate;
 
 /**
  * Operational certificate, in X.509 DER form, to use.
@@ -173,7 +173,7 @@
  * If nil, an operational certificate will be determined as described in the
  * documentation for nodeId.
  */
-@property (strong, nonatomic, nullable, readonly) NSData * operationalCertificate;
+@property (nonatomic, copy, readonly, nullable) NSData * operationalCertificate;
 
 /**
  * Operational keypair to use.  If operationalCertificate is not nil, the public
@@ -184,7 +184,7 @@
  * will for that certificated will be determined as described in the
  * documentation for nodeId.
  */
-@property (strong, nonatomic, nullable) id<MTRKeypair> operationalKeypair;
+@property (nonatomic, strong, nullable) id<MTRKeypair> operationalKeypair;
 
 - (instancetype)init NS_UNAVAILABLE;
 
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDevicePairingDelegate.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDevicePairingDelegate.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDevicePairingDelegate.h	2022-07-29 14:42:19.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDevicePairingDelegate.h	2022-09-08 00:02:59.000000000 -0400
@@ -22,7 +22,8 @@
 typedef NS_ENUM(NSUInteger, MTRPairingStatus) {
     MTRPairingStatusUnknown = 0,
     MTRPairingStatusSuccess = 1,
-    MTRPairingStatusFailed = 2
+    MTRPairingStatusFailed = 2,
+    MTRPairingStatusDiscoveringMoreDevices = 3
 };
 
 /**
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRError.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRError.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRError.h	2022-08-01 11:45:07.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRError.h	2022-09-05 00:38:50.000000000 -0400
@@ -50,6 +50,7 @@
     MTRErrorCodeWrongAddressType     = 7,
     MTRErrorCodeIntegrityCheckFailed = 8,
     MTRErrorCodeTimeout              = 9,
+    MTRErrorCodeBufferTooSmall       = 10,
 };
 // clang-format on
 
@@ -98,6 +99,9 @@
     MTRInteractionErrorCodeNoUpstreamSubscription = 0xc5,
     MTRInteractionErrorCodeNeedsTimedInteraction  = 0xc6,
     MTRInteractionErrorCodeUnsupportedEvent       = 0xc7,
+    MTRInteractionErrorCodePathsExhausted         = 0xc8,
+    MTRInteractionErrorCodeTimedRequestMismatch   = 0xc9,
+    MTRInteractionErrorCodeFailsafeRequired       = 0xca,
 };
 // clang-format on
 
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAHeaderParser.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAHeaderParser.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAHeaderParser.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAHeaderParser.h	2022-09-08 00:02:59.000000000 -0400
@@ -0,0 +1,56 @@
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
+typedef NS_ENUM(NSUInteger, MTROTAImageDigestType) {
+    MTROTAImageDigestTypeSha256 = 1,
+    MTROTAImageDigestTypeSha256_128,
+    MTROTAImageDigestTypeSha256_120,
+    MTROTAImageDigestTypeSha256_96,
+    MTROTAImageDigestTypeSha256_64,
+    MTROTAImageDigestTypeSha256_32,
+    MTROTAImageDigestTypeSha384,
+    MTROTAImageDigestTypeSha512,
+    MTROTAImageDigestTypeSha3_224,
+    MTROTAImageDigestTypeSha3_256,
+    MTROTAImageDigestTypeSha3_384,
+    MTROTAImageDigestTypeSha3_512,
+};
+
+@interface MTROTAHeader : NSObject
+
+@property (nonatomic, strong) NSNumber * vendorID;
+@property (nonatomic, strong) NSNumber * productID;
+@property (nonatomic, strong) NSNumber * payloadSize;
+@property (nonatomic, strong) NSNumber * softwareVersion;
+@property (nonatomic, strong) NSString * softwareVersionString;
+@property (nonatomic, strong) NSString * releaseNotesURL;
+@property (nonatomic, strong) NSData * imageDigest;
+@property (nonatomic, assign) MTROTAImageDigestType imageDigestType;
+@property (nonatomic, strong) NSNumber * minApplicableVersion;
+@property (nonatomic, strong) NSNumber * maxApplicableVersion;
+
+@end
+
+@interface MTROTAHeaderParser : NSObject
++ (nullable MTROTAHeader *)headerFromData:(NSData *)data error:(NSError * __autoreleasing *)error;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAProviderDelegate.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAProviderDelegate.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAProviderDelegate.h	2022-07-29 14:42:19.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAProviderDelegate.h	2022-09-08 00:02:59.000000000 -0400
@@ -26,30 +26,70 @@
  * All delegate methods will be called on the supplied Delegate Queue.
  */
 @protocol MTROTAProviderDelegate <NSObject>
-@optional
+@required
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
 
+/**
+ * Notify the delegate when a BDX Session starts for some node.  The controller
+ * identifies the fabric the node is on, and the nodeID identifies the node
+ * within that fabric.
+ */
+- (void)handleBDXTransferSessionBeginForNodeID:(NSNumber *)nodeID
+                                    controller:(MTRDeviceController *)controller
+                                fileDesignator:(NSString *)fileDesignator
+                                        offset:(NSNumber *)offset
+                             completionHandler:(void (^)(NSError * error))completionHandler;
+
+/**
+ * Notify the delegate when a BDX Session ends for some node.  The controller
+ * identifies the fabric the node is on, and the nodeID identifies the node
+ * within that fabric.
+ */
+- (void)handleBDXTransferSessionEndForNodeID:(NSNumber *)nodeID
+                                  controller:(MTRDeviceController *)controller
+                                       error:(NSError * _Nullable)error;
+
+/**
+ * Notify the delegate when a BDX Query message has been received for some node.
+ * The controller identifies the fabric the node is on, and the nodeID
+ * identifies the node within that fabric.
+ */
+- (void)handleBDXQueryForNodeID:(NSNumber *)nodeID
+                     controller:(MTRDeviceController *)controller
+                      blockSize:(NSNumber *)blockSize
+                     blockIndex:(NSNumber *)blockIndex
+                    bytesToSkip:(NSNumber *)bytesToSkip
+              completionHandler:(void (^)(NSData * _Nullable data, BOOL isEOF))completionHandler;
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRSetupPayload.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRSetupPayload.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRSetupPayload.h	2022-07-29 14:42:19.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRSetupPayload.h	2022-09-08 00:02:59.000000000 -0400
@@ -19,14 +19,14 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NS_ENUM(NSUInteger, MTRRendezvousInformationFlags) {
-    MTRRendezvousInformationNone = 0, // Device does not support any method for rendezvous
-    MTRRendezvousInformationSoftAP = 1 << 0, // Device supports WiFi softAP
-    MTRRendezvousInformationBLE = 1 << 1, // Device supports BLE
-    MTRRendezvousInformationOnNetwork = 1 << 2, // Device supports On Network setup
+typedef NS_ENUM(NSUInteger, MTRDiscoveryCapabilities) {
+    MTRDiscoveryCapabilitiesNone = 0, // Device does not support any method for rendezvous
+    MTRDiscoveryCapabilitiesSoftAP = 1 << 0, // Device supports WiFi softAP
+    MTRDiscoveryCapabilitiesBLE = 1 << 1, // Device supports BLE
+    MTRDiscoveryCapabilitiesOnNetwork = 1 << 2, // Device supports On Network setup
 
-    MTRRendezvousInformationAllMask
-    = MTRRendezvousInformationSoftAP | MTRRendezvousInformationBLE | MTRRendezvousInformationOnNetwork,
+    MTRDiscoveryCapabilitiesAllMask
+    = MTRDiscoveryCapabilitiesSoftAP | MTRDiscoveryCapabilitiesBLE | MTRDiscoveryCapabilitiesOnNetwork,
 };
 
 typedef NS_ENUM(NSUInteger, MTRCommissioningFlow) {
@@ -43,25 +43,36 @@
 };
 
 @interface MTROptionalQRCodeInfo : NSObject
-@property (nonatomic, strong) NSNumber * infoType;
-@property (nonatomic, strong) NSNumber * tag;
-@property (nonatomic, strong) NSNumber * integerValue;
-@property (nonatomic, strong) NSString * stringValue;
+@property (nonatomic, copy) NSNumber * infoType;
+@property (nonatomic, copy) NSNumber * tag;
+@property (nonatomic, copy) NSNumber * integerValue;
+@property (nonatomic, copy) NSString * stringValue;
 @end
 
 @interface MTRSetupPayload : NSObject
 
-@property (nonatomic, strong) NSNumber * version;
-@property (nonatomic, strong) NSNumber * vendorID;
-@property (nonatomic, strong) NSNumber * productID;
+@property (nonatomic, copy) NSNumber * version;
+@property (nonatomic, copy) NSNumber * vendorID;
+@property (nonatomic, copy) NSNumber * productID;
 @property (nonatomic, assign) MTRCommissioningFlow commissioningFlow;
-@property (nonatomic, assign) MTRRendezvousInformationFlags rendezvousInformation;
-@property (nonatomic, strong) NSNumber * discriminator;
-@property (nonatomic, strong) NSNumber * setUpPINCode;
+/**
+ * rendezvousInformation is nil when the discovery capabilities bitmask is
+ * unknown.
+ *
+ * Otherwise its value is made up of the MTRDiscoveryCapabilities flags.
+ */
+@property (nonatomic, copy, nullable) NSNumber * rendezvousInformation;
+@property (nonatomic, copy) NSNumber * discriminator;
+@property (nonatomic, assign) BOOL hasShortDiscriminator;
+@property (nonatomic, copy) NSNumber * setUpPINCode;
 
-@property (nonatomic, strong) NSString * serialNumber;
+@property (nonatomic, copy) NSString * serialNumber;
 - (nullable NSArray<MTROptionalQRCodeInfo *> *)getAllOptionalVendorData:(NSError * __autoreleasing *)error;
 
+/**
+ * Generate a random Matter-valid setup PIN.
+ */
++ (NSUInteger)generateRandomPIN;
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRStructsObjc.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRStructsObjc.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRStructsObjc.h	2022-07-29 14:42:19.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRStructsObjc.h	2022-09-07 23:55:48.000000000 -0400
@@ -21,803 +21,1028 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-@interface MTRScenesClusterAttributeValuePair : NSObject
-@property (strong, nonatomic) NSNumber * _Nullable attributeId;
-@property (strong, nonatomic) NSArray * _Nonnull attributeValue;
-- (instancetype)init;
+@interface MTRScenesClusterAttributeValuePair : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nullable attributeId;
+@property (nonatomic, copy) NSArray * _Nonnull attributeValue;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRScenesClusterExtensionFieldSet : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull clusterId;
-@property (strong, nonatomic) NSArray * _Nonnull attributeValueList;
-- (instancetype)init;
+@interface MTRScenesClusterExtensionFieldSet : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull clusterId;
+@property (nonatomic, copy) NSArray * _Nonnull attributeValueList;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPowerProfileClusterPowerProfileRecord : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileId;
-@property (strong, nonatomic) NSNumber * _Nonnull energyPhaseId;
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileRemoteControl;
-@property (strong, nonatomic) NSNumber * _Nonnull powerProfileState;
-- (instancetype)init;
+@interface MTRDescriptorClusterDeviceType : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull type;
+@property (nonatomic, copy) NSNumber * _Nonnull revision;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPowerProfileClusterScheduledPhase : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull energyPhaseId;
-@property (strong, nonatomic) NSNumber * _Nonnull scheduledTime;
-- (instancetype)init;
+@interface MTRBindingClusterTargetStruct : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nullable node;
+@property (nonatomic, copy) NSNumber * _Nullable group;
+@property (nonatomic, copy) NSNumber * _Nullable endpoint;
+@property (nonatomic, copy) NSNumber * _Nullable cluster;
+@property (nonatomic, copy) NSNumber * _Nonnull fabricIndex;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPowerProfileClusterTransferredPhase : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull energyPhaseId;
-@property (strong, nonatomic) NSNumber * _Nonnull macroPhaseId;
-@property (strong, nonatomic) NSNumber * _Nonnull expectedDuration;
-@property (strong, nonatomic) NSNumber * _Nonnull peakPower;
-@property (strong, nonatomic) NSNumber * _Nonnull energy;
-@property (strong, nonatomic) NSNumber * _Nonnull maxActivationDelay;
-- (instancetype)init;
+@interface MTRAccessControlClusterTarget : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nullable cluster;
+@property (nonatomic, copy) NSNumber * _Nullable endpoint;
+@property (nonatomic, copy) NSNumber * _Nullable deviceType;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRDescriptorClusterDeviceType : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull type;
-@property (strong, nonatomic) NSNumber * _Nonnull revision;
-- (instancetype)init;
+@interface MTRAccessControlClusterAccessControlEntry : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull privilege;
+@property (nonatomic, copy) NSNumber * _Nonnull authMode;
+@property (nonatomic, copy) NSArray * _Nullable subjects;
+@property (nonatomic, copy) NSArray * _Nullable targets;
+@property (nonatomic, copy) NSNumber * _Nonnull fabricIndex;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRBindingClusterTargetStruct : NSObject
-@property (strong, nonatomic) NSNumber * _Nullable node;
-@property (strong, nonatomic) NSNumber * _Nullable group;
-@property (strong, nonatomic) NSNumber * _Nullable endpoint;
-@property (strong, nonatomic) NSNumber * _Nullable cluster;
-@property (strong, nonatomic) NSNumber * _Nonnull fabricIndex;
-- (instancetype)init;
+@interface MTRAccessControlClusterExtensionEntry : NSObject <NSCopying>
+@property (nonatomic, copy) NSData * _Nonnull data;
+@property (nonatomic, copy) NSNumber * _Nonnull fabricIndex;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRAccessControlClusterTarget : NSObject
-@property (strong, nonatomic) NSNumber * _Nullable cluster;
-@property (strong, nonatomic) NSNumber * _Nullable endpoint;
-@property (strong, nonatomic) NSNumber * _Nullable deviceType;
-- (instancetype)init;
+@interface MTRAccessControlClusterAccessControlEntryChangedEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nullable adminNodeID;
+@property (nonatomic, copy) NSNumber * _Nullable adminPasscodeID;
+@property (nonatomic, copy) NSNumber * _Nonnull changeType;
+@property (nonatomic, copy) MTRAccessControlClusterAccessControlEntry * _Nullable latestValue;
+@property (nonatomic, copy) NSNumber * _Nonnull fabricIndex;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRAccessControlClusterAccessControlEntry : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull privilege;
-@property (strong, nonatomic) NSNumber * _Nonnull authMode;
-@property (strong, nonatomic) NSArray * _Nullable subjects;
-@property (strong, nonatomic) NSArray * _Nullable targets;
-@property (strong, nonatomic) NSNumber * _Nonnull fabricIndex;
-- (instancetype)init;
+@interface MTRAccessControlClusterAccessControlExtensionChangedEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nullable adminNodeID;
+@property (nonatomic, copy) NSNumber * _Nullable adminPasscodeID;
+@property (nonatomic, copy) NSNumber * _Nonnull changeType;
+@property (nonatomic, copy) MTRAccessControlClusterExtensionEntry * _Nullable latestValue;
+@property (nonatomic, copy) NSNumber * _Nonnull fabricIndex;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRAccessControlClusterExtensionEntry : NSObject
-@property (strong, nonatomic) NSData * _Nonnull data;
-@property (strong, nonatomic) NSNumber * _Nonnull fabricIndex;
-- (instancetype)init;
+@interface MTRActionsClusterActionStruct : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull actionID;
+@property (nonatomic, copy) NSString * _Nonnull name;
+@property (nonatomic, copy) NSNumber * _Nonnull type;
+@property (nonatomic, copy) NSNumber * _Nonnull endpointListID;
+@property (nonatomic, copy) NSNumber * _Nonnull supportedCommands;
+@property (nonatomic, copy) NSNumber * _Nonnull state;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRAccessControlClusterAccessControlEntryChangedEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nullable adminNodeID;
-@property (strong, nonatomic) NSNumber * _Nullable adminPasscodeID;
-@property (strong, nonatomic) NSNumber * _Nonnull changeType;
-@property (strong, nonatomic) MTRAccessControlClusterAccessControlEntry * _Nullable latestValue;
-@property (strong, nonatomic) NSNumber * _Nonnull adminFabricIndex;
-@end
+@interface MTRActionsClusterEndpointListStruct : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull endpointListID;
+@property (nonatomic, copy) NSString * _Nonnull name;
+@property (nonatomic, copy) NSNumber * _Nonnull type;
+@property (nonatomic, copy) NSArray * _Nonnull endpoints;
 
-@interface MTRAccessControlClusterAccessControlExtensionChangedEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nullable adminNodeID;
-@property (strong, nonatomic) NSNumber * _Nullable adminPasscodeID;
-@property (strong, nonatomic) NSNumber * _Nonnull changeType;
-@property (strong, nonatomic) MTRAccessControlClusterExtensionEntry * _Nullable latestValue;
-@property (strong, nonatomic) NSNumber * _Nonnull adminFabricIndex;
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRBridgedActionsClusterActionStruct : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull actionID;
-@property (strong, nonatomic) NSString * _Nonnull name;
-@property (strong, nonatomic) NSNumber * _Nonnull type;
-@property (strong, nonatomic) NSNumber * _Nonnull endpointListID;
-@property (strong, nonatomic) NSNumber * _Nonnull supportedCommands;
-@property (strong, nonatomic) NSNumber * _Nonnull status;
-- (instancetype)init;
+@interface MTRActionsClusterStateChangedEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull actionID;
+@property (nonatomic, copy) NSNumber * _Nonnull invokeID;
+@property (nonatomic, copy, getter=getNewState) NSNumber * _Nonnull newState;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRBridgedActionsClusterEndpointListStruct : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull endpointListID;
-@property (strong, nonatomic) NSString * _Nonnull name;
-@property (strong, nonatomic) NSNumber * _Nonnull type;
-@property (strong, nonatomic) NSArray * _Nonnull endpoints;
-- (instancetype)init;
+@interface MTRActionsClusterActionFailedEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull actionID;
+@property (nonatomic, copy) NSNumber * _Nonnull invokeID;
+@property (nonatomic, copy, getter=getNewState) NSNumber * _Nonnull newState;
+@property (nonatomic, copy) NSNumber * _Nonnull error;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRBridgedActionsClusterStateChangedEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull actionID;
-@property (strong, nonatomic) NSNumber * _Nonnull invokeID;
-@property (strong, nonatomic, getter=getNewState) NSNumber * _Nonnull newState;
-@end
+@interface MTRBasicClusterCapabilityMinimaStruct : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull caseSessionsPerFabric;
+@property (nonatomic, copy) NSNumber * _Nonnull subscriptionsPerFabric;
 
-@interface MTRBridgedActionsClusterActionFailedEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull actionID;
-@property (strong, nonatomic) NSNumber * _Nonnull invokeID;
-@property (strong, nonatomic, getter=getNewState) NSNumber * _Nonnull newState;
-@property (strong, nonatomic) NSNumber * _Nonnull error;
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRBasicClusterCapabilityMinimaStruct : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull caseSessionsPerFabric;
-@property (strong, nonatomic) NSNumber * _Nonnull subscriptionsPerFabric;
-- (instancetype)init;
+@interface MTRBasicClusterStartUpEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull softwareVersion;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRBasicClusterStartUpEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull softwareVersion;
-@end
+@interface MTRBasicClusterShutDownEvent : NSObject <NSCopying>
 
-@interface MTRBasicClusterShutDownEvent : NSObject
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRBasicClusterLeaveEvent : NSObject
-@end
+@interface MTRBasicClusterLeaveEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull fabricIndex;
 
-@interface MTRBasicClusterReachableChangedEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull reachableNewValue;
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTROtaSoftwareUpdateRequestorClusterProviderLocation : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull providerNodeID;
-@property (strong, nonatomic) NSNumber * _Nonnull endpoint;
-@property (strong, nonatomic) NSNumber * _Nonnull fabricIndex;
-- (instancetype)init;
+@interface MTRBasicClusterReachableChangedEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull reachableNewValue;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTROtaSoftwareUpdateRequestorClusterStateTransitionEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull previousState;
-@property (strong, nonatomic, getter=getNewState) NSNumber * _Nonnull newState;
-@property (strong, nonatomic) NSNumber * _Nonnull reason;
-@property (strong, nonatomic) NSNumber * _Nullable targetSoftwareVersion;
-@end
+@interface MTROtaSoftwareUpdateRequestorClusterProviderLocation : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull providerNodeID;
+@property (nonatomic, copy) NSNumber * _Nonnull endpoint;
+@property (nonatomic, copy) NSNumber * _Nonnull fabricIndex;
 
-@interface MTROtaSoftwareUpdateRequestorClusterVersionAppliedEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull softwareVersion;
-@property (strong, nonatomic) NSNumber * _Nonnull productID;
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTROtaSoftwareUpdateRequestorClusterDownloadErrorEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull softwareVersion;
-@property (strong, nonatomic) NSNumber * _Nonnull bytesDownloaded;
-@property (strong, nonatomic) NSNumber * _Nullable progressPercent;
-@property (strong, nonatomic) NSNumber * _Nullable platformCode;
-@end
+@interface MTROtaSoftwareUpdateRequestorClusterStateTransitionEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull previousState;
+@property (nonatomic, copy, getter=getNewState) NSNumber * _Nonnull newState;
+@property (nonatomic, copy) NSNumber * _Nonnull reason;
+@property (nonatomic, copy) NSNumber * _Nullable targetSoftwareVersion;
 
-@interface MTRPowerSourceClusterBatChargeFaultChangeType : NSObject
-@property (strong, nonatomic) NSArray * _Nonnull current;
-@property (strong, nonatomic) NSArray * _Nonnull previous;
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPowerSourceClusterBatFaultChangeType : NSObject
-@property (strong, nonatomic) NSArray * _Nonnull current;
-@property (strong, nonatomic) NSArray * _Nonnull previous;
-- (instancetype)init;
+@interface MTROtaSoftwareUpdateRequestorClusterVersionAppliedEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull softwareVersion;
+@property (nonatomic, copy) NSNumber * _Nonnull productID;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPowerSourceClusterWiredFaultChangeType : NSObject
-@property (strong, nonatomic) NSArray * _Nonnull current;
-@property (strong, nonatomic) NSArray * _Nonnull previous;
-- (instancetype)init;
+@interface MTROtaSoftwareUpdateRequestorClusterDownloadErrorEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull softwareVersion;
+@property (nonatomic, copy) NSNumber * _Nonnull bytesDownloaded;
+@property (nonatomic, copy) NSNumber * _Nullable progressPercent;
+@property (nonatomic, copy) NSNumber * _Nullable platformCode;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRGeneralCommissioningClusterBasicCommissioningInfo : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull failSafeExpiryLengthSeconds;
-@property (strong, nonatomic) NSNumber * _Nonnull maxCumulativeFailsafeSeconds;
-- (instancetype)init;
+@interface MTRPowerSourceClusterBatChargeFaultChangeType : NSObject <NSCopying>
+@property (nonatomic, copy) NSArray * _Nonnull current;
+@property (nonatomic, copy) NSArray * _Nonnull previous;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRNetworkCommissioningClusterNetworkInfo : NSObject
-@property (strong, nonatomic) NSData * _Nonnull networkID;
-@property (strong, nonatomic) NSNumber * _Nonnull connected;
-- (instancetype)init;
+@interface MTRPowerSourceClusterBatFaultChangeType : NSObject <NSCopying>
+@property (nonatomic, copy) NSArray * _Nonnull current;
+@property (nonatomic, copy) NSArray * _Nonnull previous;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRNetworkCommissioningClusterThreadInterfaceScanResult : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull panId;
-@property (strong, nonatomic) NSNumber * _Nonnull extendedPanId;
-@property (strong, nonatomic) NSString * _Nonnull networkName;
-@property (strong, nonatomic) NSNumber * _Nonnull channel;
-@property (strong, nonatomic) NSNumber * _Nonnull version;
-@property (strong, nonatomic) NSData * _Nonnull extendedAddress;
-@property (strong, nonatomic) NSNumber * _Nonnull rssi;
-@property (strong, nonatomic) NSNumber * _Nonnull lqi;
-- (instancetype)init;
+@interface MTRPowerSourceClusterWiredFaultChangeType : NSObject <NSCopying>
+@property (nonatomic, copy) NSArray * _Nonnull current;
+@property (nonatomic, copy) NSArray * _Nonnull previous;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRNetworkCommissioningClusterWiFiInterfaceScanResult : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull security;
-@property (strong, nonatomic) NSData * _Nonnull ssid;
-@property (strong, nonatomic) NSData * _Nonnull bssid;
-@property (strong, nonatomic) NSNumber * _Nonnull channel;
-@property (strong, nonatomic) NSNumber * _Nonnull wiFiBand;
-@property (strong, nonatomic) NSNumber * _Nonnull rssi;
-- (instancetype)init;
+@interface MTRGeneralCommissioningClusterBasicCommissioningInfo : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull failSafeExpiryLengthSeconds;
+@property (nonatomic, copy) NSNumber * _Nonnull maxCumulativeFailsafeSeconds;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRGeneralDiagnosticsClusterNetworkInterfaceType : NSObject
-@property (strong, nonatomic) NSString * _Nonnull name;
-@property (strong, nonatomic) NSNumber * _Nonnull isOperational;
-@property (strong, nonatomic) NSNumber * _Nullable offPremiseServicesReachableIPv4;
-@property (strong, nonatomic) NSNumber * _Nullable offPremiseServicesReachableIPv6;
-@property (strong, nonatomic) NSData * _Nonnull hardwareAddress;
-@property (strong, nonatomic) NSArray * _Nonnull iPv4Addresses;
-@property (strong, nonatomic) NSArray * _Nonnull iPv6Addresses;
-@property (strong, nonatomic) NSNumber * _Nonnull type;
-- (instancetype)init;
+@interface MTRNetworkCommissioningClusterNetworkInfo : NSObject <NSCopying>
+@property (nonatomic, copy) NSData * _Nonnull networkID;
+@property (nonatomic, copy) NSNumber * _Nonnull connected;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRGeneralDiagnosticsClusterHardwareFaultChangeEvent : NSObject
-@property (strong, nonatomic) NSArray * _Nonnull current;
-@property (strong, nonatomic) NSArray * _Nonnull previous;
-@end
+@interface MTRNetworkCommissioningClusterThreadInterfaceScanResult : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull panId;
+@property (nonatomic, copy) NSNumber * _Nonnull extendedPanId;
+@property (nonatomic, copy) NSString * _Nonnull networkName;
+@property (nonatomic, copy) NSNumber * _Nonnull channel;
+@property (nonatomic, copy) NSNumber * _Nonnull version;
+@property (nonatomic, copy) NSData * _Nonnull extendedAddress;
+@property (nonatomic, copy) NSNumber * _Nonnull rssi;
+@property (nonatomic, copy) NSNumber * _Nonnull lqi;
 
-@interface MTRGeneralDiagnosticsClusterRadioFaultChangeEvent : NSObject
-@property (strong, nonatomic) NSArray * _Nonnull current;
-@property (strong, nonatomic) NSArray * _Nonnull previous;
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRGeneralDiagnosticsClusterNetworkFaultChangeEvent : NSObject
-@property (strong, nonatomic) NSArray * _Nonnull current;
-@property (strong, nonatomic) NSArray * _Nonnull previous;
-@end
+@interface MTRNetworkCommissioningClusterWiFiInterfaceScanResult : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull security;
+@property (nonatomic, copy) NSData * _Nonnull ssid;
+@property (nonatomic, copy) NSData * _Nonnull bssid;
+@property (nonatomic, copy) NSNumber * _Nonnull channel;
+@property (nonatomic, copy) NSNumber * _Nonnull wiFiBand;
+@property (nonatomic, copy) NSNumber * _Nonnull rssi;
 
-@interface MTRGeneralDiagnosticsClusterBootReasonEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull bootReason;
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRSoftwareDiagnosticsClusterThreadMetrics : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull id;
-@property (strong, nonatomic) NSString * _Nullable name;
-@property (strong, nonatomic) NSNumber * _Nullable stackFreeCurrent;
-@property (strong, nonatomic) NSNumber * _Nullable stackFreeMinimum;
-@property (strong, nonatomic) NSNumber * _Nullable stackSize;
-- (instancetype)init;
+@interface MTRGeneralDiagnosticsClusterNetworkInterfaceType : NSObject <NSCopying>
+@property (nonatomic, copy) NSString * _Nonnull name;
+@property (nonatomic, copy) NSNumber * _Nonnull isOperational;
+@property (nonatomic, copy) NSNumber * _Nullable offPremiseServicesReachableIPv4;
+@property (nonatomic, copy) NSNumber * _Nullable offPremiseServicesReachableIPv6;
+@property (nonatomic, copy) NSData * _Nonnull hardwareAddress;
+@property (nonatomic, copy) NSArray * _Nonnull iPv4Addresses;
+@property (nonatomic, copy) NSArray * _Nonnull iPv6Addresses;
+@property (nonatomic, copy) NSNumber * _Nonnull type;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRSoftwareDiagnosticsClusterSoftwareFaultEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull id;
-@property (strong, nonatomic) NSString * _Nullable name;
-@property (strong, nonatomic) NSData * _Nullable faultRecording;
-@end
+@interface MTRGeneralDiagnosticsClusterHardwareFaultChangeEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSArray * _Nonnull current;
+@property (nonatomic, copy) NSArray * _Nonnull previous;
 
-@interface MTRThreadNetworkDiagnosticsClusterNeighborTable : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull extAddress;
-@property (strong, nonatomic) NSNumber * _Nonnull age;
-@property (strong, nonatomic) NSNumber * _Nonnull rloc16;
-@property (strong, nonatomic) NSNumber * _Nonnull linkFrameCounter;
-@property (strong, nonatomic) NSNumber * _Nonnull mleFrameCounter;
-@property (strong, nonatomic) NSNumber * _Nonnull lqi;
-@property (strong, nonatomic) NSNumber * _Nullable averageRssi;
-@property (strong, nonatomic) NSNumber * _Nullable lastRssi;
-@property (strong, nonatomic) NSNumber * _Nonnull frameErrorRate;
-@property (strong, nonatomic) NSNumber * _Nonnull messageErrorRate;
-@property (strong, nonatomic) NSNumber * _Nonnull rxOnWhenIdle;
-@property (strong, nonatomic) NSNumber * _Nonnull fullThreadDevice;
-@property (strong, nonatomic) NSNumber * _Nonnull fullNetworkData;
-@property (strong, nonatomic) NSNumber * _Nonnull isChild;
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRThreadNetworkDiagnosticsClusterOperationalDatasetComponents : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull activeTimestampPresent;
-@property (strong, nonatomic) NSNumber * _Nonnull pendingTimestampPresent;
-@property (strong, nonatomic) NSNumber * _Nonnull masterKeyPresent;
-@property (strong, nonatomic) NSNumber * _Nonnull networkNamePresent;
-@property (strong, nonatomic) NSNumber * _Nonnull extendedPanIdPresent;
-@property (strong, nonatomic) NSNumber * _Nonnull meshLocalPrefixPresent;
-@property (strong, nonatomic) NSNumber * _Nonnull delayPresent;
-@property (strong, nonatomic) NSNumber * _Nonnull panIdPresent;
-@property (strong, nonatomic) NSNumber * _Nonnull channelPresent;
-@property (strong, nonatomic) NSNumber * _Nonnull pskcPresent;
-@property (strong, nonatomic) NSNumber * _Nonnull securityPolicyPresent;
-@property (strong, nonatomic) NSNumber * _Nonnull channelMaskPresent;
-- (instancetype)init;
+@interface MTRGeneralDiagnosticsClusterRadioFaultChangeEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSArray * _Nonnull current;
+@property (nonatomic, copy) NSArray * _Nonnull previous;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRThreadNetworkDiagnosticsClusterRouteTable : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull extAddress;
-@property (strong, nonatomic) NSNumber * _Nonnull rloc16;
-@property (strong, nonatomic) NSNumber * _Nonnull routerId;
-@property (strong, nonatomic) NSNumber * _Nonnull nextHop;
-@property (strong, nonatomic) NSNumber * _Nonnull pathCost;
-@property (strong, nonatomic) NSNumber * _Nonnull lqiIn;
-@property (strong, nonatomic) NSNumber * _Nonnull lqiOut;
-@property (strong, nonatomic) NSNumber * _Nonnull age;
-@property (strong, nonatomic) NSNumber * _Nonnull allocated;
-@property (strong, nonatomic) NSNumber * _Nonnull linkEstablished;
-- (instancetype)init;
+@interface MTRGeneralDiagnosticsClusterNetworkFaultChangeEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSArray * _Nonnull current;
+@property (nonatomic, copy) NSArray * _Nonnull previous;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRThreadNetworkDiagnosticsClusterSecurityPolicy : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull rotationTime;
-@property (strong, nonatomic) NSNumber * _Nonnull flags;
-- (instancetype)init;
+@interface MTRGeneralDiagnosticsClusterBootReasonEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull bootReason;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRThreadNetworkDiagnosticsClusterConnectionStatusEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull connectionStatus;
-@end
+@interface MTRSoftwareDiagnosticsClusterThreadMetrics : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull id;
+@property (nonatomic, copy) NSString * _Nullable name;
+@property (nonatomic, copy) NSNumber * _Nullable stackFreeCurrent;
+@property (nonatomic, copy) NSNumber * _Nullable stackFreeMinimum;
+@property (nonatomic, copy) NSNumber * _Nullable stackSize;
 
-@interface MTRWiFiNetworkDiagnosticsClusterDisconnectionEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull reasonCode;
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRWiFiNetworkDiagnosticsClusterAssociationFailureEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull associationFailure;
-@property (strong, nonatomic) NSNumber * _Nonnull status;
-@end
+@interface MTRSoftwareDiagnosticsClusterSoftwareFaultEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull id;
+@property (nonatomic, copy) NSString * _Nullable name;
+@property (nonatomic, copy) NSData * _Nullable faultRecording;
 
-@interface MTRWiFiNetworkDiagnosticsClusterConnectionStatusEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull connectionStatus;
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRBridgedDeviceBasicClusterStartUpEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull softwareVersion;
-@end
+@interface MTRThreadNetworkDiagnosticsClusterNeighborTable : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull extAddress;
+@property (nonatomic, copy) NSNumber * _Nonnull age;
+@property (nonatomic, copy) NSNumber * _Nonnull rloc16;
+@property (nonatomic, copy) NSNumber * _Nonnull linkFrameCounter;
+@property (nonatomic, copy) NSNumber * _Nonnull mleFrameCounter;
+@property (nonatomic, copy) NSNumber * _Nonnull lqi;
+@property (nonatomic, copy) NSNumber * _Nullable averageRssi;
+@property (nonatomic, copy) NSNumber * _Nullable lastRssi;
+@property (nonatomic, copy) NSNumber * _Nonnull frameErrorRate;
+@property (nonatomic, copy) NSNumber * _Nonnull messageErrorRate;
+@property (nonatomic, copy) NSNumber * _Nonnull rxOnWhenIdle;
+@property (nonatomic, copy) NSNumber * _Nonnull fullThreadDevice;
+@property (nonatomic, copy) NSNumber * _Nonnull fullNetworkData;
+@property (nonatomic, copy) NSNumber * _Nonnull isChild;
 
-@interface MTRBridgedDeviceBasicClusterShutDownEvent : NSObject
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRBridgedDeviceBasicClusterLeaveEvent : NSObject
-@end
+@interface MTRThreadNetworkDiagnosticsClusterOperationalDatasetComponents : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull activeTimestampPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull pendingTimestampPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull masterKeyPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull networkNamePresent;
+@property (nonatomic, copy) NSNumber * _Nonnull extendedPanIdPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull meshLocalPrefixPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull delayPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull panIdPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull channelPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull pskcPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull securityPolicyPresent;
+@property (nonatomic, copy) NSNumber * _Nonnull channelMaskPresent;
 
-@interface MTRBridgedDeviceBasicClusterReachableChangedEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull reachableNewValue;
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRSwitchClusterSwitchLatchedEvent : NSObject
-@property (strong, nonatomic, getter=getNewPosition) NSNumber * _Nonnull newPosition;
-@end
+@interface MTRThreadNetworkDiagnosticsClusterRouteTable : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull extAddress;
+@property (nonatomic, copy) NSNumber * _Nonnull rloc16;
+@property (nonatomic, copy) NSNumber * _Nonnull routerId;
+@property (nonatomic, copy) NSNumber * _Nonnull nextHop;
+@property (nonatomic, copy) NSNumber * _Nonnull pathCost;
+@property (nonatomic, copy) NSNumber * _Nonnull lqiIn;
+@property (nonatomic, copy) NSNumber * _Nonnull lqiOut;
+@property (nonatomic, copy) NSNumber * _Nonnull age;
+@property (nonatomic, copy) NSNumber * _Nonnull allocated;
+@property (nonatomic, copy) NSNumber * _Nonnull linkEstablished;
 
-@interface MTRSwitchClusterInitialPressEvent : NSObject
-@property (strong, nonatomic, getter=getNewPosition) NSNumber * _Nonnull newPosition;
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRSwitchClusterLongPressEvent : NSObject
-@property (strong, nonatomic, getter=getNewPosition) NSNumber * _Nonnull newPosition;
-@end
+@interface MTRThreadNetworkDiagnosticsClusterSecurityPolicy : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull rotationTime;
+@property (nonatomic, copy) NSNumber * _Nonnull flags;
 
-@interface MTRSwitchClusterShortReleaseEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull previousPosition;
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRSwitchClusterLongReleaseEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull previousPosition;
-@end
+@interface MTRThreadNetworkDiagnosticsClusterConnectionStatusEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull connectionStatus;
 
-@interface MTRSwitchClusterMultiPressOngoingEvent : NSObject
-@property (strong, nonatomic, getter=getNewPosition) NSNumber * _Nonnull newPosition;
-@property (strong, nonatomic) NSNumber * _Nonnull currentNumberOfPressesCounted;
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRSwitchClusterMultiPressCompleteEvent : NSObject
-@property (strong, nonatomic, getter=getNewPosition) NSNumber * _Nonnull newPosition;
-@property (strong, nonatomic) NSNumber * _Nonnull totalNumberOfPressesCounted;
-@end
+@interface MTRThreadNetworkDiagnosticsClusterNetworkFaultChangeEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSArray * _Nonnull current;
+@property (nonatomic, copy) NSArray * _Nonnull previous;
 
-@interface MTROperationalCredentialsClusterFabricDescriptor : NSObject
-@property (strong, nonatomic) NSData * _Nonnull rootPublicKey;
-@property (strong, nonatomic) NSNumber * _Nonnull vendorId;
-@property (strong, nonatomic) NSNumber * _Nonnull fabricId;
-@property (strong, nonatomic) NSNumber * _Nonnull nodeId;
-@property (strong, nonatomic) NSString * _Nonnull label;
-@property (strong, nonatomic) NSNumber * _Nonnull fabricIndex;
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTROperationalCredentialsClusterNOCStruct : NSObject
-@property (strong, nonatomic) NSData * _Nonnull noc;
-@property (strong, nonatomic) NSData * _Nullable icac;
-@property (strong, nonatomic) NSNumber * _Nonnull fabricIndex;
-- (instancetype)init;
+@interface MTRWiFiNetworkDiagnosticsClusterDisconnectionEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull reasonCode;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRGroupKeyManagementClusterGroupInfoMapStruct : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
-@property (strong, nonatomic) NSArray * _Nonnull endpoints;
-@property (strong, nonatomic) NSString * _Nullable groupName;
-@property (strong, nonatomic) NSNumber * _Nonnull fabricIndex;
-- (instancetype)init;
+@interface MTRWiFiNetworkDiagnosticsClusterAssociationFailureEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull associationFailure;
+@property (nonatomic, copy) NSNumber * _Nonnull status;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRGroupKeyManagementClusterGroupKeyMapStruct : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull groupId;
-@property (strong, nonatomic) NSNumber * _Nonnull groupKeySetID;
-@property (strong, nonatomic) NSNumber * _Nonnull fabricIndex;
-- (instancetype)init;
+@interface MTRWiFiNetworkDiagnosticsClusterConnectionStatusEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull connectionStatus;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRGroupKeyManagementClusterGroupKeySetStruct : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull groupKeySetID;
-@property (strong, nonatomic) NSNumber * _Nonnull groupKeySecurityPolicy;
-@property (strong, nonatomic) NSData * _Nullable epochKey0;
-@property (strong, nonatomic) NSNumber * _Nullable epochStartTime0;
-@property (strong, nonatomic) NSData * _Nullable epochKey1;
-@property (strong, nonatomic) NSNumber * _Nullable epochStartTime1;
-@property (strong, nonatomic) NSData * _Nullable epochKey2;
-@property (strong, nonatomic) NSNumber * _Nullable epochStartTime2;
-- (instancetype)init;
+@interface MTRTimeSynchronizationClusterDstOffsetType : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull offset;
+@property (nonatomic, copy) NSNumber * _Nonnull validStarting;
+@property (nonatomic, copy) NSNumber * _Nonnull validUntil;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRFixedLabelClusterLabelStruct : NSObject
-@property (strong, nonatomic) NSString * _Nonnull label;
-@property (strong, nonatomic) NSString * _Nonnull value;
-- (instancetype)init;
+@interface MTRTimeSynchronizationClusterTimeZoneType : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull offset;
+@property (nonatomic, copy) NSNumber * _Nonnull validAt;
+@property (nonatomic, copy) NSString * _Nullable name;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRUserLabelClusterLabelStruct : NSObject
-@property (strong, nonatomic) NSString * _Nonnull label;
-@property (strong, nonatomic) NSString * _Nonnull value;
-- (instancetype)init;
+@interface MTRBridgedDeviceBasicClusterStartUpEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull softwareVersion;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRBooleanStateClusterStateChangeEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull stateValue;
-@end
+@interface MTRBridgedDeviceBasicClusterShutDownEvent : NSObject <NSCopying>
 
-@interface MTRModeSelectClusterSemanticTag : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull mfgCode;
-@property (strong, nonatomic) NSNumber * _Nonnull value;
 - (instancetype)init;
-
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRModeSelectClusterModeOptionStruct : NSObject
-@property (strong, nonatomic) NSString * _Nonnull label;
-@property (strong, nonatomic) NSNumber * _Nonnull mode;
-@property (strong, nonatomic) NSArray * _Nonnull semanticTags;
-- (instancetype)init;
+@interface MTRBridgedDeviceBasicClusterLeaveEvent : NSObject <NSCopying>
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRDoorLockClusterDlCredential : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull credentialType;
-@property (strong, nonatomic) NSNumber * _Nonnull credentialIndex;
-- (instancetype)init;
+@interface MTRBridgedDeviceBasicClusterReachableChangedEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull reachableNewValue;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRDoorLockClusterDoorLockAlarmEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull alarmCode;
-@end
+@interface MTRSwitchClusterSwitchLatchedEvent : NSObject <NSCopying>
+@property (nonatomic, copy, getter=getNewPosition) NSNumber * _Nonnull newPosition;
 
-@interface MTRDoorLockClusterDoorStateChangeEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull doorState;
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRDoorLockClusterLockOperationEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull lockOperationType;
-@property (strong, nonatomic) NSNumber * _Nonnull operationSource;
-@property (strong, nonatomic) NSNumber * _Nullable userIndex;
-@property (strong, nonatomic) NSNumber * _Nullable fabricIndex;
-@property (strong, nonatomic) NSNumber * _Nullable sourceNode;
-@property (strong, nonatomic) NSArray * _Nullable credentials;
-@end
+@interface MTRSwitchClusterInitialPressEvent : NSObject <NSCopying>
+@property (nonatomic, copy, getter=getNewPosition) NSNumber * _Nonnull newPosition;
 
-@interface MTRDoorLockClusterLockOperationErrorEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull lockOperationType;
-@property (strong, nonatomic) NSNumber * _Nonnull operationSource;
-@property (strong, nonatomic) NSNumber * _Nonnull operationError;
-@property (strong, nonatomic) NSNumber * _Nullable userIndex;
-@property (strong, nonatomic) NSNumber * _Nullable fabricIndex;
-@property (strong, nonatomic) NSNumber * _Nullable sourceNode;
-@property (strong, nonatomic) NSArray * _Nullable credentials;
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRDoorLockClusterLockUserChangeEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull lockDataType;
-@property (strong, nonatomic) NSNumber * _Nonnull dataOperationType;
-@property (strong, nonatomic) NSNumber * _Nonnull operationSource;
-@property (strong, nonatomic) NSNumber * _Nullable userIndex;
-@property (strong, nonatomic) NSNumber * _Nullable fabricIndex;
-@property (strong, nonatomic) NSNumber * _Nullable sourceNode;
-@property (strong, nonatomic) NSNumber * _Nullable dataIndex;
-@end
+@interface MTRSwitchClusterLongPressEvent : NSObject <NSCopying>
+@property (nonatomic, copy, getter=getNewPosition) NSNumber * _Nonnull newPosition;
 
-@interface MTRPumpConfigurationAndControlClusterSupplyVoltageLowEvent : NSObject
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPumpConfigurationAndControlClusterSupplyVoltageHighEvent : NSObject
-@end
+@interface MTRSwitchClusterShortReleaseEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull previousPosition;
 
-@interface MTRPumpConfigurationAndControlClusterPowerMissingPhaseEvent : NSObject
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPumpConfigurationAndControlClusterSystemPressureLowEvent : NSObject
-@end
+@interface MTRSwitchClusterLongReleaseEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull previousPosition;
 
-@interface MTRPumpConfigurationAndControlClusterSystemPressureHighEvent : NSObject
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPumpConfigurationAndControlClusterDryRunningEvent : NSObject
+@interface MTRSwitchClusterMultiPressOngoingEvent : NSObject <NSCopying>
+@property (nonatomic, copy, getter=getNewPosition) NSNumber * _Nonnull newPosition;
+@property (nonatomic, copy) NSNumber * _Nonnull currentNumberOfPressesCounted;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPumpConfigurationAndControlClusterMotorTemperatureHighEvent : NSObject
+@interface MTRSwitchClusterMultiPressCompleteEvent : NSObject <NSCopying>
+@property (nonatomic, copy, getter=getNewPosition) NSNumber * _Nonnull newPosition;
+@property (nonatomic, copy) NSNumber * _Nonnull totalNumberOfPressesCounted;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPumpConfigurationAndControlClusterPumpMotorFatalFailureEvent : NSObject
+@interface MTROperationalCredentialsClusterFabricDescriptor : NSObject <NSCopying>
+@property (nonatomic, copy) NSData * _Nonnull rootPublicKey;
+@property (nonatomic, copy) NSNumber * _Nonnull vendorId;
+@property (nonatomic, copy) NSNumber * _Nonnull fabricId;
+@property (nonatomic, copy) NSNumber * _Nonnull nodeId;
+@property (nonatomic, copy) NSString * _Nonnull label;
+@property (nonatomic, copy) NSNumber * _Nonnull fabricIndex;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPumpConfigurationAndControlClusterElectronicTemperatureHighEvent : NSObject
+@interface MTROperationalCredentialsClusterNOCStruct : NSObject <NSCopying>
+@property (nonatomic, copy) NSData * _Nonnull noc;
+@property (nonatomic, copy) NSData * _Nullable icac;
+@property (nonatomic, copy) NSNumber * _Nonnull fabricIndex;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPumpConfigurationAndControlClusterPumpBlockedEvent : NSObject
+@interface MTRGroupKeyManagementClusterGroupInfoMapStruct : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSArray * _Nonnull endpoints;
+@property (nonatomic, copy) NSString * _Nullable groupName;
+@property (nonatomic, copy) NSNumber * _Nonnull fabricIndex;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPumpConfigurationAndControlClusterSensorFailureEvent : NSObject
+@interface MTRGroupKeyManagementClusterGroupKeyMapStruct : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull groupId;
+@property (nonatomic, copy) NSNumber * _Nonnull groupKeySetID;
+@property (nonatomic, copy) NSNumber * _Nonnull fabricIndex;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPumpConfigurationAndControlClusterElectronicNonFatalFailureEvent : NSObject
+@interface MTRGroupKeyManagementClusterGroupKeySetStruct : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull groupKeySetID;
+@property (nonatomic, copy) NSNumber * _Nonnull groupKeySecurityPolicy;
+@property (nonatomic, copy) NSData * _Nullable epochKey0;
+@property (nonatomic, copy) NSNumber * _Nullable epochStartTime0;
+@property (nonatomic, copy) NSData * _Nullable epochKey1;
+@property (nonatomic, copy) NSNumber * _Nullable epochStartTime1;
+@property (nonatomic, copy) NSData * _Nullable epochKey2;
+@property (nonatomic, copy) NSNumber * _Nullable epochStartTime2;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPumpConfigurationAndControlClusterElectronicFatalFailureEvent : NSObject
+@interface MTRFixedLabelClusterLabelStruct : NSObject <NSCopying>
+@property (nonatomic, copy) NSString * _Nonnull label;
+@property (nonatomic, copy) NSString * _Nonnull value;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPumpConfigurationAndControlClusterGeneralFaultEvent : NSObject
+@interface MTRUserLabelClusterLabelStruct : NSObject <NSCopying>
+@property (nonatomic, copy) NSString * _Nonnull label;
+@property (nonatomic, copy) NSString * _Nonnull value;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPumpConfigurationAndControlClusterLeakageEvent : NSObject
+@interface MTRBooleanStateClusterStateChangeEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull stateValue;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPumpConfigurationAndControlClusterAirDetectionEvent : NSObject
+@interface MTRModeSelectClusterSemanticTag : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull mfgCode;
+@property (nonatomic, copy) NSNumber * _Nonnull value;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRPumpConfigurationAndControlClusterTurbineOperationEvent : NSObject
+@interface MTRModeSelectClusterModeOptionStruct : NSObject <NSCopying>
+@property (nonatomic, copy) NSString * _Nonnull label;
+@property (nonatomic, copy) NSNumber * _Nonnull mode;
+@property (nonatomic, copy) NSArray * _Nonnull semanticTags;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRThermostatClusterThermostatScheduleTransition : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull transitionTime;
-@property (strong, nonatomic) NSNumber * _Nullable heatSetpoint;
-@property (strong, nonatomic) NSNumber * _Nullable coolSetpoint;
+@interface MTRDoorLockClusterDlCredential : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull credentialType;
+@property (nonatomic, copy) NSNumber * _Nonnull credentialIndex;
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
 
+@interface MTRDoorLockClusterDoorLockAlarmEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull alarmCode;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRChannelClusterChannelInfo : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull majorNumber;
-@property (strong, nonatomic) NSNumber * _Nonnull minorNumber;
-@property (strong, nonatomic) NSString * _Nullable name;
-@property (strong, nonatomic) NSString * _Nullable callSign;
-@property (strong, nonatomic) NSString * _Nullable affiliateCallSign;
+@interface MTRDoorLockClusterDoorStateChangeEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull doorState;
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
 
+@interface MTRDoorLockClusterLockOperationEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull lockOperationType;
+@property (nonatomic, copy) NSNumber * _Nonnull operationSource;
+@property (nonatomic, copy) NSNumber * _Nullable userIndex;
+@property (nonatomic, copy) NSNumber * _Nullable fabricIndex;
+@property (nonatomic, copy) NSNumber * _Nullable sourceNode;
+@property (nonatomic, copy) NSArray * _Nullable credentials;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRChannelClusterLineupInfo : NSObject
-@property (strong, nonatomic) NSString * _Nonnull operatorName;
-@property (strong, nonatomic) NSString * _Nullable lineupName;
-@property (strong, nonatomic) NSString * _Nullable postalCode;
-@property (strong, nonatomic) NSNumber * _Nonnull lineupInfoType;
+@interface MTRDoorLockClusterLockOperationErrorEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull lockOperationType;
+@property (nonatomic, copy) NSNumber * _Nonnull operationSource;
+@property (nonatomic, copy) NSNumber * _Nonnull operationError;
+@property (nonatomic, copy) NSNumber * _Nullable userIndex;
+@property (nonatomic, copy) NSNumber * _Nullable fabricIndex;
+@property (nonatomic, copy) NSNumber * _Nullable sourceNode;
+@property (nonatomic, copy) NSArray * _Nullable credentials;
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
+
+@interface MTRDoorLockClusterLockUserChangeEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull lockDataType;
+@property (nonatomic, copy) NSNumber * _Nonnull dataOperationType;
+@property (nonatomic, copy) NSNumber * _Nonnull operationSource;
+@property (nonatomic, copy) NSNumber * _Nullable userIndex;
+@property (nonatomic, copy) NSNumber * _Nullable fabricIndex;
+@property (nonatomic, copy) NSNumber * _Nullable sourceNode;
+@property (nonatomic, copy) NSNumber * _Nullable dataIndex;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRTargetNavigatorClusterTargetInfo : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull identifier;
-@property (strong, nonatomic) NSString * _Nonnull name;
+@interface MTRPumpConfigurationAndControlClusterSupplyVoltageLowEvent : NSObject <NSCopying>
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
+
+@interface MTRPumpConfigurationAndControlClusterSupplyVoltageHighEvent : NSObject <NSCopying>
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRMediaPlaybackClusterPlaybackPosition : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull updatedAt;
-@property (strong, nonatomic) NSNumber * _Nullable position;
+@interface MTRPumpConfigurationAndControlClusterPowerMissingPhaseEvent : NSObject <NSCopying>
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
+
+@interface MTRPumpConfigurationAndControlClusterSystemPressureLowEvent : NSObject <NSCopying>
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRMediaInputClusterInputInfo : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull index;
-@property (strong, nonatomic) NSNumber * _Nonnull inputType;
-@property (strong, nonatomic) NSString * _Nonnull name;
-@property (strong, nonatomic) NSString * _Nonnull descriptionString;
+@interface MTRPumpConfigurationAndControlClusterSystemPressureHighEvent : NSObject <NSCopying>
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
+
+@interface MTRPumpConfigurationAndControlClusterDryRunningEvent : NSObject <NSCopying>
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRContentLauncherClusterDimension : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull width;
-@property (strong, nonatomic) NSNumber * _Nonnull height;
-@property (strong, nonatomic) NSNumber * _Nonnull metric;
+@interface MTRPumpConfigurationAndControlClusterMotorTemperatureHighEvent : NSObject <NSCopying>
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
 
+@interface MTRPumpConfigurationAndControlClusterPumpMotorFatalFailureEvent : NSObject <NSCopying>
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRContentLauncherClusterAdditionalInfo : NSObject
-@property (strong, nonatomic) NSString * _Nonnull name;
-@property (strong, nonatomic) NSString * _Nonnull value;
+@interface MTRPumpConfigurationAndControlClusterElectronicTemperatureHighEvent : NSObject <NSCopying>
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
+
+@interface MTRPumpConfigurationAndControlClusterPumpBlockedEvent : NSObject <NSCopying>
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRContentLauncherClusterParameter : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull type;
-@property (strong, nonatomic) NSString * _Nonnull value;
-@property (strong, nonatomic) NSArray * _Nullable externalIDList;
+@interface MTRPumpConfigurationAndControlClusterSensorFailureEvent : NSObject <NSCopying>
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
+
+@interface MTRPumpConfigurationAndControlClusterElectronicNonFatalFailureEvent : NSObject <NSCopying>
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRContentLauncherClusterContentSearch : NSObject
-@property (strong, nonatomic) NSArray * _Nonnull parameterList;
+@interface MTRPumpConfigurationAndControlClusterElectronicFatalFailureEvent : NSObject <NSCopying>
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
 
+@interface MTRPumpConfigurationAndControlClusterGeneralFaultEvent : NSObject <NSCopying>
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRContentLauncherClusterStyleInformation : NSObject
-@property (strong, nonatomic) NSString * _Nullable imageUrl;
-@property (strong, nonatomic) NSString * _Nullable color;
-@property (strong, nonatomic) MTRContentLauncherClusterDimension * _Nullable size;
+@interface MTRPumpConfigurationAndControlClusterLeakageEvent : NSObject <NSCopying>
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
 
+@interface MTRPumpConfigurationAndControlClusterAirDetectionEvent : NSObject <NSCopying>
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRContentLauncherClusterBrandingInformation : NSObject
-@property (strong, nonatomic) NSString * _Nonnull providerName;
-@property (strong, nonatomic) MTRContentLauncherClusterStyleInformation * _Nullable background;
-@property (strong, nonatomic) MTRContentLauncherClusterStyleInformation * _Nullable logo;
-@property (strong, nonatomic) MTRContentLauncherClusterStyleInformation * _Nullable progressBar;
-@property (strong, nonatomic) MTRContentLauncherClusterStyleInformation * _Nullable splash;
-@property (strong, nonatomic) MTRContentLauncherClusterStyleInformation * _Nullable waterMark;
+@interface MTRPumpConfigurationAndControlClusterTurbineOperationEvent : NSObject <NSCopying>
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
 
+@interface MTRThermostatClusterThermostatScheduleTransition : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull transitionTime;
+@property (nonatomic, copy) NSNumber * _Nullable heatSetpoint;
+@property (nonatomic, copy) NSNumber * _Nullable coolSetpoint;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRAudioOutputClusterOutputInfo : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull index;
-@property (strong, nonatomic) NSNumber * _Nonnull outputType;
-@property (strong, nonatomic) NSString * _Nonnull name;
+@interface MTRChannelClusterChannelInfo : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull majorNumber;
+@property (nonatomic, copy) NSNumber * _Nonnull minorNumber;
+@property (nonatomic, copy) NSString * _Nullable name;
+@property (nonatomic, copy) NSString * _Nullable callSign;
+@property (nonatomic, copy) NSString * _Nullable affiliateCallSign;
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
 
+@interface MTRChannelClusterLineupInfo : NSObject <NSCopying>
+@property (nonatomic, copy) NSString * _Nonnull operatorName;
+@property (nonatomic, copy) NSString * _Nullable lineupName;
+@property (nonatomic, copy) NSString * _Nullable postalCode;
+@property (nonatomic, copy) NSNumber * _Nonnull lineupInfoType;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRApplicationLauncherClusterApplication : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull catalogVendorId;
-@property (strong, nonatomic) NSString * _Nonnull applicationId;
+@interface MTRTargetNavigatorClusterTargetInfo : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull identifier;
+@property (nonatomic, copy) NSString * _Nonnull name;
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
+
+@interface MTRMediaPlaybackClusterPlaybackPosition : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull updatedAt;
+@property (nonatomic, copy) NSNumber * _Nullable position;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRApplicationLauncherClusterApplicationEP : NSObject
-@property (strong, nonatomic) MTRApplicationLauncherClusterApplication * _Nonnull application;
-@property (strong, nonatomic) NSNumber * _Nullable endpoint;
+@interface MTRMediaInputClusterInputInfo : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull index;
+@property (nonatomic, copy) NSNumber * _Nonnull inputType;
+@property (nonatomic, copy) NSString * _Nonnull name;
+@property (nonatomic, copy) NSString * _Nonnull descriptionString;
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
+
+@interface MTRContentLauncherClusterDimension : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull width;
+@property (nonatomic, copy) NSNumber * _Nonnull height;
+@property (nonatomic, copy) NSNumber * _Nonnull metric;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRApplicationBasicClusterApplicationBasicApplication : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull catalogVendorId;
-@property (strong, nonatomic) NSString * _Nonnull applicationId;
+@interface MTRContentLauncherClusterAdditionalInfo : NSObject <NSCopying>
+@property (nonatomic, copy) NSString * _Nonnull name;
+@property (nonatomic, copy) NSString * _Nonnull value;
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
 
+@interface MTRContentLauncherClusterParameter : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull type;
+@property (nonatomic, copy) NSString * _Nonnull value;
+@property (nonatomic, copy) NSArray * _Nullable externalIDList;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRTestClusterClusterSimpleStruct : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull a;
-@property (strong, nonatomic) NSNumber * _Nonnull b;
-@property (strong, nonatomic) NSNumber * _Nonnull c;
-@property (strong, nonatomic) NSData * _Nonnull d;
-@property (strong, nonatomic) NSString * _Nonnull e;
-@property (strong, nonatomic) NSNumber * _Nonnull f;
-@property (strong, nonatomic) NSNumber * _Nonnull g;
-@property (strong, nonatomic) NSNumber * _Nonnull h;
+@interface MTRContentLauncherClusterContentSearch : NSObject <NSCopying>
+@property (nonatomic, copy) NSArray * _Nonnull parameterList;
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
+
+@interface MTRContentLauncherClusterStyleInformation : NSObject <NSCopying>
+@property (nonatomic, copy) NSString * _Nullable imageUrl;
+@property (nonatomic, copy) NSString * _Nullable color;
+@property (nonatomic, copy) MTRContentLauncherClusterDimension * _Nullable size;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRTestClusterClusterTestFabricScoped : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull fabricSensitiveInt8u;
-@property (strong, nonatomic) NSNumber * _Nullable optionalFabricSensitiveInt8u;
-@property (strong, nonatomic) NSNumber * _Nullable nullableFabricSensitiveInt8u;
-@property (strong, nonatomic) NSNumber * _Nullable nullableOptionalFabricSensitiveInt8u;
-@property (strong, nonatomic) NSString * _Nonnull fabricSensitiveCharString;
-@property (strong, nonatomic) MTRTestClusterClusterSimpleStruct * _Nonnull fabricSensitiveStruct;
-@property (strong, nonatomic) NSArray * _Nonnull fabricSensitiveInt8uList;
-@property (strong, nonatomic) NSNumber * _Nonnull fabricIndex;
+@interface MTRContentLauncherClusterBrandingInformation : NSObject <NSCopying>
+@property (nonatomic, copy) NSString * _Nonnull providerName;
+@property (nonatomic, copy) MTRContentLauncherClusterStyleInformation * _Nullable background;
+@property (nonatomic, copy) MTRContentLauncherClusterStyleInformation * _Nullable logo;
+@property (nonatomic, copy) MTRContentLauncherClusterStyleInformation * _Nullable progressBar;
+@property (nonatomic, copy) MTRContentLauncherClusterStyleInformation * _Nullable splash;
+@property (nonatomic, copy) MTRContentLauncherClusterStyleInformation * _Nullable waterMark;
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
+
+@interface MTRAudioOutputClusterOutputInfo : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull index;
+@property (nonatomic, copy) NSNumber * _Nonnull outputType;
+@property (nonatomic, copy) NSString * _Nonnull name;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRTestClusterClusterNullablesAndOptionalsStruct : NSObject
-@property (strong, nonatomic) NSNumber * _Nullable nullableInt;
-@property (strong, nonatomic) NSNumber * _Nullable optionalInt;
-@property (strong, nonatomic) NSNumber * _Nullable nullableOptionalInt;
-@property (strong, nonatomic) NSString * _Nullable nullableString;
-@property (strong, nonatomic) NSString * _Nullable optionalString;
-@property (strong, nonatomic) NSString * _Nullable nullableOptionalString;
-@property (strong, nonatomic) MTRTestClusterClusterSimpleStruct * _Nullable nullableStruct;
-@property (strong, nonatomic) MTRTestClusterClusterSimpleStruct * _Nullable optionalStruct;
-@property (strong, nonatomic) MTRTestClusterClusterSimpleStruct * _Nullable nullableOptionalStruct;
-@property (strong, nonatomic) NSArray * _Nullable nullableList;
-@property (strong, nonatomic) NSArray * _Nullable optionalList;
-@property (strong, nonatomic) NSArray * _Nullable nullableOptionalList;
+@interface MTRApplicationLauncherClusterApplication : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull catalogVendorId;
+@property (nonatomic, copy) NSString * _Nonnull applicationId;
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
+
+@interface MTRApplicationLauncherClusterApplicationEP : NSObject <NSCopying>
+@property (nonatomic, copy) MTRApplicationLauncherClusterApplication * _Nonnull application;
+@property (nonatomic, copy) NSNumber * _Nullable endpoint;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRTestClusterClusterNestedStruct : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull a;
-@property (strong, nonatomic) NSNumber * _Nonnull b;
-@property (strong, nonatomic) MTRTestClusterClusterSimpleStruct * _Nonnull c;
+@interface MTRApplicationBasicClusterApplicationBasicApplication : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull catalogVendorId;
+@property (nonatomic, copy) NSString * _Nonnull applicationId;
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
+
+@interface MTRTestClusterClusterSimpleStruct : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull a;
+@property (nonatomic, copy) NSNumber * _Nonnull b;
+@property (nonatomic, copy) NSNumber * _Nonnull c;
+@property (nonatomic, copy) NSData * _Nonnull d;
+@property (nonatomic, copy) NSString * _Nonnull e;
+@property (nonatomic, copy) NSNumber * _Nonnull f;
+@property (nonatomic, copy) NSNumber * _Nonnull g;
+@property (nonatomic, copy) NSNumber * _Nonnull h;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRTestClusterClusterNestedStructList : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull a;
-@property (strong, nonatomic) NSNumber * _Nonnull b;
-@property (strong, nonatomic) MTRTestClusterClusterSimpleStruct * _Nonnull c;
-@property (strong, nonatomic) NSArray * _Nonnull d;
-@property (strong, nonatomic) NSArray * _Nonnull e;
-@property (strong, nonatomic) NSArray * _Nonnull f;
-@property (strong, nonatomic) NSArray * _Nonnull g;
+@interface MTRTestClusterClusterTestFabricScoped : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull fabricSensitiveInt8u;
+@property (nonatomic, copy) NSNumber * _Nullable optionalFabricSensitiveInt8u;
+@property (nonatomic, copy) NSNumber * _Nullable nullableFabricSensitiveInt8u;
+@property (nonatomic, copy) NSNumber * _Nullable nullableOptionalFabricSensitiveInt8u;
+@property (nonatomic, copy) NSString * _Nonnull fabricSensitiveCharString;
+@property (nonatomic, copy) MTRTestClusterClusterSimpleStruct * _Nonnull fabricSensitiveStruct;
+@property (nonatomic, copy) NSArray * _Nonnull fabricSensitiveInt8uList;
+@property (nonatomic, copy) NSNumber * _Nonnull fabricIndex;
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
 
+@interface MTRTestClusterClusterNullablesAndOptionalsStruct : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nullable nullableInt;
+@property (nonatomic, copy) NSNumber * _Nullable optionalInt;
+@property (nonatomic, copy) NSNumber * _Nullable nullableOptionalInt;
+@property (nonatomic, copy) NSString * _Nullable nullableString;
+@property (nonatomic, copy) NSString * _Nullable optionalString;
+@property (nonatomic, copy) NSString * _Nullable nullableOptionalString;
+@property (nonatomic, copy) MTRTestClusterClusterSimpleStruct * _Nullable nullableStruct;
+@property (nonatomic, copy) MTRTestClusterClusterSimpleStruct * _Nullable optionalStruct;
+@property (nonatomic, copy) MTRTestClusterClusterSimpleStruct * _Nullable nullableOptionalStruct;
+@property (nonatomic, copy) NSArray * _Nullable nullableList;
+@property (nonatomic, copy) NSArray * _Nullable optionalList;
+@property (nonatomic, copy) NSArray * _Nullable nullableOptionalList;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRTestClusterClusterDoubleNestedStructList : NSObject
-@property (strong, nonatomic) NSArray * _Nonnull a;
+@interface MTRTestClusterClusterNestedStruct : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull a;
+@property (nonatomic, copy) NSNumber * _Nonnull b;
+@property (nonatomic, copy) MTRTestClusterClusterSimpleStruct * _Nonnull c;
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
 
+@interface MTRTestClusterClusterNestedStructList : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull a;
+@property (nonatomic, copy) NSNumber * _Nonnull b;
+@property (nonatomic, copy) MTRTestClusterClusterSimpleStruct * _Nonnull c;
+@property (nonatomic, copy) NSArray * _Nonnull d;
+@property (nonatomic, copy) NSArray * _Nonnull e;
+@property (nonatomic, copy) NSArray * _Nonnull f;
+@property (nonatomic, copy) NSArray * _Nonnull g;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRTestClusterClusterTestListStructOctet : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull member1;
-@property (strong, nonatomic) NSData * _Nonnull member2;
+@interface MTRTestClusterClusterDoubleNestedStructList : NSObject <NSCopying>
+@property (nonatomic, copy) NSArray * _Nonnull a;
+
 - (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
+
+@interface MTRTestClusterClusterTestListStructOctet : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull member1;
+@property (nonatomic, copy) NSData * _Nonnull member2;
 
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRTestClusterClusterTestEventEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull arg1;
-@property (strong, nonatomic) NSNumber * _Nonnull arg2;
-@property (strong, nonatomic) NSNumber * _Nonnull arg3;
-@property (strong, nonatomic) MTRTestClusterClusterSimpleStruct * _Nonnull arg4;
-@property (strong, nonatomic) NSArray * _Nonnull arg5;
-@property (strong, nonatomic) NSArray * _Nonnull arg6;
+@interface MTRTestClusterClusterTestEventEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull arg1;
+@property (nonatomic, copy) NSNumber * _Nonnull arg2;
+@property (nonatomic, copy) NSNumber * _Nonnull arg3;
+@property (nonatomic, copy) MTRTestClusterClusterSimpleStruct * _Nonnull arg4;
+@property (nonatomic, copy) NSArray * _Nonnull arg5;
+@property (nonatomic, copy) NSArray * _Nonnull arg6;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
-@interface MTRTestClusterClusterTestFabricScopedEventEvent : NSObject
-@property (strong, nonatomic) NSNumber * _Nonnull arg1;
+@interface MTRTestClusterClusterTestFabricScopedEventEvent : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull fabricIndex;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/Matter.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/Matter.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/Matter.h	2022-07-29 14:42:19.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Matter.framework/Headers/Matter.h	2022-09-08 00:03:00.000000000 -0400
@@ -17,15 +17,18 @@
 
 #import <Foundation/Foundation.h>
 
+#import <Matter/MTRAsyncCallbackWorkQueue.h>
 #import <Matter/MTRAttributeCacheContainer.h>
 #import <Matter/MTRBaseClusters.h>
 #import <Matter/MTRBaseDevice.h>
 #import <Matter/MTRCertificates.h>
 #import <Matter/MTRCluster.h>
 #import <Matter/MTRClusterConstants.h>
+#import <Matter/MTRClusters.h>
 #import <Matter/MTRCommandPayloadsObjc.h>
 #import <Matter/MTRCommissioningParameters.h>
 #import <Matter/MTRControllerFactory.h>
+#import <Matter/MTRDevice.h>
 #import <Matter/MTRDeviceAttestationDelegate.h>
 #import <Matter/MTRDeviceController+XPC.h>
 #import <Matter/MTRDeviceController.h>
@@ -34,6 +37,7 @@
 #import <Matter/MTRError.h>
 #import <Matter/MTRKeypair.h>
 #import <Matter/MTRManualSetupPayloadParser.h>
+#import <Matter/MTROTAHeaderParser.h>
 #import <Matter/MTROTAProviderDelegate.h>
 #import <Matter/MTRPersistentStorageDelegate.h>
 #import <Matter/MTRQRCodeSetupPayloadParser.h>

```