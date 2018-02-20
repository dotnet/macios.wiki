#Security.framework

``` diff
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h	2018-01-31 22:49:42.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h	2018-02-10 22:26:15.000000000 -0500
@@ -447,16 +447,16 @@
     errSecTrustSettingDeny                   = -67654,    /* The trust setting for this policy was set to Deny. */
     errSecInvalidSubjectName                 = -67655,    /* An invalid certificate subject name was encountered. */
     errSecUnknownQualifiedCertStatement      = -67656,    /* An unknown qualified certificate statement was encountered. */
-    errSecMobileMeRequestQueued              = -67657,    /* The MobileMe request will be sent during the next connection. */
-    errSecMobileMeRequestRedirected          = -67658,    /* The MobileMe request was redirected. */
-    errSecMobileMeServerError                = -67659,    /* A MobileMe server error occurred. */
-    errSecMobileMeServerNotAvailable         = -67660,    /* The MobileMe server is not available. */
-    errSecMobileMeServerAlreadyExists        = -67661,    /* The MobileMe server reported that the item already exists. */
-    errSecMobileMeServerServiceErr           = -67662,    /* A MobileMe service error has occurred. */
-    errSecMobileMeRequestAlreadyPending      = -67663,    /* A MobileMe request is already pending. */
-    errSecMobileMeNoRequestPending           = -67664,    /* MobileMe has no request pending. */
-    errSecMobileMeCSRVerifyFailure           = -67665,    /* A MobileMe CSR verification failure has occurred. */
-    errSecMobileMeFailedConsistencyCheck     = -67666,    /* MobileMe has found a failed consistency check. */
+    errSecMobileMeRequestQueued              = -67657,
+    errSecMobileMeRequestRedirected          = -67658,
+    errSecMobileMeServerError                = -67659,
+    errSecMobileMeServerNotAvailable         = -67660,
+    errSecMobileMeServerAlreadyExists        = -67661,
+    errSecMobileMeServerServiceErr           = -67662,
+    errSecMobileMeRequestAlreadyPending      = -67663,
+    errSecMobileMeNoRequestPending           = -67664,
+    errSecMobileMeCSRVerifyFailure           = -67665,
+    errSecMobileMeFailedConsistencyCheck     = -67666,
     errSecNotInitialized                     = -67667,    /* A function was called without initializing CSSM. */
     errSecInvalidHandleUsage                 = -67668,    /* The CSSM handle does not match with the service type. */
     errSecPVCReferentNotFound                = -67669,    /* A reference to the calling module was not found in the list of authorized callers. */

```