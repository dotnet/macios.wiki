#ExecutionPolicy.framework

``` diff
diff -ruN /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExecutionPolicy.framework/Headers/EPDeveloperTool.h /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExecutionPolicy.framework/Headers/EPDeveloperTool.h
--- /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExecutionPolicy.framework/Headers/EPDeveloperTool.h	2022-11-12 15:58:00
+++ /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExecutionPolicy.framework/Headers/EPDeveloperTool.h	2023-02-11 16:41:45
@@ -17,7 +17,7 @@
 API_AVAILABLE(macos(10.15), macCatalyst(13.0))
 @interface EPDeveloperTool : NSObject
 
-/*!
+/*
  @method init
  Initialization sets up the XPC connection backing most of the object's functionality.
  The XPC connection remains for the lifecycle of the object, as deallocation is
@@ -25,7 +25,7 @@
  */
 - (instancetype)init;
 
-/*!
+/*
  @property authorizationStatus
  The authorization status of the current process.
 
@@ -33,12 +33,21 @@
  */
 @property (readonly) EPDeveloperToolStatus authorizationStatus;
 
-/*!
+/*
  @method requestDeveloperToolAccessWithCompletionHandler
  Requests developer tool privileges.
 
  @param handler A block called asynchronously with whether the privilege was granted.
  */
+/// > Concurrency Note: You can call this method from synchronous code using a completion handler,
+/// > as shown on this page, or you can call it as an asynchronous method that has the
+/// > following declaration:
+/// >
+/// > ```swift
+/// > func requestAccess() async -> Bool
+/// > ```
+/// >
+/// > For information about concurrency and asynchronous code in Swift, see <doc://com.apple.documentation/documentation/swift/calling-objective-c-apis-asynchronously>.
 - (void)requestDeveloperToolAccessWithCompletionHandler:(void (^)(BOOL granted))handler;
 
 @end
diff -ruN /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExecutionPolicy.framework/Headers/ExecutionPolicy.h /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExecutionPolicy.framework/Headers/ExecutionPolicy.h
--- /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExecutionPolicy.framework/Headers/ExecutionPolicy.h	2022-11-12 15:58:00
+++ /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ExecutionPolicy.framework/Headers/ExecutionPolicy.h	2023-02-11 16:41:45
@@ -12,13 +12,13 @@
 API_AVAILABLE(macos(10.15), macCatalyst(13.0))
 @interface EPExecutionPolicy : NSObject
 
-/*!
+/*
  @method init
  Initialization sets up the IPC resources required, allowing the caller to manage the initialization overhead.
  */
 - (instancetype)init;
 
-/*!
+/*
  @method addPolicyExceptionForURL
  Creates a system-wide exception to bypass execution policy for the bundle or executable at
  the given location.

```