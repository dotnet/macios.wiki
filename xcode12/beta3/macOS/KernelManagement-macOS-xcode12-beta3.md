#KernelManagement.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/KernelManagement.framework/Headers/KernelManagement.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/KernelManagement.framework/Headers/KernelManagement.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/KernelManagement.framework/Headers/KernelManagement.h	2020-06-14 23:50:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/KernelManagement.framework/Headers/KernelManagement.h	2020-07-17 06:23:50.000000000 -0400
@@ -25,7 +25,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-OS_EXPORT KM_AVAILABLE(macos(10.16))
+OS_EXPORT KM_AVAILABLE(macos(11.0))
 NSErrorDomain const OSKernelManagementErrorDomain;
 
 typedef NS_ERROR_ENUM(OSKernelManagementErrorDomain, OSKMErrorCode) {
@@ -33,7 +33,7 @@
     OSKMErrorNotApproved = 2,
 } KM_ENUM_AVAILABLE(10.16);
 
-OS_EXPORT KM_AVAILABLE(macos(10.16))
+OS_EXPORT KM_AVAILABLE(macos(11.0))
 @interface KernelManagementClient: NSObject
 + (instancetype) sharedClient;
 - (BOOL) loadExtensionsWithPaths:(NSArray<NSString *> *)paths withError:(NSError *__autoreleasing  _Nullable * _Nullable)error;

```