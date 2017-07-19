#CFNetwork.framework
##mandel

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetDiagnostics.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetDiagnostics.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetDiagnostics.h	2016-05-03 18:21:25.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetDiagnostics.h	2017-05-24 00:25:38.000000000 -0400
@@ -3,7 +3,7 @@
  
 	 Contains:   CFNetDiagnostics interface
   
-	 Copyright:  Copyright (c) 2004-2013 Apple Inc. All rights reserved.
+	 Copyright:  Copyright (c) 2004-2017 Apple Inc. All rights reserved.
  
 	 Bugs?:	  For bug reports, consult the following page on
 				 the World Wide Web:
@@ -69,7 +69,8 @@
    * The connection does not appear to be working
    */
   kCFNetDiagnosticConnectionDown = -66557L
-};
+
+} CF_DEPRECATED(10_4, 10_13, 2_0, 11_0);
 
 
 /*
@@ -78,7 +79,7 @@
  *  Discussion:
  *	Returned by the various status and diagnostic calls
  */
-typedef CFIndex	CFNetDiagnosticStatus;
+typedef CFIndex	CFNetDiagnosticStatus CF_DEPRECATED(10_4, 10_13, 2_0, 11_0);
 
 /*
  *  CFNetDiagnosticCreateWithStreams()
@@ -105,7 +106,7 @@
  *  
  */
 CFN_EXPORT CFNetDiagnosticRef 
-CFNetDiagnosticCreateWithStreams(CFAllocatorRef __nullable alloc, CFReadStreamRef __nullable readStream, CFWriteStreamRef __nullable writeStream) CF_AVAILABLE(10_4, 2_0);
+CFNetDiagnosticCreateWithStreams(CFAllocatorRef __nullable alloc, CFReadStreamRef __nullable readStream, CFWriteStreamRef __nullable writeStream) CF_DEPRECATED(10_4, 10_13, 2_0, 11_0);
 
 
 /*
@@ -128,7 +129,7 @@
  *  
  */
 CFN_EXPORT CFNetDiagnosticRef 
-CFNetDiagnosticCreateWithURL(CFAllocatorRef alloc, CFURLRef url) CF_AVAILABLE(10_4, 2_0);
+CFNetDiagnosticCreateWithURL(CFAllocatorRef alloc, CFURLRef url) CF_DEPRECATED(10_4, 10_13, 2_0, 11_0);
 
 
 
@@ -153,7 +154,7 @@
  *  
  */
 CFN_EXPORT void 
-CFNetDiagnosticSetName(CFNetDiagnosticRef details, CFStringRef name) CF_AVAILABLE(10_4, 2_0);
+CFNetDiagnosticSetName(CFNetDiagnosticRef details, CFStringRef name) CF_DEPRECATED(10_4, 10_13, 2_0, 11_0);
 
 
 
@@ -177,7 +178,7 @@
  *  
  */
 CFN_EXPORT CFNetDiagnosticStatus 
-CFNetDiagnosticDiagnoseProblemInteractively(CFNetDiagnosticRef details) CF_AVAILABLE(10_4, 2_0);
+CFNetDiagnosticDiagnoseProblemInteractively(CFNetDiagnosticRef details) CF_DEPRECATED(10_4, 10_13, 2_0, 11_0);
 
 
 
@@ -207,7 +208,7 @@
  *  
  */
 CFN_EXPORT CFNetDiagnosticStatus 
-CFNetDiagnosticCopyNetworkStatusPassively(CFNetDiagnosticRef details, CFStringRef __nullable * __nullable description) CF_AVAILABLE(10_4, 2_0);
+CFNetDiagnosticCopyNetworkStatusPassively(CFNetDiagnosticRef details, CFStringRef __nullable * __nullable description) CF_DEPRECATED(10_4, 10_13, 2_0, 11_0);
 
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFSocketStream.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFSocketStream.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFSocketStream.h	2016-09-23 20:10:43.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFSocketStream.h	2017-05-24 00:20:30.000000000 -0400
@@ -416,23 +416,27 @@
 
 /*
  *  kCFStreamSocketSecurityLevelSSLv2
+ *
+ *  Note: SSLv2 is DEPRECATED starting in OS X 10.12 and iOS 10.0.
  *  
  *  Discussion:
  *	Stream property value, for both set and copy operations.
  *	Indicates to use SSLv2 security.
  *  
  */
-CFN_EXPORT const CFStringRef kCFStreamSocketSecurityLevelSSLv2 CF_AVAILABLE(10_2, 2_0);
+CFN_EXPORT const CFStringRef kCFStreamSocketSecurityLevelSSLv2 CF_DEPRECATED(10_2, 10_12, 2_0, 10_0);
 
 /*
  *  kCFStreamSocketSecurityLevelSSLv3
+ *
+ *  Note: SSLv3 is DEPRECATED starting in OS X 10.12 and iOS 10.0.
  *  
  *  Discussion:
  *	Stream property value, for both set and copy operations.
  *	Indicates to use SSLv3 security.
  *  
  */
-CFN_EXPORT const CFStringRef kCFStreamSocketSecurityLevelSSLv3 CF_AVAILABLE(10_2, 2_0);
+CFN_EXPORT const CFStringRef kCFStreamSocketSecurityLevelSSLv3 CF_DEPRECATED(10_2, 10_12, 2_0, 10_0);
 
 /*
  *  kCFStreamSocketSecurityLevelTLSv1

```