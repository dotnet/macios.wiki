#Security.framework
https://github.com/xamarin/xamarin-macios/pull/5000

``` diff
diff -ruN /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrust.h /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrust.h
--- /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrust.h	2018-08-20 21:22:45.000000000 -0400
+++ /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrust.h	2018-09-28 12:07:00.000000000 -0400
@@ -33,6 +33,7 @@
 #include <Security/SecBase.h>
 #include <CoreFoundation/CoreFoundation.h>
 #include <AvailabilityMacros.h>
+#include <Availability.h>
 
 __BEGIN_DECLS
 
@@ -349,7 +350,11 @@
     run loop. Alternatively, you can use the SecTrustEvaluateAsync function.
  */
 OSStatus SecTrustEvaluate(SecTrustRef trust, SecTrustResultType *result)
-    __OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    API_DEPRECATED_WITH_REPLACEMENT("SecTrustEvaluateWithError",
+                                    macos(10.3, API_TO_BE_DEPRECATED),
+                                    ios(2.0, API_TO_BE_DEPRECATED),
+                                    watchos(1.0, API_TO_BE_DEPRECATED),
+                                    tvos(2.0, API_TO_BE_DEPRECATED));
 
 #ifdef __BLOCKS__
 /*!

```