#CoreWLAN.framework

``` diff
diff -ruN /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h
--- /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h	2018-02-01 23:10:38.000000000 -0500
+++ /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h	2018-02-25 22:44:03.000000000 -0500
@@ -39,8 +39,8 @@
     
     BOOL            _temporarilyDisabled;
     
-    BOOL            _autoLogin;
-    
+    BOOL            _captiveBypass;
+
     BOOL            _isPasspoint;
     
     NSString        *_domainName;

```