#CoreServices.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h	2018-03-05 21:03:25.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h	2018-05-28 18:33:08.000000000 -0700
@@ -19,44 +19,56 @@
 #include <CoreFoundation/CoreFoundation.h>
 #endif
 
+#if TARGET_OS_OSX
 #ifndef __AE__
 #include <AE/AE.h>
 #endif
+#endif
 
+#if TARGET_OS_OSX
 #ifndef __CARBONCORE__
 #include <CarbonCore/CarbonCore.h>
 #endif
+#endif
 
 #ifndef __CFNETWORK__
 #include <CFNetwork/CFNetwork.h>
 #endif
 
+#if TARGET_OS_OSX
 #ifndef __DICTIONARYSERVICES__
 #include <DictionaryServices/DictionaryServices.h>
 #endif
+#endif
 
 #ifndef __LAUNCHSERVICES__
 #include <LaunchServices/LaunchServices.h>
 #endif
 
+#if TARGET_OS_OSX
 #ifndef __METADATA_METADATA__
 #include <Metadata/Metadata.h>
 #endif
+#endif
 
 #ifndef __OSSERVICES__
 #include <OSServices/OSServices.h>
 #endif
 
+#if TARGET_OS_OSX
 #ifndef __SEARCHKIT__
 #include <SearchKit/SearchKit.h>
 #endif
+#endif
 
 #ifndef __FSEVENTS__
 #include <FSEvents/FSEvents.h>
 #endif
 
+#if TARGET_OS_OSX
 #ifndef __SHAREDFILELIST__
 #include <SharedFileList/SharedFileList.h>
 #endif
+#endif
 
 #endif /* __CORESERVICES__ */

```