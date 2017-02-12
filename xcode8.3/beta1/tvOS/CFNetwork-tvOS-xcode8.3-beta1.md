#CFNetwork.framework

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetworkErrors.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetworkErrors.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetworkErrors.h	2016-05-03 18:21:26.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetworkErrors.h	2017-01-14 00:57:12.000000000 -0500
@@ -125,6 +125,7 @@
   kCFURLErrorFileIsDirectory = -1101,
   kCFURLErrorNoPermissionsToReadFile = -1102,
   kCFURLErrorDataLengthExceedsMaximum = -1103,
+  kCFURLErrorFileOutsideSafeArea = -1104,
   // SSL errors
   kCFURLErrorSecureConnectionFailed = -1200,
   kCFURLErrorServerCertificateHasBadDate = -1201,

```