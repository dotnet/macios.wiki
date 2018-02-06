#WatchKit.framework

``` diff
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKBackgroundTask.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKBackgroundTask.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKBackgroundTask.h	2018-01-11 13:18:04.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKBackgroundTask.h	2018-01-27 03:14:21.000000000 -0500
@@ -25,7 +25,8 @@
 
 WK_AVAILABLE_WATCHOS_ONLY(3.0)
 @interface WKRefreshBackgroundTask : NSObject
-@property (readonly, nullable) id<NSSecureCoding> userInfo;
+// starting in watchOS 4.3, userInfo can only contain collections and objects of the following types: NSArray, NSData, NSDate, NSDictionary, NSNull, NSNumber, NSSet, NSString, NSURL, or NSUUID
+@property (readonly, nullable) id<NSSecureCoding,NSObject> userInfo;
 
 - (void)setTaskCompleted   WK_DEPRECATED_WATCHOS(3_0, 4_0, "Use -setTaskCompletedWithSnapshot: instead, pass NO to duplicate existing behavior");
 
@@ -57,9 +58,10 @@
 // estimatedSnapshotExpiration      -      Date at which the snapshot should be scheduled for replacement.
 //                                         Use [NSDate distantFuture] if the snapshot doesn't need to be replaced.
 // userInfo                         -   Will be returned with the task that eventually runs
+// starting in watchOS 4.3, userInfo can only contain collections and objects of the following types: NSArray, NSData, NSDate, NSDictionary, NSNull, NSNumber, NSSet, NSString, NSURL, or NSUUID
 - (void)setTaskCompletedWithDefaultStateRestored:(BOOL)restoredDefaultState
                      estimatedSnapshotExpiration:(nullable NSDate *)estimatedSnapshotExpiration
-                                        userInfo:(nullable id<NSSecureCoding>)userInfo
+                                        userInfo:(nullable id<NSSecureCoding,NSObject>)userInfo
 NS_SWIFT_NAME(setTaskCompleted(restoredDefaultState:estimatedSnapshotExpiration:userInfo:));
 
 @end
@@ -76,10 +78,12 @@
 @interface WKExtension (WKBackgroundTasks)
 
 // there can only be one background refresh request at any given time. Scheduling a second request will cancel the previously scheduled request
-- (void)scheduleBackgroundRefreshWithPreferredDate:(NSDate *)preferredFireDate userInfo:(nullable id<NSSecureCoding>)userInfo scheduledCompletion:(void(^)(NSError * _Nullable error))scheduledCompletion WK_AVAILABLE_WATCHOS_ONLY(3.0);
+// starting in watchOS 4.3, userInfo can only contain collections and objects of the following types: NSArray, NSData, NSDate, NSDictionary, NSNull, NSNumber, NSSet, NSString, NSURL, or NSUUID
+- (void)scheduleBackgroundRefreshWithPreferredDate:(NSDate *)preferredFireDate userInfo:(nullable id<NSSecureCoding,NSObject>)userInfo scheduledCompletion:(void(^)(NSError * _Nullable error))scheduledCompletion WK_AVAILABLE_WATCHOS_ONLY(3.0);
 
 // there can only be one snapshot refresh request at any given time. Scheduling a second request will cancel the previously scheduled request
-- (void)scheduleSnapshotRefreshWithPreferredDate:(NSDate *)preferredFireDate userInfo:(nullable id<NSSecureCoding>)userInfo scheduledCompletion:(void(^)(NSError * _Nullable error))scheduledCompletion WK_AVAILABLE_WATCHOS_ONLY(3.0);
+// starting in watchOS 4.3, userInfo can only contain collections and objects of the following types: NSArray, NSData, NSDate, NSDictionary, NSNull, NSNumber, NSSet, NSString, NSURL, or NSUUID
+- (void)scheduleSnapshotRefreshWithPreferredDate:(NSDate *)preferredFireDate userInfo:(nullable id<NSSecureCoding,NSObject>)userInfo scheduledCompletion:(void(^)(NSError * _Nullable error))scheduledCompletion WK_AVAILABLE_WATCHOS_ONLY(3.0);
 
 @end
 

```