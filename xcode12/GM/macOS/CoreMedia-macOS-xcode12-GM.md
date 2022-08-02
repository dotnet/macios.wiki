#CoreMedia.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h	2020-08-13 13:17:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h	2020-08-10 13:40:34.000000000 -0400
@@ -14,22 +14,6 @@
 #include <Availability.h>
 #include <AvailabilityMacros.h>
 
-// HLS Tools builds with 10.14.4 and TARGET_OS_MACCATALYST is defined, but the rest of the code has switched to TARGET_OS_MACCATALYST, so define TARGET_OS_MACCATALYST
-// Remove this once HLS Tools starts using 10.15.  See rdar://problem/58379699
-#ifndef TARGET_OS_MACCATALYST
-#define TARGET_OS_MACCATALYST TARGET_OS_MACCATALYST
-#endif
-
-// Pre-10.16, weak import
-#ifndef __AVAILABILITY_INTERNAL__MAC_10_16
-#define __AVAILABILITY_INTERNAL__MAC_10_16 __AVAILABILITY_INTERNAL_WEAK_IMPORT
-#endif
-
-// Pre- iOS 14.0 weak import
-#ifndef __AVAILABILITY_INTERNAL__IPHONE_14_0
-#define __AVAILABILITY_INTERNAL__IPHONE_14_0 __AVAILABILITY_INTERNAL_WEAK_IMPORT
-#endif
-
 // Pre-10.15, weak import
 #ifndef __AVAILABILITY_INTERNAL__MAC_10_15
 #define __AVAILABILITY_INTERNAL__MAC_10_15 __AVAILABILITY_INTERNAL_WEAK_IMPORT
@@ -61,7 +45,6 @@
 #endif
 
 
-
 // Pre-10.13, weak import
 #ifndef __AVAILABILITY_INTERNAL__MAC_10_13
 #define __AVAILABILITY_INTERNAL__MAC_10_13 __AVAILABILITY_INTERNAL_WEAK_IMPORT
@@ -240,9 +223,6 @@
 	#define COREMEDIA_DECLARE_RETURNS_RETAINED_ON_PARAMETERS COREMEDIA_TRUE
 	#define COREMEDIA_DECLARE_RETURNS_NOT_RETAINED_ON_PARAMETERS COREMEDIA_TRUE
 #endif
-#if __has_feature(attribute_ns_returns_retained)
-	#define COREMEDIA_DECLARE_RETURNS_RETAINED_BLOCK COREMEDIA_TRUE
-#endif
 #if __has_feature(attribute_cf_consumed)
 	#define COREMEDIA_DECLARE_RELEASES_ARGUMENT COREMEDIA_TRUE
 #endif
@@ -273,10 +253,6 @@
 #define COREMEDIA_DECLARE_RETURNS_NOT_RETAINED_ON_PARAMETERS COREMEDIA_FALSE
 #endif
 
-#ifndef COREMEDIA_DECLARE_RETURNS_RETAINED_BLOCK
-#define COREMEDIA_DECLARE_RETURNS_RETAINED_BLOCK COREMEDIA_FALSE
-#endif
-
 #ifndef COREMEDIA_DECLARE_RELEASES_ARGUMENT
 #define COREMEDIA_DECLARE_RELEASES_ARGUMENT COREMEDIA_FALSE
 #endif
@@ -302,8 +278,7 @@
 #else
 #define CM_BRIDGED_TYPE(type)
 #endif
-
-// Marks functions returning a CoreFoundation object that the caller is responsible for releasing. Blocks are Objective-C objects and functions returning them use CM_RETURNS_RETAINED_BLOCK instead.
+	
 #if COREMEDIA_DECLARE_RETURNS_RETAINED
 #define CM_RETURNS_RETAINED		CF_RETURNS_RETAINED
 #else
@@ -322,13 +297,6 @@
 #define CM_RETURNS_NOT_RETAINED_PARAMETER
 #endif
 
-// Marks functions returning a block that the caller is responsible for releasing.
-#if COREMEDIA_DECLARE_RETURNS_RETAINED_BLOCK
-#define CM_RETURNS_RETAINED_BLOCK		DISPATCH_RETURNS_RETAINED_BLOCK
-#else
-#define CM_RETURNS_RETAINED_BLOCK
-#endif
-
 #if COREMEDIA_DECLARE_RELEASES_ARGUMENT	// Marks function arguments which are released by the callee
 	#define CM_RELEASES_ARGUMENT CF_RELEASES_ARGUMENT
 #else
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h	2020-08-21 12:56:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h	2020-08-10 13:40:34.000000000 -0400
@@ -3,7 +3,7 @@
 
 	Framework:  CoreMedia
  
-	Copyright © 2005-2020 Apple Inc. All rights reserved.
+	Copyright © 2005-2019 Apple Inc. All rights reserved.
 
 */
 
@@ -615,7 +615,6 @@
 	kCMVideoCodecType_MPEG4Video       = 'mp4v',
 	kCMVideoCodecType_MPEG2Video       = 'mp2v',
 	kCMVideoCodecType_MPEG1Video       = 'mp1v',
-	kCMVideoCodecType_VP9              = 'vp09',
 
 	kCMVideoCodecType_DVCNTSC          = 'dvc ',
 	kCMVideoCodecType_DVCPAL           = 'dvcp',
@@ -784,7 +783,6 @@
 /* MPEG-2-conformant formats */
 CM_EXPORT const CFStringRef kCMFormatDescriptionConformsToMPEG2VideoProfile			// CFNumber specifying a kCMMPEG2VideoProfile_*
 							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
-CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_ProtectedContentOriginalFormat API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0), watchos(7.0)); // CNNumberRef as FourCharCode
 
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : int32_t
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h	2020-08-21 13:06:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h	2020-08-10 13:40:34.000000000 -0400
@@ -879,7 +879,7 @@
 																	May be NULL. */
 	size_t bufferListSize,										/*! @param bufferListSize
 																	Size of the bufferListOut allocated by the client. If bufferListOut
-																	is not NULL and bufferListSize is insufficient, kCMSampleBufferError_ArrayTooSmall
+																	is not NULL and bufferListSize is insufficient, kFigSampleBufferError_ArrayTooSmall
 																	is returned. */
 	CFAllocatorRef CM_NULLABLE blockBufferStructureAllocator,			/*! @param blockBufferStructureAllocator
 																	Allocator to use when creating the CMBlockBuffer structure. */
@@ -912,7 +912,7 @@
      AudioStreamPacketDescription * CM_NULLABLE packetDescriptionsOut,/*! @param packetDescriptionsOut
 																		Allocated by the caller, receives the packet descriptions
 																		for the samples in the CMSampleBuffer. If non-NULL and
-																		packetDescriptionsSize is too small, kCMSampleBufferError_ArrayTooSmall
+																		packetDescriptionsSize is too small, kFigSampleBufferError_ArrayTooSmall
 																		is returned. */
     size_t * CM_NULLABLE packetDescriptionsSizeNeededOut )			/*! @param packetDescriptionsSizeNeededOut
 																		Used to query for the correct size required for packetDescriptionsOut. May be NULL. */

```