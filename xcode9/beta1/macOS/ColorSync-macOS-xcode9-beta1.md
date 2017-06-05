#ColorSync.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSync.h	2017-05-07 17:58:36.000000000 -0400
@@ -0,0 +1,17 @@
+/*
+ * ColorSync- ColorSync.h
+ * Copyright (c)  2008 Apple Inc.
+ * All rights reserved.
+ */
+
+#ifndef __COLORSYNC_MAIN_HEADER__
+#define __COLORSYNC_MAIN_HEADER__
+
+#include <ColorSync/ColorSyncBase.h>
+#include <ColorSync/ColorSyncProfile.h>
+#include <ColorSync/ColorSyncTransform.h>
+#include <ColorSync/ColorSyncCMM.h>
+#include <ColorSync/ColorSyncDevice.h>
+
+#endif /* __COLORSYNC_MAIN_HEADER__ */
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncBase.h	2017-05-07 17:58:36.000000000 -0400
@@ -0,0 +1,69 @@
+/*
+ * ColorSync - ColorSyncBase.h
+ * Copyright (c)  2008 Apple Inc.
+ * All rights reserved.
+ */
+
+#ifndef __COLORSYNCBASE__
+#define __COLORSYNCBASE__
+
+#include <CoreFoundation/CoreFoundation.h>
+#include <CoreFoundation/CFBase.h>
+#include <CoreFoundation/CFAvailability.h>
+#include <stdint.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+#if !defined(__CS_HAS_COMPILER_ATTRIBUTE)
+    #if defined(__has_attribute)
+        #define __CS_HAS_COMPILER_ATTRIBUTE(attribute) __has_attribute(attribute)
+    #elif defined(__GNUC__) && __GNUC__ >= 4
+        #define __CS_HAS_COMPILER_ATTRIBUTE(attribute) (1)
+    #else
+        #define __CS_HAS_COMPILER_ATTRIBUTE(attribute) (0)
+    #endif
+#endif
+    
+#if !defined(CSEXTERN)
+    #if defined(_MSC_VER)
+        #if defined(CG_BUILDING_CG)
+            #define CSEXTERN __declspec(dllexport) extern
+        #else
+            #define CSEXTERN __declspec(dllimport) extern
+        #endif
+    #else
+        #define CSEXTERN    __attribute__((visibility("default"))) extern
+    #endif
+#endif
+
+#if !defined(CSEXPORT)
+    #if defined(_MSC_VER)
+        #if defined(CG_BUILDING_CG)
+            #define CSEXPORT __declspec(dllexport)
+        #else
+            #define CSEXPORT __declspec(dllimport)
+        #endif
+    #else
+        #define CSEXPORT    __attribute__((visibility("default")))
+    #endif
+#endif
+
+#if !defined(CSLOCAL)
+    #if __CS_HAS_COMPILER_ATTRIBUTE(visibility)
+        #if defined(__cplusplus)
+            #define CSLOCAL extern "C" __attribute__((visibility("hidden")))
+        #else
+            #define CSLOCAL extern __attribute__((visibility("hidden")))
+        #endif
+    #else
+        #define CSLOCAL CSEXTERN
+    #endif
+#endif /* !defined(CSLOCAL) */
+    
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* __COLORSYNCBASE__ */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncCMM.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncCMM.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncCMM.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncCMM.h	2017-05-07 17:58:36.000000000 -0400
@@ -0,0 +1,109 @@
+/*
+ * ColorSync - ColorSyncCMM.h
+ * Copyright (c)  2008 Apple Inc.
+ * All rights reserved.
+ */
+
+#ifndef __COLORSYNCCMM__
+#define __COLORSYNCCMM__
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+#include <ColorSync/ColorSyncProfile.h>
+#include <ColorSync/ColorSyncTransform.h>
+
+/*
+ * Notes:
+ *  - Color conversions are performed by a Color Management Module (CMM) which is a plugin to ColorSync.
+ *  - ColorSync contains Apple CMM, which is not replaceable, but third parties can install their own CMMs
+ *  - ColorSync provides access to installed CMMs as well as those that can be part of the application bundle.
+ *  - CMM can be selected and specified as a preferred CMM per color transform created by the application 
+ *  - if the third party CMM fails to perform a task, Apple CMM will take it over
+ *  - ColorSyncCMMRef is a light weight wrapper of CFBundleRef
+ *  - See /Developer/Examples/ColorSync/DemoCMM
+ */
+
+typedef struct CF_BRIDGED_TYPE(id) ColorSyncCMM* ColorSyncCMMRef;
+
+CSEXTERN CFTypeID ColorSyncCMMGetTypeID(void);
+   /*
+    * returns the CFTypeID for ColorSyncCMMs.
+    */
+
+CSEXTERN ColorSyncCMMRef ColorSyncCMMCreate(CFBundleRef cmmBundle);
+
+CSEXTERN CFBundleRef ColorSyncCMMGetBundle(ColorSyncCMMRef); // will return NULL for built-in Apple CMM
+
+CSEXTERN CFStringRef ColorSyncCMMCopyLocalizedName(ColorSyncCMMRef); // needed to get the name of built-in CMM
+
+CSEXTERN CFStringRef ColorSyncCMMCopyCMMIdentifier(ColorSyncCMMRef); // needed to get the identifier of built-in CMM
+
+typedef bool (*ColorSyncCMMIterateCallback)(ColorSyncCMMRef cmm, void* userInfo);
+   /*
+    * Note:  If the ColorSyncCMMIterateCallback returns false, the iteration stops
+    *
+    */
+
+CSEXTERN void ColorSyncIterateInstalledCMMs (ColorSyncCMMIterateCallback callBack, void* userInfo);
+   /*
+    *  callBack   - pointer to a client provided function
+    *  user Info  - (optional) pointer to the userIndo to be passed to the callback
+    *
+    */
+
+
+/*
+* ==========================================================================================
+* This part defines the interface for developers of third party CMMs for ColorSync.
+* ==========================================================================================
+*/
+
+typedef bool (*CMMInitializeLinkProfileProc) (ColorSyncMutableProfileRef, CFArrayRef profileInfo, CFDictionaryRef options);
+
+typedef bool (*CMMInitializeTransformProc) (ColorSyncTransformRef, CFArrayRef profileInfo, CFDictionaryRef options);
+
+typedef bool (*CMMApplyTransformProc)(ColorSyncTransformRef transform, size_t width, size_t height,
+                                      size_t dstPlanes, void* dst[], ColorSyncDataDepth dstDepth,
+                                      ColorSyncDataLayout dstFormat, size_t dstBytesPerRow,
+                                      size_t srcPlanes, const void* src[], ColorSyncDataDepth srcDepth,
+                                      ColorSyncDataLayout srcFormat, size_t srcBytesPerRow,
+                                      CFDictionaryRef options);
+
+typedef CFTypeRef (*CMMCreateTransformPropertyProc)(ColorSyncTransformRef transform, CFTypeRef key, CFDictionaryRef options);
+
+CSEXTERN CFStringRef kCMMInitializeLinkProfileProcName;     /* CMMInitializeLinkProfileProcName   */
+CSEXTERN CFStringRef kCMMInitializeTransformProcName;       /* CMMInitializeTransformProcName     */
+CSEXTERN CFStringRef kCMMApplyTransformProcName;            /* CMMApplyTransformProcName          */
+CSEXTERN CFStringRef kCMMCreateTransformPropertyProcName;   /* CMMCreateTransformPropertyProcName */
+
+/*
+* Following keys are expected to be present in the CMM bundle info dictionary:
+*
+* Standard Mac OS X bundle keys:
+*              kCFBundleExecutableKey
+*              kCFBundleIdentifierKey
+*              kCFBundleVersionKey
+*              kCFBundleNameKey
+*
+* CMM specific keys:
+*              kCMMInitializeLinkProfileProcName  -  CFStringRef of the name of a CMMInitializeLinkProfile
+*                                                    function implemented in the CMM bundle executable.
+*
+*              kCMMInitializeTransformProcName    -  CFStringRef of the name of a CMMInitializeTransform
+*                                                    function implemented in the CMM bundle executable.
+*
+*              kCMMApplyTransformProcName         -  CFStringRef of the name of a CMMApplyTransform function
+*                                                    implemented in the CMM bundle executable.
+*
+*              kCMMCreateTransformPropertyProcName - CFStringRef of the name of a CMMCreateTransformProperty
+*                                                    function implemented in the CMM bundle executable.
+*                                                    Optional.
+*/
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* __COLORSYNCCMM__ */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncDevice.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncDevice.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncDevice.h	2017-05-07 17:58:36.000000000 -0400
@@ -0,0 +1,240 @@
+/*
+ * ColorSync - ColorSyncDevice.h
+ * Copyright (c)  2008 Apple Inc.
+ * All rights reserved.
+ */
+
+#ifndef __COLORSYNCDEVICE__
+#define __COLORSYNCDEVICE__
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+#include <ColorSync/ColorSyncProfile.h>
+
+CSEXTERN CFStringRef kColorSyncDeviceID;                /* CFUUIDRef */
+CSEXTERN CFStringRef kColorSyncDeviceClass;             /* one of the below : */
+    CSEXTERN CFStringRef kColorSyncCameraDeviceClass;   /* cmra */
+    CSEXTERN CFStringRef kColorSyncDisplayDeviceClass;  /* mntr */
+    CSEXTERN CFStringRef kColorSyncPrinterDeviceClass;  /* prtr */
+    CSEXTERN CFStringRef kColorSyncScannerDeviceClass;  /* scnr */
+
+CSEXTERN CFStringRef kColorSyncDeviceProfileURL;
+
+CSEXTERN CFStringRef kColorSyncDeviceDescription;       /* CFString with a name in current locale */
+CSEXTERN CFStringRef kColorSyncDeviceDescriptions;      /* CFDictionary with localized names */
+
+CSEXTERN CFStringRef kColorSyncFactoryProfiles;         /* CFDictionary containing factory profile info */
+CSEXTERN CFStringRef kColorSyncCustomProfiles;          /* CFDictionary containing custom profile info */
+
+CSEXTERN CFStringRef kColorSyncDeviceModeDescription;   /* CFString, e.g. Glossy, Best Quality */
+CSEXTERN CFStringRef kColorSyncDeviceModeDescriptions;  /* CFDictionary with localized mode names */
+CSEXTERN CFStringRef kColorSyncDeviceDefaultProfileID;  /* see below */
+CSEXTERN CFStringRef kColorSyncDeviceHostScope;         /* currently only kCFPreferencesCurrentHost is supported */
+CSEXTERN CFStringRef kColorSyncDeviceUserScope;         /* kCFPreferences{Current,Any}User */
+CSEXTERN CFStringRef kColorSyncProfileHostScope;        /* currently only kCFPreferencesCurrentHost is supported */
+CSEXTERN CFStringRef kColorSyncProfileUserScope;        /* kCFPreferences{Current,Any}User */
+
+CSEXTERN CFStringRef kColorSyncDeviceProfileIsFactory;  /* Present in ColorSyncDeviceProfileInfo dictionary.*/
+                                                        /* See ColorSyncDeviceProfileIterateCallback below. */
+CSEXTERN CFStringRef kColorSyncDeviceProfileIsDefault;  /* ditto */
+CSEXTERN CFStringRef kColorSyncDeviceProfileIsCurrent;  /* ditto */
+CSEXTERN CFStringRef kColorSyncDeviceProfileID;         /* ditto */
+
+CSEXTERN CFStringRef kColorSyncDeviceRegisteredNotification;          /* com.apple.ColorSync.DeviceRegisteredNotification */
+CSEXTERN CFStringRef kColorSyncDeviceUnregisteredNotification;        /* com.apple.ColorSync.DeviceUnregisteredNotification */
+CSEXTERN CFStringRef kColorSyncDeviceProfilesNotification;            /* com.apple.ColorSync.DeviceProfilesNotification */
+CSEXTERN CFStringRef kColorSyncDisplayDeviceProfilesNotification;     /* com.apple.ColorSync.DisplayProfileNotification */
+CSEXTERN CFStringRef kColorSyncProfileRepositoryChangeNotification;   /* com.apple.ColorSync.ProfileRepositoryChangeNotification */
+CSEXTERN CFStringRef kColorSyncRegistrationUpdateWindowServer;        /* com.apple.ColorSync.kColorSyncRegistrationUpdateWindowServer */
+    
+CSEXTERN bool ColorSyncRegisterDevice (CFStringRef deviceClass, CFUUIDRef deviceID, CFDictionaryRef deviceInfo);
+   /*
+    *   deviceInfo  -a dictionary containing information needed to register a device.
+    *   ----------------------------------------------------------------------------
+    *               
+    *               Required keys:
+    *               ==============
+    *                   kColorSyncDeviceDescriptions: CFDictionary with localized names of the device.
+    *                                                 Localization keys must be five character strings
+    *                                                 containing language code and region code in the
+    *                                                 lc_RG format and it must contain (at least) the "en_US" locale.
+    *                   kColorSyncFactoryProfiles   : CFDictionary with factory profile info CFDictionaries
+    *                                                 The keys are the profile IDs and the values
+    *                                                 are the profile info dictionaries.
+    *               Optional keys:
+    *               ==============
+    *                   kColorSyncDeviceHostScope   : host scope of the device;
+    *                                                 one of kCFPreferences{Current,Any}Host;
+    *                                                 if unspecified kCFPreferencesCurrentHost is
+    *                                                 assumed.
+    *                   kColorSyncDeviceUserScope   : user scope of the device;
+    *                                                 one of kCFPreferences{Current,Any}User;
+    *                                                 if unspecified kCFPreferencesCurrentUser is
+    *                                                 assumed.
+    *
+    *           factory profiles dictionary - value for the key kColorSyncFactoryProfiles in deviceInfo
+    *           -------------------------------------------------------------------------------------
+    *               Required keys and values:
+    *               ========================
+    *                   Each profile is identified by a ProfileID (of CFStringRef type) which used as the key.
+    *                   Value associated with the key is a  profile info dictionary
+    *                   that describes an individual device profile.
+    *
+    *                   kColorSyncDeviceDefaultProfileID: the associated value must be one of the ProfileID
+    *                                                     present in the dictionary. Presence of this 
+    *                                                     key is not required if there is only one factory profile.
+    *
+    *                   profile info CFDictionary
+    *                   --------------------------------
+    *                   Required keys:
+    *                   ==============
+    *                       kColorSyncDeviceProfileURL      :CFURLRef of the profile to be registered
+    *                       kColorSyncDeviceModeDescriptions:CFDictionary with localized device mode
+    *                                                        names for the profile. Localization keys 
+    *                                                        must be five character strings containing
+    *                                                        language code and region code in the lc_RG 
+    *                                                        format and it must contain (at least) the
+    *                                                        "en_US" locale.
+    *                                                        E.g. "en_US" "Glossy Paper with best quality"
+    *
+    * Example of deviceInfo dictionary:
+    *
+    *   <<
+    *       kColorSyncDeviceDescriptions   <<
+    *                                           en_US  My Little Printer
+    *                                           de_DE  Mein Kleiner Drucker
+    *                                           fr_FR  Mon petit immprimeur
+    *                                           ...
+    *                                       >>
+    *       kColorSyncFactoryProfiles       <<
+    *                                           CFSTR("Profile 1")  <<
+    *                                                                   kColorSyncDeviceProfileURL    {CFURLRef}
+    *
+    *                                                                   kColorSyncDeviceModeDescriptions    <<
+    *                                                                                                           en_US Glossy Paper
+    *                                                                                                           de_DE Glanzpapier
+    *                                                                                                           fr_FR Papier glace
+    *                                                                                                           ...
+    *                                                                                                       >>
+    *                                           ...
+    *                                           
+    *                                           kColorSyncDeviceDefaultProfileID  CFSTR("Profile 1")
+    *                                       >>
+    *       kColorSyncDeviceUserScope   kCFPreferencesAnyUser
+    *
+    *       kColorSyncDeviceHostScope   kCFPreferencesCurrentHost
+    *   <<
+    *
+    * Notes:    1. Scope for factory profiles is exactly the same as the device scope.
+    *           2. Pass kCFNull in lieu of the profile URL or no URl key/value pair at all if 
+    *              factory profile is not available. This will enable setting custom profile.
+    *           3. For the reasons of compatibility with legacy API, it is recommended that the
+    *              profile keys are created as CFStrings from uint32_t numbers as follows:
+    *              CFStringRef key = CFStringCreateWithFormat(NULL, NULL, CFSTR("%u"), (uint32_t) i);
+    *
+    *   returns true on success and false in case of failure
+    */
+
+CSEXTERN bool ColorSyncUnregisterDevice (CFStringRef deviceClass, CFUUIDRef deviceID);
+   /*
+    *   Unregister a device of given deviceClass and deviceID.
+    *
+    *   returns true on success and false in case of failure
+    */
+
+CSEXTERN bool ColorSyncDeviceSetCustomProfiles (CFStringRef deviceClass, CFUUIDRef deviceID, CFDictionaryRef profileInfo);
+   /*
+    *                   profileInfo is a CFDictionary containing the information about 
+    *                   custom profiles to be set in lieu of factory profiles.
+    *                   Required keys:
+    *                   ==============
+    *                       ProfileIDs which must be the subset of the ProfileIDs that device was registered with
+    *                       or kColorSyncDeviceDefaultProfileID for setting custom default profile.
+    *
+    *                   Required values:
+    *                   ==============
+    *                       CFURLRef of the profile to be set as a custom profile.
+    *
+    *                   Optional keys:
+    *                   ==============
+    *                       kColorSyncProfileHostScope  : host scope of the profile;
+    *                                                     one of kCFPreferences{Current,Any}Host;
+    *                                                     if unspecified kCFPreferencesCurrentHost
+    *                                                     is assumed.
+    *                       kColorSyncProfileUserScope  : user scope of the profile;
+    *                                                     one of kCFPreferences{Current,Any}User;
+    *                                                     if unspecified kCFPreferencesCurrentUser
+    *                                                     is assumed.
+    *
+    *
+    * Notes:    1. Profile scope for custom profiles cannot exceed scope of the factory profiles.
+    *           2. There is only one host scope and user scope per dictionary (i.e. per call)
+    *           3. Pass kCFNull in lieu of the profile URL to unset the custom profile and
+    *              reset the current profile to the factory profile.
+    *
+    *   returns true on success and false in case of failure
+    */
+
+CSEXTERN CFDictionaryRef ColorSyncDeviceCopyDeviceInfo (CFStringRef deviceClass, CFUUIDRef devID);
+   /*
+    *   Returns a dictionary with the following keys and values resolved for the current host and current user.
+    *
+    *   <<
+    *       kColorSyncDeviceClass                   {camera, display, printer, scanner}
+    *       kColorSyncDeviceID                      {CFUUIDRef registered with ColorSync}
+    *       kColorSyncDeviceDescription             {localized device description}
+    *       kColorSyncFactoryProfiles  (dictionary) <<
+    *                                                   {ProfileID}    (dictionary) <<
+    *                                                                                   kColorSyncDeviceProfileURL      {CFURLRef or kCFNull}
+    *                                                                                   kColorSyncDeviceModeDescription {localized mode description}
+    *                                                                               >>
+    *                                                    ...
+    *                                                   kColorSyncDeviceDefaultProfileID {ProfileID}
+    *                                               >>
+    *       kColorSyncCustomProfiles  (dictionary) <<
+    *                                                   {ProfileID}    {CFURLRef or kCFNull}
+    *                                                   ...
+    *                                              <<
+    *       kColorSyncDeviceUserScope              {kCFPreferencesAnyUser or kCFPreferencesCurrentUser}
+    *       kColorSyncDeviceHostScope              {kCFPreferencesAnyHost or kCFPreferencesCurrentHost}
+    *   >>
+    */
+    
+typedef bool (*ColorSyncDeviceProfileIterateCallback) (CFDictionaryRef colorSyncDeviceProfileInfo,
+                                                       void* userInfo);
+   /*
+    *   colorSyncDeviceProfileInfo contains the following keys: 
+    *   <<
+    *       kColorSyncDeviceClass                   {camera, display, printer, scanner}
+    *       kColorSyncDeviceID                      {CFUUIDRef registered with ColorSync}
+    *       kColorSyncDeviceDescription             {localized device description}
+    *       kColorSyncDeviceModeDescription         {localized device mode description}
+    *       kColorSyncDeviceProfileID               {ProfileID registered with ColorSync}
+    *       kColorSyncDeviceProfileURL              {CFURLRef registered with ColorSync}
+    *       kColorSyncDeviceProfileIsFactory        {kCFBooleanTrue or kCFBooleanFalse}
+    *       kColorSyncDeviceProfileIsDefault        {kCFBooleanTrue or kCFBooleanFalse}
+    *       kColorSyncDeviceProfileIsCurrent        {kCFBooleanTrue or kCFBooleanFalse}
+    *   >>
+    */
+                                                       
+CSEXTERN void ColorSyncIterateDeviceProfiles(ColorSyncDeviceProfileIterateCallback callBack,
+                                            void* userInfo);
+
+CSEXTERN CFUUIDRef CGDisplayCreateUUIDFromDisplayID (uint32_t displayID);
+/*
+ * A utility function converting displayID to CFUUIDRef
+ */
+
+CSEXTERN uint32_t CGDisplayGetDisplayIDFromUUID (CFUUIDRef uuid);
+/*
+ * A utility function converting first 32 bits of CFUUIDRef to displayID
+ */
+    
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* __COLORSYNCDEVICE__ */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncProfile.h	2017-05-07 17:58:36.000000000 -0400
@@ -0,0 +1,364 @@
+/*
+ * ColorSync - ColorSyncProfile.h
+ * Copyright (c)  2008 Apple Inc.
+ * All rights reserved.
+ */
+
+#ifndef __COLORSYNCPROFILE__
+#define __COLORSYNCPROFILE__
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+#include <ColorSync/ColorSyncBase.h>
+
+typedef const struct CF_BRIDGED_TYPE(id) ColorSyncProfile* ColorSyncProfileRef;
+
+typedef struct CF_BRIDGED_TYPE(id) ColorSyncProfile* ColorSyncMutableProfileRef;
+
+CSEXTERN CFStringRef kColorSyncGenericGrayProfile;          /* com.apple.ColorSync.GenericGray  */
+CSEXTERN CFStringRef kColorSyncGenericGrayGamma22Profile;   /* com.apple.ColorSync.GenericGrayGamma2.2  */
+CSEXTERN CFStringRef kColorSyncGenericRGBProfile;           /* com.apple.ColorSync.GenericRGB   */
+CSEXTERN CFStringRef kColorSyncGenericCMYKProfile;          /* com.apple.ColorSync.GenericCMYK  */
+CSEXTERN CFStringRef kColorSyncDisplayP3Profile;            /* com.apple.ColorSync.DisplayP3 */
+CSEXTERN CFStringRef kColorSyncSRGBProfile;                 /* com.apple.ColorSync.sRGB         */
+CSEXTERN CFStringRef kColorSyncAdobeRGB1998Profile;         /* com.apple.ColorSync.AdobeRGB1998 */
+CSEXTERN CFStringRef kColorSyncGenericLabProfile;           /* com.apple.ColorSync.GenericLab */
+CSEXTERN CFStringRef kColorSyncGenericXYZProfile;           /* com.apple.ColorSync.GenericXYZ */
+
+CSEXTERN CFStringRef kColorSyncACESCGLinearProfile;         /* com.apple.ColorSync.ACESCGLinear */
+CSEXTERN CFStringRef kColorSyncDCIP3Profile;                /* com.apple.ColorSync.DCIP3 */
+CSEXTERN CFStringRef kColorSyncITUR709Profile;              /* com.apple.ColorSync.ITUR709 */
+CSEXTERN CFStringRef kColorSyncITUR2020Profile;             /* com.apple.ColorSync.ITUR2020 */
+CSEXTERN CFStringRef kColorSyncROMMRGBProfile;              /* com.apple.ColorSync.ROMMRGB */
+
+CSEXTERN CFStringRef kColorSyncProfileHeader;      /* com.apple.ColorSync.ProfileHeader */
+CSEXTERN CFStringRef kColorSyncProfileClass;       /* com.apple.ColorSync.ProfileClass */
+CSEXTERN CFStringRef kColorSyncProfileColorSpace;  /* com.apple.ColorSync.ProfileColorSpace */
+CSEXTERN CFStringRef kColorSyncProfilePCS;         /* com.apple.ColorSync.PCS */
+CSEXTERN CFStringRef kColorSyncProfileURL;         /* com.apple.ColorSync.ProfileURL */
+CSEXTERN CFStringRef kColorSyncProfileDescription; /* com.apple.ColorSync.ProfileDescription */
+CSEXTERN CFStringRef kColorSyncProfileMD5Digest;   /* com.apple.ColorSync.ProfileMD5Digest */
+
+CSEXTERN CFStringRef kColorSyncSigAToB0Tag;                       /* 0x41324230L => CFSTR("A2B0")*/
+CSEXTERN CFStringRef kColorSyncSigAToB1Tag;                       /* 0x41324231L => CFSTR("A2B1")*/
+CSEXTERN CFStringRef kColorSyncSigAToB2Tag;                       /* 0x41324232L => CFSTR("A2B2")*/
+CSEXTERN CFStringRef kColorSyncSigBToA0Tag;                       /* 0x42324130L => CFSTR("B2A0")*/
+CSEXTERN CFStringRef kColorSyncSigBToA1Tag;                       /* 0x42324131L => CFSTR("B2A1")*/
+CSEXTERN CFStringRef kColorSyncSigBToA2Tag;                       /* 0x42324132L => CFSTR("B2A2")*/
+CSEXTERN CFStringRef kColorSyncSigCmykData;                       /* 0x434D594BL => CFSTR("CMYK")*/
+CSEXTERN CFStringRef kColorSyncSigGrayData;                       /* 0x47524159L => CFSTR("GRAY")*/
+CSEXTERN CFStringRef kColorSyncSigLabData;                        /* 0x4C616220L => CFSTR("Lab ")*/
+CSEXTERN CFStringRef kColorSyncSigRgbData;                        /* 0x52474220L => CFSTR("RGB ")*/
+CSEXTERN CFStringRef kColorSyncSigXYZData;                        /* 0x58595A20L => CFSTR("XYZ ")*/
+CSEXTERN CFStringRef kColorSyncSigAbstractClass;                  /* 0x61627374L => CFSTR("abst")*/
+CSEXTERN CFStringRef kColorSyncSigBlueTRCTag;                     /* 0x62545243L => CFSTR("bTRC")*/
+CSEXTERN CFStringRef kColorSyncSigBlueColorantTag;                /* 0x6258595AL => CFSTR("bXYZ")*/
+CSEXTERN CFStringRef kColorSyncSigMediaBlackPointTag;             /* 0x626B7074L => CFSTR("bkpt")*/
+CSEXTERN CFStringRef kColorSyncSigCopyrightTag;                   /* 0x63707274L => CFSTR("cprt")*/
+CSEXTERN CFStringRef kColorSyncSigProfileDescriptionTag;          /* 0x64657363L => CFSTR("desc")*/
+CSEXTERN CFStringRef kColorSyncSigDeviceModelDescTag;             /* 0x646D6464L => CFSTR("dmdd")*/
+CSEXTERN CFStringRef kColorSyncSigDeviceMfgDescTag;               /* 0x646D6E64L => CFSTR("dmnd")*/
+CSEXTERN CFStringRef kColorSyncSigGreenTRCTag;                    /* 0x67545243L => CFSTR("gTRC")*/
+CSEXTERN CFStringRef kColorSyncSigGreenColorantTag;               /* 0x6758595AL => CFSTR("gXYZ")*/
+CSEXTERN CFStringRef kColorSyncSigGamutTag;                       /* 0x67616D74L => CFSTR("gamt")*/
+CSEXTERN CFStringRef kColorSyncSigGrayTRCTag;                     /* 0x6B545243L => CFSTR("kTRC")*/
+CSEXTERN CFStringRef kColorSyncSigLinkClass;                      /* 0x6C696E6BL => CFSTR("link")*/
+CSEXTERN CFStringRef kColorSyncSigDisplayClass;                   /* 0x6D6E7472L => CFSTR("mntr")*/
+CSEXTERN CFStringRef kColorSyncSigNamedColor2Tag;                 /* 0x6E636C32L => CFSTR("ncl2")*/
+CSEXTERN CFStringRef kColorSyncSigNamedColorClass;                /* 0x6E6D636CL => CFSTR("nmcl")*/
+CSEXTERN CFStringRef kColorSyncSigPreview0Tag;                    /* 0x70726530L => CFSTR("pre0")*/
+CSEXTERN CFStringRef kColorSyncSigPreview1Tag;                    /* 0x70726531L => CFSTR("pre1")*/
+CSEXTERN CFStringRef kColorSyncSigPreview2Tag;                    /* 0x70726532L => CFSTR("pre2")*/
+CSEXTERN CFStringRef kColorSyncSigOutputClass;                    /* 0x70727472L => CFSTR("prtr")*/
+CSEXTERN CFStringRef kColorSyncSigProfileSequenceDescTag;         /* 0x70736571L => CFSTR("pseq")*/
+CSEXTERN CFStringRef kColorSyncSigRedTRCTag;                      /* 0x72545243L => CFSTR("rTRC")*/
+CSEXTERN CFStringRef kColorSyncSigRedColorantTag;                 /* 0x7258595AL => CFSTR("rXYZ")*/
+CSEXTERN CFStringRef kColorSyncSigInputClass;                     /* 0x73636E72L => CFSTR("scnr")*/
+CSEXTERN CFStringRef kColorSyncSigColorSpaceClass;                /* 0x73706163L => CFSTR("spac")*/
+CSEXTERN CFStringRef kColorSyncSigTechnologyTag;                  /* 0x74656368L => CFSTR("tech")*/
+CSEXTERN CFStringRef kColorSyncSigViewingConditionsTag;           /* 0x76696577L => CFSTR("view")*/
+CSEXTERN CFStringRef kColorSyncSigViewingCondDescTag;             /* 0x76756564L => CFSTR("vued")*/
+CSEXTERN CFStringRef kColorSyncSigMediaWhitePointTag;             /* 0x77747074L => CFSTR("wtpt")*/
+
+CSEXTERN CFStringRef kColorSyncProfileComputerDomain; /* com.apple.ColorSync.ProfileDomain.Computer */
+CSEXTERN CFStringRef kColorSyncProfileUserDomain;     /* com.apple.ColorSync.ProfileDomain.User */
+
+#define COLORSYNC_PROFILE_INSTALL_ENTITLEMENT   "com.apple.developer.ColorSync.profile.install"
+
+CSEXTERN CFTypeID ColorSyncProfileGetTypeID(void);
+   /*
+    * returns the CFTypeID for ColorSyncProfiles.
+    */
+
+CSEXTERN ColorSyncProfileRef ColorSyncProfileCreate(CFDataRef data, CFErrorRef* error);
+   /*
+    *   data   - profile data
+    *   error  - (optional) pointer to the error which will be returned in case of failure
+    *   
+    *   returns ColorSyncProfileRef or NULL in case of failure
+    */
+
+CSEXTERN ColorSyncProfileRef ColorSyncProfileCreateWithURL(CFURLRef url, CFErrorRef* error);
+   /*
+    *   url    - URL to the profile data.
+    *   error  - (optional) pointer to the error which will be returned in case of failure
+    *   
+    *   returns ColorSyncProfileRef or NULL in case of failure
+    */
+
+CSEXTERN ColorSyncProfileRef ColorSyncProfileCreateWithName(CFStringRef name);
+   /*
+    *   name    - predefined profile name
+    *   
+    *   returns ColorSyncProfileRef or NULL in case of failure
+    */
+
+CSEXTERN ColorSyncProfileRef ColorSyncProfileCreateWithDisplayID (uint32_t displayID);
+   /*
+    *   displayID - system-wide unique display ID (defined by IOKIt); pass 0 for main display.
+    *   
+    *   returns ColorSyncProfileRef or NULL in case of failure
+    */
+
+CSEXTERN ColorSyncProfileRef ColorSyncProfileCreateDeviceProfile (CFStringRef deviceClass, CFUUIDRef deviceID, CFTypeRef profileID);
+   /*
+    *   deviceClass - ColorSync device class 
+    *   deviceID    - deviceID registered with ColorSync
+    *   profileID   - profileID registered with ColorSync; pass kColorSyncDeviceDefaultProfileID to get the default profile.
+    *   
+    *   See ColorSyncDevice.h for more info on deviceClass, deviceID and profileID
+    *
+    *   returns ColorSyncProfileRef or NULL in case of failure
+    */
+
+CSEXTERN ColorSyncMutableProfileRef ColorSyncProfileCreateMutable(void);
+   /*
+    *   returns empty ColorSyncMutableProfileRef or NULL in case of failure
+    */
+
+CSEXTERN ColorSyncMutableProfileRef ColorSyncProfileCreateMutableCopy(ColorSyncProfileRef prof);
+   /*
+    *  prof  - profile from which profile data will be copied to the created profile.
+    *   
+    *   returns ColorSyncMutableProfileRef or NULL in case of failure
+    */
+
+CSEXTERN ColorSyncProfileRef ColorSyncProfileCreateLink (CFArrayRef profileInfo, CFDictionaryRef options);
+   /*
+    *   profileInfo  - array of dictionaries, each one containing a profile object and the
+    *                       information on the usage of the profile in the transform.
+    *               
+    *               Required keys:
+    *               ==============
+    *                      kColorSyncProfile           : ColorSyncProfileRef
+    *                      kColorSyncRenderingIntent   : CFStringRef defining rendering intent
+    *                      kColorSyncTransformTag      : CFStringRef defining which tags to use 
+    *               Optional key:
+    *               =============
+    *                    kColorSyncBlackPointCompensation : CFBooleanRef to enable/disable BPC
+    *   
+    *   options      - dictionary with additional public global options (e.g. preferred CMM, quality,
+    *                       etc... It can also contain custom options that are CMM specific.
+    *
+    *   returns ColorSyncProfileRef or NULL in case of failure
+    */
+
+CSEXTERN bool ColorSyncProfileVerify (ColorSyncProfileRef prof, CFErrorRef* errors, CFErrorRef* warnings);
+   /*
+    *   prof    - profile to be verified
+    *
+    *   errors  - returns error strings in case problems are found which 
+    *                  would prevent use of the profile.
+    *  
+    *   warnings - returns warning strings indicating problems due to lack of
+    *                       conformance with the ICC specification, but not preventing
+    *                       use of the profile.
+    *
+    *   returns true if profile can be used or false otherwise
+    */
+
+CSEXTERN float ColorSyncProfileEstimateGammaWithDisplayID (const int32_t displayID, CFErrorRef* error);
+   /*
+    *   displayID - system-wide unique display ID (defined by IOKIt)
+    *   error     - (optional) pointer to the error which will be returned in
+    *               case of failure
+    *   
+    *   returns non-zero value if success or 0.0 in case of error.
+    */
+
+CSEXTERN float ColorSyncProfileEstimateGamma (ColorSyncProfileRef prof, CFErrorRef* error);
+    /*
+    *   prof    - profile to perform estimation on
+    *   error   - (optional) pointer to the error which will be returned in
+    *             case of failure
+    *   
+    *   returns non-zero value if success or 0.0 in case of error
+    */
+
+#define COLORSYNC_MD5_LENGTH  16
+
+typedef struct { uint8_t digest[COLORSYNC_MD5_LENGTH]; } ColorSyncMD5;
+
+CSEXTERN ColorSyncMD5 ColorSyncProfileGetMD5(ColorSyncProfileRef prof);
+   /* 
+    *   returns MD5 digest for the profile calculated as defined by
+    *           ICC specification or a "zero" signature (filled with zeros)
+    *           in case of failure
+    */
+
+CSEXTERN CFDataRef ColorSyncProfileCopyData (ColorSyncProfileRef prof, CFErrorRef* error);
+   /*
+    *   prof    - profile to copy the flattened data from
+    *   error  - (optional) pointer to the error which will be returned in case of failure
+    *   
+    *   returns CFDataRef if success or NULL in case of failure 
+    */
+
+CSEXTERN CFURLRef ColorSyncProfileGetURL (ColorSyncProfileRef prof, CFErrorRef* error);
+   /*
+    *   prof   - profile to get URL from
+    *   error  - (optional) pointer to the error which will be returned in case of failure
+    *   
+    *   returns CFURLRef if success or NULL in case of failure 
+    */
+
+CSEXTERN CFDataRef ColorSyncProfileCopyHeader (ColorSyncProfileRef prof);
+   /*
+    *   prof    - profile from which to copy the header
+    *   
+    *   returns CFDataRef containing profile header (in host endianess) or NULL in case of failure 
+    */
+
+CSEXTERN void ColorSyncProfileSetHeader (ColorSyncMutableProfileRef prof, CFDataRef header);
+   /*
+    *   prof        - profile in which to set the header
+    *   header  - CFDataRef containing the header data (must be in host endianess)
+    */
+
+CSEXTERN CFStringRef ColorSyncProfileCopyDescriptionString (ColorSyncProfileRef prof);
+   /*
+    *   prof    - profile from which to copy description string
+    *   
+    *   returns CFStringRef containing profile description localized to current locale
+    */
+
+CSEXTERN CFArrayRef ColorSyncProfileCopyTagSignatures (ColorSyncProfileRef prof);
+   /*
+    *   prof    - profile from which to copy tag signatures
+    *   
+    *   returns CFArray with signatures (CFStringRef) of tags in the profile 
+    */
+
+CSEXTERN bool ColorSyncProfileContainsTag (ColorSyncProfileRef prof, CFStringRef signature);
+   /*
+    *   prof        - profile in which to search for the tag
+    *   signature   - signature of the tag to be searched for
+    *   
+    *   returns true if tag exists or false if does not 
+    */
+
+CSEXTERN CFDataRef ColorSyncProfileCopyTag (ColorSyncProfileRef prof, CFStringRef signature);
+   /*
+    *   prof             - profile from which to copy the tag
+    *   signature   - signature of the tag to be copied
+    *   
+    *   returns CFDataRef containing tag data or NULL in case of failure 
+    */
+
+CSEXTERN void ColorSyncProfileSetTag (ColorSyncMutableProfileRef prof, CFStringRef signature, CFDataRef data);
+   /*
+    *   prof           - profile in which to set the tag
+    *   signature - signature of the tag to be set in the profile
+    *   data          - CFDataRef containing the tag data
+    */
+
+CSEXTERN void ColorSyncProfileRemoveTag (ColorSyncMutableProfileRef prof, CFStringRef signature);
+   /*
+    *   prof              - profile from which to remove the tag
+    *   signature    - signature of the tag to be removed
+    *   
+    *   returns true if success or false in case of failure 
+    */
+
+CSEXTERN bool ColorSyncProfileGetDisplayTransferFormulaFromVCGT(ColorSyncProfileRef profile,
+                                                 float* redMin,   float* redMax,   float* redGamma,
+                                                 float* greenMin, float* greenMax, float* greenGamma,
+                                                 float* blueMin,  float* blueMax,  float* blueGamma);
+   /*
+    * An utility function converting vcgt tag (if vcgt tag exists in the profile and conversion possible)
+    * to formula components used by CGSetDisplayTransferByFormula.
+    */
+
+CSEXTERN CFDataRef ColorSyncProfileCreateDisplayTransferTablesFromVCGT(ColorSyncProfileRef profile, size_t *nSamplesPerChannel);
+   /*
+    * An utility function creating three tables of floats (redTable, greenTable, blueTable)
+    * each of size nSamplesPerChannel, packed into contiguous memory contained in the CFDataRef
+    *  to be returned from the vcgt tag of the profile (if vcgt tag exists in the profile).
+    * Used by CGSetDisplayTransferByTable.
+    */
+
+
+typedef bool (*ColorSyncProfileIterateCallback)(CFDictionaryRef profileInfo, void* userInfo);
+   /*
+    * Notes:
+    *   1. Only validated profiles will be passed to the caller
+    *   2. if the ColorSyncProfileIterateCallback returns false, the iteration stops
+    */
+
+CSEXTERN void ColorSyncIterateInstalledProfiles (ColorSyncProfileIterateCallback callBack, 
+                                        uint32_t *                      seed,
+                                        void*                           userInfo,
+                                        CFErrorRef*                     error);
+   /*
+    * callBack - pointer to a client provided function (can be NULL)
+    * seed     - pointer to a cache seed owned by the client (can be NULL)
+    * error    - (optional) pointer to the error which will be returned in case of failure
+    *
+    */
+
+CSEXTERN bool ColorSyncProfileInstall(ColorSyncProfileRef profile, CFStringRef domain, CFStringRef subpath, CFErrorRef* error);
+   /*
+    * profile   - profile to be installed
+    * domain    - either kColorSyncProfileComputerDomain or kColorSyncProfileUserDomain.
+    *             kColorSyncProfileComputerDomain is for sharing the profiles (from /Library/ColorSync/Profiles).
+    *             kColorSyncProfileUserDomain is for user custom profiles (installed under home directory, i.e. in 
+    *             ~/Library/ColorSync/Profiles.
+    *             NULL is the same as kColorSyncProfileUserDomain.
+    * subpath   - CFString created from the file system representation of the path of the file to contain the installed
+    *             profile. The last component of the path is interpreted as a file name if it ends with the extension ".icc".
+    *             Otherwise, the subpath is interpreted as the directory path and file name will be created from the 
+    *             profile description tag, appended with the ".icc" extension.
+    * error     - (optional) pointer to the error which will be returned in case of failure.
+    *
+    *             bool value true is returned if success or false in case of error.
+    */
+    
+CSEXTERN bool ColorSyncProfileUninstall(ColorSyncProfileRef profile, CFErrorRef* error);
+   /*
+    * profile   - profile to be uninstalled. This profile must return a valid url for ColorSyncProfileGetURL,
+    *             i.e. it must be created with ColorSyncProfileCreateWithURL. Also, the url
+    *             must be in either in kColorSyncProfileComputerDomain or
+    *             kColorSyncProfileUserDomain, including subfolders of those.
+    * error     - (optional) pointer to the error which will be returned in case of failure.
+    *
+    *             bool value true is returned if success or false in case of error.
+    */
+    
+    /********************************************************************************************
+    *                                                                                           *
+    *   For further information on ICC profiles refer to ICC profile specification published    *
+    *   by International Color Consortium at www.color.org                                      *
+    *                                                                                           *
+    *   ICC header file (ICC.h) containing programmatic definitions of ICC data types can be    *
+    *   downloaded from the Technical Notes web page of ICC website at                          *
+    *   www.color.org/technotes.xalter                                                          *
+    *                                                                                           *
+    ********************************************************************************************/
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* __COLORSYNCPROFILE__ */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncTransform.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncTransform.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncTransform.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ColorSync.framework/Headers/ColorSyncTransform.h	2017-05-07 17:58:36.000000000 -0400
@@ -0,0 +1,265 @@
+/*
+ * ColorSync - ColorSyncTransform.h
+ * Copyright (c)  2008 Apple Inc.
+ * All rights reserved.
+ */
+
+#ifndef __COLORSYNCTRANSFORM__
+#define __COLORSYNCTRANSFORM__
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+#include <ColorSync/ColorSyncBase.h>
+
+typedef struct CF_BRIDGED_TYPE(id) ColorSyncTransform* ColorSyncTransformRef;
+
+CSEXTERN CFTypeID ColorSyncTransformGetTypeID(void);
+   /*
+    * returns the CFTypeID for ColorSyncTransforms.
+    */
+
+CSEXTERN ColorSyncTransformRef ColorSyncTransformCreate (CFArrayRef profileSequence, CFDictionaryRef options);
+   /*
+    *   profileSequence  - array of dictionaries, each one containing a profile object and the
+    *                      information on the usage of the profile in the transform.
+    *               
+    *               Required keys:
+    *               ==============
+    *                      kColorSyncProfile           : ColorSyncProfileRef
+    *                      kColorSyncRenderingIntent   : CFStringRef defining rendering intent
+    *                      kColorSyncTransformTag      : CFStringRef defining which tags to use 
+    *               Optional key:
+    *               =============
+    *                      kColorSyncBlackPointCompensation : CFBooleanRef to enable/disable BPC
+    *   
+    *   options      - dictionary with additional public global options (e.g. preferred CMM, quality,
+    *                       etc... It can also contain custom options that are CMM specific.
+    *
+    *   returns ColorSyncTransformRef or NULL in case of failure
+    */
+
+
+CSEXTERN CFTypeRef ColorSyncTransformCopyProperty(ColorSyncTransformRef transform, CFTypeRef key, CFDictionaryRef options);
+   /*
+    *   transform - transform from which to copy the property
+    *   key       - CFTypeRef to be used as a key to identify the property
+    */
+
+
+CSEXTERN void ColorSyncTransformSetProperty(ColorSyncTransformRef transform, CFTypeRef key, CFTypeRef property);
+   /*
+    *   transform - transform in which to set the property
+    *   key       - CFTypeRef to be used as a key to identify the property
+    *   property  - CFTypeRef to be set as the property
+    */
+
+enum ColorSyncDataDepth {
+    kColorSync1BitGamut             = 1,
+    kColorSync8BitInteger           = 2,
+    kColorSync16BitInteger          = 3,
+    kColorSync16BitFloat            = 4,
+    kColorSync32BitInteger          = 5,
+    kColorSync32BitNamedColorIndex  = 6,
+    kColorSync32BitFloat            = 7,
+    kColorSync10BitInteger          = 8
+};
+
+typedef enum ColorSyncDataDepth ColorSyncDataDepth;
+
+enum ColorSyncAlphaInfo {
+    kColorSyncAlphaNone,               /* For example, RGB. */
+    kColorSyncAlphaPremultipliedLast,  /* For example, premultiplied RGBA */
+    kColorSyncAlphaPremultipliedFirst, /* For example, premultiplied ARGB */
+    kColorSyncAlphaLast,               /* For example, non-premultiplied RGBA */
+    kColorSyncAlphaFirst,              /* For example, non-premultiplied ARGB */
+    kColorSyncAlphaNoneSkipLast,       /* For example, RBGX. */
+    kColorSyncAlphaNoneSkipFirst,      /* For example, XRGB. */
+};
+
+typedef enum ColorSyncAlphaInfo ColorSyncAlphaInfo;
+
+enum {
+    kColorSyncAlphaInfoMask = 0x1F,
+    
+    kColorSyncByteOrderMask = 0x7000,
+    kColorSyncByteOrderDefault = (0 << 12),
+    kColorSyncByteOrder16Little = (1 << 12),
+    kColorSyncByteOrder32Little = (2 << 12),
+    kColorSyncByteOrder16Big = (3 << 12),
+    kColorSyncByteOrder32Big = (4 << 12)
+};
+
+
+typedef uint32_t ColorSyncDataLayout;
+
+CSEXTERN bool ColorSyncTransformConvert (ColorSyncTransformRef transform, size_t width, size_t height,
+                                         void* dst, ColorSyncDataDepth dstDepth,
+                                         ColorSyncDataLayout dstLayout, size_t dstBytesPerRow,
+                                         const void* src, ColorSyncDataDepth srcDepth,
+                                         ColorSyncDataLayout srcLayout, size_t srcBytesPerRow,
+                                         CFDictionaryRef options);
+   /*
+    *   transform         - transform to be used for converting color
+    *   width             - width of the image in pixels
+    *   height            - height of the image in pixels
+    *   dst               - a pointer to the destination where the results will be written.
+    *   dstDepth          - describes the bit depth and type of the destination color components
+    *   dstFormat         - describes the format and byte packing of the destination pixels
+    *   dstBytesPerRow    - number of bytes in the row of data
+    *   src               - a pointer to the data to be converted.
+    *   srcDepth          - describes the bit depth and type of the source color components
+    *   srcFormat         - describes the format and byte packing of the source pixels
+    *   srcBytesPerRow    - number of bytes in the row of data
+    *
+    *   returns true if conversion was successful or false otherwise 
+    */
+
+
+/* Keys and values for profile specific info and options */
+CSEXTERN CFStringRef kColorSyncProfile;
+CSEXTERN CFStringRef kColorSyncRenderingIntent;
+
+    /* Legal values for kColorSyncRenderingIntent */
+        CSEXTERN CFStringRef kColorSyncRenderingIntentPerceptual;
+        CSEXTERN CFStringRef kColorSyncRenderingIntentRelative;
+        CSEXTERN CFStringRef kColorSyncRenderingIntentSaturation;
+        CSEXTERN CFStringRef kColorSyncRenderingIntentAbsolute;
+        CSEXTERN CFStringRef kColorSyncRenderingIntentUseProfileHeader;
+
+CSEXTERN CFStringRef kColorSyncTransformTag;
+
+    /* Legal values for kColorSyncTransformTag */
+        CSEXTERN CFStringRef kColorSyncTransformDeviceToPCS;
+        CSEXTERN CFStringRef kColorSyncTransformPCSToPCS;
+        CSEXTERN CFStringRef kColorSyncTransformPCSToDevice;
+        CSEXTERN CFStringRef kColorSyncTransformDeviceToDevice;
+        CSEXTERN CFStringRef kColorSyncTransformGamutCheck;
+
+CSEXTERN CFStringRef kColorSyncBlackPointCompensation;
+
+/* Global transform options */
+CSEXTERN CFStringRef kColorSyncPreferredCMM;       /* ColorSyncCMMRef of the preferred CMM */
+CSEXTERN CFStringRef kColorSyncConvertQuality;
+
+    /* Legal values for kColorSyncConvertQuality */
+        CSEXTERN CFStringRef kColorSyncBestQuality;      /* do not coalesce profile transforms (default) */
+        CSEXTERN CFStringRef kColorSyncNormalQuality;    /* coalesce all transforms */
+        CSEXTERN CFStringRef kColorSyncDraftQuality;     /* coalesce all transforms, do not interpolate */
+
+/* Conversion options */
+CSEXTERN CFStringRef kColorSyncConvertThreadCount;   /* applies to large amounts of data; 0 for number of CPUs */
+CSEXTERN CFStringRef kColorSyncConvertUseVectorUnit; /* applies to large amounts of data; CFBooleanRef value; default true*/
+CSEXTERN CFStringRef kColorSyncConvertUseExtendedRange; /* applies to large amounts of data; CFBooleanRef value; default true*/
+
+/* Public keys for copying transform properties */
+
+CSEXTERN CFStringRef kColorSyncTranformInfo;         /* dictionary with the following keys */
+    CSEXTERN CFStringRef kColorSyncTransformCreator; /* name of the CMM that created the transform */
+    CSEXTERN CFStringRef kColorSyncTransformSrcSpace;
+    CSEXTERN CFStringRef kColorSyncTransformDstSpace;
+
+/*
+ * =============================
+ *
+ *  Code Fragment Support
+ *
+ * =============================
+ *
+ * ColorSync can return parameters for standard components of color conversion,
+ * i.e. tone rendering curves (TRCs), 3x4 matrices (3x3 + 3x1), multi-dimensional
+ * interpolation tables and Black Point Compensation.
+ * The parameters are wrapped in CFArray or CFData objects specific to the
+ * component type and placed in a CFDictionary under a key that identifies the 
+ * type of the component. The complete code fragment is a CFArray of component
+ * dictionaries that are placed in the in the order they have to be executed.
+ * 
+ * A code fragment is created by calling ColorSyncTransformCopyProperty with the key 
+ * specifying the type of the code fragment to be created. NULL pointer will be
+ * returnde if the requested code fragment cannot be created.
+ */
+
+/*
+ * Types of Code Fragments:
+ *
+ * 1. Full conversion: all non-NULL components based on all the tags from the
+ *                     sequence of profiles passed to create the ColorSyncTransform with
+ *                     an exception of adjacent matrices that can be collapsed to
+ *                     one matrix.
+ * 2. Parametric:      same as above, except that the returned code fragment consists
+ *                     only of parametric curves, matrices and BPC components.
+ * 3. Simplified:      Full conversion is collapsed to one
+ *                     multi-dimensional table with N inputs and M outputs.
+ */
+ 
+    
+CSEXTERN CFStringRef kColorSyncTransformCodeFragmentType;           /* CFSTR("com.apple.cmm.CodeFragmentType")  */
+CSEXTERN CFStringRef kColorSyncTransformCodeFragmentMD5;            /* CFSTR("com.apple.cmm.CodeFragmentMD5")  */
+CSEXTERN CFStringRef kColorSyncTransformFullConversionData;         /* CFSTR("com.apple.cmm.FullConversion") */
+CSEXTERN CFStringRef kColorSyncTransformSimplifiedConversionData;   /* CFSTR("com.apple.cmm.SimplifiedConversion") */
+CSEXTERN CFStringRef kColorSyncTransformParametricConversionData;   /* CFSTR("com.apple.cmm.ParametricConversion") */
+
+/*
+ * Matrix: represented as a CFArray of three CFArrays of four CFNumbers (Float32)
+ *         each, performin the following matrix operation
+ *         y[3] = 3x3 matrix *x[3] + 3x1 vector (last column)
+ */
+CSEXTERN CFStringRef kColorSyncConversionMatrix;        /* CFSTR("com.apple.cmm.Matrix") */
+
+/*
+ * Tone Rendering Curves:
+ *
+ * 1. Parametric curves: represented as a CFArray of seven CFNumbers (Float32)
+ *                       [gamma a b c d e f]
+ *  Curve Type 0  Y = X^gamma
+ *  Curve Type 1  Y = (aX+b)^gamma     [X >= -b/a],  Y = 0  [X < -b/a]
+ *  Curve Type 2  Y = (aX+b)^gamma + c [X >= -b/a],  Y = c  [X < -b/a]
+ *  Curve Type 3  Y = (aX+b)^gamma     [X >= d],     Y = cX [X < d]
+ *  Curve Type 4  Y = (aX+b)^gamma + e [X >= d],     Y = cX + f [X < d]
+ *
+ * 2. 1-dimensional lookup with interpolation:
+ *                  represented as CFData containing a Float32 table[gridPoints]
+ */
+ 
+CSEXTERN CFStringRef kColorSyncConversionParamCurve0;   /* CFSTR("com.apple.cmm.ParamCurve0") */
+CSEXTERN CFStringRef kColorSyncConversionParamCurve1;   /* CFSTR("com.apple.cmm.ParamCurve1") */
+CSEXTERN CFStringRef kColorSyncConversionParamCurve2;   /* CFSTR("com.apple.cmm.ParamCurve2") */
+CSEXTERN CFStringRef kColorSyncConversionParamCurve3;   /* CFSTR("com.apple.cmm.ParamCurve3") */
+CSEXTERN CFStringRef kColorSyncConversionParamCurve4;   /* CFSTR("com.apple.cmm.ParamCurve4") */
+CSEXTERN CFStringRef kColorSyncConversion1DLut;         /* CFSTR("com.apple.cmm.1D-LUT") */
+CSEXTERN CFStringRef kColorSyncConversionGridPoints;    /* CFSTR("com.apple.cmm.GridPointCount") */
+CSEXTERN CFStringRef kColorSyncConversionChannelID;     /* CFSTR("com.apple.cmm.ChannelID") */
+
+/*
+ * Multi-dimensional lookup with interpolation:
+ *
+ *       represented as CFData containing a table for N inputs, M outputs 
+ *       and P gridPoints in each direction. The dimension corresponding to the
+ *       first input channel varies least rapidly, and the dimension corresponding
+ *       to the last input channel varies most rapidly. Each grid point value contains
+ *       M uint16_t numbers, one for each of output channels (M is the number of outputs).
+ */
+ 
+
+CSEXTERN CFStringRef kColorSyncConversion3DLut;      /* CFSTR("com.apple.cmm.3D-LUT") */
+CSEXTERN CFStringRef kColorSyncConversionNDLut;      /* CFSTR("com.apple.cmm.ND-LUT") */
+CSEXTERN CFStringRef kColorSyncConversionInpChan;    /* CFSTR("com.apple.cmm.InputChannels") */
+CSEXTERN CFStringRef kColorSyncConversionOutChan;    /* CFSTR("com.apple.cmm.OutputChannels") */
+
+/*
+ * Black Point Compensation: represented as an CFArray of CFNumbers (Float32)
+ *
+ * 1. Scaling in Luminance: CFArray containing two numbers.
+ * 2. Scaling in XYZ: CFArray containing six numbers.
+ */
+ 
+CSEXTERN CFStringRef kColorSyncConversionBPC;   /* CFSTR("com.apple.cmm.BPC") */
+
+CSEXTERN CFStringRef kColorSyncFixedPointRange; /* CFSTR("com.apple.cmm.FixedPointRange") */
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* __COLORSYNCTRANSFORM__ */

```