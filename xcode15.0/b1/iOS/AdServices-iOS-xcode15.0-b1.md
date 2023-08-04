#AdServices.framework
##mandel

``` diff
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdServices.framework/Headers/AAAttribution.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdServices.framework/Headers/AAAttribution.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdServices.framework/Headers/AAAttribution.h	2023-03-09 23:53:52
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdServices.framework/Headers/AAAttribution.h	2023-05-19 22:07:25
@@ -12,17 +12,17 @@
 /// The framework attribution error domain.
 extern NSErrorDomain const AAAttributionErrorDomain API_AVAILABLE(ios(14.3), macosx(11.1), tvos(14.3));
         
-/// The error code that the parent class issues.
+/// The error codes that may be returned by AAAttribution.
 typedef NS_ERROR_ENUM(AAAttributionErrorDomain, AAAttributionErrorCode)
 {
-    /// The server is unable to provide a token because the internet isn’t available.
+    /// attributionTokenWithError: is unable to provide a token because the internet isn’t available.
     ///
     /// To receive an attribution token, you must have unimpeded internet access. Make sure
     /// you’re not using a simulator when generating a token.
     AAAttributionErrorCodeNetworkError = 1,
-    /// The server is unable to provide a token because of an internal error.
+    /// attributionTokenWithError: is unable to provide a token because of an internal error.
     AAAttributionErrorCodeInternalError = 2,
-    /// The server is unable to provide a token because of an unsupported operating system.
+    /// attributionTokenWithError: is unable to provide a token because of an unsupported operating system.
     AAAttributionErrorCodePlatformNotSupported = 3
 } API_AVAILABLE(ios(14.3), macosx(11.1), tvos(14.3));
 
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdServices.framework/Headers/AdServices.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdServices.framework/Headers/AdServices.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdServices.framework/Headers/AdServices.h	2023-03-04 21:37:40
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdServices.framework/Headers/AdServices.h	2023-05-19 22:07:25
@@ -5,7 +5,6 @@
 //  Copyright © 2020 Apple, Inc. All rights reserved.
 //
 
-#import <Foundation/Foundation.h>
 #import <AdServices/AAAttribution.h>
 
 

```
