#ServiceManagement.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ServiceManagement.framework/Headers/ServiceManagement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ServiceManagement.framework/Headers/ServiceManagement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ServiceManagement.framework/Headers/ServiceManagement.h	2018-02-26 20:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ServiceManagement.framework/Headers/ServiceManagement.h	2018-05-18 23:31:45.000000000 -0700
@@ -8,14 +8,14 @@
 #include <CoreFoundation/CoreFoundation.h>
 #include <ServiceManagement/SMErrors.h>
 
-#if !(TARGET_OS_IPHONE || TARGET_IPHONE_SIMULATOR)
+#if !TARGET_OS_IPHONE
 #include <Security/Authorization.h>
 #include <ServiceManagement/SMLoginItem.h>
-#else // !(TARGET_OS_IPHONE || TARGET_IPHONE_SIMULATOR)
+#else // !TARGET_OS_IPHONE
 // Other projects typedef AuthorizationRef, so let's do a #define here to avoid
 // collisions at compile-time.
 #define AuthorizationRef void *
-#endif // !(TARGET_OS_IPHONE || TARGET_IPHONE_SIMULATOR)
+#endif // !TARGET_OS_IPHONE
 
 /*! 
  * @abstract
@@ -182,7 +182,7 @@
 SMJobRemove(CFStringRef domain, CFStringRef jobLabel,
 	AuthorizationRef auth, Boolean wait, CFErrorRef *outError);
 
-#if !(TARGET_OS_IPHONE || TARGET_IPHONE_SIMULATOR)
+#if !TARGET_OS_IPHONE
 /*!
  * @function SMJobBless
  *
@@ -255,11 +255,11 @@
 Boolean
 SMJobBless(CFStringRef domain, CFStringRef executableLabel,
 	AuthorizationRef auth, CFErrorRef *outError);
-#endif // !(TARGET_OS_IPHONE || TARGET_IPHONE_SIMULATOR)
+#endif // !TARGET_OS_IPHONE
 
-#if (TARGET_OS_IPHONE || TARGET_IPHONE_SIMULATOR)
+#if TARGET_OS_IPHONE
 #undef AuthorizationRef
-#endif // (TARGET_OS_IPHONE || TARGET_IPHONE_SIMULATOR)
+#endif // TARGET_OS_IPHONE
 
 __END_DECLS
 

```