#ColorSync.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h	2017-11-12 14:40:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h	2018-05-15 12:31:05.000000000 -0700
@@ -10,7 +10,9 @@
 #include <CoreFoundation/CoreFoundation.h>
 #include <CoreFoundation/CFBase.h>
 #include <CoreFoundation/CFAvailability.h>
+#include <os/availability.h>
 #include <stdint.h>
+#include <TargetConditionals.h>
 
 #ifdef __cplusplus
 extern "C" {
@@ -61,9 +63,37 @@
         #define CSLOCAL CSEXTERN
     #endif
 #endif /* !defined(CSLOCAL) */
-    
+
+#if !defined(CSEXTERN_DESKTOP)
+    #if TARGET_OS_OSX
+        #define CSEXTERN_DESKTOP CSEXTERN
+    #else
+        #define CSEXTERN_DESKTOP CSLOCAL
+    #endif
+#endif
+
 #ifdef __cplusplus
 }
 #endif
 
+#define GET_CS_AVAIL_MACRO(_1,_2,NAME,...) NAME
+#define CS_AVAILABLE_STARTING(...) GET_CS_AVAIL_MACRO(__VA_ARGS__, CS_AVAILABLE_STARTING2, CS_AVAILABLE_STARTING1)(__VA_ARGS__)
+#define CS_AVAILABLE_STARTING_IOS(i) API_AVAILABLE(ios(i))
+#define CS_AVAILABLE_STARTING1(m) API_AVAILABLE(macos(m))
+#define CS_AVAILABLE_STARTING2(m,i) API_AVAILABLE(macos(m), ios(i))
+
+#define GET_CS_AVAIL_BUT_DEPR_MACRO(_1,_2,_3,_4,_5,NAME,...) NAME
+#define CS_AVAILABLE_BUT_DEPRECATED(...) GET_CS_AVAIL_BUT_DEPR_MACRO(__VA_ARGS__, CS_AVAILABLE_BUT_DEPRECATED5, CS_AVAILABLE_BUT_DEPRECATED4, CS_AVAILABLE_BUT_DEPRECATED3, CS_AVAILABLE_BUT_DEPRECATED2, CS_AVAILABLE_BUT_DEPRECATED1)(__VA_ARGS__)
+#define CS_AVAILABLE_BUT_DEPRECATED1(m0)
+#define CS_AVAILABLE_BUT_DEPRECATED2(m0,m1) API_DEPRECATED("No longer supported", macos(m0,m1))
+#define CS_AVAILABLE_BUT_DEPRECATED3(m0,m1,w) API_DEPRECATED(w, macos(m0,m1))
+#define CS_AVAILABLE_BUT_DEPRECATED4(m0,m1,i0,i1) API_DEPRECATED("No longer supported", macos(m0,m1), ios(i0,i1))
+#define CS_AVAILABLE_BUT_DEPRECATED5(m0,m1,i0,i1,w) API_DEPRECATED(w, macos(m0,m1), ios(i0,i1))
+#define CS_UNAVAILABLE_DESKTOP API_UNAVAILABLE(macos)
+#define CS_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos)
+
+#define CS_UNAVAILABLE_PUBLIC_EMBEDDED CS_UNAVAILABLE_EMBEDDED
+#define CS_AVAILABLE_PUBLIC_STARTING(_1,_2) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
+#define CS_AVAILABLE_PUBLIC_DESKTOP(_1) CS_AVAILABLE_STARTING(_1) CS_UNAVAILABLE_EMBEDDED
+
 #endif /* __COLORSYNCBASE__ */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncCMM.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncCMM.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncCMM.h	2017-11-12 14:40:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncCMM.h	2018-05-15 12:31:05.000000000 -0700
@@ -27,26 +27,30 @@
 
 typedef struct CF_BRIDGED_TYPE(id) ColorSyncCMM* ColorSyncCMMRef;
 
-CSEXTERN CFTypeID ColorSyncCMMGetTypeID(void);
+CF_IMPLICIT_BRIDGING_ENABLED
+
+CF_ASSUME_NONNULL_BEGIN
+
+CSEXTERN_DESKTOP CFTypeID ColorSyncCMMGetTypeID(void) CS_AVAILABLE_PUBLIC_DESKTOP(10.4);
    /*
     * returns the CFTypeID for ColorSyncCMMs.
     */
 
-CSEXTERN ColorSyncCMMRef ColorSyncCMMCreate(CFBundleRef cmmBundle);
+CSEXTERN_DESKTOP ColorSyncCMMRef __nullable ColorSyncCMMCreate(CFBundleRef cmmBundle) CS_AVAILABLE_PUBLIC_DESKTOP(10.4);
 
-CSEXTERN CFBundleRef ColorSyncCMMGetBundle(ColorSyncCMMRef); // will return NULL for built-in Apple CMM
+CSEXTERN_DESKTOP CFBundleRef __nullable ColorSyncCMMGetBundle(ColorSyncCMMRef) CS_AVAILABLE_PUBLIC_DESKTOP(10.4); // will return NULL for built-in Apple CMM
 
-CSEXTERN CFStringRef ColorSyncCMMCopyLocalizedName(ColorSyncCMMRef); // needed to get the name of built-in CMM
+CSEXTERN_DESKTOP CFStringRef __nullable ColorSyncCMMCopyLocalizedName(ColorSyncCMMRef) CS_AVAILABLE_PUBLIC_DESKTOP(10.4); // needed to get the name of built-in CMM
 
-CSEXTERN CFStringRef ColorSyncCMMCopyCMMIdentifier(ColorSyncCMMRef); // needed to get the identifier of built-in CMM
+CSEXTERN_DESKTOP CFStringRef __nullable ColorSyncCMMCopyCMMIdentifier(ColorSyncCMMRef) CS_AVAILABLE_PUBLIC_DESKTOP(10.4); // needed to get the identifier of built-in CMM
 
-typedef bool (*ColorSyncCMMIterateCallback)(ColorSyncCMMRef cmm, void* userInfo);
+typedef bool (*ColorSyncCMMIterateCallback)(ColorSyncCMMRef cmm, void* userInfo) CS_AVAILABLE_PUBLIC_DESKTOP(10.4);
    /*
     * Note:  If the ColorSyncCMMIterateCallback returns false, the iteration stops
     *
     */
 
-CSEXTERN void ColorSyncIterateInstalledCMMs (ColorSyncCMMIterateCallback callBack, void* userInfo);
+CSEXTERN_DESKTOP void ColorSyncIterateInstalledCMMs (ColorSyncCMMIterateCallback callBack, void* __nullable userInfo) CS_AVAILABLE_PUBLIC_DESKTOP(10.4);
    /*
     *  callBack   - pointer to a client provided function
     *  user Info  - (optional) pointer to the userIndo to be passed to the callback
@@ -60,23 +64,23 @@
 * ==========================================================================================
 */
 
-typedef bool (*CMMInitializeLinkProfileProc) (ColorSyncMutableProfileRef, CFArrayRef profileInfo, CFDictionaryRef options);
+typedef bool (*CMMInitializeLinkProfileProc) (ColorSyncMutableProfileRef, CFArrayRef profileInfo, CFDictionaryRef __nullable options);
 
-typedef bool (*CMMInitializeTransformProc) (ColorSyncTransformRef, CFArrayRef profileInfo, CFDictionaryRef options);
+typedef bool (*CMMInitializeTransformProc) (ColorSyncTransformRef, CFArrayRef profileInfo, CFDictionaryRef __nullable options);
 
 typedef bool (*CMMApplyTransformProc)(ColorSyncTransformRef transform, size_t width, size_t height,
-                                      size_t dstPlanes, void* dst[], ColorSyncDataDepth dstDepth,
+                                      size_t dstPlanes, void* __nonnull  * __nonnull  dst, ColorSyncDataDepth dstDepth,
                                       ColorSyncDataLayout dstFormat, size_t dstBytesPerRow,
-                                      size_t srcPlanes, const void* src[], ColorSyncDataDepth srcDepth,
+                                      size_t srcPlanes, const void* __nonnull* __nonnull src, ColorSyncDataDepth srcDepth,
                                       ColorSyncDataLayout srcFormat, size_t srcBytesPerRow,
-                                      CFDictionaryRef options);
+                                      CFDictionaryRef __nullable options);
 
-typedef CFTypeRef (*CMMCreateTransformPropertyProc)(ColorSyncTransformRef transform, CFTypeRef key, CFDictionaryRef options);
+typedef CFTypeRef __nullable (*CMMCreateTransformPropertyProc)(ColorSyncTransformRef __nullable transform, CFTypeRef key, CFDictionaryRef __nullable options);
 
-CSEXTERN CFStringRef kCMMInitializeLinkProfileProcName;     /* CMMInitializeLinkProfileProcName   */
-CSEXTERN CFStringRef kCMMInitializeTransformProcName;       /* CMMInitializeTransformProcName     */
-CSEXTERN CFStringRef kCMMApplyTransformProcName;            /* CMMApplyTransformProcName          */
-CSEXTERN CFStringRef kCMMCreateTransformPropertyProcName;   /* CMMCreateTransformPropertyProcName */
+CSEXTERN_DESKTOP CFStringRef kCMMInitializeLinkProfileProcName CS_AVAILABLE_PUBLIC_DESKTOP(10.4);     /* CMMInitializeLinkProfileProcName   */
+CSEXTERN_DESKTOP CFStringRef kCMMInitializeTransformProcName CS_AVAILABLE_PUBLIC_DESKTOP(10.4);       /* CMMInitializeTransformProcName     */
+CSEXTERN_DESKTOP CFStringRef kCMMApplyTransformProcName CS_AVAILABLE_PUBLIC_DESKTOP(10.4);            /* CMMApplyTransformProcName          */
+CSEXTERN_DESKTOP CFStringRef kCMMCreateTransformPropertyProcName CS_AVAILABLE_PUBLIC_DESKTOP(10.4);   /* CMMCreateTransformPropertyProcName */
 
 /*
 * Following keys are expected to be present in the CMM bundle info dictionary:
@@ -106,4 +110,8 @@
 }
 #endif
 
+CF_ASSUME_NONNULL_END
+
+CF_IMPLICIT_BRIDGING_DISABLED
+
 #endif /* __COLORSYNCCMM__ */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncDevice.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncDevice.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncDevice.h	2017-11-12 14:40:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncDevice.h	2018-05-15 12:31:05.000000000 -0700
@@ -13,43 +13,47 @@
 
 #include <ColorSync/ColorSyncProfile.h>
 
-CSEXTERN CFStringRef kColorSyncDeviceID;                /* CFUUIDRef */
-CSEXTERN CFStringRef kColorSyncDeviceClass;             /* one of the below : */
-    CSEXTERN CFStringRef kColorSyncCameraDeviceClass;   /* cmra */
-    CSEXTERN CFStringRef kColorSyncDisplayDeviceClass;  /* mntr */
-    CSEXTERN CFStringRef kColorSyncPrinterDeviceClass;  /* prtr */
-    CSEXTERN CFStringRef kColorSyncScannerDeviceClass;  /* scnr */
-
-CSEXTERN CFStringRef kColorSyncDeviceProfileURL;
-
-CSEXTERN CFStringRef kColorSyncDeviceDescription;       /* CFString with a name in current locale */
-CSEXTERN CFStringRef kColorSyncDeviceDescriptions;      /* CFDictionary with localized names */
-
-CSEXTERN CFStringRef kColorSyncFactoryProfiles;         /* CFDictionary containing factory profile info */
-CSEXTERN CFStringRef kColorSyncCustomProfiles;          /* CFDictionary containing custom profile info */
-
-CSEXTERN CFStringRef kColorSyncDeviceModeDescription;   /* CFString, e.g. Glossy, Best Quality */
-CSEXTERN CFStringRef kColorSyncDeviceModeDescriptions;  /* CFDictionary with localized mode names */
-CSEXTERN CFStringRef kColorSyncDeviceDefaultProfileID;  /* see below */
-CSEXTERN CFStringRef kColorSyncDeviceHostScope;         /* currently only kCFPreferencesCurrentHost is supported */
-CSEXTERN CFStringRef kColorSyncDeviceUserScope;         /* kCFPreferences{Current,Any}User */
-CSEXTERN CFStringRef kColorSyncProfileHostScope;        /* currently only kCFPreferencesCurrentHost is supported */
-CSEXTERN CFStringRef kColorSyncProfileUserScope;        /* kCFPreferences{Current,Any}User */
+CF_IMPLICIT_BRIDGING_ENABLED
 
-CSEXTERN CFStringRef kColorSyncDeviceProfileIsFactory;  /* Present in ColorSyncDeviceProfileInfo dictionary.*/
+CF_ASSUME_NONNULL_BEGIN
+
+CSEXTERN CFStringRef kColorSyncDeviceID CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;                /* CFUUIDRef */
+CSEXTERN CFStringRef kColorSyncDeviceClass CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;             /* one of the below : */
+    CSEXTERN CFStringRef kColorSyncCameraDeviceClass CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;   /* cmra */
+    CSEXTERN CFStringRef kColorSyncDisplayDeviceClass CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;  /* mntr */
+    CSEXTERN CFStringRef kColorSyncPrinterDeviceClass CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;  /* prtr */
+    CSEXTERN CFStringRef kColorSyncScannerDeviceClass CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;  /* scnr */
+
+CSEXTERN CFStringRef kColorSyncDeviceProfileURL CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;
+
+CSEXTERN CFStringRef kColorSyncDeviceDescription CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;       /* CFString with a name in current locale */
+CSEXTERN CFStringRef kColorSyncDeviceDescriptions CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;      /* CFDictionary with localized names */
+
+CSEXTERN CFStringRef kColorSyncFactoryProfiles CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;         /* CFDictionary containing factory profile info */
+CSEXTERN CFStringRef kColorSyncCustomProfiles CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;          /* CFDictionary containing custom profile info */
+
+CSEXTERN CFStringRef kColorSyncDeviceModeDescription CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;   /* CFString, e.g. Glossy, Best Quality */
+CSEXTERN CFStringRef kColorSyncDeviceModeDescriptions CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;  /* CFDictionary with localized mode names */
+CSEXTERN CFStringRef kColorSyncDeviceDefaultProfileID CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;  /* see below */
+CSEXTERN CFStringRef kColorSyncDeviceHostScope CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;         /* currently only kCFPreferencesCurrentHost is supported */
+CSEXTERN CFStringRef kColorSyncDeviceUserScope CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;         /* kCFPreferences{Current,Any}User */
+CSEXTERN CFStringRef kColorSyncProfileHostScope CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;        /* currently only kCFPreferencesCurrentHost is supported */
+CSEXTERN CFStringRef kColorSyncProfileUserScope CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;        /* kCFPreferences{Current,Any}User */
+
+CSEXTERN CFStringRef kColorSyncDeviceProfileIsFactory CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;  /* Present in ColorSyncDeviceProfileInfo dictionary.*/
                                                         /* See ColorSyncDeviceProfileIterateCallback below. */
-CSEXTERN CFStringRef kColorSyncDeviceProfileIsDefault;  /* ditto */
-CSEXTERN CFStringRef kColorSyncDeviceProfileIsCurrent;  /* ditto */
-CSEXTERN CFStringRef kColorSyncDeviceProfileID;         /* ditto */
-
-CSEXTERN CFStringRef kColorSyncDeviceRegisteredNotification;          /* com.apple.ColorSync.DeviceRegisteredNotification */
-CSEXTERN CFStringRef kColorSyncDeviceUnregisteredNotification;        /* com.apple.ColorSync.DeviceUnregisteredNotification */
-CSEXTERN CFStringRef kColorSyncDeviceProfilesNotification;            /* com.apple.ColorSync.DeviceProfilesNotification */
-CSEXTERN CFStringRef kColorSyncDisplayDeviceProfilesNotification;     /* com.apple.ColorSync.DisplayProfileNotification */
-CSEXTERN CFStringRef kColorSyncProfileRepositoryChangeNotification;   /* com.apple.ColorSync.ProfileRepositoryChangeNotification */
-CSEXTERN CFStringRef kColorSyncRegistrationUpdateWindowServer;        /* com.apple.ColorSync.kColorSyncRegistrationUpdateWindowServer */
+CSEXTERN CFStringRef kColorSyncDeviceProfileIsDefault CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;  /* ditto */
+CSEXTERN CFStringRef kColorSyncDeviceProfileIsCurrent CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;  /* ditto */
+CSEXTERN CFStringRef kColorSyncDeviceProfileID CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;         /* ditto */
+
+CSEXTERN CFStringRef kColorSyncDeviceRegisteredNotification CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;          /* com.apple.ColorSync.DeviceRegisteredNotification */
+CSEXTERN CFStringRef kColorSyncDeviceUnregisteredNotification CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;        /* com.apple.ColorSync.DeviceUnregisteredNotification */
+CSEXTERN CFStringRef kColorSyncDeviceProfilesNotification CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;            /* com.apple.ColorSync.DeviceProfilesNotification */
+CSEXTERN CFStringRef kColorSyncDisplayDeviceProfilesNotification CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;     /* com.apple.ColorSync.DisplayProfileNotification */
+CSEXTERN CFStringRef kColorSyncProfileRepositoryChangeNotification CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;   /* com.apple.ColorSync.ProfileRepositoryChangeNotification */
+CSEXTERN CFStringRef kColorSyncRegistrationUpdateWindowServer CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;        /* com.apple.ColorSync.kColorSyncRegistrationUpdateWindowServer */
     
-CSEXTERN bool ColorSyncRegisterDevice (CFStringRef deviceClass, CFUUIDRef deviceID, CFDictionaryRef deviceInfo);
+CSEXTERN bool ColorSyncRegisterDevice (CFStringRef deviceClass, CFUUIDRef deviceID, CFDictionaryRef deviceInfo) CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;
    /*
     *   deviceInfo  -a dictionary containing information needed to register a device.
     *   ----------------------------------------------------------------------------
@@ -137,14 +141,14 @@
     *   returns true on success and false in case of failure
     */
 
-CSEXTERN bool ColorSyncUnregisterDevice (CFStringRef deviceClass, CFUUIDRef deviceID);
+CSEXTERN bool ColorSyncUnregisterDevice (CFStringRef deviceClass, CFUUIDRef deviceID) CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;
    /*
     *   Unregister a device of given deviceClass and deviceID.
     *
     *   returns true on success and false in case of failure
     */
 
-CSEXTERN bool ColorSyncDeviceSetCustomProfiles (CFStringRef deviceClass, CFUUIDRef deviceID, CFDictionaryRef profileInfo);
+CSEXTERN bool ColorSyncDeviceSetCustomProfiles (CFStringRef deviceClass, CFUUIDRef deviceID, CFDictionaryRef profileInfo) CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;
    /*
     *                   profileInfo is a CFDictionary containing the information about 
     *                   custom profiles to be set in lieu of factory profiles.
@@ -177,7 +181,7 @@
     *   returns true on success and false in case of failure
     */
 
-CSEXTERN CFDictionaryRef ColorSyncDeviceCopyDeviceInfo (CFStringRef deviceClass, CFUUIDRef devID);
+CSEXTERN CFDictionaryRef __nullable ColorSyncDeviceCopyDeviceInfo (CFStringRef deviceClass, CFUUIDRef devID) CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;
    /*
     *   Returns a dictionary with the following keys and values resolved for the current host and current user.
     *
@@ -203,7 +207,7 @@
     */
     
 typedef bool (*ColorSyncDeviceProfileIterateCallback) (CFDictionaryRef colorSyncDeviceProfileInfo,
-                                                       void* userInfo);
+                                                       void* __nullable userInfo) CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;
    /*
     *   colorSyncDeviceProfileInfo contains the following keys: 
     *   <<
@@ -220,18 +224,10 @@
     */
                                                        
 CSEXTERN void ColorSyncIterateDeviceProfiles(ColorSyncDeviceProfileIterateCallback callBack,
-                                            void* userInfo);
+                                            void* __nullable userInfo) CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;
+CF_ASSUME_NONNULL_END
 
-CSEXTERN CFUUIDRef CGDisplayCreateUUIDFromDisplayID (uint32_t displayID);
-/*
- * A utility function converting displayID to CFUUIDRef
- */
-
-CSEXTERN uint32_t CGDisplayGetDisplayIDFromUUID (CFUUIDRef uuid);
-/*
- * A utility function converting first 32 bits of CFUUIDRef to displayID
- */
-    
+CF_IMPLICIT_BRIDGING_DISABLED
 
 #ifdef __cplusplus
 }
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h	2017-11-12 14:40:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h	2018-05-15 12:31:05.000000000 -0700
@@ -17,82 +17,88 @@
 
 typedef struct CF_BRIDGED_TYPE(id) ColorSyncProfile* ColorSyncMutableProfileRef;
 
-CSEXTERN CFStringRef kColorSyncGenericGrayProfile;          /* com.apple.ColorSync.GenericGray  */
-CSEXTERN CFStringRef kColorSyncGenericGrayGamma22Profile;   /* com.apple.ColorSync.GenericGrayGamma2.2  */
-CSEXTERN CFStringRef kColorSyncGenericRGBProfile;           /* com.apple.ColorSync.GenericRGB   */
-CSEXTERN CFStringRef kColorSyncGenericCMYKProfile;          /* com.apple.ColorSync.GenericCMYK  */
-CSEXTERN CFStringRef kColorSyncDisplayP3Profile;            /* com.apple.ColorSync.DisplayP3 */
-CSEXTERN CFStringRef kColorSyncSRGBProfile;                 /* com.apple.ColorSync.sRGB         */
-CSEXTERN CFStringRef kColorSyncAdobeRGB1998Profile;         /* com.apple.ColorSync.AdobeRGB1998 */
-CSEXTERN CFStringRef kColorSyncGenericLabProfile;           /* com.apple.ColorSync.GenericLab */
-CSEXTERN CFStringRef kColorSyncGenericXYZProfile;           /* com.apple.ColorSync.GenericXYZ */
-
-CSEXTERN CFStringRef kColorSyncACESCGLinearProfile;         /* com.apple.ColorSync.ACESCGLinear */
-CSEXTERN CFStringRef kColorSyncDCIP3Profile;                /* com.apple.ColorSync.DCIP3 */
-CSEXTERN CFStringRef kColorSyncITUR709Profile;              /* com.apple.ColorSync.ITUR709 */
-CSEXTERN CFStringRef kColorSyncITUR2020Profile;             /* com.apple.ColorSync.ITUR2020 */
-CSEXTERN CFStringRef kColorSyncROMMRGBProfile;              /* com.apple.ColorSync.ROMMRGB */
-
-CSEXTERN CFStringRef kColorSyncProfileHeader;      /* com.apple.ColorSync.ProfileHeader */
-CSEXTERN CFStringRef kColorSyncProfileClass;       /* com.apple.ColorSync.ProfileClass */
-CSEXTERN CFStringRef kColorSyncProfileColorSpace;  /* com.apple.ColorSync.ProfileColorSpace */
-CSEXTERN CFStringRef kColorSyncProfilePCS;         /* com.apple.ColorSync.PCS */
-CSEXTERN CFStringRef kColorSyncProfileURL;         /* com.apple.ColorSync.ProfileURL */
-CSEXTERN CFStringRef kColorSyncProfileDescription; /* com.apple.ColorSync.ProfileDescription */
-CSEXTERN CFStringRef kColorSyncProfileMD5Digest;   /* com.apple.ColorSync.ProfileMD5Digest */
-
-CSEXTERN CFStringRef kColorSyncSigAToB0Tag;                       /* 0x41324230L => CFSTR("A2B0")*/
-CSEXTERN CFStringRef kColorSyncSigAToB1Tag;                       /* 0x41324231L => CFSTR("A2B1")*/
-CSEXTERN CFStringRef kColorSyncSigAToB2Tag;                       /* 0x41324232L => CFSTR("A2B2")*/
-CSEXTERN CFStringRef kColorSyncSigBToA0Tag;                       /* 0x42324130L => CFSTR("B2A0")*/
-CSEXTERN CFStringRef kColorSyncSigBToA1Tag;                       /* 0x42324131L => CFSTR("B2A1")*/
-CSEXTERN CFStringRef kColorSyncSigBToA2Tag;                       /* 0x42324132L => CFSTR("B2A2")*/
-CSEXTERN CFStringRef kColorSyncSigCmykData;                       /* 0x434D594BL => CFSTR("CMYK")*/
-CSEXTERN CFStringRef kColorSyncSigGrayData;                       /* 0x47524159L => CFSTR("GRAY")*/
-CSEXTERN CFStringRef kColorSyncSigLabData;                        /* 0x4C616220L => CFSTR("Lab ")*/
-CSEXTERN CFStringRef kColorSyncSigRgbData;                        /* 0x52474220L => CFSTR("RGB ")*/
-CSEXTERN CFStringRef kColorSyncSigXYZData;                        /* 0x58595A20L => CFSTR("XYZ ")*/
-CSEXTERN CFStringRef kColorSyncSigAbstractClass;                  /* 0x61627374L => CFSTR("abst")*/
-CSEXTERN CFStringRef kColorSyncSigBlueTRCTag;                     /* 0x62545243L => CFSTR("bTRC")*/
-CSEXTERN CFStringRef kColorSyncSigBlueColorantTag;                /* 0x6258595AL => CFSTR("bXYZ")*/
-CSEXTERN CFStringRef kColorSyncSigMediaBlackPointTag;             /* 0x626B7074L => CFSTR("bkpt")*/
-CSEXTERN CFStringRef kColorSyncSigCopyrightTag;                   /* 0x63707274L => CFSTR("cprt")*/
-CSEXTERN CFStringRef kColorSyncSigProfileDescriptionTag;          /* 0x64657363L => CFSTR("desc")*/
-CSEXTERN CFStringRef kColorSyncSigDeviceModelDescTag;             /* 0x646D6464L => CFSTR("dmdd")*/
-CSEXTERN CFStringRef kColorSyncSigDeviceMfgDescTag;               /* 0x646D6E64L => CFSTR("dmnd")*/
-CSEXTERN CFStringRef kColorSyncSigGreenTRCTag;                    /* 0x67545243L => CFSTR("gTRC")*/
-CSEXTERN CFStringRef kColorSyncSigGreenColorantTag;               /* 0x6758595AL => CFSTR("gXYZ")*/
-CSEXTERN CFStringRef kColorSyncSigGamutTag;                       /* 0x67616D74L => CFSTR("gamt")*/
-CSEXTERN CFStringRef kColorSyncSigGrayTRCTag;                     /* 0x6B545243L => CFSTR("kTRC")*/
-CSEXTERN CFStringRef kColorSyncSigLinkClass;                      /* 0x6C696E6BL => CFSTR("link")*/
-CSEXTERN CFStringRef kColorSyncSigDisplayClass;                   /* 0x6D6E7472L => CFSTR("mntr")*/
-CSEXTERN CFStringRef kColorSyncSigNamedColor2Tag;                 /* 0x6E636C32L => CFSTR("ncl2")*/
-CSEXTERN CFStringRef kColorSyncSigNamedColorClass;                /* 0x6E6D636CL => CFSTR("nmcl")*/
-CSEXTERN CFStringRef kColorSyncSigPreview0Tag;                    /* 0x70726530L => CFSTR("pre0")*/
-CSEXTERN CFStringRef kColorSyncSigPreview1Tag;                    /* 0x70726531L => CFSTR("pre1")*/
-CSEXTERN CFStringRef kColorSyncSigPreview2Tag;                    /* 0x70726532L => CFSTR("pre2")*/
-CSEXTERN CFStringRef kColorSyncSigOutputClass;                    /* 0x70727472L => CFSTR("prtr")*/
-CSEXTERN CFStringRef kColorSyncSigProfileSequenceDescTag;         /* 0x70736571L => CFSTR("pseq")*/
-CSEXTERN CFStringRef kColorSyncSigRedTRCTag;                      /* 0x72545243L => CFSTR("rTRC")*/
-CSEXTERN CFStringRef kColorSyncSigRedColorantTag;                 /* 0x7258595AL => CFSTR("rXYZ")*/
-CSEXTERN CFStringRef kColorSyncSigInputClass;                     /* 0x73636E72L => CFSTR("scnr")*/
-CSEXTERN CFStringRef kColorSyncSigColorSpaceClass;                /* 0x73706163L => CFSTR("spac")*/
-CSEXTERN CFStringRef kColorSyncSigTechnologyTag;                  /* 0x74656368L => CFSTR("tech")*/
-CSEXTERN CFStringRef kColorSyncSigViewingConditionsTag;           /* 0x76696577L => CFSTR("view")*/
-CSEXTERN CFStringRef kColorSyncSigViewingCondDescTag;             /* 0x76756564L => CFSTR("vued")*/
-CSEXTERN CFStringRef kColorSyncSigMediaWhitePointTag;             /* 0x77747074L => CFSTR("wtpt")*/
+CF_IMPLICIT_BRIDGING_ENABLED
 
-CSEXTERN CFStringRef kColorSyncProfileComputerDomain; /* com.apple.ColorSync.ProfileDomain.Computer */
-CSEXTERN CFStringRef kColorSyncProfileUserDomain;     /* com.apple.ColorSync.ProfileDomain.User */
+CF_ASSUME_NONNULL_BEGIN
+    
+CSEXTERN CFStringRef kColorSyncGenericGrayProfile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);          /* com.apple.ColorSync.GenericGray  */
+CSEXTERN CFStringRef kColorSyncGenericGrayGamma22Profile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);   /* com.apple.ColorSync.GenericGrayGamma2.2  */
+CSEXTERN CFStringRef kColorSyncGenericRGBProfile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);           /* com.apple.ColorSync.GenericRGB   */
+CSEXTERN CFStringRef kColorSyncGenericCMYKProfile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);          /* com.apple.ColorSync.GenericCMYK  */
+CSEXTERN CFStringRef kColorSyncDisplayP3Profile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);            /* com.apple.ColorSync.DisplayP3 */
+CSEXTERN CFStringRef kColorSyncSRGBProfile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                 /* com.apple.ColorSync.sRGB         */
+CSEXTERN CFStringRef kColorSyncAdobeRGB1998Profile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);         /* com.apple.ColorSync.AdobeRGB1998 */
+CSEXTERN CFStringRef kColorSyncGenericLabProfile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);           /* com.apple.ColorSync.GenericLab */
+CSEXTERN CFStringRef kColorSyncGenericXYZProfile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);           /* com.apple.ColorSync.GenericXYZ */
+
+CSEXTERN CFStringRef kColorSyncACESCGLinearProfile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);         /* com.apple.ColorSync.ACESCGLinear */
+CSEXTERN CFStringRef kColorSyncDCIP3Profile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                /* com.apple.ColorSync.DCIP3 */
+CSEXTERN CFStringRef kColorSyncITUR709Profile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);              /* com.apple.ColorSync.ITUR709 */
+CSEXTERN CFStringRef kColorSyncITUR2020Profile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);             /* com.apple.ColorSync.ITUR2020 */
+CSEXTERN CFStringRef kColorSyncROMMRGBProfile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);              /* com.apple.ColorSync.ROMMRGB */
+
+CSEXTERN CFStringRef kColorSyncProfileHeader CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);      /* com.apple.ColorSync.ProfileHeader */
+CSEXTERN CFStringRef kColorSyncProfileClass CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);       /* com.apple.ColorSync.ProfileClass */
+CSEXTERN CFStringRef kColorSyncProfileColorSpace CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);  /* com.apple.ColorSync.ProfileColorSpace */
+CSEXTERN CFStringRef kColorSyncProfilePCS CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);         /* com.apple.ColorSync.PCS */
+CSEXTERN CFStringRef kColorSyncProfileURL CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);         /* com.apple.ColorSync.ProfileURL */
+CSEXTERN CFStringRef kColorSyncProfileDescription CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED); /* com.apple.ColorSync.ProfileDescription */
+CSEXTERN CFStringRef kColorSyncProfileMD5Digest CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);   /* com.apple.ColorSync.ProfileMD5Digest */
+
+CSEXTERN CFStringRef kColorSyncSigAToB0Tag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                       /* 0x41324230L => CFSTR("A2B0")*/
+CSEXTERN CFStringRef kColorSyncSigAToB1Tag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                       /* 0x41324231L => CFSTR("A2B1")*/
+CSEXTERN CFStringRef kColorSyncSigAToB2Tag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                       /* 0x41324232L => CFSTR("A2B2")*/
+CSEXTERN CFStringRef kColorSyncSigBToA0Tag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                       /* 0x42324130L => CFSTR("B2A0")*/
+CSEXTERN CFStringRef kColorSyncSigBToA1Tag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                       /* 0x42324131L => CFSTR("B2A1")*/
+CSEXTERN CFStringRef kColorSyncSigBToA2Tag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                       /* 0x42324132L => CFSTR("B2A2")*/
+CSEXTERN CFStringRef kColorSyncSigCmykData CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                       /* 0x434D594BL => CFSTR("CMYK")*/
+CSEXTERN CFStringRef kColorSyncSigGrayData CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                       /* 0x47524159L => CFSTR("GRAY")*/
+CSEXTERN CFStringRef kColorSyncSigLabData CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                        /* 0x4C616220L => CFSTR("Lab ")*/
+CSEXTERN CFStringRef kColorSyncSigRgbData CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                        /* 0x52474220L => CFSTR("RGB ")*/
+CSEXTERN CFStringRef kColorSyncSigXYZData CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                        /* 0x58595A20L => CFSTR("XYZ ")*/
+CSEXTERN CFStringRef kColorSyncSigAbstractClass CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                  /* 0x61627374L => CFSTR("abst")*/
+CSEXTERN CFStringRef kColorSyncSigBlueTRCTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                     /* 0x62545243L => CFSTR("bTRC")*/
+CSEXTERN CFStringRef kColorSyncSigBlueColorantTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                /* 0x6258595AL => CFSTR("bXYZ")*/
+CSEXTERN CFStringRef kColorSyncSigMediaBlackPointTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);             /* 0x626B7074L => CFSTR("bkpt")*/
+CSEXTERN CFStringRef kColorSyncSigCopyrightTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                   /* 0x63707274L => CFSTR("cprt")*/
+CSEXTERN CFStringRef kColorSyncSigProfileDescriptionTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);          /* 0x64657363L => CFSTR("desc")*/
+CSEXTERN CFStringRef kColorSyncSigDeviceModelDescTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);             /* 0x646D6464L => CFSTR("dmdd")*/
+CSEXTERN CFStringRef kColorSyncSigDeviceMfgDescTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);               /* 0x646D6E64L => CFSTR("dmnd")*/
+CSEXTERN CFStringRef kColorSyncSigGreenTRCTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                    /* 0x67545243L => CFSTR("gTRC")*/
+CSEXTERN CFStringRef kColorSyncSigGreenColorantTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);               /* 0x6758595AL => CFSTR("gXYZ")*/
+CSEXTERN CFStringRef kColorSyncSigGamutTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                       /* 0x67616D74L => CFSTR("gamt")*/
+CSEXTERN CFStringRef kColorSyncSigGrayTRCTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                     /* 0x6B545243L => CFSTR("kTRC")*/
+CSEXTERN CFStringRef kColorSyncSigLinkClass CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                      /* 0x6C696E6BL => CFSTR("link")*/
+CSEXTERN CFStringRef kColorSyncSigDisplayClass CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                   /* 0x6D6E7472L => CFSTR("mntr")*/
+CSEXTERN CFStringRef kColorSyncSigNamedColor2Tag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                 /* 0x6E636C32L => CFSTR("ncl2")*/
+CSEXTERN CFStringRef kColorSyncSigNamedColorClass CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                /* 0x6E6D636CL => CFSTR("nmcl")*/
+CSEXTERN CFStringRef kColorSyncSigPreview0Tag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                    /* 0x70726530L => CFSTR("pre0")*/
+CSEXTERN CFStringRef kColorSyncSigPreview1Tag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                    /* 0x70726531L => CFSTR("pre1")*/
+CSEXTERN CFStringRef kColorSyncSigPreview2Tag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                    /* 0x70726532L => CFSTR("pre2")*/
+CSEXTERN CFStringRef kColorSyncSigOutputClass CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                    /* 0x70727472L => CFSTR("prtr")*/
+CSEXTERN CFStringRef kColorSyncSigProfileSequenceDescTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);         /* 0x70736571L => CFSTR("pseq")*/
+CSEXTERN CFStringRef kColorSyncSigRedTRCTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                      /* 0x72545243L => CFSTR("rTRC")*/
+CSEXTERN CFStringRef kColorSyncSigRedColorantTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                 /* 0x7258595AL => CFSTR("rXYZ")*/
+CSEXTERN CFStringRef kColorSyncSigInputClass CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                     /* 0x73636E72L => CFSTR("scnr")*/
+CSEXTERN CFStringRef kColorSyncSigColorSpaceClass CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                /* 0x73706163L => CFSTR("spac")*/
+CSEXTERN CFStringRef kColorSyncSigTechnologyTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);                  /* 0x74656368L => CFSTR("tech")*/
+CSEXTERN CFStringRef kColorSyncSigViewingConditionsTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);           /* 0x76696577L => CFSTR("view")*/
+CSEXTERN CFStringRef kColorSyncSigViewingCondDescTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);             /* 0x76756564L => CFSTR("vued")*/
+CSEXTERN CFStringRef kColorSyncSigMediaWhitePointTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);             /* 0x77747074L => CFSTR("wtpt")*/
 
+    
+CSEXTERN CFStringRef kColorSyncProfileComputerDomain CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED; /* com.apple.ColorSync.ProfileDomain.Computer */
+CSEXTERN CFStringRef kColorSyncProfileUserDomain CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;     /* com.apple.ColorSync.ProfileDomain.User */
+    
 #define COLORSYNC_PROFILE_INSTALL_ENTITLEMENT   "com.apple.developer.ColorSync.profile.install"
+    
 
-CSEXTERN CFTypeID ColorSyncProfileGetTypeID(void);
+CSEXTERN CFTypeID ColorSyncProfileGetTypeID(void) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     * returns the CFTypeID for ColorSyncProfiles.
     */
 
-CSEXTERN ColorSyncProfileRef ColorSyncProfileCreate(CFDataRef data, CFErrorRef* error);
+CSEXTERN ColorSyncProfileRef __nullable ColorSyncProfileCreate(CFDataRef data, CFErrorRef* __nullable error) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   data   - profile data
     *   error  - (optional) pointer to the error which will be returned in case of failure
@@ -100,7 +106,7 @@
     *   returns ColorSyncProfileRef or NULL in case of failure
     */
 
-CSEXTERN ColorSyncProfileRef ColorSyncProfileCreateWithURL(CFURLRef url, CFErrorRef* error);
+CSEXTERN ColorSyncProfileRef __nullable ColorSyncProfileCreateWithURL(CFURLRef url, CFErrorRef* __nullable error) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   url    - URL to the profile data.
     *   error  - (optional) pointer to the error which will be returned in case of failure
@@ -108,21 +114,22 @@
     *   returns ColorSyncProfileRef or NULL in case of failure
     */
 
-CSEXTERN ColorSyncProfileRef ColorSyncProfileCreateWithName(CFStringRef name);
+CSEXTERN ColorSyncProfileRef __nullable ColorSyncProfileCreateWithName(CFStringRef name) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   name    - predefined profile name
     *   
     *   returns ColorSyncProfileRef or NULL in case of failure
     */
 
-CSEXTERN ColorSyncProfileRef ColorSyncProfileCreateWithDisplayID (uint32_t displayID);
+    
+CSEXTERN ColorSyncProfileRef __nullable ColorSyncProfileCreateWithDisplayID(uint32_t displayID) CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;
    /*
     *   displayID - system-wide unique display ID (defined by IOKIt); pass 0 for main display.
     *   
     *   returns ColorSyncProfileRef or NULL in case of failure
     */
 
-CSEXTERN ColorSyncProfileRef ColorSyncProfileCreateDeviceProfile (CFStringRef deviceClass, CFUUIDRef deviceID, CFTypeRef profileID);
+CSEXTERN ColorSyncProfileRef __nullable ColorSyncProfileCreateDeviceProfile(CFStringRef deviceClass, CFUUIDRef deviceID, CFTypeRef profileID) CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;
    /*
     *   deviceClass - ColorSync device class 
     *   deviceID    - deviceID registered with ColorSync
@@ -132,20 +139,21 @@
     *
     *   returns ColorSyncProfileRef or NULL in case of failure
     */
+    
 
-CSEXTERN ColorSyncMutableProfileRef ColorSyncProfileCreateMutable(void);
+CSEXTERN ColorSyncMutableProfileRef __nullable ColorSyncProfileCreateMutable(void) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   returns empty ColorSyncMutableProfileRef or NULL in case of failure
     */
 
-CSEXTERN ColorSyncMutableProfileRef ColorSyncProfileCreateMutableCopy(ColorSyncProfileRef prof);
+CSEXTERN ColorSyncMutableProfileRef __nullable ColorSyncProfileCreateMutableCopy(ColorSyncProfileRef prof) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *  prof  - profile from which profile data will be copied to the created profile.
     *   
     *   returns ColorSyncMutableProfileRef or NULL in case of failure
     */
 
-CSEXTERN ColorSyncProfileRef ColorSyncProfileCreateLink (CFArrayRef profileInfo, CFDictionaryRef options);
+CSEXTERN ColorSyncProfileRef __nullable ColorSyncProfileCreateLink (CFArrayRef profileInfo, CFDictionaryRef __nullable options) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   profileInfo  - array of dictionaries, each one containing a profile object and the
     *                       information on the usage of the profile in the transform.
@@ -165,7 +173,7 @@
     *   returns ColorSyncProfileRef or NULL in case of failure
     */
 
-CSEXTERN bool ColorSyncProfileVerify (ColorSyncProfileRef prof, CFErrorRef* errors, CFErrorRef* warnings);
+CSEXTERN bool ColorSyncProfileVerify (ColorSyncProfileRef prof, CFErrorRef* __nullable errors, CFErrorRef* __nullable warnings) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   prof    - profile to be verified
     *
@@ -179,7 +187,8 @@
     *   returns true if profile can be used or false otherwise
     */
 
-CSEXTERN float ColorSyncProfileEstimateGammaWithDisplayID (const int32_t displayID, CFErrorRef* error);
+    
+CSEXTERN float ColorSyncProfileEstimateGammaWithDisplayID (const int32_t displayID, CFErrorRef* __nullable error) CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;
    /*
     *   displayID - system-wide unique display ID (defined by IOKIt)
     *   error     - (optional) pointer to the error which will be returned in
@@ -188,7 +197,7 @@
     *   returns non-zero value if success or 0.0 in case of error.
     */
 
-CSEXTERN float ColorSyncProfileEstimateGamma (ColorSyncProfileRef prof, CFErrorRef* error);
+CSEXTERN float ColorSyncProfileEstimateGamma (ColorSyncProfileRef prof, CFErrorRef* __nullable error) CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;
     /*
     *   prof    - profile to perform estimation on
     *   error   - (optional) pointer to the error which will be returned in
@@ -196,19 +205,37 @@
     *   
     *   returns non-zero value if success or 0.0 in case of error
     */
+    
+CSEXTERN bool ColorSyncProfileGetDisplayTransferFormulaFromVCGT(ColorSyncProfileRef profile,
+                                                                float* redMin,   float* redMax,   float* redGamma,
+                                                                float* greenMin, float* greenMax, float* greenGamma,
+                                                                float* blueMin,  float* blueMax,  float* blueGamma) CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;
+    /*
+     * An utility function converting vcgt tag (if vcgt tag exists in the profile and conversion possible)
+     * to formula components used by CGSetDisplayTransferByFormula.
+     */
+    
+    CSEXTERN CFDataRef __nullable ColorSyncProfileCreateDisplayTransferTablesFromVCGT(ColorSyncProfileRef profile, size_t *nSamplesPerChannel) CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;
+    /*
+     * An utility function creating three tables of floats (redTable, greenTable, blueTable)
+     * each of size nSamplesPerChannel, packed into contiguous memory contained in the CFDataRef
+     *  to be returned from the vcgt tag of the profile (if vcgt tag exists in the profile).
+     * Used by CGSetDisplayTransferByTable.
+     */
+    
 
 #define COLORSYNC_MD5_LENGTH  16
 
 typedef struct { uint8_t digest[COLORSYNC_MD5_LENGTH]; } ColorSyncMD5;
 
-CSEXTERN ColorSyncMD5 ColorSyncProfileGetMD5(ColorSyncProfileRef prof);
+CSEXTERN ColorSyncMD5 ColorSyncProfileGetMD5(ColorSyncProfileRef prof) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /* 
     *   returns MD5 digest for the profile calculated as defined by
     *           ICC specification or a "zero" signature (filled with zeros)
     *           in case of failure
     */
 
-CSEXTERN CFDataRef ColorSyncProfileCopyData (ColorSyncProfileRef prof, CFErrorRef* error);
+CSEXTERN CFDataRef ColorSyncProfileCopyData (ColorSyncProfileRef prof, CFErrorRef* __nullable error) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   prof    - profile to copy the flattened data from
     *   error  - (optional) pointer to the error which will be returned in case of failure
@@ -216,7 +243,7 @@
     *   returns CFDataRef if success or NULL in case of failure 
     */
 
-CSEXTERN CFURLRef ColorSyncProfileGetURL (ColorSyncProfileRef prof, CFErrorRef* error);
+CSEXTERN CFURLRef ColorSyncProfileGetURL (ColorSyncProfileRef prof, CFErrorRef* __nullable error) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   prof   - profile to get URL from
     *   error  - (optional) pointer to the error which will be returned in case of failure
@@ -224,34 +251,34 @@
     *   returns CFURLRef if success or NULL in case of failure 
     */
 
-CSEXTERN CFDataRef ColorSyncProfileCopyHeader (ColorSyncProfileRef prof);
+CSEXTERN CFDataRef ColorSyncProfileCopyHeader (ColorSyncProfileRef prof) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   prof    - profile from which to copy the header
     *   
     *   returns CFDataRef containing profile header (in host endianess) or NULL in case of failure 
     */
 
-CSEXTERN void ColorSyncProfileSetHeader (ColorSyncMutableProfileRef prof, CFDataRef header);
+CSEXTERN void ColorSyncProfileSetHeader (ColorSyncMutableProfileRef prof, CFDataRef header) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   prof        - profile in which to set the header
     *   header  - CFDataRef containing the header data (must be in host endianess)
     */
 
-CSEXTERN CFStringRef ColorSyncProfileCopyDescriptionString (ColorSyncProfileRef prof);
+CSEXTERN CFStringRef __nullable ColorSyncProfileCopyDescriptionString (ColorSyncProfileRef prof) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   prof    - profile from which to copy description string
     *   
     *   returns CFStringRef containing profile description localized to current locale
     */
 
-CSEXTERN CFArrayRef ColorSyncProfileCopyTagSignatures (ColorSyncProfileRef prof);
+CSEXTERN CFArrayRef __nullable ColorSyncProfileCopyTagSignatures (ColorSyncProfileRef prof) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   prof    - profile from which to copy tag signatures
     *   
     *   returns CFArray with signatures (CFStringRef) of tags in the profile 
     */
 
-CSEXTERN bool ColorSyncProfileContainsTag (ColorSyncProfileRef prof, CFStringRef signature);
+CSEXTERN bool ColorSyncProfileContainsTag (ColorSyncProfileRef prof, CFStringRef signature) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   prof        - profile in which to search for the tag
     *   signature   - signature of the tag to be searched for
@@ -259,7 +286,7 @@
     *   returns true if tag exists or false if does not 
     */
 
-CSEXTERN CFDataRef ColorSyncProfileCopyTag (ColorSyncProfileRef prof, CFStringRef signature);
+CSEXTERN CFDataRef __nullable ColorSyncProfileCopyTag (ColorSyncProfileRef prof, CFStringRef signature) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   prof             - profile from which to copy the tag
     *   signature   - signature of the tag to be copied
@@ -267,14 +294,14 @@
     *   returns CFDataRef containing tag data or NULL in case of failure 
     */
 
-CSEXTERN void ColorSyncProfileSetTag (ColorSyncMutableProfileRef prof, CFStringRef signature, CFDataRef data);
+CSEXTERN void ColorSyncProfileSetTag (ColorSyncMutableProfileRef prof, CFStringRef signature, CFDataRef data) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   prof           - profile in which to set the tag
     *   signature - signature of the tag to be set in the profile
     *   data          - CFDataRef containing the tag data
     */
 
-CSEXTERN void ColorSyncProfileRemoveTag (ColorSyncMutableProfileRef prof, CFStringRef signature);
+CSEXTERN void ColorSyncProfileRemoveTag (ColorSyncMutableProfileRef prof, CFStringRef signature) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   prof              - profile from which to remove the tag
     *   signature    - signature of the tag to be removed
@@ -282,23 +309,6 @@
     *   returns true if success or false in case of failure 
     */
 
-CSEXTERN bool ColorSyncProfileGetDisplayTransferFormulaFromVCGT(ColorSyncProfileRef profile,
-                                                 float* redMin,   float* redMax,   float* redGamma,
-                                                 float* greenMin, float* greenMax, float* greenGamma,
-                                                 float* blueMin,  float* blueMax,  float* blueGamma);
-   /*
-    * An utility function converting vcgt tag (if vcgt tag exists in the profile and conversion possible)
-    * to formula components used by CGSetDisplayTransferByFormula.
-    */
-
-CSEXTERN CFDataRef ColorSyncProfileCreateDisplayTransferTablesFromVCGT(ColorSyncProfileRef profile, size_t *nSamplesPerChannel);
-   /*
-    * An utility function creating three tables of floats (redTable, greenTable, blueTable)
-    * each of size nSamplesPerChannel, packed into contiguous memory contained in the CFDataRef
-    *  to be returned from the vcgt tag of the profile (if vcgt tag exists in the profile).
-    * Used by CGSetDisplayTransferByTable.
-    */
-
 
 typedef bool (*ColorSyncProfileIterateCallback)(CFDictionaryRef profileInfo, void* userInfo);
    /*
@@ -307,10 +317,10 @@
     *   2. if the ColorSyncProfileIterateCallback returns false, the iteration stops
     */
 
-CSEXTERN void ColorSyncIterateInstalledProfiles (ColorSyncProfileIterateCallback callBack, 
-                                        uint32_t *                      seed,
-                                        void*                           userInfo,
-                                        CFErrorRef*                     error);
+CSEXTERN void ColorSyncIterateInstalledProfiles (ColorSyncProfileIterateCallback __nullable callBack,
+                                        uint32_t *                               __nullable seed,
+                                        void*                                    __nullable userInfo,
+                                        CFErrorRef*                              __nullable error) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     * callBack - pointer to a client provided function (can be NULL)
     * seed     - pointer to a cache seed owned by the client (can be NULL)
@@ -318,7 +328,8 @@
     *
     */
 
-CSEXTERN bool ColorSyncProfileInstall(ColorSyncProfileRef profile, CFStringRef domain, CFStringRef subpath, CFErrorRef* error);
+    
+CSEXTERN bool ColorSyncProfileInstall(ColorSyncProfileRef profile, CFStringRef domain, CFStringRef subpath, CFErrorRef* __nullable error) CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;
    /*
     * profile   - profile to be installed
     * domain    - either kColorSyncProfileComputerDomain or kColorSyncProfileUserDomain.
@@ -335,7 +346,7 @@
     *             bool value true is returned if success or false in case of error.
     */
     
-CSEXTERN bool ColorSyncProfileUninstall(ColorSyncProfileRef profile, CFErrorRef* error);
+CSEXTERN bool ColorSyncProfileUninstall(ColorSyncProfileRef profile, CFErrorRef* __nullable error) CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED;
    /*
     * profile   - profile to be uninstalled. This profile must return a valid url for ColorSyncProfileGetURL,
     *             i.e. it must be created with ColorSyncProfileCreateWithURL. Also, the url
@@ -346,6 +357,7 @@
     *             bool value true is returned if success or false in case of error.
     */
     
+
     /********************************************************************************************
     *                                                                                           *
     *   For further information on ICC profiles refer to ICC profile specification published    *
@@ -361,4 +373,8 @@
 }
 #endif
 
+CF_ASSUME_NONNULL_END
+
+CF_IMPLICIT_BRIDGING_DISABLED
+
 #endif /* __COLORSYNCPROFILE__ */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncTransform.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncTransform.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncTransform.h	2017-11-12 14:40:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncTransform.h	2018-05-15 12:31:05.000000000 -0700
@@ -15,12 +15,16 @@
 
 typedef struct CF_BRIDGED_TYPE(id) ColorSyncTransform* ColorSyncTransformRef;
 
-CSEXTERN CFTypeID ColorSyncTransformGetTypeID(void);
+CF_IMPLICIT_BRIDGING_ENABLED
+
+CF_ASSUME_NONNULL_BEGIN
+
+CSEXTERN CFTypeID ColorSyncTransformGetTypeID(void) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     * returns the CFTypeID for ColorSyncTransforms.
     */
 
-CSEXTERN ColorSyncTransformRef ColorSyncTransformCreate (CFArrayRef profileSequence, CFDictionaryRef options);
+CSEXTERN ColorSyncTransformRef __nullable ColorSyncTransformCreate (CFArrayRef __nullable profileSequence, CFDictionaryRef __nullable options) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   profileSequence  - array of dictionaries, each one containing a profile object and the
     *                      information on the usage of the profile in the transform.
@@ -41,14 +45,14 @@
     */
 
 
-CSEXTERN CFTypeRef ColorSyncTransformCopyProperty(ColorSyncTransformRef transform, CFTypeRef key, CFDictionaryRef options);
+CSEXTERN CFTypeRef __nullable ColorSyncTransformCopyProperty(ColorSyncTransformRef transform, CFTypeRef key, CFDictionaryRef __nullable options) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   transform - transform from which to copy the property
     *   key       - CFTypeRef to be used as a key to identify the property
     */
 
 
-CSEXTERN void ColorSyncTransformSetProperty(ColorSyncTransformRef transform, CFTypeRef key, CFTypeRef property);
+CSEXTERN void ColorSyncTransformSetProperty(ColorSyncTransformRef transform, CFTypeRef key, __nullable CFTypeRef property) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
    /*
     *   transform - transform in which to set the property
     *   key       - CFTypeRef to be used as a key to identify the property
@@ -99,7 +103,7 @@
                                          ColorSyncDataLayout dstLayout, size_t dstBytesPerRow,
                                          const void* src, ColorSyncDataDepth srcDepth,
                                          ColorSyncDataLayout srcLayout, size_t srcBytesPerRow,
-                                         CFDictionaryRef options);
+                                         __nullable CFDictionaryRef options) CS_AVAILABLE_BUT_DEPRECATED(10.4, 10.14) CS_UNAVAILABLE_EMBEDDED;
    /*
     *   transform         - transform to be used for converting color
     *   width             - width of the image in pixels
@@ -116,49 +120,51 @@
     *   returns true if conversion was successful or false otherwise 
     */
 
-
+    /* This function is deprecated for performance reasons. Color conversions are computationally intensive
+     * and the recommended way to perform these is by using the vImage Converter with ColorSync Code Fragment.
+     * vImage employs vectorized code which is not only faster but also more battery efficient.
+     * Please visit the following link to see a sample application of vImage used in conjunction with ColorSync.
+     * <https://developer.apple.com/library/prerelease/content/samplecode/convertImage/Listings/convertImage_main_c.html>
+     * More details regarding ColorSync Code Fragments are included below, as well.
+     */
+    
 /* Keys and values for profile specific info and options */
-CSEXTERN CFStringRef kColorSyncProfile;
-CSEXTERN CFStringRef kColorSyncRenderingIntent;
+CSEXTERN CFStringRef kColorSyncProfile CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
+CSEXTERN CFStringRef kColorSyncRenderingIntent CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
 
     /* Legal values for kColorSyncRenderingIntent */
-        CSEXTERN CFStringRef kColorSyncRenderingIntentPerceptual;
-        CSEXTERN CFStringRef kColorSyncRenderingIntentRelative;
-        CSEXTERN CFStringRef kColorSyncRenderingIntentSaturation;
-        CSEXTERN CFStringRef kColorSyncRenderingIntentAbsolute;
-        CSEXTERN CFStringRef kColorSyncRenderingIntentUseProfileHeader;
+        CSEXTERN CFStringRef kColorSyncRenderingIntentPerceptual CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
+        CSEXTERN CFStringRef kColorSyncRenderingIntentRelative CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
+        CSEXTERN CFStringRef kColorSyncRenderingIntentSaturation CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
+        CSEXTERN CFStringRef kColorSyncRenderingIntentAbsolute CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
+        CSEXTERN CFStringRef kColorSyncRenderingIntentUseProfileHeader CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
 
-CSEXTERN CFStringRef kColorSyncTransformTag;
+CSEXTERN CFStringRef kColorSyncTransformTag CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
 
     /* Legal values for kColorSyncTransformTag */
-        CSEXTERN CFStringRef kColorSyncTransformDeviceToPCS;
-        CSEXTERN CFStringRef kColorSyncTransformPCSToPCS;
-        CSEXTERN CFStringRef kColorSyncTransformPCSToDevice;
-        CSEXTERN CFStringRef kColorSyncTransformDeviceToDevice;
-        CSEXTERN CFStringRef kColorSyncTransformGamutCheck;
+        CSEXTERN CFStringRef kColorSyncTransformDeviceToPCS CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
+        CSEXTERN CFStringRef kColorSyncTransformPCSToPCS CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
+        CSEXTERN CFStringRef kColorSyncTransformPCSToDevice CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
+        CSEXTERN CFStringRef kColorSyncTransformDeviceToDevice CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
+        CSEXTERN CFStringRef kColorSyncTransformGamutCheck CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
 
-CSEXTERN CFStringRef kColorSyncBlackPointCompensation;
+CSEXTERN CFStringRef kColorSyncBlackPointCompensation CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
 
 /* Global transform options */
-CSEXTERN CFStringRef kColorSyncPreferredCMM;       /* ColorSyncCMMRef of the preferred CMM */
-CSEXTERN CFStringRef kColorSyncConvertQuality;
+CSEXTERN CFStringRef kColorSyncPreferredCMM CS_AVAILABLE_STARTING(10.4) CS_UNAVAILABLE_EMBEDDED; /* ColorSyncCMMRef of the preferred CMM */
+CSEXTERN CFStringRef kColorSyncConvertQuality CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
 
     /* Legal values for kColorSyncConvertQuality */
-        CSEXTERN CFStringRef kColorSyncBestQuality;      /* do not coalesce profile transforms (default) */
-        CSEXTERN CFStringRef kColorSyncNormalQuality;    /* coalesce all transforms */
-        CSEXTERN CFStringRef kColorSyncDraftQuality;     /* coalesce all transforms, do not interpolate */
-
-/* Conversion options */
-CSEXTERN CFStringRef kColorSyncConvertThreadCount;   /* applies to large amounts of data; 0 for number of CPUs */
-CSEXTERN CFStringRef kColorSyncConvertUseVectorUnit; /* applies to large amounts of data; CFBooleanRef value; default true*/
-CSEXTERN CFStringRef kColorSyncConvertUseExtendedRange; /* applies to large amounts of data; CFBooleanRef value; default true*/
+        CSEXTERN CFStringRef kColorSyncBestQuality CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);      /* do not coalesce profile transforms (default) */
+        CSEXTERN CFStringRef kColorSyncNormalQuality CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);    /* coalesce all transforms */
+        CSEXTERN CFStringRef kColorSyncDraftQuality CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);     /* coalesce all transforms, do not interpolate */
 
 /* Public keys for copying transform properties */
 
-CSEXTERN CFStringRef kColorSyncTranformInfo;         /* dictionary with the following keys */
-    CSEXTERN CFStringRef kColorSyncTransformCreator; /* name of the CMM that created the transform */
-    CSEXTERN CFStringRef kColorSyncTransformSrcSpace;
-    CSEXTERN CFStringRef kColorSyncTransformDstSpace;
+CSEXTERN CFStringRef kColorSyncTransformInfo CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);        /* dictionary with the following keys */
+    CSEXTERN CFStringRef kColorSyncTransformCreator CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED); /* name of the CMM that created the transform */
+    CSEXTERN CFStringRef kColorSyncTransformSrcSpace CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
+    CSEXTERN CFStringRef kColorSyncTransformDstSpace CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
 
 /*
  * =============================
@@ -194,18 +200,18 @@
  */
  
     
-CSEXTERN CFStringRef kColorSyncTransformCodeFragmentType;           /* CFSTR("com.apple.cmm.CodeFragmentType")  */
-CSEXTERN CFStringRef kColorSyncTransformCodeFragmentMD5;            /* CFSTR("com.apple.cmm.CodeFragmentMD5")  */
-CSEXTERN CFStringRef kColorSyncTransformFullConversionData;         /* CFSTR("com.apple.cmm.FullConversion") */
-CSEXTERN CFStringRef kColorSyncTransformSimplifiedConversionData;   /* CFSTR("com.apple.cmm.SimplifiedConversion") */
-CSEXTERN CFStringRef kColorSyncTransformParametricConversionData;   /* CFSTR("com.apple.cmm.ParametricConversion") */
+CSEXTERN CFStringRef kColorSyncTransformCodeFragmentType CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);           /* CFSTR("com.apple.cmm.CodeFragmentType")  */
+CSEXTERN CFStringRef kColorSyncTransformCodeFragmentMD5 CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);            /* CFSTR("com.apple.cmm.CodeFragmentMD5")  */
+CSEXTERN CFStringRef kColorSyncTransformFullConversionData CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);         /* CFSTR("com.apple.cmm.FullConversion") */
+CSEXTERN CFStringRef kColorSyncTransformSimplifiedConversionData CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);   /* CFSTR("com.apple.cmm.SimplifiedConversion") */
+CSEXTERN CFStringRef kColorSyncTransformParametricConversionData CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);   /* CFSTR("com.apple.cmm.ParametricConversion") */
 
 /*
  * Matrix: represented as a CFArray of three CFArrays of four CFNumbers (Float32)
  *         each, performin the following matrix operation
  *         y[3] = 3x3 matrix *x[3] + 3x1 vector (last column)
  */
-CSEXTERN CFStringRef kColorSyncConversionMatrix;        /* CFSTR("com.apple.cmm.Matrix") */
+CSEXTERN CFStringRef kColorSyncConversionMatrix CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);        /* CFSTR("com.apple.cmm.Matrix") */
 
 /*
  * Tone Rendering Curves:
@@ -222,14 +228,14 @@
  *                  represented as CFData containing a Float32 table[gridPoints]
  */
  
-CSEXTERN CFStringRef kColorSyncConversionParamCurve0;   /* CFSTR("com.apple.cmm.ParamCurve0") */
-CSEXTERN CFStringRef kColorSyncConversionParamCurve1;   /* CFSTR("com.apple.cmm.ParamCurve1") */
-CSEXTERN CFStringRef kColorSyncConversionParamCurve2;   /* CFSTR("com.apple.cmm.ParamCurve2") */
-CSEXTERN CFStringRef kColorSyncConversionParamCurve3;   /* CFSTR("com.apple.cmm.ParamCurve3") */
-CSEXTERN CFStringRef kColorSyncConversionParamCurve4;   /* CFSTR("com.apple.cmm.ParamCurve4") */
-CSEXTERN CFStringRef kColorSyncConversion1DLut;         /* CFSTR("com.apple.cmm.1D-LUT") */
-CSEXTERN CFStringRef kColorSyncConversionGridPoints;    /* CFSTR("com.apple.cmm.GridPointCount") */
-CSEXTERN CFStringRef kColorSyncConversionChannelID;     /* CFSTR("com.apple.cmm.ChannelID") */
+CSEXTERN CFStringRef kColorSyncConversionParamCurve0 CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);   /* CFSTR("com.apple.cmm.ParamCurve0") */
+CSEXTERN CFStringRef kColorSyncConversionParamCurve1 CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);   /* CFSTR("com.apple.cmm.ParamCurve1") */
+CSEXTERN CFStringRef kColorSyncConversionParamCurve2 CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);   /* CFSTR("com.apple.cmm.ParamCurve2") */
+CSEXTERN CFStringRef kColorSyncConversionParamCurve3 CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);   /* CFSTR("com.apple.cmm.ParamCurve3") */
+CSEXTERN CFStringRef kColorSyncConversionParamCurve4 CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);   /* CFSTR("com.apple.cmm.ParamCurve4") */
+CSEXTERN CFStringRef kColorSyncConversion1DLut CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);         /* CFSTR("com.apple.cmm.1D-LUT") */
+CSEXTERN CFStringRef kColorSyncConversionGridPoints CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);    /* CFSTR("com.apple.cmm.GridPointCount") */
+CSEXTERN CFStringRef kColorSyncConversionChannelID CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);     /* CFSTR("com.apple.cmm.ChannelID") */
 
 /*
  * Multi-dimensional lookup with interpolation:
@@ -242,10 +248,10 @@
  */
  
 
-CSEXTERN CFStringRef kColorSyncConversion3DLut;      /* CFSTR("com.apple.cmm.3D-LUT") */
-CSEXTERN CFStringRef kColorSyncConversionNDLut;      /* CFSTR("com.apple.cmm.ND-LUT") */
-CSEXTERN CFStringRef kColorSyncConversionInpChan;    /* CFSTR("com.apple.cmm.InputChannels") */
-CSEXTERN CFStringRef kColorSyncConversionOutChan;    /* CFSTR("com.apple.cmm.OutputChannels") */
+CSEXTERN CFStringRef kColorSyncConversion3DLut CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);      /* CFSTR("com.apple.cmm.3D-LUT") */
+CSEXTERN CFStringRef kColorSyncConversionNDLut CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);      /* CFSTR("com.apple.cmm.ND-LUT") */
+CSEXTERN CFStringRef kColorSyncConversionInpChan CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);    /* CFSTR("com.apple.cmm.InputChannels") */
+CSEXTERN CFStringRef kColorSyncConversionOutChan CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);    /* CFSTR("com.apple.cmm.OutputChannels") */
 
 /*
  * Black Point Compensation: represented as an CFArray of CFNumbers (Float32)
@@ -254,9 +260,32 @@
  * 2. Scaling in XYZ: CFArray containing six numbers.
  */
  
-CSEXTERN CFStringRef kColorSyncConversionBPC;   /* CFSTR("com.apple.cmm.BPC") */
+CSEXTERN CFStringRef kColorSyncConversionBPC CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);   /* CFSTR("com.apple.cmm.BPC") */
+
+CSEXTERN CFStringRef kColorSyncFixedPointRange CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED); /* CFSTR("com.apple.cmm.FixedPointRange") */
+
+CSEXTERN CFTypeRef ColorSyncCreateCodeFragment(CFArrayRef profileSequence, CFDictionaryRef options) CS_AVAILABLE_PUBLIC_STARTING(10.4, CS_UNAVAILABLE_PUBLIC_EMBEDDED);
+/*
+ *   profileSequence  - array of dictionaries, each one containing a profile object and the
+ *                      information on the usage of the profile in the code fragment.
+ *
+ *               Required keys:
+ *               ==============
+ *                      kColorSyncProfile           : ColorSyncProfileRef
+ *                      kColorSyncRenderingIntent   : CFStringRef defining rendering intent
+ *                      kColorSyncTransformTag      : CFStringRef defining which tags to use
+ *               Optional key:
+ *               =============
+ *                      kColorSyncBlackPointCompensation : CFBooleanRef to enable/disable BPC
+ *
+ *   options      - dictionary with additional options as in case of creating ColorSyncTransform
+ *
+ *   returns CFTypeRef representing ColorSyncCodeFragment or NULL in case of failure
+ */
+    
+CF_ASSUME_NONNULL_END
 
-CSEXTERN CFStringRef kColorSyncFixedPointRange; /* CFSTR("com.apple.cmm.FixedPointRange") */
+CF_IMPLICIT_BRIDGING_DISABLED
 
 #ifdef __cplusplus
 }

```