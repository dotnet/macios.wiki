#Metadata.framework

``` diff
diff -ruN /tmp/59329-18111/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDImporter.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDImporter.h
--- /tmp/59329-18111/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDImporter.h	2019-06-05 16:02:18.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDImporter.h	2019-05-28 17:37:04.000000000 -0700
@@ -1,8 +1,6 @@
-/**
- *      filename: MDImporter.h
- *      created : Thu Apr  8 13:33:00 2004
- *      LastEditDate Was "Thu Jul  7 14:09:31 2005"
- *
+/*
+ *       MDImporter.h
+ *       Copyright (c) 2004-2019, Apple Inc. All rights reserved.
  */
 
 /*!
@@ -16,9 +14,10 @@
 #if !defined(__MDIMPORTER__)
 #define __MDIMPORTER__ 1
 
+#include <CoreFoundation/CoreFoundation.h>
+
 #if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_4
 
-#include <CoreFoundation/CoreFoundation.h>
 #include <Metadata/MDItem.h>
 
 #if defined(__cplusplus)
@@ -136,5 +135,6 @@
 }
 #endif
 
-#endif
-#endif
+#endif /* MAC_OS_X_VERSION_MAX_ALLOWED */
+
+#endif /* __MDIMPORTER__ */
diff -ruN /tmp/59329-18111/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDItem.h
--- /tmp/59329-18111/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDItem.h	2019-06-05 16:02:18.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDItem.h	2019-05-28 17:37:04.000000000 -0700
@@ -1,5 +1,5 @@
 /*      MDItem.h
-        Copyright (c) 2003-2010, Apple Inc. All rights reserved.
+        Copyright (c) 2003-2019, Apple Inc. All rights reserved.
 */
 
 /*!
@@ -30,12 +30,9 @@
 #if !defined(__MDITEM__)
 #define __MDITEM__ 1
 
-#if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_4
+#include <CoreFoundation/CoreFoundation.h>
 
-#include <CoreFoundation/CFString.h>
-#include <CoreFoundation/CFDictionary.h>
-#include <CoreFoundation/CFArray.h>
-#include <CoreFoundation/CFURL.h>
+#if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_4
 
 #if !defined(MD_EXPORT)
         #if defined(macintosh) && defined(__MWERKS__)
@@ -43,8 +40,8 @@
         #else
                 #define MD_EXPORT extern
         #endif
-        #define MD_AVAIL AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER
-        #define MD_AVAIL_LEOPARD AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER
+        #define MD_AVAIL API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( ios, tvos, watchos )
+        #define MD_AVAIL_LEOPARD API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos )
         #if defined(__cplusplus)
                 #define MD_BEGIN_C_DECLS extern "C" {
                 #define MD_END_C_DECLS   }
@@ -101,7 +98,7 @@
  may not be uniqued. Use CFEqual() to compare them.]]
  @result An MDItemRef, or NULL on failure.
  */
-MD_EXPORT MDItemRef MDItemCreateWithURL(CFAllocatorRef allocator, CFURLRef url) AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+MD_EXPORT MDItemRef MDItemCreateWithURL(CFAllocatorRef allocator, CFURLRef url) API_AVAILABLE( macos(10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @function MDItemsCreateWithURLs
@@ -112,7 +109,7 @@
  @param urls A CFArray of urls to the file for which to create the MDItem.
  @result A CFArrayRef of MDItemRefs, or NULL on failure. Missing items will have kCFNull entries in the result array.
  */
-MD_EXPORT CFArrayRef MDItemsCreateWithURLs(CFAllocatorRef allocator, CFArrayRef urls) AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+MD_EXPORT CFArrayRef MDItemsCreateWithURLs(CFAllocatorRef allocator, CFArrayRef urls) API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
         @function MDItemCopyAttribute
@@ -170,7 +167,7 @@
   if the item is not accessible, or a CFArray of attribute values. 
   If an attribute is not available, there will be a kCFNull in its slot in the nested array.
  */
-MD_EXPORT CFArrayRef MDItemsCopyAttributes(CFArrayRef items, CFArrayRef names) AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+MD_EXPORT CFArrayRef MDItemsCopyAttributes(CFArrayRef items, CFArrayRef names) API_AVAILABLE( macos(10.12) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /* List of well-known attributes */
 
@@ -463,23 +460,23 @@
 MD_EXPORT const CFStringRef     kMDItemTitle MD_AVAIL;                     // CFString
 MD_EXPORT const CFStringRef     kMDItemAuthors MD_AVAIL;                   // CFArray of CFString
 MD_EXPORT const CFStringRef     kMDItemEditors MD_AVAIL_LEOPARD;           // CFArray of CFString
-MD_EXPORT const CFStringRef     kMDItemParticipants AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER; // CFArray of CFString
+MD_EXPORT const CFStringRef     kMDItemParticipants API_AVAILABLE( macos(10.6) ) API_UNAVAILABLE( ios, tvos, watchos ); // CFArray of CFString
 MD_EXPORT const CFStringRef     kMDItemProjects MD_AVAIL;                  // CFArray of CFString
-MD_EXPORT const CFStringRef     kMDItemDownloadedDate AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER; // CFDate
+MD_EXPORT const CFStringRef     kMDItemDownloadedDate API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos ); // CFDate
 MD_EXPORT const CFStringRef     kMDItemWhereFroms MD_AVAIL;                // CFArray of CFString
 MD_EXPORT const CFStringRef     kMDItemComment MD_AVAIL;                   // CFString
 MD_EXPORT const CFStringRef     kMDItemCopyright MD_AVAIL;                 // CFString
 MD_EXPORT const CFStringRef     kMDItemLastUsedDate MD_AVAIL;              // CFDate
 MD_EXPORT const CFStringRef     kMDItemContentCreationDate MD_AVAIL;       // CFDate
 MD_EXPORT const CFStringRef     kMDItemContentModificationDate MD_AVAIL;   // CFDate
-MD_EXPORT const CFStringRef     kMDItemDateAdded AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER; // CFDate
+MD_EXPORT const CFStringRef     kMDItemDateAdded API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos ); // CFDate
 MD_EXPORT const CFStringRef     kMDItemDurationSeconds MD_AVAIL;           // CFNumber
 MD_EXPORT const CFStringRef     kMDItemContactKeywords MD_AVAIL;           // CFArray of CFString
 MD_EXPORT const CFStringRef     kMDItemVersion MD_AVAIL;                   // CFString
 
 MD_EXPORT const CFStringRef     kMDItemPixelHeight MD_AVAIL;               // CFNumber
 MD_EXPORT const CFStringRef     kMDItemPixelWidth MD_AVAIL;                // CFNumber
-MD_EXPORT const CFStringRef     kMDItemPixelCount AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER; // CFNumber
+MD_EXPORT const CFStringRef     kMDItemPixelCount API_AVAILABLE( macos(10.6) ) API_UNAVAILABLE( ios, tvos, watchos ); // CFNumber
 MD_EXPORT const CFStringRef     kMDItemColorSpace MD_AVAIL;                // CFString
 MD_EXPORT const CFStringRef     kMDItemBitsPerSample MD_AVAIL;             // CFNumber
 MD_EXPORT const CFStringRef     kMDItemFlashOnOff MD_AVAIL;                // CFBoolean
@@ -498,9 +495,9 @@
 MD_EXPORT const CFStringRef     kMDItemExposureTimeSeconds MD_AVAIL;       // CFNumber
 MD_EXPORT const CFStringRef     kMDItemEXIFVersion MD_AVAIL;               // CFString
 
-MD_EXPORT const CFStringRef kMDItemCameraOwner AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;       // CFString
-MD_EXPORT const CFStringRef kMDItemFocalLength35mm AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;   // CFNumber
-MD_EXPORT const CFStringRef kMDItemLensModel AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;         // CFString
+MD_EXPORT const CFStringRef kMDItemCameraOwner API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );       // CFString
+MD_EXPORT const CFStringRef kMDItemFocalLength35mm API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );   // CFNumber
+MD_EXPORT const CFStringRef kMDItemLensModel API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );         // CFString
 
 MD_EXPORT const CFStringRef     kMDItemEXIFGPSVersion MD_AVAIL_LEOPARD;    // CFString
 MD_EXPORT const CFStringRef     kMDItemAltitude MD_AVAIL_LEOPARD;          // CFNumber
@@ -510,20 +507,20 @@
 MD_EXPORT const CFStringRef     kMDItemTimestamp MD_AVAIL_LEOPARD;         // CFDate
 MD_EXPORT const CFStringRef     kMDItemGPSTrack MD_AVAIL_LEOPARD;          // CFNumber
 MD_EXPORT const CFStringRef     kMDItemImageDirection MD_AVAIL_LEOPARD;    // CFNumber
-MD_EXPORT const CFStringRef     kMDItemNamedLocation AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER; // CFString
+MD_EXPORT const CFStringRef     kMDItemNamedLocation API_AVAILABLE( macos(10.6) ) API_UNAVAILABLE( ios, tvos, watchos ); // CFString
 
-MD_EXPORT const CFStringRef kMDItemGPSStatus AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;             // CFString
-MD_EXPORT const CFStringRef kMDItemGPSMeasureMode AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;        // CFString
-MD_EXPORT const CFStringRef kMDItemGPSDOP AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;                // CFNumber
-MD_EXPORT const CFStringRef kMDItemGPSMapDatum AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;           // CFString
-MD_EXPORT const CFStringRef kMDItemGPSDestLatitude AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;       // CFNumber
-MD_EXPORT const CFStringRef kMDItemGPSDestLongitude AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;      // CFNumber
-MD_EXPORT const CFStringRef kMDItemGPSDestBearing AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;        // CFNumber
-MD_EXPORT const CFStringRef kMDItemGPSDestDistance AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;       // CFNumber
-MD_EXPORT const CFStringRef kMDItemGPSProcessingMethod AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;   // CFString
-MD_EXPORT const CFStringRef kMDItemGPSAreaInformation AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;    // CFString
-MD_EXPORT const CFStringRef kMDItemGPSDateStamp AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;          // CFDate
-MD_EXPORT const CFStringRef kMDItemGPSDifferental AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;        // CFNumber
+MD_EXPORT const CFStringRef kMDItemGPSStatus API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );             // CFString
+MD_EXPORT const CFStringRef kMDItemGPSMeasureMode API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );        // CFString
+MD_EXPORT const CFStringRef kMDItemGPSDOP API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );                // CFNumber
+MD_EXPORT const CFStringRef kMDItemGPSMapDatum API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );           // CFString
+MD_EXPORT const CFStringRef kMDItemGPSDestLatitude API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );       // CFNumber
+MD_EXPORT const CFStringRef kMDItemGPSDestLongitude API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );      // CFNumber
+MD_EXPORT const CFStringRef kMDItemGPSDestBearing API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );        // CFNumber
+MD_EXPORT const CFStringRef kMDItemGPSDestDistance API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );       // CFNumber
+MD_EXPORT const CFStringRef kMDItemGPSProcessingMethod API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );   // CFString
+MD_EXPORT const CFStringRef kMDItemGPSAreaInformation API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );    // CFString
+MD_EXPORT const CFStringRef kMDItemGPSDateStamp API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );          // CFDate
+MD_EXPORT const CFStringRef kMDItemGPSDifferental API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );        // CFNumber
 
 MD_EXPORT const CFStringRef     kMDItemCodecs MD_AVAIL;                    // CFArray of CFString
 MD_EXPORT const CFStringRef     kMDItemMediaTypes MD_AVAIL;                // CFArray of CFString
@@ -623,9 +620,9 @@
 MD_EXPORT const CFStringRef     kMDItemFSContentChangeDate MD_AVAIL;     // CFDate
 MD_EXPORT const CFStringRef     kMDItemFSOwnerUserID MD_AVAIL;           // CFNumber
 MD_EXPORT const CFStringRef     kMDItemFSOwnerGroupID MD_AVAIL;          // CFNumber
-MD_EXPORT const CFStringRef     kMDItemFSExists AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER_BUT_DEPRECATED;
-MD_EXPORT const CFStringRef     kMDItemFSIsReadable AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER_BUT_DEPRECATED;
-MD_EXPORT const CFStringRef     kMDItemFSIsWriteable AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER_BUT_DEPRECATED;
+MD_EXPORT const CFStringRef     kMDItemFSExists API_DEPRECATED("No longer supported", macos(10.4, 10.4)) API_UNAVAILABLE( ios, tvos, watchos );
+MD_EXPORT const CFStringRef     kMDItemFSIsReadable API_DEPRECATED("No longer supported", macos(10.4, 10.4)) API_UNAVAILABLE( ios, tvos, watchos );
+MD_EXPORT const CFStringRef     kMDItemFSIsWriteable API_DEPRECATED("No longer supported", macos(10.4, 10.4)) API_UNAVAILABLE( ios, tvos, watchos );
 MD_EXPORT const CFStringRef     kMDItemFSHasCustomIcon MD_AVAIL;         // CFBoolean
 MD_EXPORT const CFStringRef     kMDItemFSIsExtensionHidden MD_AVAIL;     // CFBoolean
 MD_EXPORT const CFStringRef     kMDItemFSIsStationery MD_AVAIL;          // CFBoolean
@@ -633,7 +630,7 @@
 MD_EXPORT const CFStringRef     kMDItemFSLabel MD_AVAIL;                 // CFNumber
 MD_EXPORT const CFStringRef     kMDItemFSNodeCount MD_AVAIL;             // CFNumber
 
-MD_EXPORT const CFStringRef     kMDItemHTMLContent AVAILABLE_MAC_OS_X_VERSION_10_11_AND_LATER;      // a Write-Only CFString
+MD_EXPORT const CFStringRef     kMDItemHTMLContent API_AVAILABLE( macos(10.11) ) API_UNAVAILABLE( ios, tvos, watchos );      // a Write-Only CFString
 MD_EXPORT const CFStringRef     kMDItemTextContent MD_AVAIL;             // a Write-Only CFString
 
 /*!
@@ -929,7 +926,7 @@
 MD_EXPORT const CFStringRef    kMDItemMusicalInstrumentName MD_AVAIL;            // CFString
 
 MD_EXPORT const CFStringRef    kMDItemCFBundleIdentifier MD_AVAIL_LEOPARD;       // CFString
-MD_EXPORT const CFStringRef    kMDItemSupportFileType AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER_BUT_DEPRECATED;          // CFArray of CFStrings
+MD_EXPORT const CFStringRef    kMDItemSupportFileType API_DEPRECATED("No longer supported", macos(10.5, 10.5)) API_UNAVAILABLE( ios, tvos, watchos );          // CFArray of CFStrings
 
 /*!
         @const kMDItemInformation
@@ -992,21 +989,21 @@
 MD_EXPORT const CFStringRef    kMDItemOriginalSource MD_AVAIL_LEOPARD;           // CFString
 MD_EXPORT const CFStringRef    kMDItemAuthorEmailAddresses MD_AVAIL_LEOPARD;     // CFArray of CFString
 MD_EXPORT const CFStringRef    kMDItemRecipientEmailAddresses MD_AVAIL_LEOPARD;  // CFArray of CFString
-MD_EXPORT const CFStringRef    kMDItemAuthorAddresses AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;     // CFArray of CFString
-MD_EXPORT const CFStringRef    kMDItemRecipientAddresses AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;  // CFArray of CFString
+MD_EXPORT const CFStringRef    kMDItemAuthorAddresses API_AVAILABLE( macos(10.6) ) API_UNAVAILABLE( ios, tvos, watchos );     // CFArray of CFString
+MD_EXPORT const CFStringRef    kMDItemRecipientAddresses API_AVAILABLE( macos(10.6) ) API_UNAVAILABLE( ios, tvos, watchos );  // CFArray of CFString
 MD_EXPORT const CFStringRef    kMDItemURL MD_AVAIL_LEOPARD;                      // CFString
 
-MD_EXPORT const CFStringRef    kMDItemLabelIcon AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER_BUT_DEPRECATED;
-MD_EXPORT const CFStringRef    kMDItemLabelID AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER_BUT_DEPRECATED;
-MD_EXPORT const CFStringRef    kMDItemLabelKind AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER_BUT_DEPRECATED;
-MD_EXPORT const CFStringRef    kMDItemLabelUUID AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER_BUT_DEPRECATED;
-
-MD_EXPORT const CFStringRef    kMDItemIsLikelyJunk AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER; // CFBoolean
-MD_EXPORT const CFStringRef    kMDItemExecutableArchitectures AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER; // CFArray of CFString
-MD_EXPORT const CFStringRef    kMDItemExecutablePlatform AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER; // CFString
-MD_EXPORT const CFStringRef    kMDItemApplicationCategories AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER; // CFArray of CFString
+MD_EXPORT const CFStringRef    kMDItemLabelIcon API_DEPRECATED("No longer supported", macos(10.7, 10.7)) API_UNAVAILABLE( ios, tvos, watchos );
+MD_EXPORT const CFStringRef    kMDItemLabelID API_DEPRECATED("No longer supported", macos(10.7, 10.7)) API_UNAVAILABLE( ios, tvos, watchos );
+MD_EXPORT const CFStringRef    kMDItemLabelKind API_DEPRECATED("No longer supported", macos(10.7, 10.7)) API_UNAVAILABLE( ios, tvos, watchos );
+MD_EXPORT const CFStringRef    kMDItemLabelUUID API_DEPRECATED("No longer supported", macos(10.7, 10.7)) API_UNAVAILABLE( ios, tvos, watchos );
+
+MD_EXPORT const CFStringRef    kMDItemIsLikelyJunk API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos ); // CFBoolean
+MD_EXPORT const CFStringRef    kMDItemExecutableArchitectures API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos ); // CFArray of CFString
+MD_EXPORT const CFStringRef    kMDItemExecutablePlatform API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos ); // CFString
+MD_EXPORT const CFStringRef    kMDItemApplicationCategories API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos ); // CFArray of CFString
 
-MD_EXPORT const CFStringRef    kMDItemIsApplicationManaged AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER; // CFBoolean
+MD_EXPORT const CFStringRef    kMDItemIsApplicationManaged API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos ); // CFBoolean
 
 MD_END_C_DECLS
 
@@ -1025,4 +1022,3 @@
 #endif /* MAC_OS_X_VERSION_MAX_ALLOWED */
 
 #endif /* __MDITEM__ */
-
diff -ruN /tmp/59329-18111/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDLabel.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDLabel.h
--- /tmp/59329-18111/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDLabel.h	2019-06-05 16:02:18.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDLabel.h	2019-05-28 17:37:04.000000000 -0700
@@ -1,27 +1,25 @@
 /*
- *  MDLabel.h
- *  Matador
- *
- *  Created by Kaelin Colclasure on 10/31/09.
- *  Copyright © 2009-2010 Apple Inc. All rights reserved.
- *
+ *       MDLabel.h
+ *       Copyright (c) 2009-2019, Apple Inc. All rights reserved.
  */
 
-#pragma once
-#ifndef MDLABEL_H
-#define MDLABEL_H
-
 /*!
  @header MDLabel
  @abstract An MDLabelRef represents a label which may be applied to a file for searches.
 */
 
+#if !defined(__MDLABEL__)
+#define __MDLABEL__ 1
+
+#include <CoreFoundation/CoreFoundation.h>
+
+#include <CoreFoundation/CoreFoundation.h>
+
+#if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_7
+
 #include <Metadata/MDItem.h>
 #include <Metadata/MDQuery.h>
 
-#include <CoreFoundation/CFArray.h>
-#include <CoreFoundation/CFUUID.h>
-
 CF_IMPLICIT_BRIDGING_ENABLED
 MD_BEGIN_C_DECLS
 
@@ -32,7 +30,7 @@
 typedef struct __MDLabel * MDLabelRef;
 
 MD_EXPORT CFTypeID MDLabelGetTypeID(void)
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /* MDItem API additions for Labels */
 
@@ -43,7 +41,7 @@
  @result A CFArrayRef containing MDLabelRefs for the labels set on the item, or NULL on failure.
  */
 MD_EXPORT CFArrayRef MDItemCopyLabels(MDItemRef item)
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @function MDItemSetLabel
@@ -53,7 +51,7 @@
  @result True if the label was successfully set on the item, false otherwise.
  */
 MD_EXPORT Boolean MDItemSetLabel(MDItemRef item, MDLabelRef label)
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @function MDItemRemoveLabel
@@ -63,7 +61,7 @@
  @result True if the label was successfully removed from the item, false otherwise.
  */
 MD_EXPORT Boolean MDItemRemoveLabel(MDItemRef item, MDLabelRef label)
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @typedef MDLabelDomain
@@ -89,7 +87,7 @@
                                    CFStringRef displayName,
                                    CFStringRef kind,
                                    MDLabelDomain domain)
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @function MDLabelCopyAttribute
@@ -100,7 +98,7 @@
  */
 MD_EXPORT CFTypeRef MDLabelCopyAttribute(MDLabelRef label,
                                          CFStringRef name)
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @function MDLabelCopyAttributeName
@@ -109,7 +107,7 @@
  @result A CFStringRef, or NULL on failure.
  */
 MD_EXPORT CFStringRef MDLabelCopyAttributeName(MDLabelRef label)
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @function MDLabelDelete
@@ -118,7 +116,7 @@
  @result True if a label definition or override was successfully deleted.
  */
 MD_EXPORT Boolean MDLabelDelete(MDLabelRef label)
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @function MDLabelSetAttributes
@@ -129,7 +127,7 @@
  */
 MD_EXPORT Boolean MDLabelSetAttributes(MDLabelRef label,
                                        CFDictionaryRef attrs)
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @function MDCopyLabelKinds
@@ -137,7 +135,7 @@
  @result A CFArrayRef containing all of the label kind strings, or NULL on failure.
  */
 MD_EXPORT CFArrayRef MDCopyLabelKinds(void)
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @function MDCopyLabelsMatchingExpression
@@ -146,7 +144,7 @@
  @result A CFArrayRef containing all of the matching labels, or NULL on failure.
  */
 MD_EXPORT CFArrayRef MDCopyLabelsMatchingExpression(CFStringRef simpleQueryString)
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @function MDCopyLabelsWithKind
@@ -155,7 +153,7 @@
  @result A CFArrayRef containing all of the labels with the specified kind string, or NULL on failure.
  */
 MD_EXPORT CFArrayRef MDCopyLabelsWithKind(CFStringRef kind)
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @function MDCopyLabelWithUUID
@@ -164,7 +162,7 @@
  @result An MDLabelRef, or NULL on failure.
  */
 MD_EXPORT MDLabelRef MDCopyLabelWithUUID(CFUUIDRef labelUUID)
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @constant kMDLabelBundleURL
@@ -208,34 +206,34 @@
  Type is a CFString. This attribute is read-only.
  */
 MD_EXPORT CFStringRef kMDLabelBundleURL                    // CFURL
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 MD_EXPORT CFStringRef kMDLabelContentChangeDate            // CFDate
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 MD_EXPORT CFStringRef kMDLabelDisplayName                  // CFString
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 MD_EXPORT CFStringRef kMDLabelIconData                     // CFData (kUTTypeAppleICNS)
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 MD_EXPORT CFStringRef kMDLabelIconUUID                     // CFUUID
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 MD_EXPORT CFStringRef kMDLabelIsMutuallyExclusiveSetMember // CFBoolean
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 MD_EXPORT CFStringRef kMDLabelKind                         // CFString
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 MD_EXPORT CFStringRef kMDLabelSetsFinderColor              // CFNumber (0 - 7)
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 MD_EXPORT CFStringRef kMDLabelUUID                         // CFUUID
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 MD_EXPORT CFStringRef kMDLabelVisibility                   // CFString
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @constant kMDLabelKindIsMutuallyExclusiveSetKey
@@ -247,38 +245,41 @@
  The value is a CFString constant, either "Public" (kMDPublicVisibility) or "Private" (kMDPrivateVisibility).
  */
 MD_EXPORT CFStringRef kMDLabelKindIsMutuallyExclusiveSetKey // Boolean
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 MD_EXPORT CFStringRef kMDLabelKindVisibilityKey             // "Private" (the default) or "Public"
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 MD_EXPORT CFStringRef kMDPrivateVisibility                  // "Private"
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 MD_EXPORT CFStringRef kMDPublicVisibility                   // "Public"
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @constant kMDLabelAddedNotification
  @abstract The name of the notification sent when a label has been added. The notification object is the subject MDLabelRef. All label notifications are distributed to processes owned by the same uid that have initialized the Metadata framework label APIs.
  */
 MD_EXPORT const CFStringRef kMDLabelAddedNotification
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @constant kMDLabelChangedNotification
  @abstract The name of the notification sent when a label has been changed. The notification object is the subject MDLabelRef. The label's new attributes can be retrieved using MDLabelCopyAttribute().
  */
 MD_EXPORT const CFStringRef kMDLabelChangedNotification
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @constant kMDLabelRemovedNotification
  @abstract The name of the notification sent when a label has been deleted. The notification object is the subject MDLabelRef. The label's kMDLabelIconUUID, kMDLabelKind, kMDLabelKindBundleURL and kMDLabelUUID attributes can still be retrieved using MDLabelCopyAttribute(), and the label may still be passed to MDLabelCopyAttributeName().
  */
 MD_EXPORT const CFStringRef kMDLabelRemovedNotification
-AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 MD_END_C_DECLS
 CF_IMPLICIT_BRIDGING_DISABLED
-#endif
+
+#endif /* MAC_OS_X_VERSION_MAX_ALLOWED */
+
+#endif /* __MDLABEL__ */
diff -ruN /tmp/59329-18111/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDQuery.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDQuery.h
--- /tmp/59329-18111/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDQuery.h	2019-06-05 16:02:18.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDQuery.h	2019-05-28 17:37:04.000000000 -0700
@@ -1,6 +1,7 @@
-/*      MDQuery.h
-        Copyright (c) 2003-2005, Apple Inc. All rights reserved.
-*/
+/*
+ *       MDQuery.h
+ *       Copyright (c) 2003-2019, Apple Inc. All rights reserved.
+ */
 
 /*!
         @header MDQuery
@@ -63,15 +64,11 @@
 #if !defined(__MDQUERY__)
 #define __MDQUERY__ 1
 
+#include <CoreFoundation/CoreFoundation.h>
+
 #if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_4
 
-#include <sys/types.h>
-#include <CoreFoundation/CFString.h>
-#include <CoreFoundation/CFDictionary.h>
-#include <CoreFoundation/CFArray.h>
-#include <CoreFoundation/CFRunLoop.h>
 #include <Metadata/MDItem.h>
-#include <dispatch/dispatch.h>
 
 CF_IMPLICIT_BRIDGING_ENABLED
 MD_BEGIN_C_DECLS
@@ -179,7 +176,7 @@
                 increases the memory usage of an MDQuery. The attribute
                 names are CFStrings.
         @param sortingAttrs An optional array of attribute names. The
-                query will results of the query based on the values of
+                query will sort results of the query based on the values of
                 these attributes. The first name in the array is used as
                 the primary sort key, the second as the secondary key, and
                 so on. The comparison of like-typed values is a simple,
@@ -235,7 +232,7 @@
 										   CFStringRef queryString,
 										   CFArrayRef valueListAttrs,
 										   CFArrayRef sortingAttrs,
-										   CFArrayRef items) AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+										   CFArrayRef items) API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*!
@@ -532,7 +529,7 @@
 	@param queue The dispatch queue on which results should be delivered.
  */
 
-MD_EXPORT void MDQuerySetDispatchQueue(MDQueryRef query, dispatch_queue_t queue) AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+MD_EXPORT void MDQuerySetDispatchQueue(MDQueryRef query, dispatch_queue_t queue) API_AVAILABLE( macos(10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
         @function MDQueryExecute
@@ -745,7 +742,7 @@
   are CFStrings
  @result A boolean, true on success, false on failure.
  */
-MD_EXPORT Boolean MDQuerySetSortOrder(MDQueryRef query, CFArrayRef sortingAttrs) AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+MD_EXPORT Boolean MDQuerySetSortOrder(MDQueryRef query, CFArrayRef sortingAttrs) API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!   
  @enum MDQuerySortOptionFlags
@@ -765,7 +762,7 @@
  @param flags A uint32_t containing MDQuerySortOptionFlags to be applied to the attibute
  @result A boolean, true on success, false on failure.
  */
-MD_EXPORT Boolean MDQuerySetSortOptionFlagsForAttribute(MDQueryRef query, CFStringRef fieldName, uint32_t flags) AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+MD_EXPORT Boolean MDQuerySetSortOptionFlagsForAttribute(MDQueryRef query, CFStringRef fieldName, uint32_t flags) API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @function MDQueryGetSortOptionFlagsForAttribute
@@ -774,7 +771,7 @@
  @param fieldName The attribute name for which sort option flags are to be fetched.  
  @result A uint32_t, with MDQuerySortOptionFlags set for the attribute.
  */
-MD_EXPORT uint32_t MDQueryGetSortOptionFlagsForAttribute(MDQueryRef query, CFStringRef fieldName) AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+MD_EXPORT uint32_t MDQueryGetSortOptionFlagsForAttribute(MDQueryRef query, CFStringRef fieldName) API_AVAILABLE( macos(10.7) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*!
@@ -862,7 +859,7 @@
 */
 
 #ifdef __BLOCKS__
-MD_EXPORT void MDQuerySetSortComparatorBlock(MDQueryRef query, CFComparisonResult (^comparator)(const CFTypeRef attrs1[], const CFTypeRef attrs2[])) AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+MD_EXPORT void MDQuerySetSortComparatorBlock(MDQueryRef query, CFComparisonResult (^comparator)(const CFTypeRef attrs1[], const CFTypeRef attrs2[])) API_AVAILABLE( macos(10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 #endif
 
 /*!
@@ -1031,7 +1028,7 @@
  that the search should be restricted to indexed, locally mounted volumes and
  indexed user mounted remote volumes, plus the user's home directory.
  */
-MD_EXPORT const CFStringRef kMDQueryScopeAllIndexed AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+MD_EXPORT const CFStringRef kMDQueryScopeAllIndexed API_AVAILABLE( macos(10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @constant kMDQueryScopeComputerIndexed
@@ -1039,14 +1036,14 @@
  that the search should be restricted to indexed, locally mounted volumes, plus the user's
  home directory (which may be on a remote volume).
  */
-MD_EXPORT const CFStringRef kMDQueryScopeComputerIndexed AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+MD_EXPORT const CFStringRef kMDQueryScopeComputerIndexed API_AVAILABLE( macos(10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @constant kMDQueryScopeNetworkIndexed
  A constant, which can be passed in the scopeDirectories array, to specify
  that the search should include indexed user mounted remote volumes.
  */
-MD_EXPORT const CFStringRef kMDQueryScopeNetworkIndexed AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+MD_EXPORT const CFStringRef kMDQueryScopeNetworkIndexed API_AVAILABLE( macos(10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*!
  @function MDQuerySetMaxCount
diff -ruN /tmp/59329-18111/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDSchema.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDSchema.h
--- /tmp/59329-18111/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDSchema.h	2019-06-05 16:02:18.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/Metadata.framework/Headers/MDSchema.h	2019-05-28 17:37:04.000000000 -0700
@@ -1,6 +1,7 @@
-/*	MDSchema.h
-	Copyright (c) 2003-2004, Apple Inc. All rights reserved.
-*/
+/*
+ *       MDSchema.h
+ *       Copyright (c) 2003-2019, Apple Inc. All rights reserved.
+ */
 
 /*!
 	@header MDSchema
@@ -13,9 +14,10 @@
 #if !defined(__MDSCHEMA__)
 #define __MDSCHEMA__ 1
 
+#include <CoreFoundation/CoreFoundation.h>
+
 #if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_4
-#include <CoreFoundation/CFString.h>
-#include <CoreFoundation/CFDictionary.h>
+
 #include <Metadata/MDItem.h>
 
 CF_IMPLICIT_BRIDGING_ENABLED
@@ -92,6 +94,7 @@
 
 MD_END_C_DECLS
 CF_IMPLICIT_BRIDGING_DISABLED
+
 #endif /* MAC_OS_X_VERSION_MAX_ALLOWED */
-#endif /* __MDSCHEMA__ */
 
+#endif /* __MDSCHEMA__ */
diff -ruN /tmp/59329-18111/CoreServices.framework/Frameworks/Metadata.framework/Headers/Metadata.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/Metadata.framework/Headers/Metadata.h
--- /tmp/59329-18111/CoreServices.framework/Frameworks/Metadata.framework/Headers/Metadata.h	2019-06-05 16:02:18.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/Metadata.framework/Headers/Metadata.h	2019-05-28 17:37:04.000000000 -0700
@@ -1,16 +1,15 @@
 /*
  *       Metadata.h
- *       Copyright (c) 2003-2004, Apple Inc. All rights reserved.
+ *       Copyright (c) 2003-2019, Apple Inc. All rights reserved.
  */
 
 #if !defined(__METADATA_METADATA__)
 #define __METADATA_METADATA__ 1
 
-#include <CoreFoundation/CoreFoundation.h>
 #include <Metadata/MDItem.h>
 #include <Metadata/MDLabel.h>
 #include <Metadata/MDQuery.h>
 #include <Metadata/MDSchema.h>
 #include <Metadata/MDImporter.h>
 
-#endif
+#endif /* __METADATA_METADATA__ */

```