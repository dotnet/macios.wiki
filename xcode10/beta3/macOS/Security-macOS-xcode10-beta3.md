#Security.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h	2018-06-10 22:32:49.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h	2018-06-25 14:40:14.000000000 -0400
@@ -44,6 +44,7 @@
 #include <CoreFoundation/CoreFoundation.h>
 #include <Security/cssmtype.h>
 #include <stdint.h>
+#include <Availability.h>
 
 #ifdef __cplusplus
 extern "C" {
@@ -170,8 +171,7 @@
 OSStatus CMSEncoderSetEncapsulatedContentType(
 	CMSEncoderRef		cmsEncoder,
 	const CSSM_OID	*eContentType)
-	/* DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER; */
-    __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    API_DEPRECATED_WITH_REPLACEMENT("CMSEncoderSetEncapsulatedContentTypeOID", macos(10.5, 10.7)) API_UNAVAILABLE(ios);
 
 /*
  * Optionally specify an eContentType OID for the inner EncapsulatedData for
@@ -370,8 +370,7 @@
 	const void *                content,
 	size_t                      contentLen,
 	CFDataRef * __nonnull CF_RETURNS_RETAINED encodedContentOut)	/* RETURNED */
-	/* DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER; */
-    __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    API_DEPRECATED_WITH_REPLACEMENT("CMSEncodeContent", macos(10.5, 10.7)) API_UNAVAILABLE(ios);
 
 
 /*

```