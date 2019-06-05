#ATS.framework

``` diff
diff -ruN /tmp/59329-18111/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSDefines.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSDefines.h
--- /tmp/59329-18111/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSDefines.h	2019-06-05 16:02:04.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSDefines.h	2019-05-19 23:33:23.000000000 -0700
@@ -2,7 +2,7 @@
 //  ATSDefines.h
 //  ATS
 //
-//  Copyright (c) 2011-2012 Apple Inc. All rights reserved.
+//  Copyright (c) 2011-2019 Apple Inc. All rights reserved.
 //
 
 #ifndef __ATSDEFINES__
@@ -40,4 +40,10 @@
 # define ATS_DEPRECATED_IN_MAC_OS_X_VERSION(_macDep) DEPRECATED_IN_MAC_OS_X_VERSION_##_macDep##_AND_LATER
 #endif
 
+#if (TARGET_OS_MAC && !(TARGET_OS_EMBEDDED || TARGET_OS_IPHONE)) || (TARGET_OS_EMBEDDED || TARGET_OS_IPHONE)
+# define ATS_LEGACY_API 1
+#else
+# define ATS_LEGACY_API 0
+#endif // (TARGET_OS_MAC && !(TARGET_OS_EMBEDDED || TARGET_OS_IPHONE)) || (TARGET_OS_EMBEDDED || TARGET_OS_IPHONE)
+
 #endif //__ATSDEFINES__
diff -ruN /tmp/59329-18111/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSFont.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSFont.h
--- /tmp/59329-18111/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSFont.h	2019-06-05 16:02:04.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSFont.h	2019-05-19 23:33:23.000000000 -0700
@@ -5,7 +5,7 @@
  
      Version:    ATS
  
-     Copyright:  � 2000-2012 by Apple Inc., all rights reserved.
+     Copyright:  (c) 2000-2019 by Apple Inc., all rights reserved.
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -123,7 +123,9 @@
     ATSFontFamilyRef    fontFamilyFilter;
     ATSFontFamilyApplierFunction  fontFamilyApplierFunctionFilter;
     ATSFontApplierFunction  fontApplierFunctionFilter;
+#if ATS_LEGACY_API
     const FSRef *       fontFileRefFilter;
+#endif // ATS_LEGACY_API
   }                       filter;
 };
 typedef struct ATSFontFilter            ATSFontFilter;
@@ -289,6 +291,7 @@
 
 #endif  /* !__LP64__ */
 
+#if ATS_LEGACY_API
 /*
  *  ATSFontActivateFromFileReference()
  *  
@@ -342,6 +345,7 @@
   void *                 iRefCon,
   ATSOptionFlags         iOptions,
   ATSFontContainerRef *  oContainer) ATS_AVAILABLE_BUT_DEPRECATED_WITH_ADVICE(10_5, 10_8, "Use CTFontManagerRegisterFontsForURL() or CTFontManagerRegisterFontsForURLs()");
+#endif // ATS_LEGACY_API
 
 
 /*
@@ -384,6 +388,7 @@
   ATSOptionFlags        iOptions) ATS_AVAILABLE_BUT_DEPRECATED_WITH_ADVICE(10_0, 10_8, "Use CTFontManagerUnregisterFontsForURL() or CTFontManagerUnregisterFontsForURLs()");
 
 
+#if ATS_LEGACY_API
 /*
  *  ATSFontGetContainerFromFileReference()
  *  
@@ -434,6 +439,7 @@
   ATSFontContext         iContext,
   ATSOptionFlags         iOptions,
   ATSFontContainerRef *  oContainer) ATS_AVAILABLE_BUT_DEPRECATED_WITH_ADVICE(10_5, 10_8, "Use CTFontCopyAttribute() with kCTFontURLAttribute.");
+#endif // ATS_LEGACY_API
 
 
 /*
@@ -680,6 +686,7 @@
   CFStringRef *      oName) ATS_AVAILABLE_BUT_DEPRECATED_WITH_ADVICE(10_0, 10_8, "Use CTFontCopyFamilyName()");
 
 
+#if ATS_LEGACY_API
 /*
  *  ATSFontFamilyGetEncoding()
  *  
@@ -694,6 +701,7 @@
 extern TextEncoding 
 ATSFontFamilyGetEncoding(ATSFontFamilyRef iFamily) ATS_AVAILABLE_BUT_DEPRECATED_WITH_ADVICE(10_0, 10_8, "Use CTFontGetStringEncoding()");
 
+#endif // ATS_LEGACY_API
 
 /* ----------------------------------------------------------------------------------------- */
 /* Font                                                                                      */
@@ -1044,6 +1052,7 @@
 
 #endif  /* !__LP64__ */
 
+#if ATS_LEGACY_API
 /*
  *  ATSFontGetFileReference()
  *  
@@ -1076,6 +1085,7 @@
 ATSFontGetFileReference(
   ATSFontRef   iFont,
   FSRef *      oFile) ATS_AVAILABLE_BUT_DEPRECATED_WITH_ADVICE(10_0, 10_8, "Use CTFontCopyAttribute() with kCTFontURLAttribute.");
+#endif // ATS_LEGACY_API
 
 
 
diff -ruN /tmp/59329-18111/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSLayoutTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSLayoutTypes.h
--- /tmp/59329-18111/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSLayoutTypes.h	2019-06-05 16:02:04.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSLayoutTypes.h	2019-05-19 23:33:24.000000000 -0700
@@ -5,7 +5,7 @@
  
      Version:    ATS
  
-     Copyright:  (c)) 1994-2018 by Apple Inc., all rights reserved.
+     Copyright:  (c) 1994-2018 by Apple Inc., all rights reserved.
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -546,6 +546,8 @@
 typedef ATSJustWidthDeltaEntryOverride  ATSJustPriorityWidthDeltaOverrides[4];
 /* ---------------------------------------------------------------------------- */
 
+#if ATS_LEGACY_API
+
 /*
  *  ATSULineRef
  *  
@@ -678,6 +680,8 @@
 };
 typedef struct ATSULayoutOperationOverrideSpecifier ATSULayoutOperationOverrideSpecifier;
 
+#endif // ATS_LEGACY_API
+
 #pragma pack(pop)
 
 #ifdef __cplusplus
diff -ruN /tmp/59329-18111/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSTypes.h
--- /tmp/59329-18111/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSTypes.h	2019-06-05 16:02:04.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATS.framework/Headers/ATSTypes.h	2019-05-19 23:33:23.000000000 -0700
@@ -5,7 +5,7 @@
  
      Version:    ATS
  
-     Copyright:  Copyright 1997-2018 by Apple Inc., all rights reserved.
+     Copyright:  Copyright 1997-2019 by Apple Inc., all rights reserved.
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -20,18 +20,16 @@
 #include <CoreServices/CoreServices.h>
 #endif
 
-#ifndef __CARBONCORE__
-#include <CarbonCore/CarbonCore.h>
-#endif
-
 #ifndef __CGGEOMETRY__
 #include <CoreGraphics/CGGeometry.h>
 #endif
 
-
-
 #include <AvailabilityMacros.h>
 
+#ifndef __ATSDEFINES__
+#include <ATS/ATSDefines.h>
+#endif
+
 #if PRAGMA_ONCE
 #pragma once
 #endif
@@ -61,6 +59,7 @@
 typedef Float32Point                    ATSPoint;
 #endif  /* defined(__LP64__) */
 
+#if ATS_LEGACY_API
 #ifdef __LP64__
 /*
    ATSFSSpec serves as a temporary place holder for the FSSpec data type which is deprecated for 64-bit. 
@@ -75,6 +74,7 @@
 #else
 typedef FSSpec                          ATSFSSpec;
 #endif  /* defined(__LP64__) */
+#endif // ATS_LEGACY_API
 
 /* FMGeneration */
 typedef UInt32                          FMGeneration;
@@ -139,6 +139,8 @@
   kFMPostScriptFontTechnology   = 'typ1'
 };
 
+#if ATS_LEGACY_API
+
 typedef CALLBACK_API( OSStatus , FMFontFamilyCallbackFilterProcPtr )(FMFontFamily iFontFamily, void *iRefCon);
 typedef CALLBACK_API( OSStatus , FMFontCallbackFilterProcPtr )(FMFont iFont, void *iRefCon);
 typedef STACK_UPP_TYPE(FMFontFamilyCallbackFilterProcPtr)       FMFontFamilyCallbackFilterUPP;
@@ -269,6 +271,8 @@
 };
 typedef struct FMFilter                 FMFilter;
 
+#endif // ATS_LEGACY_API
+
 typedef OptionBits                      ATSOptionFlags;
 typedef UInt32                          ATSGeneration;
 typedef UInt32                          ATSFontContainerRef;

```