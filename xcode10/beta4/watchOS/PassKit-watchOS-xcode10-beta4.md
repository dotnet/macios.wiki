#PassKit.framework

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h	2018-06-29 18:41:39.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKPass.h	2018-07-12 09:23:35.000000000 +0200
@@ -25,7 +25,7 @@
 NS_ASSUME_NONNULL_BEGIN
 @interface PKPass : PKObject
 
-- (instancetype)initWithData:(NSData *)data error:(NSError **)error;
+- (nullable instancetype)initWithData:(NSData *)data error:(NSError **)error;
 
 @property (nonatomic, assign, readonly) PKPassType           passType API_AVAILABLE(ios(8.0), watchos(3.0));
 @property (nonatomic, readonly, nullable) PKPaymentPass      *paymentPass API_AVAILABLE(ios(8.0), watchos(3.0));
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.apinotes /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.apinotes
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.apinotes	2018-06-28 06:08:14.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.apinotes	2018-07-11 10:28:49.000000000 +0200
@@ -51,3 +51,18 @@
     - Selector: 'buttonWithType:style:'
       MethodKind: Class
       Availability: available
+- Version: 4
+  Classes:
+  - Name: PKPass
+    Methods:
+    - Selector: "initWithData:error:"
+      MethodKind: Instance
+      NullabilityOfRet: N
+  - Name: PKAddPassesViewController
+    Methods:
+    - Selector: "initWithPass:"
+      MethodKind: Instance
+      NullabilityOfRet: N
+    - Selector: "initWithPasses:"
+      MethodKind: Instance
+      NullabilityOfRet: N

```