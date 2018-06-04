#LaunchServices.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfo.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfo.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfo.h	2018-03-05 21:01:04.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfo.h	2018-05-19 00:10:53.000000000 -0700
@@ -19,11 +19,12 @@
 #include <CoreFoundation/CoreFoundation.h>
 #endif
 
-#if !TARGET_OS_IPHONE
+#if TARGET_OS_OSX
+
 #ifndef __CARBONCORE__
 #include <CarbonCore/CarbonCore.h>
 #endif
-#endif
+#endif // TARGET_OS_OSX
 
 #include <Availability.h>
 
@@ -525,11 +526,8 @@
 }
 #endif
 
-
-
 #include <LaunchServices/LSInfoDeprecated.h>
-
-
+	
 
 #endif /* __LSINFO__ */
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfoDeprecated.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfoDeprecated.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfoDeprecated.h	2018-03-05 21:01:04.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfoDeprecated.h	2018-05-19 00:10:53.000000000 -0700
@@ -83,7 +83,7 @@
 } LSItemInfoRecord __OS_AVAILABILITY_MSG(macosx, deprecated=10.11, "Use CFURLCopyResourcePropertiesForKeys or -[NSURL resourceValuesForKeys:error:] instead.");
 
 
-
+#if TARGET_OS_OSX
 /*
  *  LSCopyItemInfoForURL()   *** DEPRECATED ***
  *  
@@ -885,6 +885,8 @@
   const FSRef *  inRef,
   Boolean        inUpdate)                                    __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_3, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use LSRegisterURL instead.");
 
+	
+#endif // TARGET_OS_OSX
 
 
 /* ================================================================================== */
@@ -1079,6 +1081,7 @@
  */
 extern const CFStringRef kLSItemQuarantineProperties                 __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_5, __MAC_10_10, __IPHONE_4_0, __IPHONE_8_0, "Use the URL resource property kCFURLQuarantinePropertiesKey or NSURLQuarantinePropertiesKey instead.");
 
+#if TARGET_OS_OSX
 /*
  *  LSCopyItemAttribute()   *** DEPRECATED ***
  *  
@@ -1223,7 +1226,7 @@
   CFStringRef    inAttributeName,
   CFTypeRef      inValue)               /* can be NULL */     __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_5, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use CFURLSetResourcePropertyForKey or -[NSURL setResourceValue:forKey:error:] instead.");
 
-
+#endif // TARGET_OS_OSX
 
 /*
  *  LSHandlerOptions   *** DEPRECATED ***
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSOpen.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSOpen.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSOpen.h	2018-03-05 21:01:04.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSOpen.h	2018-05-19 00:10:53.000000000 -0700
@@ -19,7 +19,7 @@
 #include <CoreFoundation/CoreFoundation.h>
 #endif
 
-#if !TARGET_OS_IPHONE
+#if TARGET_OS_OSX
 #ifndef __CARBONCORE__
 #include <CarbonCore/CarbonCore.h>
 #endif
@@ -29,7 +29,7 @@
 #include <LaunchServices/LSInfo.h>
 #endif
 
-#if !TARGET_OS_IPHONE
+#if TARGET_OS_OSX
 #ifndef __AE__
 #include <AE/AE.h>
 #endif
@@ -71,7 +71,7 @@
   kLSLaunchAndHideOthers        = 0x00200000, /* Hide all other apps when the app checks in.*/
 };
 
-#if !TARGET_OS_IPHONE
+#if TARGET_OS_OSX
 typedef struct LSLaunchURLSpec {
   __nullable CFURLRef           appURL;                 /* app to use*/
   __nullable CFArrayRef         itemURLs;               /* items to open/print*/
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSOpenDeprecated.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSOpenDeprecated.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSOpenDeprecated.h	2018-03-05 21:01:04.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSOpenDeprecated.h	2018-05-19 00:10:53.000000000 -0700
@@ -35,7 +35,7 @@
 
 
 
-#if !TARGET_OS_IPHONE
+#if TARGET_OS_OSX
 typedef struct LSLaunchFSRefSpec {
   const FSRef *       appRef;                 /* app to use, can be NULL*/
   ItemCount           numDocs;                /* items to open/print, can be zero*/
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LaunchServices.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LaunchServices.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LaunchServices.h	2018-03-05 21:01:04.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LaunchServices.h	2018-05-19 00:10:53.000000000 -0700
@@ -17,11 +17,12 @@
 
 #include <TargetConditionals.h>
 
-#if !TARGET_OS_IPHONE
+
+#if TARGET_OS_OSX
 #ifndef __ICONSCORE__
 #include <LaunchServices/IconsCore.h>
 #endif
-#endif //!TARGET_OS_IPHONE
+#endif // TARGET_OS_OSX
 
 #ifndef __LSINFO__
 #include <LaunchServices/LSInfo.h>
@@ -31,9 +32,12 @@
 #include <LaunchServices/LSOpen.h>
 #endif
 
+#if TARGET_OS_OSX
 #ifndef __LSQUARANTINE__
 #include <LaunchServices/LSQuarantine.h>
 #endif
+#endif // TARGET_OS_OSX
+
 
 #ifndef __UTCORETYPES__
 #include <LaunchServices/UTCoreTypes.h>
@@ -43,5 +47,4 @@
 #include <LaunchServices/UTType.h>
 #endif
 
-
 #endif /* __LAUNCHSERVICES__ */

```