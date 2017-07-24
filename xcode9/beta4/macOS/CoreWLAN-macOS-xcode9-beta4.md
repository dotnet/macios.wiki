#CoreWLAN.framework

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWWiFiClient.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWWiFiClient.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWWiFiClient.h	2017-06-29 23:17:41.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWWiFiClient.h	2017-07-13 01:13:37.000000000 -0400
@@ -7,6 +7,7 @@
 #define _CORE_WLAN_WIFI_CLIENT_H_
 
 #import <Foundation/Foundation.h>
+#import <CoreWLAN/CoreWLANTypes.h>
 
 /*!
  * @protocol
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANUtil.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANUtil.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANUtil.h	2017-06-29 23:17:41.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLANUtil.h	2017-07-13 01:13:37.000000000 -0400
@@ -7,6 +7,7 @@
 #define _CORE_WLAN_UTIL_H_
 
 #import <Foundation/Foundation.h>
+#import <CoreWLAN/CoreWLANTypes.h>
 
 @class CWNetwork;
 

```