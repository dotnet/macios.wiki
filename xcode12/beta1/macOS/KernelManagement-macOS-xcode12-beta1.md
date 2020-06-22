#KernelManagement.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/KernelManagement.framework/Headers/KernelManagement.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/KernelManagement.framework/Headers/KernelManagement.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/KernelManagement.framework/Headers/KernelManagement.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/KernelManagement.framework/Headers/KernelManagement.h	2020-06-14 23:50:53.000000000 -0400
@@ -0,0 +1,53 @@
+//
+//  KernelManagement.h
+//  KernelManagement
+//
+//  Created by jkb on 9/11/19.
+//
+
+#import <Foundation/Foundation.h>
+
+#ifndef KERNELMANAGEMENT_HOST
+#define KM_AVAILABLE(...) API_AVAILABLE(__VA_ARGS__)
+#define KM_ENUM_AVAILABLE(...) NS_ENUM_AVAILABLE_MAC(__VA_ARGS__)
+#else
+#define KM_AVAILABLE(...)
+#define KM_ENUM_AVAILABLE(...)
+#endif /* !KERNELMANAGEMENT_HOST */
+
+__BEGIN_DECLS
+
+//! Project version number for KernelManagement.
+FOUNDATION_EXPORT double KernelManagementVersionNumber;
+
+//! Project version string for KernelManagement.
+FOUNDATION_EXPORT const unsigned char KernelManagementVersionString[];
+
+NS_ASSUME_NONNULL_BEGIN
+
+OS_EXPORT KM_AVAILABLE(macos(10.16))
+NSErrorDomain const OSKernelManagementErrorDomain;
+
+typedef NS_ERROR_ENUM(OSKernelManagementErrorDomain, OSKMErrorCode) {
+    OSKMErrorUnknown = 1,
+    OSKMErrorNotApproved = 2,
+} KM_ENUM_AVAILABLE(10.16);
+
+OS_EXPORT KM_AVAILABLE(macos(10.16))
+@interface KernelManagementClient: NSObject
++ (instancetype) sharedClient;
+- (BOOL) loadExtensionsWithPaths:(NSArray<NSString *> *)paths withError:(NSError *__autoreleasing  _Nullable * _Nullable)error;
+
+- (BOOL) loadExtensionsWithPaths:(NSArray<NSString *> *)paths withNoAuth:(BOOL)noAuth
+                       withError:(NSError *__autoreleasing  _Nullable * _Nullable)error;
+
+- (BOOL) loadExtensionsWithPaths:(NSArray<NSString *> *)paths
+                 withIdentifiers:(NSArray<NSString *> *)identifiers
+            withPersonalityNames:(NSArray<NSString *> *)personalityNames
+                      withNoAuth:(BOOL) noAuth
+                       withError:(NSError *__autoreleasing  _Nullable * _Nullable)error;
+@end
+
+NS_ASSUME_NONNULL_END
+
+__END_DECLS

```