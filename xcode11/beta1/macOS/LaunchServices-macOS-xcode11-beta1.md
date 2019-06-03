#LaunchServices.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/IconsCore.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/IconsCore.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/IconsCore.h	2018-09-27 20:07:21.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/IconsCore.h	2019-05-25 00:36:43.000000000 -0400
@@ -259,38 +259,38 @@
 /* Special folders */
 enum {
   kAppearanceFolderIcon         = 'appr',
-  kAppleExtrasFolderIcon        = 0x616578C4/*'aex�'*/,
+  kAppleExtrasFolderIcon        = 0x616578C4/*'aexƒ'*/,
   kAppleMenuFolderIcon          = 'amnu',
   kApplicationsFolderIcon       = 'apps',
   kApplicationSupportFolderIcon = 'asup',
-  kAssistantsFolderIcon         = 0x617374C4/*'ast�'*/,
+  kAssistantsFolderIcon         = 0x617374C4/*'astƒ'*/,
   kColorSyncFolderIcon          = 'prof',
   kContextualMenuItemsFolderIcon = 'cmnu',
   kControlPanelDisabledFolderIcon = 'ctrD',
   kControlPanelFolderIcon       = 'ctrl',
-  kControlStripModulesFolderIcon = 0x736476C4/*'sdv�'*/,
+  kControlStripModulesFolderIcon = 0x736476C4/*'sdvƒ'*/,
   kDocumentsFolderIcon          = 'docs',
   kExtensionsDisabledFolderIcon = 'extD',
   kExtensionsFolderIcon         = 'extn',
   kFavoritesFolderIcon          = 'favs',
   kFontsFolderIcon              = 'font',
-  kHelpFolderIcon               = (int)0xC4686C70/*'�hlp' */,
-  kInternetFolderIcon           = 0x696E74C4/*'int�'*/,
-  kInternetPlugInFolderIcon     = (int)0xC46E6574/*'�net' */,
+  kHelpFolderIcon               = (int)0xC4686C70/*'ƒhlp' */,
+  kInternetFolderIcon           = 0x696E74C4/*'intƒ'*/,
+  kInternetPlugInFolderIcon     = (int)0xC46E6574/*'ƒnet' */,
   kInternetSearchSitesFolderIcon = 'issf',
-  kLocalesFolderIcon            = (int)0xC46C6F63/*'�loc' */,
-  kMacOSReadMeFolderIcon        = 0x6D6F72C4/*'mor�'*/,
+  kLocalesFolderIcon            = (int)0xC46C6F63/*'ƒloc' */,
+  kMacOSReadMeFolderIcon        = 0x6D6F72C4/*'morƒ'*/,
   kPublicFolderIcon             = 'pubf',
-  kPreferencesFolderIcon        = 0x707266C4/*'prf�'*/,
+  kPreferencesFolderIcon        = 0x707266C4/*'prfƒ'*/,
   kPrinterDescriptionFolderIcon = 'ppdf',
-  kPrinterDriverFolderIcon      = (int)0xC4707264/*'�prd' */,
+  kPrinterDriverFolderIcon      = (int)0xC4707264/*'ƒprd' */,
   kPrintMonitorFolderIcon       = 'prnt',
   kRecentApplicationsFolderIcon = 'rapp',
   kRecentDocumentsFolderIcon    = 'rdoc',
   kRecentServersFolderIcon      = 'rsrv',
-  kScriptingAdditionsFolderIcon = (int)0xC4736372/*'�scr' */,
-  kSharedLibrariesFolderIcon    = (int)0xC46C6962/*'�lib' */,
-  kScriptsFolderIcon            = 0x736372C4/*'scr�'*/,
+  kScriptingAdditionsFolderIcon = (int)0xC4736372/*'ƒscr' */,
+  kSharedLibrariesFolderIcon    = (int)0xC46C6962/*'ƒlib' */,
+  kScriptsFolderIcon            = 0x736372C4/*'scrƒ'*/,
   kShutdownItemsDisabledFolderIcon = 'shdD',
   kShutdownItemsFolderIcon      = 'shdf',
   kSpeakableItemsFolder         = 'spki',
@@ -298,9 +298,9 @@
   kStartupItemsFolderIcon       = 'strt',
   kSystemExtensionDisabledFolderIcon = 'macD',
   kSystemFolderIcon             = 'macs',
-  kTextEncodingsFolderIcon      = (int)0xC4746578/*'�tex' */,
-  kUsersFolderIcon              = 0x757372C4/*'usr�'*/,
-  kUtilitiesFolderIcon          = 0x757469C4/*'uti�'*/,
+  kTextEncodingsFolderIcon      = (int)0xC4746578/*'ƒtex' */,
+  kUsersFolderIcon              = 0x757372C4/*'usrƒ'*/,
+  kUtilitiesFolderIcon          = 0x757469C4/*'utiƒ'*/,
   kVoicesFolderIcon             = 'fvoc'
 };
 
@@ -435,7 +435,7 @@
 extern OSErr 
 GetIconRefOwners(
   IconRef   theIconRef,
-  UInt16 *  owners)                                           __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+  UInt16 *  owners)                                           API_DEPRECATED( "This function is no longer supported. Use NSWorkspace and NSImage to get icons.", macos( 10.0, 10.15 ) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -456,7 +456,7 @@
  *    Non-Carbon CFM:   in IconServicesLib 8.5 and later
  */
 extern OSErr 
-AcquireIconRef(IconRef theIconRef)                            __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+AcquireIconRef(IconRef theIconRef)                            API_DEPRECATED( "This function is no longer supported. Use NSWorkspace and NSImage to get icons.", macos( 10.0, 10.15 ) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -482,7 +482,7 @@
  *    Non-Carbon CFM:   in IconServicesLib 8.5 and later
  */
 extern OSErr 
-ReleaseIconRef(IconRef theIconRef)                            __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+ReleaseIconRef(IconRef theIconRef)                            API_DEPRECATED( "This function is no longer supported. Use NSWorkspace and NSImage to get icons.", macos( 10.0, 10.15 ) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -494,43 +494,6 @@
 */
 
 
-/*
-   GetIconRefFromFile
-   
-   This routine returns an icon ref for the specified file, folder or volume.
-   The label information is provided separately, since two files with the same icon 
-   but a different label would share the same iconRef. The label can be used in 
-   PlotIconRef() for example.
-   
-   Use this routine if you have no information about the file system object. If 
-   you have already done a GetCatInfo on the file and want to save some I/O, 
-   call GetIconRefFromFolder() if you know it's a folder with no custom icon or 
-   call GetIconRef() if it's a file with no custom icon.
-   This routine increments the reference count of the returned IconRef. Call 
-   ReleaseIconRef() when you're done with it.
-   This call is deprecated. Please use GetIconRefFromFileInfo() instead.
-*/
-
-#if !__LP64__
-/*
- *  GetIconRefFromFile()   *** DEPRECATED ***
- *  
- *  Mac OS X threading:
- *    Thread safe since version 10.2
- *  
- *  Availability:
- *    Mac OS X:         in version 10.0 and later in CoreServices.framework [32-bit only] but deprecated in 10.5
- *    CarbonLib:        in CarbonLib 1.0 and later
- *    Non-Carbon CFM:   in IconServicesLib 8.5 and later
- */
-extern OSErr 
-GetIconRefFromFile(
-  const FSSpec *  theFile,
-  IconRef *       theIconRef,
-  SInt16 *        theLabel)                                   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_5, __IPHONE_NA, __IPHONE_NA);
-
-
-
 
 /*
    GetIconRef
@@ -544,9 +507,6 @@
    This routine increments the reference count of the returned IconRef. Call 
    ReleaseIconRef() when you're done with it.
 */
-
-#endif  /* !__LP64__ */
-
 /*
  *  GetIconRef()
  *  
@@ -563,7 +523,7 @@
   SInt16     vRefNum,
   OSType     creator,
   OSType     iconType,
-  IconRef *  theIconRef)                                      __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+  IconRef *  theIconRef)                                      API_DEPRECATED( "Use -[NSWorkspace iconForFile:] instead.", macos( 10.0, 10.15 ) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -598,7 +558,7 @@
   SInt32     folderID,
   SInt8      attributes,
   SInt8      accessPrivileges,
-  IconRef *  theIconRef)                                      __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+  IconRef *  theIconRef)                                      API_DEPRECATED( "Use -[NSWorkspace iconForFile:] instead.", macos( 10.0, 10.15 ) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* GetIconRefFromFileInfo*/
@@ -660,7 +620,7 @@
   const FSCatalogInfo *    inCatalogInfo,          /* can be NULL */
   IconServicesUsageFlags   inUsageFlags,
   IconRef *                outIconRef,
-  SInt16 *                 outLabel)               /* can be NULL */ __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_1, __MAC_10_13, __IPHONE_NA, __IPHONE_NA, "Use -[NSWorkspace iconForFile:] instead.");
+  SInt16 *                 outLabel)               /* can be NULL */ API_DEPRECATED("Use -[NSWorkspace iconForFile:] instead.", macos(10.1,10.13) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* GetIconRefFromTypeInfo*/
@@ -714,7 +674,7 @@
   CFStringRef              inExtension,
   CFStringRef              inMIMEType,
   IconServicesUsageFlags   inUsageFlags,
-  IconRef *                outIconRef)                        __OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+  IconRef *                outIconRef)                        API_DEPRECATED( "Use -[NSWorkspace iconForFileType:] instead.", macos( 10.3, 10.15 ) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -751,7 +711,7 @@
 GetIconRefFromIconFamilyPtr(
   const IconFamilyResource *  inIconFamilyPtr,
   Size                        inSize,
-  IconRef *                   outIconRef)                     __OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+  IconRef *                   outIconRef)                     API_DEPRECATED( "This function is no longer supported. Use NSWorkspace and NSImage to get icons.", macos( 10.3, 10.15 ) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* GetIconRefFromComponent*/
@@ -785,7 +745,7 @@
 extern OSStatus 
 GetIconRefFromComponent(
   Component   inComponent,
-  IconRef *   outIconRef)                                     __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+  IconRef *   outIconRef)                                     API_DEPRECATED( "This function is no longer supported. Use NSWorkspace and NSImage to get icons.", macos( 10.5, 10.15 ) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -823,44 +783,9 @@
   OSType             creator,
   OSType             iconType,
   IconFamilyHandle   iconFamily,
-  IconRef *          theIconRef)                              __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
-
-
-
-/*
-   RegisterIconRefFromResource
-   
-   Registers an IconRef from a resouce file.  
-   Lower-case creators are reserved for the system.
-   The icon data to be fetched is either classic icon data or an icon family.  
-   The 'icns' icon family is searched for before the classic icon data.
-   This routine increments the reference count of the IconRef. Call ReleaseIconRef() 
-   when you're done with it.
-*/
-
-#if !__LP64__
-/*
- *  RegisterIconRefFromResource()   *** DEPRECATED ***
- *  
- *  Mac OS X threading:
- *    Thread safe since version 10.2
- *  
- *  Availability:
- *    Mac OS X:         in version 10.0 and later in CoreServices.framework [32-bit only] but deprecated in 10.5
- *    CarbonLib:        in CarbonLib 1.0 and later
- *    Non-Carbon CFM:   in IconServicesLib 8.5 and later
- */
-extern OSErr 
-RegisterIconRefFromResource(
-  OSType          creator,
-  OSType          iconType,
-  const FSSpec *  resourceFile,
-  SInt16          resourceID,
-  IconRef *       theIconRef)                                 __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+  IconRef *          theIconRef)                              API_DEPRECATED( "This function is no longer supported. Use NSWorkspace and NSImage to get icons.", macos( 10.0, 10.15 ) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
-/* RegisterIconRefFromFSRef*/
-#endif  /* !__LP64__ */
 
 /*
  *  RegisterIconRefFromFSRef()
@@ -896,7 +821,7 @@
   OSType         creator,
   OSType         iconType,
   const FSRef *  iconFile,
-  IconRef *      theIconRef)                                  __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_1, __MAC_10_13, __IPHONE_NA, __IPHONE_NA, "You do not need to register .icns files to use them with -[NSImage initWithContentsOfURL:].");
+  IconRef *      theIconRef)                                  API_DEPRECATED("You do not need to register .icns files to use them with -[NSImage initWithContentsOfURL:].", macos(10.1,10.13) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -921,7 +846,7 @@
 extern OSErr 
 UnregisterIconRef(
   OSType   creator,
-  OSType   iconType)                                          __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_0, __MAC_10_13, __IPHONE_NA, __IPHONE_NA, "You do not need to unregister icons.");
+  OSType   iconType)                                          API_DEPRECATED("You do not need to unregister icons.", macos(10.0,10.13) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -950,35 +875,7 @@
  *    Non-Carbon CFM:   in IconServicesLib 8.5 and later
  */
 extern OSErr 
-UpdateIconRef(IconRef theIconRef)                             __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
-
-
-
-
-/*
-   OverrideIconRefFromResource
-   
-   This routines replaces the bitmaps of the specified IconRef with the ones
-   in the specified resource file.
-*/
-
-#if !__LP64__
-/*
- *  OverrideIconRefFromResource()   *** DEPRECATED ***
- *  
- *  Mac OS X threading:
- *    Thread safe since version 10.2
- *  
- *  Availability:
- *    Mac OS X:         in version 10.0 and later in CoreServices.framework [32-bit only] but deprecated in 10.5
- *    CarbonLib:        in CarbonLib 1.0 and later
- *    Non-Carbon CFM:   in IconServicesLib 8.5 and later
- */
-extern OSErr 
-OverrideIconRefFromResource(
-  IconRef         theIconRef,
-  const FSSpec *  resourceFile,
-  SInt16          resourceID)                                 __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+UpdateIconRef(IconRef theIconRef)                             API_DEPRECATED( "This function is no longer supported. Use NSWorkspace and NSImage to get icons.", macos( 10.0, 10.15 ) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -989,9 +886,6 @@
    This routines replaces the bitmaps of the specified IconRef with the ones
    from the new IconRef.
 */
-
-#endif  /* !__LP64__ */
-
 /*
  *  OverrideIconRef()
  *  
@@ -1006,7 +900,7 @@
 extern OSErr 
 OverrideIconRef(
   IconRef   oldIconRef,
-  IconRef   newIconRef)                                       __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+  IconRef   newIconRef)                                       API_DEPRECATED( "This function is no longer supported. Use NSWorkspace and NSImage to get icons.", macos( 10.0, 10.15 ) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1028,7 +922,7 @@
  *    Non-Carbon CFM:   in IconServicesLib 8.5 and later
  */
 extern OSErr 
-RemoveIconRefOverride(IconRef theIconRef)                     __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+RemoveIconRefOverride(IconRef theIconRef)                     API_DEPRECATED( "This function is no longer supported. Use NSWorkspace and NSImage to get icons.", macos( 10.0, 10.15 ) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1061,7 +955,7 @@
 CompositeIconRef(
   IconRef    backgroundIconRef,
   IconRef    foregroundIconRef,
-  IconRef *  compositeIconRef)                                __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+  IconRef *  compositeIconRef)                                API_DEPRECATED( "Use NSImage or Core Graphics to composite images.", macos( 10.0, 10.15 ) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1086,7 +980,7 @@
 IsIconRefComposite(
   IconRef    compositeIconRef,
   IconRef *  backgroundIconRef,
-  IconRef *  foregroundIconRef)                               __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+  IconRef *  foregroundIconRef)                               API_DEPRECATED( "Use NSImage or Core Graphics to composite images.", macos( 10.0, 10.15 ) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1114,7 +1008,7 @@
  *    Non-Carbon CFM:   in IconServicesLib 8.5 and later
  */
 extern Boolean 
-IsValidIconRef(IconRef theIconRef)                            __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+IsValidIconRef(IconRef theIconRef)                            API_DEPRECATED( "This function is no longer supported. Use NSWorkspace and NSImage to get icons.", macos( 10.0, 10.15 ) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1148,7 +1042,7 @@
 extern Boolean 
 IsDataAvailableInIconRef(
   OSType    inIconKind,
-  IconRef   inIconRef)                                        __OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+  IconRef   inIconRef)                                        API_DEPRECATED( "This function is no longer supported. Use NSWorkspace and NSImage to get icons.", macos( 10.3, 10.15 ) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -1158,73 +1052,12 @@
 */
 
 
-/*
-   FlushIconRefs
-   
-   Making this call will dispose of all the data for the specified icons if 
-   the data can be reacquired, for example if the data is provided from a resource.
-   '****' is a wildcard for all types or all creators.
-*/
-
-#if !__LP64__
-/*
- *  FlushIconRefs()   *** DEPRECATED ***
- *  
- *  Mac OS X threading:
- *    Thread safe since version 10.2
- *  
- *  Availability:
- *    Mac OS X:         in version 10.0 and later in CoreServices.framework [32-bit only] but deprecated in 10.3
- *    CarbonLib:        in CarbonLib 1.0 and later
- *    Non-Carbon CFM:   in IconServicesLib 8.5 and later
- */
-extern OSErr 
-FlushIconRefs(
-  OSType   creator,
-  OSType   iconType)                                          __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_3, __IPHONE_NA, __IPHONE_NA);
-
-
-
-/*
-   FlushIconRefsByVolume
-   
-   This routine disposes of the data for the icons related to the indicated volume
-   if this data can be reacquired, for example if the data is provided from a 
-   resource.
-*/
-
-/*
- *  FlushIconRefsByVolume()   *** DEPRECATED ***
- *  
- *  Mac OS X threading:
- *    Thread safe since version 10.2
- *  
- *  Availability:
- *    Mac OS X:         in version 10.0 and later in CoreServices.framework [32-bit only] but deprecated in 10.3
- *    CarbonLib:        in CarbonLib 1.0 and later
- *    Non-Carbon CFM:   in IconServicesLib 8.5 and later
- */
-extern OSErr 
-FlushIconRefsByVolume(SInt16 vRefNum)                         __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_3, __IPHONE_NA, __IPHONE_NA);
-
-
-
-
-/*
-  ==============================================================================
-   Controling custom icons
-  ==============================================================================
-*/
-
 
 /*
    SetCustomIconsEnabled
    
    Enable or disable custom icons on the specified volume.
 */
-
-#endif  /* !__LP64__ */
-
 /*
  *  SetCustomIconsEnabled()
  *  
@@ -1239,7 +1072,7 @@
 extern OSErr 
 SetCustomIconsEnabled(
   SInt16    vRefNum,
-  Boolean   enableCustomIcons)                                __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+  Boolean   enableCustomIcons)                                API_DEPRECATED( "This function is no longer supported. Use NSWorkspace and NSImage to get icons.", macos( 10.0, 10.15 ) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1263,7 +1096,7 @@
 extern OSErr 
 GetCustomIconsEnabled(
   SInt16     vRefNum,
-  Boolean *  customIconsEnabled)                              __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+  Boolean *  customIconsEnabled)                              API_DEPRECATED( "This function is no longer supported. Use NSWorkspace and NSImage to get icons.", macos( 10.0, 10.15 ) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1274,88 +1107,6 @@
 */
 
 
-/*
-   RegisterIconRefFromIconFile
-   This routine adds a new entry to the IconRef registry. Other clients will be 
-   able to access it using the (creator, iconType) pair specified here.
-   Lower-case creators are reserved for the system.
-   If the creator is kSystemIconsCreator and the iconType is 0, a new IconRef
-   is always returned. Otherwise, if the creator and type have already been
-   registered, the previously registered IconRef is returned.
-   This routine increments the reference count of the IconRef. Call ReleaseIconRef() 
-   when you're done with it.
-*/
-
-#if !__LP64__
-/*
- *  RegisterIconRefFromIconFile()   *** DEPRECATED ***
- *  
- *  Mac OS X threading:
- *    Thread safe since version Jagua
- *  
- *  Availability:
- *    Mac OS X:         in version 10.0 and later in CoreServices.framework [32-bit only] but deprecated in 10.5
- *    CarbonLib:        in CarbonLib 1.0 and later
- *    Non-Carbon CFM:   in IconServicesLib 9.0 and later
- */
-extern OSErr 
-RegisterIconRefFromIconFile(
-  OSType          creator,
-  OSType          iconType,
-  const FSSpec *  iconFile,
-  IconRef *       theIconRef)                                 __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_5, __IPHONE_NA, __IPHONE_NA);
-
-
-
-/*
-   ReadIconFile
-   Read the specified icon file into the icon family handle.
-   The caller is responsible for disposing the iconFamily
-*/
-
-/*
- *  ReadIconFile()   *** DEPRECATED ***
- *  
- *  Mac OS X threading:
- *    Not thread safe
- *  
- *  Availability:
- *    Mac OS X:         in version 10.0 and later in CoreServices.framework [32-bit only] but deprecated in 10.5
- *    CarbonLib:        in CarbonLib 1.0 and later
- *    Non-Carbon CFM:   in IconServicesLib 9.0 and later
- */
-extern OSErr 
-ReadIconFile(
-  const FSSpec *      iconFile,
-  IconFamilyHandle *  iconFamily)                             __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_5, __IPHONE_NA, __IPHONE_NA);
-
-
-
-/*
-   WriteIconFile
-   Write the iconFamily handle to the specified file
-*/
-
-/*
- *  WriteIconFile()   *** DEPRECATED ***
- *  
- *  Mac OS X threading:
- *    Not thread safe
- *  
- *  Availability:
- *    Mac OS X:         in version 10.0 and later in CoreServices.framework [32-bit only] but deprecated in 10.5
- *    CarbonLib:        in CarbonLib 1.0 and later
- *    Non-Carbon CFM:   in IconServicesLib 9.0 and later
- */
-extern OSErr 
-WriteIconFile(
-  IconFamilyHandle   iconFamily,
-  const FSSpec *     iconFile)                                __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_5, __IPHONE_NA, __IPHONE_NA);
-
-
-
-/* ReadIconFromFSRef*/
-#endif  /* !__LP64__ */
 
 /*
  *  ReadIconFromFSRef()
@@ -1382,7 +1133,7 @@
 extern OSStatus 
 ReadIconFromFSRef(
   const FSRef *       ref,
-  IconFamilyHandle *  iconFamily)                             __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_1, __MAC_10_13, __IPHONE_NA, __IPHONE_NA, "Use -[NSWorkspace iconForFile:] instead.");
+  IconFamilyHandle *  iconFamily)                             API_DEPRECATED("Use -[NSWorkspace iconForFile:] instead.", macos(10.1,10.13) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfo.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfo.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfo.h	2018-09-27 20:07:21.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfo.h	2019-05-25 00:36:43.000000000 -0400
@@ -49,6 +49,7 @@
 /* ======================================================================================================== */
 
 CF_ENUM(OSStatus) {
+  kLSNo32BitEnvironmentErr      = -10386, /* i386 is no longer supported*/
   kLSAppInTrashErr              = -10660, /* The app cannot be run when inside a Trash folder*/
   kLSExecutableIncorrectFormat  = -10661, /* No compatible executable was found*/
   kLSAttributeNotFoundErr       = -10662, /* An item attribute value could not be found with the specified name*/
@@ -142,7 +143,7 @@
 LSCopyDefaultApplicationURLForURL(
   CFURLRef                           inURL,
   LSRolesMask                        inRoleMask,
-  __nullable CFErrorRef *__nullable  outError)                       __OSX_AVAILABLE_STARTING(__MAC_10_10, __IPHONE_NA);
+  __nullable CFErrorRef *__nullable  outError)                       API_AVAILABLE( macos(10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 	
 	
 	
@@ -183,7 +184,7 @@
 LSCopyDefaultApplicationURLForContentType(
   CFStringRef                        inContentType,
   LSRolesMask                        inRoleMask,
-  __nullable CFErrorRef *__nullable  outError)                       __OSX_AVAILABLE_STARTING(__MAC_10_10, __IPHONE_NA);
+  __nullable CFErrorRef *__nullable  outError)                       API_AVAILABLE( macos(10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 	
 	
 	
@@ -220,7 +221,7 @@
 extern __nullable CFArrayRef
 LSCopyApplicationURLsForBundleIdentifier(
   CFStringRef                        inBundleIdentifier,
-  __nullable CFErrorRef *__nullable  outError)                       __OSX_AVAILABLE_STARTING(__MAC_10_10, __IPHONE_NA);
+  __nullable CFErrorRef *__nullable  outError)                       API_AVAILABLE( macos(10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 	
 	
 	
@@ -266,7 +267,7 @@
 extern __nullable CFArrayRef
 LSCopyApplicationURLsForURL(
   CFURLRef      inURL,
-  LSRolesMask   inRoleMask)                                          __OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+  LSRolesMask   inRoleMask)                                          API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 	
 	
@@ -314,7 +315,7 @@
   CFURLRef            inTargetURL,
   LSRolesMask         inRoleMask,
   LSAcceptanceFlags   inFlags,
-  Boolean *           outAcceptsItem)                                __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+  Boolean *           outAcceptsItem)                                API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -354,7 +355,7 @@
 extern OSStatus 
 LSRegisterURL(
   CFURLRef   inURL,
-  Boolean    inUpdate)                                               __OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_4_0);
+  Boolean    inUpdate)                                               API_AVAILABLE( ios(4.0), macos(10.3), tvos(9.0), watchos(1.0) );
 
 
 
@@ -384,7 +385,7 @@
 extern __nullable CFStringRef
 LSCopyDefaultRoleHandlerForContentType(
   CFStringRef   inContentType,
-  LSRolesMask   inRole)                                              __OSX_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_4_0);
+  LSRolesMask   inRole)                                              API_AVAILABLE( ios(4.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 
 
@@ -412,7 +413,7 @@
 extern __nullable CFArrayRef
 LSCopyAllRoleHandlersForContentType(
   CFStringRef   inContentType,
-  LSRolesMask   inRole)                                              __OSX_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+  LSRolesMask   inRole)                                              API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -439,7 +440,7 @@
 LSSetDefaultRoleHandlerForContentType(
   CFStringRef   inContentType,
   LSRolesMask   inRole,
-  CFStringRef   inHandlerBundleID)                                   __OSX_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_4_0);
+  CFStringRef   inHandlerBundleID)                                   API_AVAILABLE( ios(4.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 
 
@@ -462,7 +463,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern __nullable CFStringRef
-LSCopyDefaultHandlerForURLScheme(CFStringRef inURLScheme)            __OSX_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_4_0);
+LSCopyDefaultHandlerForURLScheme(CFStringRef inURLScheme)            API_DEPRECATED("Use LSCopyDefaultApplicationURLForURL() instead.", macos(10.4, 10.15)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 
@@ -487,7 +488,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern __nullable CFArrayRef
-LSCopyAllHandlersForURLScheme(CFStringRef inURLScheme)               __OSX_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_4_0);
+LSCopyAllHandlersForURLScheme(CFStringRef inURLScheme)               API_DEPRECATED("Use LSCopyApplicationURLsForURL() instead.", macos(10.4, 10.15)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 
@@ -512,7 +513,7 @@
 extern OSStatus 
 LSSetDefaultHandlerForURLScheme(
   CFStringRef   inURLScheme,
-  CFStringRef   inHandlerBundleID)                            __OSX_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_4_0);
+  CFStringRef   inHandlerBundleID)                            API_AVAILABLE( ios(4.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfoDeprecated.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfoDeprecated.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfoDeprecated.h	2018-09-27 20:07:21.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfoDeprecated.h	2019-05-25 00:36:43.000000000 -0400
@@ -55,31 +55,15 @@
   kLSItemInfoExtensionIsHidden		__OS_AVAILABILITY_MSG(macosx, deprecated=10.11, "Use the URL resource property kCFURLHasHiddenExtensionKey or NSURLHasHiddenExtensionKey instead.") = 0x00100000 /* Item has a hidden extension*/
 };
 
-
-
-#if !__LP64__
-typedef UInt32 LSKindID __OS_AVAILABILITY_MSG(macosx, deprecated=10.11, "Use the URL resource property kCFURLTypeIdentifierKey or NSURLTypeIdentifierKey instead.");
-enum {
-  kLSUnknownKindID __OS_AVAILABILITY_MSG(macosx, deprecated=10.11, "Use the URL resource property kCFURLTypeIdentifierKey or NSURLTypeIdentifierKey instead.") = 0
-};
-#endif
-
-
+	
+#define kLSInvalidExtensionIndex ULONG_MAX      // Index returned from LSGetExtensionInfo when name has no extension
+	
 
 typedef struct LSItemInfoRecord {
   LSItemInfoFlags flags;
   OSType filetype;
   OSType creator;
   CFStringRef extension;              /* release when finished*/
-
-#if !__LP64__
-  CFStringRef iconFileName;           /* not for general use*/
-#pragma clang diagnostic push
-#pragma clang diagnostic ignored "-Wdeprecated-declarations"
-  LSKindID kindID;                 /* not for general use*/
-#pragma clang diagnostic pop
-#endif
-
 } LSItemInfoRecord __OS_AVAILABILITY_MSG(macosx, deprecated=10.11, "Use CFURLCopyResourcePropertiesForKeys or -[NSURL resourceValuesForKeys:error:] instead.");
 
 
@@ -119,7 +103,7 @@
 LSCopyItemInfoForURL(
   CFURLRef            inURL,
   LSRequestedInfo     inWhichInfo,
-  LSItemInfoRecord *  outItemInfo)                            __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_0, __MAC_10_11, __IPHONE_NA, __IPHONE_NA, "Use URL resource properties instead.");
+  LSItemInfoRecord *  outItemInfo)                            API_DEPRECATED("Use URL resource properties instead.", macos(10.0,10.11) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -159,13 +143,7 @@
 LSCopyItemInfoForRef(
   const FSRef *       inItemRef,
   LSRequestedInfo     inWhichInfo,
-  LSItemInfoRecord *  outItemInfo)                            __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_0, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use URL resource properties instead.");
-
-
-
-#define kLSInvalidExtensionIndex ULONG_MAX      // Index returned from LSGetExtensionInfo when name has no extension
-
-
+  LSItemInfoRecord *  outItemInfo)                            API_DEPRECATED("Use URL resource properties instead.", macos(10.0,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  LSGetExtensionInfo()   *** DEPRECATED ***
@@ -206,7 +184,7 @@
 LSGetExtensionInfo(
   UniCharCount    inNameLen,
   const UniChar   inNameBuffer[],
-  UniCharCount *  outExtStartIndex)                           __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_1, __MAC_10_11, __IPHONE_NA, __IPHONE_NA, "Use CFURLCopyPathExtension(), -[NSURL pathExtension], or -[NSString pathExtension] instead.");
+  UniCharCount *  outExtStartIndex)                           API_DEPRECATED("Use CFURLCopyPathExtension(), -[NSURL pathExtension], or -[NSString pathExtension] instead.", macos(10.1,10.11) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -243,7 +221,7 @@
 extern OSStatus 
 LSCopyDisplayNameForRef(
   const FSRef *  inRef,
-  CFStringRef *  outDisplayName)                              __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_1, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use the URL resource property kCFURLLocalizedNameKey or NSURLLocalizedNameKey instead.");
+  CFStringRef *  outDisplayName)                              API_DEPRECATED("Use the URL resource property kCFURLLocalizedNameKey or NSURLLocalizedNameKey instead.", macos(10.1,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -280,7 +258,7 @@
 extern OSStatus 
 LSCopyDisplayNameForURL(
   CFURLRef       inURL,
-  CFStringRef *  outDisplayName)                              __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_1, __MAC_10_11, __IPHONE_NA, __IPHONE_NA, "Use the URL resource property kCFURLLocalizedNameKey or NSURLLocalizedNameKey instead.");
+  CFStringRef *  outDisplayName)                              API_DEPRECATED("Use the URL resource property kCFURLLocalizedNameKey or NSURLLocalizedNameKey instead.", macos(10.1,10.11) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -318,7 +296,7 @@
 extern OSStatus 
 LSSetExtensionHiddenForRef(
   const FSRef *  inRef,
-  Boolean        inHide)                                      __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_1, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use the URL resource property kCFURLHasHiddenExtensionKey or NSURLHasHiddenExtensionKey instead.");
+  Boolean        inHide)                                      API_DEPRECATED("Use the URL resource property kCFURLHasHiddenExtensionKey or NSURLHasHiddenExtensionKey instead.", macos(10.1,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -356,7 +334,7 @@
 extern OSStatus 
 LSSetExtensionHiddenForURL(
   CFURLRef   inURL,
-  Boolean    inHide)                                          __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_1, __MAC_10_11, __IPHONE_NA, __IPHONE_NA, "Use the URL resource property kCFURLHasHiddenExtensionKey or NSURLHasHiddenExtensionKey instead.");
+  Boolean    inHide)                                          API_DEPRECATED("Use the URL resource property kCFURLHasHiddenExtensionKey or NSURLHasHiddenExtensionKey instead.", macos(10.1,10.11) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -393,7 +371,7 @@
 extern OSStatus 
 LSCopyKindStringForRef(
   const FSRef *  inFSRef,
-  CFStringRef *  outKindString)                               __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_0, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use the URL resource property kCFURLLocalizedTypeDescriptionKey or NSURLLocalizedTypeDescriptionKey instead.");
+  CFStringRef *  outKindString)                               API_DEPRECATED("Use the URL resource property kCFURLLocalizedTypeDescriptionKey or NSURLLocalizedTypeDescriptionKey instead.", macos(10.0,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -430,7 +408,7 @@
 extern OSStatus 
 LSCopyKindStringForURL(
   CFURLRef       inURL,
-  CFStringRef *  outKindString)                               __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_0, __MAC_10_11, __IPHONE_NA, __IPHONE_NA, "Use the URL resource property kCFURLLocalizedTypeDescriptionKey or NSURLLocalizedTypeDescriptionKey instead.");
+  CFStringRef *  outKindString)                               API_DEPRECATED("Use the URL resource property kCFURLLocalizedTypeDescriptionKey or NSURLLocalizedTypeDescriptionKey instead.", macos(10.0,10.11) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -486,7 +464,7 @@
   OSType         inType,
   OSType         inCreator,
   CFStringRef    inExtension,         /* can be NULL */
-  CFStringRef *  outKindString)                               __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_2, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use UTTypeCopyDescription instead.");
+  CFStringRef *  outKindString)                               API_DEPRECATED("Use UTTypeCopyDescription instead.", macos(10.2,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -523,7 +501,7 @@
 extern OSStatus 
 LSCopyKindStringForMIMEType(
   CFStringRef    inMIMEType,
-  CFStringRef *  outKindString)                               __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_2, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use UTTypeCopyDescription instead.");
+  CFStringRef *  outKindString)                               API_DEPRECATED("Use UTTypeCopyDescription instead.", macos(10.2,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -574,7 +552,7 @@
   const FSRef *  inItemRef,
   LSRolesMask    inRoleMask,
   FSRef *        outAppRef,        /* can be NULL */
-  CFURLRef *     outAppURL)        /* can be NULL */          __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_0, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use LSCopyDefaultApplicationURLForURL instead.");
+  CFURLRef *     outAppURL)        /* can be NULL */          API_DEPRECATED("Use LSCopyDefaultApplicationURLForURL instead.", macos(10.0,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 	
@@ -636,7 +614,7 @@
   CFStringRef   inExtension,       /* can be NULL */
   LSRolesMask   inRoleMask,
   FSRef *       outAppRef,         /* can be NULL */
-  CFURLRef *    outAppURL)         /* can be NULL */          __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_0, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use LSCopyDefaultApplicationURLForContentType instead.");
+  CFURLRef *    outAppURL)         /* can be NULL */          API_DEPRECATED("Use LSCopyDefaultApplicationURLForContentType instead.", macos(10.0,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -682,7 +660,7 @@
 LSCopyApplicationForMIMEType(
   CFStringRef   inMIMEType,
   LSRolesMask   inRoleMask,
-  CFURLRef *    outAppURL)                                    __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_2, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use LSCopyDefaultApplicationURLForContentType instead.");
+  CFURLRef *    outAppURL)                                    API_DEPRECATED("Use LSCopyDefaultApplicationURLForContentType instead.", macos(10.2,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -734,7 +712,7 @@
   CFURLRef      inURL,
   LSRolesMask   inRoleMask,
   FSRef *       outAppRef,        /* can be NULL */
-  CFURLRef *    outAppURL)        /* can be NULL */           __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_0, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use LSCopyDefaultApplicationURLForURL instead.");
+  CFURLRef *    outAppURL)        /* can be NULL */           API_DEPRECATED("Use LSCopyDefaultApplicationURLForURL instead.", macos(10.0,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -789,7 +767,7 @@
   CFStringRef   inBundleID,       /* can be NULL */
   CFStringRef   inName,           /* can be NULL */
   FSRef *       outAppRef,        /* can be NULL */
-  CFURLRef *    outAppURL)        /* can be NULL */           __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_0, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use LSCopyApplicationURLsForBundleIdentifier instead.");
+  CFURLRef *    outAppURL)        /* can be NULL */           API_DEPRECATED("Use LSCopyApplicationURLsForBundleIdentifier instead.", macos(10.0,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -840,7 +818,7 @@
   const FSRef *       inTargetRef,
   LSRolesMask         inRoleMask,
   LSAcceptanceFlags   inFlags,
-  Boolean *           outAcceptsItem)                         __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_0, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use LSCanURLAcceptURL instead.");
+  Boolean *           outAcceptsItem)                         API_DEPRECATED("Use LSCanURLAcceptURL instead.", macos(10.0,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -883,7 +861,7 @@
 extern OSStatus 
 LSRegisterFSRef(
   const FSRef *  inRef,
-  Boolean        inUpdate)                                    __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_3, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use LSRegisterURL instead.");
+  Boolean        inUpdate)                                    API_DEPRECATED("Use LSRegisterURL instead.", macos(10.3,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 	
 #endif // TARGET_OS_OSX
@@ -970,7 +948,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSItemContentType                          __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_10, __IPHONE_4_0, __IPHONE_8_0, "Use the URL resource property kCFURLTypeIdentifierKey or NSURLTypeIdentifierKey instead.");
+extern const CFStringRef kLSItemContentType                          API_DEPRECATED("Use the URL resource property kCFURLTypeIdentifierKey or NSURLTypeIdentifierKey instead.", ios(4.0,8.0), macos(10.4,10.10), tvos(9.0,9.0), watchos(4.0,4.0) );
 /*
  *  kLSItemFileType   *** DEPRECATED ***
  *
@@ -982,7 +960,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSItemFileType                             __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_10, __IPHONE_4_0, __IPHONE_8_0, "Use the URL resource property kCFURLTypeIdentifierKey or NSURLTypeIdentifierKey to get the file's UTI instead.");
+extern const CFStringRef kLSItemFileType                             API_DEPRECATED("Use the URL resource property kCFURLTypeIdentifierKey or NSURLTypeIdentifierKey to get the file's UTI instead.", ios(4.0,8.0), macos(10.4,10.10), tvos(9.0,9.0), watchos(4.0,4.0) );
 /*
  *  kLSItemFileCreator   *** DEPRECATED ***
  *  
@@ -994,7 +972,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSItemFileCreator                          __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_10, __IPHONE_4_0, __IPHONE_8_0, "Use the URL resource property kCFURLTypeIdentifierKey or NSURLTypeIdentifierKey to get the file's UTI instead.");
+extern const CFStringRef kLSItemFileCreator                          API_DEPRECATED("Use the URL resource property kCFURLTypeIdentifierKey or NSURLTypeIdentifierKey to get the file's UTI instead.", ios(4.0,8.0), macos(10.4,10.10), tvos(9.0,9.0), watchos(4.0,4.0) );
 /*
  *  kLSItemExtension   *** DEPRECATED ***
  *  
@@ -1006,7 +984,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSItemExtension                            __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_10, __IPHONE_4_0, __IPHONE_8_0, "Use CFURLCopyPathExtension or -[NSURL pathExtension] instead.");
+extern const CFStringRef kLSItemExtension                            API_DEPRECATED("Use CFURLCopyPathExtension or -[NSURL pathExtension] instead.", ios(4.0,8.0), macos(10.4,10.10), tvos(9.0,9.0), watchos(4.0,4.0) );
 /*
  *  kLSItemDisplayName   *** DEPRECATED ***
  *  
@@ -1018,7 +996,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSItemDisplayName                          __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_10, __IPHONE_4_0, __IPHONE_8_0, "Use the URL resource property kCFURLLocalizedNameKey or NSURLLocalizedNameKey instead.");
+extern const CFStringRef kLSItemDisplayName                          API_DEPRECATED("Use the URL resource property kCFURLLocalizedNameKey or NSURLLocalizedNameKey instead.", ios(4.0,8.0), macos(10.4,10.10), tvos(9.0,9.0), watchos(4.0,4.0) );
 /*
  *  kLSItemDisplayKind   *** DEPRECATED ***
  *  
@@ -1030,7 +1008,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSItemDisplayKind                          __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_10, __IPHONE_4_0, __IPHONE_8_0, "Use the URL resource property kCFURLLocalizedTypeDescriptionKey or NSURLLocalizedTypeDescriptionKey instead.");
+extern const CFStringRef kLSItemDisplayKind                          API_DEPRECATED("Use the URL resource property kCFURLLocalizedTypeDescriptionKey or NSURLLocalizedTypeDescriptionKey instead.", ios(4.0,8.0), macos(10.4,10.10), tvos(9.0,9.0), watchos(4.0,4.0) );
 /*
  *  kLSItemRoleHandlerDisplayName   *** DEPRECATED ***
  *  
@@ -1043,7 +1021,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSItemRoleHandlerDisplayName               __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_10, __IPHONE_4_0, __IPHONE_8_0, "Instead, resolve the desired role handler for the file, then use the URL resource property kCFURLLocalizedNameKey or NSURLLocalizedNameKey on the role handler's URL.");
+extern const CFStringRef kLSItemRoleHandlerDisplayName               API_DEPRECATED("Instead, resolve the desired role handler for the file, then use the URL resource property kCFURLLocalizedNameKey or NSURLLocalizedNameKey on the role handler's URL.", ios(4.0,8.0), macos(10.4,10.10), tvos(9.0,9.0), watchos(4.0,4.0) );
 /*
  *  kLSItemIsInvisible   *** DEPRECATED ***
  *  
@@ -1055,7 +1033,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSItemIsInvisible                          __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_10, __IPHONE_4_0, __IPHONE_8_0, "Use the URL resource property kCFURLIsHiddenKey or NSURLIsHiddenKey instead.");
+extern const CFStringRef kLSItemIsInvisible                          API_DEPRECATED("Use the URL resource property kCFURLIsHiddenKey or NSURLIsHiddenKey instead.", ios(4.0,8.0), macos(10.4,10.10), tvos(9.0,9.0), watchos(4.0,4.0) );
 /*
  *  kLSItemExtensionIsHidden   *** DEPRECATED ***
  *  
@@ -1067,7 +1045,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSItemExtensionIsHidden                    __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_10, __IPHONE_4_0, __IPHONE_8_0, "Use the URL resource property kCFURLHasHiddenExtensionKey or NSURLHasHiddenExtensionKey instead.");
+extern const CFStringRef kLSItemExtensionIsHidden                    API_DEPRECATED("Use the URL resource property kCFURLHasHiddenExtensionKey or NSURLHasHiddenExtensionKey instead.", ios(4.0,8.0), macos(10.4,10.10), tvos(9.0,9.0), watchos(4.0,4.0) );
 /*
  *  kLSItemQuarantineProperties   *** DEPRECATED ***
  *  
@@ -1079,7 +1057,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSItemQuarantineProperties                 __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_5, __MAC_10_10, __IPHONE_4_0, __IPHONE_8_0, "Use the URL resource property kCFURLQuarantinePropertiesKey or NSURLQuarantinePropertiesKey instead.");
+extern const CFStringRef kLSItemQuarantineProperties                 API_DEPRECATED("Use the URL resource property kCFURLQuarantinePropertiesKey or NSURLQuarantinePropertiesKey instead.", ios(4.0,8.0), macos(10.5,10.10), tvos(9.0,9.0), watchos(4.0,4.0) );
 
 #if TARGET_OS_OSX
 /*
@@ -1126,7 +1104,7 @@
   const FSRef *  inItem,
   LSRolesMask    inRoles,
   CFStringRef    inAttributeName,
-  CFTypeRef *    outValue)                                    __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use CFURLCopyResourcePropertyForKey or -[NSURL getResourceValue:forKey:error:] instead.");
+  CFTypeRef *    outValue)                                    API_DEPRECATED("Use CFURLCopyResourcePropertyForKey or -[NSURL getResourceValue:forKey:error:] instead.", macos(10.4,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1177,7 +1155,7 @@
   const FSRef *      inItem,
   LSRolesMask        inRoles,
   CFArrayRef         inAttributeNames,
-  CFDictionaryRef *  outValues)                               __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use CFURLCopyResourcePropertiesForKeys or -[NSURL resourceValuesForKeys:error:] instead.");
+  CFDictionaryRef *  outValues)                               API_DEPRECATED("Use CFURLCopyResourcePropertiesForKeys or -[NSURL resourceValuesForKeys:error:] instead.", macos(10.4,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1224,7 +1202,7 @@
   const FSRef *  inItem,
   LSRolesMask    inRoles,
   CFStringRef    inAttributeName,
-  CFTypeRef      inValue)               /* can be NULL */     __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_5, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use CFURLSetResourcePropertyForKey or -[NSURL setResourceValue:forKey:error:] instead.");
+  CFTypeRef      inValue)               /* can be NULL */     API_DEPRECATED("Use CFURLSetResourcePropertyForKey or -[NSURL setResourceValue:forKey:error:] instead.", macos(10.5,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 #endif // TARGET_OS_OSX
 
@@ -1244,8 +1222,8 @@
  *
  */
 typedef CF_OPTIONS(OptionBits, LSHandlerOptions) {
-  kLSHandlerOptionsDefault       __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_11, __IPHONE_4_0, __IPHONE_9_0, "Creator codes are deprecated on OS X.") = 0,
-  kLSHandlerOptionsIgnoreCreator __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_11, __IPHONE_4_0, __IPHONE_9_0, "Creator codes are deprecated on OS X.") = 1
+  kLSHandlerOptionsDefault       API_DEPRECATED("Creator codes are deprecated on OS X.", ios(4.0,9.0), macos(10.4,10.11), tvos(9.0,9.0), watchos(4.0,4.0) ) = 0,
+  kLSHandlerOptionsIgnoreCreator API_DEPRECATED("Creator codes are deprecated on OS X.", ios(4.0,9.0), macos(10.4,10.11), tvos(9.0,9.0), watchos(4.0,4.0) ) = 1
 };
 
 
@@ -1266,7 +1244,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern LSHandlerOptions 
-LSGetHandlerOptionsForContentType(CFStringRef inContentType)  __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_11, __IPHONE_4_0, __IPHONE_9_0, "Creator codes are deprecated on OS X.");
+LSGetHandlerOptionsForContentType(CFStringRef inContentType)  API_DEPRECATED("Creator codes are deprecated on OS X.", ios(4.0,9.0), macos(10.4,10.11), tvos(9.0,9.0), watchos(4.0,4.0) );
 
 
 
@@ -1289,7 +1267,7 @@
 extern OSStatus 
 LSSetHandlerOptionsForContentType(
   CFStringRef        inContentType,
-  LSHandlerOptions   inOptions)                               __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_11, __IPHONE_4_0, __IPHONE_9_0, "Creator codes are deprecated on OS X.");
+  LSHandlerOptions   inOptions)                               API_DEPRECATED("Creator codes are deprecated on OS X.", ios(4.0,9.0), macos(10.4,10.11), tvos(9.0,9.0), watchos(4.0,4.0) );
 
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSOpen.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSOpen.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSOpen.h	2018-09-27 20:07:21.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSOpen.h	2019-05-25 00:36:43.000000000 -0400
@@ -78,7 +78,7 @@
   const AEDesc * __nullable     passThruParams;         /* passed untouched to application as optional parameter*/
   LSLaunchFlags                 launchFlags;
   void * __nullable             asyncRefCon;            /* used if you register for app birth/death notification*/
-} LSLaunchURLSpec                                                    __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+} LSLaunchURLSpec                                                    API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -118,7 +118,7 @@
 extern OSStatus 
 LSOpenCFURLRef(
   CFURLRef                         inURL,
-  __nullable CFURLRef *__nullable  outLaunchedURL)                   __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+  __nullable CFURLRef *__nullable  outLaunchedURL)                   API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -154,7 +154,7 @@
 extern OSStatus 
 LSOpenFromURLSpec(
   const LSLaunchURLSpec *          inLaunchSpec,
-  __nullable CFURLRef *__nullable  outLaunchedURL)                   __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+  __nullable CFURLRef *__nullable  outLaunchedURL)                   API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 #endif
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSOpenDeprecated.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSOpenDeprecated.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSOpenDeprecated.h	2018-09-27 20:07:21.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSOpenDeprecated.h	2019-05-25 00:36:43.000000000 -0400
@@ -26,11 +26,11 @@
 
 
 enum {
-  kLSLaunchInhibitBGOnly        __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_0, __MAC_10_12, __IPHONE_NA, __IPHONE_NA, "This option does nothing.") = 0x00000080, /* Does nothing.*/
-  kLSLaunchNoParams             __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_0, __MAC_10_12, __IPHONE_NA, __IPHONE_NA, "This option does nothing.") = 0x00000800, /* Does nothing.*/
-  kLSLaunchStartClassic         __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_0, __MAC_10_11, __IPHONE_NA, __IPHONE_NA, "The Classic environment is no longer supported.") = 0x00020000, /* Does nothing.*/
-  kLSLaunchInClassic            __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_0, __MAC_10_11, __IPHONE_NA, __IPHONE_NA, "The Classic environment is no longer supported.") = 0x00040000, /* Always fails with kLSNoClassicEnvironmentErr.*/
-  kLSLaunchHasUntrustedContents __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_12, __IPHONE_NA, __IPHONE_NA, "This option does nothing.") = 0x00400000, /* Does nothing.*/
+  kLSLaunchInhibitBGOnly        API_DEPRECATED("This option does nothing.", macos(10.0,10.12) ) API_UNAVAILABLE( ios, tvos, watchos ) = 0x00000080, /* Does nothing.*/
+  kLSLaunchNoParams             API_DEPRECATED("This option does nothing.", macos(10.0,10.12) ) API_UNAVAILABLE( ios, tvos, watchos ) = 0x00000800, /* Does nothing.*/
+  kLSLaunchStartClassic         API_DEPRECATED("The Classic environment is no longer supported.", macos(10.0,10.11) ) API_UNAVAILABLE( ios, tvos, watchos ) = 0x00020000, /* Does nothing.*/
+  kLSLaunchInClassic            API_DEPRECATED("The Classic environment is no longer supported.", macos(10.0,10.11) ) API_UNAVAILABLE( ios, tvos, watchos ) = 0x00040000, /* Always fails with kLSNoClassicEnvironmentErr.*/
+  kLSLaunchHasUntrustedContents API_DEPRECATED("This option does nothing.", macos(10.4,10.12) ) API_UNAVAILABLE( ios, tvos, watchos ) = 0x00400000, /* Does nothing.*/
 };
 
 
@@ -44,7 +44,7 @@
                                               /* with keyword keyAEPropData (can be NULL)*/
   LSLaunchFlags       launchFlags;
   void *              asyncRefCon;            /* used if you register for app birth/death notification*/
-} LSLaunchFSRefSpec __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_0, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use LSLaunchURLSpec instead.");
+} LSLaunchFSRefSpec API_DEPRECATED("Use LSLaunchURLSpec instead.", macos(10.0,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -85,7 +85,7 @@
 extern OSStatus 
 LSOpenFSRef(
   const FSRef *  inRef,
-  FSRef *        outLaunchedRef)       /* can be NULL */      __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_0, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use LSOpenCFURLRef or -[NSWorkspace openURL:] instead.");
+  FSRef *        outLaunchedRef)       /* can be NULL */      API_DEPRECATED("Use LSOpenCFURLRef or -[NSWorkspace openURL:] instead.", macos(10.0,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 	
 
@@ -122,7 +122,7 @@
 extern OSStatus 
 LSOpenFromRefSpec(
   const LSLaunchFSRefSpec *  inLaunchSpec,
-  FSRef *                    outLaunchedRef)       /* can be NULL */ __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_0, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use LSOpenFromURLSpec or NSWorkspace instead.");
+  FSRef *                    outLaunchedRef)       /* can be NULL */ API_DEPRECATED("Use LSOpenFromURLSpec or NSWorkspace instead.", macos(10.0,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -150,7 +150,7 @@
   CFArrayRef          argv;                   /* Note: argv is ignored on 10.4. On 10.5 and later, the array elements */
                                               /* (which must be CFStringRefs) are passed as arguments to main() in the launched process. */
   AppleEvent *        initialEvent;           /* The first Apple Event to be sent to the launched process. Can be NULL. */
-} LSApplicationParameters __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use NSWorkspace instead.");
+} LSApplicationParameters API_DEPRECATED("Use NSWorkspace instead.", macos(10.4,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -184,7 +184,7 @@
 extern OSStatus 
 LSOpenApplication(
   const LSApplicationParameters *  appParams,
-  ProcessSerialNumber *            outPSN)          /* can be NULL */ __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use -[NSWorkspace launchApplicationAtURL:options:configuration:error:] instead.");
+  ProcessSerialNumber *            outPSN)          /* can be NULL */ API_DEPRECATED("Use -[NSWorkspace launchApplicationAtURL:options:configuration:error:] instead.", macos(10.4,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -234,7 +234,7 @@
   const AEKeyDesc *                inAEParam,           /* can be NULL */
   const LSApplicationParameters *  inAppParams,         /* can be NULL */
   ProcessSerialNumber *            outPSNs,             /* can be NULL */
-  CFIndex                          inMaxPSNCount)             __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use NSWorkspace instead.");
+  CFIndex                          inMaxPSNCount)             API_DEPRECATED("Use NSWorkspace instead.", macos(10.4,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -286,7 +286,7 @@
   const AEKeyDesc *                inAEParam,           /* can be NULL */
   const LSApplicationParameters *  inAppParams,         /* can be NULL */
   ProcessSerialNumber *            outPSNs,             /* can be NULL */
-  CFIndex                          inMaxPSNCount)             __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_4, __MAC_10_10, __IPHONE_NA, __IPHONE_NA, "Use NSWorkspace instead.");
+  CFIndex                          inMaxPSNCount)             API_DEPRECATED("Use NSWorkspace instead.", macos(10.4,10.10) ) API_UNAVAILABLE( ios, tvos, watchos );
 #endif
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSQuarantine.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSQuarantine.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSQuarantine.h	2018-09-27 20:07:21.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSQuarantine.h	2019-05-25 00:36:43.000000000 -0400
@@ -101,7 +101,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSQuarantineAgentNameKey                   __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+extern const CFStringRef kLSQuarantineAgentNameKey                   API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
  *  kLSQuarantineAgentBundleIdentifierKey
  *  
@@ -110,7 +110,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSQuarantineAgentBundleIdentifierKey       __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+extern const CFStringRef kLSQuarantineAgentBundleIdentifierKey       API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
  *  kLSQuarantineTimeStampKey
  *  
@@ -119,7 +119,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSQuarantineTimeStampKey                   __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+extern const CFStringRef kLSQuarantineTimeStampKey                   API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
  *  kLSQuarantineTypeKey
  *  
@@ -128,7 +128,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSQuarantineTypeKey                        __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+extern const CFStringRef kLSQuarantineTypeKey                        API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
  *  kLSQuarantineTypeWebDownload
  *  
@@ -137,7 +137,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSQuarantineTypeWebDownload                __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+extern const CFStringRef kLSQuarantineTypeWebDownload                API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
  *  kLSQuarantineTypeOtherDownload
  *  
@@ -146,7 +146,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSQuarantineTypeOtherDownload              __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+extern const CFStringRef kLSQuarantineTypeOtherDownload              API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
  *  kLSQuarantineTypeEmailAttachment
  *  
@@ -155,7 +155,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSQuarantineTypeEmailAttachment            __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+extern const CFStringRef kLSQuarantineTypeEmailAttachment            API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
  *  kLSQuarantineTypeInstantMessageAttachment
  *  
@@ -164,7 +164,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSQuarantineTypeInstantMessageAttachment   __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+extern const CFStringRef kLSQuarantineTypeInstantMessageAttachment   API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
  *  kLSQuarantineTypeCalendarEventAttachment
  *  
@@ -173,7 +173,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSQuarantineTypeCalendarEventAttachment    __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+extern const CFStringRef kLSQuarantineTypeCalendarEventAttachment    API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
  *  kLSQuarantineTypeOtherAttachment
  *  
@@ -182,7 +182,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSQuarantineTypeOtherAttachment            __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+extern const CFStringRef kLSQuarantineTypeOtherAttachment            API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
  *  kLSQuarantineOriginURLKey
  *  
@@ -191,7 +191,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSQuarantineOriginURLKey                   __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+extern const CFStringRef kLSQuarantineOriginURLKey                   API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
  *  kLSQuarantineDataURLKey
  *  
@@ -200,7 +200,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kLSQuarantineDataURLKey                     __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+extern const CFStringRef kLSQuarantineDataURLKey                     API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTCoreTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTCoreTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTCoreTypes.h	2018-09-27 20:07:21.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTCoreTypes.h	2019-06-02 01:38:09.000000000 -0400
@@ -95,13 +95,13 @@
  *    UTI: public.disk-image
  *
  */
-extern const CFStringRef kUTTypeItem                                 __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeContent                              __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeCompositeContent                     __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeMessage                              __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeContact                              __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeArchive                              __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeDiskImage                            __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
+extern const CFStringRef kUTTypeItem                                 API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeContent                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeCompositeContent                     API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMessage                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeContact                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeArchive                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeDiskImage                            API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Concrete base types
 /*
@@ -177,15 +177,15 @@
  *    conforms to: public.data, com.apple.resolvable
  *
  */
-extern const CFStringRef kUTTypeData                                 __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeDirectory                            __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeResolvable                           __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeSymLink                              __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeExecutable                           __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_8_0);
-extern const CFStringRef kUTTypeMountPoint                           __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeAliasFile                            __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeAliasRecord                          __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeURLBookmarkData                      __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+extern const CFStringRef kUTTypeData                                 API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeDirectory                            API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeResolvable                           API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeSymLink                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeExecutable                           API_AVAILABLE( ios(8.0), macos(10.5), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMountPoint                           API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAliasFile                            API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAliasRecord                          API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeURLBookmarkData                      API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 #pragma mark - URL types
 /*
@@ -207,8 +207,8 @@
  *    conforms to: public.url
  *
  */
-extern const CFStringRef kUTTypeURL                                  __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeFileURL                              __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
+extern const CFStringRef kUTTypeURL                                  API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeFileURL                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Text types
 /*
@@ -298,16 +298,16 @@
  *    conforms to: public.text
  *
  */
-extern const CFStringRef kUTTypeText                                 __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypePlainText                            __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeUTF8PlainText                        __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeUTF16ExternalPlainText               __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeUTF16PlainText                       __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeDelimitedText                        __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeCommaSeparatedText                   __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeTabSeparatedText                     __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeUTF8TabSeparatedText                 __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeRTF                                  __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
+extern const CFStringRef kUTTypeText                                 API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePlainText                            API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeUTF8PlainText                        API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeUTF16ExternalPlainText               API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeUTF16PlainText                       API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeDelimitedText                        API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeCommaSeparatedText                   API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeTabSeparatedText                     API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeUTF8TabSeparatedText                 API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeRTF                                  API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Markup languages
 /*
@@ -327,8 +327,8 @@
  *    conforms to: public.text
  *
  */
-extern const CFStringRef kUTTypeHTML                                 __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeXML                                  __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
+extern const CFStringRef kUTTypeHTML                                 API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeXML                                  API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Programming languages
 /*
@@ -412,16 +412,16 @@
  *    conforms to: public.source-code
  *
  */
-extern const CFStringRef kUTTypeSourceCode                           __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeAssemblyLanguageSource               __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeCSource                              __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeObjectiveCSource                     __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeSwiftSource                          __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-extern const CFStringRef kUTTypeCPlusPlusSource                      __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeObjectiveCPlusPlusSource             __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeCHeader                              __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeCPlusPlusHeader                      __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeJavaSource                           __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
+extern const CFStringRef kUTTypeSourceCode                           API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAssemblyLanguageSource               API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeCSource                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeObjectiveCSource                     API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeSwiftSource                          API_AVAILABLE( ios(9.0), macos(10.11), tvos(9.0), watchos(2.0) );
+extern const CFStringRef kUTTypeCPlusPlusSource                      API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeObjectiveCPlusPlusSource             API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeCHeader                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeCPlusPlusHeader                      API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeJavaSource                           API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Scripting languages
 /*
@@ -505,16 +505,16 @@
  *    conforms to: public.shell-script
  *
  */
-extern const CFStringRef kUTTypeScript                               __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeAppleScript                          __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeOSAScript                            __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeOSAScriptBundle                      __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeJavaScript                           __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeShellScript                          __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypePerlScript                           __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypePythonScript                         __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeRubyScript                           __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypePHPScript                            __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+extern const CFStringRef kUTTypeScript                               API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAppleScript                          API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeOSAScript                            API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeOSAScriptBundle                      API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeJavaScript                           API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeShellScript                          API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePerlScript                           API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePythonScript                         API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeRubyScript                           API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePHPScript                            API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Serialized data types
 /*
@@ -552,10 +552,10 @@
  *    conforms to: com.apple.property-list
  *
  */
-extern const CFStringRef kUTTypeJSON                                 __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypePropertyList                         __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeXMLPropertyList                      __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeBinaryPropertyList                   __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+extern const CFStringRef kUTTypeJSON                                 API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePropertyList                         API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeXMLPropertyList                      API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeBinaryPropertyList                   API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Composite content types
 /*
@@ -600,11 +600,11 @@
  *    UTI: com.apple.webarchive
  *    conforms to: public.data, public.composite-content
  */
-extern const CFStringRef kUTTypePDF                                  __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeRTFD                                 __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeFlatRTFD                             __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeTXNTextAndMultimediaData             __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeWebArchive                           __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
+extern const CFStringRef kUTTypePDF                                  API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeRTFD                                 API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeFlatRTFD                             API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeTXNTextAndMultimediaData             API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeWebArchive                           API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 
 #pragma mark - Image content types
@@ -720,20 +720,20 @@
  *
  *
  */
-extern const CFStringRef kUTTypeImage                                __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeJPEG                                 __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeJPEG2000                             __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeTIFF                                 __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypePICT                                 __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeGIF                                  __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypePNG                                  __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeQuickTimeImage                       __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeAppleICNS                            __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeBMP                                  __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeICO                                  __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeRawImage                             __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeScalableVectorGraphics               __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeLivePhoto                            __OSX_AVAILABLE_STARTING(__MAC_10_12,__IPHONE_9_1);
+extern const CFStringRef kUTTypeImage                                API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeJPEG                                 API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeJPEG2000                             API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeTIFF                                 API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePICT                                 API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeGIF                                  API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePNG                                  API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeQuickTimeImage                       API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAppleICNS                            API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeBMP                                  API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeICO                                  API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeRawImage                             API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeScalableVectorGraphics               API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeLivePhoto                            API_AVAILABLE( ios(9.1), macos(10.12), tvos(9.0), watchos(2.1) );
 
 #pragma mark - Audiovisual content types
 /*
@@ -876,23 +876,23 @@
  *
  *
  */
-extern const CFStringRef kUTTypeAudiovisualContent                   __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeMovie                                __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeVideo                                __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeAudio                                __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeQuickTimeMovie                       __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeMPEG                                 __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeMPEG2Video                           __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeMPEG2TransportStream                 __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeMP3                                  __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeMPEG4                                __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeMPEG4Audio                           __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeAppleProtectedMPEG4Audio             __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeAppleProtectedMPEG4Video             __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeAVIMovie                             __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeAudioInterchangeFileFormat           __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeWaveformAudio                        __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeMIDIAudio                            __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+extern const CFStringRef kUTTypeAudiovisualContent                   API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMovie                                API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeVideo                                API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAudio                                API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeQuickTimeMovie                       API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMPEG                                 API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMPEG2Video                           API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMPEG2TransportStream                 API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMP3                                  API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMPEG4                                API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMPEG4Audio                           API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAppleProtectedMPEG4Audio             API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAppleProtectedMPEG4Video             API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAVIMovie                             API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAudioInterchangeFileFormat           API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeWaveformAudio                        API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMIDIAudio                            API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 /*
  *  kUTTypePlaylist
@@ -910,8 +910,8 @@
  *    conforms to: public.text, public.playlist
  *
  */
-extern const CFStringRef kUTTypePlaylist                             __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeM3UPlaylist                          __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+extern const CFStringRef kUTTypePlaylist                             API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeM3UPlaylist                          API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Directory types
 /*
@@ -987,15 +987,15 @@
  *    conforms to: com.apple.bundle
  *
  */
-extern const CFStringRef kUTTypeFolder                               __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeVolume                               __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypePackage                              __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeBundle                               __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypePluginBundle                         __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeSpotlightImporter                    __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeQuickLookGenerator                   __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeXPCService                           __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeFramework                            __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
+extern const CFStringRef kUTTypeFolder                               API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeVolume                               API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePackage                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeBundle                               API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePluginBundle                         API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeSpotlightImporter                    API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeQuickLookGenerator                   API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeXPCService                           API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeFramework                            API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 
 #pragma mark - Application and executable types
@@ -1065,18 +1065,18 @@
  *
  */
 // Abstract executable types
-extern const CFStringRef kUTTypeApplication                          __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeApplicationBundle                    __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeApplicationFile                      __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeUnixExecutable                       __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+extern const CFStringRef kUTTypeApplication                          API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeApplicationBundle                    API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeApplicationFile                      API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeUnixExecutable                       API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 // Other platform binaries
-extern const CFStringRef kUTTypeWindowsExecutable                    __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeJavaClass                            __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeJavaArchive                          __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+extern const CFStringRef kUTTypeWindowsExecutable                    API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeJavaClass                            API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeJavaArchive                          API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 // Misc. binaries
-extern const CFStringRef kUTTypeSystemPreferencesPane                __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+extern const CFStringRef kUTTypeSystemPreferencesPane                API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Archival and compression types
 /*
@@ -1104,9 +1104,9 @@
  *    conforms to: com.pkware.zip-archive
  *
  */
-extern const CFStringRef kUTTypeGNUZipArchive                        __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeBzip2Archive                         __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeZipArchive                           __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+extern const CFStringRef kUTTypeGNUZipArchive                        API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeBzip2Archive                         API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeZipArchive                           API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 
 #pragma mark - Document types
@@ -1134,9 +1134,9 @@
  *    UTI: public.database
  *
  */
-extern const CFStringRef kUTTypeSpreadsheet                          __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypePresentation                         __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeDatabase                             __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_8_0);
+extern const CFStringRef kUTTypeSpreadsheet                          API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePresentation                         API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeDatabase                             API_AVAILABLE( ios(8.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 
 #pragma mark - Messages, contacts, and calendar types
@@ -1171,10 +1171,10 @@
  *    conforms to: public.message
  *
  */
-extern const CFStringRef kUTTypeVCard                                __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeToDoItem                             __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeCalendarEvent                        __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeEmailMessage                         __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+extern const CFStringRef kUTTypeVCard                                API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeToDoItem                             API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeCalendarEvent                        API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeEmailMessage                         API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Internet locations
 /*
@@ -1186,7 +1186,7 @@
  *    conforms to: public.data
  *
  */
-extern const CFStringRef kUTTypeInternetLocation                     __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+extern const CFStringRef kUTTypeInternetLocation                     API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 
 #pragma mark - Miscellaneous types
@@ -1252,14 +1252,14 @@
  *    UTI: public.log
  *
  */
-extern const CFStringRef kUTTypeInkText                              __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_3_0);
-extern const CFStringRef kUTTypeFont                                 __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeBookmark                             __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTType3DContent                            __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypePKCS12                               __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeX509Certificate                      __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeElectronicPublication                __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-extern const CFStringRef kUTTypeLog                                  __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+extern const CFStringRef kUTTypeInkText                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeFont                                 API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeBookmark                             API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTType3DContent                            API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePKCS12                               API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeX509Certificate                      API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeElectronicPublication                API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeLog                                  API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTType.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTType.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTType.h	2018-10-19 17:07:29.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTType.h	2019-06-01 16:40:02.000000000 -0400
@@ -210,39 +210,39 @@
 /*
  *  kUTExportedTypeDeclarationsKey
  */
-extern const CFStringRef kUTExportedTypeDeclarationsKey              __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+extern const CFStringRef kUTExportedTypeDeclarationsKey              API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 /*
  *  kUTImportedTypeDeclarationsKey
  */
-extern const CFStringRef kUTImportedTypeDeclarationsKey              __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+extern const CFStringRef kUTImportedTypeDeclarationsKey              API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 /*
  *  kUTTypeIdentifierKey
  */
-extern const CFStringRef kUTTypeIdentifierKey                        __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+extern const CFStringRef kUTTypeIdentifierKey                        API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 /*
  *  kUTTypeTagSpecificationKey
  */
-extern const CFStringRef kUTTypeTagSpecificationKey                  __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+extern const CFStringRef kUTTypeTagSpecificationKey                  API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 /*
  *  kUTTypeConformsToKey
  */
-extern const CFStringRef kUTTypeConformsToKey                        __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+extern const CFStringRef kUTTypeConformsToKey                        API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 /*
  *  kUTTypeDescriptionKey
  */
-extern const CFStringRef kUTTypeDescriptionKey                       __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+extern const CFStringRef kUTTypeDescriptionKey                       API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 /*
  *  kUTTypeIconFileKey
  */
-extern const CFStringRef kUTTypeIconFileKey                          __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+extern const CFStringRef kUTTypeIconFileKey                          API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 /*
  *  kUTTypeReferenceURLKey
  */
-extern const CFStringRef kUTTypeReferenceURLKey                      __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+extern const CFStringRef kUTTypeReferenceURLKey                      API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 /*
  *  kUTTypeVersionKey
  */
-extern const CFStringRef kUTTypeVersionKey                           __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+extern const CFStringRef kUTTypeVersionKey                           API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 
 
 /*
@@ -255,19 +255,19 @@
 /*
  *  kUTTagClassFilenameExtension
  */
-extern const CFStringRef kUTTagClassFilenameExtension                __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+extern const CFStringRef kUTTagClassFilenameExtension                API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 /*
  *  kUTTagClassMIMEType
  */
-extern const CFStringRef kUTTagClassMIMEType                         __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+extern const CFStringRef kUTTagClassMIMEType                         API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 /*
  *  kUTTagClassNSPboardType
  */
-extern const CFStringRef kUTTagClassNSPboardType                     __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_NA);
+extern const CFStringRef kUTTagClassNSPboardType                     API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
  *  kUTTagClassOSType
  */
-extern const CFStringRef kUTTagClassOSType                           __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_NA);
+extern const CFStringRef kUTTagClassOSType                           API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  UTTypeCreatePreferredIdentifierForTag()
@@ -317,7 +317,7 @@
 UTTypeCreatePreferredIdentifierForTag(
   CFStringRef              inTagClass,
   CFStringRef              inTag,
-  __nullable CFStringRef   inConformingToUTI)                        __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+  __nullable CFStringRef   inConformingToUTI)                        API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 
 
 
@@ -363,7 +363,7 @@
 UTTypeCreateAllIdentifiersForTag(
   CFStringRef              inTagClass,
   CFStringRef              inTag,
-  __nullable CFStringRef   inConformingToUTI)                        __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+  __nullable CFStringRef   inConformingToUTI)                        API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 
 
 
@@ -394,7 +394,7 @@
 extern __nullable CFStringRef
 UTTypeCopyPreferredTagWithClass(
   CFStringRef   inUTI,
-  CFStringRef   inTagClass)                                          __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+  CFStringRef   inTagClass)                                          API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 
 
 
@@ -419,7 +419,7 @@
 extern __nullable CFArrayRef
 UTTypeCopyAllTagsWithClass(
   CFStringRef   inUTI,
-  CFStringRef   inTagClass)                                          __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+  CFStringRef   inTagClass)                                          API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 
 
@@ -445,7 +445,7 @@
 extern Boolean 
 UTTypeEqual(
   CFStringRef   inUTI1,
-  CFStringRef   inUTI2)                                              __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+  CFStringRef   inUTI2)                                              API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 
 
 
@@ -471,7 +471,7 @@
 extern Boolean 
 UTTypeConformsTo(
   CFStringRef   inUTI,
-  CFStringRef   inConformsToUTI)                                     __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+  CFStringRef   inConformsToUTI)                                     API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 
 
 
@@ -493,7 +493,7 @@
  *    a localized string, or NULL of no type description is available
  */
 extern __nullable CFStringRef
-UTTypeCopyDescription(CFStringRef inUTI)                             __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+UTTypeCopyDescription(CFStringRef inUTI)                             API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 
 
 
@@ -514,7 +514,7 @@
  *    Whether or not the UTI is registered.
  */
 extern Boolean
-UTTypeIsDeclared(CFStringRef inUTI)                                  __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+UTTypeIsDeclared(CFStringRef inUTI)                                  API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 
 
@@ -533,7 +533,7 @@
  *    Whether or not the UTI is dynamic.
  */
 extern Boolean
-UTTypeIsDynamic(CFStringRef inUTI)                                   __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+UTTypeIsDynamic(CFStringRef inUTI)                                   API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 
 
@@ -558,7 +558,7 @@
  *    a tag declaration dictionary, or NULL if the type is not declared
  */
 extern __nullable CFDictionaryRef
-UTTypeCopyDeclaration(CFStringRef inUTI)                             __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+UTTypeCopyDeclaration(CFStringRef inUTI)                             API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 
 
 
@@ -581,7 +581,7 @@
  *    a URL, or NULL if the bundle cannot be located.
  */
 extern __nullable CFURLRef
-UTTypeCopyDeclaringBundleURL(CFStringRef inUTI)                      __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_3_0);
+UTTypeCopyDeclaringBundleURL(CFStringRef inUTI)                      API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 
 
 
@@ -604,7 +604,7 @@
  *    a new CFString representing the OSType
  */
 extern CFStringRef
-UTCreateStringForOSType(OSType inOSType)                             __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_NA);
+UTCreateStringForOSType(OSType inOSType)                             API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -628,7 +628,7 @@
  *    a valid encoding of an OSType
  */
 extern OSType 
-UTGetOSTypeFromString(CFStringRef inString)                          __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_NA);
+UTGetOSTypeFromString(CFStringRef inString)                          API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 

```