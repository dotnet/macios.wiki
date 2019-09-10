#Security.framework

``` diff
diff -ruN /tmp/4000-14591/Security.framework/Headers/CMSEncoder.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h
--- /tmp/4000-14591/Security.framework/Headers/CMSEncoder.h	2019-09-10 16:32:02.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h	2019-08-30 02:50:16.000000000 -0400
@@ -295,7 +295,10 @@
     kCMSCertificateSignerOnly,		/* only include signer certificate(s) */
     kCMSCertificateChain,			/* signer certificate chain up to but not
                                      *   including root certiticate */
-    kCMSCertificateChainWithRoot	/* signer certificate chain including root */
+    kCMSCertificateChainWithRoot,	/* signer certificate chain including root */
+    kCMSCertificateChainWithRootOrFail, /* signer certificate chain including root
+                                         * and if chain not terminated by a self-signed cert,
+                                         * fail to create CMS */
 };
 
 /*

```