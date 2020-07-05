#CFNetwork.framework
https://github.com/xamarin/xamarin-macios/pull/9006

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFHTTPMessage.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFHTTPMessage.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFHTTPMessage.h	2020-05-02 22:40:11.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFHTTPMessage.h	2020-06-18 10:43:16.000000000 -0400
@@ -63,6 +63,15 @@
 CFN_EXPORT const CFStringRef kCFHTTPVersion2_0 CF_AVAILABLE(10_10, 8_0);
 
 /*
+ *  kCFHTTPVersion3_0
+ *
+ *  Discussion:
+ *	Version string for HTTP 3.0.
+ *
+ */
+CFN_EXPORT const CFStringRef kCFHTTPVersion3_0 CF_AVAILABLE(10_15, 13_0);
+
+/*
  *  kCFHTTPAuthenticationSchemeBasic
  *  
  *  Discussion:

```