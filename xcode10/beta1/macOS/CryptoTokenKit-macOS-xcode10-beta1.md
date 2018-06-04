#CryptoTokenKit.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/CryptoTokenKit.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/CryptoTokenKit.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/CryptoTokenKit.h	2018-03-14 17:13:27.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/CryptoTokenKit.h	2018-05-25 17:26:41.000000000 -0700
@@ -3,6 +3,7 @@
 //  Copyright (c) 2014-2015 Apple. All rights reserved.
 //
 
+#import <CryptoTokenKit/TKBase.h>
 #import <CryptoTokenKit/TKError.h>
 #import <CryptoTokenKit/TKTLVRecord.h>
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKBase.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKBase.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKBase.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKBase.h	2018-05-25 17:26:41.000000000 -0700
@@ -0,0 +1,12 @@
+//
+//  TKBase.h
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#ifndef TK_EXTERN
+    #ifdef __cplusplus
+        #define TK_EXTERN   extern "C" __attribute__((visibility ("default")))
+    #else
+        #define TK_EXTERN   extern __attribute__((visibility ("default")))
+    #endif
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKError.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKError.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKError.h	2018-03-14 17:13:27.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKError.h	2018-05-25 17:26:41.000000000 -0700
@@ -4,10 +4,11 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <CryptoTokenKit/TKBase.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-extern NSString *const TKErrorDomain;
+TK_EXTERN NSString *const TKErrorDomain;
 
 typedef NS_ENUM(NSInteger, TKErrorCode) {
     TKErrorCodeNotImplemented        = -1,

```