#SystemConfiguration.framework

``` diff
diff -ruN /tmp/67513-15552/SystemConfiguration.framework/Headers/CaptiveNetwork.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/CaptiveNetwork.h
--- /tmp/67513-15552/SystemConfiguration.framework/Headers/CaptiveNetwork.h	2019-06-17 14:07:59.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/CaptiveNetwork.h	2019-06-14 04:56:02.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2009-2019 Apple Inc. All rights reserved.
+ * Copyright (c) 2009-2016, 2018 Apple Inc. All rights reserved.
  *
  * @APPLE_LICENSE_HEADER_START@
  *
@@ -164,7 +164,6 @@
  */
 CFDictionaryRef __nullable
 CNCopyCurrentNetworkInfo	(CFStringRef	interfaceName)
-    API_DEPRECATED_WITH_REPLACEMENT("Replaced by <WiFi/WiFi.h>", ios(4.1, API_TO_BE_DEPRECATED))
     API_AVAILABLE(ios(4.1))
     API_UNAVAILABLE(macos, tvos, watchos);
 

```