#CoreServices.framework

``` diff
diff -ruN /tmp/70810-24984/CoreServices.framework/Headers/CoreServices.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h
--- /tmp/70810-24984/CoreServices.framework/Headers/CoreServices.h	2019-06-05 16:45:32.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h	2019-05-28 17:38:22.000000000 -0700
@@ -19,56 +19,44 @@
 #include <CoreFoundation/CoreFoundation.h>
 #endif
 
-#if TARGET_OS_OSX
 #ifndef __AE__
 #include <AE/AE.h>
 #endif
-#endif
 
-#if TARGET_OS_OSX
 #ifndef __CARBONCORE__
 #include <CarbonCore/CarbonCore.h>
 #endif
-#endif
 
 #ifndef __CFNETWORK__
 #include <CFNetwork/CFNetwork.h>
 #endif
 
-#if TARGET_OS_OSX
 #ifndef __DICTIONARYSERVICES__
 #include <DictionaryServices/DictionaryServices.h>
 #endif
-#endif
 
 #ifndef __LAUNCHSERVICES__
 #include <LaunchServices/LaunchServices.h>
 #endif
 
-#if TARGET_OS_OSX
 #ifndef __METADATA_METADATA__
 #include <Metadata/Metadata.h>
 #endif
-#endif
 
 #ifndef __OSSERVICES__
 #include <OSServices/OSServices.h>
 #endif
 
-#if TARGET_OS_OSX
 #ifndef __SEARCHKIT__
 #include <SearchKit/SearchKit.h>
 #endif
-#endif
 
 #ifndef __FSEVENTS__
 #include <FSEvents/FSEvents.h>
 #endif
 
-#if TARGET_OS_OSX
 #ifndef __SHAREDFILELIST__
 #include <SharedFileList/SharedFileList.h>
 #endif
-#endif
 
 #endif /* __CORESERVICES__ */

```