#Security.framework

``` diff
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h	2018-01-13 02:38:06.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h	2018-01-31 22:49:42.000000000 -0500
@@ -310,7 +310,8 @@
 {
     errSecSuccess                            = 0,       /* No error. */
     errSecUnimplemented                      = -4,      /* Function or operation not implemented. */
-    errSecDskFull                            = -34,     /* Disk Full error. */
+    errSecDiskFull                           = -34,     /* The disk is full. */
+    errSecDskFull                            = -34,
     errSecIO                                 = -36,     /* I/O error. */
     errSecOpWr                               = -49,     /* File already open with write permission. */
     errSecParam                              = -50,     /* One or more parameters passed to a function were not valid. */
@@ -385,7 +386,6 @@
     errSecAppleInvalidKeyEndDate             = -67593,    /* The specified key has an invalid end date. */
     errSecConversionError                    = -67594,    /* A conversion error has occurred. */
     errSecAppleSSLv2Rollback                 = -67595,    /* A SSLv2 rollback error has occurred. */
-    errSecDiskFull                           = -34,        /* The disk is full. */
     errSecQuotaExceeded                      = -67596,    /* The quota was exceeded. */
     errSecFileTooBig                         = -67597,    /* The file is too big. */
     errSecInvalidDatabaseBlob                = -67598,    /* The specified database has an invalid blob. */

```