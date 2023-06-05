#GSS.framework

``` diff
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GSS.framework/Headers/gssapi.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GSS.framework/Headers/gssapi.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GSS.framework/Headers/gssapi.h	2023-03-04 19:22:05
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GSS.framework/Headers/gssapi.h	2023-05-19 21:08:05
@@ -391,8 +391,6 @@
 
 #ifdef __APPLE__
 
-#include <CoreFoundation/CoreFoundation.h>
-
 #define kGSSICPassword			CFSTR("kGSSICPassword")
 #define kGSSICCertificate		CFSTR("kGSSICCertificate")
 #define kGSSICVerifyCredential		CFSTR("kGSSICVerifyCredential")
@@ -416,7 +414,6 @@
 
 #define kGSSICAuthenticationContext	CFSTR("kGSSICAuthenticationContext")
 
-#include <GSS/gssapi_apple.h>
 
 
 #define kGSSChangePasswordOldPassword	CFSTR("kGSSChangePasswordOldPassword")
@@ -430,6 +427,8 @@
 #endif
 
 GSSAPI_CPP_END
+
+#include <GSS/gssapi_apple.h>
 
 #if defined(__APPLE__) && (defined(__ppc__) || defined(__ppc64__) || defined(__i386__) || defined(__x86_64__))
 #pragma pack(pop)
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GSS.framework/Headers/gssapi_apple.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GSS.framework/Headers/gssapi_apple.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GSS.framework/Headers/gssapi_apple.h	2023-03-09 23:52:47
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GSS.framework/Headers/gssapi_apple.h	2023-05-19 21:18:08
@@ -3,6 +3,7 @@
 #define __gssapi_apple_h__
 
 #include <stdarg.h>
+#include <CoreFoundation/CoreFoundation.h>
 
 #ifndef HEIMDAL_PRINTF_ATTRIBUTE
 #if defined(__GNUC__) && ((__GNUC__ > 3) || ((__GNUC__ == 3) && (__GNUC_MINOR__ >= 1 )))
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GSS.framework/Headers/gssapi_protos.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GSS.framework/Headers/gssapi_protos.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GSS.framework/Headers/gssapi_protos.h	2023-03-09 23:52:47
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GSS.framework/Headers/gssapi_protos.h	2023-05-19 19:51:43
@@ -2,8 +2,6 @@
 #ifndef __gssapi_protos_h__
 #define __gssapi_protos_h__
 
-#include <stdarg.h>
-
 #ifndef HEIMDAL_PRINTF_ATTRIBUTE
 #if defined(__GNUC__) && ((__GNUC__ > 3) || ((__GNUC__ == 3) && (__GNUC_MINOR__ >= 1 )))
 #define HEIMDAL_PRINTF_ATTRIBUTE(x) __attribute__((format x))

```