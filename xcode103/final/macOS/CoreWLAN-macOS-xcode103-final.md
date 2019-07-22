#CoreWLAN.framework

``` diff
diff -ruN /tmp/28951-8561/CoreWLAN.framework/Headers/CWNetworkProfile.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h
--- /tmp/28951-8561/CoreWLAN.framework/Headers/CWNetworkProfile.h	2019-07-22 14:16:49.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h	2019-05-30 19:31:21.000000000 -0500
@@ -41,6 +41,8 @@
     
     BOOL            _captiveBypass;
 
+    NSDate          *_captiveSheetTimestamp;
+
     BOOL            _isPasspoint;
     
     NSString        *_domainName;

```