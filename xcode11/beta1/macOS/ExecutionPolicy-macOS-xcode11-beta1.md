# ExecutionPolicy.framework
https://github.com/xamarin/xamarin-macios/pull/6774

``` diff
diff -ruN /tmp/70810-24984ExecutionPolicy.framework/Headers/EPDeveloperTool.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExecutionPolicy.framework/Headers/EPDeveloperTool.h
--- /tmp/70810-24984ExecutionPolicy.framework/Headers/EPDeveloperTool.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExecutionPolicy.framework/Headers/EPDeveloperTool.h	2019-05-22 21:37:28.000000000 -0700
@@ -0,0 +1,46 @@
+//
+//  EPDeveloperTool.h
+//  ExecutionPolicy
+//
+#import <Foundation/Foundation.h>
+
+typedef NS_ENUM(NSInteger, EPDeveloperToolStatus) {
+    EPDeveloperToolStatusNotDetermined = 0,
+    EPDeveloperToolStatusRestricted,
+    EPDeveloperToolStatusDenied,
+    EPDeveloperToolStatusAuthorized,
+} API_AVAILABLE(macos(10.15));
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macos(10.15))
+@interface EPDeveloperTool : NSObject
+
+/*!
+ @method init
+ Initialization sets up the XPC connection backing most of the object's functionality.
+ The XPC connection remains for the lifecycle of the object, as deallocation is
+ required to trigger the teardown of the XPC connection.
+ */
+- (instancetype)init;
+
+/*!
+ @property authorizationStatus
+ The authorization status of the current process.
+
+ @return An EPDeveloperToolStatus indicating whether the current process has developer tool privileges.
+ */
+@property (readonly) EPDeveloperToolStatus authorizationStatus;
+
+/*!
+ @method requestDeveloperToolAccessWithCompletionHandler
+ Requests developer tool privileges.
+
+ @param handler A block called asynchronously with whether the privilege was granted.
+ */
+- (void)requestDeveloperToolAccessWithCompletionHandler:(void (^)(BOOL granted))handler;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984ExecutionPolicy.framework/Headers/EPErrors.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExecutionPolicy.framework/Headers/EPErrors.h
--- /tmp/70810-24984ExecutionPolicy.framework/Headers/EPErrors.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExecutionPolicy.framework/Headers/EPErrors.h	2019-05-22 21:37:28.000000000 -0700
@@ -0,0 +1,12 @@
+//
+//  EPErrors.h
+//  ExecutionPolicy
+//
+#import <Foundation/Foundation.h>
+
+extern NSErrorDomain const EPErrorDomain API_AVAILABLE(macos(10.15));
+
+typedef NS_ERROR_ENUM(EPErrorDomain, EPError) {
+    EPErrorGeneric = 1,
+    EPErrorNotADeveloperTool,
+} API_AVAILABLE(macos(10.15));
diff -ruN /tmp/70810-24984ExecutionPolicy.framework/Headers/ExecutionPolicy.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExecutionPolicy.framework/Headers/ExecutionPolicy.h
--- /tmp/70810-24984ExecutionPolicy.framework/Headers/ExecutionPolicy.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExecutionPolicy.framework/Headers/ExecutionPolicy.h	2019-05-22 21:37:28.000000000 -0700
@@ -0,0 +1,36 @@
+//
+//  ExecutionPolicy.h
+//  ExecutionPolicy
+//
+#import <Foundation/Foundation.h>
+
+#import "EPDeveloperTool.h"
+#import "EPErrors.h"
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macos(10.15))
+@interface EPExecutionPolicy : NSObject
+
+/*!
+ @method init
+ Initialization sets up the IPC resources required, allowing the caller to manage the initialization overhead.
+ */
+- (instancetype)init;
+
+/*!
+ @method addPolicyExceptionForURL
+ Creates a system-wide exception to bypass execution policy for the bundle or executable at
+ the given location.
+
+ @param url Location of the bundle or executable that requires an exception
+ @param error Upon failure, will contain an autoreleasing NSError indicating additional failure information
+
+ @return A BOOL indicating the policy exception was created successfully, with
+ any failures reported in the error output.
+ */
+- (BOOL)addPolicyExceptionForURL:(NSURL*)url error:(NSError **)error;
+
+@end
+
+NS_ASSUME_NONNULL_END

```