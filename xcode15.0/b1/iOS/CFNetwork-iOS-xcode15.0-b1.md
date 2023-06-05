#CFNetwork.framework

``` diff
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetworkDefs.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetworkDefs.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetworkDefs.h	2023-03-04 21:55:12
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetworkDefs.h	2023-05-31 00:03:27
@@ -20,16 +20,7 @@
 #include <ConditionalMacros.h>
 #include <CoreFoundation/CoreFoundation.h>
 
-/* Standard incantation for exporting/importing DLL symbols */
-#if defined(__WIN32__)
-  #if defined(CFNETWORK_BUILDING_DLL)
-		#define CFN_EXPORT __declspec(dllexport) extern
- #else
-	  #define CFN_EXPORT __declspec(dllimport) extern
- #endif
-#else
-	#define CFN_EXPORT extern __attribute__((__visibility__("default")))
-#endif
+#define CFN_EXPORT extern __attribute__((__visibility__("default")))
 
 #endif //__CFNETWORK_DEFS_H_
 

```