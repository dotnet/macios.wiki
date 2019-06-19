# SystemConfiguration.framework
## Sebastien

``` diff
@@ -164,7 +164,6 @@
  */
 CFDictionaryRef __nullable
 CNCopyCurrentNetworkInfo	(CFStringRef	interfaceName)
-    API_DEPRECATED_WITH_REPLACEMENT("Replaced by <WiFi/WiFi.h>", ios(4.1, API_TO_BE_DEPRECATED))
     API_AVAILABLE(ios(4.1))
     API_UNAVAILABLE(macos, tvos, watchos);
 

```