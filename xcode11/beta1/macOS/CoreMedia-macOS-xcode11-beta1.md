#CoreMedia.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAttachment.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAttachment.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAttachment.h	2018-10-14 00:05:42.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAttachment.h	2019-06-02 01:40:01.000000000 -0400
@@ -23,10 +23,10 @@
 CF_IMPLICIT_BRIDGING_ENABLED
 
 /* A CMAttachmentBearer is a CF-based object that supports the suite of key/value/mode attachment APIs defined in this header file.  Since plain C has no type subclassing, we use CFType as the basis for the CMAttachmentBearer type.  (Not all CFTypes support CMAttachmentBearer methods; if a CMAttachmentBearer method is called on a CF object that does not support it, it will fail.) */
-typedef CM_BRIDGED_TYPE(id) CFTypeRef CMAttachmentBearerRef;
+typedef CM_BRIDGED_TYPE(id) CFTypeRef CMAttachmentBearerRef API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 // The attachment modes are the same as those defined in CVBuffer.h.
-typedef uint32_t CMAttachmentMode;
+typedef uint32_t CMAttachmentMode API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : CMAttachmentMode
 #else
@@ -35,7 +35,7 @@
 {
 	kCMAttachmentMode_ShouldNotPropagate    = 0,
 	kCMAttachmentMode_ShouldPropagate       = 1
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
     @function   CMSetAttachment
@@ -47,7 +47,7 @@
     @param      attachmentMode	Specifies which attachment mode is desired for this attachment.   A particular attachment key may only exist in
                                 a single mode at a time.
 */
-CM_EXPORT void	CMSetAttachment(CMAttachmentBearerRef CM_NONNULL target, CFStringRef CM_NONNULL key, CFTypeRef CM_NULLABLE value, CMAttachmentMode attachmentMode) __OSX_AVAILABLE_STARTING( __MAC_10_7, __IPHONE_4_0 );
+CM_EXPORT void	CMSetAttachment(CMAttachmentBearerRef CM_NONNULL target, CFStringRef CM_NONNULL key, CFTypeRef CM_NULLABLE value, CMAttachmentMode attachmentMode) API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 
 /*!
@@ -56,10 +56,10 @@
     @discussion You can attach any CF object to a CMAttachmentBearer to store additional information. CMGetAttachment retrieves an attachment identified by a key.  Given a CVBufferRef, CMGetAttachment is equivalent to CVBufferGetAttachment.
     @param      target  Target CMAttachmentBearer.
     @param      key	Key in form of a CFString identifying the desired attachment.
-    @param      attachmentModeOut.  Returns the mode of the attachment, if desired.  May be NULL.
+    @param      attachmentModeOut  Returns the mode of the attachment, if desired.  May be NULL.
     @result     If found the attachment object; else NULL.
 */
-CM_EXPORT CFTypeRef CM_NULLABLE CMGetAttachment(CMAttachmentBearerRef CM_NONNULL target, CFStringRef CM_NONNULL key, CMAttachmentMode * CM_NULLABLE attachmentModeOut) __OSX_AVAILABLE_STARTING( __MAC_10_7, __IPHONE_4_0 );
+CM_EXPORT CFTypeRef CM_NULLABLE CMGetAttachment(CMAttachmentBearerRef CM_NONNULL target, CFStringRef CM_NONNULL key, CMAttachmentMode * CM_NULLABLE attachmentModeOut) API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
     @function   CMRemoveAttachment
@@ -68,7 +68,7 @@
     @param      target  Target CMAttachmentBearer.
     @param      key	Key in form of a CFString identifying the desired attachment.
 */
-CM_EXPORT void	CMRemoveAttachment(CMAttachmentBearerRef CM_NONNULL target, CFStringRef CM_NONNULL key) __OSX_AVAILABLE_STARTING( __MAC_10_7, __IPHONE_4_0 );
+CM_EXPORT void	CMRemoveAttachment(CMAttachmentBearerRef CM_NONNULL target, CFStringRef CM_NONNULL key) API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
     @function   CMRemoveAllAttachments
@@ -76,7 +76,7 @@
     @discussion While CMRemoveAttachment removes a specific attachment identified by a key CMRemoveAllAttachments removes all attachments of a buffer and decrements their retain counts.  Given a CVBufferRef, CMRemoveAllAttachments is equivalent to CVBufferRemoveAllAttachments.
     @param      target  Target CMAttachmentBearer.
 */
-CM_EXPORT void	CMRemoveAllAttachments(CMAttachmentBearerRef CM_NONNULL target) __OSX_AVAILABLE_STARTING( __MAC_10_7, __IPHONE_4_0 );
+CM_EXPORT void	CMRemoveAllAttachments(CMAttachmentBearerRef CM_NONNULL target) API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
     @function   CMCopyDictionaryOfAttachments
@@ -87,7 +87,7 @@
     @result     A CFDictionary with all buffer attachments identified by there keys. If no attachment is present, NULL is returned.  Returns NULL
 		for invalid attachment mode.
 */
-CM_EXPORT CFDictionaryRef CM_NULLABLE CMCopyDictionaryOfAttachments(CFAllocatorRef CM_NULLABLE allocator, CMAttachmentBearerRef CM_NONNULL target, CMAttachmentMode attachmentMode) __OSX_AVAILABLE_STARTING( __MAC_10_7, __IPHONE_4_0 );
+CM_EXPORT CFDictionaryRef CM_NULLABLE CMCopyDictionaryOfAttachments(CFAllocatorRef CM_NULLABLE allocator, CMAttachmentBearerRef CM_NONNULL target, CMAttachmentMode attachmentMode) API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
     @function   CMSetAttachments
@@ -95,7 +95,7 @@
     @discussion CMSetAttachments is a convenience call that in turn calls CMSetAttachment for each key and value in the given dictionary. All key value pairs must be in the root level of the dictionary.  Given a CVBufferRef, CMSetAttachments is equivalent to CVBufferSetAttachments.
     @param      target  Target CMAttachmentBearer.
 */
-CM_EXPORT void CMSetAttachments(CMAttachmentBearerRef CM_NONNULL target, CFDictionaryRef CM_NONNULL theAttachments, CMAttachmentMode attachmentMode) __OSX_AVAILABLE_STARTING( __MAC_10_7, __IPHONE_4_0 );
+CM_EXPORT void CMSetAttachments(CMAttachmentBearerRef CM_NONNULL target, CFDictionaryRef CM_NONNULL theAttachments, CMAttachmentMode attachmentMode) API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
     @function   CMPropagateAttachments
@@ -105,7 +105,7 @@
     @param      source  CMAttachmentBearer to copy attachments from.
     @param      destination  CMAttachmentBearer to copy attachments to.
 */
-CM_EXPORT void  CMPropagateAttachments(CMAttachmentBearerRef CM_NONNULL source, CMAttachmentBearerRef CM_NONNULL destination) __OSX_AVAILABLE_STARTING( __MAC_10_7, __IPHONE_4_0 );
+CM_EXPORT void  CMPropagateAttachments(CMAttachmentBearerRef CM_NONNULL source, CMAttachmentBearerRef CM_NONNULL destination) API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 	
 CF_IMPLICIT_BRIDGING_DISABLED
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioClock.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioClock.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioClock.h	2018-10-14 00:05:42.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioClock.h	2019-06-01 16:49:34.000000000 -0400
@@ -35,12 +35,7 @@
 		Points to a CMClockRef to receive the newly created clock.
 		The caller is responsible for calling CFRelease to release this clock.
 */
-CM_EXPORT OSStatus
-CMAudioClockCreate(
-		CM_NULLABLE CFAllocatorRef allocator,
-		CM_RETURNS_RETAINED_PARAMETER CM_NULLABLE CMClockRef * CM_NONNULL clockOut)
-			API_AVAILABLE(ios(6.0))
-			API_UNAVAILABLE(macosx);
+CM_EXPORT OSStatus CMAudioClockCreate(CM_NULLABLE CFAllocatorRef allocator, CM_RETURNS_RETAINED_PARAMETER CM_NULLABLE CMClockRef * CM_NONNULL clockOut) API_AVAILABLE(ios(6.0), tvos(9.0), watchos(6.0), uikitformac(13.0)) API_UNAVAILABLE(macos);
 
 #pragma pack(pop)
     
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioDeviceClock.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioDeviceClock.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioDeviceClock.h	2018-10-14 00:05:42.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioDeviceClock.h	2019-06-01 16:49:34.000000000 -0400
@@ -35,7 +35,7 @@
 		CFAllocatorRef CM_NULLABLE allocator,
 		CFStringRef	CM_NULLABLE deviceUID,
 		CM_RETURNS_RETAINED_PARAMETER CMClockRef CM_NULLABLE * CM_NONNULL clockOut)
-			API_AVAILABLE(macosx(10.8)) API_UNAVAILABLE(ios, tvos, watchos);
+			API_AVAILABLE(macosx(10.8), uikitformac(12.0)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function	CMAudioDeviceClockCreateFromAudioDeviceID
@@ -46,7 +46,7 @@
 		CFAllocatorRef CM_NULLABLE allocator,
 		AudioDeviceID deviceID,
 		CM_RETURNS_RETAINED_PARAMETER CMClockRef CM_NULLABLE * CM_NONNULL clockOut)
-			API_AVAILABLE(macosx(10.8)) API_UNAVAILABLE(ios, tvos, watchos);
+			API_AVAILABLE(macosx(10.8), uikitformac(12.0)) API_UNAVAILABLE(ios, tvos, watchos);
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -60,7 +60,7 @@
 CMAudioDeviceClockSetAudioDeviceUID(
 		CMClockRef CM_NONNULL clock,
 		CFStringRef CM_NULLABLE deviceUID)
-			API_AVAILABLE(macosx(10.8)) API_UNAVAILABLE(ios, tvos, watchos);
+			API_AVAILABLE(macosx(10.8), uikitformac(12.0)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function	CMAudioDeviceClockSetAudioDeviceUID
@@ -70,7 +70,7 @@
 CMAudioDeviceClockSetAudioDeviceID(
 		CMClockRef CM_NONNULL clock,
 		AudioDeviceID deviceID)
-			API_AVAILABLE(macosx(10.8)) API_UNAVAILABLE(ios, tvos, watchos);
+			API_AVAILABLE(macosx(10.8), uikitformac(12.0)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function	CMAudioDeviceClockGetAudioDevice
@@ -88,7 +88,7 @@
 		CM_RETURNS_NOT_RETAINED_PARAMETER CFStringRef CM_NULLABLE * CM_NULLABLE deviceUIDOut,	// may be NULL
 		AudioDeviceID * CM_NULLABLE deviceIDOut,			// may be NULL
 		Boolean * CM_NULLABLE trackingDefaultDeviceOut)	// may be NULL
-			API_AVAILABLE(macosx(10.8)) API_UNAVAILABLE(ios, tvos, watchos);
+			API_AVAILABLE(macosx(10.8), uikitformac(12.0)) API_UNAVAILABLE(ios, tvos, watchos);
 
 CF_IMPLICIT_BRIDGING_DISABLED
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h	2019-02-25 22:47:42.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h	2019-05-31 04:00:47.000000000 -0400
@@ -14,27 +14,37 @@
 #include <Availability.h>
 #include <AvailabilityMacros.h>
 
-// Pre-10.14.4, weak import
-#ifndef __AVAILABILITY_INTERNAL__MAC_10_14_4
-#define __AVAILABILITY_INTERNAL__MAC_10_14_4 __AVAILABILITY_INTERNAL_WEAK_IMPORT
+// Pre-10.15, weak import
+#ifndef __AVAILABILITY_INTERNAL__MAC_10_15
+#define __AVAILABILITY_INTERNAL__MAC_10_15 __AVAILABILITY_INTERNAL_WEAK_IMPORT
 #endif
 
-// Pre- iOS 12.2 weak import
-#ifndef __AVAILABILITY_INTERNAL__IPHONE_12_2
-#define __AVAILABILITY_INTERNAL__IPHONE_12_2 __AVAILABILITY_INTERNAL_WEAK_IMPORT
+// Pre- iOS 13.0 weak import
+#ifndef __AVAILABILITY_INTERNAL__IPHONE_13_0
+#define __AVAILABILITY_INTERNAL__IPHONE_13_0 __AVAILABILITY_INTERNAL_WEAK_IMPORT
 #endif
 
-
 // Pre-10.14, weak import
 #ifndef __AVAILABILITY_INTERNAL__MAC_10_14
 #define __AVAILABILITY_INTERNAL__MAC_10_14 __AVAILABILITY_INTERNAL_WEAK_IMPORT
 #endif
 
+// Pre-10.14.4, weak import
+#ifndef __AVAILABILITY_INTERNAL__MAC_10_14_4
+#define __AVAILABILITY_INTERNAL__MAC_10_14_4 __AVAILABILITY_INTERNAL_WEAK_IMPORT
+#endif
+
 // Pre- iOS 12.0 weak import
 #ifndef __AVAILABILITY_INTERNAL__IPHONE_12_0
 #define __AVAILABILITY_INTERNAL__IPHONE_12_0 __AVAILABILITY_INTERNAL_WEAK_IMPORT
 #endif
 
+// Pre- iOS 12.2 weak import
+#ifndef __AVAILABILITY_INTERNAL__IPHONE_12_2
+#define __AVAILABILITY_INTERNAL__IPHONE_12_2 __AVAILABILITY_INTERNAL_WEAK_IMPORT
+#endif
+
+
 // Pre-10.13, weak import
 #ifndef __AVAILABILITY_INTERNAL__MAC_10_13
 #define __AVAILABILITY_INTERNAL__MAC_10_13 __AVAILABILITY_INTERNAL_WEAK_IMPORT
@@ -162,18 +172,16 @@
 #define COREMEDIA_TRUE (1 && 1)
 #define COREMEDIA_FALSE (0 && 1)
 
-#if TARGET_OS_MAC
+
 	#define CM_EXPORT extern
 	#define VT_EXPORT extern
 	#define MT_EXPORT extern
-#else
-	#error "specify your platform"
-#endif
-
 
-typedef signed long	CMItemCount;
-typedef signed long	CMItemIndex;
 
+// These have 32-bit range in a 32-bit build, and 64-bit range in a 64-bit build.
+typedef CFIndex CMItemCount;
+typedef CFIndex CMItemIndex;
+#define CMITEMCOUNT_MAX INTPTR_MAX
 
 #ifndef COREMEDIA_USE_ALIGNED_CMBASECLASS_VERSION
 #define COREMEDIA_USE_ALIGNED_CMBASECLASS_VERSION COREMEDIA_TRUE
@@ -181,11 +189,14 @@
 
 #if ! COREMEDIA_USE_ALIGNED_CMBASECLASS_VERSION
 	typedef uint32_t CMBaseClassVersion, CMStructVersion;
+	#define COREMEDIA_CMBASECLASS_VERSION_IS_POINTER_ALIGNED COREMEDIA_FALSE
 #else
-#if (TARGET_OS_OSX || 0 || 0) && TARGET_CPU_X86_64
+#if (TARGET_OS_OSX || TARGET_OS_UIKITFORMAC || 0) && TARGET_CPU_X86_64
 	typedef uint32_t CMBaseClassVersion, CMStructVersion;
+	#define COREMEDIA_CMBASECLASS_VERSION_IS_POINTER_ALIGNED COREMEDIA_FALSE
 #else
 	typedef uintptr_t CMBaseClassVersion, CMStructVersion;
+	#define COREMEDIA_CMBASECLASS_VERSION_IS_POINTER_ALIGNED COREMEDIA_TRUE
 #endif
 #endif
 
@@ -212,6 +223,10 @@
 	#define COREMEDIA_DECLARE_RETURNS_RETAINED_ON_PARAMETERS COREMEDIA_TRUE
 	#define COREMEDIA_DECLARE_RETURNS_NOT_RETAINED_ON_PARAMETERS COREMEDIA_TRUE
 #endif
+#if __has_feature(attribute_cf_consumed)
+	#define COREMEDIA_DECLARE_RELEASES_ARGUMENT COREMEDIA_TRUE
+#endif
+
 #endif // (TARGET_OS_IPHONE || TARGET_OS_MAC) && defined(__has_feature)
 
 #ifndef COREMEDIA_DECLARE_NULLABILITY
@@ -238,6 +253,10 @@
 #define COREMEDIA_DECLARE_RETURNS_NOT_RETAINED_ON_PARAMETERS COREMEDIA_FALSE
 #endif
 
+#ifndef COREMEDIA_DECLARE_RELEASES_ARGUMENT
+#define COREMEDIA_DECLARE_RELEASES_ARGUMENT COREMEDIA_FALSE
+#endif
+
 #if COREMEDIA_DECLARE_NULLABILITY
 #define CM_NULLABLE __nullable
 #define CM_NONNULL __nonnull
@@ -277,7 +296,13 @@
 #else
 #define CM_RETURNS_NOT_RETAINED_PARAMETER
 #endif
-	
+
+#if COREMEDIA_DECLARE_RELEASES_ARGUMENT	// Marks function arguments which are released by the callee
+	#define CM_RELEASES_ARGUMENT CF_RELEASES_ARGUMENT
+#else
+	#define CM_RELEASES_ARGUMENT
+#endif
+
 typedef int32_t CMPersistentTrackID;
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : CMPersistentTrackID
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBlockBuffer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBlockBuffer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBlockBuffer.h	2018-10-14 00:05:42.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBlockBuffer.h	2019-06-02 01:38:15.000000000 -0400
@@ -73,13 +73,13 @@
 	kCMBlockBufferEmptyBBufErr					= -12706,
 	kCMBlockBufferUnallocatedBlockErr			= -12707,
 	kCMBlockBufferInsufficientSpaceErr			= -12708,
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef CMBlockBufferFlags
 	Type used for parameters containing CMBlockBuffer feature and control flags
 */
-typedef uint32_t CMBlockBufferFlags;
+typedef uint32_t CMBlockBufferFlags API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@enum CMBlockBuffer Flags
@@ -103,7 +103,7 @@
 	kCMBlockBufferAlwaysCopyDataFlag		= (1L<<1),
 	kCMBlockBufferDontOptimizeDepthFlag		= (1L<<2),
 	kCMBlockBufferPermitEmptyReferenceFlag	= (1L<<3)
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef CMBlockBufferRef
@@ -111,7 +111,7 @@
 	on the last reference to the CMBlockBuffer, any referenced BlockBuffers are released and eligible memory blocks are
 	deallocated. These operations are recursive, so one release could result in many follow on releses.
 */
-typedef struct CM_BRIDGED_TYPE(id) OpaqueCMBlockBuffer *CMBlockBufferRef;
+typedef struct CM_BRIDGED_TYPE(id) OpaqueCMBlockBuffer *CMBlockBufferRef API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef CMBlockBufferCustomBlockSource
@@ -127,7 +127,7 @@
 	void* CM_NULLABLE (* CM_NULLABLE AllocateBlock)(void* CM_NULLABLE refcon, size_t sizeInBytes);
 	void (* CM_NULLABLE FreeBlock)(void* CM_NULLABLE refcon, void* CM_NONNULL doomedMemoryBlock, size_t sizeInBytes);
 	void* CM_NULLABLE refCon;
-} CMBlockBufferCustomBlockSource;
+} CMBlockBufferCustomBlockSource API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : uint32_t
@@ -136,7 +136,7 @@
 #endif
 {
 	kCMBlockBufferCustomBlockSourceVersion = 0
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*! 
  @functiongroup CMBlockBuffer creation and assembly functions
@@ -167,7 +167,7 @@
 		uint32_t subBlockCapacity, 
 		CMBlockBufferFlags flags, 
 		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBlockBufferCreateWithMemoryBlock
@@ -212,7 +212,7 @@
 		size_t dataLength,
 		CMBlockBufferFlags flags, 
 		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBlockBufferCreateWithBufferReference
@@ -240,7 +240,7 @@
 		size_t dataLength, 
 		CMBlockBufferFlags flags, 
 		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBlockBufferCreateContiguous
@@ -250,11 +250,11 @@
 				The resulting new CMBlockBuffer may contain an allocated copy of the data, or may contain a contiguous CMBlockBuffer reference. 
 
 				If the kCMBlockBufferAlwaysCopyDataFlag is set in the flags parameter, the resulting CMBlockBuffer will contain an allocated
-				copy of the data rather than a reference to theSourceBuffer. 
+				copy of the data rather than a reference to sourceBuffer.
 
 	@param	structureAllocator	Allocator to use for allocating the CMBlockBuffer object. NULL will cause the
 								default allocator to be used.
-	@param	theSourceBuffer		CMBlockBuffer from which data will be copied or referenced. Must not be NULL nor empty,
+	@param	sourceBuffer		CMBlockBuffer from which data will be copied or referenced. Must not be NULL nor empty,
 	@param	blockAllocator		Allocator to be used for allocating the memoryBlock if a contiguous copy of the data is to be made. Passing NULL will cause the default
 								allocator (as set at the time of the call) to be used.
 	@param	customBlockSource	If non-NULL, it will be used for the allocation and freeing of the memory block (the blockAllocator
@@ -278,7 +278,7 @@
 		size_t dataLength, 
 		CMBlockBufferFlags flags, 
 		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 
 /*!
@@ -289,7 +289,7 @@
 	
 	@result	Returns the CFTypeID corresponding to CMBlockBuffer.
 */
-CM_EXPORT CFTypeID CMBlockBufferGetTypeID(void) __OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+CM_EXPORT CFTypeID CMBlockBufferGetTypeID(void) API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBlockBufferAppendMemoryBlock
@@ -333,7 +333,7 @@
 		size_t offsetToData, 
 		size_t dataLength, 
 		CMBlockBufferFlags flags)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBlockBufferAppendBufferReference
@@ -344,7 +344,7 @@
 				are not thread safe, so care must be taken when appending to BlockBuffers that are used by multiple threads.
 
 	@param	theBuffer		CMBlockBuffer to which the new CMBlockBuffer reference will be added. Must not be NULL
-	@param	targetBuffer	CMBlockBuffer to refer to. This parameter must not be NULL. Unless the kCMBlockBufferPermitEmptyReferenceFlag
+	@param	targetBBuf		CMBlockBuffer to refer to. This parameter must not be NULL. Unless the kCMBlockBufferPermitEmptyReferenceFlag
 							is passed, it must not be empty and it must have a data length at least large enough to supply the data subset
 							specified (i.e. offsetToData+dataLength bytes).
 	@param	offsetToData	Offset within the target CMBlockBuffer at which the CMBlockBuffer should refer to data.
@@ -357,10 +357,10 @@
 CM_EXPORT OSStatus	CMBlockBufferAppendBufferReference(
 		CMBlockBufferRef CM_NONNULL theBuffer,
 		CMBlockBufferRef CM_NONNULL targetBBuf,
-		size_t offsetToData, 
-		size_t dataLength, 
+		size_t offsetToData,
+		size_t dataLength,
 		CMBlockBufferFlags flags)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBlockBufferAssureBlockMemory
@@ -374,7 +374,7 @@
 	@result	Returns kCMBlockBufferNoErr if successful.
 */
 CM_EXPORT OSStatus	CMBlockBufferAssureBlockMemory(CMBlockBufferRef CM_NONNULL theBuffer)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*! 
  @functiongroup CMBlockBuffer access and query functions
@@ -405,7 +405,7 @@
 		size_t length, 
 		void * CM_NONNULL temporaryBlock,
 		char * CM_NULLABLE * CM_NONNULL returnedPointerOut)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBlockBufferCopyDataBytes
@@ -429,7 +429,7 @@
 		size_t offsetToData, 
 		size_t dataLength, 
 		void* CM_NONNULL destination)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBlockBufferReplaceDataBytes
@@ -452,7 +452,7 @@
 		CMBlockBufferRef CM_NONNULL destinationBuffer,
 		size_t offsetIntoDestination, 
 		size_t dataLength)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBlockBufferFillDataBytes
@@ -476,7 +476,7 @@
 		CMBlockBufferRef CM_NONNULL destinationBuffer,
 		size_t offsetIntoDestination, 
 		size_t dataLength)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBlockBufferGetDataPointer
@@ -508,7 +508,7 @@
 		size_t * CM_NULLABLE lengthAtOffsetOut,
 		size_t * CM_NULLABLE totalLengthOut,
 		char * CM_NULLABLE * CM_NULLABLE dataPointerOut)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBlockBufferGetDataLength
@@ -524,7 +524,7 @@
 	@result	Returns the total data length available via this CMBlockBuffer, or zero if it is empty, NULL, or somehow invalid.
 */
 CM_EXPORT size_t	CMBlockBufferGetDataLength(CMBlockBufferRef CM_NONNULL theBuffer)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBlockBufferIsRangeContiguous
@@ -545,7 +545,7 @@
 		CMBlockBufferRef CM_NONNULL theBuffer,
 		size_t offset, 
 		size_t length)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 
 /*!
@@ -560,7 +560,7 @@
 	@result	Returns the result of the emptiness test. Will return false if the CMBlockBuffer is NULL.
 */
 CM_EXPORT Boolean	CMBlockBufferIsEmpty(CMBlockBufferRef CM_NONNULL theBuffer)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #pragma pack(pop)
     
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBufferQueue.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBufferQueue.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBufferQueue.h	2019-03-14 06:23:55.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBufferQueue.h	2019-06-01 16:40:11.000000000 -0400
@@ -124,14 +124,14 @@
 	kCMBufferQueueError_InvalidTriggerCondition					= -12767,
 	kCMBufferQueueError_InvalidTriggerToken						= -12768,
 	kCMBufferQueueError_InvalidBuffer							= -12769,
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef	CMBufferQueueRef
 	@abstract	A reference to a CMBufferQueue, a CF object that implements a queue of timed buffers.
 		
 */
-typedef struct CM_BRIDGED_TYPE(id) opaqueCMBufferQueue *CMBufferQueueRef;
+typedef struct CM_BRIDGED_TYPE(id) opaqueCMBufferQueue *CMBufferQueueRef API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef	CMBufferRef
@@ -139,7 +139,7 @@
 	@discussion	A CMBuffer can be any CFTypeRef, as long as a getDuration callback can be provided.  Commonly used
 				types are CMSampleBufferRef and CVPixelBufferRef.
 */
-typedef CM_BRIDGED_TYPE(id) CFTypeRef CMBufferRef;
+typedef CM_BRIDGED_TYPE(id) CFTypeRef CMBufferRef API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef	CMBufferGetTimeCallback
@@ -149,7 +149,8 @@
 */
 typedef CMTime (*CMBufferGetTimeCallback)(
 	CMBufferRef CM_NONNULL buf,		/*! @param buf Buffer being interrogated. */
-	void * CM_NULLABLE refcon);		/*! @param refcon Client refcon. Can be NULL. */
+	void * CM_NULLABLE refcon)		/*! @param refcon Client refcon. Can be NULL. */
+	API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #if __BLOCKS__
 /*!
@@ -159,7 +160,8 @@
 				getDecodeTimeStamp (optional), and getPresentationTimeStamp (optional).
 */
 typedef CMTime (^CMBufferGetTimeHandler)(
-	CMBufferRef CM_NONNULL buf);	/*! @param buf Buffer being interrogated. */
+	CMBufferRef CM_NONNULL buf)		/*! @param buf Buffer being interrogated. */
+	API_AVAILABLE(macos(10.14.4), ios(12.2), tvos(12.2), watchos(6.0));
 #endif // __BLOCKS__
 
 /*!
@@ -169,7 +171,8 @@
 */
 typedef Boolean (*CMBufferGetBooleanCallback)(
 	CMBufferRef CM_NONNULL buf,		/*! @param buf Buffer being interrogated. */
-	void * CM_NULLABLE refcon);		/*! @param refcon Client refcon. Can be NULL. */
+	void * CM_NULLABLE refcon)		/*! @param refcon Client refcon. Can be NULL. */
+	API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #if __BLOCKS__
 /*!
@@ -178,7 +181,8 @@
 	@discussion	There is one callback of this type that can be provided to CMBufferQueueCreate: isDataReady (optional).
 */
 typedef Boolean (^CMBufferGetBooleanHandler)(
-	CMBufferRef CM_NONNULL buf);	/*! @param buf Buffer being interrogated. */
+	CMBufferRef CM_NONNULL buf)		/*! @param buf Buffer being interrogated. */
+	API_AVAILABLE(macos(10.14.4), ios(12.2), tvos(12.2), watchos(6.0));
 #endif // __BLOCKS__
 
 /*!
@@ -189,7 +193,8 @@
 typedef CFComparisonResult (*CMBufferCompareCallback)(
 	CMBufferRef CM_NONNULL buf1,	/*! @param buf Buffer being compared. */
 	CMBufferRef CM_NONNULL buf2,	/*! @param buf Other buffer being compared. */
-	void * CM_NULLABLE refcon);		/*! @param refcon Client refcon. Can be NULL. */
+	void * CM_NULLABLE refcon)		/*! @param refcon Client refcon. Can be NULL. */
+	API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #if __BLOCKS__
 /*!
@@ -198,7 +203,8 @@
 */
 typedef CFComparisonResult (^CMBufferCompareHandler)(
 	CMBufferRef CM_NONNULL buf1,	/*! @param buf Buffer being compared. */
-	CMBufferRef CM_NONNULL buf2);	/*! @param buf Other buffer being compared. */
+	CMBufferRef CM_NONNULL buf2)	/*! @param buf Other buffer being compared. */
+	API_AVAILABLE(macos(10.14.4), ios(12.2), tvos(12.2), watchos(6.0));
 #endif // __BLOCKS__
 
 /*!
@@ -208,7 +214,8 @@
  */
 typedef size_t (*CMBufferGetSizeCallback)(
 	CMBufferRef CM_NONNULL buf,		/*! @param buf Buffer being interrogated. */
-	void * CM_NULLABLE refcon);		/*! @param refcon Client refcon. Can be NULL. */
+	void * CM_NULLABLE refcon)		/*! @param refcon Client refcon. Can be NULL. */
+	API_AVAILABLE(macos(10.10), ios(7.1), tvos(9.0), watchos(6.0));
 
 #if __BLOCKS__
 /*!
@@ -217,7 +224,8 @@
 	 @discussion	There is one block of this type that can be provided to CMBufferQueueCreate: getTotalSize.
  */
 typedef size_t (^CMBufferGetSizeHandler)(
-	CMBufferRef CM_NONNULL buf);	/*! @param buf Buffer being interrogated. */
+	CMBufferRef CM_NONNULL buf)		/*! @param buf Buffer being interrogated. */
+	API_AVAILABLE(macos(10.14.4), ios(12.2), tvos(12.2), watchos(6.0));
 #endif // __BLOCKS__
 	
 /*!
@@ -266,7 +274,7 @@
 	CMBufferGetSizeCallback CM_NULLABLE getSize;				/*! @field getSize
 																	This callback is called (once) during enqueue and dequeue operation to
 																	update the total size of the queue. Can be NULL.  Ignored if version < 1. */
-} CMBufferCallbacks;
+} CMBufferCallbacks API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #if __BLOCKS__
 #pragma pack(push)
@@ -306,7 +314,7 @@
 	CMBufferGetSizeHandler CM_NULLABLE getSize;					/*! @field getSize
 																	This block is called (once) during enqueue and dequeue operation to
 																	update the total size of the queue. Can be NULL. */
-} CMBufferHandlers;
+} CMBufferHandlers API_AVAILABLE(macos(10.14.4), ios(12.2), tvos(12.2), watchos(6.0));
 #pragma pack(pop)
 #endif // __BLOCKS__
 
@@ -315,14 +323,14 @@
 	@abstract	Returns a pointer to a callback struct for unsorted CMSampleBuffers, provided as a convenience.
 */
 CM_EXPORT const CMBufferCallbacks * CM_NONNULL CMBufferQueueGetCallbacksForUnsortedSampleBuffers(void)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	 @function	CMBufferQueueGetCallbacksForOutputPTSSortedSampleBuffers
 	 @abstract	Returns a pointer to a callback struct for CMSampleBuffers sorted by output presentation timestamp, provided as a convenience.
  */
 CM_EXPORT const CMBufferCallbacks * CM_NONNULL CMBufferQueueGetCallbacksForSampleBuffersSortedByOutputPTS(void)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_3);
+							API_AVAILABLE(macos(10.7), ios(4.3), tvos(9.0), watchos(6.0));
 	
 CF_IMPLICIT_BRIDGING_DISABLED
 
@@ -344,7 +352,7 @@
 												to a temporary struct on the stack. */
 	CM_RETURNS_RETAINED_PARAMETER CMBufferQueueRef CM_NULLABLE * CM_NONNULL queueOut)	/*! @param queueOut
 												Returned newly created CMBufferQueue. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #if __BLOCKS__
 /*!
@@ -365,7 +373,7 @@
 												to a temporary struct on the stack. */
 	CM_RETURNS_RETAINED_PARAMETER CMBufferQueueRef CM_NULLABLE * CM_NONNULL queueOut)	/*! @param queueOut
 												Returned newly created CMBufferQueue. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_14_4,__IPHONE_12_2);
+							API_AVAILABLE(macos(10.14.4), ios(12.2), tvos(12.2), watchos(6.0));
 #endif // __BLOCKS__
 	
 CF_IMPLICIT_BRIDGING_ENABLED
@@ -377,7 +385,7 @@
 	@result		CFTypeID of CMBufferQueue objects.
 */
 CM_EXPORT CFTypeID CMBufferQueueGetTypeID(void)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
     @function   CMBufferQueueEnqueue
@@ -392,7 +400,7 @@
 											The CMBufferQueue on which to enqueue the buffer. */
 	CMBufferRef CM_NONNULL buf)			/*! @param buf
 											The buffer to enqueue. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
     @function   CMBufferQueueDequeueAndRetain
@@ -405,7 +413,7 @@
 CM_EXPORT CMBufferRef CM_RETURNS_RETAINED CM_NULLABLE CMBufferQueueDequeueAndRetain(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												The CMBufferQueue from which to dequeue a buffer. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
     @function   CMBufferQueueDequeueIfDataReadyAndRetain
@@ -418,7 +426,7 @@
 CM_EXPORT CMBufferRef CM_RETURNS_RETAINED CM_NULLABLE CMBufferQueueDequeueIfDataReadyAndRetain(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												The CMBufferQueue from which to dequeue a buffer (if the buffer is ready). */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
     @function   CMBufferQueueGetHead
@@ -431,7 +439,7 @@
 CM_EXPORT CMBufferRef CM_NULLABLE CMBufferQueueGetHead(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												The CMBufferQueue from which to retrieve a buffer. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBufferQueueIsEmpty
@@ -441,7 +449,7 @@
 CM_EXPORT Boolean CMBufferQueueIsEmpty(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												The CMBufferQueue being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBufferQueueMarkEndOfData
@@ -452,7 +460,7 @@
 CM_EXPORT OSStatus CMBufferQueueMarkEndOfData(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												The CMBufferQueue being marked. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBufferQueueContainsEndOfData
@@ -464,7 +472,7 @@
 CM_EXPORT Boolean CMBufferQueueContainsEndOfData(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												The CMBufferQueue being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBufferQueueIsAtEndOfData
@@ -476,7 +484,7 @@
 CM_EXPORT Boolean CMBufferQueueIsAtEndOfData(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												The CMBufferQueue being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBufferQueueReset
@@ -487,7 +495,7 @@
 CM_EXPORT OSStatus CMBufferQueueReset(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												The CMBufferQueue being reset. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBufferQueueResetWithCallback
@@ -503,7 +511,7 @@
 											The callback should not make other calls to the buffer queue. */
 	void * CM_NULLABLE refcon )			/*! @param refcon
 											Refcon to be passed to the callback function. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBufferQueueGetBufferCount
@@ -512,7 +520,7 @@
 CM_EXPORT CMItemCount CMBufferQueueGetBufferCount(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												CMBufferQueue being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBufferQueueGetDuration
@@ -525,7 +533,7 @@
 CM_EXPORT CMTime CMBufferQueueGetDuration(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												CMBufferQueue being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBufferQueueGetMinDecodeTimeStamp
@@ -538,7 +546,7 @@
 CM_EXPORT CMTime CMBufferQueueGetMinDecodeTimeStamp(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												CMBufferQueue being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBufferQueueGetFirstDecodeTimeStamp
@@ -551,7 +559,7 @@
 CM_EXPORT CMTime CMBufferQueueGetFirstDecodeTimeStamp(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												CMBufferQueue being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBufferQueueGetMinPresentationTimeStamp
@@ -565,7 +573,7 @@
 CM_EXPORT CMTime CMBufferQueueGetMinPresentationTimeStamp(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												CMBufferQueue being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBufferQueueGetFirstPresentationTimeStamp
@@ -578,7 +586,7 @@
 CM_EXPORT CMTime CMBufferQueueGetFirstPresentationTimeStamp(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												CMBufferQueue being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 
 /*!
@@ -590,7 +598,7 @@
 CM_EXPORT CMTime CMBufferQueueGetMaxPresentationTimeStamp(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												CMBufferQueue being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBufferQueueGetEndPresentationTimeStamp
@@ -602,7 +610,7 @@
 CM_EXPORT CMTime CMBufferQueueGetEndPresentationTimeStamp(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												CMBufferQueue being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 	
 /*!
@@ -616,7 +624,7 @@
 CM_EXPORT size_t CMBufferQueueGetTotalSize(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												CMBufferQueue being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_7_1);
+							API_AVAILABLE(macos(10.10), ios(7.1), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef	CMBufferQueueTriggerToken
@@ -642,7 +650,7 @@
 				when the queue is finalized since other modules may retain it.  To address this concern, modules
 				should remove their triggers before they themselves are finalized.
 */
-typedef struct opaqueCMBufferQueueTriggerToken *CMBufferQueueTriggerToken;
+typedef struct opaqueCMBufferQueueTriggerToken *CMBufferQueueTriggerToken API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef	CMBufferQueueTriggerCallback
@@ -650,10 +658,12 @@
 */
 typedef void (*CMBufferQueueTriggerCallback)(
 	void * CM_NULLABLE triggerRefcon,						/*! @param triggerRefcon Refcon for trigger callback.  */
-	CMBufferQueueTriggerToken CM_NONNULL triggerToken );	/*! @param triggerToken Trigger whose condition became true. */
+	CMBufferQueueTriggerToken CM_NONNULL triggerToken )		/*! @param triggerToken Trigger whose condition became true. */
+	API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 #if __BLOCKS__
 typedef void (^CMBufferQueueTriggerHandler)(
-	CMBufferQueueTriggerToken CM_NONNULL triggerToken );	/*! @param triggerToken Trigger whose condition became true. */
+	CMBufferQueueTriggerToken CM_NONNULL triggerToken )		/*! @param triggerToken Trigger whose condition became true. */
+	API_AVAILABLE(macos(10.14.4), ios(12.2), tvos(12.2), watchos(6.0));
 #endif // __BLOCKS__
 /*!
 	@enum		CMBufferQueueTriggerCondition
@@ -671,7 +681,7 @@
 	@constant	kCMBufferQueueTrigger_WhenBufferCountBecomesGreaterThan			Trigger fires when buffer count becomes > the specified threshold number.
 	@constant	kCMBufferQueueTrigger_WhenDurationBecomesGreaterThanOrEqualToAndBufferCountBecomesGreaterThan	Trigger fires when queue duration becomes >= the specified duration and buffer count becomes > the specified threshold number.
 */
-typedef int32_t CMBufferQueueTriggerCondition;
+typedef int32_t CMBufferQueueTriggerCondition API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : CMBufferQueueTriggerCondition
 #else
@@ -690,7 +700,7 @@
 	kCMBufferQueueTrigger_WhenBufferCountBecomesLessThan = 10,
 	kCMBufferQueueTrigger_WhenBufferCountBecomesGreaterThan = 11,
 	kCMBufferQueueTrigger_WhenDurationBecomesGreaterThanOrEqualToAndBufferCountBecomesGreaterThan = 12,
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBufferQueueInstallTrigger
@@ -727,7 +737,7 @@
 															Can be NULL, if client has no need to explicitly test
 															or remove the trigger. Cannot be NULL if triggerCallback
 															is NULL, since then the trigger would be meaningless. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBufferQueueInstallTriggerWithIntegerThreshold
@@ -757,9 +767,20 @@
 																				Can be NULL, if client has no need to explicitly test
 																				or remove the trigger. Cannot be NULL if triggerCallback
 																				is NULL, since then the trigger would be meaningless. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #if __BLOCKS__
+/**
+	@function	CMBufferQueueInstallTriggerHandler
+	@abstract	Installs a trigger on a CMBufferQueue.
+	@discussion	The returned trigger token can be passed to CMBufferQueueTestTrigger and CMBufferQueueRemoveTrigger.
+				The triggerTokenOut parameter can be NULL (client doesn't need to test or remove trigger), and the
+				handler parameter can be NULL (client doesn't need callbacks, but rather will explicitly
+				test the trigger).  One of these two parameters must be non-NULL, however, since an untestable
+				trigger that does not perform a callback is meaningless.  If the trigger condition is already true,
+				CMBufferQueueInstallTrigger will call the handler.  If it does this, it will first write
+				the trigger token to *triggerTokenOut.
+*/
 CM_EXPORT OSStatus CMBufferQueueInstallTriggerHandler(
 	CMBufferQueueRef CM_NONNULL queue,					/*! @param queue
 															CMBufferQueue on which the trigger is being set. */
@@ -780,8 +801,14 @@
 															Can be NULL, if client intends only to explicitly test the
 															condition.  Cannot be NULL if triggerTokenOut is NULL,
 															since then the trigger would be meaningless. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_14_4,__IPHONE_12_2);
+							API_AVAILABLE(macos(10.14.4), ios(12.2), tvos(12.2), watchos(6.0));
 
+/*!
+	@function	CMBufferQueueInstallTriggerHandlerWithIntegerThreshold
+	@abstract	Installs a trigger on a CMBufferQueue.
+	@discussion	This function behaves the same way as CMBufferQueueInstallTriggerHandler() except the trigger is evaluated against
+				the integer value rather than the time value.
+*/
 CM_EXPORT OSStatus CMBufferQueueInstallTriggerHandlerWithIntegerThreshold(
 	CMBufferQueueRef CM_NONNULL queue,										/*! @param queue
 																				CMBufferQueue on which the trigger is being set. */
@@ -800,7 +827,7 @@
 																				Can be NULL, if client intends only to explicitly test the
 																				condition.  Cannot be NULL if triggerTokenOut is NULL,
 																				since then the trigger would be meaningless. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_14_4,__IPHONE_12_2);
+							API_AVAILABLE(macos(10.14.4), ios(12.2), tvos(12.2), watchos(6.0));
 #endif // __BLOCKS__
 
 /*!
@@ -816,7 +843,7 @@
 															CMBufferQueue from which the trigger is to be removed. */
 	CMBufferQueueTriggerToken CM_NONNULL triggerToken )	/*! @param triggerToken
 															Trigger to remove from the queue. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBufferQueueTestTrigger
@@ -830,7 +857,7 @@
 															CMBufferQueue on which the trigger is to be tested. */
 	CMBufferQueueTriggerToken CM_NONNULL triggerToken )	/*! @param triggerToken
 															Trigger to test. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMBufferQueueCallForEachBuffer
@@ -850,7 +877,7 @@
 												The callback should not make other calls to the buffer queue. */
 	void * CM_NULLABLE refcon )				/*! @param refcon
 												Refcon to be passed to the callback function. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef	CMBufferValidationCallback
@@ -862,7 +889,7 @@
 		CMBufferQueueEnqueue will return this error to the caller.
 		If you do not have a more descriptive error code, use kCMBufferQueueError_InvalidBuffer.
 */
-typedef OSStatus (*CMBufferValidationCallback)(CMBufferQueueRef CM_NONNULL queue, CMBufferRef CM_NONNULL buf, void * CM_NULLABLE validationRefCon );
+typedef OSStatus (*CMBufferValidationCallback)(CMBufferQueueRef CM_NONNULL queue, CMBufferRef CM_NONNULL buf, void * CM_NULLABLE validationRefCon ) API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #if __BLOCKS__
 /*!
@@ -875,7 +902,7 @@
 		CMBufferQueueEnqueue will return this error to the caller.
 		If you do not have a more descriptive error code, use kCMBufferQueueError_InvalidBuffer.
 */
-typedef OSStatus (^CMBufferValidationHandler)(CMBufferQueueRef CM_NONNULL queue, CMBufferRef CM_NONNULL buf);
+typedef OSStatus (^CMBufferValidationHandler)(CMBufferQueueRef CM_NONNULL queue, CMBufferRef CM_NONNULL buf) API_AVAILABLE(macos(10.14.4), ios(12.2), tvos(12.2), watchos(6.0));
 #endif // __BLOCKS__
 
 /*!
@@ -889,7 +916,7 @@
 																	Callback that will validate each buffer enqueued. */
 		void * CM_NULLABLE refcon )							/*! @param refcon
 																	Context refcon for validation callback. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #if __BLOCKS__
 /*!
@@ -905,7 +932,7 @@
 																	CMBufferQueue that will use the validation callback. */
 		CMBufferValidationHandler CM_NONNULL handler)		/*! @param handler
 																	Handler that will validate each buffer enqueued. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_14_4,__IPHONE_12_2);
+							API_AVAILABLE(macos(10.14.4), ios(12.2), tvos(12.2), watchos(6.0));
 #endif // __BLOCKS__
 
 CF_IMPLICIT_BRIDGING_DISABLED
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h	2019-02-25 22:47:42.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h	2019-05-24 01:12:11.000000000 -0400
@@ -3,7 +3,7 @@
 
 	Framework:  CoreMedia
  
-	Copyright © 2005-2018 Apple Inc. All rights reserved.
+	Copyright © 2005-2019 Apple Inc. All rights reserved.
 
 */
 
@@ -24,7 +24,6 @@
 #include <CoreMedia/CMTime.h>
 #include <CoreFoundation/CoreFoundation.h>
 #include <CoreAudio/CoreAudioTypes.h>
-#include <AudioToolbox/AudioFormat.h>
 #include <CoreGraphics/CGBase.h>
 #include <CoreGraphics/CGGeometry.h>
 #include <CoreVideo/CoreVideo.h>
@@ -53,13 +52,13 @@
 	kCMFormatDescriptionError_InvalidParameter		= -12710,
 	kCMFormatDescriptionError_AllocationFailed		= -12711,
 	kCMFormatDescriptionError_ValueNotAvailable		= -12718,
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef	CMFormatDescriptionRef
 	@abstract	A reference to a CMFormatDescription, a CF object describing media of a particular type (audio, video, muxed, etc).
 */
-typedef const struct CM_BRIDGED_TYPE(id) opaqueCMFormatDescription *CMFormatDescriptionRef;
+typedef const struct CM_BRIDGED_TYPE(id) opaqueCMFormatDescription *CMFormatDescriptionRef API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@enum CMMediaType
@@ -73,7 +72,7 @@
 	@constant kCMMediaType_TimeCode TimeCode media
 	@constant kCMMediaType_Metadata Metadata media
 */
-typedef FourCharCode CMMediaType;
+typedef FourCharCode CMMediaType API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : CMMediaType
 #else
@@ -88,7 +87,7 @@
 	kCMMediaType_Subtitle			= 'sbtl',
 	kCMMediaType_TimeCode			= 'tmcd',
 	kCMMediaType_Metadata			= 'meta',
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*! 
 	@functiongroup	Media-type-agnostic functions
@@ -117,7 +116,7 @@
 																	Dictionary of extensions to be attached to the CMFormatDescription. May be NULL. */
 	CM_RETURNS_RETAINED_PARAMETER CMFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)	/*! @param formatDescriptionOut
 																	Receives the newly-created CMFormatDescription. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -129,7 +128,7 @@
 */
 CM_EXPORT
 CFTypeID CMFormatDescriptionGetTypeID(void)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMFormatDescriptionEqual
@@ -143,7 +142,7 @@
 									The first formatDescription. */
 	CMFormatDescriptionRef CM_NULLABLE otherFormatDescription)	/*! @param otherFormatDescription
 									The second formatDescription. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMFormatDescriptionEqualIgnoringExtensionKeys
@@ -167,7 +166,7 @@
 	CMFormatDescriptionRef CM_NULLABLE otherFormatDescription,
 	CFTypeRef CM_NULLABLE formatDescriptionExtensionKeysToIgnore,
 	CFTypeRef CM_NULLABLE sampleDescriptionExtensionAtomKeysToIgnore )
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_3);
+							API_AVAILABLE(macos(10.7), ios(4.3), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMFormatDescriptionGetMediaType
@@ -178,7 +177,7 @@
 CM_EXPORT
 CMMediaType CMFormatDescriptionGetMediaType(
 	CMFormatDescriptionRef CM_NONNULL desc)	/*! @param desc CMFormatDescription being interrogated */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMFormatDescriptionGetMediaSubType
@@ -197,7 +196,7 @@
 CM_EXPORT
 FourCharCode CMFormatDescriptionGetMediaSubType(
 	CMFormatDescriptionRef CM_NONNULL desc)	/*! @param desc CMFormatDescription being interrogated */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMFormatDescriptionGetExtensions
@@ -212,7 +211,7 @@
 CM_EXPORT
 CFDictionaryRef CM_NULLABLE CMFormatDescriptionGetExtensions(
 	CMFormatDescriptionRef CM_NONNULL desc)	/*! @param desc CMFormatDescription being interrogated */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CM_ASSUME_NONNULL_BEGIN
 
@@ -225,7 +224,7 @@
 				CFDictionary, CFDate, or CFData.
 */
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_OriginalCompressionSettings	// CFDictionary
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@define 	kCMFormatDescriptionExtension_SampleDescriptionExtensionAtoms
@@ -237,7 +236,7 @@
 				specific type) to CFArrays of CFData containing those payloads.
 */
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_SampleDescriptionExtensionAtoms	// CFDictionary of CFString (four-char-code, atom type) -> ( CFData (atom payload) or CFArray of CFData (atom payload) )
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@define 	kCMFormatDescriptionExtension_VerbatimSampleDescription
@@ -249,7 +248,7 @@
 				delete this extension from the clone, or your modifications could be lost.
 */
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_VerbatimSampleDescription		// CFData
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@define 	kCMFormatDescriptionExtension_VerbatimISOSampleEntry
@@ -261,7 +260,7 @@
 				delete this extension from the clone, or your modifications could be lost.
 */
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_VerbatimISOSampleEntry		// CFData
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 	
 CM_ASSUME_NONNULL_END
 
@@ -280,7 +279,7 @@
 CFPropertyListRef CM_NULLABLE CMFormatDescriptionGetExtension(
 	CMFormatDescriptionRef CM_NONNULL desc,	/*! @param desc				CMFormatDescription being interrogated */
 	CFStringRef CM_NONNULL extensionKey)		/*! @param extensionID		Key of extension to be returned. Cannot be NULL. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 				
 #pragma mark CMAudioFormatDescription
@@ -295,7 +294,7 @@
 	@constant	kCMAudioCodecType_AAC_LCProtected iTMS protected low-complexity AAC.
 	@constant	kCMAudioCodecType_AAC_AudibleProtected Audible's protected AAC.
 */
-typedef FourCharCode CMAudioCodecType;
+typedef FourCharCode CMAudioCodecType API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : CMAudioCodecType
 #else
@@ -304,13 +303,13 @@
 {
     kCMAudioCodecType_AAC_LCProtected      = 'paac',
 	kCMAudioCodecType_AAC_AudibleProtected = 'aaac'
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef CMAudioFormatDescriptionRef
 	SYnonym type used for manipulating audio CMFormatDescriptions
 */
-typedef CMFormatDescriptionRef CMAudioFormatDescriptionRef;
+typedef CMFormatDescriptionRef CMAudioFormatDescriptionRef API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_DISABLED
 
@@ -335,7 +334,7 @@
 																			Values are always property list objects (ie. CFData, CFString, CFArray, CFDictionary,
 																			CFDate, CFBoolean, or CFNumber). Can be NULL. */
 	CM_RETURNS_RETAINED_PARAMETER CMAudioFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)		/*! @param formatDescriptionOut			Returned newly created audio CMFormatDescription */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -349,7 +348,7 @@
 CM_EXPORT
 const AudioStreamBasicDescription * CM_NULLABLE CMAudioFormatDescriptionGetStreamBasicDescription(
 	CMAudioFormatDescriptionRef CM_NONNULL desc)		/*! @param desc		CMFormatDescription being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMAudioFormatDescriptionGetMagicCookie
@@ -365,7 +364,7 @@
 const void * CM_NULLABLE CMAudioFormatDescriptionGetMagicCookie(
 	CMAudioFormatDescriptionRef CM_NONNULL desc,		/*! @param desc				CMFormatDescription being interrogated. */
 	size_t * CM_NULLABLE sizeOut)						/*! @param sizeOut	Pointer to variable that will be written with the size of the cookie. Can be NULL. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMAudioFormatDescriptionGetChannelLayout
@@ -382,7 +381,7 @@
 	CMAudioFormatDescriptionRef CM_NONNULL desc,		/*! @param desc			CMFormatDescription being interrogated. */
 	size_t * CM_NULLABLE sizeOut)						/*! @param sizeOut	Pointer to variable that will be written with the size of the layout.
 																	Can be NULL. */    
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMAudioFormatDescriptionGetFormatList
@@ -399,7 +398,7 @@
 	CMAudioFormatDescriptionRef CM_NONNULL desc,		/*! @param desc             CMFormatDescription being interrogated. */
 	size_t * CM_NULLABLE sizeOut)			            /*! @param sizeOut	Pointer to variable that will be written with the size of the formatList.
                                                                         Can be NULL. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMAudioFormatDescriptionGetRichestDecodableFormat
@@ -414,7 +413,7 @@
 CM_EXPORT
 const AudioFormatListItem * CM_NULLABLE CMAudioFormatDescriptionGetRichestDecodableFormat(
 	CMAudioFormatDescriptionRef CM_NONNULL desc)	     /*! @param desc             CMFormatDescription being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 
 /*!
@@ -428,7 +427,7 @@
 CM_EXPORT
 const AudioFormatListItem * CM_NULLABLE CMAudioFormatDescriptionGetMostCompatibleFormat(
 	CMAudioFormatDescriptionRef CM_NONNULL desc)	     /*! @param desc             CMFormatDescription being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_DISABLED
 
@@ -445,7 +444,7 @@
 		CFArrayRef CM_NONNULL formatDescriptionArray, // CFArray[CMAudioFormatDescription]
 		uint32_t flags, // pass 0
 		CM_RETURNS_RETAINED_PARAMETER CMAudioFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -459,7 +458,7 @@
 	@constant	CMAudioFormatDescriptionMask_Extensions					Represents the format description extensions.
 	@constant	CMAudioFormatDescriptionMask_All						Represents all the parts of an audio format description.
 */
-typedef uint32_t CMAudioFormatDescriptionMask;
+typedef uint32_t CMAudioFormatDescriptionMask API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : CMAudioFormatDescriptionMask
 #else
@@ -474,7 +473,7 @@
 															| kCMAudioFormatDescriptionMask_MagicCookie
 															| kCMAudioFormatDescriptionMask_ChannelLayout
 															| kCMAudioFormatDescriptionMask_Extensions
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMAudioFormatDescriptionEqual
@@ -495,7 +494,7 @@
 	CMAudioFormatDescriptionMask * CM_NULLABLE equalityMaskOut)	/*! @param equalityMaskOut  Pointer to variable that will be written with the results by part.
 																				Bits not set in equalityMask will not be set in equalityMaskOut.
 																				Can be NULL. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #pragma mark CMVideoFormatDescription
 
@@ -507,7 +506,7 @@
 	@typedef CMVideoFormatDescriptionRef
 	Synonym type used for manipulating video CMFormatDescriptions
 */
-typedef CMFormatDescriptionRef CMVideoFormatDescriptionRef;
+typedef CMFormatDescriptionRef CMVideoFormatDescriptionRef API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@enum CMPixelFormatType
@@ -530,7 +529,7 @@
 	@constant	kCMPixelFormat_444YpCbCr10 Component Y'CbCr 10-bit 4:4:4
 	@constant	kCMPixelFormat_8IndexedGray_WhiteIsZero 8 bit indexed gray, white is zero
 */
-typedef FourCharCode CMPixelFormatType;
+typedef FourCharCode CMPixelFormatType API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : CMPixelFormatType
 #else
@@ -553,7 +552,7 @@
 	kCMPixelFormat_422YpCbCr10              = 'v210',
 	kCMPixelFormat_444YpCbCr10              = 'v410',
 	kCMPixelFormat_8IndexedGray_WhiteIsZero = 0x00000028,
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@enum CMVideoCodecType
@@ -569,6 +568,9 @@
 	@constant	kCMVideoCodecType_H263	ITU-T H.263 format
 	@constant	kCMVideoCodecType_H264	ITU-T H.264 format (AKA ISO/IEC 14496-10 - MPEG-4 Part 10, Advanced Video Coding format)
 	@constant	kCMVideoCodecType_HEVC	ITU-T HEVC format
+	@constant	kCMVideoCodecType_HEVCWithAlpha	HEVC format with alpha support defined in Annex-F.
+				  IMPORTANT NOTE: this constant is used to select the appropriate encoder, but is NOT used on the encoded content,
+				  which is backwards compatible and hence uses 'hvc1' as its codec type.
 	@constant	kCMVideoCodecType_MPEG4Video	ISO/IEC Moving Picture Experts Group (MPEG) MPEG-4 Part 2 video format
 	@constant	kCMVideoCodecType_MPEG2Video	MPEG-2 video format
 	@constant	kCMVideoCodecType_MPEG1Video	MPEG-1 video format
@@ -592,7 +594,7 @@
 	@constant	kCMVideoCodecType_AppleProResRAW	Apple ProRes RAW format
 	@constant	kCMVideoCodecType_AppleProResRAWHQ	Apple ProRes RAW HQ format
 */
-typedef FourCharCode CMVideoCodecType;
+typedef FourCharCode CMVideoCodecType API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : CMVideoCodecType
 #else
@@ -609,6 +611,7 @@
 	kCMVideoCodecType_H263             = 'h263',
 	kCMVideoCodecType_H264             = 'avc1',
 	kCMVideoCodecType_HEVC             = 'hvc1',
+	kCMVideoCodecType_HEVCWithAlpha    = 'muxa',
 	kCMVideoCodecType_MPEG4Video       = 'mp4v',
 	kCMVideoCodecType_MPEG2Video       = 'mp2v',
 	kCMVideoCodecType_MPEG1Video       = 'mp1v',
@@ -634,7 +637,7 @@
 
 	kCMVideoCodecType_AppleProResRAW   = 'aprn',
 	kCMVideoCodecType_AppleProResRAWHQ = 'aprh',
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef CMVideoDimensions
@@ -643,21 +646,21 @@
 typedef struct {
 	int32_t width;
 	int32_t height;
-} CMVideoDimensions;
+} CMVideoDimensions API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CM_ASSUME_NONNULL_BEGIN
 
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_FormatName	// CFString
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_Depth			// CFNumber with depth value as directed by http://developer.apple.com/qa/qa2001/qa1183.html
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 // Many of the following extension keys and values are the same as the corresponding CVImageBuffer attachment keys and values
-CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_CleanAperture __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionKey_CleanApertureWidth __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionKey_CleanApertureHeight __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionKey_CleanApertureHorizontalOffset __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionKey_CleanApertureVerticalOffset __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_CleanAperture API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionKey_CleanApertureWidth API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionKey_CleanApertureHeight API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionKey_CleanApertureHorizontalOffset API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionKey_CleanApertureVerticalOffset API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 #define kCMFormatDescriptionExtension_CleanAperture				kCVImageBufferCleanApertureKey					// CFDictionary containing the following four keys
 #define kCMFormatDescriptionKey_CleanApertureWidth				kCVImageBufferCleanApertureWidthKey				// CFNumber
 #define kCMFormatDescriptionKey_CleanApertureHeight				kCVImageBufferCleanApertureHeightKey			// CFNumber
@@ -667,104 +670,106 @@
 // These additional keys are used to record the precise numerator and denominator in cases where the number is not an integer.
 // NOTE: Some modules only read the float-valued keys, so if you set any of the ...Rational keys, you should also set the corresponding floating-point keys.
 CM_EXPORT const CFStringRef kCMFormatDescriptionKey_CleanApertureWidthRational									// CFArray of 2 CFNumbers: numerator, denominator
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMFormatDescriptionKey_CleanApertureHeightRational									// CFArray of 2 CFNumbers: numerator, denominator
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMFormatDescriptionKey_CleanApertureHorizontalOffsetRational						// CFArray of 2 CFNumbers: numerator, denominator
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMFormatDescriptionKey_CleanApertureVerticalOffsetRational							// CFArray of 2 CFNumbers: numerator, denominator
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
-CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_FieldCount __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_FieldCount API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 #define kCMFormatDescriptionExtension_FieldCount				kCVImageBufferFieldCountKey						// CFNumber, 1 or 2
 
-CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_FieldDetail __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionFieldDetail_TemporalTopFirst __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionFieldDetail_TemporalBottomFirst __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionFieldDetail_SpatialFirstLineEarly __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionFieldDetail_SpatialFirstLineLate __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_FieldDetail API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionFieldDetail_TemporalTopFirst API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionFieldDetail_TemporalBottomFirst API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionFieldDetail_SpatialFirstLineEarly API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionFieldDetail_SpatialFirstLineLate API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 #define kCMFormatDescriptionExtension_FieldDetail				kCVImageBufferFieldDetailKey					// CFString with one of the following four values
 #define kCMFormatDescriptionFieldDetail_TemporalTopFirst		kCVImageBufferFieldDetailTemporalTopFirst
 #define kCMFormatDescriptionFieldDetail_TemporalBottomFirst		kCVImageBufferFieldDetailTemporalBottomFirst
 #define kCMFormatDescriptionFieldDetail_SpatialFirstLineEarly	kCVImageBufferFieldDetailSpatialFirstLineEarly
 #define kCMFormatDescriptionFieldDetail_SpatialFirstLineLate	kCVImageBufferFieldDetailSpatialFirstLineLate
 
-CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_PixelAspectRatio __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionKey_PixelAspectRatioHorizontalSpacing __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionKey_PixelAspectRatioVerticalSpacing __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_PixelAspectRatio API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionKey_PixelAspectRatioHorizontalSpacing API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionKey_PixelAspectRatioVerticalSpacing API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 #define kCMFormatDescriptionExtension_PixelAspectRatio			kCVImageBufferPixelAspectRatioKey				// CFDictionary with the following two keys
 #define kCMFormatDescriptionKey_PixelAspectRatioHorizontalSpacing	kCVImageBufferPixelAspectRatioHorizontalSpacingKey	// CFNumber
 #define kCMFormatDescriptionKey_PixelAspectRatioVerticalSpacing	kCVImageBufferPixelAspectRatioVerticalSpacingKey	// CFNumber
 
-CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_ColorPrimaries __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionColorPrimaries_ITU_R_709_2 __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionColorPrimaries_EBU_3213 __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionColorPrimaries_SMPTE_C __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_ColorPrimaries API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionColorPrimaries_ITU_R_709_2 API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionColorPrimaries_EBU_3213 API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionColorPrimaries_SMPTE_C API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 #define kCMFormatDescriptionExtension_ColorPrimaries			kCVImageBufferColorPrimariesKey					// CFString describing the color primaries. This key can be one of the following values:
 #define kCMFormatDescriptionColorPrimaries_ITU_R_709_2			kCVImageBufferColorPrimaries_ITU_R_709_2		// CFString
 #define kCMFormatDescriptionColorPrimaries_EBU_3213				kCVImageBufferColorPrimaries_EBU_3213			// CFString
 #define kCMFormatDescriptionColorPrimaries_SMPTE_C				kCVImageBufferColorPrimaries_SMPTE_C			// CFString
 CM_EXPORT const CFStringRef kCMFormatDescriptionColorPrimaries_DCI_P3											// same as kCVImageBufferColorPrimaries_DCI_P3
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMFormatDescriptionColorPrimaries_P3_D65											// same as kCVImageBufferColorPrimaries_P3_D65
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMFormatDescriptionColorPrimaries_ITU_R_2020										// same as kCVImageBufferColorPrimaries_ITU_R_2020
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMFormatDescriptionColorPrimaries_P22												// same as kCVImageBufferColorPrimaries_P22
-							__OSX_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_6_0);
+							API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
-CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_TransferFunction __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionTransferFunction_ITU_R_709_2 __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionTransferFunction_SMPTE_240M_1995 __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionTransferFunction_UseGamma __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_TransferFunction API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionTransferFunction_ITU_R_709_2 API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionTransferFunction_SMPTE_240M_1995 API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionTransferFunction_UseGamma API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 #define kCMFormatDescriptionExtension_TransferFunction			kCVImageBufferTransferFunctionKey				// CFString describing the transfer function. This key can be one of the following values:
 #define kCMFormatDescriptionTransferFunction_ITU_R_709_2		kCVImageBufferTransferFunction_ITU_R_709_2		// CFString
 #define kCMFormatDescriptionTransferFunction_SMPTE_240M_1995	kCVImageBufferTransferFunction_SMPTE_240M_1995	// CFString
 #define kCMFormatDescriptionTransferFunction_UseGamma			kCVImageBufferTransferFunction_UseGamma			// CFString
 CM_EXPORT const CFStringRef kCMFormatDescriptionTransferFunction_ITU_R_2020										// same as kCVImageBufferTransferFunction_ITU_R_2020. note: semantically equivalent to kCMFormatDescriptionTransferFunction_ITU_R_709_2, which is preferred.
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMFormatDescriptionTransferFunction_SMPTE_ST_428_1									// same as kCVImageBufferTransferFunction_SMPTE_ST_428_1
-							__OSX_AVAILABLE_STARTING(__MAC_10_12,__IPHONE_10_0);
+							API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMFormatDescriptionTransferFunction_SMPTE_ST_2084_PQ								// same as kCVImageBufferTransferFunction_SMPTE_ST_2084_PQ
-							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
+							API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMFormatDescriptionTransferFunction_ITU_R_2100_HLG								// same as kCVImageBufferTransferFunction_ITU_R_2100_HLG
-							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
+							API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMFormatDescriptionTransferFunction_Linear											// same as kCVImageBufferTransferFunction_Linear
-							API_AVAILABLE(macosx(10.14), ios(12.0), tvos(12.0), watchos(5.0));
+							API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionTransferFunction_sRGB										// same as kCVImageBufferTransferFunction_sRGB
+							API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
 
-CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_GammaLevel __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_GammaLevel API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 #define kCMFormatDescriptionExtension_GammaLevel				kCVImageBufferGammaLevelKey						// CFNumber describing the gamma level, used in absence of (or ignorance of) kCMFormatDescriptionExtension_TransferFunction
 
-CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_YCbCrMatrix __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionYCbCrMatrix_ITU_R_709_2 __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionYCbCrMatrix_ITU_R_601_4 __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionYCbCrMatrix_SMPTE_240M_1995 __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_YCbCrMatrix API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionYCbCrMatrix_ITU_R_709_2 API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionYCbCrMatrix_ITU_R_601_4 API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionYCbCrMatrix_SMPTE_240M_1995 API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 #define kCMFormatDescriptionExtension_YCbCrMatrix				kCVImageBufferYCbCrMatrixKey					// CFString describing the color matrix for YCbCr->RGB. This key can be one of the following values:
 #define kCMFormatDescriptionYCbCrMatrix_ITU_R_709_2				kCVImageBufferYCbCrMatrix_ITU_R_709_2			// CFString
 #define kCMFormatDescriptionYCbCrMatrix_ITU_R_601_4				kCVImageBufferYCbCrMatrix_ITU_R_601_4			// CFString
 #define kCMFormatDescriptionYCbCrMatrix_SMPTE_240M_1995			kCVImageBufferYCbCrMatrix_SMPTE_240M_1995		// CFString
 CM_EXPORT const CFStringRef kCMFormatDescriptionYCbCrMatrix_ITU_R_2020											// same as kCVImageBufferYCbCrMatrix_ITU_R_2020
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_FullRangeVideo										// CFBoolean; by default, false for YCbCr-based compressed formats, indicating that pixel values are video-range rather than full-range
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_3);
+							API_AVAILABLE(macos(10.7), ios(4.3), tvos(9.0), watchos(6.0));
 
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_ICCProfile											// CFData
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_BytesPerRow											// CFNumber describing the bytes per row of raster pixel data (not used for compressed, planar, tiled or downsampled formats)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /* Chroma siting information. For progressive images, only the TopField value is used. */
-CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_ChromaLocationTopField __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_ChromaLocationBottomField __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionChromaLocation_Left __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionChromaLocation_Center __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionChromaLocation_TopLeft __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionChromaLocation_Top __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionChromaLocation_BottomLeft __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionChromaLocation_Bottom __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
-CM_EXPORT const CFStringRef kCMFormatDescriptionChromaLocation_DV420 __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_ChromaLocationTopField API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_ChromaLocationBottomField API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionChromaLocation_Left API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionChromaLocation_Center API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionChromaLocation_TopLeft API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionChromaLocation_Top API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionChromaLocation_BottomLeft API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionChromaLocation_Bottom API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionChromaLocation_DV420 API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 #define kCMFormatDescriptionExtension_ChromaLocationTopField		kCVImageBufferChromaLocationTopFieldKey		// CFString with one of the following CFString values
 #define kCMFormatDescriptionExtension_ChromaLocationBottomField 	kCVImageBufferChromaLocationBottomFieldKey	// CFString with one of the following CFString values
 #define kCMFormatDescriptionChromaLocation_Left						kCVImageBufferChromaLocation_Left			// Chroma sample is horizontally co-sited with the left column of luma samples, but centered vertically.
@@ -777,7 +782,7 @@
 
 /* MPEG-2-conformant formats */
 CM_EXPORT const CFStringRef kCMFormatDescriptionConformsToMPEG2VideoProfile			// CFNumber specifying a kCMMPEG2VideoProfile_*
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : int32_t
@@ -823,32 +828,45 @@
 	kCMMPEG2VideoProfile_XDCAM_HD422_720p25_CBR50 = 'xd55',
 	kCMMPEG2VideoProfile_XDCAM_HD422_720p30_CBR50 = 'xd51',
 	kCMMPEG2VideoProfile_XF = 'xfz1',
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_TemporalQuality			// CFNumber
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_SpatialQuality			// CFNumber
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
-CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_VerbatimImageDescription __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_VerbatimImageDescription API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 #define kCMFormatDescriptionExtension_VerbatimImageDescription	kCMFormatDescriptionExtension_VerbatimSampleDescription
 
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_Version					// CFNumber
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_RevisionLevel				// CFNumber
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_Vendor					// CFString of fourCC
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CM_EXPORT const CFStringRef kCMFormatDescriptionVendor_Apple
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_MasteringDisplayColorVolume	// CFData(24 bytes); big-endian structure; same as kCVImageBufferMasteringDisplayColorVolumeKey; matches payload of ISO/IEC 23008-2:2015(E), D.2.28 Mastering display colour volume SEI message
-							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
+							API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_ContentLightLevelInfo			// CFData(4 bytes); big-endian structure; same as kCVImageBufferContentLightLevelInfoKey
-							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
+							API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_AlternativeTransferCharacteristics	// CFString (usually kCMFormatDescriptionTransferFunction_ITU_R_2100_HLG when used); corresponds to D.2.38 Alternative Transfer Characteristics SEI message
-							__OSX_AVAILABLE_STARTING(__MAC_10_14,__IPHONE_12_0);
+							API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0), watchos(6.0));
+
+CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_AuxiliaryTypeInfo
+							API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0)); // CFString (Auxiliary type URN)
+	
+CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_AlphaChannelMode	// one of:
+							API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionAlphaChannelMode_StraightAlpha
+							API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMFormatDescriptionAlphaChannelMode_PremultipliedAlpha
+							API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
+
+CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_ContainsAlphaChannel	// CFBoolean; used to signal the presence of alpha channel in the bitstream.
+							API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
 
 CM_ASSUME_NONNULL_END
 
@@ -870,7 +888,7 @@
 																		Values are always property list objects (ie. CFData, CFString, CFArray,
 																		CFDictionary, CFDate, CFBoolean, or CFNumber). Can be NULL. */
 	CM_RETURNS_RETAINED_PARAMETER CMVideoFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)	/*! @param formatDescriptionOut		Returned newly created video CMFormatDescription */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMVideoFormatDescriptionCreateForImageBuffer
@@ -895,7 +913,7 @@
 																		Image buffer for which we are creating the format description. */
 	CM_RETURNS_RETAINED_PARAMETER CMVideoFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)	/*! @param formatDescriptionOut
 																		Returned newly-created video CMFormatDescription */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMVideoFormatDescriptionCreateFromH264ParameterSets
@@ -918,7 +936,7 @@
 																				Size, in bytes, of the NALUnitLength field in an AVC video sample or AVC parameter set sample. Pass 1, 2 or 4. */
 	CM_RETURNS_RETAINED_PARAMETER CMFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )	/*! @param formatDescriptionOut
 																				Returned newly-created video CMFormatDescription */
-							__OSX_AVAILABLE_STARTING(__MAC_10_9,__IPHONE_7_0);
+							API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
 	
 /*!
 	@function	CMVideoFormatDescriptionCreateFromHEVCParameterSets
@@ -944,7 +962,7 @@
 																				CFDictionary, CFDate, CFBoolean, or CFNumber). Can be NULL. */
 	CM_RETURNS_RETAINED_PARAMETER CMFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )	/*! @param formatDescriptionOut
 																				 Returned newly-created video CMFormatDescription */
-							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
+							API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(6.0));
 					
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -970,7 +988,7 @@
 																			Number of parameter sets in the AVC decoder configuration record contained in videoDesc. Pass NULL if you do not   want this information. */
 		int * CM_NULLABLE NALUnitHeaderLengthOut )						/*! @param NALUnitHeaderLengthOut
 																			Points to an int to receive the size, in bytes, of the NALUnitLength field in an AVC video sample or AVC parameter set sample. Pass NULL if you do not want this information. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_9,__IPHONE_7_0);
+							API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
 	
 /*!
 	@function	CMVideoFormatDescriptionGetHEVCParameterSetAtIndex
@@ -994,7 +1012,7 @@
 																			 Number of parameter sets in the HEVC decoder configuration record contained in videoDesc. Pass NULL if you do not want this information. */
 		int * CM_NULLABLE NALUnitHeaderLengthOut )						/*! @param NALUnitHeaderLengthOut
 																			 Points to an int to receive the size, in bytes, of the NALUnitLength field in an HEVC video sample or HEVC parameter set sample. Pass NULL if you do not want this information. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
+							API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(6.0));
 
 #define CMVideoFormatDescriptionGetCodecType(desc)  CMFormatDescriptionGetMediaSubType(desc)
 
@@ -1007,7 +1025,7 @@
 CMVideoDimensions CMVideoFormatDescriptionGetDimensions(
 	CMVideoFormatDescriptionRef CM_NONNULL videoDesc)	/*! @param videoDesc
 											FormatDescription being interrogated. */ 
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMVideoFormatDescriptionGetPresentationDimensions
@@ -1023,7 +1041,7 @@
 																	Compute the dimensions maintaining pixel aspect ratio */
 		Boolean useCleanAperture )								/*! @param useCleanAperture
 																	Compute the dimensions using the clean aperture */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMVideoFormatDescriptionGetCleanAperture
@@ -1043,7 +1061,7 @@
 																	Pass false if the CGRect will be used in an environment 
 																	where (0,0) is at the bottom-left corner of an enclosing rectangle 
 																	and y coordinates increase as you go up. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMVideoFormatDescriptionGetExtensionKeysCommonWithImageBuffers
@@ -1069,10 +1087,12 @@
 				kCMFormatDescriptionExtension_ICCProfile
 				kCMFormatDescriptionExtension_ChromaLocationTopField
 				kCMFormatDescriptionExtension_ChromaLocationBottomField
+				kCMFormatDescriptionExtension_MasteringDisplayColorVolume
+				kCMFormatDescriptionExtension_ContentLightLevelInfo
 */
 CM_EXPORT
 CFArrayRef CM_NONNULL CMVideoFormatDescriptionGetExtensionKeysCommonWithImageBuffers(void)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMVideoFormatDescriptionMatchesImageBuffer
@@ -1086,7 +1106,7 @@
 Boolean CMVideoFormatDescriptionMatchesImageBuffer(
 	CMVideoFormatDescriptionRef CM_NONNULL desc,	/*! @param desc			format description to validate. */
 	CVImageBufferRef CM_NONNULL imageBuffer)		/*! @param imageBuffer	image buffer validate against. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #pragma mark CMMuxedFormatDescription
 
@@ -1098,7 +1118,7 @@
 	@typedef CMMuxedFormatDescriptionRef
 	Synonym type used for manipulating muxed media CMFormatDescriptions
 */
-typedef CMFormatDescriptionRef CMMuxedFormatDescriptionRef;
+typedef CMFormatDescriptionRef CMMuxedFormatDescriptionRef API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@enum CMMuxedStreamType
@@ -1108,7 +1128,7 @@
 	@constant	kCMMuxedStreamType_MPEG2Program	MPEG-2 Program stream
 	@constant	kCMMuxedStreamType_DV	DV stream
 */
-typedef FourCharCode CMMuxedStreamType;
+typedef FourCharCode CMMuxedStreamType API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : CMMuxedStreamType
 #else
@@ -1119,7 +1139,7 @@
 	kCMMuxedStreamType_MPEG2Transport	= 'mp2t',
 	kCMMuxedStreamType_MPEG2Program		= 'mp2p',
 	kCMMuxedStreamType_DV				= 'dv  '
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #define CMMuxedFormatDescriptionGetStreamType(desc)  CMFormatDescriptionGetMediaSubType(desc)
 
@@ -1146,7 +1166,7 @@
 																		Values are always property list objects (ie. CFData, CFString, CFArray,
 																		CFDictionary, CFDate, CFBoolean, or CFNumber). Can be NULL. */
 	CM_RETURNS_RETAINED_PARAMETER CMMuxedFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)	/*! @param formatDescriptionOut		Returned newly created muxed CMFormatDescription */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -1160,7 +1180,7 @@
 	@typedef CMClosedCaptionFormatDescriptionRef
 	Synonym type used for manipulating closed-caption media CMFormatDescriptions
 */
-typedef CMFormatDescriptionRef CMClosedCaptionFormatDescriptionRef;
+typedef CMFormatDescriptionRef CMClosedCaptionFormatDescriptionRef API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@enum CMClosedCaptionFormatType
@@ -1170,7 +1190,7 @@
 	@constant	kCMClosedCaptionFormatType_CEA708	CEA 708-compliant samples
 	@constant	kCMClosedCaptionFormatType_ATSC		ATSC/52 part-4 compliant samples
 */
-typedef FourCharCode CMClosedCaptionFormatType;
+typedef FourCharCode CMClosedCaptionFormatType API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : CMClosedCaptionFormatType
 #else
@@ -1180,7 +1200,7 @@
 	kCMClosedCaptionFormatType_CEA608	= 'c608',
 	kCMClosedCaptionFormatType_CEA708	= 'c708',
 	kCMClosedCaptionFormatType_ATSC		= 'atcc'
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #define CMClosedCaptionFormatDescriptionGetFormatType(desc)  CMFormatDescriptionGetMediaSubType(desc)
 
@@ -1195,7 +1215,7 @@
 	@typedef CMTextFormatDescriptionRef
 	Synonym type used for manipulating Text media CMFormatDescriptions
 */
-typedef CMFormatDescriptionRef CMTextFormatDescriptionRef;
+typedef CMFormatDescriptionRef CMTextFormatDescriptionRef API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@enum CMTextFormatType
@@ -1203,7 +1223,7 @@
 	@constant	kCMTextFormatType_QTText	QuickTime Text media
 	@constant	kCMTextFormatType_3GText	3GPP Text media
 */
-typedef FourCharCode CMTextFormatType;
+typedef FourCharCode CMTextFormatType API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : CMTextFormatType
 #else
@@ -1212,7 +1232,7 @@
 {
     kCMTextFormatType_QTText           = 'text',
     kCMTextFormatType_3GText           = 'tx3g',
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@enum CMTextDisplayFlags
@@ -1231,7 +1251,7 @@
 	@constant	kCMTextDisplayFlag_forcedSubtitlesPresent	There are forced subtitles present, e.g., a subtitle which only displays during foreign language sections of the video. Check individual samples to determine what type of subtitle is contained.
 	@constant	kCMTextDisplayFlag_allSubtitlesForced	Treat all subtitle samples as if they contain forced subtitles.
 */
-typedef uint32_t CMTextDisplayFlags;
+typedef uint32_t CMTextDisplayFlags API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : CMTextDisplayFlags
 #else
@@ -1251,7 +1271,7 @@
     kCMTextDisplayFlag_obeySubtitleFormatting      = 0x20000000,
     kCMTextDisplayFlag_forcedSubtitlesPresent      = 0x40000000,
     kCMTextDisplayFlag_allSubtitlesForced          = 0x80000000,
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@enum CMTextJustificationValue
@@ -1260,7 +1280,7 @@
 	@constant	kCMTextJustification_centered	Center justification (both horizontal and vertical justification).
 	@constant	kCMTextJustification_bottom_right	Bottom justification when specified for vertical justification, right justification for horizontal justification.
 */
-typedef int8_t CMTextJustificationValue;
+typedef int8_t CMTextJustificationValue API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : CMTextJustificationValue
 #else
@@ -1270,67 +1290,67 @@
 	kCMTextJustification_left_top		=  0,
 	kCMTextJustification_centered		=  1,
 	kCMTextJustification_bottom_right	= -1
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CM_ASSUME_NONNULL_BEGIN
 
 // Extension keys and values common to kCMTextFormatType_QTText and kCMTextFormatType_3GText format descriptions
 CM_EXPORT const CFStringRef kCMTextFormatDescriptionExtension_DisplayFlags                 // CFNumber (SInt32 holding CMTextDisplayFlags)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMTextFormatDescriptionExtension_BackgroundColor              // CFDictionary
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
     CM_EXPORT const CFStringRef kCMTextFormatDescriptionColor_Red                          // CFNumber (SInt8 for 3G), (SInt16 for QT)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
     CM_EXPORT const CFStringRef kCMTextFormatDescriptionColor_Green                        // CFNumber (SInt8 for 3G), (SInt16 for QT)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
     CM_EXPORT const CFStringRef kCMTextFormatDescriptionColor_Blue                         // CFNumber (SInt8 for 3G), (SInt16 for QT)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
     CM_EXPORT const CFStringRef kCMTextFormatDescriptionColor_Alpha                        // CFNumber (SInt8 for 3G), not applicable for QT text.
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMTextFormatDescriptionExtension_DefaultTextBox               // CFDictionary
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
     CM_EXPORT const CFStringRef kCMTextFormatDescriptionRect_Top                           // CFNumber (SInt16)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
     CM_EXPORT const CFStringRef kCMTextFormatDescriptionRect_Left                          // CFNumber (SInt16)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
     CM_EXPORT const CFStringRef kCMTextFormatDescriptionRect_Bottom                        // CFNumber (SInt16)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
     CM_EXPORT const CFStringRef kCMTextFormatDescriptionRect_Right                         // CFNumber (SInt16)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMTextFormatDescriptionExtension_DefaultStyle                 // CFDictionary
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
     CM_EXPORT const CFStringRef kCMTextFormatDescriptionStyle_StartChar             		// CFNumber (SInt16 for 3G), (SInt32 for QT)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
     CM_EXPORT const CFStringRef kCMTextFormatDescriptionStyle_Font                  		// CFNumber (SInt16)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
     CM_EXPORT const CFStringRef kCMTextFormatDescriptionStyle_FontFace              		// CFNumber (SInt8)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
     CM_EXPORT const CFStringRef kCMTextFormatDescriptionStyle_ForegroundColor       		// CFDictionary (kCMTextFormatDescriptionColor_Red, kCMTextFormatDescriptionColor_Green, etc)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
     CM_EXPORT const CFStringRef kCMTextFormatDescriptionStyle_FontSize              		// CFNumber (SInt8 for 3G), (SInt16 for QT)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
     
 // Extension keys and values specific to kCMTextFormatType_3GText
 CM_EXPORT const CFStringRef kCMTextFormatDescriptionExtension_HorizontalJustification      // CFNumber (SInt8 holding a CMTextJustificationValue)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMTextFormatDescriptionExtension_VerticalJustification        // CFNumber (SInt8 holding a CMTextJustificationValue)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
     // Extension keys and values specific to the kCMTextFormatType_3GText kCMTextFormatDescriptionExtension_DefaultStyle dictionary
     CM_EXPORT const CFStringRef kCMTextFormatDescriptionStyle_EndChar               		// CFNumber (SInt16)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMTextFormatDescriptionExtension_FontTable                    // CFDictionary (Keys are FontIDs as CFStrings, vals are font names as CFStrings)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
     
 // Extension keys and values specific to kCMTextFormatType_QTText
 CM_EXPORT const CFStringRef kCMTextFormatDescriptionExtension_TextJustification            // CFNumber (SInt32 holding a CMTextJustificationValue)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
     // Extension keys and values specific to the kCMTextFormatType_QTText kCMTextFormatDescriptionExtension_DefaultStyle dictionary
     CM_EXPORT const CFStringRef kCMTextFormatDescriptionStyle_Height                		// CFNumber (SInt16)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
     CM_EXPORT const CFStringRef kCMTextFormatDescriptionStyle_Ascent                		// CFNumber (SInt16)
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMTextFormatDescriptionExtension_DefaultFontName              // CFString
-								__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+								API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 	
 CM_ASSUME_NONNULL_END
 
@@ -1346,7 +1366,7 @@
 											FormatDescription being interrogated. */
 	CMTextDisplayFlags * CM_NONNULL displayFlagsOut)	/*! @param displayFlagsOut
 											Receives the display flags. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTextFormatDescriptionGetJustification
@@ -1362,7 +1382,7 @@
 													Horizontal justification mode. May be NULL. */
 	CMTextJustificationValue * CM_NULLABLE verticalJustificationOut)		/*! @param verticalJustificationOut
 													Vertical justification mode. May be NULL. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTextFormatDescriptionGetDefaultTextBox
@@ -1387,7 +1407,7 @@
 													Ignored if originIsAtTopLeft is true. */
 	CGRect * CM_NONNULL defaultTextBoxOut)		/*! @param defaultTextBoxOut
 													Receives the default text box. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTextFormatDescriptionGetDefaultStyle
@@ -1411,7 +1431,7 @@
 													FontSize in points. May be NULL. */
 	CGFloat colorComponentsOut[CM_NULLABLE 4])	/*! @param colorComponentsOut
 													Components are in order red, green, blue, alpha. May be NULL. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 	
 CF_IMPLICIT_BRIDGING_DISABLED
 
@@ -1429,13 +1449,13 @@
 																Font number, local to the FormatDescription. */
 	CM_RETURNS_NOT_RETAINED_PARAMETER CFStringRef CM_NULLABLE * CM_NONNULL fontNameOut)		/*! @param fontNameOut
 																Name of the font. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 	
 CF_IMPLICIT_BRIDGING_ENABLED
 
 #pragma mark CMSubtitleFormatDescription
 
-typedef FourCharCode CMSubtitleFormatType;
+typedef FourCharCode CMSubtitleFormatType API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 	
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : CMSubtitleFormatType
@@ -1445,7 +1465,7 @@
 {
     kCMSubtitleFormatType_3GText = 'tx3g',
 	kCMSubtitleFormatType_WebVTT = 'wvtt',
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 	
 #define CMSubtitleFormatDescriptionGetFormatType(desc)	CMFormatDescriptionGetMediaSubType(desc)
 
@@ -1459,7 +1479,7 @@
 	@typedef CMTimeCodeFormatDescriptionRef
 	SYnonym type used for manipulating TimeCode media CMFormatDescriptions
 */
-typedef CMFormatDescriptionRef CMTimeCodeFormatDescriptionRef;
+typedef CMFormatDescriptionRef CMTimeCodeFormatDescriptionRef API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@enum CMTimeCodeFormatType
@@ -1469,7 +1489,7 @@
 	@constant	kCMTimeCodeFormatType_Counter32 32-bit counter-mode sample.
 	@constant	kCMTimeCodeFormatType_Counter64 64-bit counter-mode sample.
 */
-typedef FourCharCode CMTimeCodeFormatType;
+typedef FourCharCode CMTimeCodeFormatType API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : CMTimeCodeFormatType
@@ -1481,7 +1501,7 @@
 	kCMTimeCodeFormatType_TimeCode64	= 'tc64',
 	kCMTimeCodeFormatType_Counter32		= 'cn32',
 	kCMTimeCodeFormatType_Counter64		= 'cn64'
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #define CMTimeCodeFormatDescriptionGetFormatType(desc)	CMFormatDescriptionGetMediaSubType(desc)
 
@@ -1501,7 +1521,7 @@
 	kCMTimeCodeFlag_DropFrame	= 1 << 0,
 	kCMTimeCodeFlag_24HourMax	= 1 << 1,
 	kCMTimeCodeFlag_NegTimesOK	= 1 << 2
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_DISABLED
 
@@ -1527,7 +1547,7 @@
 																			Keys are always CFStrings. Values are always property list objects (ie. CFData). May be NULL. */
 	CM_RETURNS_RETAINED_PARAMETER CMTimeCodeFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)	/*! @param formatDescriptionOut
 																			Receives the newly-created CMFormatDescription. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -1539,7 +1559,7 @@
 CMTime CMTimeCodeFormatDescriptionGetFrameDuration(
 	CMTimeCodeFormatDescriptionRef CM_NONNULL timeCodeFormatDescription)	/*! @param timeCodeFormatDescription
 																FormatDescription being interrogated */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeCodeFormatDescriptionGetFrameQuanta
@@ -1549,7 +1569,7 @@
 uint32_t CMTimeCodeFormatDescriptionGetFrameQuanta(
 	CMTimeCodeFormatDescriptionRef CM_NONNULL timeCodeFormatDescription)	/*! @param timeCodeFormatDescription
 																FormatDescription being interrogated */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeCodeFormatDescriptionGetTimeCodeFlags
@@ -1559,16 +1579,16 @@
 uint32_t CMTimeCodeFormatDescriptionGetTimeCodeFlags(
 	CMTimeCodeFormatDescriptionRef CM_NONNULL desc)	/*! @param desc
 											FormatDescription being interrogated */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 	
 CM_ASSUME_NONNULL_BEGIN
 
 CM_EXPORT const CFStringRef kCMTimeCodeFormatDescriptionExtension_SourceReferenceName	// CFDictionary containing the following two keys
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMTimeCodeFormatDescriptionKey_Value						// CFString
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMTimeCodeFormatDescriptionKey_LangCode					// CFNumber
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 	
 CM_ASSUME_NONNULL_END
 
@@ -1582,7 +1602,7 @@
 	@typedef CMMetadataFormatDescriptionRef
 	SYnonym type used for manipulating Metadata media CMFormatDescriptions
 */
-typedef CMFormatDescriptionRef CMMetadataFormatDescriptionRef;
+typedef CMFormatDescriptionRef CMMetadataFormatDescriptionRef API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@enum CMMetadataFormatType
@@ -1592,7 +1612,7 @@
 	@constant	kCMMetadataFormatType_Boxed		Boxed format.
 	@constant	kCMMetadataFormatType_EMSG		EMSG format.
 */
-typedef FourCharCode CMMetadataFormatType;
+typedef FourCharCode CMMetadataFormatType API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
 enum : CMMetadataFormatType
 #else
@@ -1603,44 +1623,44 @@
 	kCMMetadataFormatType_ID3   = 'id3 ',
 	kCMMetadataFormatType_Boxed = 'mebx',
 	kCMMetadataFormatType_EMSG 	= 'emsg',
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CM_ASSUME_NONNULL_BEGIN
 
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtensionKey_MetadataKeyTable
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 	CM_EXPORT const CFStringRef kCMMetadataFormatDescriptionKey_Namespace	// CFNumber(OSType) native endian
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 	CM_EXPORT const CFStringRef kCMMetadataFormatDescriptionKey_Value		// CFData
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 	CM_EXPORT const CFStringRef kCMMetadataFormatDescriptionKey_LocalID 	// CFNumber(OSType) native endian
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 	CM_EXPORT const CFStringRef kCMMetadataFormatDescriptionKey_DataType 	// CFData
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 	CM_EXPORT const CFStringRef kCMMetadataFormatDescriptionKey_DataTypeNamespace 	// CFNumber(SInt32) native endian
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 	CM_EXPORT const CFStringRef kCMMetadataFormatDescriptionKey_ConformingDataTypes // CFArray(CFDictionary) of DataType and DataTypeNamespace
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 	CM_EXPORT const CFStringRef kCMMetadataFormatDescriptionKey_LanguageTag	// CFString
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 	CM_EXPORT const CFStringRef kCMMetadataFormatDescriptionKey_StructuralDependency	// CFDictionary
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 	CM_EXPORT const CFStringRef kCMMetadataFormatDescriptionKey_SetupData	// CFData
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 
 CM_EXPORT const CFStringRef kCMMetadataFormatDescription_StructuralDependencyKey_DependencyIsInvalidFlag	// CFBoolean
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 
 CM_EXPORT const CFStringRef kCMMetadataFormatDescriptionMetadataSpecificationKey_Identifier				// CFString
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataFormatDescriptionMetadataSpecificationKey_DataType				// CFString
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataFormatDescriptionMetadataSpecificationKey_ExtendedLanguageTag	// CFString in BCP 47 format
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataFormatDescriptionMetadataSpecificationKey_StructuralDependency	// CFDictionary
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataFormatDescriptionMetadataSpecificationKey_SetupData				// CFData
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 
 CM_ASSUME_NONNULL_END
 CF_IMPLICIT_BRIDGING_DISABLED
@@ -1657,7 +1677,7 @@
 																			kCMMetadataFormatDescriptionKey_Value
 																			kCMMetadataFormatDescriptionKey_LocalID */
 	CM_RETURNS_RETAINED_PARAMETER CMMetadataFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)	/*! @param formatDescriptionOut		Returned newly created metadata CMFormatDescription */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CM_EXPORT
 OSStatus CMMetadataFormatDescriptionCreateWithMetadataSpecifications(
@@ -1665,7 +1685,7 @@
 	CMMetadataFormatType metadataType,									/*! @param metadataType		Currently the type must be kCMMetadataFormatType_Boxed. */
 	CFArrayRef CM_NONNULL metadataSpecifications,						/*! @param metadataSpecifications	An array of dictionaries, each dictionary supplies a metadata identifier, a datatype, and an optional language tag. */
 	CM_RETURNS_RETAINED_PARAMETER CMMetadataFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)	/*! @param formatDescriptionOut			Returned newly created metadata CMFormatDescription */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 CM_EXPORT
 OSStatus CMMetadataFormatDescriptionCreateWithMetadataFormatDescriptionAndMetadataSpecifications(
@@ -1673,7 +1693,7 @@
 	CMMetadataFormatDescriptionRef CM_NONNULL sourceDescription,					/*! @param sourceDescription			Source metadata format description being extended */
 	CFArrayRef CM_NONNULL metadataSpecifications,						/*! @param metadataSpecifications	An array of dictionaries, each dictionary supplies a metadata identifier, a datatype, and an optional language tag. */
 	CM_RETURNS_RETAINED_PARAMETER CMMetadataFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)	/*! @param formatDescriptionOut			Returned newly created metadata CMFormatDescription */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 CM_EXPORT
 OSStatus CMMetadataFormatDescriptionCreateByMergingMetadataFormatDescriptions(
@@ -1681,17 +1701,17 @@
 	CMMetadataFormatDescriptionRef CM_NONNULL sourceDescription,					/*! @param sourceDescription			Metadata format description being merged */
 	CMMetadataFormatDescriptionRef CM_NONNULL otherSourceDescription,					/*! @param otherSourceDescription			Metadata format description being merged */
 	CM_RETURNS_RETAINED_PARAMETER CMMetadataFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)	/*! @param formatDescriptionOut			Returned newly created metadata CMFormatDescription */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
 CM_EXPORT
 CFDictionaryRef CM_NULLABLE CMMetadataFormatDescriptionGetKeyWithLocalID( CMMetadataFormatDescriptionRef CM_NONNULL desc, OSType localKeyID)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CM_EXPORT
 CFArrayRef CM_NULLABLE CMMetadataFormatDescriptionGetIdentifiers( CMMetadataFormatDescriptionRef CM_NONNULL desc)
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_DISABLED
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescriptionBridge.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescriptionBridge.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescriptionBridge.h	2018-10-19 17:05:51.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescriptionBridge.h	2019-05-24 01:12:11.000000000 -0400
@@ -52,34 +52,37 @@
 	kCMFormatDescriptionBridgeError_IncompatibleFormatDescription		= -12716,
 	kCMFormatDescriptionBridgeError_UnsupportedSampleDescriptionFlavor	= -12717,
 	kCMFormatDescriptionBridgeError_InvalidSlice						= -12719,
-};
+} API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
+	
+CM_ASSUME_NONNULL_BEGIN
 
-/*! 
-	@functiongroup	CMVideoFormatDescription and ImageDescription bridge functions
-*/
+typedef CFStringRef CMImageDescriptionFlavor CF_EXTENSIBLE_STRING_ENUM API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMImageDescriptionFlavor_QuickTimeMovie
 	@abstract	Chooses the QuickTime Movie Image Description format.
 	@discussion	Passing NULL is equivalent to passing this constant.
-
+*/
+CM_EXPORT const CMImageDescriptionFlavor kCMImageDescriptionFlavor_QuickTimeMovie		API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));	// equivalent to NULL
+	
+/*!
 	@constant	kCMImageDescriptionFlavor_ISOFamily
 	@abstract	Chooses the ISO family sample description format, used in MP4, M4V, etc.
-
-	@constant	kCMImageDescriptionFlavor_3GPFamily
+*/
+CM_EXPORT const CMImageDescriptionFlavor kCMImageDescriptionFlavor_ISOFamily			API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));	// MP4, etc
+	
+/*!
+ 	@constant	kCMImageDescriptionFlavor_3GPFamily
 	@abstract	Chooses the 3GP family sample description format.
 	@discussion	This implies kCMImageDescriptionFlavor_ISOFamily and adds additional rules specific to the 3GP family.
 */
-
-CM_ASSUME_NONNULL_BEGIN
-
-typedef CFStringRef CMImageDescriptionFlavor CF_EXTENSIBLE_STRING_ENUM;
-
-CM_EXPORT const CMImageDescriptionFlavor kCMImageDescriptionFlavor_QuickTimeMovie	__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);	// equivalent to NULL
-CM_EXPORT const CMImageDescriptionFlavor kCMImageDescriptionFlavor_ISOFamily			__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);	// MP4, etc
-CM_EXPORT const CMImageDescriptionFlavor kCMImageDescriptionFlavor_3GPFamily			__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);	// 3GPP (implies ISO)
+CM_EXPORT const CMImageDescriptionFlavor kCMImageDescriptionFlavor_3GPFamily			API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));	// 3GPP (implies ISO)
 
 CM_ASSUME_NONNULL_END
+	
+/*!
+	@functiongroup	CMVideoFormatDescription and ImageDescription bridge functions
+*/
 
 /*!
 	@function	CMVideoFormatDescriptionCreateFromBigEndianImageDescriptionData
@@ -90,7 +93,7 @@
 	@param	size							Size of ImageDescription data structure.
 	@param	stringEncoding					Pass CFStringGetSystemEncoding() or GetApplicationTextEncoding().
 	@param	flavor							kCMImageDescriptionFlavor constant or NULL for QuickTimeMovie flavor.
-	@param	videoFormatDescriptionOut		Receives new CMVideoFormatDescription.
+	@param	formatDescriptionOut			Receives new CMVideoFormatDescription.
 */
 CM_EXPORT OSStatus CMVideoFormatDescriptionCreateFromBigEndianImageDescriptionData(
 		CFAllocatorRef CM_NULLABLE allocator,
@@ -99,7 +102,7 @@
 		CFStringEncoding stringEncoding,
 		CMImageDescriptionFlavor CM_NULLABLE flavor,
 		CM_RETURNS_RETAINED_PARAMETER CMVideoFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMVideoFormatDescriptionCreateFromBigEndianImageDescriptionBlockBuffer
@@ -109,7 +112,7 @@
 	@param	imageDescriptionBlockBuffer		CMBlockBuffer containing ImageDescription data structure in big-endian byte ordering.
 	@param	stringEncoding					Pass CFStringGetSystemEncoding() or GetApplicationTextEncoding().
 	@param	flavor							kCMImageDescriptionFlavor constant or NULL for QuickTimeMovie flavor.
-	@param	videoFormatDescriptionOut		Receives new CMVideoFormatDescription.
+	@param	formatDescriptionOut			Receives new CMVideoFormatDescription.
 */
 CM_EXPORT OSStatus CMVideoFormatDescriptionCreateFromBigEndianImageDescriptionBlockBuffer(
 		CFAllocatorRef CM_NULLABLE allocator,
@@ -117,7 +120,7 @@
 		CFStringEncoding stringEncoding,
 		CMImageDescriptionFlavor CM_NULLABLE flavor,
 		CM_RETURNS_RETAINED_PARAMETER CMVideoFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMVideoFormatDescriptionCopyAsBigEndianImageDescriptionBlockBuffer
@@ -129,9 +132,9 @@
 
 	@param	allocator						Allocator to use for allocating the CMBlockBuffer object. May be NULL.
 	@param	videoFormatDescription			CMVideoFormatDescription to be copied.
-	@param	imageDescriptionStringEncoding	Pass CFStringGetSystemEncoding() or GetApplicationTextEncoding().
-	@param	imageDescriptionFlavor			kCMImageDescriptionFlavor constant or NULL for QuickTimeMovie flavor.
-	@param	imageDescriptionBlockBufferOut	Receives new CMBlockBuffer containing ImageDescription data structure in big-endian byte ordering.
+	@param	stringEncoding					Pass CFStringGetSystemEncoding() or GetApplicationTextEncoding().
+	@param	flavor							kCMImageDescriptionFlavor constant or NULL for QuickTimeMovie flavor.
+	@param	blockBufferOut					Receives new CMBlockBuffer containing ImageDescription data structure in big-endian byte ordering.
 */
 CM_EXPORT OSStatus CMVideoFormatDescriptionCopyAsBigEndianImageDescriptionBlockBuffer(
 		CFAllocatorRef CM_NULLABLE allocator,
@@ -139,7 +142,7 @@
 		CFStringEncoding stringEncoding,
 		CMImageDescriptionFlavor CM_NULLABLE flavor,
 		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -155,7 +158,7 @@
 CM_EXPORT OSStatus CMSwapBigEndianImageDescriptionToHost(
 		uint8_t * CM_NONNULL imageDescriptionData,
 		size_t imageDescriptionSize )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSwapHostEndianImageDescriptionToBig
@@ -167,7 +170,7 @@
 CM_EXPORT OSStatus CMSwapHostEndianImageDescriptionToBig(
 		uint8_t * CM_NONNULL imageDescriptionData,
 		size_t imageDescriptionSize )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 #else // TARGET_RT_BIG_ENDIAN
 
@@ -178,41 +181,46 @@
 
 CF_IMPLICIT_BRIDGING_DISABLED
 
-/*! 
-	@functiongroup	CMAudioFormatDescription and SoundDescription bridge functions
-*/
+CM_ASSUME_NONNULL_BEGIN
+
+typedef CFStringRef CMSoundDescriptionFlavor CF_EXTENSIBLE_STRING_ENUM API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSoundDescriptionFlavor_QuickTimeMovie
 	@abstract	Chooses the most backwards-compatible QuickTime Movie Sound Description format.
 	@discussion	A V1 sound description will be written if possible.
 				If a V1 sound description is written for CBR or PCM audio, the sample tables will need to use the legacy CBR layout.
-
-	@constant	kCMSoundDescriptionFlavor_QuickTimeMovieV2
+*/
+CM_EXPORT const CMSoundDescriptionFlavor kCMSoundDescriptionFlavor_QuickTimeMovie		API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));	// equivalent to NULL
+	
+/*!
+ 	@constant	kCMSoundDescriptionFlavor_QuickTimeMovieV2
 	@abstract	Chooses the QuickTime Movie Sound Description V2 format.
 	@discussion	A V2 sound description will be written.
 				V2 Sound Descriptions contain no legacy CBR layout, and use 'lpcm' for all flavors of PCM.
-
-	@constant	kCMSoundDescriptionFlavor_ISOFamily
+*/
+CM_EXPORT const CMSoundDescriptionFlavor kCMSoundDescriptionFlavor_QuickTimeMovieV2		API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
+	
+/*!
+ 	@constant	kCMSoundDescriptionFlavor_ISOFamily
 	@abstract	Chooses the ISO family sample description format, used in MP4, M4A, etc.
-
-	@constant	kCMSoundDescriptionFlavor_3GPFamily
+*/
+CM_EXPORT const CMSoundDescriptionFlavor kCMSoundDescriptionFlavor_ISOFamily			API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));	// MP4, etc
+	
+/*!
+ 	@constant	kCMSoundDescriptionFlavor_3GPFamily
 	@abstract	Chooses the 3GP family sample description format.
 	@discussion	This implies kCMSoundDescriptionFlavor_ISOFamily and adds additional rules specific to the 3GP family.
 */
-
-CM_ASSUME_NONNULL_BEGIN
-
-typedef CFStringRef CMSoundDescriptionFlavor CF_EXTENSIBLE_STRING_ENUM;
-
-CM_EXPORT const CMSoundDescriptionFlavor kCMSoundDescriptionFlavor_QuickTimeMovie	__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);	// equivalent to NULL
-CM_EXPORT const CMSoundDescriptionFlavor kCMSoundDescriptionFlavor_QuickTimeMovieV2	__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-CM_EXPORT const CMSoundDescriptionFlavor kCMSoundDescriptionFlavor_ISOFamily			__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);	// MP4, etc
-CM_EXPORT const CMSoundDescriptionFlavor kCMSoundDescriptionFlavor_3GPFamily			__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);	// 3GPP (implies ISO)
+CM_EXPORT const CMSoundDescriptionFlavor kCMSoundDescriptionFlavor_3GPFamily			API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));	// 3GPP (implies ISO)
 
 CM_ASSUME_NONNULL_END
 
 /*!
+	@functiongroup	CMAudioFormatDescription and SoundDescription bridge functions
+*/
+	
+/*!
 	@function	CMAudioFormatDescriptionCreateFromBigEndianSoundDescriptionData
 	@abstract	Creates a CMAudioFormatDescription from a big-endian SoundDescription data structure.
 
@@ -228,7 +236,7 @@
 		size_t size,
 		CMSoundDescriptionFlavor CM_NULLABLE flavor,
 		CM_RETURNS_RETAINED_PARAMETER CMAudioFormatDescriptionRef CM_NULLABLE * CM_NONNULL  formatDescriptionOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMAudioFormatDescriptionCreateFromBigEndianSoundDescriptionBlockBuffer
@@ -244,7 +252,7 @@
 		CMBlockBufferRef CM_NONNULL soundDescriptionBlockBuffer,
 		CMSoundDescriptionFlavor CM_NULLABLE flavor,
 		CM_RETURNS_RETAINED_PARAMETER CMAudioFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMAudioFormatDescriptionCopyAsBigEndianSoundDescriptionBlockBuffer
@@ -264,7 +272,7 @@
 		CMAudioFormatDescriptionRef CM_NONNULL audioFormatDescription,
 		CMSoundDescriptionFlavor CM_NULLABLE flavor,
 		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -278,7 +286,7 @@
 CM_EXPORT Boolean CMDoesBigEndianSoundDescriptionRequireLegacyCBRSampleTableLayout(
 		CMBlockBufferRef CM_NONNULL soundDescriptionBlockBuffer,
 		CMSoundDescriptionFlavor CM_NULLABLE flavor )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 #if TARGET_RT_LITTLE_ENDIAN
 
@@ -292,7 +300,7 @@
 CM_EXPORT OSStatus CMSwapBigEndianSoundDescriptionToHost(
 		uint8_t * CM_NONNULL soundDescriptionData,
 		size_t soundDescriptionSize )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSwapHostEndianSoundDescriptionToBig
@@ -304,7 +312,7 @@
 CM_EXPORT OSStatus CMSwapHostEndianSoundDescriptionToBig(
 		uint8_t * CM_NONNULL soundDescriptionData,
 		size_t soundDescriptionSize )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 #else // TARGET_RT_BIG_ENDIAN
 
@@ -315,12 +323,12 @@
 
 CF_IMPLICIT_BRIDGING_DISABLED
 
-/*! 
+typedef CFStringRef CMTextDescriptionFlavor CF_EXTENSIBLE_STRING_ENUM API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
+	
+/*!
 	@functiongroup	CMTextFormatDescription and TextDescription bridge functions
 */
 
-typedef CFStringRef CMTextDescriptionFlavor CF_EXTENSIBLE_STRING_ENUM;
-
 /*!
 	@function	CMTextFormatDescriptionCreateFromBigEndianTextDescriptionData
 	@abstract	Creates a CMTextFormatDescription from a big-endian TextDescription data structure.
@@ -329,7 +337,7 @@
 	@param	textDescriptionData				TextDescription data structure in big-endian byte ordering.
 	@param	size							Size of TextDescription data structure.
 	@param	flavor							Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
-	@param	mediaType,						Pass kCMMediaType_Text or kCMMediaType_Subtitle.
+	@param	mediaType						Pass kCMMediaType_Text or kCMMediaType_Subtitle.
 	@param	formatDescriptionOut			Receives new CMTextFormatDescription.
 */
 CM_EXPORT OSStatus CMTextFormatDescriptionCreateFromBigEndianTextDescriptionData(
@@ -339,7 +347,7 @@
 		CMTextDescriptionFlavor CM_NULLABLE flavor,
 		CMMediaType mediaType,
 		CM_RETURNS_RETAINED_PARAMETER CMTextFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTextFormatDescriptionCreateFromBigEndianTextDescriptionBlockBuffer
@@ -348,7 +356,7 @@
 	@param	allocator						Allocator to use for allocating the CMTextFormatDescription object. May be NULL.
 	@param	textDescriptionBlockBuffer		CMBlockBuffer containing TextDescription data structure in big-endian byte ordering.
 	@param	flavor							Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
-	@param	mediaType,						Pass kCMMediaType_Text or kCMMediaType_Subtitle.
+	@param	mediaType						Pass kCMMediaType_Text or kCMMediaType_Subtitle.
 	@param	formatDescriptionOut			Receives new CMTextFormatDescription.
 */
 CM_EXPORT OSStatus CMTextFormatDescriptionCreateFromBigEndianTextDescriptionBlockBuffer(
@@ -357,7 +365,7 @@
 		CMTextDescriptionFlavor CM_NULLABLE flavor,
 		CMMediaType mediaType,
 		CM_RETURNS_RETAINED_PARAMETER CMTextFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTextFormatDescriptionCopyAsBigEndianTextDescriptionBlockBuffer
@@ -369,15 +377,15 @@
 
 	@param	allocator						Allocator to use for allocating the CMBlockBuffer object. May be NULL.
 	@param	textFormatDescription			CMTextFormatDescription to be copied.
-	@param	textDescriptionFlavor			Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
-	@param	textDescriptionBlockBufferOut	Receives new CMBlockBuffer containing TextDescription data structure in big-endian byte ordering.
+	@param	flavor							Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
+	@param	blockBufferOut					Receives new CMBlockBuffer containing TextDescription data structure in big-endian byte ordering.
 */
 CM_EXPORT OSStatus CMTextFormatDescriptionCopyAsBigEndianTextDescriptionBlockBuffer(
 		CFAllocatorRef CM_NULLABLE allocator,
 		CMTextFormatDescriptionRef CM_NONNULL textFormatDescription,
 		CMTextDescriptionFlavor CM_NULLABLE flavor,
 		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -393,7 +401,7 @@
 CM_EXPORT OSStatus CMSwapBigEndianTextDescriptionToHost(
 		uint8_t * CM_NONNULL textDescriptionData,
 		size_t textDescriptionSize )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSwapHostEndianTextDescriptionToBig
@@ -405,7 +413,7 @@
 CM_EXPORT OSStatus CMSwapHostEndianTextDescriptionToBig(
 		uint8_t * CM_NONNULL textDescriptionData,
 		size_t textDescriptionSize )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 #else // TARGET_RT_BIG_ENDIAN
 
@@ -416,12 +424,12 @@
 
 CF_IMPLICIT_BRIDGING_DISABLED
 
-/*! 
+typedef CFStringRef CMClosedCaptionDescriptionFlavor CF_EXTENSIBLE_STRING_ENUM API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
+
+/*!
 	@functiongroup	CMClosedCaptionFormatDescription and ClosedCaptionDescription bridge functions
 */
-
-typedef CFStringRef CMClosedCaptionDescriptionFlavor CF_EXTENSIBLE_STRING_ENUM;
-
+	
 /*!
 	@function	CMClosedCaptionFormatDescriptionCreateFromBigEndianClosedCaptionDescriptionData
 	@abstract	Creates a CMClosedCaptionFormatDescription from a big-endian ClosedCaptionDescription data structure.
@@ -438,7 +446,7 @@
 		size_t size,
 		CMClosedCaptionDescriptionFlavor CM_NULLABLE flavor,
 		CM_RETURNS_RETAINED_PARAMETER CMClosedCaptionFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMClosedCaptionFormatDescriptionCreateFromBigEndianClosedCaptionDescriptionBlockBuffer
@@ -454,7 +462,7 @@
 		CMBlockBufferRef CM_NONNULL closedCaptionDescriptionBlockBuffer,
 		CMClosedCaptionDescriptionFlavor CM_NULLABLE flavor,
 		CM_RETURNS_RETAINED_PARAMETER CMClosedCaptionFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMClosedCaptionFormatDescriptionCopyAsBigEndianClosedCaptionDescriptionBlockBuffer
@@ -474,7 +482,7 @@
 		CMClosedCaptionFormatDescriptionRef CM_NONNULL closedCaptionFormatDescription,
 		CMClosedCaptionDescriptionFlavor CM_NULLABLE flavor,
 		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -490,7 +498,7 @@
 CM_EXPORT OSStatus CMSwapBigEndianClosedCaptionDescriptionToHost(
 		uint8_t * CM_NONNULL closedCaptionDescriptionData,
 		size_t closedCaptionDescriptionSize )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSwapHostEndianClosedCaptionDescriptionToBig
@@ -502,7 +510,7 @@
 CM_EXPORT OSStatus CMSwapHostEndianClosedCaptionDescriptionToBig(
 		uint8_t * CM_NONNULL closedCaptionDescriptionData,
 		size_t closedCaptionDescriptionSize )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 #else // TARGET_RT_BIG_ENDIAN
 
@@ -513,12 +521,12 @@
 
 CF_IMPLICIT_BRIDGING_DISABLED
 
-/*! 
+typedef CFStringRef CMTimeCodeDescriptionFlavor CF_EXTENSIBLE_STRING_ENUM API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
+
+/*!
 	@functiongroup	CMTimeCodeFormatDescription and TimeCodeDescription bridge functions
 */
-
-typedef CFStringRef CMTimeCodeDescriptionFlavor CF_EXTENSIBLE_STRING_ENUM;
-
+	
 /*!
 	@function	CMTimeCodeFormatDescriptionCreateFromBigEndianTimeCodeDescriptionData
 	@abstract	Creates a CMTimeCodeFormatDescription from a big-endian TimeCodeDescription data structure.
@@ -535,7 +543,7 @@
 		size_t size, 
 		CMTimeCodeDescriptionFlavor CM_NULLABLE flavor,
 		CM_RETURNS_RETAINED_PARAMETER CMTimeCodeFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeCodeFormatDescriptionCreateFromBigEndianTimeCodeDescriptionBlockBuffer
@@ -551,7 +559,7 @@
 		CMBlockBufferRef CM_NONNULL timeCodeDescriptionBlockBuffer,
 		CMTimeCodeDescriptionFlavor CM_NULLABLE flavor,
 		CM_RETURNS_RETAINED_PARAMETER CMTimeCodeFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeCodeFormatDescriptionCopyAsBigEndianTimeCodeDescriptionBlockBuffer
@@ -571,7 +579,7 @@
 		CMTimeCodeFormatDescriptionRef CM_NONNULL timeCodeFormatDescription,
 		CMTimeCodeDescriptionFlavor CM_NULLABLE flavor,
 		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -587,7 +595,7 @@
 CM_EXPORT OSStatus CMSwapBigEndianTimeCodeDescriptionToHost(
 		uint8_t * CM_NONNULL timeCodeDescriptionData,
 		size_t timeCodeDescriptionSize )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSwapHostEndianTimeCodeDescriptionToBig
@@ -599,7 +607,7 @@
 CM_EXPORT OSStatus CMSwapHostEndianTimeCodeDescriptionToBig(
 		uint8_t * CM_NONNULL timeCodeDescriptionData,
 		size_t timeCodeDescriptionSize )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 #else // TARGET_RT_BIG_ENDIAN
 
@@ -610,12 +618,12 @@
 
 CF_IMPLICIT_BRIDGING_DISABLED
 
-/*! 
+typedef CFStringRef CMMetadataDescriptionFlavor CF_EXTENSIBLE_STRING_ENUM API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
+
+/*!
 	@functiongroup	CMMetadataFormatDescription and MetadataDescription bridge functions
 */
-
-typedef CFStringRef CMMetadataDescriptionFlavor CF_EXTENSIBLE_STRING_ENUM;
-
+	
 /*!
 	@function	CMMetadataFormatDescriptionCreateFromBigEndianMetadataDescriptionData
 	@abstract	Creates a CMMetadataFormatDescription from a big-endian MetadataDescription data structure.
@@ -632,7 +640,7 @@
 		size_t size,
 		CMMetadataDescriptionFlavor CM_NULLABLE flavor,
 		CM_RETURNS_RETAINED_PARAMETER CMMetadataFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMMetadataFormatDescriptionCreateFromBigEndianMetadataDescriptionBlockBuffer
@@ -648,7 +656,7 @@
 		CMBlockBufferRef CM_NONNULL metadataDescriptionBlockBuffer,
 		CMMetadataDescriptionFlavor CM_NULLABLE flavor,
 		CM_RETURNS_RETAINED_PARAMETER CMMetadataFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMMetadataFormatDescriptionCopyAsBigEndianMetadataDescriptionBlockBuffer
@@ -668,7 +676,7 @@
 		CMMetadataFormatDescriptionRef CM_NONNULL metadataFormatDescription,
 		CMMetadataDescriptionFlavor CM_NULLABLE flavor,
 		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -684,7 +692,7 @@
 CM_EXPORT OSStatus CMSwapBigEndianMetadataDescriptionToHost(
 		uint8_t * CM_NONNULL metadataDescriptionData,
 		size_t metadataDescriptionSize )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSwapHostEndianMetadataDescriptionToBig
@@ -696,7 +704,7 @@
 CM_EXPORT OSStatus CMSwapHostEndianMetadataDescriptionToBig(
 		uint8_t * CM_NONNULL metadataDescriptionData,
 		size_t metadataDescriptionSize )
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 #else // TARGET_RT_BIG_ENDIAN
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMMemoryPool.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMMemoryPool.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMMemoryPool.h	2018-10-14 00:05:42.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMMemoryPool.h	2019-05-24 01:12:11.000000000 -0400
@@ -49,10 +49,10 @@
 		CFAllocatorDeallocate methods.
 */
 
-typedef struct CM_BRIDGED_TYPE(id) OpaqueCMMemoryPool *CMMemoryPoolRef; // a CF type; use CFRetain and CFRelease.
+typedef struct CM_BRIDGED_TYPE(id) OpaqueCMMemoryPool *CMMemoryPoolRef API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0)); // a CF type; use CFRetain and CFRelease.
 
 CM_EXPORT CFTypeID CMMemoryPoolGetTypeID(void)
-						__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+						API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@const		kCMMemoryPoolOption_AgeOutPeriod
@@ -60,28 +60,28 @@
 	@discussion	Pass this in the options dictionary to CMMemoryPoolCreate.
 */
 CM_EXPORT const CFStringRef CM_NONNULL kCMMemoryPoolOption_AgeOutPeriod // CFNumber (seconds)
-								__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+								API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMMemoryPoolCreate
 	@abstract	Creates a new CMMemoryPool.
 */
 CM_EXPORT CMMemoryPoolRef CM_NONNULL CMMemoryPoolCreate( CFDictionaryRef CM_NULLABLE options ) // pass NULL for defaults
-								__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+								API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMMemoryPoolGetAllocator
 	@abstract	Returns the pool's CFAllocator.
 */
 CM_EXPORT CFAllocatorRef CM_NONNULL CMMemoryPoolGetAllocator( CMMemoryPoolRef CM_NONNULL pool )
-								__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+								API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMMemoryPoolFlush
 	@abstract	Deallocates all memory the pool was holding for recycling.
 */
 CM_EXPORT void CMMemoryPoolFlush( CMMemoryPoolRef CM_NONNULL pool )
-					__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+					API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMMemoryPoolInvalidate
@@ -93,7 +93,7 @@
 		except that under GC it may be delayed.
 */
 CM_EXPORT void CMMemoryPoolInvalidate( CMMemoryPoolRef CM_NONNULL pool )
-					__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+					API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 	
 CF_IMPLICIT_BRIDGING_DISABLED
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMMetadata.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMMetadata.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMMetadata.h	2018-10-19 17:06:28.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMMetadata.h	2019-06-02 01:38:14.000000000 -0400
@@ -74,7 +74,7 @@
 	kCMMetadataIdentifierError_BadKeySpace					= -16306,
 	kCMMetadataIdentifierError_BadIdentifier				= -16307,
 	kCMMetadataIdentifierError_NoKeyValueAvailable			= -16308,
-};
+} API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@enum CMMetadata DataType Registry Errors
@@ -99,7 +99,7 @@
 	kCMMetadataDataTypeRegistryError_DataTypeAlreadyRegistered		= -16313,
 	kCMMetadataDataTypeRegistryError_RequiresConformingBaseType		= -16314,
 	kCMMetadataDataTypeRegistryError_MultipleConformingBaseTypes	= -16315,
-};
+} API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 
 /*!
@@ -125,19 +125,19 @@
 CM_ASSUME_NONNULL_BEGIN
 
 CM_EXPORT const CFStringRef kCMMetadataKeySpace_QuickTimeUserData
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataKeySpace_ISOUserData
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataKeySpace_QuickTimeMetadata
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataKeySpace_iTunes
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataKeySpace_ID3
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataKeySpace_Icy
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataKeySpace_HLSDateRange
-								__OSX_AVAILABLE_STARTING(__MAC_10_11_3, __IPHONE_9_3);
+								API_AVAILABLE(macos(10.11.3), ios(9.3), tvos(9.3), watchos(6.0));
 
 /*!
 	@const kCMMetadataIdentifier_QuickTimeMetadataLocation_ISO6709
@@ -146,9 +146,9 @@
 		Direction the observer is facing.
 */
 CM_EXPORT const CFStringRef kCMMetadataIdentifier_QuickTimeMetadataLocation_ISO6709
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataIdentifier_QuickTimeMetadataDirection_Facing
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@const kCMMetadataIdentifier_QuickTimeMetadataPreferredAffineTransform
@@ -159,7 +159,7 @@
 		will allow a player to adjust its rendering at the time the rotation occurred.
 */
 CM_EXPORT const CFStringRef kCMMetadataIdentifier_QuickTimeMetadataPreferredAffineTransform
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@const kCMMetadataIdentifier_QuickTimeMetadataVideoOrientation
@@ -167,7 +167,14 @@
 		(see <ImageIO/CGImageProperties.h>).
 */
 CM_EXPORT const CFStringRef kCMMetadataIdentifier_QuickTimeMetadataVideoOrientation
-								__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+								API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+	
+/*!
+	@const kCMMetadataIdentifier_QuickTimeMetadataLivePhotoStillImageTransform
+		A perspective transform that can be used to adjust a Live Photo still image to match the Live Photo movie.
+*/
+CM_EXPORT const CFStringRef kCMMetadataIdentifier_QuickTimeMetadataLivePhotoStillImageTransform
+								API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
 	
 CM_ASSUME_NONNULL_END
 
@@ -235,7 +242,7 @@
 																ASCII characters. */
 	CM_RETURNS_RETAINED_PARAMETER CFStringRef CM_NULLABLE * CM_NONNULL identifierOut)		/*! @param identifierOut
 																The created identifier. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMMetadataCreateKeyFromIdentifier
@@ -259,7 +266,7 @@
 										Identifier being inspected. */
 	CM_RETURNS_RETAINED_PARAMETER CFTypeRef CM_NULLABLE * CM_NONNULL keyOut)				/*! @param keyOut
 										The key data that was used create the identifier. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMMetadataCreateKeyFromIdentifierAsCFData
@@ -274,7 +281,7 @@
 													Identifier being inspected. */
 	CM_RETURNS_RETAINED_PARAMETER CFDataRef CM_NULLABLE * CM_NONNULL keyOut)	/*! @param keyOut
 													The key data that was used create the identifier, as a CFData. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMMetadataCreateKeySpaceFromIdentifier
@@ -288,7 +295,7 @@
 															Identifier being inspected. */
 	CM_RETURNS_RETAINED_PARAMETER CFStringRef CM_NULLABLE * CM_NONNULL keySpaceOut)	/*! @param keySpaceOut
 															The key space that was used to create the identifier. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 	
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -347,57 +354,61 @@
 		Two or more pairs of 32-bit floating point numbers (x and y values) that define a multi-segmented line.
 	@const kCMMetadataBaseDataType_JSON
 		UTF-8 encoded JSON data.
+	@const kCMMetadataBaseDataType_PerspectiveTransformF64
+		A 3x3 matrix of 64-bit big endian floating point numbers stored in row-major order that specify a perspective transform.
 */
 CM_ASSUME_NONNULL_BEGIN
 
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_RawData
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_UTF8
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_UTF16
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_GIF
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_JPEG
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_PNG
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_BMP
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_Float32
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_Float64
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_SInt8
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_SInt16
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_SInt32
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_SInt64
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_UInt8
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_UInt16
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_UInt32
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_UInt64
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_PointF32
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_DimensionsF32
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_RectF32
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_AffineTransformF64
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_PolygonF32
-								__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+								API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_PolylineF32
-								__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+								API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataBaseDataType_JSON
-								__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+								API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMMetadataBaseDataType_PerspectiveTransformF64
+								API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
 
 /*!
 	@const kCMMetadataDataType_Location_ISO6709
@@ -408,9 +419,9 @@
 		kCMMetadataBaseDataType_UTF8.
 */
 CM_EXPORT const CFStringRef kCMMetadataDataType_QuickTimeMetadataLocation_ISO6709
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMMetadataDataType_QuickTimeMetadataDirection
-								__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+								API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 CM_ASSUME_NONNULL_END
 
@@ -437,7 +448,7 @@
 																(for aiding debugging operations) */
 	CFArrayRef CM_NONNULL conformingDataTypes)				/*! @param conformingDataTypes
 																Data types that this data type conforms to. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMMetadataDataTypeRegistryDataTypeIsRegistered
@@ -447,7 +458,7 @@
 Boolean CMMetadataDataTypeRegistryDataTypeIsRegistered(
 	CFStringRef CM_NONNULL dataType)						/*! @param dataType
 																Identifier of data type being checked. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMMetadataDataTypeRegistryGetDataTypeDescription
@@ -457,7 +468,7 @@
 CFStringRef CM_NONNULL CMMetadataDataTypeRegistryGetDataTypeDescription(
 	CFStringRef CM_NONNULL dataType)						/*! @param dataType
 																Identifier of data type being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMMetadataDataTypeRegistryGetConformingDataTypes
@@ -470,7 +481,7 @@
 CFArrayRef CM_NONNULL CMMetadataDataTypeRegistryGetConformingDataTypes(
 	CFStringRef CM_NONNULL dataType)						/*! @param dataType
 																Identifier of data type being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMMetadataDataTypeRegistryDataTypeConformsToDataType
@@ -491,7 +502,7 @@
 	CFStringRef CM_NONNULL conformsToDataType)				/*! @param conformsToDataType
 																Identifier of data type being checked as as
 																conforming data type. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMMetadataDataTypeRegistryGetBaseDataTypes
@@ -502,7 +513,7 @@
 */
 CM_EXPORT
 CFArrayRef CM_NULLABLE CMMetadataDataTypeRegistryGetBaseDataTypes(void)
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMMetadataDataTypeRegistryDataTypeIsBaseDataType
@@ -515,7 +526,7 @@
 Boolean CMMetadataDataTypeRegistryDataTypeIsBaseDataType(
 	CFStringRef CM_NONNULL dataType)						/*! @param dataType
 																Identifier of data type being checked. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMMetadataDataTypeRegistryGetBaseDataTypeForConformingDataType
@@ -529,7 +540,7 @@
 CFStringRef CM_NONNULL CMMetadataDataTypeRegistryGetBaseDataTypeForConformingDataType(
 	CFStringRef CM_NONNULL dataType)								/*! @param dataType
 																		Identifier of data type being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 	
 CF_IMPLICIT_BRIDGING_DISABLED
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h	2019-03-14 06:23:55.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h	2019-05-24 01:12:11.000000000 -0400
@@ -107,7 +107,7 @@
 	kCMSampleBufferError_Invalidated					= -12744,
 	kCMSampleBufferError_DataFailed						= -16750,
 	kCMSampleBufferError_DataCanceled					= -16751,
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@enum CMSampleBuffer Flags
@@ -121,7 +121,7 @@
 #endif
 {
 	kCMSampleBufferFlag_AudioBufferList_Assure16ByteAlignment		= (1L<<0)
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef	CMSampleBufferRef
@@ -129,7 +129,7 @@
 				samples of a particular media type (audio, video, muxed, etc).
 		
 */
-typedef struct CM_BRIDGED_TYPE(id) opaqueCMSampleBuffer *CMSampleBufferRef;
+typedef struct CM_BRIDGED_TYPE(id) opaqueCMSampleBuffer *CMSampleBufferRef API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef	CMSampleTimingInfo
@@ -151,12 +151,12 @@
 										The time at which the sample will be decoded. If the samples
 										are in presentation order (eg. audio samples, or video samples from a codec
 										that doesn't support out-of-order samples), this can be set to kCMTimeInvalid. */
-} CMSampleTimingInfo;
+} CMSampleTimingInfo API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CM_EXPORT const CMSampleTimingInfo kCMTimingInfoInvalid		/*! @constant kCMTimingInfoInvalid
 																Use this constant to initialize an invalid CMSampleTimingInfo struct.
 																All fields are set to kCMTimeInvalid */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef	CMSampleBufferMakeDataReadyCallback
@@ -167,10 +167,11 @@
 typedef OSStatus (*CMSampleBufferMakeDataReadyCallback)
 	(CMSampleBufferRef CM_NONNULL sbuf,	/*! @param sbuf
 											The CMSampleBuffer to make ready. */
-	void * CM_NULLABLE makeDataReadyRefcon);	/*! @param makeDataReadyRefcon
+	void * CM_NULLABLE makeDataReadyRefcon)	/*! @param makeDataReadyRefcon
 												Client refcon provided to CMSampleBufferCreate.
 												For example, it could point at info about the
 												scheduled read that needs to be forced to finish. */
+	API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #if __BLOCKS__
 /*!
@@ -180,9 +181,9 @@
 				succeeds and returns 0, the CMSampleBuffer will then be marked as "data ready".
 */
 typedef OSStatus (^CMSampleBufferMakeDataReadyHandler)
-	(CMSampleBufferRef CM_NONNULL sbuf);	/*! @param sbuf
+	(CMSampleBufferRef CM_NONNULL sbuf)	/*! @param sbuf
 									The CMSampleBuffer to make ready. */
-
+	API_AVAILABLE(macos(10.14.4), ios(12.2), tvos(12.2), watchos(6.0));
 #endif // __BLOCKS__
 
 CF_IMPLICIT_BRIDGING_DISABLED
@@ -306,7 +307,7 @@
 																values for a single sample are scattered through the buffer). */
 	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)		/*! @param sampleBufferOut
 																Returned newly created CMSampleBuffer. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #if __BLOCKS__
 /*!
@@ -353,7 +354,7 @@
 																/*! @param makeDataReadyHandler
 																	Block that CMSampleBufferMakeDataReady should call to make the
 																	data ready. Can be NULL. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_14_4,__IPHONE_12_2);
+							API_AVAILABLE(macos(10.14.4), ios(12.2), tvos(12.2), watchos(6.0));
 #endif // __BLOCKS__
 
 /*!
@@ -462,7 +463,7 @@
 																values for a single sample are scattered through the buffer). */
 	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)		/*! @param sampleBufferOut
 																Returned newly created CMSampleBuffer. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMAudioSampleBufferCreateWithPacketDescriptions
@@ -501,7 +502,7 @@
 																packet and a constant size. */
 	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)		/*! @param sampleBufferOut
 																Returned newly created CMSampleBuffer. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #if __BLOCKS__
 /*!
@@ -539,7 +540,7 @@
 															/*! @param makeDataReadyHandler
 																Block that CMSampleBufferMakeDataReady should call to make the
 																data ready. Can be NULL. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_14_4,__IPHONE_12_2);
+							API_AVAILABLE(macos(10.14.4), ios(12.2), tvos(12.2), watchos(6.0));
 #endif // __BLOCKS__
 
 /*!
@@ -570,7 +571,7 @@
 																			packet and a constant size. */
 	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)					/*! @param sampleBufferOut
 																			Returned newly created CMSampleBuffer. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferCreateForImageBuffer
@@ -620,7 +621,7 @@
 																represented by the CVImageBuffer. */
 	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)		/*! @param sampleBufferOut
 																Returned newly created CMSampleBuffer. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #if __BLOCKS__
 /*!
@@ -653,7 +654,7 @@
 															/*! @param makeDataReadyHandler
 																Block that CMSampleBufferMakeDataReady should call to make the
 																data ready. Can be NULL. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_14_4,__IPHONE_12_2);
+							API_AVAILABLE(macos(10.14.4), ios(12.2), tvos(12.2), watchos(6.0));
 #endif // __BLOCKS__
 /*!
 	@function	CMSampleBufferCreateReadyWithImageBuffer
@@ -696,7 +697,7 @@
 																	represented by the CVImageBuffer. */
 	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)			/*! @param sampleBufferOut
 																	Returned newly created CMSampleBuffer. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 
 /*!
@@ -716,7 +717,7 @@
 																	CMSampleBuffer being copied. */
 	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)		/*! @param sampleBufferOut
 																	Returned newly created CMSampleBuffer. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferCreateCopyWithNewTiming
@@ -749,7 +750,7 @@
 																buffers in the same stream) have the same presentationTimeStamp. Can be NULL. */
   CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)	/*! @param sampleBufferOut
 																Returned newly created CMSampleBuffer. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 	
 /*!
 	@function	CMSampleBufferCopySampleBufferForRange
@@ -768,7 +769,7 @@
 															The range of samples to copy from sbuf, where sample 0 is the first sample in the sbuf */
   CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)	/*! @param sampleBufferOut
 															Returned newly created CMSampleBuffer. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -780,7 +781,7 @@
 */
 CM_EXPORT
 CFTypeID	CMSampleBufferGetTypeID(void)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 
 /*! 
@@ -804,7 +805,7 @@
 													CMSampleBuffer being modified. */
 	CMBlockBufferRef CM_NONNULL dataBuffer)		/*! @param dataBuffer
 													CMBlockBuffer of data being associated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferGetDataBuffer
@@ -817,7 +818,7 @@
 CMBlockBufferRef CM_NULLABLE CMSampleBufferGetDataBuffer(
 	CMSampleBufferRef CM_NONNULL sbuf)		/*! @param sbuf
 												CMSampleBuffer being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferGetImageBuffer
@@ -830,7 +831,7 @@
 CVImageBufferRef CM_NULLABLE CMSampleBufferGetImageBuffer(
 	CMSampleBufferRef CM_NONNULL sbuf)		/*! @param sbuf
 												CMSampleBuffer being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 									
 /*!
 	@function	CMSampleBufferSetDataBufferFromAudioBufferList
@@ -851,7 +852,7 @@
 														Flags controlling operation. */
 	const AudioBufferList * CM_NONNULL bufferList)	/*! @param bufferList
 														Buffer list whose data will be copied into the new CMBlockBuffer. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_DISABLED
 
@@ -888,7 +889,7 @@
 																	Flags controlling operation. */
 	CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NULLABLE blockBufferOut)	/*! @param blockBufferOut
 																	The retained CMBlockBuffer. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -915,7 +916,7 @@
 																		is returned. */
     size_t * CM_NULLABLE packetDescriptionsSizeNeededOut )			/*! @param packetDescriptionsSizeNeededOut
 																		Used to query for the correct size required for packetDescriptionsOut. May be NULL. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 
 /*!
@@ -936,7 +937,7 @@
     CMSampleBufferRef CM_NONNULL 						sbuf,							/*! @param sbuf CMSampleBuffer being modified. */
     const AudioStreamPacketDescription   * CM_NULLABLE * CM_NULLABLE packetDescriptionsPointerOut,		/*! @param packetDescriptionsPointerOut returned pointer to constant array of AudioStreamPacketDescriptions. May be NULL. */
     size_t								  * CM_NULLABLE packetDescriptionsSizeOut )		/*! @param packetDescriptionsSizeOut size in bytes of constant array of AudioStreamPacketDescriptions. May be NULL. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferCopyPCMDataIntoAudioBufferList
@@ -957,7 +958,7 @@
 	int32_t				frameOffset,					/*! @param frameOffset (zero-based) starting frame number to copy from. */
 	int32_t				numFrames,						/*! @param numFrames number of frames to copy */
 	AudioBufferList		* CM_NONNULL bufferList)		/*! @param  Pre-populated bufferlist */
-							__OSX_AVAILABLE_STARTING(__MAC_10_9,__IPHONE_7_0);
+							API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferSetDataReady
@@ -970,7 +971,7 @@
 OSStatus CMSampleBufferSetDataReady(
 	CMSampleBufferRef CM_NONNULL sbuf)		/*! @param sbuf
 									CMSampleBuffer being modified. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferDataIsReady
@@ -982,7 +983,7 @@
 Boolean CMSampleBufferDataIsReady(
 	CMSampleBufferRef CM_NONNULL sbuf)		/*! @param sbuf
 									CMSampleBuffer being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferSetDataFailed
@@ -994,7 +995,7 @@
 												CMSampleBuffer being modified. */
 	OSStatus status)						/*! @param status
 												Describes the failure. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferHasDataFailed
@@ -1007,7 +1008,7 @@
 	OSStatus * CM_NULLABLE statusOut)	/*! @param statusOut
 											Points to an OSStatus to receive a status code describing the failure.
 											Pass NULL if you do not want this information. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferMakeDataReady
@@ -1024,7 +1025,7 @@
 OSStatus CMSampleBufferMakeDataReady(
 	CMSampleBufferRef CM_NONNULL sbuf)		/*! @param sbuf
 												CMSampleBuffer being modified. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferTrackDataReadiness
@@ -1041,7 +1042,7 @@
 														CMSampleBuffer being modified. */
 	CMSampleBufferRef CM_NONNULL sampleBufferToTrack)		/*! @param sampleBufferToTrack
 														CMSampleBuffer being tracked. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferInvalidate
@@ -1054,7 +1055,7 @@
 OSStatus CMSampleBufferInvalidate( 
 	CMSampleBufferRef CM_NONNULL sbuf )	/*! @param sbuf
 											CMSampleBuffer being modified. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef	CMSampleBufferInvalidateCallback
@@ -1063,8 +1064,9 @@
 typedef void (*CMSampleBufferInvalidateCallback)
 	(CMSampleBufferRef CM_NONNULL sbuf,	/*! @param sbuf
 											The CMSampleBuffer being invalidated. */
-	uint64_t invalidateRefCon);			/*! @param invalidateRefCon
+	uint64_t invalidateRefCon)			/*! @param invalidateRefCon
 											Reference constant provided when the callback was set up. */
+	API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferSetInvalidateCallback
@@ -1080,7 +1082,7 @@
 																		Pointer to function to be called during CMSampleBufferInvalidate. */
 	uint64_t invalidateRefCon )										/*! @param invalidateRefCon
 																		Reference constant to be passed to invalidateCallback. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #if __BLOCKS__
 /*!
@@ -1088,8 +1090,9 @@
 	@abstract	Client callback called by CMSampleBufferInvalidate.
 */
 typedef void (^CMSampleBufferInvalidateHandler)
-	(CMSampleBufferRef CM_NONNULL sbuf);	/*! @param sbuf
+	(CMSampleBufferRef CM_NONNULL sbuf)		/*! @param sbuf
 									The CMSampleBuffer being invalidated. */
+	API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferSetInvalidateHandler
@@ -1103,7 +1106,7 @@
 																			The CMSampleBuffer being modified. */
 	CMSampleBufferInvalidateHandler CM_NONNULL invalidateHandler )		/*! @param invalidateCallback
 																			Block to be called during CMSampleBufferInvalidate. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 #endif // __BLOCKS__
 
 /*!
@@ -1116,7 +1119,7 @@
 Boolean CMSampleBufferIsValid( 
 	CMSampleBufferRef CM_NONNULL sbuf )	/*! @param sbuf
 								The CMSampleBuffer being interrogated. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CM_ASSUME_NONNULL_BEGIN
 
@@ -1125,16 +1128,16 @@
 	@abstract	Posted on a CMSampleBuffer by CMSampleBufferSetDataReady when the buffer becomes ready.
 */
 CM_EXPORT const CFStringRef kCMSampleBufferNotification_DataBecameReady
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferNotification_DataFailed
 	@abstract	Posted on a CMSampleBuffer by CMSampleBufferSetDataFailed to report that the buffer will never become ready.
 */
 CM_EXPORT const CFStringRef kCMSampleBufferNotification_DataFailed
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMSampleBufferNotificationParameter_OSStatus
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferConduitNotification_InhibitOutputUntil
@@ -1149,29 +1152,29 @@
 		received, the last one indicates the tag to trigger resuming.
 */
 CM_EXPORT const CFStringRef kCMSampleBufferConduitNotification_InhibitOutputUntil  // payload: CFDictionary containing:
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMSampleBufferConduitNotificationParameter_ResumeTag  // payload: CFNumber
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferConduitNotification_ResetOutput
 	@abstract	Posted on a conduit of CMSampleBuffers (eg, a CMBufferQueue) to request invalidation of pending output data.
 */
 CM_EXPORT const CFStringRef kCMSampleBufferConduitNotification_ResetOutput
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferConduitNotification_UpcomingOutputPTSRangeChanged
 	@abstract	Posted on a conduit of video CMSampleBuffers (eg, a CMBufferQueue) to report information about the range of upcoming CMSampleBuffer output presentation timestamps.
 */
 CM_EXPORT const CFStringRef kCMSampleBufferConduitNotification_UpcomingOutputPTSRangeChanged  // payload: CFDictionary containing:
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_3);
+							API_AVAILABLE(macos(10.7), ios(4.3), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMSampleBufferConduitNotificationParameter_UpcomingOutputPTSRangeMayOverlapQueuedOutputPTSRange  // payload: CFBoolean
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_3);
+							API_AVAILABLE(macos(10.7), ios(4.3), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMSampleBufferConduitNotificationParameter_MinUpcomingOutputPTS  // payload: CFDictionary(CMTime)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_3);
+							API_AVAILABLE(macos(10.7), ios(4.3), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMSampleBufferConduitNotificationParameter_MaxUpcomingOutputPTS  // payload: CFDictionary(CMTime)
-							__OSX_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_5_0);
+							API_AVAILABLE(macos(10.8), ios(5.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferConsumerNotification_BufferConsumed
@@ -1185,7 +1188,7 @@
 		Note that a NULL refcon cannot be attached to a CMSampleBuffer.
 */
 CM_EXPORT const CFStringRef kCMSampleBufferConsumerNotification_BufferConsumed  // payload: CFDictionary
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CM_ASSUME_NONNULL_END
 
@@ -1202,7 +1205,7 @@
 CMItemCount CMSampleBufferGetNumSamples(
 	CMSampleBufferRef CM_NONNULL sbuf)		/*! @param sbuf
 									CMSampleBuffer being interrogated */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferGetDuration
@@ -1215,7 +1218,7 @@
 CMTime CMSampleBufferGetDuration(
 	CMSampleBufferRef CM_NONNULL sbuf)		/*! @param sbuf
 									CMSampleBuffer being interrogated */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferGetPresentationTimeStamp
@@ -1229,7 +1232,7 @@
 CMTime CMSampleBufferGetPresentationTimeStamp(
 	CMSampleBufferRef CM_NONNULL sbuf)		/*! @param sbuf
 									CMSampleBuffer being interrogated */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferGetDecodeTimeStamp
@@ -1242,7 +1245,7 @@
 CMTime CMSampleBufferGetDecodeTimeStamp(
 	CMSampleBufferRef CM_NONNULL sbuf)		/*! @param sbuf
 									CMSampleBuffer being interrogated */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferGetOutputDuration
@@ -1255,7 +1258,7 @@
 CMTime CMSampleBufferGetOutputDuration(
 	CMSampleBufferRef CM_NONNULL sbuf)		/*! @param sbuf
 									CMSampleBuffer being interrogated */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferGetOutputPresentationTimeStamp
@@ -1279,7 +1282,7 @@
 CMTime CMSampleBufferGetOutputPresentationTimeStamp(
 	CMSampleBufferRef CM_NONNULL sbuf)		/*! @param sbuf
 									CMSampleBuffer being interrogated */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferSetOutputPresentationTimeStamp
@@ -1301,7 +1304,7 @@
 	CMTime outputPresentationTimeStamp)		/*! @param outputPresentationTimeStamp
 												New value for OutputPresentationTimeStamp.
 												Pass kCMTimeInvalid to go back to the default calculation. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferGetOutputDecodeTimeStamp
@@ -1314,7 +1317,7 @@
 CMTime CMSampleBufferGetOutputDecodeTimeStamp(
 	CMSampleBufferRef CM_NONNULL sbuf)		/*! @param sbuf
 												CMSampleBuffer being interrogated */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferGetSampleTimingInfoArray
@@ -1344,7 +1347,7 @@
 																to receive the timing info. */
 	CMItemCount * CM_NULLABLE timingArrayEntriesNeededOut)	/*! @param timingArrayEntriesNeededOut
 																Number of entries needed for the result. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferGetOutputSampleTimingInfoArray
@@ -1374,7 +1377,7 @@
 																to receive the timing info. */
 	CMItemCount * CM_NULLABLE timingArrayEntriesNeededOut)	/*! @param timingArrayEntriesNeededOut
 																Number of entries needed for the result. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferGetSampleTimingInfo
@@ -1395,7 +1398,7 @@
 	CMSampleTimingInfo * CM_NONNULL timingInfoOut)		/*! @param timingInfoOut
 															Points to a single CMSampleTimingInfo
 															struct to receive the timing info. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferGetSampleSizeArray
@@ -1428,7 +1431,7 @@
 																to receive the sample sizes. */
 	CMItemCount * CM_NULLABLE sizeArrayEntriesNeededOut)	/*! @param sizeArrayEntriesNeededOut
 																Number of entries needed for the result. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 									   
 /*!
 	@function	CMSampleBufferGetSampleSize
@@ -1448,7 +1451,7 @@
 												CMSampleBuffer being interrogated */
 	CMItemIndex sampleIndex)				/*! @param sampleIndex
 												Sample index (0 is first sample in sbuf) */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferGetTotalSampleSize
@@ -1460,7 +1463,7 @@
 size_t CMSampleBufferGetTotalSampleSize(
 	CMSampleBufferRef CM_NONNULL sbuf)		/*! @param sbuf
 												CMSampleBuffer being interrogated */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferGetFormatDescription
@@ -1472,7 +1475,7 @@
 CM_NULLABLE CMFormatDescriptionRef CMSampleBufferGetFormatDescription(
 	CMSampleBufferRef CM_NONNULL sbuf)		/*! @param sbuf
 												CMSampleBuffer being interrogated */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSampleBufferGetSampleAttachmentsArray
@@ -1495,39 +1498,39 @@
 	Boolean createIfNecessary)				/*! @param createIfNecessary
 												Specifies whether an empty array should be
 												created (if there are no sample attachments yet). */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CM_ASSUME_NONNULL_BEGIN
 
 // The following keys may be attached to individual samples via the CMSampleBufferGetSampleAttachmentsArray() interface:
 CM_EXPORT const CFStringRef kCMSampleAttachmentKey_NotSync  // CFBoolean (absence of this key implies Sync)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMSampleAttachmentKey_PartialSync  // CFBoolean (absence of this key implies not Partial Sync. If NotSync is false, PartialSync should be ignored.)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMSampleAttachmentKey_HasRedundantCoding  // kCFBooleanTrue, kCFBooleanFalse, or absent if unknown
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMSampleAttachmentKey_IsDependedOnByOthers  // kCFBooleanTrue, kCFBooleanFalse, or absent if unknown
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMSampleAttachmentKey_DependsOnOthers  // kCFBooleanTrue (e.g., non-I-frame), kCFBooleanFalse (e.g. I-frame), or absent if unknown
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMSampleAttachmentKey_EarlierDisplayTimesAllowed  // CFBoolean
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 // A frame is considered droppable if and only if kCMSampleAttachmentKey_IsDependedOnByOthers is present and set to kCFBooleanFalse.
 
 CM_EXPORT const CFStringRef kCMSampleAttachmentKey_DisplayImmediately  // CFBoolean
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMSampleAttachmentKey_DoNotDisplay  // CFBoolean
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 // The following keys may be attached to sample buffers using CMSetAttachment():
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_ResetDecoderBeforeDecoding  // CFBoolean
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_DrainAfterDecoding  // CFBoolean
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_PostNotificationWhenConsumed  // CFDictionary (client-defined)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_ResumeOutput  // CFNumber (ResumeTag)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleAttachmentKey_HEVCTemporalLevelInfo
@@ -1539,32 +1542,37 @@
 
 */
 CM_EXPORT const CFStringRef kCMSampleAttachmentKey_HEVCTemporalLevelInfo  // CFDictionary(kCMHEVCTemporalLevelInfoKey_*), optional.  Corresponds to 'tscl' sample group.
-							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
+							API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(6.0));
 
 CM_EXPORT const CFStringRef kCMHEVCTemporalLevelInfoKey_TemporalLevel					// CFNumber(Int)
-							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
+							API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMHEVCTemporalLevelInfoKey_ProfileSpace					// CFNumber(Int)
-							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
+							API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMHEVCTemporalLevelInfoKey_TierFlag						// CFNumber(Int)
-							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
+							API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMHEVCTemporalLevelInfoKey_ProfileIndex					// CFNumber(Int)
-							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
+							API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMHEVCTemporalLevelInfoKey_ProfileCompatibilityFlags		// CFData(4 bytes)
-							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
+							API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMHEVCTemporalLevelInfoKey_ConstraintIndicatorFlags		// CFData(6 bytes)
-							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
+							API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(6.0));
 CM_EXPORT const CFStringRef kCMHEVCTemporalLevelInfoKey_LevelIndex						// CFNumber(Int)
-							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
+							API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(6.0));
 
 CM_EXPORT const CFStringRef kCMSampleAttachmentKey_HEVCTemporalSubLayerAccess			// CFBoolean, optional.  Corresponds to 'tsas' sample group.
-							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
+							API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(6.0));
 
 CM_EXPORT const CFStringRef kCMSampleAttachmentKey_HEVCStepwiseTemporalSubLayerAccess  // CFBoolean, optional.  Corresponds to 'stsa' sample group.
-							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
+							API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(6.0));
 
 CM_EXPORT const CFStringRef kCMSampleAttachmentKey_HEVCSyncSampleNALUnitType			// CFNumber(Int), optional.  Corresponds to 'sync' sample group.
-							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
-
+	API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(6.0));
+	
+// The kCMSampleAttachmentKey_AudioIndependentSampleDecoderRefreshCount sample attachment
+// is only present if the audio sample is an IndependentFrame (IF, value is non-zero) or ImmediatePlayoutFrame (IPF, value is zero).
+CM_EXPORT const CFStringRef kCMSampleAttachmentKey_AudioIndependentSampleDecoderRefreshCount	// CFNumber(Int), optional.
+	API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
+	
 /*!
 	@constant	kCMSampleBufferAttachmentKey_TransitionID
 	@abstract	Marks a transition from one source of buffers (eg. song) to another
@@ -1576,7 +1584,7 @@
 		identifiable.  A CFNumberRef counter that increments with each transition is a simple example.
 */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_TransitionID
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferAttachmentKey_TrimDurationAtStart
@@ -1593,7 +1601,7 @@
 		a sample buffer will not adjust an explicitly-set OutputPresentationTimeStamp.
 */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_TrimDurationAtStart  // CFDictionary/CMTime, default 0
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferAttachmentKey_TrimDurationAtEnd
@@ -1604,7 +1612,7 @@
 		use CMTimeMakeFromDictionary to convert to CMTime.
 */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_TrimDurationAtEnd  // CFDictionary/CMTime, default 0
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferAttachmentKey_SpeedMultiplier
@@ -1620,7 +1628,7 @@
 		to clarify when each should be output.
 */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_SpeedMultiplier  // CFNumber, positive, default 1
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferAttachmentKey_Reverse
@@ -1630,7 +1638,7 @@
 
 */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_Reverse  // CFBoolean, default false
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferAttachmentKey_FillDiscontinuitiesWithSilence
@@ -1641,7 +1649,7 @@
 		discontinuity by generating silence for the time difference.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_FillDiscontinuitiesWithSilence  // CFBoolean, default false
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferAttachmentKey_EmptyMedia
@@ -1651,7 +1659,7 @@
 		Marker sample buffers with this attachment are used to announce the arrival of empty edits.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_EmptyMedia  // CFBoolean, default false
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferAttachmentKey_PermanentEmptyMedia
@@ -1661,7 +1669,7 @@
 		are used to indicate that no further samples are expected.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_PermanentEmptyMedia  // CFBoolean, default false
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferAttachmentKey_DisplayEmptyMediaImmediately
@@ -1673,7 +1681,7 @@
 		attachment.
  */
 CM_EXPORT const CFStringRef	kCMSampleBufferAttachmentKey_DisplayEmptyMediaImmediately
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferAttachmentKey_EndsPreviousSampleDuration
@@ -1685,7 +1693,7 @@
 		to provide the timestamp for calculating the final sample buffer's duration.
 */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_EndsPreviousSampleDuration  // CFBoolean, default false
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferAttachmentKey_SampleReferenceURL
@@ -1700,7 +1708,7 @@
 		 - have numSampleTimingEntries > 0 and numSampleSizeEntries > 0
 */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_SampleReferenceURL  // CFURL
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferAttachmentKey_SampleReferenceByteOffset
@@ -1715,7 +1723,7 @@
 		 - have numSampleTimingEntries > 0 and numSampleSizeEntries > 0
 */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_SampleReferenceByteOffset  // CFNumber, byte offset from beginning of URL to contiguous data
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferAttachmentKey_GradualDecoderRefresh
@@ -1724,7 +1732,7 @@
 		Sample buffers with this attachment may be used to identify the audio decoder refresh count.
 */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_GradualDecoderRefresh  // CFNumber, audio decoder refresh count
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_3);
+							API_AVAILABLE(macos(10.7), ios(4.3), tvos(9.0), watchos(6.0));
 	
 /*!
 	@constant	kCMSampleBufferAttachmentKey_DroppedFrameReason
@@ -1734,7 +1742,7 @@
 		frame.  This attachment identifies the reason for the droppage.
 */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_DroppedFrameReason  // CFString, frame drop reason
-							API_AVAILABLE(ios(6.0));
+							API_AVAILABLE(macos(10.9), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferDroppedFrameReason_FrameWasLate
@@ -1745,7 +1753,7 @@
 		caused by the client's processing taking too long.
 */
 CM_EXPORT const CFStringRef kCMSampleBufferDroppedFrameReason_FrameWasLate
-							API_AVAILABLE(ios(6.0));
+							API_AVAILABLE(macos(10.9), ios(6.0), tvos(9.0), watchos(6.0));
 	
 /*!
 	@constant	kCMSampleBufferDroppedFrameReason_OutOfBuffers
@@ -1756,7 +1764,7 @@
 		buffers for too long and can be alleviated by returning buffers to the provider.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferDroppedFrameReason_OutOfBuffers
-							API_AVAILABLE(ios(6.0));
+							API_AVAILABLE(macos(10.9), ios(6.0), tvos(9.0), watchos(6.0));
 	
 /*!
 	@constant	kCMSampleBufferDroppedFrameReason_Discontinuity
@@ -1767,7 +1775,7 @@
 		typically caused by the system being too busy.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferDroppedFrameReason_Discontinuity
-							API_AVAILABLE(ios(6.0));
+							API_AVAILABLE(macos(10.9), ios(6.0), tvos(9.0), watchos(6.0));
 	
 /*!
 	@constant	kCMSampleBufferAttachmentKey_DroppedFrameReasonInfo
@@ -1777,7 +1785,7 @@
 		frame. If present, this attachment provides additional information about the kCMSampleBufferAttachmentKey_DroppedFrameReason.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_DroppedFrameReasonInfo  
-							API_AVAILABLE(ios(7.0)); // CFString, dropped frame reason additional information
+							API_AVAILABLE(macos(10.10), ios(7.0), tvos(9.0), watchos(6.0)); // CFString, dropped frame reason additional information
 	
 /*!
 	@constant	kCMSampleBufferDroppedFrameReasonInfo_CameraModeSwitch
@@ -1788,7 +1796,7 @@
 		session is configured for still image capture on some devices.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferDroppedFrameReasonInfo_CameraModeSwitch
-							API_AVAILABLE(ios(7.0));
+							API_AVAILABLE(macos(10.10), ios(7.0), tvos(9.0), watchos(6.0));
 	
 	
 	
@@ -1801,15 +1809,14 @@
         during the capture.  This key will not be present in CMSampleBuffers coming from cameras without a lens stabilization module.
 */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_StillImageLensStabilizationInfo  // CFString, one of kCMSampleBufferLensStabilizationInfo_*
-							API_AVAILABLE(ios(9.0));
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 
 /*!
  @constant	kCMSampleBufferLensStabilizationInfo_Active
  @abstract	The lens stabilization module was active for the duration this buffer.
- @discussion
  */
 CM_EXPORT const CFStringRef kCMSampleBufferLensStabilizationInfo_Active  // CFString
-							API_AVAILABLE(ios(9.0));
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 
 /*!
  @constant	kCMSampleBufferLensStabilizationInfo_OutOfRange
@@ -1819,7 +1826,7 @@
 	compensate for the movement.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferLensStabilizationInfo_OutOfRange  // CFString
-							API_AVAILABLE(ios(9.0));
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 
 /*!
  @constant	kCMSampleBufferLensStabilizationInfo_Unavailable
@@ -1829,7 +1836,7 @@
 	to compensate for the motion of the device.  The module may be available at a later time.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferLensStabilizationInfo_Unavailable  // CFString
-							API_AVAILABLE(ios(9.0));
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 
 /*!
  @constant	kCMSampleBufferLensStabilizationInfo_Off
@@ -1838,7 +1845,7 @@
 	The value of kCMSampleBufferAttachmentKey_StillImageLensStabilizationInfo if the lens stabilization module was not used for this capture.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferLensStabilizationInfo_Off  // CFString
-							API_AVAILABLE(ios(9.0));
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 
 /*!
 	 @constant	kCMSampleBufferAttachmentKey_CameraIntrinsicMatrix
@@ -1852,7 +1859,7 @@
 			ox and oy are the coordinates of the principal point. The origin is the upper left of the frame.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_CameraIntrinsicMatrix  // CFData (matrix_float3x3)
-							API_AVAILABLE(ios(11.0));
+							API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(6.0));
 
 /*!
 	@constant	kCMSampleBufferAttachmentKey_ForceKeyFrame
@@ -1864,7 +1871,7 @@
 		Usual care should be taken when setting attachments on sample buffers whose orgins and destinations are ambiguous.  For example, CMSetAttachment() is not thread-safe, and CMSampleBuffers may be used in multiple sample buffer streams in a given system.  This can lead to crashes during concurrent access and/or unexpected behavior on alternate sample buffer streams.  Therefore, unless the orgin and destination of a sample buffer is known, the general recommended practice is to synthesize an empty sample buffer with this attachment alone and insert it into the sample buffer stream ahead of the concrete sample buffer rather than setting this attachment on the concrete sample buffer itself.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_ForceKeyFrame
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0); // CFBoolean
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0)); // CFBoolean
 
 CM_ASSUME_NONNULL_END
 
@@ -1891,7 +1898,7 @@
 												Function to be called for each individual sample. */
 	void * CM_NULLABLE refcon )				/*! @param refcon
 												Refcon to be passed to the callback function. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 #if __BLOCKS__
 /*!
@@ -1913,7 +1920,7 @@
 	OSStatus (^ CM_NONNULL CF_NOESCAPE handler)( CMSampleBufferRef CM_NONNULL sampleBuffer, CMItemCount index ) )
 											/*! @param handler
 												Block to be called for each individual sample. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+							API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0), watchos(6.0));
 #endif // __BLOCKS__
 
 CF_IMPLICIT_BRIDGING_DISABLED
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSimpleQueue.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSimpleQueue.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSimpleQueue.h	2018-10-19 17:06:28.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSimpleQueue.h	2019-06-02 01:40:02.000000000 -0400
@@ -64,7 +64,7 @@
 	kCMSimpleQueueError_RequiredParameterMissing			= -12771,
 	kCMSimpleQueueError_ParameterOutOfRange					= -12772,
 	kCMSimpleQueueError_QueueIsFull							= -12773,
-};
+} API_AVAILABLE(macos(10.7), ios(5.0), tvos(9.0), watchos(6.0));
 
 //=============================================================================
 //	Types
@@ -75,7 +75,7 @@
 	@abstract	A reference to a CMSimpleQueue, a CF object that implements a simple lockless queue of (void *) elements.
 		
 */
-typedef struct CM_BRIDGED_TYPE(id) opaqueCMSimpleQueue *CMSimpleQueueRef;
+typedef struct CM_BRIDGED_TYPE(id) opaqueCMSimpleQueue *CMSimpleQueueRef API_AVAILABLE(macos(10.7), ios(5.0), tvos(9.0), watchos(6.0));
 
 //=============================================================================
 
@@ -88,7 +88,7 @@
 */
 CM_EXPORT
 CFTypeID CMSimpleQueueGetTypeID(void)
-			__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
+			API_AVAILABLE(macos(10.7), ios(5.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSimpleQueueCreate
@@ -106,7 +106,7 @@
 																given time).  Required (must not be 0).  Must be a positive value. */
 	CM_RETURNS_RETAINED_PARAMETER CMSimpleQueueRef CM_NULLABLE * CM_NONNULL queueOut)		/*! @param queueOut Returned newly created queue is written to this address.
 																Must not be NULL. */
-		__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
+		API_AVAILABLE(macos(10.7), ios(5.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSimpleQueueEnqueue
@@ -121,7 +121,7 @@
 	const void * CM_NONNULL element)		/*! @param element
 												Element to enqueue. Must not be NULL (NULL is returned from Dequeue
 												to indicate an empty queue). */
-		__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
+		API_AVAILABLE(macos(10.7), ios(5.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSimpleQueueDequeue
@@ -133,7 +133,7 @@
 const void * CM_NULLABLE CMSimpleQueueDequeue(
 	CMSimpleQueueRef CM_NONNULL queue) 	/*! @param queue
 											The queue from which to dequeue an element. Must not be NULL. */
-		__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
+		API_AVAILABLE(macos(10.7), ios(5.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSimpleQueueGetHead
@@ -145,7 +145,7 @@
 const void * CM_NULLABLE CMSimpleQueueGetHead(
 	CMSimpleQueueRef CM_NONNULL queue) 	/*! @param queue
 											The queue from which to get the head element. Must not be NULL. */
-		__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
+		API_AVAILABLE(macos(10.7), ios(5.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSimpleQueueReset
@@ -160,7 +160,7 @@
 OSStatus CMSimpleQueueReset(
 	CMSimpleQueueRef CM_NONNULL queue) 	/*! @param queue
 											The queue to reset. Must not be NULL. */
-		__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
+		API_AVAILABLE(macos(10.7), ios(5.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSimpleQueueGetCapacity
@@ -172,7 +172,7 @@
 int32_t CMSimpleQueueGetCapacity(
 	CMSimpleQueueRef CM_NONNULL queue) 	/*! @param queue
 											The queue being interrogated. Must not be NULL. */
-		__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
+		API_AVAILABLE(macos(10.7), ios(5.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSimpleQueueGetCount
@@ -183,7 +183,7 @@
 int32_t CMSimpleQueueGetCount(
 	CMSimpleQueueRef CM_NONNULL queue) 	/*! @param queue
 											The queue being interrogated. Must not be NULL. */
-		__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
+		API_AVAILABLE(macos(10.7), ios(5.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@define		CMSimpleQueueGetFullness
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSync.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSync.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSync.h	2018-10-14 00:05:42.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSync.h	2019-05-24 01:12:11.000000000 -0400
@@ -37,7 +37,7 @@
 		Additionally, the CMSync infrastructure monitors relative drift between CMClocks.
 */
 
-typedef struct CM_BRIDGED_TYPE(id) OpaqueCMClock* CMClockRef; // a CF type; use CFRetain and CFRelease
+typedef struct CM_BRIDGED_TYPE(id) OpaqueCMClock* CMClockRef API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0)); // a CF type; use CFRetain and CFRelease
 
 /*!
 	@typedef	CMTimebase
@@ -57,9 +57,9 @@
 		the timebase's time changes relative to the ultimate master clock.
 */
 
-typedef struct CM_BRIDGED_TYPE(id) OpaqueCMTimebase* CMTimebaseRef; // a CF type; use CFRetain and CFRelease
+typedef struct CM_BRIDGED_TYPE(id) OpaqueCMTimebase* CMTimebaseRef API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0)); // a CF type; use CFRetain and CFRelease
 
-typedef CM_BRIDGED_TYPE(id) CFTypeRef CMClockOrTimebaseRef; // used in argument lists and function results to indicate that either may be passed
+typedef CM_BRIDGED_TYPE(id) CFTypeRef CMClockOrTimebaseRef API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0)); // used in argument lists and function results to indicate that either may be passed
 
 
 // CMClock error codes
@@ -73,7 +73,7 @@
 	kCMClockError_InvalidParameter			= -12746,
 	kCMClockError_AllocationFailed			= -12747,
 	kCMClockError_UnsupportedOperation		= -12756,
-};
+} API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 // CMTimebase error codes
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
@@ -87,7 +87,7 @@
 	kCMTimebaseError_AllocationFailed			= -12750,
 	kCMTimebaseError_TimerIntervalTooShort		= -12751,
 	kCMTimebaseError_ReadOnly					= -12757,
-};
+} API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 // CMSync error codes
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
@@ -100,7 +100,7 @@
 	kCMSyncError_InvalidParameter			= -12753,
 	kCMSyncError_AllocationFailed			= -12754,
 	kCMSyncError_RateMustBeNonZero			= -12755,
-};
+} API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMClockGetTypeID
@@ -108,7 +108,7 @@
 */
 CM_EXPORT CFTypeID
 CMClockGetTypeID( void )
-	__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+	API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMClockGetHostTimeClock
@@ -119,7 +119,7 @@
 */
 CM_EXPORT CMClockRef CM_NONNULL
 CMClockGetHostTimeClock( void )
-	__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+	API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMClockConvertHostTimeToSystemUnits
@@ -132,7 +132,7 @@
 */
 CM_EXPORT uint64_t
 CMClockConvertHostTimeToSystemUnits( CMTime hostTime )
-	__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+	API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMClockMakeHostTimeFromSystemUnits
@@ -145,7 +145,7 @@
 */
 CM_EXPORT CMTime
 CMClockMakeHostTimeFromSystemUnits( uint64_t hostTime )
-	__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+	API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 		
 /*!
 	@function	CMClockGetTime
@@ -154,7 +154,7 @@
 CM_EXPORT CMTime
 CMClockGetTime( 
 		CMClockRef CM_NONNULL clock )
-	__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+	API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMClockGetAnchorTime
@@ -166,7 +166,7 @@
 		CMClockRef CM_NONNULL clock,
 		CMTime * CM_NONNULL clockTimeOut,
 		CMTime * CM_NONNULL referenceClockTimeOut )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMClockMightDrift
@@ -176,7 +176,7 @@
 CMClockMightDrift(
 		CMClockRef CM_NONNULL clock,
 		CMClockRef CM_NONNULL otherClock )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMClockInvalidate
@@ -189,7 +189,7 @@
 CM_EXPORT void
 CMClockInvalidate(
 		CMClockRef CM_NONNULL clock )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 		
 
 /*!
@@ -198,7 +198,7 @@
 */
 CM_EXPORT CFTypeID
 CMTimebaseGetTypeID( void )
-	__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+	API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_DISABLED
 
@@ -214,7 +214,7 @@
 		CFAllocatorRef CM_NULLABLE allocator,
 		CMClockRef CM_NONNULL masterClock,
 		CM_RETURNS_RETAINED_PARAMETER CMTimebaseRef CM_NULLABLE * CM_NONNULL timebaseOut )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimebaseCreateWithMasterTimebase
@@ -227,7 +227,7 @@
 		CFAllocatorRef CM_NULLABLE allocator,
 		CMTimebaseRef CM_NONNULL masterTimebase,
 		CM_RETURNS_RETAINED_PARAMETER CMTimebaseRef CM_NULLABLE * CM_NONNULL timebaseOut )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -240,7 +240,7 @@
 CM_EXPORT CMTimebaseRef CM_NULLABLE
 CMTimebaseCopyMasterTimebase(
 		CMTimebaseRef CM_NONNULL timebase )
-			__OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+			API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimebaseCopyMasterClock
@@ -251,7 +251,7 @@
 CM_EXPORT CMClockRef CM_NULLABLE
 CMTimebaseCopyMasterClock(
 		CMTimebaseRef CM_NONNULL timebase )
-			__OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+			API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimebaseCopyMaster
@@ -262,7 +262,7 @@
 CM_EXPORT CMClockOrTimebaseRef CM_NONNULL
 CMTimebaseCopyMaster(
 		CMTimebaseRef CM_NONNULL timebase )
-			__OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+			API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimebaseCopyUltimateMasterClock
@@ -271,7 +271,7 @@
 CM_EXPORT CMClockRef CM_NONNULL
 CMTimebaseCopyUltimateMasterClock(
 		CMTimebaseRef CM_NONNULL timebase )
-			__OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+			API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 		
 /*!
 	@function	CMTimebaseGetMasterTimebase
@@ -283,7 +283,7 @@
 CM_EXPORT CMTimebaseRef CM_NULLABLE
 CMTimebaseGetMasterTimebase(
 		CMTimebaseRef CM_NONNULL timebase )
-			API_DEPRECATED_WITH_REPLACEMENT("CMTimebaseCopyMasterTimebase", macosx(10.8, 10.11), ios(6.0, 9.0));
+			API_DEPRECATED_WITH_REPLACEMENT("CMTimebaseCopyMasterTimebase", macos(10.8, 10.11), ios(6.0, 9.0), tvos(9.0, 9.0)) API_UNAVAILABLE(watchos);
 
 /*!
 	@function	CMTimebaseGetMasterClock
@@ -295,7 +295,7 @@
 CM_EXPORT CMClockRef CM_NULLABLE
 CMTimebaseGetMasterClock(
 		CMTimebaseRef CM_NONNULL timebase )
-			API_DEPRECATED_WITH_REPLACEMENT("CMTimebaseCopyMasterClock", macosx(10.8, 10.11), ios(6.0, 9.0));
+			API_DEPRECATED_WITH_REPLACEMENT("CMTimebaseCopyMasterClock", macos(10.8, 10.11), ios(6.0, 9.0), tvos(9.0, 9.0)) API_UNAVAILABLE(watchos);
 
 /*!
 	@function	CMTimebaseGetMaster
@@ -308,7 +308,7 @@
 CM_EXPORT CMClockOrTimebaseRef CM_NULLABLE
 CMTimebaseGetMaster(
 		CMTimebaseRef CM_NONNULL timebase )
-			API_DEPRECATED_WITH_REPLACEMENT("CMTimebaseCopyMaster", macosx(10.8, 10.11), ios(6.0, 9.0));
+			API_DEPRECATED_WITH_REPLACEMENT("CMTimebaseCopyMaster", macos(10.8, 10.11), ios(6.0, 9.0), tvos(9.0, 9.0)) API_UNAVAILABLE(watchos);
 
 /*!
 	@function	CMTimebaseGetUltimateMasterClock
@@ -319,7 +319,7 @@
 CM_EXPORT CMClockRef CM_NULLABLE
 CMTimebaseGetUltimateMasterClock(
 		CMTimebaseRef CM_NONNULL timebase )
-			API_DEPRECATED_WITH_REPLACEMENT("CMTimebaseCopyUltimateMasterClock", macosx(10.8, 10.11), ios(6.0, 9.0));
+			API_DEPRECATED_WITH_REPLACEMENT("CMTimebaseCopyUltimateMasterClock", macos(10.8, 10.11), ios(6.0, 9.0), tvos(9.0, 9.0)) API_UNAVAILABLE(watchos);
 		
 /*!
 	@function	CMTimebaseGetTime
@@ -328,7 +328,7 @@
 CM_EXPORT CMTime
 CMTimebaseGetTime( 
 		CMTimebaseRef CM_NONNULL timebase )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimebaseGetTimeWithTimeScale
@@ -339,7 +339,7 @@
 		CMTimebaseRef CM_NONNULL timebase,
 		CMTimeScale timescale,
 		CMTimeRoundingMethod method)
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimebaseSetTime
@@ -349,7 +349,7 @@
 CMTimebaseSetTime( 
 		CMTimebaseRef CM_NONNULL timebase,
 		CMTime time )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimebaseSetAnchorTime
@@ -366,7 +366,7 @@
 		CMTimebaseRef CM_NONNULL timebase,
 		CMTime timebaseTime,
 		CMTime immediateMasterTime)
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimebaseGetRate
@@ -378,7 +378,7 @@
 CM_EXPORT Float64 
 CMTimebaseGetRate( 
 		CMTimebaseRef CM_NONNULL timebase )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimebaseGetTimeAndRate
@@ -392,7 +392,7 @@
 		CMTimebaseRef CM_NONNULL timebase,
 		CMTime * CM_NULLABLE timeOut,
 		Float64 * CM_NULLABLE rateOut )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimebaseSetRate
@@ -402,7 +402,7 @@
 CMTimebaseSetRate( 
 		CMTimebaseRef CM_NONNULL timebase,
 		Float64 rate )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 		
 /*!
 	@function	CMTimebaseSetRateAndAnchorTime
@@ -423,7 +423,7 @@
 		Float64 rate,
 		CMTime timebaseTime,
 		CMTime immediateMasterTime)
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimebaseGetEffectiveRate
@@ -437,7 +437,7 @@
 CM_EXPORT Float64
 CMTimebaseGetEffectiveRate(
 		CMTimebaseRef CM_NONNULL timebase )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimebaseAddTimer
@@ -458,7 +458,7 @@
 		CMTimebaseRef CM_NONNULL timebase,
 		CFRunLoopTimerRef CM_NONNULL timer,
 		CFRunLoopRef CM_NONNULL runloop )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 #define kCMTimebaseVeryLongCFTimeInterval	(CFTimeInterval)(256.0 * 365.0 * 24.0 * 60.0 * 60.0)	// quite a while
 #define kCMTimebaseFarFutureCFAbsoluteTime	((CFAbsoluteTime)kCMTimebaseVeryLongCFTimeInterval)		// quite a while from 2001
@@ -476,7 +476,7 @@
 CMTimebaseRemoveTimer( 
 		CMTimebaseRef CM_NONNULL timebase,
 		CFRunLoopTimerRef CM_NONNULL timer )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimebaseSetTimerNextFireTime
@@ -503,7 +503,7 @@
 		CFRunLoopTimerRef CM_NONNULL timer,
 		CMTime fireTime,
 		uint32_t flags ) // reserved, pass zero
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimebaseSetTimerToFireImmediately
@@ -519,7 +519,7 @@
 CMTimebaseSetTimerToFireImmediately( 
 		CMTimebaseRef CM_NONNULL timebase,
 		CFRunLoopTimerRef CM_NONNULL timer )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 
 /*!
@@ -544,7 +544,7 @@
 CMTimebaseAddTimerDispatchSource( 
 		CMTimebaseRef CM_NONNULL timebase,
 		dispatch_source_t CM_NONNULL timerSource )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 
 /*!
@@ -560,7 +560,7 @@
 CMTimebaseRemoveTimerDispatchSource( 
 		CMTimebaseRef CM_NONNULL timebase,
 		dispatch_source_t CM_NONNULL timerSource )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimebaseSetTimerDispatchSourceNextFireTime
@@ -587,7 +587,7 @@
 		dispatch_source_t CM_NONNULL timerSource,
 		CMTime fireTime,
 		uint32_t flags ) // reserved, pass zero
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimebaseSetTimerDispatchSourceToFireImmediately
@@ -604,7 +604,7 @@
 CMTimebaseSetTimerDispatchSourceToFireImmediately( 
 		CMTimebaseRef CM_NONNULL timebase,
 		dispatch_source_t CM_NONNULL timerSource )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 
 
@@ -626,7 +626,7 @@
 CMSyncGetRelativeRate( 
 		CMClockOrTimebaseRef CM_NONNULL ofClockOrTimebase,
 		CMClockOrTimebaseRef CM_NONNULL relativeToClockOrTimebase )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 		
 /*!
 	@function	CMSyncGetRelativeRateAndAnchorTime
@@ -645,7 +645,7 @@
 		Float64* CM_NULLABLE outRelativeRate,
 		CMTime* CM_NULLABLE outOfClockOrTimebaseAnchorTime,
 		CMTime* CM_NULLABLE outRelativeToClockOrTimebaseAnchorTime)
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSyncConvertTime
@@ -662,7 +662,7 @@
 		CMTime time, 
 		CMClockOrTimebaseRef CM_NONNULL fromClockOrTimebase,
 		CMClockOrTimebaseRef CM_NONNULL toClockOrTimebase )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMSyncMightDrift
@@ -675,7 +675,7 @@
 CMSyncMightDrift(
 		CMClockOrTimebaseRef CM_NONNULL clockOrTimebase1,
 		CMClockOrTimebaseRef CM_NONNULL clockOrTimebase2 )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 		
 /*!
 	@function	CMSyncGetTime
@@ -690,28 +690,28 @@
 CM_EXPORT CMTime
 CMSyncGetTime(
 		CMClockOrTimebaseRef CM_NONNULL clockOrTimebase )
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+			API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimebaseNotificationBarrier
 	@abstract	Requests that the timebase wait until it is not posting any notifications.
 */
 CM_EXPORT OSStatus	CMTimebaseNotificationBarrier(CMTimebaseRef CM_NONNULL timebase )
-						__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+						API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 	
 CM_ASSUME_NONNULL_BEGIN
 
 // Posted by a timebase after a change in effective rate.  
 CM_EXPORT const CFStringRef kCMTimebaseNotification_EffectiveRateChanged
-								__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+								API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 // Posted by a timebase after a discontinuous time jump.
 CM_EXPORT const CFStringRef kCMTimebaseNotification_TimeJumped
-								__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
+								API_AVAILABLE(macos(10.8), ios(6.0), tvos(9.0), watchos(6.0));
 
 // Payload key for the time at which a change in effective rate or a discontinuous time jump occurred.
 CM_EXPORT const CFStringRef kCMTimebaseNotificationKey_EventTime
-								__OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+								API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
 
 CM_ASSUME_NONNULL_END
 CF_IMPLICIT_BRIDGING_DISABLED
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTextMarkup.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTextMarkup.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTextMarkup.h	2018-10-16 01:39:09.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTextMarkup.h	2019-06-02 01:40:02.000000000 -0400
@@ -42,7 +42,7 @@
                 red, green and blue components are interpreted in the sRGB color space. The alpha indicates the opacity from 0.0 for transparent to
                 1.0 for 100% opaque.
 */
-CM_EXPORT const CFStringRef kCMTextMarkupAttribute_ForegroundColorARGB __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_6_0);
+CM_EXPORT const CFStringRef kCMTextMarkupAttribute_ForegroundColorARGB API_AVAILABLE(macos(10.9), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
     @const      kCMTextMarkupAttribute_BackgroundColorARGB
@@ -59,7 +59,7 @@
                 If used, this attribute must be applied to the entire attributed string (i.e.,
                 CFRangeMake(0, CFAttributedStringGetLength(...))).
 */
-CM_EXPORT const CFStringRef kCMTextMarkupAttribute_BackgroundColorARGB __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_6_0);
+CM_EXPORT const CFStringRef kCMTextMarkupAttribute_BackgroundColorARGB API_AVAILABLE(macos(10.9), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
     @const      kCMTextMarkupAttribute_CharacterBackgroundColorARGB
@@ -69,7 +69,7 @@
                 red, green and blue components are interpreted in the sRGB color space. The alpha indicates the opacity from 0.0 for transparent to
                 1.0 for 100% opaque.
  */
-CM_EXPORT const CFStringRef kCMTextMarkupAttribute_CharacterBackgroundColorARGB __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+CM_EXPORT const CFStringRef kCMTextMarkupAttribute_CharacterBackgroundColorARGB API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
 
 /*!
     @const      kCMTextMarkupAttribute_BoldStyle
@@ -80,7 +80,7 @@
                 with a bold style. Other styles such as italic may or may 
                 not be used as well.
 */
-CM_EXPORT const CFStringRef kCMTextMarkupAttribute_BoldStyle __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_6_0);
+CM_EXPORT const CFStringRef kCMTextMarkupAttribute_BoldStyle API_AVAILABLE(macos(10.9), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
     @const      kCMTextMarkupAttribute_ItalicStyle
@@ -91,7 +91,7 @@
                 with an italic style. Other styles such as bold may or may not 
                 be used as well.
 */
-CM_EXPORT const CFStringRef kCMTextMarkupAttribute_ItalicStyle __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_6_0);
+CM_EXPORT const CFStringRef kCMTextMarkupAttribute_ItalicStyle API_AVAILABLE(macos(10.9), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
     @const      kCMTextMarkupAttribute_UnderlineStyle
@@ -103,7 +103,7 @@
                 with an underline. Other styles such as bold may or may not 
                 be used as well.
 */
-CM_EXPORT const CFStringRef kCMTextMarkupAttribute_UnderlineStyle __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_6_0);
+CM_EXPORT const CFStringRef kCMTextMarkupAttribute_UnderlineStyle API_AVAILABLE(macos(10.9), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
     @const      kCMTextMarkupAttribute_FontFamilyName
@@ -115,7 +115,7 @@
                 When vended by legible output, an attributed string will have at most one of kCMTextMarkupAttribute_FontFamilyName or
                 kCMTextMarkupAttribute_GenericFontFamilyName associated with each character.
 */
-CM_EXPORT const CFStringRef kCMTextMarkupAttribute_FontFamilyName __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_6_0);
+CM_EXPORT const CFStringRef kCMTextMarkupAttribute_FontFamilyName API_AVAILABLE(macos(10.9), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
     @const      kCMTextMarkupAttribute_GenericFontFamilyName
@@ -159,7 +159,7 @@
  
                 Concrete fonts are specified using the kCMTextMarkupAttribute_FontFamilyName attribute also defined in this header.
 */
-CM_EXPORT const CFStringRef kCMTextMarkupAttribute_GenericFontFamilyName __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+CM_EXPORT const CFStringRef kCMTextMarkupAttribute_GenericFontFamilyName API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@abstract   Values for kCMTextMarkupAttribute_GenericFontFamilyName. 
@@ -201,18 +201,18 @@
 	@const      kCMTextMarkupGenericFontName_SmallCapital
  				The generic font name indicating a font with lowercase letters set as small capitals. E.g., Engravers Gothic
  */
-CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_Default               __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_Serif                 __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_SansSerif             __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_Monospace             __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_ProportionalSerif     __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_ProportionalSansSerif __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_MonospaceSerif        __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_MonospaceSansSerif    __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_Casual                __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_Cursive               __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_Fantasy               __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_SmallCapital          __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_Default               API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_Serif                 API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_SansSerif             API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_Monospace             API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_ProportionalSerif     API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_ProportionalSansSerif API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_MonospaceSerif        API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_MonospaceSansSerif    API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_Casual                API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_Cursive               API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_Fantasy               API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT  const CFStringRef kCMTextMarkupGenericFontName_SmallCapital          API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
 
 
 /*!
@@ -221,7 +221,7 @@
  
     @discussion Value must be a non-negative CFNumber.  This is a number holding a percentage of the height of the video frame.  For example, a value of 5 indicates that the base font size should be 5% of the height of the video.
 */
-CM_EXPORT const CFStringRef kCMTextMarkupAttribute_BaseFontSizePercentageRelativeToVideoHeight __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+CM_EXPORT const CFStringRef kCMTextMarkupAttribute_BaseFontSizePercentageRelativeToVideoHeight API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
 
 /*!
     @const      kCMTextMarkupAttribute_RelativeFontSize
@@ -233,7 +233,7 @@
                 indicates 80% of the default font size.  The value 100 indicates no size
                 difference and is the default.
 */
-CM_EXPORT const CFStringRef kCMTextMarkupAttribute_RelativeFontSize __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_6_0);
+CM_EXPORT const CFStringRef kCMTextMarkupAttribute_RelativeFontSize API_AVAILABLE(macos(10.9), ios(6.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@const      kCMTextMarkupAttribute_VerticalLayout
@@ -248,7 +248,7 @@
 				If used, this attribute must be applied to the entire attributed string (i.e., 
                 CFRangeMake(0, CFAttributedStringGetLength(...))).
 */
-CM_EXPORT const CFStringRef kCMTextMarkupAttribute_VerticalLayout __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+CM_EXPORT const CFStringRef kCMTextMarkupAttribute_VerticalLayout API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@abstract   Values for kCMTextMarkupAttribute_VerticalLayout. 
@@ -259,8 +259,8 @@
 	@const      kCMTextVerticalLayout_RightToLeft
 				Newly added vertical lines are added from the right toward the left.
 */
-CM_EXPORT const CFStringRef kCMTextVerticalLayout_LeftToRight __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT const CFStringRef kCMTextVerticalLayout_RightToLeft __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+CM_EXPORT const CFStringRef kCMTextVerticalLayout_LeftToRight API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMTextVerticalLayout_RightToLeft API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
 
 
 /*!
@@ -279,7 +279,7 @@
 				If used, this attribute must be applied to the entire attributed string (i.e., 
                 CFRangeMake(0, CFAttributedStringGetLength(...))).
 */
-CM_EXPORT const CFStringRef kCMTextMarkupAttribute_Alignment __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+CM_EXPORT const CFStringRef kCMTextMarkupAttribute_Alignment API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@abstract   Values for kCMTextMarkupAttribute_Alignment. 
@@ -309,11 +309,11 @@
 				kCMTextMarkupAlignmentType_End for vertical text, authors are discouraged from using kCMTextMarkupAlignmentType_Right
 				for vertical text.
 */
-CM_EXPORT const CFStringRef kCMTextMarkupAlignmentType_Start __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT const CFStringRef kCMTextMarkupAlignmentType_Middle __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT const CFStringRef kCMTextMarkupAlignmentType_End __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT const CFStringRef kCMTextMarkupAlignmentType_Left __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT const CFStringRef kCMTextMarkupAlignmentType_Right __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+CM_EXPORT const CFStringRef kCMTextMarkupAlignmentType_Start API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMTextMarkupAlignmentType_Middle API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMTextMarkupAlignmentType_End API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMTextMarkupAlignmentType_Left API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT const CFStringRef kCMTextMarkupAlignmentType_Right API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
 
 
 /*!
@@ -331,7 +331,7 @@
 				 If used, this attribute must be applied to the entire attributed string (i.e., 
                  CFRangeMake(0, CFAttributedStringGetLength(...))).
 */
-CM_EXPORT const CFStringRef kCMTextMarkupAttribute_TextPositionPercentageRelativeToWritingDirection __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0); 
+CM_EXPORT const CFStringRef kCMTextMarkupAttribute_TextPositionPercentageRelativeToWritingDirection API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0)); 
 
 /*!
 	@const      kCMTextMarkupAttribute_OrthogonalLinePositionPercentageRelativeToWritingDirection
@@ -351,7 +351,7 @@
 				If used, this attribute must be applied to the entire attributed string (i.e., 
                 CFRangeMake(0, CFAttributedStringGetLength(...))).
 */
-CM_EXPORT const CFStringRef kCMTextMarkupAttribute_OrthogonalLinePositionPercentageRelativeToWritingDirection __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+CM_EXPORT const CFStringRef kCMTextMarkupAttribute_OrthogonalLinePositionPercentageRelativeToWritingDirection API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
 	
 /*!
 	@const      kCMTextMarkupAttribute_WritingDirectionSizePercentage
@@ -367,7 +367,7 @@
 				If used, this attribute must be applied to the entire attributed string (i.e., 
                 CFRangeMake(0, CFAttributedStringGetLength(...))).
 */
-CM_EXPORT const CFStringRef kCMTextMarkupAttribute_WritingDirectionSizePercentage __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+CM_EXPORT const CFStringRef kCMTextMarkupAttribute_WritingDirectionSizePercentage API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@const      kCMTextMarkupAttribute_CharacterEdgeStyle
@@ -383,7 +383,7 @@
 				The absence of this attribute should be treated as though kCMTextMarkupCharacterEdgeStyle_None
 				is specified.
  */
-CM_EXPORT const CFStringRef kCMTextMarkupAttribute_CharacterEdgeStyle __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+CM_EXPORT const CFStringRef kCMTextMarkupAttribute_CharacterEdgeStyle API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@abstract   Values for kCMTextMarkupAttribute_CharacterEdgeStyle. 
@@ -403,11 +403,11 @@
 	@const      kCMTextMarkupCharacterEdgeStyle_DropShadow
 				The character edge style indicating a drop shadow should be drawn.
  */
-CM_EXPORT  const CFStringRef kCMTextMarkupCharacterEdgeStyle_None       __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT  const CFStringRef kCMTextMarkupCharacterEdgeStyle_Raised     __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT  const CFStringRef kCMTextMarkupCharacterEdgeStyle_Depressed  __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT  const CFStringRef kCMTextMarkupCharacterEdgeStyle_Uniform    __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
-CM_EXPORT  const CFStringRef kCMTextMarkupCharacterEdgeStyle_DropShadow __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+CM_EXPORT  const CFStringRef kCMTextMarkupCharacterEdgeStyle_None       API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT  const CFStringRef kCMTextMarkupCharacterEdgeStyle_Raised     API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT  const CFStringRef kCMTextMarkupCharacterEdgeStyle_Depressed  API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT  const CFStringRef kCMTextMarkupCharacterEdgeStyle_Uniform    API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
+CM_EXPORT  const CFStringRef kCMTextMarkupCharacterEdgeStyle_DropShadow API_AVAILABLE(macos(10.9), ios(7.0), tvos(9.0), watchos(6.0));
 
 CM_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTime.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTime.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTime.h	2018-10-16 01:39:37.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTime.h	2019-06-01 16:40:10.000000000 -0400
@@ -42,7 +42,7 @@
 	@typedef	CMTimeValue
 	@abstract	Numerator of rational CMTime.
 */
-typedef int64_t CMTimeValue;
+typedef int64_t CMTimeValue API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef	CMTimeScale
@@ -51,14 +51,14 @@
 				Note: kCMTimeMaxTimescale is NOT a good choice of timescale for movie files.  
 				(Recommended timescales for movie files range from 600 to 90000.)
 */
-typedef int32_t CMTimeScale;
+typedef int32_t CMTimeScale API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 #define kCMTimeMaxTimescale 0x7fffffffL
 
 /*!
 	@typedef	CMTimeEpoch
 	@abstract	Epoch (eg, loop number) to which a CMTime refers.
 */
-typedef int64_t CMTimeEpoch;
+typedef int64_t CMTimeEpoch API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@enum		CMTimeFlags
@@ -80,7 +80,7 @@
 	kCMTimeFlags_NegativeInfinity = 1UL<<3,
 	kCMTimeFlags_Indefinite = 1UL<<4,
 	kCMTimeFlags_ImpliedValueFlagsMask = kCMTimeFlags_PositiveInfinity | kCMTimeFlags_NegativeInfinity | kCMTimeFlags_Indefinite
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef	CMTime
@@ -96,7 +96,7 @@
 												 Will be used during comparison: greater epochs happen after lesser ones. 
 												 Additions/subtraction is only possible within a single epoch,
 												 however, since epoch length may be unknown/variable. */
-} CMTime;
+} CMTime API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTIME_IS_VALID
@@ -164,31 +164,31 @@
 													Do not test against this using (time == kCMTimeInvalid), there are many
 													CMTimes other than this that are also invalid.
 													Use !CMTIME_IS_VALID(time) instead. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CMTime kCMTimeIndefinite		/*! @constant kCMTimeIndefinite
 													Use this constant to initialize an indefinite CMTime (eg. duration of a live
 													broadcast).  Do not test against this using (time == kCMTimeIndefinite),
 													there are many CMTimes other than this that are also indefinite.
 													Use CMTIME_IS_INDEFINITE(time) instead. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CMTime kCMTimePositiveInfinity	/*! @constant kCMTimePositiveInfinity 
 													Use this constant to initialize a CMTime to +infinity.
 													Do not test against this using (time == kCMTimePositiveInfinity),
 													there are many CMTimes other than this that are also +infinity.
 													Use CMTIME_IS_POSITIVEINFINITY(time) instead. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CMTime kCMTimeNegativeInfinity	/*! @constant kCMTimeNegativeInfinity 
 													Use this constant to initialize a CMTime to -infinity.
 													Do not test against this using (time == kCMTimeNegativeInfinity),
 													there are many CMTimes other than this that are also -infinity.
 													Use CMTIME_IS_NEGATIVEINFINITY(time) instead. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 CM_EXPORT const CMTime kCMTimeZero				/*! @constant kCMTimeZero 
 													Use this constant to initialize a CMTime to 0.
 													Do not test against this using (time == kCMTimeZero),
 													there are many CMTimes other than this that are also 0.
 													Use CMTimeCompare(time, kCMTimeZero) instead. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeMake
@@ -199,7 +199,7 @@
 CMTime CMTimeMake(
 				int64_t value,		/*! @param value		Initializes the value field of the resulting CMTime. */
 				int32_t timescale)	/*! @param timescale	Initializes the timescale field of the resulting CMTime. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeMakeWithEpoch
@@ -211,7 +211,7 @@
 				int64_t value,		/*! @param value Initializes the value field of the resulting CMTime. */
 				int32_t timescale,	/*! @param timescale Initializes the scale field of the resulting CMTime. */
 				int64_t epoch)		/*! @param epoch Initializes the epoch field of the resulting CMTime. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 				
 
 /*!
@@ -229,7 +229,7 @@
 CMTime CMTimeMakeWithSeconds(
 				Float64 seconds,
 				int32_t preferredTimescale)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeGetSeconds
@@ -242,7 +242,7 @@
 CM_EXPORT 
 Float64 CMTimeGetSeconds(
 				CMTime time)
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@enum CMTimeRoundingMethod
@@ -272,7 +272,7 @@
 	kCMTimeRoundingMethod_RoundTowardNegativeInfinity = 6,
 	
 	kCMTimeRoundingMethod_Default = kCMTimeRoundingMethod_RoundHalfAwayFromZero
-};
+} API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeConvertScale
@@ -287,7 +287,7 @@
 				CMTime time,					/*! @param time		Source CMTime. */
 				int32_t newTimescale,			/*! @param newTimescale	The requested timescale for the converted result CMTime. */
 				CMTimeRoundingMethod method)	/*! @param method	The requested rounding method. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeAdd
@@ -332,7 +332,7 @@
 CMTime CMTimeAdd(
 				CMTime lhs,				/*! @param lhs			A CMTime to be added. */
 				CMTime rhs)				/*! @param rhs			Another CMTime to be added. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 
 /*!
@@ -378,7 +378,7 @@
 CMTime CMTimeSubtract(
 				CMTime lhs,		/*! @param lhs		The CMTime from which the rhs will be subtracted. */
 				CMTime rhs)		/*! @param rhs		The CMTime that will be subtracted from the lhs. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 
 /*!
@@ -406,7 +406,7 @@
 CMTime CMTimeMultiply(
 				CMTime time,			/*! @param time			The CMTime that will be multiplied. */
 				int32_t multiplier)		/*! @param multiplier	The integer it will be multiplied by. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeMultiplyByFloat64
@@ -435,7 +435,7 @@
 CMTime CMTimeMultiplyByFloat64(
 				CMTime time,			/*! @param time			The CMTime that will be multiplied. */
 				Float64 multiplier)		/*! @param multiplier	The Float64 it will be multiplied by. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeMultiplyByRatio
@@ -463,7 +463,7 @@
 				CMTime time,			/*! @param time			The CMTime to be multiplied then divided. */
 				int32_t multiplier,		/*! @param multiplier	The value by which to multiply. */
 				int32_t divisor)		/*! @param divisor	The value by which to divide. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_7_1);
+							API_AVAILABLE(macos(10.10), ios(7.1), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeCompare
@@ -493,7 +493,7 @@
 int32_t CMTimeCompare(
 				CMTime time1,		/*! @param time1 First CMTime in comparison. */
 				CMTime time2)		/*! @param time2 Second CMTime in comparison. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTIME_COMPARE_INLINE
@@ -517,7 +517,7 @@
 CMTime CMTimeMinimum(
 				CMTime time1,	/*! @param time1 A CMTime */
 				CMTime time2)	/*! @param time2 Another CMTime */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeMaximum
@@ -528,7 +528,7 @@
 CMTime CMTimeMaximum(
 				CMTime time1,	/*! @param time1 A CMTime */
 				CMTime time2)	/*! @param time2 Another CMTime */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeAbsoluteValue
@@ -538,7 +538,7 @@
 CM_EXPORT 
 CMTime CMTimeAbsoluteValue(
 				CMTime time)	/*! @param time A CMTime */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeCopyAsDictionary
@@ -552,7 +552,7 @@
 					CFAllocatorRef CM_NULLABLE allocator)	/*! @param allocator	CFAllocator with which to create dictionary.
 																					Pass kCFAllocatorDefault to use the default
 																					allocator. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 /*!
 	@function	CMTimeMakeFromDictionary
     @abstract   Reconstitutes a CMTime struct from a CFDictionary previously created by CMTimeCopyAsDictionary.
@@ -563,7 +563,7 @@
 CM_EXPORT 
 CMTime CMTimeMakeFromDictionary(
 				CFDictionaryRef CM_NULLABLE dictionaryRepresentation)	/*! @param dictionaryRepresentation CFDictionary from which to create CMTime. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CM_ASSUME_NONNULL_BEGIN
 
@@ -572,28 +572,28 @@
 	@discussion CFDictionary key for value field of CMTime (CFNumber containing int64_t)
 */
 CM_EXPORT const CFStringRef kCMTimeValueKey
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant kCMTimeScaleKey
 	@discussion CFDictionary key for timescale field of CMTime (CFNumber containing int32_t)
 */
 CM_EXPORT const CFStringRef kCMTimeScaleKey
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant kCMTimeEpochKey
 	@discussion CFDictionary key for epoch field of CMTime (CFNumber containing int64_t)
 */
 CM_EXPORT const CFStringRef kCMTimeEpochKey
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant kCMTimeFlagsKey
 	@discussion CFDictionary key for flags field of CMTime (CFNumber containing uint32_t)
 */
 CM_EXPORT const CFStringRef kCMTimeFlagsKey
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CM_ASSUME_NONNULL_END
 
@@ -610,7 +610,7 @@
 	CFAllocatorRef CM_NULLABLE allocator,				/*! @param allocator	CFAllocator with which to create description. Pass
 															kCFAllocatorDefault to use the default allocator. */
 	CMTime time)										/*! @param time			CMTime to describe. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeShow
@@ -620,7 +620,7 @@
 CM_EXPORT 
 void CMTimeShow(
 	CMTime time)					/*! @param time			CMTime to show. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_DISABLED
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTimeRange.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTimeRange.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTimeRange.h	2018-10-16 01:39:09.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTimeRange.h	2019-05-31 03:58:17.000000000 -0400
@@ -52,7 +52,7 @@
 {
 	CMTime			start;		/*! @field start The start time of the time range. */
 	CMTime			duration;	/*! @field duration The duration of the time range. */
-} CMTimeRange;
+} CMTimeRange API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTIMERANGE_IS_VALID
@@ -88,11 +88,11 @@
 
 CM_EXPORT const CMTimeRange kCMTimeRangeZero	/*! @constant kCMTimeRangeZero 
 													Use this constant to generate an empty CMTimeRange at 0. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);		
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));		
 
 CM_EXPORT const CMTimeRange kCMTimeRangeInvalid /*! @constant kCMTimeRangeInvalid 
 													Use this constant to generate an invalid CMTimeRange. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeRangeMake
@@ -103,7 +103,7 @@
 CM_EXPORT CMTimeRange CMTimeRangeMake(
 				CMTime start,					/*! @param start			Initializes the start field of the resulting CMTimeRange. */
 				CMTime duration)				/*! @param duration			Initializes the duration field of the resulting CMTimeRange. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
  
 /*!
 	@function	CMTimeRangeGetUnion
@@ -115,7 +115,7 @@
 CM_EXPORT CMTimeRange CMTimeRangeGetUnion(
 				CMTimeRange range,				/*! @param range			A CMTimeRange to be unioned. */
 				CMTimeRange otherRange)				/*! @param otherRange			Another CMTimeRange to be unioned. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeRangeGetIntersection
@@ -127,7 +127,7 @@
 CM_EXPORT CMTimeRange CMTimeRangeGetIntersection(
 				CMTimeRange range,				/*! @param range			A CMTimeRange to be intersected. */
 				CMTimeRange otherRange)				/*! @param otherRange			Another CMTimeRange to be intersected. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeRangeEqual
@@ -138,7 +138,7 @@
 CM_EXPORT Boolean CMTimeRangeEqual(
 				CMTimeRange range1,				/*! @param range1			A CMTimeRange to be compared for equality. */
 				CMTimeRange range2)				/*! @param range2			Another CMTimeRange to be compared for equality. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeRangeContainsTime
@@ -150,7 +150,7 @@
 CM_EXPORT Boolean CMTimeRangeContainsTime(
 				CMTimeRange range,				/*! @param range			A CMTimeRange to be tested for inclusion. */
 				CMTime time)					/*! @param time				A CMTime to be tested for inclusion. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeRangeContainsTimeRange
@@ -162,7 +162,7 @@
 CM_EXPORT Boolean CMTimeRangeContainsTimeRange(
 				CMTimeRange range,				/*! @param range			A CMTimeRange. */
 				CMTimeRange otherRange)				/*! @param otherRange			Another CMTimeRange to be tested for inclusion. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeRangeGetEnd
@@ -173,7 +173,7 @@
 */
 CM_EXPORT CMTime CMTimeRangeGetEnd(
 				CMTimeRange range)				/*! @param range			A CMTimeRange. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeMapTimeFromRangeToRange
@@ -191,7 +191,7 @@
 				CMTime t, 
 				CMTimeRange fromRange, 
 				CMTimeRange toRange )
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeClampToRange
@@ -206,7 +206,7 @@
 CM_EXPORT CMTime CMTimeClampToRange( 
 				CMTime time, 
 				CMTimeRange range )
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeMapDurationFromRangeToRange
@@ -220,7 +220,7 @@
 				CMTime dur, 
 				CMTimeRange fromRange, 
 				CMTimeRange toRange )
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeFoldIntoRange
@@ -233,7 +233,7 @@
 CMTimeFoldIntoRange(
 				CMTime time,					/*! @param time				The CMTime to fold. */
 				CMTimeRange foldRange )			/*! @param foldRange		The CMTimeRange into which to fold it. */
-							API_AVAILABLE(macosx(10.14), ios(12.0));
+							API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0), watchos(6.0));
 
 /*!
 	@function	CMTimeRangeFromTimeToTime
@@ -243,7 +243,7 @@
 CM_EXPORT CMTimeRange CMTimeRangeFromTimeToTime(
 				CMTime start, 
 				CMTime end )
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeRangeCopyAsDictionary
@@ -254,7 +254,7 @@
 CM_EXPORT CFDictionaryRef CM_NULLABLE CMTimeRangeCopyAsDictionary(
 				CMTimeRange range,							/*! @param range			The CMTimeRange from which to create a dictionary. */
 				CFAllocatorRef CM_NULLABLE  allocator)		/*! @param allocator		CFAllocator with which to create a dictionary. Pass kCFAllocatorDefault to use the default allocator. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeRangeMakeFromDictionary
@@ -265,7 +265,7 @@
 */
 CM_EXPORT CMTimeRange CMTimeRangeMakeFromDictionary(
 				CFDictionaryRef CM_NONNULL dictionaryRepresentation)			/*! @param dictionaryRepresentation				A CFDictionary from which to create a CMTimeRange. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CM_ASSUME_NONNULL_BEGIN
 
@@ -274,14 +274,14 @@
 	@discussion CFDictionary key for start field of a CMTimeRange (CMTime)
 */
 CM_EXPORT const CFStringRef kCMTimeRangeStartKey
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant kCMTimeRangeDurationKey
 	@discussion CFDictionary key for timescale field of a CMTimeRange (CMTime)
 */
 CM_EXPORT const CFStringRef kCMTimeRangeDurationKey
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 CM_ASSUME_NONNULL_END
 
@@ -295,7 +295,7 @@
 CM_EXPORT CFStringRef CM_NULLABLE CMTimeRangeCopyDescription(
 				CFAllocatorRef CM_NULLABLE allocator,		/*! @param allocator		CFAllocator with which to create description. Pass kCFAllocatorDefault to use the default allocator. */
 				CMTimeRange range)							/*! @param range			The CMTimeRange to describe. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeRangeShow
@@ -304,7 +304,7 @@
 */
 CM_EXPORT void CMTimeRangeShow(
 				CMTimeRange range)				/*! @param range			The CMTimeRange to show. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+							API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@typedef	CMTimeMapping
@@ -325,7 +325,7 @@
 {
 	CMTimeRange source; // eg, media.  source.start is kCMTimeInvalid for empty edits.
 	CMTimeRange target; // eg, track.
-} CMTimeMapping;
+} CMTimeMapping API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTIMEMAPPING_IS_VALID
@@ -353,7 +353,7 @@
 
 CM_EXPORT const CMTimeMapping kCMTimeMappingInvalid /*! @constant kCMTimeMappingInvalid 
 													Use this constant to generate an invalid CMTimeMapping. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeMappingMake
@@ -364,7 +364,7 @@
 CM_EXPORT CMTimeMapping CMTimeMappingMake(
 				CMTimeRange source,				/*! @param source			Initializes the source field of the resulting CMTimeMapping. */
 				CMTimeRange target)				/*! @param target			Initializes the target field of the resulting CMTimeMapping. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
  
 /*!
 	@function	CMTimeMappingMakeEmpty
@@ -374,7 +374,7 @@
 */
 CM_EXPORT CMTimeMapping CMTimeMappingMakeEmpty(
 				CMTimeRange target)				/*! @param target			Initializes the target field of the resulting CMTimeMapping. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
  
 /*!
 	@function	CMTimeMappingCopyAsDictionary
@@ -385,7 +385,7 @@
 CM_EXPORT CFDictionaryRef CM_NULLABLE CMTimeMappingCopyAsDictionary(
 				CMTimeMapping mapping,			/*! @param mapping			The CMTimeMapping from which to create a dictionary. */
 				CFAllocatorRef CM_NULLABLE allocator)		/*! @param allocator		CFAllocator with which to create a dictionary. Pass kCFAllocatorDefault to use the default allocator. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeMappingMakeFromDictionary
@@ -396,21 +396,21 @@
 */
 CM_EXPORT CMTimeMapping CMTimeMappingMakeFromDictionary(
 				CFDictionaryRef CM_NONNULL dictionaryRepresentation)			/*! @param dictionaryRepresentation				A CFDictionary from which to create a CMTimeMapping. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 CM_ASSUME_NONNULL_BEGIN
 /*!
 	@constant kCMTimeMappingSourceKey
 	@discussion CFDictionary key for source field of a CMTimeMapping (CMTimeRange)
 */
 CM_EXPORT const CFStringRef kCMTimeMappingSourceKey
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@constant kCMTimeMappingTargetKey
 	@discussion CFDictionary key for target field of a CMTimeMapping (CMTimeRange)
 */
 CM_EXPORT const CFStringRef kCMTimeMappingTargetKey
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 CM_ASSUME_NONNULL_END
 /*!
 	@function	CMTimeMappingCopyDescription
@@ -422,7 +422,7 @@
 CM_EXPORT CFStringRef CM_NULLABLE CMTimeMappingCopyDescription(
 				CFAllocatorRef CM_NULLABLE allocator,		/*! @param allocator		CFAllocator with which to create description. Pass kCFAllocatorDefault to use the default allocator. */
 				CMTimeMapping mapping)			/*! @param mapping			The CMTimeMapping to describe. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 
 /*!
 	@function	CMTimeMappingShow
@@ -431,7 +431,7 @@
 */
 CM_EXPORT void CMTimeMappingShow(
 				CMTimeMapping mapping)			/*! @param mapping			The CMTimeMapping to show. */
-							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+							API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(6.0));
 
 CF_IMPLICIT_BRIDGING_DISABLED
 

```