#CoreServices.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h	2018-10-14 21:24:57.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h	2019-05-28 20:38:22.000000000 -0400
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