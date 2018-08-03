#CoreMedia.framework
https://github.com/xamarin/xamarin-macios/pull/4567

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioClock.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioClock.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioClock.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioClock.h	2018-05-23 20:22:04.000000000 -0700
@@ -0,0 +1,51 @@
+/*
+	File:  CMAudioClock.h
+ 
+	Framework:  CoreMedia
+ 
+	Copyright © 2006-2018 Apple Inc. All rights reserved.
+ 
+*/
+
+#ifndef __CMAUDIOCLOCK__
+#define __CMAUDIOCLOCK__
+
+#include <CoreMedia/CMBase.h>
+#include <CoreMedia/CMSync.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+    
+#pragma pack(push, 4)
+
+/*!
+	@function	CMAudioClockCreate
+	@abstract	Creates a clock that advances at the same rate as audio output.
+	@discussion
+		This clock will not drift from audio output, but may drift from CMClockGetHostTimeClock().
+		When audio output is completely stopped, the clock continues to advance, tracking CMClockGetHostTimeClock() 
+		until audio output starts up again.
+		This clock is suitable for use as AVPlayer.masterClock when synchronizing video-only playback 
+		with audio played through other APIs or objects.
+	@param	allocator
+		A CFAllocator to use to allocate the clock.  
+		Pass kCFAllocatorDefault or NULL to use the default allocator.
+	@param	clockOut
+		Points to a CMClockRef to receive the newly created clock.
+		The caller is responsible for calling CFRelease to release this clock.
+*/
+CM_EXPORT OSStatus
+CMAudioClockCreate(
+		CM_NULLABLE CFAllocatorRef allocator,
+		CM_RETURNS_RETAINED_PARAMETER CM_NULLABLE CMClockRef * CM_NONNULL clockOut)
+			API_AVAILABLE(ios(6.0))
+			API_UNAVAILABLE(macosx);
+
+#pragma pack(pop)
+    
+#ifdef __cplusplus
+}
+#endif
+
+#endif // __CMAUDIOCLOCK__
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioDeviceClock.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioDeviceClock.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioDeviceClock.h	2018-03-03 20:52:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioDeviceClock.h	2018-05-23 20:22:04.000000000 -0700
@@ -3,7 +3,7 @@
  
 	Framework:  CoreMedia
  
-	Copyright © 2006-2015 Apple Inc. All rights reserved.
+	Copyright © 2006-2018 Apple Inc. All rights reserved.
  
 */
 
@@ -13,9 +13,7 @@
 #include <CoreMedia/CMBase.h>
 #include <CoreMedia/CMSync.h>
 
-#if ! TARGET_OS_IPHONE
 #include <CoreAudio/CoreAudio.h>
-#endif // ! TARGET_OS_IPHONE
 
 #ifdef __cplusplus
 extern "C" {
@@ -37,9 +35,8 @@
 		CFAllocatorRef CM_NULLABLE allocator,
 		CFStringRef	CM_NULLABLE deviceUID,
 		CM_RETURNS_RETAINED_PARAMETER CMClockRef CM_NULLABLE * CM_NONNULL clockOut)
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_NA);
+			API_AVAILABLE(macosx(10.8)) API_UNAVAILABLE(ios, tvos, watchos);
 
-#if ! TARGET_OS_IPHONE
 /*!
 	@function	CMAudioDeviceClockCreateFromAudioDeviceID
 	@abstract	Creates a clock that tracks playback through a particular CoreAudio device.
@@ -49,7 +46,7 @@
 		CFAllocatorRef CM_NULLABLE allocator,
 		AudioDeviceID deviceID,
 		CM_RETURNS_RETAINED_PARAMETER CMClockRef CM_NULLABLE * CM_NONNULL clockOut)
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_NA);
+			API_AVAILABLE(macosx(10.8)) API_UNAVAILABLE(ios, tvos, watchos);
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -63,7 +60,7 @@
 CMAudioDeviceClockSetAudioDeviceUID(
 		CMClockRef CM_NONNULL clock,
 		CFStringRef CM_NULLABLE deviceUID)
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_NA);
+			API_AVAILABLE(macosx(10.8)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function	CMAudioDeviceClockSetAudioDeviceUID
@@ -73,7 +70,7 @@
 CMAudioDeviceClockSetAudioDeviceID(
 		CMClockRef CM_NONNULL clock,
 		AudioDeviceID deviceID)
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_NA);
+			API_AVAILABLE(macosx(10.8)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function	CMAudioDeviceClockGetAudioDevice
@@ -91,9 +88,7 @@
 		CM_RETURNS_NOT_RETAINED_PARAMETER CFStringRef CM_NULLABLE * CM_NULLABLE deviceUIDOut,	// may be NULL
 		AudioDeviceID * CM_NULLABLE deviceIDOut,			// may be NULL
 		Boolean * CM_NULLABLE trackingDefaultDeviceOut)	// may be NULL
-			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_NA);
-
-#endif // ! TARGET_OS_IPHONE
+			API_AVAILABLE(macosx(10.8)) API_UNAVAILABLE(ios, tvos, watchos);
 
 CF_IMPLICIT_BRIDGING_DISABLED
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h	2018-03-03 20:52:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h	2018-05-23 20:22:04.000000000 -0700
@@ -3,7 +3,7 @@
 	
 	Framework:  CoreMedia
 	
-    Copyright 2006-2017 Apple Inc. All rights reserved.
+    Copyright 2006-2018 Apple Inc. All rights reserved.
 
 */
 
@@ -14,6 +14,7 @@
 #include <Availability.h>
 #include <AvailabilityMacros.h>
 
+
 // Pre-10.13, weak import
 #ifndef __AVAILABILITY_INTERNAL__MAC_10_13
 #define __AVAILABILITY_INTERNAL__MAC_10_13 __AVAILABILITY_INTERNAL_WEAK_IMPORT
@@ -118,12 +119,20 @@
 #include <stdint.h>						// int32_t, etc.
 #include <stddef.h>						// size_t
 
-#include <CoreFoundation/CFBase.h>		// OSStatus, Boolean, Float32, Float64
+#include <CoreFoundation/CFBase.h>		// OSStatus, Boolean, Float32, Float64, CF_NOESCAPE
+#if ! TARGET_OS_WINDOWS
+#include <CoreFoundation/CFAvailability.h>	// CF_EXTENSIBLE_STRING_ENUM
+#endif
 
 #ifndef API_AVAILABLE
 #define API_AVAILABLE(...)
 #endif
 
+#ifndef API_UNAVAILABLE
+#define API_UNAVAILABLE(...)
+#endif
+
+
 #ifdef __cplusplus
 extern "C" {
 #endif
@@ -157,10 +166,10 @@
 #if ! COREMEDIA_USE_ALIGNED_CMBASECLASS_VERSION
 	typedef uint32_t CMBaseClassVersion, CMStructVersion;
 #else
-#if TARGET_OS_IPHONE && TARGET_RT_64_BIT
-	typedef uint64_t CMBaseClassVersion, CMStructVersion;
-#else
+#if TARGET_OS_OSX && TARGET_CPU_X86_64
 	typedef uint32_t CMBaseClassVersion, CMStructVersion;
+#else
+	typedef uintptr_t CMBaseClassVersion, CMStructVersion;
 #endif
 #endif
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBlockBuffer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBlockBuffer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBlockBuffer.h	2018-05-10 18:14:05.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBlockBuffer.h	2018-05-30 21:11:23.000000000 -0700
@@ -3,7 +3,7 @@
  
 	Framework:  CoreMedia
 
-    Copyright 2005-2015 Apple Inc. All rights reserved.
+	Copyright © 2005-2018 Apple Inc. All rights reserved.
 
 */
 
@@ -124,8 +124,8 @@
 */
 typedef  struct {
 	uint32_t	version;
-	void* CM_NULLABLE (* CM_NULLABLE AllocateBlock)(void* CM_NULLABLE refCon, size_t sizeInBytes);
-	void (* CM_NULLABLE FreeBlock)(void* CM_NULLABLE refCon, void* CM_NONNULL doomedMemoryBlock, size_t sizeInBytes);
+	void* CM_NULLABLE (* CM_NULLABLE AllocateBlock)(void* CM_NULLABLE refcon, size_t sizeInBytes);
+	void (* CM_NULLABLE FreeBlock)(void* CM_NULLABLE refcon, void* CM_NONNULL doomedMemoryBlock, size_t sizeInBytes);
 	void* CM_NULLABLE refCon;
 } CMBlockBufferCustomBlockSource;
 
@@ -158,7 +158,7 @@
 	@param	subBlockCapacity	Number of subBlocks the newBlockBuffer shall accommodate before expansion occurs.
 								A value of zero means "do the reasonable default"
 	@param	flags				Feature and control flags
-	@param	newBBufOut			Receives newly-created empty CMBlockBuffer object with retain count of 1. Must not be  NULL.
+	@param	blockBufferOut		Receives newly-created empty CMBlockBuffer object with retain count of 1. Must not be  NULL.
 	
 	@result	Returns kCMBlockBufferNoErr if successful.
 */
@@ -166,7 +166,7 @@
 		CFAllocatorRef CM_NULLABLE structureAllocator,
 		uint32_t subBlockCapacity, 
 		CMBlockBufferFlags flags, 
-		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL newBBufOut)
+		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut)
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 /*!
@@ -198,7 +198,7 @@
 	@param	offsetToData		Offset within the memoryBlock at which the CMBlockBuffer should refer to data.
 	@param	dataLength			Number of relevant data bytes, starting at offsetToData, within the memory block.
 	@param	flags				Feature and control flags
-	@param	newBBufOut			Receives newly-created CMBlockBuffer object with a retain count of 1. Must not be  NULL.
+	@param	blockBufferOut		Receives newly-created CMBlockBuffer object with a retain count of 1. Must not be  NULL.
 
 	@result	Returns kCMBlockBufferNoErr if successful.
 */
@@ -211,7 +211,7 @@
 		size_t offsetToData, 
 		size_t dataLength,
 		CMBlockBufferFlags flags, 
-		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL newBBufOut)
+		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut)
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 /*!
@@ -223,23 +223,23 @@
 
 	@param	structureAllocator	Allocator to use for allocating the CMBlockBuffer object. NULL will cause the
 								default allocator to be used.
-	@param	targetBuffer		CMBlockBuffer to refer to. This parameter must not be NULL. Unless the kCMBlockBufferPermitEmptyReferenceFlag
+	@param	bufferReference		CMBlockBuffer to refer to. This parameter must not be NULL. Unless the kCMBlockBufferPermitEmptyReferenceFlag
 								is passed, it must not be empty and it must have a data length at least large enough to supply the data subset
 								specified (i.e. offsetToData+dataLength bytes).
-	@param	offsetToData		Offset within the target CMBlockBuffer at which the new CMBlockBuffer should refer to data.
+	@param	offsetToData		Offset within the reference CMBlockBuffer at which the new CMBlockBuffer should refer to data.
 	@param	dataLength			Number of relevant data bytes, starting at offsetToData, within the target CMBlockBuffer.
 	@param	flags				Feature and control flags
-	@param	newBBufOut			Receives newly-created CMBlockBuffer object with a retain count of 1. Must not be  NULL.
+	@param	blockBufferOut		Receives newly-created CMBlockBuffer object with a retain count of 1. Must not be  NULL.
 
 	@result	Returns kCMBlockBufferNoErr if successful.
 */
 CM_EXPORT OSStatus	CMBlockBufferCreateWithBufferReference(
 		CFAllocatorRef CM_NULLABLE structureAllocator,
-		CMBlockBufferRef CM_NONNULL targetBuffer,
+		CMBlockBufferRef CM_NONNULL bufferReference,
 		size_t offsetToData,
 		size_t dataLength, 
 		CMBlockBufferFlags flags, 
-		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL newBBufOut)
+		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut)
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 /*!
@@ -265,7 +265,7 @@
 	@param	dataLength			Number of relevant data bytes, starting at offsetToData, within the source CMBlockBuffer. If zero, the
 								target buffer's total available dataLength (starting at offsetToData) will be referenced.
 	@param	flags				Feature and control flags
-	@param	newBBufOut			Receives newly-created CMBlockBuffer object with a retain count of 1. Must not be  NULL.
+	@param	blockBufferOut		Receives newly-created CMBlockBuffer object with a retain count of 1. Must not be  NULL.
 	
 	@result	Returns kCMBlockBufferNoErr if successful
 */
@@ -277,7 +277,7 @@
 		size_t offsetToData, 
 		size_t dataLength, 
 		CMBlockBufferFlags flags, 
-		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL newBBufOut)
+		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut)
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 
@@ -389,13 +389,13 @@
 				given temporary block and its pointer will be returned. 
 
 
-	@param	theBuffer		CMBlockBuffer to operate on. Must not be NULL
-	@param	offset			Offset within the CMBlockBuffer's offset range.
-	@param	length			Desired number of bytes to access at offset
-	@param	temporaryBlock	A piece of memory, assumed to be at least length bytes in size. Must not be NULL
-	@param	returnedPointer	Receives NULL if the desired amount of data could not be accessed at the given offset.
-							Receives non-NULL if it could. The value returned will either be a direct pointer into
-							the CMBlockBuffer or temporaryBlock Must not be NULL.
+	@param	theBuffer			CMBlockBuffer to operate on. Must not be NULL
+	@param	offset				Offset within the CMBlockBuffer's offset range.
+	@param	length				Desired number of bytes to access at offset
+	@param	temporaryBlock		A piece of memory, assumed to be at least length bytes in size. Must not be NULL
+	@param	returnedPointerOut	Receives NULL if the desired amount of data could not be accessed at the given offset.
+								Receives non-NULL if it could. The value returned will either be a direct pointer into
+								the CMBlockBuffer or temporaryBlock Must not be NULL.
 							
 	@result	Returns kCMBlockBufferNoErr if the desired amount of data could be accessed at the given offset.
 */
@@ -404,7 +404,7 @@
 		size_t offset, 
 		size_t length, 
 		void * CM_NONNULL temporaryBlock,
-		char * CM_NULLABLE * CM_NONNULL returnedPointer)
+		char * CM_NULLABLE * CM_NONNULL returnedPointerOut)
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 /*!
@@ -490,14 +490,14 @@
 				original CMBlockBuffer is referenced - once the CMBlockBuffer is released for the last time, any pointers
 				into it will be invalid. 
 
-	@param	theBuffer		CMBlockBuffer to operate on. Must not be NULL
-	@param	offset			Offset within the buffer's offset range.
-	@param	lengthAtOffset	On return, contains the amount of data available at the specified offset. May be NULL.
-	@param	totalLength		On return, contains the block buffer's total data length (from offset 0). May be NULL.
-							The caller can compare (offset+lengthAtOffset) with totalLength to determine whether
-							the entire CMBlockBuffer has been referenced and whether it is possible to access the CMBlockBuffer's
-							data with a contiguous reference.
-	@param	dataPointer		On return, contains a pointer to the data byte at the specified offset; lengthAtOffset bytes are
+	@param	theBuffer			CMBlockBuffer to operate on. Must not be NULL
+	@param	offset				Offset within the buffer's offset range.
+	@param	lengthAtOffsetOut	On return, contains the amount of data available at the specified offset. May be NULL.
+	@param	totalLengthOut		On return, contains the block buffer's total data length (from offset 0). May be NULL.
+								The caller can compare (offset+lengthAtOffset) with totalLength to determine whether
+								the entire CMBlockBuffer has been referenced and whether it is possible to access the CMBlockBuffer's
+								data with a contiguous reference.
+	@param	dataPointerOut		On return, contains a pointer to the data byte at the specified offset; lengthAtOffset bytes are
 							available at this address. May be NULL.
 
 	@result	Returns kCMBlockBufferNoErr if data was accessible at the specified offset within the given CMBlockBuffer, false otherwise.
@@ -505,9 +505,9 @@
 CM_EXPORT OSStatus	CMBlockBufferGetDataPointer(
 		CMBlockBufferRef CM_NONNULL theBuffer,
 		size_t offset, 
-		size_t * CM_NULLABLE lengthAtOffset,
-		size_t * CM_NULLABLE totalLength,
-		char * CM_NULLABLE * CM_NULLABLE dataPointer)
+		size_t * CM_NULLABLE lengthAtOffsetOut,
+		size_t * CM_NULLABLE totalLengthOut,
+		char * CM_NULLABLE * CM_NULLABLE dataPointerOut)
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBufferQueue.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBufferQueue.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBufferQueue.h	2018-05-10 18:14:05.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBufferQueue.h	2018-05-31 01:41:02.000000000 -0700
@@ -3,7 +3,7 @@
 	
 	Framework:  CoreMedia
  
-    Copyright 2006-2015 Apple Inc. All rights reserved.
+	Copyright © 2006-2018 Apple Inc. All rights reserved.
   
 */
 
@@ -297,7 +297,7 @@
 				it when done with it.
 	@result		The dequeued buffer.  Will be NULL if the queue is empty.
 */
-CM_EXPORT CMBufferRef CM_NULLABLE CMBufferQueueDequeueAndRetain(
+CM_EXPORT CMBufferRef CM_RETURNS_RETAINED CM_NULLABLE CMBufferQueueDequeueAndRetain(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												The CMBufferQueue from which to dequeue a buffer. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
@@ -310,7 +310,7 @@
 				it when done with it.
 	@result		The dequeued buffer.  Will be NULL if the queue is empty, or if the buffer to be dequeued is not yet ready.
 */
-CM_EXPORT CMBufferRef CM_NULLABLE CMBufferQueueDequeueIfDataReadyAndRetain(
+CM_EXPORT CMBufferRef CM_RETURNS_RETAINED CM_NULLABLE CMBufferQueueDequeueIfDataReadyAndRetain(
 	CMBufferQueueRef CM_NONNULL queue)		/*! @param queue
 												The CMBufferQueue from which to dequeue a buffer (if the buffer is ready). */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
@@ -392,7 +392,7 @@
 CMBufferQueueResetWithCallback(
 	CMBufferQueueRef CM_NONNULL queue,	/*! @param queue
 											CMBufferQueue being reset, that may contain multiple buffers. */
-	void (* CM_NONNULL callback)(CMBufferRef CM_NONNULL buffer, void * CM_NULLABLE refcon ),
+	void (* CM_NONNULL CF_NOESCAPE callback)(CMBufferRef CM_NONNULL buffer, void * CM_NULLABLE refcon ),
 										/*! @param callback
 											Function to be called for each buffer.
 											The callback should not make other calls to the buffer queue. */
@@ -589,27 +589,27 @@
 	@abstract	Installs a trigger on a CMBufferQueue.
 	@discussion	The returned trigger token can be passed to CMBufferQueueTestTrigger and CMBufferQueueRemoveTrigger.
 				The triggerTokenOut parameter can be NULL (client doesn't need to test or remove trigger), and the
-				triggerCallback parameter can be NULL (client doesn't need callbacks, but rather will explicitly
+				callback parameter can be NULL (client doesn't need callbacks, but rather will explicitly
 				test the trigger).  One of these two parameters must be non-NULL, however, since an untestable
 				trigger that does not perform a callback is meaningless.  If the trigger condition is already true,
-				CMBufferQueueInstallTrigger will call the triggerCallback.  If it does this, it will first write
+				CMBufferQueueInstallTrigger will call the callback.  If it does this, it will first write
 				the trigger token to *triggerTokenOut.
 */
 CM_EXPORT OSStatus CMBufferQueueInstallTrigger(
 	CMBufferQueueRef CM_NONNULL queue,					/*! @param queue
 															CMBufferQueue on which the trigger is being set. */
-	CMBufferQueueTriggerCallback CM_NULLABLE triggerCallback,	/*! @param triggerCallback
+	CMBufferQueueTriggerCallback CM_NULLABLE callback,	/*! @param callback
 															Callback to be called when the trigger condition becomes true.
 															Can be NULL, if client intends only to explicitly test the
 															condition.  Cannot be NULL if triggerTokenOut is NULL,
 															since then the trigger would be meaningless. */
-	void * CM_NULLABLE triggerRefcon,					/*! @param triggerRefcon
-															Refcon to be passed to the triggerCallback.
+	void * CM_NULLABLE refcon,							/*! @param refcon
+															Refcon to be passed to the callback.
 															Can be NULL if the callback doesn't need it, or is
 															itself NULL. */
-	CMBufferQueueTriggerCondition triggerCondition,		/*! @param triggerCondition
+	CMBufferQueueTriggerCondition condition,			/*! @param condition
 															The condition to be tested when evaluating the trigger. */
-	CMTime triggerTime,									/*! @param triggerTime
+	CMTime time,										/*! @param time
 															The time value to compare against when evaluating the trigger.
 															Must be numeric (ie. not invalid, indefinite, or infinite),
 															except for certain trigger conditions which ignore it
@@ -630,19 +630,19 @@
 CM_EXPORT OSStatus CMBufferQueueInstallTriggerWithIntegerThreshold(
 	CMBufferQueueRef CM_NONNULL queue,										/*! @param queue
 																				CMBufferQueue on which the trigger is being set. */
-	CMBufferQueueTriggerCallback CM_NULLABLE triggerCallback,				/*! @param triggerCallback
+	CMBufferQueueTriggerCallback CM_NULLABLE callback,						/*! @param callback
 																				Callback to be called when the trigger condition becomes true.
 																				Can be NULL, if client intends only to explicitly test the
 																				condition.  Cannot be NULL if triggerTokenOut is NULL,
 																				since then the trigger would be meaningless. */
-	void * CM_NULLABLE triggerRefcon,										/*! @param triggerRefcon
-																				Refcon to be passed to the triggerCallback.
+	void * CM_NULLABLE refcon,												/*! @param refcon
+																				Refcon to be passed to the callback.
 																				Can be NULL if the callback doesn't need it, or is
 																				itself NULL. */
-	CMBufferQueueTriggerCondition triggerCondition,							/*! @param triggerCondition
+	CMBufferQueueTriggerCondition condition,								/*! @param triggerCondition
 																				The condition to be tested when evaluating the trigger.
 																				Must be a valid condition for an integer threshold. */
-	CMItemCount triggerThreshold,											/*! @param triggerThreshold
+	CMItemCount threshold,													/*! @param threshold
 																				The integer value to compare against when evaluating the trigger. */
 	CMBufferQueueTriggerToken CM_NULLABLE * CM_NULLABLE triggerTokenOut )	/*! @param triggerTokenOut
 																				Address where created trigger token will be written.
@@ -690,7 +690,7 @@
 CMBufferQueueCallForEachBuffer(
 	CMBufferQueueRef CM_NONNULL queue,		/*! @param queue
 												CMBufferQueue that may contain multiple buffers. */
-	OSStatus (* CM_NONNULL callback)(CMBufferRef CM_NONNULL buffer, void * CM_NULLABLE refcon ),
+	OSStatus (* CM_NONNULL CF_NOESCAPE callback)(CMBufferRef CM_NONNULL buffer, void * CM_NULLABLE refcon ),
 											/*! @param callback
 												Function to be called for each buffer.
 												The callback may modify buffer attachments but should not modify sort-affecting
@@ -717,12 +717,12 @@
 	@abstract	Sets a function that CMBufferQueueEnqueue will call to validate buffers before adding them to the queue.
 */
 CM_EXPORT OSStatus CMBufferQueueSetValidationCallback( 
-		CMBufferQueueRef CM_NONNULL queue,							/*! @param queue
-																		CMBufferQueue that will use the validation callback. */
-		CMBufferValidationCallback CM_NONNULL validationCallback,	/*! @param validationCallback
-																		Callback that will validate each buffer enqueued. */
-		void * CM_NULLABLE validationRefCon )						/*! @param validationRefCon
-																		Context refcon for validation callback. */
+		CMBufferQueueRef CM_NONNULL queue,					/*! @param queue
+																	CMBufferQueue that will use the validation callback. */
+		CMBufferValidationCallback CM_NONNULL callback,		/*! @param callback
+																	Callback that will validate each buffer enqueued. */
+		void * CM_NULLABLE refcon )							/*! @param refcon
+																	Context refcon for validation callback. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 	
 CF_IMPLICIT_BRIDGING_DISABLED
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h	2018-05-10 13:14:44.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h	2018-05-30 21:10:56.000000000 -0700
@@ -3,7 +3,7 @@
 
 	Framework:  CoreMedia
  
-    Copyright 2005-2017 Apple Inc. All rights reserved.
+	Copyright © 2005-2018 Apple Inc. All rights reserved.
 
 */
 
@@ -111,11 +111,11 @@
 																	allocator will be used. */
 	CMMediaType mediaType,										/*! @param mediaType
 																	Four character code identifying the type of media associated with the CMFormatDescription. */
-	FourCharCode mediaSubtype,									/*! @param mediaSubtype
+	FourCharCode mediaSubType,									/*! @param mediaSubType
 																	Four character code identifying the sub-type of media. */
 	CFDictionaryRef CM_NULLABLE extensions,						/*! @param extensions
 																	Dictionary of extensions to be attached to the CMFormatDescription. May be NULL. */
-	CM_RETURNS_RETAINED_PARAMETER CMFormatDescriptionRef CM_NULLABLE * CM_NONNULL descOut)	/*! @param descOut
+	CM_RETURNS_RETAINED_PARAMETER CMFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)	/*! @param formatDescriptionOut
 																	Receives the newly-created CMFormatDescription. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
@@ -139,9 +139,9 @@
 */
 CM_EXPORT
 Boolean CMFormatDescriptionEqual(
-	CMFormatDescriptionRef CM_NULLABLE desc1,	/*! @param desc1
+	CMFormatDescriptionRef CM_NULLABLE formatDescription,	/*! @param formatDescription
 									The first formatDescription. */
-	CMFormatDescriptionRef CM_NULLABLE desc2)	/*! @param desc2
+	CMFormatDescriptionRef CM_NULLABLE otherFormatDescription)	/*! @param otherFormatDescription
 									The second formatDescription. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
@@ -163,8 +163,8 @@
 */
 CM_EXPORT
 Boolean CMFormatDescriptionEqualIgnoringExtensionKeys(
-	CMFormatDescriptionRef CM_NULLABLE desc1,
-	CMFormatDescriptionRef CM_NULLABLE desc2,
+	CMFormatDescriptionRef CM_NULLABLE formatDescription,
+	CMFormatDescriptionRef CM_NULLABLE otherFormatDescription,
 	CFTypeRef CM_NULLABLE formatDescriptionExtensionKeysToIgnore,
 	CFTypeRef CM_NULLABLE sampleDescriptionExtensionAtomKeysToIgnore )
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_3);
@@ -334,7 +334,7 @@
 	CFDictionaryRef CM_NULLABLE extensions,								/*! @param extensions		Dictionary of extension key/value pairs.  Keys are always CFStrings.
 																			Values are always property list objects (ie. CFData, CFString, CFArray, CFDictionary,
 																			CFDate, CFBoolean, or CFNumber). Can be NULL. */
-	CM_RETURNS_RETAINED_PARAMETER CMAudioFormatDescriptionRef CM_NULLABLE * CM_NONNULL outDesc)		/*! @param outDesc			Returned newly created audio CMFormatDescription */
+	CM_RETURNS_RETAINED_PARAMETER CMAudioFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)		/*! @param formatDescriptionOut			Returned newly created audio CMFormatDescription */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 CF_IMPLICIT_BRIDGING_ENABLED
@@ -364,7 +364,7 @@
 CM_EXPORT
 const void * CM_NULLABLE CMAudioFormatDescriptionGetMagicCookie(
 	CMAudioFormatDescriptionRef CM_NONNULL desc,		/*! @param desc				CMFormatDescription being interrogated. */
-	size_t * CM_NULLABLE cookieSizeOut)					/*! @param cookieSizeOut	Pointer to variable that will be written with the size of the cookie. Can be NULL. */
+	size_t * CM_NULLABLE sizeOut)						/*! @param sizeOut	Pointer to variable that will be written with the size of the cookie. Can be NULL. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 /*!
@@ -380,7 +380,7 @@
 CM_EXPORT
 const AudioChannelLayout * CM_NULLABLE CMAudioFormatDescriptionGetChannelLayout(
 	CMAudioFormatDescriptionRef CM_NONNULL desc,		/*! @param desc			CMFormatDescription being interrogated. */
-	size_t * CM_NULLABLE layoutSize)					/*! @param layoutSize	Pointer to variable that will be written with the size of the layout.
+	size_t * CM_NULLABLE sizeOut)						/*! @param sizeOut	Pointer to variable that will be written with the size of the layout.
 																	Can be NULL. */    
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
@@ -397,7 +397,7 @@
 CM_EXPORT
 const AudioFormatListItem * CM_NULLABLE CMAudioFormatDescriptionGetFormatList(
 	CMAudioFormatDescriptionRef CM_NONNULL desc,		/*! @param desc             CMFormatDescription being interrogated. */
-	size_t * CM_NULLABLE formatListSize)	            /*! @param formatListSize	Pointer to variable that will be written with the size of the formatList.
+	size_t * CM_NULLABLE sizeOut)			            /*! @param sizeOut	Pointer to variable that will be written with the size of the formatList.
                                                                         Can be NULL. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
@@ -444,7 +444,7 @@
 		CFAllocatorRef CM_NULLABLE allocator,
 		CFArrayRef CM_NONNULL formatDescriptionArray, // CFArray[CMAudioFormatDescription]
 		uint32_t flags, // pass 0
-		CM_RETURNS_RETAINED_PARAMETER CMAudioFormatDescriptionRef CM_NULLABLE * CM_NONNULL summaryFormatDescriptionOut )
+		CM_RETURNS_RETAINED_PARAMETER CMAudioFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 CF_IMPLICIT_BRIDGING_ENABLED
@@ -489,8 +489,8 @@
 */
 CM_EXPORT
 Boolean CMAudioFormatDescriptionEqual(
-	CMAudioFormatDescriptionRef CM_NONNULL desc1,				/*! @param desc1			The CMAudioFormatDescription being compared. */
-	CMAudioFormatDescriptionRef CM_NONNULL desc2,				/*! @param desc2			The CMAudioFormatDescription to which it is being compared. */
+	CMAudioFormatDescriptionRef CM_NONNULL formatDescription,				/*! @param formatDescription			The CMAudioFormatDescription being compared. */
+	CMAudioFormatDescriptionRef CM_NONNULL otherFormatDescription,			/*! @param otherFormatDescription			The CMAudioFormatDescription to which it is being compared. */
 	CMAudioFormatDescriptionMask equalityMask,					/*! @param equalityMask		Mask specifying which parts of the descriptions to compare. */
 	CMAudioFormatDescriptionMask * CM_NULLABLE equalityMaskOut)	/*! @param equalityMaskOut  Pointer to variable that will be written with the results by part.
 																				Bits not set in equalityMask will not be set in equalityMaskOut.
@@ -583,6 +583,7 @@
 	@constant	kCMVideoCodecType_DVCPROHD1080i50	Panasonic DVCPro-HD 1080i50 format
 	@constant	kCMVideoCodecType_DVCPROHD1080p30	Panasonic DVCPro-HD 1080p30 format
 	@constant	kCMVideoCodecType_DVCPROHD1080p25	Panasonic DVCPro-HD 1080p25 format
+	@constant	kCMVideoCodecType_AppleProRes4444XQ	Apple ProRes 4444 XQ format
 	@constant	kCMVideoCodecType_AppleProRes4444	Apple ProRes 4444 format
 	@constant	kCMVideoCodecType_AppleProRes422HQ	Apple ProRes 422 HQ format
 	@constant	kCMVideoCodecType_AppleProRes422	Apple ProRes 422 format
@@ -622,6 +623,7 @@
 	kCMVideoCodecType_DVCPROHD1080p30  = 'dvh3',
 	kCMVideoCodecType_DVCPROHD1080p25  = 'dvh2',
 	
+	kCMVideoCodecType_AppleProRes4444XQ = 'ap4x',
 	kCMVideoCodecType_AppleProRes4444  = 'ap4h',
 	kCMVideoCodecType_AppleProRes422HQ = 'apch',
 	kCMVideoCodecType_AppleProRes422   = 'apcn',
@@ -858,7 +860,7 @@
 	CFDictionaryRef CM_NULLABLE extensions,							/*! @param extensions	Dictionary of extension key/value pairs. Keys are always CFStrings.
 																		Values are always property list objects (ie. CFData, CFString, CFArray,
 																		CFDictionary, CFDate, CFBoolean, or CFNumber). Can be NULL. */
-	CM_RETURNS_RETAINED_PARAMETER CMVideoFormatDescriptionRef CM_NULLABLE * CM_NONNULL outDesc)	/*! @param outDesc		Returned newly created video CMFormatDescription */
+	CM_RETURNS_RETAINED_PARAMETER CMVideoFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)	/*! @param formatDescriptionOut		Returned newly created video CMFormatDescription */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 /*!
@@ -882,7 +884,7 @@
 																		CFAllocator to be used when creating the CMFormatDescription. NULL will cause the default allocator to be used */
 	CVImageBufferRef CM_NONNULL imageBuffer,						/*! @param imageBuffer
 																		Image buffer for which we are creating the format description. */
-	CM_RETURNS_RETAINED_PARAMETER CMVideoFormatDescriptionRef CM_NULLABLE * CM_NONNULL outDesc)	/*! @param outDesc
+	CM_RETURNS_RETAINED_PARAMETER CMVideoFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)	/*! @param formatDescriptionOut
 																		Returned newly-created video CMFormatDescription */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
@@ -1134,7 +1136,7 @@
 	CFDictionaryRef CM_NULLABLE extensions,							/*! @param extensions		Dictionary of extension key/value pairs. Keys are always CFStrings.
 																		Values are always property list objects (ie. CFData, CFString, CFArray,
 																		CFDictionary, CFDate, CFBoolean, or CFNumber). Can be NULL. */
-	CM_RETURNS_RETAINED_PARAMETER CMMuxedFormatDescriptionRef CM_NULLABLE * CM_NONNULL outDesc)	/*! @param outDesc		Returned newly created muxed CMFormatDescription */
+	CM_RETURNS_RETAINED_PARAMETER CMMuxedFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)	/*! @param formatDescriptionOut		Returned newly created muxed CMFormatDescription */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 CF_IMPLICIT_BRIDGING_ENABLED
@@ -1333,7 +1335,7 @@
 OSStatus CMTextFormatDescriptionGetDisplayFlags(
 	CMFormatDescriptionRef CM_NONNULL desc,			/*! @param desc
 											FormatDescription being interrogated. */
-	CMTextDisplayFlags * CM_NONNULL outDisplayFlags)	/*! @param outDisplayFlags
+	CMTextDisplayFlags * CM_NONNULL displayFlagsOut)	/*! @param displayFlagsOut
 											Receives the display flags. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
@@ -1347,9 +1349,9 @@
 OSStatus CMTextFormatDescriptionGetJustification(
 	CMFormatDescriptionRef CM_NONNULL desc,					/*! @param desc
 													FormatDescription being interrogated. */
-	CMTextJustificationValue * CM_NULLABLE outHorizontalJust,/*! @param outHorizontalJust
+	CMTextJustificationValue * CM_NULLABLE horizontaJustificationlOut,/*! @param horizontaJustificationlOut
 													Horizontal justification mode. May be NULL. */
-	CMTextJustificationValue * CM_NULLABLE outVerticalJust)		/*! @param outVerticalJust
+	CMTextJustificationValue * CM_NULLABLE verticalJustificationOut)		/*! @param verticalJustificationOut
 													Vertical justification mode. May be NULL. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
@@ -1374,7 +1376,7 @@
 													If originIsAtTopLeft is false, pass the height of the enclosing text track or destination.
 													This value will be used to properly compute the default text box for the given origin.
 													Ignored if originIsAtTopLeft is true. */
-	CGRect * CM_NONNULL outDefaultTextBox)		/*! @param outDefaultTextBox
+	CGRect * CM_NONNULL defaultTextBoxOut)		/*! @param defaultTextBoxOut
 													Receives the default text box. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
@@ -1388,17 +1390,17 @@
 OSStatus CMTextFormatDescriptionGetDefaultStyle(
 	CMFormatDescriptionRef CM_NONNULL desc,		/*! @param desc
 													FormatDescription being interrogated. */
-	uint16_t * CM_NULLABLE outLocalFontID,		/*! @param localFontID
+	uint16_t * CM_NULLABLE localFontIDOut,		/*! @param localFontIDOut
 													Font number, local to the FormatDescription. May be NULL. */
-	Boolean * CM_NULLABLE outBold,				/*! @param outBold
+	Boolean * CM_NULLABLE boldOut,				/*! @param boldOut
 													Returned true if style includes Bold. May be NULL. */
-	Boolean * CM_NULLABLE outItalic,				/*! @param outItalic
+	Boolean * CM_NULLABLE italicOut,				/*! @param italicOut
 													Returned true if style includes Italic. May be NULL. */
-	Boolean * CM_NULLABLE outUnderline,			/*! @param outUnderline
+	Boolean * CM_NULLABLE underlineOut,			/*! @param underlineOut
 													Returned true if style includes Underline. May be NULL. */
-	CGFloat * CM_NULLABLE outFontSize,			/*! @param outFontSize
+	CGFloat * CM_NULLABLE fontSizeOut,			/*! @param fontSizeOut
 													FontSize in points. May be NULL. */
-	CGFloat outColorComponents[CM_NULLABLE 4])	/*! @param outColorComponents
+	CGFloat colorComponentsOut[CM_NULLABLE 4])	/*! @param colorComponentsOut
 													Components are in order red, green, blue, alpha. May be NULL. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 	
@@ -1416,7 +1418,7 @@
 																FormatDescription being interrogated. */
 	uint16_t localFontID,									/*! @param localFontID
 																Font number, local to the FormatDescription. */
-	CM_RETURNS_NOT_RETAINED_PARAMETER CFStringRef CM_NULLABLE * CM_NONNULL outFontName)		/*! @param outFontName
+	CM_RETURNS_NOT_RETAINED_PARAMETER CFStringRef CM_NULLABLE * CM_NONNULL fontNameOut)		/*! @param fontNameOut
 																Name of the font. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 	
@@ -1510,11 +1512,11 @@
 																			Duration of each frame (eg. 100/2997) */
 	uint32_t frameQuanta,												/*! @param frameQuanta
 																			Frames/sec for timecode (eg. 30) OR frames/tick for counter mode */
-	uint32_t tcFlags,													/*! @param tcFlags
+	uint32_t flags,														/*! @param flags
 																			kCMTimeCodeFlag_DropFrame, kCMTimeCodeFlag_24HourMax, kCMTimeCodeFlag_NegTimesOK */
 	CFDictionaryRef CM_NULLABLE extensions,								/*! @param extensions
 																			Keys are always CFStrings. Values are always property list objects (ie. CFData). May be NULL. */
-	CM_RETURNS_RETAINED_PARAMETER CMTimeCodeFormatDescriptionRef CM_NULLABLE * CM_NONNULL descOut)	/*! @param descOut
+	CM_RETURNS_RETAINED_PARAMETER CMTimeCodeFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)	/*! @param formatDescriptionOut
 																			Receives the newly-created CMFormatDescription. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
@@ -1643,7 +1645,7 @@
 																			kCMMetadataFormatDescriptionKey_Namespace
 																			kCMMetadataFormatDescriptionKey_Value
 																			kCMMetadataFormatDescriptionKey_LocalID */
-	CM_RETURNS_RETAINED_PARAMETER CMMetadataFormatDescriptionRef CM_NULLABLE * CM_NONNULL outDesc)	/*! @param outDesc		Returned newly created metadata CMFormatDescription */
+	CM_RETURNS_RETAINED_PARAMETER CMMetadataFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)	/*! @param formatDescriptionOut		Returned newly created metadata CMFormatDescription */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 CM_EXPORT
@@ -1651,23 +1653,23 @@
 	CFAllocatorRef CM_NULLABLE allocator,								/*! @param allocator		CFAllocator to be used. kCFAllocatorDefault if you don't care. */
 	CMMetadataFormatType metadataType,									/*! @param metadataType		Currently the type must be kCMMetadataFormatType_Boxed. */
 	CFArrayRef CM_NONNULL metadataSpecifications,						/*! @param metadataSpecifications	An array of dictionaries, each dictionary supplies a metadata identifier, a datatype, and an optional language tag. */
-	CM_RETURNS_RETAINED_PARAMETER CMMetadataFormatDescriptionRef CM_NULLABLE * CM_NONNULL outDesc)	/*! @param outDesc			Returned newly created metadata CMFormatDescription */
+	CM_RETURNS_RETAINED_PARAMETER CMMetadataFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)	/*! @param formatDescriptionOut			Returned newly created metadata CMFormatDescription */
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 CM_EXPORT
 OSStatus CMMetadataFormatDescriptionCreateWithMetadataFormatDescriptionAndMetadataSpecifications(
 	CFAllocatorRef CM_NULLABLE allocator,								/*! @param allocator		CFAllocator to be used. kCFAllocatorDefault if you don't care. */
-	CMMetadataFormatDescriptionRef CM_NONNULL srcDesc,					/*! @param srcDesc			Source metadata format description being extended */
+	CMMetadataFormatDescriptionRef CM_NONNULL sourceDescription,					/*! @param sourceDescription			Source metadata format description being extended */
 	CFArrayRef CM_NONNULL metadataSpecifications,						/*! @param metadataSpecifications	An array of dictionaries, each dictionary supplies a metadata identifier, a datatype, and an optional language tag. */
-	CM_RETURNS_RETAINED_PARAMETER CMMetadataFormatDescriptionRef CM_NULLABLE * CM_NONNULL outDesc)	/*! @param outDesc			Returned newly created metadata CMFormatDescription */
+	CM_RETURNS_RETAINED_PARAMETER CMMetadataFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)	/*! @param formatDescriptionOut			Returned newly created metadata CMFormatDescription */
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 CM_EXPORT
 OSStatus CMMetadataFormatDescriptionCreateByMergingMetadataFormatDescriptions(
 	CFAllocatorRef CM_NULLABLE allocator,								/*! @param allocator		CFAllocator to be used. kCFAllocatorDefault if you don't care. */
-	CMMetadataFormatDescriptionRef CM_NONNULL srcDesc1,					/*! @param srcDesc1			Metadata format description being merged */
-	CMMetadataFormatDescriptionRef CM_NONNULL srcDesc2,					/*! @param srcDesc2			Metadata format description being merged */
-	CM_RETURNS_RETAINED_PARAMETER CMMetadataFormatDescriptionRef CM_NULLABLE * CM_NONNULL outDesc)	/*! @param outDesc			Returned newly created metadata CMFormatDescription */
+	CMMetadataFormatDescriptionRef CM_NONNULL sourceDescription,					/*! @param sourceDescription			Metadata format description being merged */
+	CMMetadataFormatDescriptionRef CM_NONNULL otherSourceDescription,					/*! @param otherSourceDescription			Metadata format description being merged */
+	CM_RETURNS_RETAINED_PARAMETER CMMetadataFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut)	/*! @param formatDescriptionOut			Returned newly created metadata CMFormatDescription */
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 CF_IMPLICIT_BRIDGING_ENABLED
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescriptionBridge.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescriptionBridge.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescriptionBridge.h	2018-05-10 13:15:13.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescriptionBridge.h	2018-05-23 20:22:04.000000000 -0700
@@ -3,7 +3,7 @@
 
 	Framework:  CoreMedia
 
-	Copyright 2006-2015 Apple Inc. All rights reserved.
+	Copyright © 2006-2018 Apple Inc. All rights reserved.
 
 */
 
@@ -73,9 +73,11 @@
 
 CM_ASSUME_NONNULL_BEGIN
 
-CM_EXPORT const CFStringRef kCMImageDescriptionFlavor_QuickTimeMovie	__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);	// equivalent to NULL
-CM_EXPORT const CFStringRef kCMImageDescriptionFlavor_ISOFamily			__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);	// MP4, etc
-CM_EXPORT const CFStringRef kCMImageDescriptionFlavor_3GPFamily			__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);	// 3GPP (implies ISO)
+typedef CFStringRef CMImageDescriptionFlavor CF_EXTENSIBLE_STRING_ENUM;
+
+CM_EXPORT const CMImageDescriptionFlavor kCMImageDescriptionFlavor_QuickTimeMovie	__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);	// equivalent to NULL
+CM_EXPORT const CMImageDescriptionFlavor kCMImageDescriptionFlavor_ISOFamily			__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);	// MP4, etc
+CM_EXPORT const CMImageDescriptionFlavor kCMImageDescriptionFlavor_3GPFamily			__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);	// 3GPP (implies ISO)
 
 CM_ASSUME_NONNULL_END
 
@@ -85,18 +87,18 @@
 
 	@param	allocator						Allocator to use for allocating the CMVideoFormatDescription object. May be NULL.
 	@param	imageDescriptionData			ImageDescription data structure in big-endian byte ordering.
-	@param	imageDescriptionSize			Size of ImageDescription data structure.
-	@param	imageDescriptionStringEncoding	Pass CFStringGetSystemEncoding() or GetApplicationTextEncoding().
-	@param	imageDescriptionFlavor			kCMImageDescriptionFlavor constant or NULL for QuickTimeMovie flavor.
+	@param	size							Size of ImageDescription data structure.
+	@param	stringEncoding					Pass CFStringGetSystemEncoding() or GetApplicationTextEncoding().
+	@param	flavor							kCMImageDescriptionFlavor constant or NULL for QuickTimeMovie flavor.
 	@param	videoFormatDescriptionOut		Receives new CMVideoFormatDescription.
 */
 CM_EXPORT OSStatus CMVideoFormatDescriptionCreateFromBigEndianImageDescriptionData(
 		CFAllocatorRef CM_NULLABLE allocator,
 		const uint8_t * CM_NONNULL imageDescriptionData,
-		size_t imageDescriptionSize,
-		CFStringEncoding imageDescriptionStringEncoding,
-		CFStringRef CM_NULLABLE imageDescriptionFlavor,
-		CM_RETURNS_RETAINED_PARAMETER CMVideoFormatDescriptionRef CM_NULLABLE * CM_NONNULL videoFormatDescriptionOut )
+		size_t size,
+		CFStringEncoding stringEncoding,
+		CMImageDescriptionFlavor CM_NULLABLE flavor,
+		CM_RETURNS_RETAINED_PARAMETER CMVideoFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 /*!
@@ -105,16 +107,16 @@
 
 	@param	allocator						Allocator to use for allocating the CMVideoFormatDescription object. May be NULL.
 	@param	imageDescriptionBlockBuffer		CMBlockBuffer containing ImageDescription data structure in big-endian byte ordering.
-	@param	imageDescriptionStringEncoding	Pass CFStringGetSystemEncoding() or GetApplicationTextEncoding().
-	@param	imageDescriptionFlavor			kCMImageDescriptionFlavor constant or NULL for QuickTimeMovie flavor.
+	@param	stringEncoding					Pass CFStringGetSystemEncoding() or GetApplicationTextEncoding().
+	@param	flavor							kCMImageDescriptionFlavor constant or NULL for QuickTimeMovie flavor.
 	@param	videoFormatDescriptionOut		Receives new CMVideoFormatDescription.
 */
 CM_EXPORT OSStatus CMVideoFormatDescriptionCreateFromBigEndianImageDescriptionBlockBuffer(
 		CFAllocatorRef CM_NULLABLE allocator,
 		CMBlockBufferRef CM_NONNULL imageDescriptionBlockBuffer,
-		CFStringEncoding imageDescriptionStringEncoding,
-		CFStringRef CM_NULLABLE imageDescriptionFlavor,
-		CM_RETURNS_RETAINED_PARAMETER CMVideoFormatDescriptionRef CM_NULLABLE * CM_NONNULL videoFormatDescriptionOut )
+		CFStringEncoding stringEncoding,
+		CMImageDescriptionFlavor CM_NULLABLE flavor,
+		CM_RETURNS_RETAINED_PARAMETER CMVideoFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 /*!
@@ -134,9 +136,9 @@
 CM_EXPORT OSStatus CMVideoFormatDescriptionCopyAsBigEndianImageDescriptionBlockBuffer(
 		CFAllocatorRef CM_NULLABLE allocator,
 		CMVideoFormatDescriptionRef CM_NONNULL videoFormatDescription,
-		CFStringEncoding imageDescriptionStringEncoding,
-		CFStringRef CM_NULLABLE imageDescriptionFlavor,
-		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL imageDescriptionBlockBufferOut )
+		CFStringEncoding stringEncoding,
+		CMImageDescriptionFlavor CM_NULLABLE flavor,
+		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 CF_IMPLICIT_BRIDGING_ENABLED
@@ -201,10 +203,12 @@
 
 CM_ASSUME_NONNULL_BEGIN
 
-CM_EXPORT const CFStringRef kCMSoundDescriptionFlavor_QuickTimeMovie	__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);	// equivalent to NULL
-CM_EXPORT const CFStringRef kCMSoundDescriptionFlavor_QuickTimeMovieV2	__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
-CM_EXPORT const CFStringRef kCMSoundDescriptionFlavor_ISOFamily			__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);	// MP4, etc
-CM_EXPORT const CFStringRef kCMSoundDescriptionFlavor_3GPFamily			__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);	// 3GPP (implies ISO)
+typedef CFStringRef CMSoundDescriptionFlavor CF_EXTENSIBLE_STRING_ENUM;
+
+CM_EXPORT const CMSoundDescriptionFlavor kCMSoundDescriptionFlavor_QuickTimeMovie	__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);	// equivalent to NULL
+CM_EXPORT const CMSoundDescriptionFlavor kCMSoundDescriptionFlavor_QuickTimeMovieV2	__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
+CM_EXPORT const CMSoundDescriptionFlavor kCMSoundDescriptionFlavor_ISOFamily			__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);	// MP4, etc
+CM_EXPORT const CMSoundDescriptionFlavor kCMSoundDescriptionFlavor_3GPFamily			__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);	// 3GPP (implies ISO)
 
 CM_ASSUME_NONNULL_END
 
@@ -214,16 +218,16 @@
 
 	@param	allocator						Allocator to use for allocating the CMAudioFormatDescription object. May be NULL.
 	@param	soundDescriptionData			SoundDescription data structure in big-endian byte ordering.
-	@param	soundDescriptionSize			Size of SoundDescription data structure.
-	@param	soundDescriptionFlavor			kCMSoundDescriptionFlavor constant or NULL for QuickTimeMovie flavor.
-	@param	audioFormatDescriptionOut		Receives new CMAudioFormatDescription.
+	@param	size							Size of SoundDescription data structure.
+	@param	flavor							kCMSoundDescriptionFlavor constant or NULL for QuickTimeMovie flavor.
+	@param	formatDescriptionOut			Receives new CMAudioFormatDescription.
 */
 CM_EXPORT OSStatus CMAudioFormatDescriptionCreateFromBigEndianSoundDescriptionData(
 		CM_NULLABLE CFAllocatorRef allocator,
 		const uint8_t * CM_NONNULL soundDescriptionData,
-		size_t soundDescriptionSize,
-		CFStringRef CM_NULLABLE soundDescriptionFlavor,
-		CM_RETURNS_RETAINED_PARAMETER CMAudioFormatDescriptionRef CM_NULLABLE * CM_NONNULL  audioFormatDescriptionOut )
+		size_t size,
+		CMSoundDescriptionFlavor CM_NULLABLE flavor,
+		CM_RETURNS_RETAINED_PARAMETER CMAudioFormatDescriptionRef CM_NULLABLE * CM_NONNULL  formatDescriptionOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 /*!
@@ -232,14 +236,14 @@
 
 	@param	allocator						Allocator to use for allocating the CMAudioFormatDescription object. May be NULL.
 	@param	soundDescriptionBlockBuffer		CMBlockBuffer containing SoundDescription data structure in big-endian byte ordering.
-	@param	soundDescriptionFlavor			kCMSoundDescriptionFlavor constant or NULL for QuickTimeMovie flavor.
-	@param	audioFormatDescriptionOut		Receives new CMAudioFormatDescription.
+	@param	flavor			kCMSoundDescriptionFlavor constant or NULL for QuickTimeMovie flavor.
+	@param	formatDescriptionOut		Receives new CMAudioFormatDescription.
 */
 CM_EXPORT OSStatus CMAudioFormatDescriptionCreateFromBigEndianSoundDescriptionBlockBuffer(
 		CFAllocatorRef CM_NULLABLE allocator,
 		CMBlockBufferRef CM_NONNULL soundDescriptionBlockBuffer,
-		CFStringRef CM_NULLABLE soundDescriptionFlavor,
-		CM_RETURNS_RETAINED_PARAMETER CMAudioFormatDescriptionRef CM_NULLABLE * CM_NONNULL audioFormatDescriptionOut )
+		CMSoundDescriptionFlavor CM_NULLABLE flavor,
+		CM_RETURNS_RETAINED_PARAMETER CMAudioFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 /*!
@@ -252,14 +256,14 @@
 
 	@param	allocator						Allocator to use for allocating the CMBlockBuffer object. May be NULL.
 	@param	audioFormatDescription			CMAudioFormatDescription to be copied.
-	@param	soundDescriptionFlavor			kCMSoundDescriptionFlavor constant or NULL for QuickTimeMovie flavor.
-	@param	soundDescriptionBlockBufferOut	Receives new CMBlockBuffer containing SoundDescription data structure in big-endian byte ordering.
+	@param	flavor							kCMSoundDescriptionFlavor constant or NULL for QuickTimeMovie flavor.
+	@param	blockBufferOut					Receives new CMBlockBuffer containing SoundDescription data structure in big-endian byte ordering.
 */
 CM_EXPORT OSStatus CMAudioFormatDescriptionCopyAsBigEndianSoundDescriptionBlockBuffer(
 		CFAllocatorRef CM_NULLABLE allocator,
 		CMAudioFormatDescriptionRef CM_NONNULL audioFormatDescription,
-		CFStringRef CM_NULLABLE soundDescriptionFlavor,
-		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL soundDescriptionBlockBufferOut )
+		CMSoundDescriptionFlavor CM_NULLABLE flavor,
+		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 CF_IMPLICIT_BRIDGING_ENABLED
@@ -269,11 +273,11 @@
 	@abstract	Examine a big-endian SoundDescription data structure in a CMBlockBuffer, and report whether the sample tables will need to use the legacy CBR layout.
 
 	@param	soundDescriptionBlockBuffer		CMBlockBuffer containing SoundDescription data structure in big-endian byte ordering.
-	@param	soundDescriptionFlavor			kCMSoundDescriptionFlavor constant or NULL for QuickTimeMovie flavor.
+	@param	flavor							kCMSoundDescriptionFlavor constant or NULL for QuickTimeMovie flavor.
 */
 CM_EXPORT Boolean CMDoesBigEndianSoundDescriptionRequireLegacyCBRSampleTableLayout(
 		CMBlockBufferRef CM_NONNULL soundDescriptionBlockBuffer,
-		CFStringRef CM_NULLABLE soundDescriptionFlavor )
+		CMSoundDescriptionFlavor CM_NULLABLE flavor )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 #if TARGET_RT_LITTLE_ENDIAN
@@ -315,24 +319,26 @@
 	@functiongroup	CMTextFormatDescription and TextDescription bridge functions
 */
 
+typedef CFStringRef CMTextDescriptionFlavor CF_EXTENSIBLE_STRING_ENUM;
+
 /*!
 	@function	CMTextFormatDescriptionCreateFromBigEndianTextDescriptionData
 	@abstract	Creates a CMTextFormatDescription from a big-endian TextDescription data structure.
 
 	@param	allocator						Allocator to use for allocating the CMTextFormatDescription object. May be NULL.
 	@param	textDescriptionData				TextDescription data structure in big-endian byte ordering.
-	@param	textDescriptionSize				Size of TextDescription data structure.
-	@param	textDescriptionFlavor			Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
+	@param	size							Size of TextDescription data structure.
+	@param	flavor							Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
 	@param	mediaType,						Pass kCMMediaType_Text or kCMMediaType_Subtitle.
-	@param	textFormatDescriptionOut		Receives new CMTextFormatDescription.
+	@param	formatDescriptionOut			Receives new CMTextFormatDescription.
 */
 CM_EXPORT OSStatus CMTextFormatDescriptionCreateFromBigEndianTextDescriptionData(
 		CFAllocatorRef CM_NULLABLE allocator,
 		const uint8_t * CM_NONNULL textDescriptionData,
-		size_t textDescriptionSize,
-		CFStringRef CM_NULLABLE textDescriptionFlavor,
+		size_t size,
+		CMTextDescriptionFlavor CM_NULLABLE flavor,
 		CMMediaType mediaType,
-		CM_RETURNS_RETAINED_PARAMETER CMTextFormatDescriptionRef CM_NULLABLE * CM_NONNULL textFormatDescriptionOut )
+		CM_RETURNS_RETAINED_PARAMETER CMTextFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 /*!
@@ -341,16 +347,16 @@
 
 	@param	allocator						Allocator to use for allocating the CMTextFormatDescription object. May be NULL.
 	@param	textDescriptionBlockBuffer		CMBlockBuffer containing TextDescription data structure in big-endian byte ordering.
-	@param	textDescriptionFlavor			Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
+	@param	flavor							Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
 	@param	mediaType,						Pass kCMMediaType_Text or kCMMediaType_Subtitle.
-	@param	textFormatDescriptionOut		Receives new CMTextFormatDescription.
+	@param	formatDescriptionOut			Receives new CMTextFormatDescription.
 */
 CM_EXPORT OSStatus CMTextFormatDescriptionCreateFromBigEndianTextDescriptionBlockBuffer(
 		CFAllocatorRef CM_NULLABLE allocator,
 		CMBlockBufferRef CM_NONNULL textDescriptionBlockBuffer,
-		CFStringRef CM_NULLABLE textDescriptionFlavor,
+		CMTextDescriptionFlavor CM_NULLABLE flavor,
 		CMMediaType mediaType,
-		CM_RETURNS_RETAINED_PARAMETER CMTextFormatDescriptionRef CM_NULLABLE * CM_NONNULL textFormatDescriptionOut )
+		CM_RETURNS_RETAINED_PARAMETER CMTextFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 /*!
@@ -369,8 +375,8 @@
 CM_EXPORT OSStatus CMTextFormatDescriptionCopyAsBigEndianTextDescriptionBlockBuffer(
 		CFAllocatorRef CM_NULLABLE allocator,
 		CMTextFormatDescriptionRef CM_NONNULL textFormatDescription,
-		CFStringRef CM_NULLABLE textDescriptionFlavor,
-		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL textDescriptionBlockBufferOut )
+		CMTextDescriptionFlavor CM_NULLABLE flavor,
+		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 CF_IMPLICIT_BRIDGING_ENABLED
@@ -414,22 +420,24 @@
 	@functiongroup	CMClosedCaptionFormatDescription and ClosedCaptionDescription bridge functions
 */
 
+typedef CFStringRef CMClosedCaptionDescriptionFlavor CF_EXTENSIBLE_STRING_ENUM;
+
 /*!
 	@function	CMClosedCaptionFormatDescriptionCreateFromBigEndianClosedCaptionDescriptionData
 	@abstract	Creates a CMClosedCaptionFormatDescription from a big-endian ClosedCaptionDescription data structure.
 
 	@param	allocator							Allocator to use for allocating the CMClosedCaptionFormatDescription object. May be NULL.
 	@param	closedCaptionDescriptionData		ClosedCaptionDescription data structure in big-endian byte ordering.
-	@param	closedCaptionDescriptionSize		Size of ClosedCaptionDescription data structure.
-	@param	closedCaptionDescriptionFlavor		Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
-	@param	closedCaptionFormatDescriptionOut	Receives new CMClosedCaptionFormatDescription.
+	@param	size								Size of ClosedCaptionDescription data structure.
+	@param	flavor								Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
+	@param	formatDescriptionOut				Receives new CMClosedCaptionFormatDescription.
 */
 CM_EXPORT OSStatus CMClosedCaptionFormatDescriptionCreateFromBigEndianClosedCaptionDescriptionData(
 		CFAllocatorRef CM_NULLABLE allocator,
 		const uint8_t * CM_NONNULL closedCaptionDescriptionData,
-		size_t closedCaptionDescriptionSize,
-		CFStringRef CM_NULLABLE closedCaptionDescriptionFlavor,
-		CM_RETURNS_RETAINED_PARAMETER CMClosedCaptionFormatDescriptionRef CM_NULLABLE * CM_NONNULL closedCaptionFormatDescriptionOut )
+		size_t size,
+		CMClosedCaptionDescriptionFlavor CM_NULLABLE flavor,
+		CM_RETURNS_RETAINED_PARAMETER CMClosedCaptionFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 /*!
@@ -438,14 +446,14 @@
 
 	@param	allocator							Allocator to use for allocating the CMClosedCaptionFormatDescription object. May be NULL.
 	@param	closedCaptionDescriptionBlockBuffer	CMBlockBuffer containing ClosedCaptionDescription data structure in big-endian byte ordering.
-	@param	closedCaptionDescriptionFlavor		Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
-	@param	closedCaptionFormatDescriptionOut	Receives new CMClosedCaptionFormatDescription.
+	@param	flavor								Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
+	@param	formatDescriptionOut				Receives new CMClosedCaptionFormatDescription.
 */
 CM_EXPORT OSStatus CMClosedCaptionFormatDescriptionCreateFromBigEndianClosedCaptionDescriptionBlockBuffer(
 		CFAllocatorRef CM_NULLABLE allocator,
 		CMBlockBufferRef CM_NONNULL closedCaptionDescriptionBlockBuffer,
-		CFStringRef CM_NULLABLE closedCaptionDescriptionFlavor,
-		CM_RETURNS_RETAINED_PARAMETER CMClosedCaptionFormatDescriptionRef CM_NULLABLE * CM_NONNULL closedCaptionFormatDescriptionOut )
+		CMClosedCaptionDescriptionFlavor CM_NULLABLE flavor,
+		CM_RETURNS_RETAINED_PARAMETER CMClosedCaptionFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 /*!
@@ -456,16 +464,16 @@
                 garbage values (0xFFFF).  The caller must overwrite these values with a valid dataRefIndex
                 if writing the SampleDescription to a QuickTime/ISO file.
 
-	@param	allocator								Allocator to use for allocating the CMBlockBuffer object. May be NULL.
-	@param	closedCaptionFormatDescription			CMClosedCaptionFormatDescription to be copied.
-	@param	closedCaptionDescriptionFlavor			Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
-	@param	closedCaptionDescriptionBlockBufferOut	Receives new CMBlockBuffer containing ClosedCaptionDescription data structure in big-endian byte ordering.
+	@param	allocator							Allocator to use for allocating the CMBlockBuffer object. May be NULL.
+	@param	closedCaptionFormatDescription		CMClosedCaptionFormatDescription to be copied.
+	@param	flavor								Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
+	@param	blockBufferOut						Receives new CMBlockBuffer containing ClosedCaptionDescription data structure in big-endian byte ordering.
 */
 CM_EXPORT OSStatus CMClosedCaptionFormatDescriptionCopyAsBigEndianClosedCaptionDescriptionBlockBuffer(
 		CFAllocatorRef CM_NULLABLE allocator,
 		CMClosedCaptionFormatDescriptionRef CM_NONNULL closedCaptionFormatDescription,
-		CFStringRef CM_NULLABLE closedCaptionDescriptionFlavor,
-		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL closedCaptionDescriptionBlockBufferOut )
+		CMClosedCaptionDescriptionFlavor CM_NULLABLE flavor,
+		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 CF_IMPLICIT_BRIDGING_ENABLED
@@ -509,22 +517,24 @@
 	@functiongroup	CMTimeCodeFormatDescription and TimeCodeDescription bridge functions
 */
 
+typedef CFStringRef CMTimeCodeDescriptionFlavor CF_EXTENSIBLE_STRING_ENUM;
+
 /*!
 	@function	CMTimeCodeFormatDescriptionCreateFromBigEndianTimeCodeDescriptionData
 	@abstract	Creates a CMTimeCodeFormatDescription from a big-endian TimeCodeDescription data structure.
 
 	@param	allocator						Allocator to use for allocating the CMTimeCodeFormatDescription object. May be NULL.
 	@param	timeCodeDescriptionData			TimeCodeDescription data structure in big-endian byte ordering.
-	@param	timeCodeDescriptionSize			Size of TimeCodeDescription data structure.
-	@param	timeCodeDescriptionFlavor		Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
-	@param	timeCodeFormatDescriptionOut	Receives new CMTimeCodeFormatDescription.
+	@param	size							Size of TimeCodeDescription data structure.
+	@param	flavor							Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
+	@param	formatDescriptionOut			Receives new CMTimeCodeFormatDescription.
 */
 CM_EXPORT OSStatus CMTimeCodeFormatDescriptionCreateFromBigEndianTimeCodeDescriptionData(
 		CFAllocatorRef CM_NULLABLE allocator,
 		const uint8_t * CM_NONNULL timeCodeDescriptionData,
-		size_t timeCodeDescriptionSize, 
-		CFStringRef CM_NULLABLE timeCodeDescriptionFlavor,
-		CM_RETURNS_RETAINED_PARAMETER CMTimeCodeFormatDescriptionRef CM_NULLABLE * CM_NONNULL timeCodeFormatDescriptionOut )
+		size_t size, 
+		CMTimeCodeDescriptionFlavor CM_NULLABLE flavor,
+		CM_RETURNS_RETAINED_PARAMETER CMTimeCodeFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 /*!
@@ -533,14 +543,14 @@
 
 	@param	allocator						Allocator to use for allocating the CMTimeCodeFormatDescription object. May be NULL.
 	@param	timeCodeDescriptionBlockBuffer	CMBlockBuffer containing TimeCodeDescription data structure in big-endian byte ordering.
-	@param	timeCodeDescriptionFlavor		Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
-	@param	timeCodeFormatDescriptionOut	Receives new CMTimeCodeFormatDescription.
+	@param	flavor							Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
+	@param	formatDescriptionOut			Receives new CMTimeCodeFormatDescription.
 */
 CM_EXPORT OSStatus CMTimeCodeFormatDescriptionCreateFromBigEndianTimeCodeDescriptionBlockBuffer(
 		CFAllocatorRef CM_NULLABLE allocator,
 		CMBlockBufferRef CM_NONNULL timeCodeDescriptionBlockBuffer,
-		CFStringRef CM_NULLABLE timeCodeDescriptionFlavor,
-		CM_RETURNS_RETAINED_PARAMETER CMTimeCodeFormatDescriptionRef CM_NULLABLE * CM_NONNULL timeCodeFormatDescriptionOut )
+		CMTimeCodeDescriptionFlavor CM_NULLABLE flavor,
+		CM_RETURNS_RETAINED_PARAMETER CMTimeCodeFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 /*!
@@ -551,16 +561,16 @@
                 garbage values (0xFFFF).  The caller must overwrite these values with a valid dataRefIndex
                 if writing the SampleDescription to a QuickTime/ISO file.
 
-	@param	allocator							Allocator to use for allocating the CMBlockBuffer object. May be NULL.
-	@param	timeCodeFormatDescription			CMTimeCodeFormatDescription to be copied.
-	@param	timeCodeDescriptionFlavor			Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
-	@param	timeCodeDescriptionBlockBufferOut	Receives new CMBlockBuffer containing TimeCodeDescription data structure in big-endian byte ordering.
+	@param	allocator					Allocator to use for allocating the CMBlockBuffer object. May be NULL.
+	@param	timeCodeFormatDescription	CMTimeCodeFormatDescription to be copied.
+	@param	flavor						Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
+	@param	blockBufferOut				Receives new CMBlockBuffer containing TimeCodeDescription data structure in big-endian byte ordering.
 */
 CM_EXPORT OSStatus CMTimeCodeFormatDescriptionCopyAsBigEndianTimeCodeDescriptionBlockBuffer(
 		CFAllocatorRef CM_NULLABLE allocator,
 		CMTimeCodeFormatDescriptionRef CM_NONNULL timeCodeFormatDescription,
-		CFStringRef CM_NULLABLE timeCodeDescriptionFlavor,
-		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL timeCodeDescriptionBlockBufferOut )
+		CMTimeCodeDescriptionFlavor CM_NULLABLE flavor,
+		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 CF_IMPLICIT_BRIDGING_ENABLED
@@ -604,22 +614,24 @@
 	@functiongroup	CMMetadataFormatDescription and MetadataDescription bridge functions
 */
 
+typedef CFStringRef CMMetadataDescriptionFlavor CF_EXTENSIBLE_STRING_ENUM;
+
 /*!
 	@function	CMMetadataFormatDescriptionCreateFromBigEndianMetadataDescriptionData
 	@abstract	Creates a CMMetadataFormatDescription from a big-endian MetadataDescription data structure.
 
-	@param	allocator						Allocator to use for allocating the CMMetadataFormatDescription object. May be NULL.
-	@param	metadataDescriptionData			MetadataDescription data structure in big-endian byte ordering.
-	@param	metadataDescriptionSize			Size of MetadataDescription data structure.
-	@param	metadataDescriptionFlavor		Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
-	@param	metadataFormatDescriptionOut	Receives new CMMetadataFormatDescriptionRef.
+	@param	allocator					Allocator to use for allocating the CMMetadataFormatDescription object. May be NULL.
+	@param	metadataDescriptionData		MetadataDescription data structure in big-endian byte ordering.
+	@param	size						Size of MetadataDescription data structure.
+	@param	flavor						Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
+	@param	formatDescriptionOut		Receives new CMMetadataFormatDescriptionRef.
 */
 CM_EXPORT OSStatus CMMetadataFormatDescriptionCreateFromBigEndianMetadataDescriptionData(
 		CFAllocatorRef CM_NULLABLE allocator,
 		const uint8_t * CM_NONNULL metadataDescriptionData,
-		size_t metadataDescriptionSize,
-		CFStringRef CM_NULLABLE metadataDescriptionFlavor,
-		CM_RETURNS_RETAINED_PARAMETER CMMetadataFormatDescriptionRef CM_NULLABLE * CM_NONNULL metadataFormatDescriptionOut )
+		size_t size,
+		CMMetadataDescriptionFlavor CM_NULLABLE flavor,
+		CM_RETURNS_RETAINED_PARAMETER CMMetadataFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 /*!
@@ -628,14 +640,14 @@
 
 	@param	allocator						Allocator to use for allocating the CMMetadataFormatDescription object. May be NULL.
 	@param	metadataDescriptionBlockBuffer	CMBlockBuffer containing MetadataDescription data structure in big-endian byte ordering.
-	@param	metadataDescriptionFlavor		Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
-	@param	metadataFormatDescriptionOut	Receives new CMMetadataFormatDescriptionRef.
+	@param	flavor							Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
+	@param	formatDescriptionOut			Receives new CMMetadataFormatDescriptionRef.
 */
 CM_EXPORT OSStatus CMMetadataFormatDescriptionCreateFromBigEndianMetadataDescriptionBlockBuffer(
 		CFAllocatorRef CM_NULLABLE allocator,
 		CMBlockBufferRef CM_NONNULL metadataDescriptionBlockBuffer,
-		CFStringRef CM_NULLABLE metadataDescriptionFlavor,
-		CM_RETURNS_RETAINED_PARAMETER CMMetadataFormatDescriptionRef CM_NULLABLE * CM_NONNULL metadataFormatDescriptionOut )
+		CMMetadataDescriptionFlavor CM_NULLABLE flavor,
+		CM_RETURNS_RETAINED_PARAMETER CMMetadataFormatDescriptionRef CM_NULLABLE * CM_NONNULL formatDescriptionOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 /*!
@@ -646,16 +658,16 @@
                 garbage values (0xFFFF).  The caller must overwrite these values with a valid dataRefIndex
                 if writing the SampleDescription to a QuickTime/ISO file.
 
-	@param	allocator							Allocator to use for allocating the CMBlockBuffer object. May be NULL.
-	@param	metadataFormatDescription			CMMetadataFormatDescriptionRef to be copied.
-	@param	metadataDescriptionFlavor			Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
-	@param	metadataDescriptionBlockBufferOut	Receives new CMBlockBuffer containing MetadataDescription data structure in big-endian byte ordering.
+	@param	allocator					Allocator to use for allocating the CMBlockBuffer object. May be NULL.
+	@param	metadataFormatDescription	CMMetadataFormatDescriptionRef to be copied.
+	@param	flavor						Reserved for future use. Pass NULL for QuickTime Movie or ISO flavor.
+	@param	blockBufferOut				Receives new CMBlockBuffer containing MetadataDescription data structure in big-endian byte ordering.
 */
 CM_EXPORT OSStatus CMMetadataFormatDescriptionCopyAsBigEndianMetadataDescriptionBlockBuffer(
 		CFAllocatorRef CM_NULLABLE allocator,
 		CMMetadataFormatDescriptionRef CM_NONNULL metadataFormatDescription,
-		CFStringRef CM_NULLABLE metadataDescriptionFlavor,
-		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL metadataDescriptionBlockBufferOut )
+		CMMetadataDescriptionFlavor CM_NULLABLE flavor,
+		CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NONNULL blockBufferOut )
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
 CF_IMPLICIT_BRIDGING_ENABLED
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h	2018-05-10 18:14:23.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h	2018-05-31 01:41:02.000000000 -0700
@@ -3,7 +3,7 @@
 	
 	Framework:  CoreMedia
  
-    Copyright © 2005-2017 Apple Inc. All rights reserved.
+	Copyright © 2005-2018 Apple Inc. All rights reserved.
  
 */
 
@@ -100,10 +100,10 @@
 	kCMSampleBufferError_ArrayTooSmall					= -12737,
 	kCMSampleBufferError_InvalidEntryCount				= -12738,
 	kCMSampleBufferError_CannotSubdivide				= -12739,
-    kCMSampleBufferError_SampleTimingInfoInvalid      	= -12740,
-    kCMSampleBufferError_InvalidMediaTypeForOperation	= -12741,
+	kCMSampleBufferError_SampleTimingInfoInvalid		= -12740,
+	kCMSampleBufferError_InvalidMediaTypeForOperation	= -12741,
 	kCMSampleBufferError_InvalidSampleData				= -12742,
-    kCMSampleBufferError_InvalidMediaFormat				= -12743,
+	kCMSampleBufferError_InvalidMediaFormat				= -12743,
 	kCMSampleBufferError_Invalidated					= -12744,
 	kCMSampleBufferError_DataFailed						= -16750,
 	kCMSampleBufferError_DataCanceled					= -16751,
@@ -290,7 +290,7 @@
 																same size, you can pass a single size entry containing the size of one sample. Can be NULL. Must be
 																NULL if the samples are non-contiguous in the buffer (eg. non-interleaved audio, where the channel
 																values for a single sample are scattered through the buffer). */
-	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sBufOut)		/*! @param sBufOut
+	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)		/*! @param sampleBufferOut
 																Returned newly created CMSampleBuffer. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
@@ -398,7 +398,7 @@
 																same size, you can pass a single size entry containing the size of one sample. Can be NULL. Must be
 																NULL if the samples are non-contiguous in the buffer (eg. non-interleaved audio, where the channel
 																values for a single sample are scattered through the buffer). */
-	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sBufOut)		/*! @param sBufOut
+	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)		/*! @param sampleBufferOut
 																Returned newly created CMSampleBuffer. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
@@ -431,13 +431,13 @@
 																A description of the media data's format. Cannot be NULL. */
 	CMItemCount numSamples,									/*! @param numSamples
 																Number of samples in the CMSampleBuffer. Must not be 0. */
-	CMTime	sbufPTS,										/*! @param sbufPTS
+	CMTime	presentationTimeStamp,							/*! @param presentationTimeStamp
 																Timestamp of the first sample in the buffer. Must be a numeric CMTime. */
 	const AudioStreamPacketDescription * CM_NULLABLE packetDescriptions,	/*! @param packetDescriptions
 																Array of packetDescriptions, one for each of numSamples. May be NULL
 																if the samples are known to have a constant number of frames per
 																packet and a constant size. */
-	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sBufOut)		/*! @param sBufOut
+	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)		/*! @param sampleBufferOut
 																Returned newly created CMSampleBuffer. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
@@ -455,19 +455,19 @@
 	CFAllocatorRef CM_NULLABLE allocator,								/*! @param allocator
 																			The allocator to use for allocating the CMSampleBuffer object.
 																			Pass kCFAllocatorDefault to use the default allocator. */
-	CMBlockBufferRef CM_NULLABLE dataBuffer,							/*! @param dataBuffer
+	CMBlockBufferRef CM_NONNULL dataBuffer,								/*! @param dataBuffer
 																			CMBlockBuffer already containing the media data. Must not be NULL. */
 	CMFormatDescriptionRef CM_NONNULL formatDescription,				/*! @param formatDescription
 																			A description of the media data's format. Cannot be NULL. */
 	CMItemCount numSamples,												/*! @param numSamples
 																			Number of samples in the CMSampleBuffer. Must not be 0. */
-	CMTime	sbufPTS,													/*! @param sbufPTS
+	CMTime	presentationTimeStamp,										/*! @param presentationTimeStamp
 																			Timestamp of the first sample in the buffer. Must be a numeric CMTime. */
 	const AudioStreamPacketDescription * CM_NULLABLE packetDescriptions,/*! @param packetDescriptions
 																			Array of packetDescriptions, one for each of numSamples. May be NULL
 																			if the samples are known to have a constant number of frames per
 																			packet and a constant size. */
-	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sBufOut)					/*! @param sBufOut
+	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)					/*! @param sampleBufferOut
 																			Returned newly created CMSampleBuffer. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
@@ -517,7 +517,7 @@
 	const CMSampleTimingInfo * CM_NONNULL sampleTiming,		/*! @param sampleTiming
 																A CMSampleTimingInfo struct that provides the timing information for the media
 																represented by the CVImageBuffer. */
-	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sBufOut)		/*! @param sBufOut
+	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)		/*! @param sampleBufferOut
 																Returned newly created CMSampleBuffer. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
@@ -560,7 +560,7 @@
 	const CMSampleTimingInfo * CM_NONNULL sampleTiming,			/*! @param sampleTiming
 																	A CMSampleTimingInfo struct that provides the timing information for the media
 																	represented by the CVImageBuffer. */
-	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sBufOut)			/*! @param sBufOut
+	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)			/*! @param sampleBufferOut
 																	Returned newly created CMSampleBuffer. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
 
@@ -580,7 +580,7 @@
 																	Pass kCFAllocatorDefault to use the default allocator. */
 	CMSampleBufferRef CM_NONNULL sbuf,							/*! @param sbuf
 																	CMSampleBuffer being copied. */
-	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sbufCopyOut)		/*! @param sbufCopyOut
+	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)		/*! @param sampleBufferOut
 																	Returned newly created CMSampleBuffer. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
@@ -613,7 +613,7 @@
 																set to the presentation time of the numerically earliest sample, and decodeTimeStamp set to
 																kCMTimeInvalid. Behaviour is undefined if samples in a CMSampleBuffer (or even in multiple
 																buffers in the same stream) have the same presentationTimeStamp. Can be NULL. */
-  CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sBufCopyOut)	/*! @param sBufCopyOut
+  CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)	/*! @param sampleBufferOut
 																Returned newly created CMSampleBuffer. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 	
@@ -632,7 +632,7 @@
 											  
   CFRange sampleRange,									/*! @param sampleRange
 															The range of samples to copy from sbuf, where sample 0 is the first sample in the sbuf */
-  CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sBufOut)	/*! @param sBufOut
+  CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)	/*! @param sampleBufferOut
 															Returned newly created CMSampleBuffer. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
@@ -709,11 +709,11 @@
 OSStatus CMSampleBufferSetDataBufferFromAudioBufferList(
 	CMSampleBufferRef CM_NONNULL sbuf,				/*! @param sbuf
 														CMSampleBuffer being modified. */
-	CFAllocatorRef CM_NULLABLE bbufStructAllocator,	/*! @param bbufStructAllocator
+	CFAllocatorRef CM_NULLABLE blockBufferStructureAllocator,	/*! @param blockBufferStructureAllocator
 														Allocator to use when creating the CMBlockBuffer structure. */
-	CFAllocatorRef CM_NULLABLE bbufMemoryAllocator,	/*! @param bbufMemoryAllocator
+	CFAllocatorRef CM_NULLABLE blockBufferBlockAllocator,	/*! @param blockBufferBlockAllocator
 														Allocator to use for memory block held by the CMBlockBuffer. */
-	uint32_t flags,									/*! @param flags
+	uint32_t flags,						/*! @param flags
 														Flags controlling operation. */
 	const AudioBufferList * CM_NONNULL bufferList)	/*! @param bufferList
 														Buffer list whose data will be copied into the new CMBlockBuffer. */
@@ -746,11 +746,11 @@
 																	Size of the bufferListOut allocated by the client. If bufferListOut
 																	is not NULL and bufferListSize is insufficient, kFigSampleBufferError_ArrayTooSmall
 																	is returned. */
-	CFAllocatorRef CM_NULLABLE bbufStructAllocator,				/*! @param bbufStructAllocator
+	CFAllocatorRef CM_NULLABLE blockBufferStructureAllocator,			/*! @param blockBufferStructureAllocator
 																	Allocator to use when creating the CMBlockBuffer structure. */
-	CFAllocatorRef CM_NULLABLE bbufMemoryAllocator,				/*! @param bbufMemoryAllocator
+	CFAllocatorRef CM_NULLABLE blockBufferBlockAllocator,		/*! @param blockBufferBlockAllocator
 																	Allocator to use for memory block held by the CMBlockBuffer. */
-	uint32_t flags,												/*! @param flags
+	uint32_t flags,									/*! @param flags
 																	Flags controlling operation. */
 	CM_RETURNS_RETAINED_PARAMETER CMBlockBufferRef CM_NULLABLE * CM_NULLABLE blockBufferOut)	/*! @param blockBufferOut
 																	The retained CMBlockBuffer. */
@@ -905,7 +905,7 @@
 OSStatus CMSampleBufferTrackDataReadiness(
 	CMSampleBufferRef CM_NONNULL sbuf,				/*! @param sbuf
 														CMSampleBuffer being modified. */
-	CMSampleBufferRef CM_NONNULL sbufToTrack)		/*! @param sbufToTrack
+	CMSampleBufferRef CM_NONNULL sampleBufferToTrack)		/*! @param sampleBufferToTrack
 														CMSampleBuffer being tracked. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
@@ -1203,8 +1203,8 @@
 OSStatus CMSampleBufferGetSampleTimingInfoArray(
 	CMSampleBufferRef CM_NONNULL sbuf,						/*! @param sbuf
 																CMSampleBuffer being interrogated */
-	CMItemCount timingArrayEntries,							/*! @param timingArrayEntries
-																Number of entries in timingArray */
+	CMItemCount numSampleTimingEntries,						/*! @param numSampleTimingEntries
+																Number of entries in *timingArrayOut */
 	CMSampleTimingInfo * CM_NULLABLE timingArrayOut,		/*! @param timingArrayOut
 																Points to an array of CMSampleTimingInfo structs
 																to receive the timing info. */
@@ -1600,7 +1600,7 @@
 		frame.  This attachment identifies the reason for the droppage.
 */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_DroppedFrameReason  // CFString, frame drop reason
-							__OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_6_0);
+							API_AVAILABLE(ios(6.0));
 
 /*!
 	@constant	kCMSampleBufferDroppedFrameReason_FrameWasLate
@@ -1611,7 +1611,7 @@
 		caused by the client's processing taking too long.
 */
 CM_EXPORT const CFStringRef kCMSampleBufferDroppedFrameReason_FrameWasLate
-							__OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_6_0);
+							API_AVAILABLE(ios(6.0));
 	
 /*!
 	@constant	kCMSampleBufferDroppedFrameReason_OutOfBuffers
@@ -1622,7 +1622,7 @@
 		buffers for too long and can be alleviated by returning buffers to the provider.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferDroppedFrameReason_OutOfBuffers
-							__OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_6_0);
+							API_AVAILABLE(ios(6.0));
 	
 /*!
 	@constant	kCMSampleBufferDroppedFrameReason_Discontinuity
@@ -1633,7 +1633,7 @@
 		typically caused by the system being too busy.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferDroppedFrameReason_Discontinuity
-							__OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_6_0);
+							API_AVAILABLE(ios(6.0));
 	
 /*!
 	@constant	kCMSampleBufferAttachmentKey_DroppedFrameReasonInfo
@@ -1643,7 +1643,7 @@
 		frame. If present, this attachment provides additional information about the kCMSampleBufferAttachmentKey_DroppedFrameReason.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_DroppedFrameReasonInfo  
-							__OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_7_0); // CFString, dropped frame reason additional information
+							API_AVAILABLE(ios(7.0)); // CFString, dropped frame reason additional information
 	
 /*!
 	@constant	kCMSampleBufferDroppedFrameReasonInfo_CameraModeSwitch
@@ -1654,7 +1654,7 @@
 		session is configured for still image capture on some devices.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferDroppedFrameReasonInfo_CameraModeSwitch
-							__OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_7_0);
+							API_AVAILABLE(ios(7.0));
 	
 	
 	
@@ -1667,7 +1667,7 @@
         during the capture.  This key will not be present in CMSampleBuffers coming from cameras without a lens stabilization module.
 */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_StillImageLensStabilizationInfo  // CFString, one of kCMSampleBufferLensStabilizationInfo_*
-							__OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_9_0);
+							API_AVAILABLE(ios(9.0));
 
 /*!
  @constant	kCMSampleBufferLensStabilizationInfo_Active
@@ -1675,7 +1675,7 @@
  @discussion
  */
 CM_EXPORT const CFStringRef kCMSampleBufferLensStabilizationInfo_Active  // CFString
-							__OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_9_0);
+							API_AVAILABLE(ios(9.0));
 
 /*!
  @constant	kCMSampleBufferLensStabilizationInfo_OutOfRange
@@ -1685,7 +1685,7 @@
 	compensate for the movement.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferLensStabilizationInfo_OutOfRange  // CFString
-							__OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_9_0);
+							API_AVAILABLE(ios(9.0));
 
 /*!
  @constant	kCMSampleBufferLensStabilizationInfo_Unavailable
@@ -1695,7 +1695,7 @@
 	to compensate for the motion of the device.  The module may be available at a later time.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferLensStabilizationInfo_Unavailable  // CFString
-							__OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_9_0);
+							API_AVAILABLE(ios(9.0));
 
 /*!
  @constant	kCMSampleBufferLensStabilizationInfo_Off
@@ -1704,7 +1704,7 @@
 	The value of kCMSampleBufferAttachmentKey_StillImageLensStabilizationInfo if the lens stabilization module was not used for this capture.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferLensStabilizationInfo_Off  // CFString
-							__OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_9_0);
+							API_AVAILABLE(ios(9.0));
 
 /*!
 	 @constant	kCMSampleBufferAttachmentKey_CameraIntrinsicMatrix
@@ -1718,7 +1718,7 @@
 			ox and oy are the coordinates of the principal point. The origin is the upper left of the frame.
  */
 CM_EXPORT const CFStringRef kCMSampleBufferAttachmentKey_CameraIntrinsicMatrix  // CFData (matrix_float3x3)
-							__OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_11_0);
+							API_AVAILABLE(ios(11.0));
 
 /*!
 	@constant	kCMSampleBufferAttachmentKey_ForceKeyFrame
@@ -1752,7 +1752,7 @@
 CMSampleBufferCallForEachSample(
 	CMSampleBufferRef CM_NONNULL sbuf,		/*! @param sbuf
 												CMSampleBuffer that may contain multiple samples. */
-	OSStatus (* CM_NONNULL callback)( CMSampleBufferRef CM_NONNULL sampleBuffer, CMItemCount index, void * CM_NULLABLE refcon ),
+	OSStatus (* CM_NONNULL CF_NOESCAPE callback)( CMSampleBufferRef CM_NONNULL sampleBuffer, CMItemCount index, void * CM_NULLABLE refcon ),
 											/*! @param callback
 												Function to be called for each individual sample. */
 	void * CM_NULLABLE refcon )				/*! @param refcon
@@ -1776,7 +1776,7 @@
 CMSampleBufferCallBlockForEachSample(
 	CMSampleBufferRef CM_NONNULL sbuf,		/*! @param sbuf
 												CMSampleBuffer that may contain multiple samples. */
-	OSStatus (^ CM_NONNULL handler)( CMSampleBufferRef CM_NONNULL sampleBuffer, CMItemCount index ) )
+	OSStatus (^ CM_NONNULL CF_NOESCAPE handler)( CMSampleBufferRef CM_NONNULL sampleBuffer, CMItemCount index ) )
 											/*! @param handler
 												Block to be called for each individual sample. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_8_0);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSync.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSync.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSync.h	2018-05-10 18:14:23.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSync.h	2018-05-23 20:22:04.000000000 -0700
@@ -3,7 +3,7 @@
  
 	Framework:  CoreMedia
  
-	Copyright © 2006-2015 Apple Inc. All rights reserved.
+	Copyright © 2006-2018 Apple Inc. All rights reserved.
  
 */
 
@@ -164,8 +164,8 @@
 CM_EXPORT OSStatus
 CMClockGetAnchorTime( 
 		CMClockRef CM_NONNULL clock,
-		CMTime * CM_NONNULL outClockTime,
-		CMTime * CM_NONNULL outReferenceClockTime )
+		CMTime * CM_NONNULL clockTimeOut,
+		CMTime * CM_NONNULL referenceClockTimeOut )
 			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
 
 /*!
@@ -259,7 +259,7 @@
 	@discussion
 		Only returns NULL if there was an error (such as timebase == NULL).
 */
-CM_EXPORT CMClockOrTimebaseRef CM_NULLABLE
+CM_EXPORT CMClockOrTimebaseRef CM_NONNULL
 CMTimebaseCopyMaster(
 		CMTimebaseRef CM_NONNULL timebase )
 			__OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
@@ -268,7 +268,7 @@
 	@function	CMTimebaseCopyUltimateMasterClock
 	@abstract	Returns the master clock that is the master of all of a timebase's master timebases.
 */
-CM_EXPORT CMClockRef CM_NULLABLE
+CM_EXPORT CMClockRef CM_NONNULL
 CMTimebaseCopyUltimateMasterClock(
 		CMTimebaseRef CM_NONNULL timebase )
 			__OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
@@ -283,7 +283,7 @@
 CM_EXPORT CMTimebaseRef CM_NULLABLE
 CMTimebaseGetMasterTimebase(
 		CMTimebaseRef CM_NONNULL timebase )
-			__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_8, __MAC_10_11, __IPHONE_6_0, __IPHONE_9_0);
+			API_DEPRECATED_WITH_REPLACEMENT("CMTimebaseCopyMasterTimebase", macosx(10.8, 10.11), ios(6.0, 9.0));
 
 /*!
 	@function	CMTimebaseGetMasterClock
@@ -295,7 +295,7 @@
 CM_EXPORT CMClockRef CM_NULLABLE
 CMTimebaseGetMasterClock(
 		CMTimebaseRef CM_NONNULL timebase )
-			__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_8, __MAC_10_11, __IPHONE_6_0, __IPHONE_9_0);
+			API_DEPRECATED_WITH_REPLACEMENT("CMTimebaseCopyMasterClock", macosx(10.8, 10.11), ios(6.0, 9.0));
 
 /*!
 	@function	CMTimebaseGetMaster
@@ -308,7 +308,7 @@
 CM_EXPORT CMClockOrTimebaseRef CM_NULLABLE
 CMTimebaseGetMaster(
 		CMTimebaseRef CM_NONNULL timebase )
-			__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_8, __MAC_10_11, __IPHONE_6_0, __IPHONE_9_0);
+			API_DEPRECATED_WITH_REPLACEMENT("CMTimebaseCopyMaster", macosx(10.8, 10.11), ios(6.0, 9.0));
 
 /*!
 	@function	CMTimebaseGetUltimateMasterClock
@@ -319,7 +319,7 @@
 CM_EXPORT CMClockRef CM_NULLABLE
 CMTimebaseGetUltimateMasterClock(
 		CMTimebaseRef CM_NONNULL timebase )
-			__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_8, __MAC_10_11, __IPHONE_6_0, __IPHONE_9_0);
+			API_DEPRECATED_WITH_REPLACEMENT("CMTimebaseCopyUltimateMasterClock", macosx(10.8, 10.11), ios(6.0, 9.0));
 		
 /*!
 	@function	CMTimebaseGetTime
@@ -390,8 +390,8 @@
 CM_EXPORT OSStatus 
 CMTimebaseGetTimeAndRate( 
 		CMTimebaseRef CM_NONNULL timebase,
-		CMTime * CM_NULLABLE outTime,
-		Float64 * CM_NULLABLE outRate )
+		CMTime * CM_NULLABLE timeOut,
+		Float64 * CM_NULLABLE rateOut )
 			__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_6_0);
 
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTime.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTime.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTime.h	2018-03-03 20:52:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTime.h	2018-05-23 20:22:04.000000000 -0700
@@ -3,7 +3,7 @@
 	
 	Framework:  CoreMedia
  
-    Copyright 2005-2016 Apple Inc. All rights reserved.
+	Copyright © 2005-2018 Apple Inc. All rights reserved.
  
 */
 
@@ -326,12 +326,12 @@
 				are considered to be durations and can be added to times in other epochs.
 				Times in different epochs can be compared, however, because numerically greater 
 				epochs always occur after numerically lesser epochs. 
-    @result     The sum of the two CMTimes (addend1 + addend2).
+    @result     The sum of the two CMTimes (lhs + rhs).
 */
 CM_EXPORT 
 CMTime CMTimeAdd(
-				CMTime addend1,				/*! @param addend1			A CMTime to be added. */
-				CMTime addend2)				/*! @param addend2			Another CMTime to be added. */
+				CMTime lhs,				/*! @param lhs			A CMTime to be added. */
+				CMTime rhs)				/*! @param rhs			Another CMTime to be added. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 
@@ -372,12 +372,12 @@
 				are considered to be durations and can be subtracted from times in other epochs.
 				Times in different epochs can be compared, however, because numerically greater 
 				epochs always occur after numerically lesser epochs. 
-    @result     The difference of the two CMTimes (minuend - subtrahend).
+    @result     The difference of the two CMTimes (lhs - rhs).
 */
 CM_EXPORT 
 CMTime CMTimeSubtract(
-				CMTime minuend,		/*! @param minuend		The CMTime from which the subtrahend will be subtracted. */
-				CMTime subtrahend)	/*! @param subtrahend	The CMTime that will be subtracted from the minuend. */
+				CMTime lhs,		/*! @param lhs		The CMTime from which the rhs will be subtracted. */
+				CMTime rhs)		/*! @param rhs		The CMTime that will be subtracted from the lhs. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 
@@ -562,7 +562,7 @@
 */
 CM_EXPORT 
 CMTime CMTimeMakeFromDictionary(
-				CFDictionaryRef CM_NULLABLE dict)	/*! @param dict CFDictionary from which to create CMTime. */
+				CFDictionaryRef CM_NULLABLE dictionaryRepresentation)	/*! @param dictionaryRepresentation CFDictionary from which to create CMTime. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 CM_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTimeRange.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTimeRange.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTimeRange.h	2018-05-10 13:14:44.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMTimeRange.h	2018-05-23 20:22:04.000000000 -0700
@@ -3,7 +3,7 @@
 	
 	Framework:  CoreMedia
  
-    Copyright 2007-2015 Apple Inc. All rights reserved.
+	Copyright © 2007-2018 Apple Inc. All rights reserved.
  
 */
 
@@ -108,25 +108,25 @@
 /*!
 	@function	CMTimeRangeGetUnion
     @abstract   Returns the union of two CMTimeRanges.
-    @discussion	This function returns a CMTimeRange structure that represents the union of the time ranges specified by the <i>range1</i> and <i>range2</i> parameters.
+    @discussion	This function returns a CMTimeRange structure that represents the union of the time ranges specified by the <i>range</i> and <i>otherRange</i> parameters.
 				This is the smallest range that includes all times that are in either range.
 	@result     The union of the two CMTimeRanges.
 */
 CM_EXPORT CMTimeRange CMTimeRangeGetUnion(
-				CMTimeRange range1,				/*! @param range1			A CMTimeRange to be unioned. */
-				CMTimeRange range2)				/*! @param range2			Another CMTimeRange to be unioned. */
+				CMTimeRange range,				/*! @param range			A CMTimeRange to be unioned. */
+				CMTimeRange otherRange)				/*! @param otherRange			Another CMTimeRange to be unioned. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 /*!
 	@function	CMTimeRangeGetIntersection
     @abstract   Returns the intersection of two CMTimeRanges.
-    @discussion	This function returns a CMTimeRange structure that represents the intersection of the time ranges specified by the <i>range1</i> and <i>range2</i> parameters.
+    @discussion	This function returns a CMTimeRange structure that represents the intersection of the time ranges specified by the <i>range</i> and <i>otherRange</i> parameters.
 				This is the largest range that both ranges include.
 	@result     The intersection of the two CMTimeRanges.
 */
 CM_EXPORT CMTimeRange CMTimeRangeGetIntersection(
-				CMTimeRange range1,				/*! @param range1			A CMTimeRange to be intersected. */
-				CMTimeRange range2)				/*! @param range2			Another CMTimeRange to be intersected. */
+				CMTimeRange range,				/*! @param range			A CMTimeRange to be intersected. */
+				CMTimeRange otherRange)				/*! @param otherRange			Another CMTimeRange to be intersected. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 /*!
@@ -155,13 +155,13 @@
 /*!
 	@function	CMTimeRangeContainsTimeRange
 	@abstract	Indicates whether a time range is contained within a time range.
-    @discussion	This function returns a Boolean value that indicates whether the time range specified by the <i>range1</i> parameter
-				contains the range specified by the <i>range2</i> parameter.
+    @discussion	This function returns a Boolean value that indicates whether the time range specified by the <i>range</i> parameter
+				contains the range specified by the <i>otherRange</i> parameter.
     @result     Returns true if the second time range is contained within the first time range, false if it is not.
 */
 CM_EXPORT Boolean CMTimeRangeContainsTimeRange(
-				CMTimeRange range1,				/*! @param range1			A CMTimeRange. */
-				CMTimeRange range2)				/*! @param range2			Another CMTimeRange to be tested for inclusion. */
+				CMTimeRange range,				/*! @param range			A CMTimeRange. */
+				CMTimeRange otherRange)				/*! @param otherRange			Another CMTimeRange to be tested for inclusion. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 /*!
@@ -221,7 +221,20 @@
 				CMTimeRange fromRange, 
 				CMTimeRange toRange )
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
-	
+
+/*!
+	@function	CMTimeFoldIntoRange
+	@abstract	Folds a time into the given range.  This can be used in looping time calculations.
+	@result		A CMTime structure representing the translated duration.
+	@discussion	Note that for certain types of looping, you may want to NOT fold times that are prior
+				to the loop range.  That's up to the client.
+*/
+CM_EXPORT CMTime
+CMTimeFoldIntoRange(
+				CMTime time,					/*! @param time				The CMTime to fold. */
+				CMTimeRange foldRange )			/*! @param foldRange		The CMTimeRange into which to fold it. */
+							API_AVAILABLE(macosx(10.14), ios(12.0));
+
 /*!
 	@function	CMTimeRangeFromTimeToTime
 	@abstract	Make a valid CMTimeRange with the given starting and ending times.
@@ -251,7 +264,7 @@
 	@result		The created CMTimeRange.  
 */
 CM_EXPORT CMTimeRange CMTimeRangeMakeFromDictionary(
-				CFDictionaryRef CM_NONNULL dict)			/*! @param dict				A CFDictionary from which to create a CMTimeRange. */
+				CFDictionaryRef CM_NONNULL dictionaryRepresentation)			/*! @param dictionaryRepresentation				A CFDictionary from which to create a CMTimeRange. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
 CM_ASSUME_NONNULL_BEGIN
@@ -382,7 +395,7 @@
 	@result		The created CMTimeMapping.  
 */
 CM_EXPORT CMTimeMapping CMTimeMappingMakeFromDictionary(
-				CFDictionaryRef CM_NONNULL dict)			/*! @param dict				A CFDictionary from which to create a CMTimeMapping. */
+				CFDictionaryRef CM_NONNULL dictionaryRepresentation)			/*! @param dictionaryRepresentation				A CFDictionary from which to create a CMTimeMapping. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
 CM_ASSUME_NONNULL_BEGIN
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CoreMedia.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CoreMedia.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CoreMedia.apinotes	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CoreMedia.apinotes	2018-05-24 23:10:56.000000000 -0700
@@ -0,0 +1,1181 @@
+---
+Name: CoreMedia
+#pragma mark -
+#pragma mark Functions
+Functions:
+#pragma mark .. CMAudioClock
+- Name: CMAudioClockCreate
+  SwiftName: "CMClock.createWithDefaultAudioDevice(allocator:clockOut:)"
+#pragma mark .. CMAudioDeviceClock
+- Name: CMAudioDeviceClockCreate
+  SwiftName: "CMClock.createWithAudioDevice(allocator:deviceUID:clockOut:)"
+- Name: CMAudioDeviceClockCreateFromAudioDeviceID
+  SwiftName: "CMClock.createWithAudioDevice(allocator:deviceID:clockOut:)"
+- Name: CMAudioDeviceClockSetAudioDeviceUID
+  SwiftName: "CMClock.setAudioDeviceUID(self:_:)"
+- Name: CMAudioDeviceClockSetAudioDeviceID
+  SwiftName: "CMClock.setAudioDeviceID(self:_:)"
+- Name: CMAudioDeviceClockGetAudioDevice
+  SwiftName: "CMClock.getAudioDevice(self:deviceUIDOut:deviceIDOut:trackingDefaultDeviceOut:)"
+#pragma mark .. CMBlockBuffer
+- Name: CMBlockBufferCreateEmpty
+  SwiftName: "CMBlockBuffer.create(allocator:capacity:flags:blockBufferOut:)"
+- Name: CMBlockBufferCreateWithMemoryBlock
+  SwiftName: "CMBlockBuffer.create(allocator:memoryBlock:blockLength:blockAllocator:customBlockSource:offsetToData:dataLength:flags:blockBufferOut:)"
+- Name: CMBlockBufferCreateWithBufferReference
+  SwiftName: "CMBlockBuffer.create(allocator:referenceBuffer:offsetToData:dataLength:flags:blockBufferOut:)"
+- Name: CMBlockBufferCreateContiguous
+  SwiftName: "CMBlockBuffer.createContiguous(allocator:self:blockAllocator:customBlockSource:offsetToData:dataLength:flags:blockBufferOut:)"
+- Name: CMBlockBufferGetTypeID
+  SwiftName: "getter:CMBlockBuffer.typeID()"
+- Name: CMBlockBufferAppendMemoryBlock
+  SwiftName: "CMBlockBuffer.appendMemoryBlock(self:_:length:blockAllocator:customBlockSource:offsetToData:dataLength:flags:)"
+- Name: CMBlockBufferAppendBufferReference
+  SwiftName: "CMBlockBuffer.appendBufferReference(self:_:offsetToData:dataLength:flags:)"
+- Name: CMBlockBufferAssureBlockMemory
+  SwiftName: "CMBlockBuffer.assureBlockMemory(self:)"
+- Name: CMBlockBufferAccessDataBytes
+  SwiftName: "CMBlockBuffer.accessDataBytes(self:atOffset:length:temporaryBlock:returnedPointerOut:)"
+- Name: CMBlockBufferCopyDataBytes
+  SwiftName: "CMBlockBuffer.copyDataBytes(self:atOffset:dataLength:destination:)"
+- Name: CMBlockBufferReplaceDataBytes
+  SwiftName: "CMBlockBuffer.replaceDataBytes(with:self:offsetIntoDestination:dataLength:)"
+- Name: CMBlockBufferFillDataBytes
+  SwiftName: "CMBlockBuffer.fillDataBytes(with:self:offsetIntoDestination:dataLength:)"
+- Name: CMBlockBufferGetDataPointer
+  SwiftName: "CMBlockBuffer.getDataPointer(self:atOffset:lengthAtOffsetOut:totalLengthOut:dataPointerOut:)"
+- Name: CMBlockBufferGetDataLength
+  SwiftName: "getter:CMBlockBuffer.dataLength(self:)"
+- Name: CMBlockBufferIsRangeContiguous
+  SwiftName: "CMBlockBuffer.isRangeContiguous(self:atOffset:length:)"
+- Name: CMBlockBufferIsEmpty
+  SwiftName: "getter:CMBlockBuffer.isEmpty(self:)"
+#pragma mark .. CMBufferQueue
+- Name: CMBufferQueueGetCallbacksForUnsortedSampleBuffers
+  SwiftName: "getter:CMBufferQueue.callbacksForUnsortedSampleBuffers()"
+- Name: CMBufferQueueGetCallbacksForSampleBuffersSortedByOutputPTS
+  SwiftName: "getter:CMBufferQueue.callbacksForSampleBuffersSortedByOutputPTS()"
+- Name: CMBufferQueueCreate
+  SwiftName: "CMBufferQueue.create(allocator:capacity:callbacks:queueOut:)"
+- Name: CMBufferQueueGetTypeID
+  SwiftName: "getter:CMBufferQueue.typeID()"
+- Name: CMBufferQueueEnqueue
+  SwiftName: "CMBufferQueue.enqueue(self:_:)"
+- Name: CMBufferQueueDequeueAndRetain
+  SwiftName: "CMBufferQueue.dequeue(self:)"
+- Name: CMBufferQueueDequeueIfDataReadyAndRetain
+  SwiftName: "CMBufferQueue.dequeueIfDataReady(self:)"
+- Name: CMBufferQueueGetHead
+  SwiftName: "getter:CMBufferQueue.head(self:)"
+- Name: CMBufferQueueIsEmpty
+  SwiftName: "getter:CMBufferQueue.isEmpty(self:)"
+- Name: CMBufferQueueMarkEndOfData
+  SwiftName: "CMBufferQueue.markEndOfData(self:)"
+- Name: CMBufferQueueContainsEndOfData
+  SwiftName: "getter:CMBufferQueue.containsEndOfData(self:)"
+- Name: CMBufferQueueIsAtEndOfData
+  SwiftName: "getter:CMBufferQueue.isAtEndOfData(self:)"
+- Name: CMBufferQueueReset
+  SwiftName: "CMBufferQueue.reset(self:)"
+- Name: CMBufferQueueResetWithCallback
+  SwiftName: "CMBufferQueue.resetWithCallback(self:_:refcon:)"
+- Name: CMBufferQueueGetBufferCount
+  SwiftName: "getter:CMBufferQueue.bufferCount(self:)"
+- Name: CMBufferQueueGetDuration
+  SwiftName: "getter:CMBufferQueue.duration(self:)"
+- Name: CMBufferQueueGetMinDecodeTimeStamp
+  SwiftName: "getter:CMBufferQueue.minDecodeTimeStamp(self:)"
+- Name: CMBufferQueueGetFirstDecodeTimeStamp
+  SwiftName: "getter:CMBufferQueue.firstDecodeTimeStamp(self:)"
+- Name: CMBufferQueueGetMinPresentationTimeStamp
+  SwiftName: "getter:CMBufferQueue.minPresentationTimeStamp(self:)"
+- Name: CMBufferQueueGetFirstPresentationTimeStamp
+  SwiftName: "getter:CMBufferQueue.firstPresentationTimeStamp(self:)"
+- Name: CMBufferQueueGetMaxPresentationTimeStamp
+  SwiftName: "getter:CMBufferQueue.maxPresentationTimeStamp(self:)"
+- Name: CMBufferQueueGetEndPresentationTimeStamp
+  SwiftName: "getter:CMBufferQueue.endPresentationTimeStamp(self:)"
+- Name: CMBufferQueueGetTotalSize
+  SwiftName: "getter:CMBufferQueue.totalSize(self:)"
+- Name: CMBufferQueueInstallTrigger
+  SwiftName: "CMBufferQueue.installTrigger(self:callback:refcon:condition:time:triggerTokenOut:)"
+- Name: CMBufferQueueInstallTriggerWithIntegerThreshold
+  SwiftName: "CMBufferQueue.installTrigger(self:callback:refcon:condition:threshold:triggerTokenOut:)"
+- Name: CMBufferQueueRemoveTrigger
+  SwiftName: "CMBufferQueue.removeTrigger(self:_:)"
+- Name: CMBufferQueueTestTrigger
+  SwiftName: "CMBufferQueue.testTrigger(self:_:)"
+- Name: CMBufferQueueCallForEachBuffer
+  SwiftName: "CMBufferQueue.callForEachBuffer(self:_:refcon:)"
+- Name: CMBufferQueueSetValidationCallback
+  SwiftName: "CMBufferQueue.setValidationCallback(self:_:refcon:)"
+#pragma mark .. CMFormatDescription
+- Name: CMFormatDescriptionCreate
+  SwiftName: "CMFormatDescription.create(allocator:mediaType:mediaSubType:extensions:formatDescriptionOut:)"
+- Name: CMFormatDescriptionGetTypeID
+  SwiftName: "getter:CMFormatDescription.typeID()"
+- Name: CMFormatDescriptionEqual
+  SwiftName: "CMFormatDescription.equalTo(self:_:)"
+- Name: CMFormatDescriptionEqualIgnoringExtensionKeys
+  SwiftName: "CMFormatDescription.equalTo(self:_:extensionKeysToIgnore:sampleDescriptionExtensionAtomKeysToIgnore:)"
+- Name: CMFormatDescriptionGetMediaType
+  SwiftName: "getter:CMFormatDescription.mediaType(self:)"
+- Name: CMFormatDescriptionGetMediaSubType
+  SwiftName: "getter:CMFormatDescription.mediaSubType(self:)"
+- Name: CMFormatDescriptionGetExtensions
+  SwiftName: "getter:CMFormatDescription.extensions(self:)"
+- Name: CMFormatDescriptionGetExtension
+  SwiftName: "CMFormatDescription.getExtension(self:_:)"
+- Name: CMAudioFormatDescriptionCreate
+  SwiftName: "CMFormatDescription.createForAudio(allocator:asbd:layoutSize:layout:magicCookieSize:magicCookie:extensions:formatDescriptionOut:)"
+- Name: CMAudioFormatDescriptionGetStreamBasicDescription
+  SwiftName: "getter:CMFormatDescription.audioStreamBasicDescription(self:)"
+- Name: CMAudioFormatDescriptionGetMagicCookie
+  SwiftName: "CMFormatDescription.getAudioMagicCookie(self:sizeOut:)"
+- Name: CMAudioFormatDescriptionGetChannelLayout
+  SwiftName: "CMFormatDescription.getAudioChannelLayout(self:sizeOut:)"
+- Name: CMAudioFormatDescriptionGetFormatList
+  SwiftName: "CMFormatDescription.getAudioFormatList(self:sizeOut:)"
+- Name: CMAudioFormatDescriptionGetRichestDecodableFormat
+  SwiftName: "getter:CMFormatDescription.richestDecodableAudioFormat(self:)"
+- Name: CMAudioFormatDescriptionGetMostCompatibleFormat
+  SwiftName: "getter:CMFormatDescription.mostCompatibleAudioFormat(self:)"
+- Name: CMAudioFormatDescriptionCreateSummary
+  SwiftName: "CMFormatDescription.createAudioSummary(allocator:formatDescriptionArray:flags:formatDescriptionOut:)"
+- Name: CMAudioFormatDescriptionEqual
+  SwiftName: "CMFormatDescription.equalTo(self:_:equalityMask:equalityMaskOut:)"
+- Name: CMVideoFormatDescriptionCreate
+  SwiftName: "CMFormatDescription.createForVideo(allocator:codecType:width:height:extensions:formatDescriptionOut:)"
+- Name: CMVideoFormatDescriptionCreateForImageBuffer
+  SwiftName: "CMFormatDescription.createForVideo(allocator:imageBuffer:formatDescriptionOut:)"
+- Name: CMVideoFormatDescriptionCreateFromH264ParameterSets
+  SwiftName: "CMFormatDescription.createForVideoFromH264ParameterSets(allocator:parameterSetCount:parameterSetPointers:parameterSetSizes:nalUnitHeaderLength:formatDescriptionOut:)"
+- Name: CMVideoFormatDescriptionCreateFromHEVCParameterSets
+  SwiftName: "CMFormatDescription.createForVideoFromHEVCParameterSets(allocator:parameterSetCount:parameterSetPointers:parameterSetSizes:nalUnitHeaderLength:extensions:formatDescriptionOut:)"
+- Name: CMVideoFormatDescriptionGetH264ParameterSetAtIndex
+  SwiftName: "CMFormatDescription.getVideoH264ParameterSetAtIndex(self:_:parameterSetPointerOut:parameterSetSizeOut:parameterSetCountOut:nalUnitHeaderLengthOut:)"
+- Name: CMVideoFormatDescriptionGetHEVCParameterSetAtIndex
+  SwiftName: "CMFormatDescription.getVideoHEVCParameterSetAtIndex(self:_:parameterSetPointerOut:parameterSetSizeOut:parameterSetCountOut:nalUnitHeaderLengthOut:)"
+- Name: CMVideoFormatDescriptionGetDimensions
+  SwiftName: "getter:CMFormatDescription.videoDimensions(self:)"
+- Name: CMVideoFormatDescriptionGetPresentationDimensions
+  SwiftName: "CMFormatDescription.getVideoPresentationDimensions(self:usePixelAspectRatio:useCleanAperture:)"
+- Name: CMVideoFormatDescriptionGetCleanAperture
+  SwiftName: "CMFormatDescription.getVideoCleanAperture(self:originIsAtTopLeft:)"
+- Name: CMVideoFormatDescriptionGetExtensionKeysCommonWithImageBuffers
+  SwiftName: "getter:CMFormatDescription.videoExtensionKeysCommonWithImageBuffers()"
+- Name: CMVideoFormatDescriptionMatchesImageBuffer
+  SwiftName: "CMFormatDescription.matchesImageBuffer(self:_:)"
+- Name: CMMuxedFormatDescriptionCreate
+  SwiftName: "CMFormatDescription.createForMuxed(allocator:muxType:extensions:formatDescriptionOut:)"
+- Name: CMTextFormatDescriptionGetDisplayFlags
+  SwiftName: "CMFormatDescription.getTextDisplayFlags(self:_:)"
+- Name: CMTextFormatDescriptionGetJustification
+  SwiftName: "CMFormatDescription.getTextJustification(self:horizontalOut:verticalOut:)"
+- Name: CMTextFormatDescriptionGetDefaultTextBox
+  SwiftName: "CMFormatDescription.getDefaultTextBox(self:originIsAtTopLeft:heightOfTextTrack:defaultTextBoxOut:)"
+- Name: CMTextFormatDescriptionGetDefaultStyle
+  SwiftName: "CMFormatDescription.getTextDefaultStyle(self:localFontIDOut:boldOut:italicOut:underlineOut:fontSizeOut:colorComponentsOut:)"
+- Name: CMTextFormatDescriptionGetFontName
+  SwiftName: "CMFormatDescription.getTextFontName(self:localFontID:fontNameOut:)"
+- Name: CMTimeCodeFormatDescriptionCreate
+  SwiftName: "CMFormatDescription.createForTimeCode(allocator:timeCodeFormatType:frameDuration:frameQuanta:flags:extensions:formatDescriptionOut:)"
+- Name: CMTimeCodeFormatDescriptionGetFrameDuration
+  SwiftName: "getter:CMFormatDescription.timeCodeFrameDuration(self:)"
+- Name: CMTimeCodeFormatDescriptionGetFrameQuanta
+  SwiftName: "getter:CMFormatDescription.timeCodeFrameQuanta(self:)"
+- Name: CMTimeCodeFormatDescriptionGetTimeCodeFlags
+  SwiftName: "getter:CMFormatDescription.timeCodeFlags(self:)"
+- Name: CMMetadataFormatDescriptionCreateWithKeys
+  SwiftName: "CMFormatDescription.createForMetadata(allocator:metadataType:keys:formatDescriptionOut:)"
+- Name: CMMetadataFormatDescriptionCreateWithMetadataSpecifications
+  SwiftName: "CMFormatDescription.createForMetadata(allocator:metadataType:metadataSpecifications:formatDescriptionOut:)"
+- Name: CMMetadataFormatDescriptionCreateWithMetadataFormatDescriptionAndMetadataSpecifications
+  SwiftName: "CMFormatDescription.createForMetadata(allocator:sourceDescription:metadataSpecifications:formatDescriptionOut:)"
+- Name: CMMetadataFormatDescriptionCreateByMergingMetadataFormatDescriptions
+  SwiftName: "CMFormatDescription.createForMetadataByMerging(allocator:sourceDescription:otherSourceDescription:formatDescriptionOut:)"
+- Name: CMMetadataFormatDescriptionGetKeyWithLocalID
+  SwiftName: "CMFormatDescription.getMetadataKeyWithLocalID(self:_:)"
+- Name: CMMetadataFormatDescriptionGetIdentifiers
+  SwiftName: "getter:CMFormatDescription.metadataIdentifiers(self:)"
+#pragma mark .. CMFormatDescriptionBridge
+- Name: CMVideoFormatDescriptionCreateFromBigEndianImageDescriptionData
+  SwiftName: "CMFormatDescription.createForVideo(allocator:bigEndianImageDescriptionData:size:stringEncoding:flavor:formatDescriptionOut:)"
+- Name: CMVideoFormatDescriptionCreateFromBigEndianImageDescriptionBlockBuffer
+  SwiftName: "CMFormatDescription.createForVideo(allocator:bigEndianImageDescriptionBlockBuffer:stringEncoding:flavor:formatDescriptionOut:)"
+- Name: CMVideoFormatDescriptionCopyAsBigEndianImageDescriptionBlockBuffer
+  SwiftName: "CMFormatDescription.copyAsBigEndianImageDescription(allocator:self:stringEncoding:flavor:blockBufferOut:)"
+- Name: CMAudioFormatDescriptionCreateFromBigEndianSoundDescriptionData
+  SwiftName: "CMFormatDescription.createForAudio(allocator:bigEndianSoundDescriptionData:size:flavor:formatDescriptionOut:)"
+- Name: CMAudioFormatDescriptionCreateFromBigEndianSoundDescriptionBlockBuffer
+  SwiftName: "CMFormatDescription.createForAudio(allocator:bigEndianSoundDescriptionBlockBuffer:flavor:formatDescriptionOut:)"
+- Name: CMAudioFormatDescriptionCopyAsBigEndianSoundDescriptionBlockBuffer
+  SwiftName: "CMFormatDescription.copyAsBigEndianSoundDescription(allocator:self:flavor:blockBufferOut:)"
+- Name: CMDoesBigEndianSoundDescriptionRequireLegacyCBRSampleTableLayout
+  SwiftName: "CMFormatDescription.bigEndianSoundDescriptionRequiresLegacyCBRSampleTableLayout(_:flavor:)"
+- Name: CMTextFormatDescriptionCreateFromBigEndianTextDescriptionData
+  SwiftName: "CMFormatDescription.createForText(allocator:bigEndianTextDescriptionData:size:flavor:mediaType:formatDescriptionOut:)"
+- Name: CMTextFormatDescriptionCreateFromBigEndianTextDescriptionBlockBuffer
+  SwiftName: "CMFormatDescription.createForText(allocator:bigEndianTextDescriptionBlockBuffer:flavor:mediaType:formatDescriptionOut:)"
+- Name: CMTextFormatDescriptionCopyAsBigEndianTextDescriptionBlockBuffer
+  SwiftName: "CMFormatDescription.copyAsBigEndianTextDescription(allocator:self:flavor:blockBufferOut:)"
+- Name: CMClosedCaptionFormatDescriptionCreateFromBigEndianClosedCaptionDescriptionData
+  SwiftName: "CMFormatDescription.createForClosedCaption(allocator:bigEndianClosedCaptionDescriptionData:size:flavor:formatDescriptionOut:)"
+- Name: CMClosedCaptionFormatDescriptionCreateFromBigEndianClosedCaptionDescriptionBlockBuffer
+  SwiftName: "CMFormatDescription.createForClosedCaption(allocator:bigEndianClosedCaptionDescriptionBlockBuffer:flavor:formatDescriptionOut:)"
+- Name: CMClosedCaptionFormatDescriptionCopyAsBigEndianClosedCaptionDescriptionBlockBuffer
+  SwiftName: "CMFormatDescription.copyAsBigEndianClosedCaptionDescription(allocator:self:flavor:blockBufferOut:)"
+- Name: CMTimeCodeFormatDescriptionCreateFromBigEndianTimeCodeDescriptionData
+  SwiftName: "CMFormatDescription.createForTimeCode(allocator:bigEndianTimeCodeDescriptionData:size:flavor:formatDescriptionOut:)"
+- Name: CMTimeCodeFormatDescriptionCreateFromBigEndianTimeCodeDescriptionBlockBuffer
+  SwiftName: "CMFormatDescription.createForTimeCode(allocator:bigEndianTimeCodeDescriptionBlockBuffer:flavor:formatDescriptionOut:)"
+- Name: CMTimeCodeFormatDescriptionCopyAsBigEndianTimeCodeDescriptionBlockBuffer
+  SwiftName: "CMFormatDescription.copyAsBigEndianTimeCodeDescription(allocator:self:flavor:blockBufferOut:)"
+- Name: CMMetadataFormatDescriptionCreateFromBigEndianMetadataDescriptionData
+  SwiftName: "CMFormatDescription.createForMetadata(allocator:bigEndianMetadataDescriptionData:size:flavor:formatDescriptionOut:)"
+- Name: CMMetadataFormatDescriptionCreateFromBigEndianMetadataDescriptionBlockBuffer
+  SwiftName: "CMFormatDescription.createForMetadata(allocator:bigEndianMetadataDescriptionBlockBuffer:flavor:formatDescriptionOut:)"
+- Name: CMMetadataFormatDescriptionCopyAsBigEndianMetadataDescriptionBlockBuffer
+  SwiftName: "CMFormatDescription.copyAsBigEndianMetadataDescription(allocator:self:flavor:blockBufferOut:)"
+#pragma mark .. CMMemoryPool
+- Name: CMMemoryPoolGetTypeID
+  SwiftName: "getter:CMMemoryPool.typeID()"
+- Name: CMMemoryPoolCreate
+  SwiftName: "CMMemoryPool.init(options:)"
+- Name: CMMemoryPoolGetAllocator
+  SwiftName: "getter:CMMemoryPool.allocator(self:)"
+- Name: CMMemoryPoolFlush
+  SwiftName: "CMMemoryPool.flush(self:)"
+- Name: CMMemoryPoolInvalidate
+  SwiftName: "CMMemoryPool.invalidate(self:)"
+#pragma mark .. CMSampleBuffer
+- Name: CMSampleBufferCreate
+  SwiftName: "CMSampleBuffer.create(allocator:dataBuffer:dataReady:makeDataReadyCallback:refcon:formatDescription:sampleCount:sampleTimingEntryCount:sampleTimingArray:sampleSizeEntryCount:sampleSizeArray:sampleBufferOut:)"
+- Name: CMSampleBufferCreateReady
+  SwiftName: "CMSampleBuffer.createReady(allocator:dataBuffer:formatDescription:sampleCount:sampleTimingEntryCount:sampleTimingArray:sampleSizeEntryCount:sampleSizeArray:sampleBufferOut:)"
+- Name: CMAudioSampleBufferCreateWithPacketDescriptions
+  SwiftName: "CMSampleBuffer.createWithAudioPacketDescriptions(allocator:dataBuffer:dataReady:makeDataReadyCallback:refcon:formatDescription:sampleCount:presentationTimeStamp:packetDescriptions:sampleBufferOut:)"
+- Name: CMAudioSampleBufferCreateReadyWithPacketDescriptions
+  SwiftName: "CMSampleBuffer.createReadyWithAudioPacketDescriptions(allocator:dataBuffer:formatDescription:sampleCount:presentationTimeStamp:packetDescriptions:sampleBufferOut:)"
+- Name: CMSampleBufferCreateForImageBuffer
+  SwiftName: "CMSampleBuffer.create(allocator:imageBuffer:dataReady:makeDataReadyCallback:refcon:formatDescription:sampleTiming:sampleBufferOut:)"
+- Name: CMSampleBufferCreateReadyWithImageBuffer
+  SwiftName: "CMSampleBuffer.createReady(allocator:imageBuffer:formatDescription:sampleTiming:sampleBufferOut:)"
+- Name: CMSampleBufferCreateCopy
+  SwiftName: "CMSampleBuffer.copy(allocator:self:sampleBufferOut:)"
+- Name: CMSampleBufferCreateCopyWithNewTiming
+  SwiftName: "CMSampleBuffer.copyWithNewTiming(allocator:self:sampleTimingEntryCount:sampleTimingArray:sampleBufferOut:)"
+- Name: CMSampleBufferCopySampleBufferForRange
+  SwiftName: "CMSampleBuffer.copyForRange(allocator:self:sampleRange:sampleBufferOut:)"
+- Name: CMSampleBufferGetTypeID
+  SwiftName: "getter:CMSampleBuffer.typeID()"
+- Name: CMSampleBufferSetDataBuffer
+  SwiftName: "CMSampleBuffer.setDataBuffer(self:newValue:)"
+- Name: CMSampleBufferGetDataBuffer
+  SwiftName: "getter:CMSampleBuffer.dataBuffer(self:)"
+- Name: CMSampleBufferGetImageBuffer
+  SwiftName: "getter:CMSampleBuffer.imageBuffer(self:)"
+- Name: CMSampleBufferSetDataBufferFromAudioBufferList
+  SwiftName: "CMSampleBuffer.setDataBufferFromAudioBufferList(self:blockBufferAllocator:blockBufferMemoryAllocator:flags:bufferList:)"
+- Name: CMSampleBufferGetAudioBufferListWithRetainedBlockBuffer
+  SwiftName: "CMSampleBuffer.getAudioBufferList(self:bufferListSizeNeededOut:bufferListOut:bufferListSize:blockBufferAllocator:blockBufferMemoryAllocator:flags:blockBufferOut:)"
+- Name: CMSampleBufferGetAudioStreamPacketDescriptions
+  SwiftName: "CMSampleBuffer.getAudioStreamPacketDescriptions(self:allocatedSize:packetDescriptionsOut:packetDescriptionsSizeNeededOut:)"
+- Name: CMSampleBufferGetAudioStreamPacketDescriptionsPtr
+  SwiftName: "CMSampleBuffer.getAudioStreamPacketDescriptionsPointer(self:_:sizeOut:)"
+- Name: CMSampleBufferCopyPCMDataIntoAudioBufferList
+  SwiftName: "CMSampleBuffer.copyPCMData(self:at:frameCount:into:)"
+- Name: CMSampleBufferSetDataReady
+  SwiftName: "CMSampleBuffer.setDataReady(self:)"
+- Name: CMSampleBufferDataIsReady
+  SwiftName: "getter:CMSampleBuffer.dataIsReady(self:)"
+- Name: CMSampleBufferSetDataFailed
+  SwiftName: "CMSampleBuffer.setDataFailed(self:_:)"
+- Name: CMSampleBufferHasDataFailed
+  SwiftName: "CMSampleBuffer.hasDataFailed(self:_:)"
+- Name: CMSampleBufferMakeDataReady
+  SwiftName: "CMSampleBuffer.makeDataReady(self:)"
+- Name: CMSampleBufferTrackDataReadiness
+  SwiftName: "CMSampleBuffer.trackDataReadiness(self:of:)"
+- Name: CMSampleBufferInvalidate
+  SwiftName: "CMSampleBuffer.invalidate(self:)"
+- Name: CMSampleBufferSetInvalidateCallback
+  SwiftName: "CMSampleBuffer.setInvalidateCallback(self:_:refcon:)"
+- Name: CMSampleBufferSetInvalidateHandler
+  SwiftName: "CMSampleBuffer.setInvalidateHandler(self:_:)"
+- Name: CMSampleBufferIsValid
+  SwiftName: "getter:CMSampleBuffer.isValid(self:)"
+- Name: CMSampleBufferGetNumSamples
+  SwiftName: "getter:CMSampleBuffer.sampleCount(self:)"
+- Name: CMSampleBufferGetDuration
+  SwiftName: "getter:CMSampleBuffer.duration(self:)"
+- Name: CMSampleBufferGetPresentationTimeStamp
+  SwiftName: "getter:CMSampleBuffer.presentationTimeStamp(self:)"
+- Name: CMSampleBufferGetDecodeTimeStamp
+  SwiftName: "getter:CMSampleBuffer.decodeTimeStamp(self:)"
+- Name: CMSampleBufferGetOutputDuration
+  SwiftName: "CMSampleBuffer.outputDuration(self:)"
+- Name: CMSampleBufferGetOutputPresentationTimeStamp
+  SwiftName: "getter:CMSampleBuffer.outputPresentationTimeStamp(self:)"
+- Name: CMSampleBufferSetOutputPresentationTimeStamp
+  SwiftName: "setter:CMSampleBuffer.outputPresentationTimeStamp(self:newValue:)"
+- Name: CMSampleBufferGetOutputDecodeTimeStamp
+  SwiftName: "getter:CMSampleBuffer.outputDecodeTimeStamp(self:)"
+- Name: CMSampleBufferGetSampleTimingInfoArray
+  SwiftName: "CMSampleBuffer.getSampleTimingInfoArray(self:entryCount:arrayToFill:entriesNeededOut:)"
+- Name: CMSampleBufferGetOutputSampleTimingInfoArray
+  SwiftName: "CMSampleBuffer.getOutputSampleTimingInfoArray(self:entryCount:arrayToFill:entriesNeededOut:)"
+- Name: CMSampleBufferGetSampleTimingInfo
+  SwiftName: "CMSampleBuffer.getSampleTimingInfo(self:at:timingInfoOut:)"
+- Name: CMSampleBufferGetSampleSizeArray
+  SwiftName: "CMSampleBuffer.getSampleSizeArray(self:entryCount:arrayToFill:entriesNeededOut:)"
+- Name: CMSampleBufferGetSampleSize
+  SwiftName: "CMSampleBuffer.getSampleSize(self:at:)"
+- Name: CMSampleBufferGetTotalSampleSize
+  SwiftName: "getter:CMSampleBuffer.totalSampleSize(self:)"
+- Name: CMSampleBufferGetFormatDescription
+  SwiftName: "getter:CMSampleBuffer.formatDescription(self:)"
+- Name: CMSampleBufferGetSampleAttachmentsArray
+  SwiftName: "CMSampleBuffer.getSampleAttachmentsArray(self:createIfNecessary:)"
+- Name: CMSampleBufferCallForEachSample
+  SwiftName: "CMSampleBuffer.callForEachSample(self:_:refcon:)"
+- Name: CMSampleBufferCallBlockForEachSample
+  SwiftName: "CMSampleBuffer.callForEachSample(self:_:)"
+#pragma mark .. CMSync
+- Name: CMClockGetTypeID
+  SwiftName: "getter:CMClock.typeID()"
+- Name: CMClockGetHostTimeClock
+  SwiftName: "getter:CMClock.hostTimeClock()"
+- Name: CMClockConvertHostTimeToSystemUnits
+  SwiftName: "CMClock.convertHostTimeToSystemUnits(_:)"
+- Name: CMClockMakeHostTimeFromSystemUnits
+  SwiftName: "CMClock.convertHostTimeFromSystemUnitsToCMTime(_:)"
+- Name: CMClockGetTime
+  SwiftName: "getter:CMClock.time(self:)"
+- Name: CMClockGetAnchorTime
+  SwiftName: "CMClock.getAnchorTime(self:_:referenceClockTimeOut:)"
+- Name: CMClockMightDrift
+  SwiftName: "CMClock.mightDriftRelativeTo(self:otherClock:)"
+- Name: CMClockInvalidate
+  SwiftName: "CMClock.invalidate(self:)"
+- Name: CMTimebaseGetTypeID
+  SwiftName: "getter:CMTimebase.typeID()"
+- Name: CMTimebaseCreateWithMasterClock
+  SwiftName: "CMTimebase.create(allocator:masterClock:timebaseOut:)"
+- Name: CMTimebaseCreateWithMasterTimebase
+  SwiftName: "CMTimebase.create(allocator:masterTimebase:timebaseOut:)"
+- Name: CMTimebaseCopyMasterTimebase
+  SwiftName: "getter:CMTimebase.masterTimebase(self:)"
+- Name: CMTimebaseCopyMasterClock
+  SwiftName: "getter:CMTimebase.masterClock(self:)"
+- Name: CMTimebaseCopyMaster
+  SwiftName: "getter:CMTimebase.master(self:)"
+- Name: CMTimebaseCopyUltimateMasterClock
+  SwiftName: "getter:CMTimebase.ultimateMasterClock(self:)"
+- Name: CMTimebaseGetTime
+  SwiftName: "getter:CMTimebase.time(self:)"
+- Name: CMTimebaseGetTimeWithTimeScale
+  SwiftName: "CMTimebase.timeWithTimescale(self:_:method:)"
+- Name: CMTimebaseSetTime
+  SwiftName: "CMTimebase.setTime(self:_:)"
+- Name: CMTimebaseSetAnchorTime
+  SwiftName: "CMTimebase.setAnchorTime(self:_:immediateMasterTime:)"
+- Name: CMTimebaseGetRate
+  SwiftName: "getter:CMTimebase.rate(self:)"
+- Name: CMTimebaseGetTimeAndRate
+  SwiftName: "CMTimebase.getTimeAndRate(self:timeOut:rateOut:)"
+- Name: CMTimebaseSetRate
+  SwiftName: "CMTimebase.setRate(self:_:)"
+- Name: CMTimebaseSetRateAndAnchorTime
+  SwiftName: "CMTimebase.setRate(self:_:anchorTime:immediateMasterTime:)"
+- Name: CMTimebaseGetEffectiveRate
+  SwiftName: "getter:CMTimebase.effectiveRate(self:)"
+- Name: CMTimebaseAddTimer
+  SwiftName: "CMTimebase.addTimer(self:_:runloop:)"
+- Name: CMTimebaseRemoveTimer
+  SwiftName: "CMTimebase.removeTimer(self:_:)"
+- Name: CMTimebaseSetTimerNextFireTime
+  SwiftName: "CMTimebase.setTimerNextFireTime(self:_:fireTime:flags:)"
+- Name: CMTimebaseSetTimerToFireImmediately
+  SwiftName: "CMTimebase.setTimerToFireImmediately(self:_:)"
+- Name: CMTimebaseAddTimerDispatchSource
+  SwiftName: "CMTimebase.addTimer(self:_:)"
+- Name: CMTimebaseRemoveTimerDispatchSource
+  SwiftName: "CMTimebase.removeTimer(self:_:)"
+- Name: CMTimebaseSetTimerDispatchSourceNextFireTime
+  SwiftName: "CMTimebase.setTimerNextFireTime(self:_:fireTime:flags:)"
+- Name: CMTimebaseSetTimerDispatchSourceToFireImmediately
+  SwiftName: "CMTimebase.setTimerToFireImmediately(self:_:)"
+- Name: CMTimebaseNotificationBarrier
+  SwiftName: "CMTimebase.notificationBarrier(self:)"
+#pragma mark .. CMSimpleQueue
+- Name: CMSimpleQueueGetTypeID
+  SwiftName: "getter:CMSimpleQueue.typeID()"
+- Name: CMSimpleQueueCreate
+  SwiftName: "CMSimpleQueue.create(allocator:capacity:queueOut:)"
+- Name: CMSimpleQueueEnqueue
+  SwiftName: "CMSimpleQueue.enqueue(self:_:)"
+- Name: CMSimpleQueueDequeue
+  SwiftName: "CMSimpleQueue.dequeue(self:)"
+- Name: CMSimpleQueueGetHead
+  SwiftName: "getter:CMSimpleQueue.head(self:)"
+- Name: CMSimpleQueueReset
+  SwiftName: "CMSimpleQueue.reset(self:)"
+- Name: CMSimpleQueueGetCapacity
+  SwiftName: "getter:CMSimpleQueue.capacity(self:)"
+- Name: CMSimpleQueueGetCount
+  SwiftName: "getter:CMSimpleQueue.count(self:)"
+#pragma mark .. CMTime
+- Name: CMTimeMake
+  SwiftName: "CMTime.init(value:timescale:)"
+- Name: CMTimeMakeWithEpoch
+  SwiftName: "CMTime.init(value:timescale:epoch:)"
+- Name: CMTimeMakeWithSeconds
+  SwiftName: "CMTime.init(seconds:preferredTimescale:)"
+- Name: CMTimeGetSeconds
+  SwiftName: "CMTime.getSeconds(self:)"
+- Name: CMTimeConvertScale
+  SwiftName: "CMTime.convertScale(self:_:method:)"
+- Name: CMTimeAdd
+  SwiftName: "CMTime.add(self:_:)"
+- Name: CMTimeSubtract
+  SwiftName: "CMTime.subtract(self:_:)"
+- Name: CMTimeMultiply
+  SwiftName: "CMTime.multiply(self:by:)"
+- Name: CMTimeMultiplyByFloat64
+  SwiftName: "CMTime.multiply(self:by:)"
+- Name: CMTimeMultiplyByRatio
+  SwiftName: "CMTime.multiply(self:by:divisor:)"
+- Name: CMTimeCompare
+  SwiftName: "CMTime.compare(_:_:)"
+- Name: CMTimeMinimum
+  SwiftName: "CMTime.minimum(_:_:)"
+- Name: CMTimeMaximum
+  SwiftName: "CMTime.maximum(_:_:)"
+- Name: CMTimeAbsoluteValue
+  SwiftName: "getter:CMTime.absoluteValue(self:)"
+- Name: CMTimeCopyAsDictionary
+  SwiftName: "CMTime.dictionaryRepresentation(self:allocator:)"
+- Name: CMTimeMakeFromDictionary
+  SwiftName: "CMTime.init(dictionaryRepresentation:)"
+- Name: CMTimeCopyDescription
+  SwiftName: "CMTime.description(allocator:self:)"
+- Name: CMTimeShow
+  SwiftName: "CMTime.show(self:)"
+#pragma mark .. CMTimeRange
+- Name: CMTimeRangeMake
+  SwiftName: "CMTimeRange.init(start:duration:)"
+- Name: CMTimeRangeGetUnion
+  SwiftName: "CMTimeRange.union(self:_:)"
+- Name: CMTimeRangeGetIntersection
+  SwiftName: "CMTimeRange.intersection(self:_:)"
+- Name: CMTimeRangeContainsTime
+  SwiftName: "CMTimeRange.contains(self:_:)"
+- Name: CMTimeRangeContainsTimeRange
+  SwiftName: "CMTimeRange.contains(self:_:)"
+- Name: CMTimeRangeGetEnd
+  SwiftName: "getter:CMTimeRange.end(self:)"
+- Name: CMTimeMapTimeFromRangeToRange
+  SwiftName: "CMTime.map(self:fromRange:toRange:)"
+- Name: CMTimeClampToRange
+  SwiftName: "CMTime.clamp(self:toRange:)"
+- Name: CMTimeMapDurationFromRangeToRange
+  SwiftName: "CMTime.mapDuration(self:fromRange:toRange:)"
+- Name: CMTimeFoldIntoRange
+  SwiftName: "CMTime.fold(self:intoRange:)"
+- Name: CMTimeRangeFromTimeToTime
+  SwiftName: "CMTimeRange.init(start:end:)"
+- Name: CMTimeRangeCopyAsDictionary
+  SwiftName: "CMTimeRange.dictionaryRepresentation(self:allocator:)"
+- Name: CMTimeRangeMakeFromDictionary
+  SwiftName: "CMTimeRange.init(dictionaryRepresentation:)"
+- Name: CMTimeRangeCopyDescription
+  SwiftName: "CMTimeRange.description(allocator:self:)"
+- Name: CMTimeRangeShow
+  SwiftName: "CMTimeRange.show(self:)"
+- Name: CMTimeMappingMake
+  SwiftName: "CMTimeMapping.init(source:target:)"
+- Name: CMTimeMappingMakeEmpty
+  SwiftName: "CMTimeMapping.makeEmpty(target:)"
+- Name: CMTimeMappingCopyAsDictionary
+  SwiftName: "CMTimeMapping.dictionaryRepresentation(self:allocator:)"
+- Name: CMTimeMappingMakeFromDictionary
+  SwiftName: "CMTimeMapping.init(dictionaryRepresentation:)"
+- Name: CMTimeMappingCopyDescription
+  SwiftName: "CMTimeMapping.description(allocator:self:)"
+- Name: CMTimeMappingShow
+  SwiftName: "CMTimeMapping.show(self:)"
+#pragma mark -
+#pragma mark Globals
+Globals:
+#pragma mark .. CMFormatDescriptionBridge
+- Name: kCMImageDescriptionFlavor_QuickTimeMovie
+  SwiftName: "CMImageDescriptionFlavor.quickTimeMovie"
+- Name: kCMImageDescriptionFlavor_ISOFamily
+  SwiftName: "CMImageDescriptionFlavor.isoFamily"
+- Name: kCMImageDescriptionFlavor_3GPFamily
+  SwiftName: "CMImageDescriptionFlavor.mobile3GPFamily"
+- Name: kCMSoundDescriptionFlavor_QuickTimeMovie
+  SwiftName: "CMSoundDescriptionFlavor.quickTimeMovie"
+- Name: kCMSoundDescriptionFlavor_QuickTimeMovieV2
+  SwiftName: "CMSoundDescriptionFlavor.quickTimeMovieV2"
+- Name: kCMSoundDescriptionFlavor_ISOFamily
+  SwiftName: "CMSoundDescriptionFlavor.isoFamily"
+- Name: kCMSoundDescriptionFlavor_3GPFamily
+  SwiftName: "CMSoundDescriptionFlavor.mobile3GPFamily"
+#pragma mark .. CMMemoryPool
+- Name: kCMMemoryPoolOption_AgeOutPeriod
+  SwiftName: "CMMemoryPool.ageOutPeriodOption"
+#pragma mark .. CMSampleBuffer
+- Name: kCMTimingInfoInvalid
+  SwiftName: "CMSampleTimingInfo.invalid"
+#pragma mark .. CMSync
+- Name: kCMTimebaseNotification_EffectiveRateChanged
+  SwiftName: "CMTimebase.effectiveRateChangedNotification"
+- Name: kCMTimebaseNotification_TimeJumped
+  SwiftName: "CMTimebase.timeJumpedNotification"
+- Name: kCMTimebaseNotificationKey_EventTime
+  SwiftName: "CMTimebase.eventTimeNotificationKey"
+#pragma mark .. CMTime
+- Name: kCMTimeInvalid
+  SwiftName: "CMTime.invalid"
+- Name: kCMTimeIndefinite
+  SwiftName: "CMTime.indefinite"
+- Name: kCMTimePositiveInfinity
+  SwiftName: "CMTime.positiveInfinity"
+- Name: kCMTimeNegativeInfinity
+  SwiftName: "CMTime.negativeInfinity"
+- Name: kCMTimeZero
+  SwiftName: "CMTime.zero"
+- Name: kCMTimeValueKey
+  SwiftName: "CMTime.valueKey"
+- Name: kCMTimeScaleKey
+  SwiftName: "CMTime.scaleKey"
+- Name: kCMTimeEpochKey
+  SwiftName: "CMTime.epochKey"
+- Name: kCMTimeFlagsKey
+  SwiftName: "CMTime.flagsKey"
+#pragma mark .. CMTimeRange
+- Name: kCMTimeRangeZero
+  SwiftName: "CMTimeRange.zero"
+- Name: kCMTimeRangeInvalid
+  SwiftName: "CMTimeRange.invalid"
+- Name: kCMTimeMappingInvalid
+  SwiftName: "CMTimeMapping.invalid"
+- Name: kCMTimeRangeStartKey
+  SwiftName: "CMTimeRange.startKey"
+- Name: kCMTimeRangeDurationKey
+  SwiftName: "CMTimeRange.durationKey"
+- Name: kCMTimeMappingSourceKey
+  SwiftName: "CMTimeMapping.sourceKey"
+- Name: kCMTimeMappingTargetKey
+  SwiftName: "CMTimeMapping.targetKey"
+
+
+#pragma mark -
+#pragma mark SwiftVersions
+SwiftVersions:
+- Version: 4
+#pragma mark -
+#pragma mark Functions
+  Functions:
+#pragma mark .. CMAudioClock
+  - Name: CMAudioClockCreate
+    SwiftName: "CMAudioClockCreate(_:_:)"
+#pragma mark .. CMAudioDeviceClock (v4)
+  - Name: CMAudioDeviceClockCreate
+    SwiftName: "CMAudioDeviceClockCreate(_:_:_:)"
+  - Name: CMAudioDeviceClockCreateFromAudioDeviceID
+    SwiftName: "CMAudioDeviceClockCreateFromAudioDeviceID(_:_:_:)"
+  - Name: CMAudioDeviceClockSetAudioDeviceUID
+    SwiftName: "CMAudioDeviceClockSetAudioDeviceUID(_:_:)"
+  - Name: CMAudioDeviceClockSetAudioDeviceID
+    SwiftName: "CMAudioDeviceClockSetAudioDeviceID(_:_:)"
+  - Name: CMAudioDeviceClockGetAudioDevice
+    SwiftName: "CMAudioDeviceClockGetAudioDevice(_:_:_:_:)"
+#pragma mark .. CMBlockBuffer (v4)
+  - Name: CMBlockBufferCreateEmpty
+    SwiftName: "CMBlockBufferCreateEmpty(_:_:_:_:)"
+  - Name: CMBlockBufferCreateWithMemoryBlock
+    SwiftName: "CMBlockBufferCreateWithMemoryBlock(_:_:_:_:_:_:_:_:_:)"
+  - Name: CMBlockBufferCreateWithBufferReference
+    SwiftName: "CMBlockBufferCreateWithBufferReference(_:_:_:_:_:_:)"
+  - Name: CMBlockBufferCreateContiguous
+    SwiftName: "CMBlockBufferCreateContiguous(_:_:_:_:_:_:_:_:)"
+  - Name: CMBlockBufferGetTypeID
+    SwiftName: "CMBlockBufferGetTypeID()"
+  - Name: CMBlockBufferAppendMemoryBlock
+    SwiftName: "CMBlockBufferAppendMemoryBlock(_:_:_:_:_:_:_:_:)"
+  - Name: CMBlockBufferAppendBufferReference
+    SwiftName: "CMBlockBufferAppendBufferReference(_:_:_:_:_:)"
+  - Name: CMBlockBufferAssureBlockMemory
+    SwiftName: "CMBlockBufferAssureBlockMemory(_:)"
+  - Name: CMBlockBufferAccessDataBytes
+    SwiftName: "CMBlockBufferAccessDataBytes(_:_:_:_:_:)"
+  - Name: CMBlockBufferCopyDataBytes
+    SwiftName: "CMBlockBufferCopyDataBytes(_:_:_:_:)"
+  - Name: CMBlockBufferReplaceDataBytes
+    SwiftName: "CMBlockBufferReplaceDataBytes(_:_:_:_:)"
+  - Name: CMBlockBufferFillDataBytes
+    SwiftName: "CMBlockBufferFillDataBytes(_:_:_:_:)"
+  - Name: CMBlockBufferGetDataPointer
+    SwiftName: "CMBlockBufferGetDataPointer(_:_:_:_:_:)"
+  - Name: CMBlockBufferGetDataLength
+    SwiftName: "CMBlockBufferGetDataLength(_:)"
+  - Name: CMBlockBufferIsRangeContiguous
+    SwiftName: "CMBlockBufferIsRangeContiguous(_:_:_:)"
+  - Name: CMBlockBufferIsEmpty
+    SwiftName: "CMBlockBufferIsEmpty(_:)"
+#pragma mark .. CMBufferQueue (v4)
+  - Name: CMBufferQueueGetCallbacksForUnsortedSampleBuffers
+    SwiftName: "CMBufferQueueGetCallbacksForUnsortedSampleBuffers()"
+  - Name: CMBufferQueueGetCallbacksForSampleBuffersSortedByOutputPTS
+    SwiftName: "CMBufferQueueGetCallbacksForSampleBuffersSortedByOutputPTS()"
+  - Name: CMBufferQueueCreate
+    SwiftName: "CMBufferQueueCreate(_:_:_:_:)"
+  - Name: CMBufferQueueGetTypeID
+    SwiftName: "CMBufferQueueGetTypeID()"
+  - Name: CMBufferQueueEnqueue
+    SwiftName: "CMBufferQueueEnqueue(_:_:)"
+  - Name: CMBufferQueueDequeueAndRetain
+    SwiftName: "CMBufferQueueDequeueAndRetain(_:)"
+  - Name: CMBufferQueueDequeueIfDataReadyAndRetain
+    SwiftName: "CMBufferQueueDequeueIfDataReadyAndRetain(_:)"
+  - Name: CMBufferQueueGetHead
+    SwiftName: "CMBufferQueueGetHead(_:)"
+  - Name: CMBufferQueueIsEmpty
+    SwiftName: "CMBufferQueueIsEmpty(_:)"
+  - Name: CMBufferQueueMarkEndOfData
+    SwiftName: "CMBufferQueueMarkEndOfData(_:)"
+  - Name: CMBufferQueueContainsEndOfData
+    SwiftName: "CMBufferQueueContainsEndOfData(_:)"
+  - Name: CMBufferQueueIsAtEndOfData
+    SwiftName: "CMBufferQueueIsAtEndOfData(_:)"
+  - Name: CMBufferQueueReset
+    SwiftName: "CMBufferQueueReset(_:)"
+  - Name: CMBufferQueueResetWithCallback
+    SwiftName: "CMBufferQueueResetWithCallback(_:_:_:)"
+    Parameters:
+    - Position: 1
+      NoEscape: false
+  - Name: CMBufferQueueGetBufferCount
+    SwiftName: "CMBufferQueueGetBufferCount(_:)"
+  - Name: CMBufferQueueGetDuration
+    SwiftName: "CMBufferQueueGetDuration(_:)"
+  - Name: CMBufferQueueGetMinDecodeTimeStamp
+    SwiftName: "CMBufferQueueGetMinDecodeTimeStamp(_:)"
+  - Name: CMBufferQueueGetFirstDecodeTimeStamp
+    SwiftName: "CMBufferQueueGetFirstDecodeTimeStamp(_:)"
+  - Name: CMBufferQueueGetMinPresentationTimeStamp
+    SwiftName: "CMBufferQueueGetMinPresentationTimeStamp(_:)"
+  - Name: CMBufferQueueGetFirstPresentationTimeStamp
+    SwiftName: "CMBufferQueueGetFirstPresentationTimeStamp(_:)"
+  - Name: CMBufferQueueGetMaxPresentationTimeStamp
+    SwiftName: "CMBufferQueueGetMaxPresentationTimeStamp(_:)"
+  - Name: CMBufferQueueGetEndPresentationTimeStamp
+    SwiftName: "CMBufferQueueGetEndPresentationTimeStamp(_:)"
+  - Name: CMBufferQueueGetTotalSize
+    SwiftName: "CMBufferQueueGetTotalSize(_:)"
+  - Name: CMBufferQueueInstallTrigger
+    SwiftName: "CMBufferQueueInstallTrigger(_:_:_:_:_:_:)"
+  - Name: CMBufferQueueInstallTriggerWithIntegerThreshold
+    SwiftName: "CMBufferQueueInstallTriggerWithIntegerThreshold(_:_:_:_:_:_:)"
+  - Name: CMBufferQueueRemoveTrigger
+    SwiftName: "CMBufferQueueRemoveTrigger(_:_:)"
+  - Name: CMBufferQueueTestTrigger
+    SwiftName: "CMBufferQueueTestTrigger(_:_:)"
+  - Name: CMBufferQueueCallForEachBuffer
+    SwiftName: "CMBufferQueueCallForEachBuffer(_:_:_:)"
+    Parameters:
+    - Position: 1
+      NoEscape: false
+  - Name: CMBufferQueueSetValidationCallback
+    SwiftName: "CMBufferQueueSetValidationCallback(_:_:_:)"
+#pragma mark .. CMFormatDescription (v4)
+  - Name: CMFormatDescriptionCreate
+    SwiftName: "CMFormatDescriptionCreate(_:_:_:_:_:)"
+  - Name: CMFormatDescriptionGetTypeID
+    SwiftName: "CMFormatDescriptionGetTypeID()"
+  - Name: CMFormatDescriptionEqual
+    SwiftName: "CMFormatDescriptionEqual(_:_:)"
+  - Name: CMFormatDescriptionEqualIgnoringExtensionKeys
+    SwiftName: "CMFormatDescriptionEqualIgnoringExtensionKeys(_:_:_:_:)"
+  - Name: CMFormatDescriptionGetMediaType
+    SwiftName: "CMFormatDescriptionGetMediaType(_:)"
+  - Name: CMFormatDescriptionGetMediaSubType
+    SwiftName: "CMFormatDescriptionGetMediaSubType(_:)"
+  - Name: CMFormatDescriptionGetExtensions
+    SwiftName: "CMFormatDescriptionGetExtensions(_:)"
+  - Name: CMFormatDescriptionGetExtension
+    SwiftName: "CMFormatDescriptionGetExtension(_:_:)"
+  - Name: CMAudioFormatDescriptionCreate
+    SwiftName: "CMAudioFormatDescriptionCreate(_:_:_:_:_:_:_:_:)"
+  - Name: CMAudioFormatDescriptionGetStreamBasicDescription
+    SwiftName: "CMAudioFormatDescriptionGetStreamBasicDescription(_:)"
+  - Name: CMAudioFormatDescriptionGetMagicCookie
+    SwiftName: "CMAudioFormatDescriptionGetMagicCookie(_:_:)"
+  - Name: CMAudioFormatDescriptionGetChannelLayout
+    SwiftName: "CMAudioFormatDescriptionGetChannelLayout(_:_:)"
+  - Name: CMAudioFormatDescriptionGetFormatList
+    SwiftName: "CMAudioFormatDescriptionGetFormatList(_:_:)"
+  - Name: CMAudioFormatDescriptionGetRichestDecodableFormat
+    SwiftName: "CMAudioFormatDescriptionGetRichestDecodableFormat(_:)"
+  - Name: CMAudioFormatDescriptionGetMostCompatibleFormat
+    SwiftName: "CMAudioFormatDescriptionGetMostCompatibleFormat(_:)"
+  - Name: CMAudioFormatDescriptionCreateSummary
+    SwiftName: "CMAudioFormatDescriptionCreateSummary(_:_:_:_:)"
+  - Name: CMAudioFormatDescriptionEqual
+    SwiftName: "CMAudioFormatDescriptionEqual(_:_:_:_:)"
+  - Name: CMVideoFormatDescriptionCreate
+    SwiftName: "CMVideoFormatDescriptionCreate(_:_:_:_:_:_:)"
+  - Name: CMVideoFormatDescriptionCreateForImageBuffer
+    SwiftName: "CMVideoFormatDescriptionCreateForImageBuffer(_:_:_:)"
+  - Name: CMVideoFormatDescriptionCreateFromH264ParameterSets
+    SwiftName: "CMVideoFormatDescriptionCreateFromH264ParameterSets(_:_:_:_:_:_:)"
+  - Name: CMVideoFormatDescriptionCreateFromHEVCParameterSets
+    SwiftName: "CMVideoFormatDescriptionCreateFromHEVCParameterSets(_:_:_:_:_:_:_:)"
+  - Name: CMVideoFormatDescriptionGetH264ParameterSetAtIndex
+    SwiftName: "CMVideoFormatDescriptionGetH264ParameterSetAtIndex(_:_:_:_:_:_:)"
+  - Name: CMVideoFormatDescriptionGetHEVCParameterSetAtIndex
+    SwiftName: "CMVideoFormatDescriptionGetHEVCParameterSetAtIndex(_:_:_:_:_:_:)"
+  - Name: CMVideoFormatDescriptionGetDimensions
+    SwiftName: "CMVideoFormatDescriptionGetDimensions(_:)"
+  - Name: CMVideoFormatDescriptionGetPresentationDimensions
+    SwiftName: "CMVideoFormatDescriptionGetPresentationDimensions(_:_:_:)"
+  - Name: CMVideoFormatDescriptionGetCleanAperture
+    SwiftName: "CMVideoFormatDescriptionGetCleanAperture(_:_:)"
+  - Name: CMVideoFormatDescriptionGetExtensionKeysCommonWithImageBuffers
+    SwiftName: "CMVideoFormatDescriptionGetExtensionKeysCommonWithImageBuffers()"
+  - Name: CMVideoFormatDescriptionMatchesImageBuffer
+    SwiftName: "CMVideoFormatDescriptionMatchesImageBuffer(_:_:)"
+  - Name: CMMuxedFormatDescriptionCreate
+    SwiftName: "CMMuxedFormatDescriptionCreate(_:_:_:_:)"
+  - Name: CMTextFormatDescriptionGetDisplayFlags
+    SwiftName: "CMTextFormatDescriptionGetDisplayFlags(_:_:)"
+  - Name: CMTextFormatDescriptionGetJustification
+    SwiftName: "CMTextFormatDescriptionGetJustification(_:_:_:)"
+  - Name: CMTextFormatDescriptionGetDefaultTextBox
+    SwiftName: "CMTextFormatDescriptionGetDefaultTextBox(_:_:_:_:)"
+  - Name: CMTextFormatDescriptionGetDefaultStyle
+    SwiftName: "CMTextFormatDescriptionGetDefaultStyle(_:_:_:_:_:_:_:)"
+  - Name: CMTextFormatDescriptionGetFontName
+    SwiftName: "CMTextFormatDescriptionGetFontName(_:_:_:)"
+  - Name: CMTimeCodeFormatDescriptionCreate
+    SwiftName: "CMTimeCodeFormatDescriptionCreate(_:_:_:_:_:_:_:)"
+  - Name: CMTimeCodeFormatDescriptionGetFrameDuration
+    SwiftName: "CMTimeCodeFormatDescriptionGetFrameDuration(_:)"
+  - Name: CMTimeCodeFormatDescriptionGetFrameQuanta
+    SwiftName: "CMTimeCodeFormatDescriptionGetFrameQuanta(_:)"
+  - Name: CMTimeCodeFormatDescriptionGetTimeCodeFlags
+    SwiftName: "CMTimeCodeFormatDescriptionGetTimeCodeFlags(_:)"
+  - Name: CMMetadataFormatDescriptionCreateWithKeys
+    SwiftName: "CMMetadataFormatDescriptionCreateWithKeys(_:_:_:_:)"
+  - Name: CMMetadataFormatDescriptionCreateWithMetadataSpecifications
+    SwiftName: "CMMetadataFormatDescriptionCreateWithMetadataSpecifications(_:_:_:_:)"
+  - Name: CMMetadataFormatDescriptionCreateWithMetadataFormatDescriptionAndMetadataSpecifications
+    SwiftName: "CMMetadataFormatDescriptionCreateWithMetadataFormatDescriptionAndMetadataSpecifications(_:_:_:_:)"
+  - Name: CMMetadataFormatDescriptionCreateByMergingMetadataFormatDescriptions
+    SwiftName: "CMMetadataFormatDescriptionCreateByMergingMetadataFormatDescriptions(_:_:_:_:)"
+  - Name: CMMetadataFormatDescriptionGetKeyWithLocalID
+    SwiftName: "CMMetadataFormatDescriptionGetKeyWithLocalID(_:_:)"
+  - Name: CMMetadataFormatDescriptionGetIdentifiers
+    SwiftName: "CMMetadataFormatDescriptionGetIdentifiers(_:)"
+#pragma mark .. CMFormatDescriptionBridge (v4)
+  - Name: CMVideoFormatDescriptionCreateFromBigEndianImageDescriptionData
+    SwiftName: "CMVideoFormatDescriptionCreateFromBigEndianImageDescriptionData(_:_:_:_:_:_:)"
+  - Name: CMVideoFormatDescriptionCreateFromBigEndianImageDescriptionBlockBuffer
+    SwiftName: "CMVideoFormatDescriptionCreateFromBigEndianImageDescriptionBlockBuffer(_:_:_:_:_:)"
+  - Name: CMVideoFormatDescriptionCopyAsBigEndianImageDescriptionBlockBuffer
+    SwiftName: "CMVideoFormatDescriptionCopyAsBigEndianImageDescriptionBlockBuffer(_:_:_:_:_:)"
+  - Name: CMAudioFormatDescriptionCreateFromBigEndianSoundDescriptionData
+    SwiftName: "CMAudioFormatDescriptionCreateFromBigEndianSoundDescriptionData(_:_:_:_:_:)"
+  - Name: CMAudioFormatDescriptionCreateFromBigEndianSoundDescriptionBlockBuffer
+    SwiftName: "CMAudioFormatDescriptionCreateFromBigEndianSoundDescriptionBlockBuffer(_:_:_:_:)"
+  - Name: CMAudioFormatDescriptionCopyAsBigEndianSoundDescriptionBlockBuffer
+    SwiftName: "CMAudioFormatDescriptionCopyAsBigEndianSoundDescriptionBlockBuffer(_:_:_:_:)"
+  - Name: CMDoesBigEndianSoundDescriptionRequireLegacyCBRSampleTableLayout
+    SwiftName: "CMDoesBigEndianSoundDescriptionRequireLegacyCBRSampleTableLayout(_:_:)"
+  - Name: CMTextFormatDescriptionCreateFromBigEndianTextDescriptionData
+    SwiftName: "CMTextFormatDescriptionCreateFromBigEndianTextDescriptionData(_:_:_:_:_:_:)"
+  - Name: CMTextFormatDescriptionCreateFromBigEndianTextDescriptionBlockBuffer
+    SwiftName: "CMTextFormatDescriptionCreateFromBigEndianTextDescriptionBlockBuffer(_:_:_:_:_:)"
+  - Name: CMTextFormatDescriptionCopyAsBigEndianTextDescriptionBlockBuffer
+    SwiftName: "CMTextFormatDescriptionCopyAsBigEndianTextDescriptionBlockBuffer(_:_:_:_:)"
+  - Name: CMClosedCaptionFormatDescriptionCreateFromBigEndianClosedCaptionDescriptionData
+    SwiftName: "CMClosedCaptionFormatDescriptionCreateFromBigEndianClosedCaptionDescriptionData(_:_:_:_:_:)"
+  - Name: CMClosedCaptionFormatDescriptionCreateFromBigEndianClosedCaptionDescriptionBlockBuffer
+    SwiftName: "CMClosedCaptionFormatDescriptionCreateFromBigEndianClosedCaptionDescriptionBlockBuffer(_:_:_:_:)"
+  - Name: CMClosedCaptionFormatDescriptionCopyAsBigEndianClosedCaptionDescriptionBlockBuffer
+    SwiftName: "CMClosedCaptionFormatDescriptionCopyAsBigEndianClosedCaptionDescriptionBlockBuffer(_:_:_:_:)"
+  - Name: CMTimeCodeFormatDescriptionCreateFromBigEndianTimeCodeDescriptionData
+    SwiftName: "CMTimeCodeFormatDescriptionCreateFromBigEndianTimeCodeDescriptionData(_:_:_:_:_:)"
+  - Name: CMTimeCodeFormatDescriptionCreateFromBigEndianTimeCodeDescriptionBlockBuffer
+    SwiftName: "CMTimeCodeFormatDescriptionCreateFromBigEndianTimeCodeDescriptionBlockBuffer(_:_:_:_:)"
+  - Name: CMTimeCodeFormatDescriptionCopyAsBigEndianTimeCodeDescriptionBlockBuffer
+    SwiftName: "CMTimeCodeFormatDescriptionCopyAsBigEndianTimeCodeDescriptionBlockBuffer(_:_:_:_:)"
+  - Name: CMMetadataFormatDescriptionCreateFromBigEndianMetadataDescriptionData
+    SwiftName: "CMMetadataFormatDescriptionCreateFromBigEndianMetadataDescriptionData(_:_:_:_:_:)"
+  - Name: CMMetadataFormatDescriptionCreateFromBigEndianMetadataDescriptionBlockBuffer
+    SwiftName: "CMMetadataFormatDescriptionCreateFromBigEndianMetadataDescriptionBlockBuffer(_:_:_:_:)"
+  - Name: CMMetadataFormatDescriptionCopyAsBigEndianMetadataDescriptionBlockBuffer
+    SwiftName: "CMMetadataFormatDescriptionCopyAsBigEndianMetadataDescriptionBlockBuffer(_:_:_:_:)"
+#pragma mark .. CMMemoryPool (v4)
+  - Name: CMMemoryPoolGetTypeID
+    SwiftName: "CMMemoryPoolGetTypeID()"
+  - Name: CMMemoryPoolCreate
+    SwiftName: "CMMemoryPoolCreate(_:)"
+  - Name: CMMemoryPoolGetAllocator
+    SwiftName: "CMMemoryPoolGetAllocator(_:)"
+  - Name: CMMemoryPoolFlush
+    SwiftName: "CMMemoryPoolFlush(_:)"
+  - Name: CMMemoryPoolInvalidate
+    SwiftName: "CMMemoryPoolInvalidate(_:)"
+#pragma mark .. CMSampleBuffer (v4)
+  - Name: CMSampleBufferCreate
+    SwiftName: "CMSampleBufferCreate(_:_:_:_:_:_:_:_:_:_:_:_:)"
+  - Name: CMSampleBufferCreateReady
+    SwiftName: "CMSampleBufferCreateReady(_:_:_:_:_:_:_:_:_:)"
+  - Name: CMAudioSampleBufferCreateWithPacketDescriptions
+    SwiftName: "CMAudioSampleBufferCreateWithPacketDescriptions(_:_:_:_:_:_:_:_:_:_:)"
+  - Name: CMAudioSampleBufferCreateReadyWithPacketDescriptions
+    SwiftName: "CMAudioSampleBufferCreateReadyWithPacketDescriptions(_:_:_:_:_:_:_:)"
+    Parameters:
+      - Position: 1
+        Nullability: O
+  - Name: CMSampleBufferCreateForImageBuffer
+    SwiftName: "CMSampleBufferCreateForImageBuffer(_:_:_:_:_:_:_:_:)"
+  - Name: CMSampleBufferCreateReadyWithImageBuffer
+    SwiftName: "CMSampleBufferCreateReadyWithImageBuffer(_:_:_:_:_:)"
+  - Name: CMSampleBufferCreateCopy
+    SwiftName: "CMSampleBufferCreateCopy(_:_:_:)"
+  - Name: CMSampleBufferCreateCopyWithNewTiming
+    SwiftName: "CMSampleBufferCreateCopyWithNewTiming(_:_:_:_:_:)"
+  - Name: CMSampleBufferCopySampleBufferForRange
+    SwiftName: "CMSampleBufferCopySampleBufferForRange(_:_:_:_:)"
+  - Name: CMSampleBufferGetTypeID
+    SwiftName: "CMSampleBufferGetTypeID()"
+  - Name: CMSampleBufferSetDataBuffer
+    SwiftName: "CMSampleBufferSetDataBuffer(_:_:)"
+  - Name: CMSampleBufferGetDataBuffer
+    SwiftName: "CMSampleBufferGetDataBuffer(_:)"
+  - Name: CMSampleBufferGetImageBuffer
+    SwiftName: "CMSampleBufferGetImageBuffer(_:)"
+  - Name: CMSampleBufferSetDataBufferFromAudioBufferList
+    SwiftName: "CMSampleBufferSetDataBufferFromAudioBufferList(_:_:_:_:_:)"
+  - Name: CMSampleBufferGetAudioBufferListWithRetainedBlockBuffer
+    SwiftName: "CMSampleBufferGetAudioBufferListWithRetainedBlockBuffer(_:_:_:_:_:_:_:_:)"
+  - Name: CMSampleBufferGetAudioStreamPacketDescriptions
+    SwiftName: "CMSampleBufferGetAudioStreamPacketDescriptions(_:_:_:_:)"
+  - Name: CMSampleBufferGetAudioStreamPacketDescriptionsPtr
+    SwiftName: "CMSampleBufferGetAudioStreamPacketDescriptionsPtr(_:_:_:)"
+  - Name: CMSampleBufferCopyPCMDataIntoAudioBufferList
+    SwiftName: "CMSampleBufferCopyPCMDataIntoAudioBufferList(_:_:_:_:)"
+  - Name: CMSampleBufferSetDataReady
+    SwiftName: "CMSampleBufferSetDataReady(_:)"
+  - Name: CMSampleBufferDataIsReady
+    SwiftName: "CMSampleBufferDataIsReady(_:)"
+  - Name: CMSampleBufferSetDataFailed
+    SwiftName: "CMSampleBufferSetDataFailed(_:_:)"
+  - Name: CMSampleBufferHasDataFailed
+    SwiftName: "CMSampleBufferHasDataFailed(_:_:)"
+  - Name: CMSampleBufferMakeDataReady
+    SwiftName: "CMSampleBufferMakeDataReady(_:)"
+  - Name: CMSampleBufferTrackDataReadiness
+    SwiftName: "CMSampleBufferTrackDataReadiness(_:_:)"
+  - Name: CMSampleBufferInvalidate
+    SwiftName: "CMSampleBufferInvalidate(_:)"
+  - Name: CMSampleBufferSetInvalidateCallback
+    SwiftName: "CMSampleBufferSetInvalidateCallback(_:_:_:)"
+  - Name: CMSampleBufferSetInvalidateHandler
+    SwiftName: "CMSampleBufferSetInvalidateHandler(_:_:)"
+  - Name: CMSampleBufferIsValid
+    SwiftName: "CMSampleBufferIsValid(_:)"
+  - Name: CMSampleBufferGetNumSamples
+    SwiftName: "CMSampleBufferGetNumSamples(_:)"
+  - Name: CMSampleBufferGetDuration
+    SwiftName: "CMSampleBufferGetDuration(_:)"
+  - Name: CMSampleBufferGetPresentationTimeStamp
+    SwiftName: "CMSampleBufferGetPresentationTimeStamp(_:)"
+  - Name: CMSampleBufferGetDecodeTimeStamp
+    SwiftName: "CMSampleBufferGetDecodeTimeStamp(_:)"
+  - Name: CMSampleBufferGetOutputDuration
+    SwiftName: "CMSampleBufferGetOutputDuration(_:)"
+  - Name: CMSampleBufferGetOutputPresentationTimeStamp
+    SwiftName: "CMSampleBufferGetOutputPresentationTimeStamp(_:)"
+  - Name: CMSampleBufferSetOutputPresentationTimeStamp
+    SwiftName: "CMSampleBufferSetOutputPresentationTimeStamp(_:_:)"
+  - Name: CMSampleBufferGetOutputDecodeTimeStamp
+    SwiftName: "CMSampleBufferGetOutputDecodeTimeStamp(_:)"
+  - Name: CMSampleBufferGetSampleTimingInfoArray
+    SwiftName: "CMSampleBufferGetSampleTimingInfoArray(_:_:_:_:)"
+  - Name: CMSampleBufferGetOutputSampleTimingInfoArray
+    SwiftName: "CMSampleBufferGetOutputSampleTimingInfoArray(_:_:_:_:)"
+  - Name: CMSampleBufferGetSampleTimingInfo
+    SwiftName: "CMSampleBufferGetSampleTimingInfo(_:_:_:)"
+  - Name: CMSampleBufferGetSampleSizeArray
+    SwiftName: "CMSampleBufferGetSampleSizeArray(_:_:_:_:)"
+  - Name: CMSampleBufferGetSampleSize
+    SwiftName: "CMSampleBufferGetSampleSize(_:_:)"
+  - Name: CMSampleBufferGetTotalSampleSize
+    SwiftName: "CMSampleBufferGetTotalSampleSize(_:)"
+  - Name: CMSampleBufferGetFormatDescription
+    SwiftName: "CMSampleBufferGetFormatDescription(_:)"
+  - Name: CMSampleBufferGetSampleAttachmentsArray
+    SwiftName: "CMSampleBufferGetSampleAttachmentsArray(_:_:)"
+  - Name: CMSampleBufferCallForEachSample
+    SwiftName: "CMSampleBufferCallForEachSample(_:_:_:)"
+    Parameters:
+    - Position: 1
+      NoEscape: false
+  - Name: CMSampleBufferCallBlockForEachSample
+    SwiftName: "CMSampleBufferCallBlockForEachSample(_:_:)"
+    Parameters:
+    - Position: 1
+      NoEscape: false
+#pragma mark .. CMSimpleQueue (v4)
+  - Name: CMSimpleQueueGetTypeID
+    SwiftName: "CMSimpleQueueGetTypeID()"
+  - Name: CMSimpleQueueCreate
+    SwiftName: "CMSimpleQueueCreate(_:_:_:)"
+  - Name: CMSimpleQueueEnqueue
+    SwiftName: "CMSimpleQueueEnqueue(_:_:)"
+  - Name: CMSimpleQueueDequeue
+    SwiftName: "CMSimpleQueueDequeue(_:)"
+  - Name: CMSimpleQueueGetHead
+    SwiftName: "CMSimpleQueueGetHead(_:)"
+  - Name: CMSimpleQueueReset
+    SwiftName: "CMSimpleQueueReset(_:)"
+  - Name: CMSimpleQueueGetCapacity
+    SwiftName: "CMSimpleQueueGetCapacity(_:)"
+  - Name: CMSimpleQueueGetCount
+    SwiftName: "CMSimpleQueueGetCount(_:)"
+#pragma mark .. CMSync (v4)
+  - Name: CMClockGetTypeID
+    SwiftName: "CMClockGetTypeID()"
+  - Name: CMClockGetHostTimeClock
+    SwiftName: "CMClockGetHostTimeClock()"
+  - Name: CMClockConvertHostTimeToSystemUnits
+    SwiftName: "CMClockConvertHostTimeToSystemUnits(_:)"
+  - Name: CMClockMakeHostTimeFromSystemUnits
+    SwiftName: "CMClockMakeHostTimeFromSystemUnits(_:)"
+  - Name: CMClockGetTime
+    SwiftName: "CMClockGetTime(_:)"
+  - Name: CMClockGetAnchorTime
+    SwiftName: "CMClockGetAnchorTime(_:_:_:)"
+  - Name: CMClockMightDrift
+    SwiftName: "CMClockMightDrift(_:_:)"
+  - Name: CMClockInvalidate
+    SwiftName: "CMClockInvalidate(_:)"
+  - Name: CMTimebaseGetTypeID
+    SwiftName: "CMTimebaseGetTypeID()"
+  - Name: CMTimebaseCreateWithMasterClock
+    SwiftName: "CMTimebaseCreateWithMasterClock(_:_:_:)"
+  - Name: CMTimebaseCreateWithMasterTimebase
+    SwiftName: "CMTimebaseCreateWithMasterTimebase(_:_:_:)"
+  - Name: CMTimebaseCopyMasterTimebase
+    SwiftName: "CMTimebaseCopyMasterTimebase(_:)"
+  - Name: CMTimebaseCopyMasterClock
+    SwiftName: "CMTimebaseCopyMasterClock(_:)"
+  - Name: CMTimebaseCopyMaster
+    SwiftName: "CMTimebaseCopyMaster(_:)"
+    NullabilityOfRet: O
+  - Name: CMTimebaseCopyUltimateMasterClock
+    SwiftName: "CMTimebaseCopyUltimateMasterClock(_:)"
+    NullabilityOfRet: O
+  - Name: CMTimebaseGetTime
+    SwiftName: "CMTimebaseGetTime(_:)"
+  - Name: CMTimebaseGetTimeWithTimeScale
+    SwiftName: "CMTimebaseGetTimeWithTimeScale(_:_:_:)"
+  - Name: CMTimebaseSetTime
+    SwiftName: "CMTimebaseSetTime(_:_:)"
+  - Name: CMTimebaseSetAnchorTime
+    SwiftName: "CMTimebaseSetAnchorTime(_:_:_:)"
+  - Name: CMTimebaseGetRate
+    SwiftName: "CMTimebaseGetRate(_:)"
+  - Name: CMTimebaseGetTimeAndRate
+    SwiftName: "CMTimebaseGetTimeAndRate(_:_:_:)"
+  - Name: CMTimebaseSetRate
+    SwiftName: "CMTimebaseSetRate(_:_:)"
+  - Name: CMTimebaseSetRateAndAnchorTime
+    SwiftName: "CMTimebaseSetRateAndAnchorTime(_:_:_:_:)"
+  - Name: CMTimebaseGetEffectiveRate
+    SwiftName: "CMTimebaseGetEffectiveRate(_:)"
+  - Name: CMTimebaseAddTimer
+    SwiftName: "CMTimebaseAddTimer(_:_:_:)"
+  - Name: CMTimebaseRemoveTimer
+    SwiftName: "CMTimebaseRemoveTimer(_:_:)"
+  - Name: CMTimebaseSetTimerNextFireTime
+    SwiftName: "CMTimebaseSetTimerNextFireTime(_:_:_:_:)"
+  - Name: CMTimebaseSetTimerToFireImmediately
+    SwiftName: "CMTimebaseSetTimerToFireImmediately(_:_:)"
+  - Name: CMTimebaseAddTimerDispatchSource
+    SwiftName: "CMTimebaseAddTimerDispatchSource(_:_:)"
+  - Name: CMTimebaseRemoveTimerDispatchSource
+    SwiftName: "CMTimebaseRemoveTimerDispatchSource(_:_:)"
+  - Name: CMTimebaseSetTimerDispatchSourceNextFireTime
+    SwiftName: "CMTimebaseSetTimerDispatchSourceNextFireTime(_:_:_:_:)"
+  - Name: CMTimebaseSetTimerDispatchSourceToFireImmediately
+    SwiftName: "CMTimebaseSetTimerDispatchSourceToFireImmediately(_:_:)"
+  - Name: CMTimebaseNotificationBarrier
+    SwiftName: "CMTimebaseNotificationBarrier(_:)"
+#pragma mark .. CMTime (v4)
+  - Name: CMTimeMake
+    SwiftName: "CMTimeMake(_:_:)"
+  - Name: CMTimeMakeWithEpoch
+    SwiftName: "CMTimeMakeWithEpoch(_:_:_:)"
+  - Name: CMTimeMakeWithSeconds
+    SwiftName: "CMTimeMakeWithSeconds(_:_:)"
+  - Name: CMTimeGetSeconds
+    SwiftName: "CMTimeGetSeconds(_:)"
+  - Name: CMTimeConvertScale
+    SwiftName: "CMTimeConvertScale(_:_:_:)"
+  - Name: CMTimeAdd
+    SwiftName: "CMTimeAdd(_:_:)"
+  - Name: CMTimeSubtract
+    SwiftName: "CMTimeSubtract(_:_:)"
+  - Name: CMTimeMultiply
+    SwiftName: "CMTimeMultiply(_:_:)"
+  - Name: CMTimeMultiplyByFloat64
+    SwiftName: "CMTimeMultiplyByFloat64(_:_:)"
+  - Name: CMTimeMultiplyByRatio
+    SwiftName: "CMTimeMultiplyByRatio(_:_:_:)"
+  - Name: CMTimeCompare
+    SwiftName: "CMTimeCompare(_:_:)"
+  - Name: CMTimeMinimum
+    SwiftName: "CMTimeMinimum(_:_:)"
+  - Name: CMTimeMaximum
+    SwiftName: "CMTimeMaximum(_:_:)"
+  - Name: CMTimeAbsoluteValue
+    SwiftName: "CMTimeAbsoluteValue(_:)"
+  - Name: CMTimeCopyAsDictionary
+    SwiftName: "CMTimeCopyAsDictionary(_:_:)"
+  - Name: CMTimeMakeFromDictionary
+    SwiftName: "CMTimeMakeFromDictionary(_:)"
+  - Name: CMTimeCopyDescription
+    SwiftName: "CMTimeCopyDescription(_:_:)"
+  - Name: CMTimeShow
+    SwiftName: "CMTimeShow(_:)"
+#pragma mark .. CMTimeRange (v4)
+  - Name: CMTimeRangeMake
+    SwiftName: "CMTimeRangeMake(_:_:)"
+  - Name: CMTimeRangeGetUnion
+    SwiftName: "CMTimeRangeGetUnion(_:_:)"
+  - Name: CMTimeRangeGetIntersection
+    SwiftName: "CMTimeRangeGetIntersection(_:_:)"
+  - Name: CMTimeRangeContainsTime
+    SwiftName: "CMTimeRangeContainsTime(_:_:)"
+  - Name: CMTimeRangeContainsTimeRange
+    SwiftName: "CMTimeRangeContainsTimeRange(_:_:)"
+  - Name: CMTimeRangeGetEnd
+    SwiftName: "CMTimeRangeGetEnd(_:)"
+  - Name: CMTimeMapTimeFromRangeToRange
+    SwiftName: "CMTimeMapTimeFromRangeToRange(_:_:_:)"
+  - Name: CMTimeClampToRange
+    SwiftName: "CMTimeClampToRange(_:_:)"
+  - Name: CMTimeMapDurationFromRangeToRange
+    SwiftName: "CMTimeMapDurationFromRangeToRange(_:_:_:)"
+  - Name: CMTimeFoldIntoRange
+    SwiftName: "CMTimeFoldIntoRange(_:_:)"
+  - Name: CMTimeRangeFromTimeToTime
+    SwiftName: "CMTimeRangeFromTimeToTime(_:_:)"
+  - Name: CMTimeRangeCopyAsDictionary
+    SwiftName: "CMTimeRangeCopyAsDictionary(_:_:)"
+  - Name: CMTimeRangeMakeFromDictionary
+    SwiftName: "CMTimeRangeMakeFromDictionary(_:)"
+  - Name: CMTimeRangeCopyDescription
+    SwiftName: "CMTimeRangeCopyDescription(_:_:)"
+  - Name: CMTimeRangeShow
+    SwiftName: "CMTimeRangeShow(_:)"
+  - Name: CMTimeMappingMake
+    SwiftName: "CMTimeMappingMake(_:_:)"
+  - Name: CMTimeMappingMakeEmpty
+    SwiftName: "CMTimeMappingMakeEmpty(_:)"
+  - Name: CMTimeMappingCopyAsDictionary
+    SwiftName: "CMTimeMappingCopyAsDictionary(_:_:)"
+  - Name: CMTimeMappingMakeFromDictionary
+    SwiftName: "CMTimeMappingMakeFromDictionary(_:)"
+  - Name: CMTimeMappingCopyDescription
+    SwiftName: "CMTimeMappingCopyDescription(_:_:)"
+  - Name: CMTimeMappingShow
+    SwiftName: "CMTimeMappingShow(_:)"
+#pragma mark -
+#pragma mark Globals
+  Globals:
+#pragma mark .. CMFormatDescriptionBridge (v4)
+  - Name: kCMImageDescriptionFlavor_QuickTimeMovie
+    SwiftName: kCMImageDescriptionFlavor_QuickTimeMovie
+  - Name: kCMImageDescriptionFlavor_ISOFamily
+    SwiftName: kCMImageDescriptionFlavor_ISOFamily
+  - Name: kCMImageDescriptionFlavor_3GPFamily
+    SwiftName: kCMImageDescriptionFlavor_3GPFamily
+  - Name: kCMSoundDescriptionFlavor_QuickTimeMovie
+    SwiftName: kCMSoundDescriptionFlavor_QuickTimeMovie
+  - Name: kCMSoundDescriptionFlavor_QuickTimeMovieV2
+    SwiftName: kCMSoundDescriptionFlavor_QuickTimeMovieV2
+  - Name: kCMSoundDescriptionFlavor_ISOFamily
+    SwiftName: kCMSoundDescriptionFlavor_ISOFamily
+  - Name: kCMSoundDescriptionFlavor_3GPFamily
+    SwiftName: kCMSoundDescriptionFlavor_3GPFamily
+#pragma mark .. CMMemoryPool (v4)
+  - Name: kCMMemoryPoolOption_AgeOutPeriod
+    SwiftName: kCMMemoryPoolOption_AgeOutPeriod
+#pragma mark .. CMSampleBuffer (v4)
+  - Name: kCMTimingInfoInvalid
+    SwiftName: "kCMTimingInfoInvalid"
+#pragma mark .. CMSync (v4)
+  - Name: kCMTimebaseNotification_EffectiveRateChanged
+    SwiftName: "kCMTimebaseNotification_EffectiveRateChanged"
+  - Name: kCMTimebaseNotification_TimeJumped
+    SwiftName: "kCMTimebaseNotification_TimeJumped"
+  - Name: kCMTimebaseNotificationKey_EventTime
+    SwiftName: "kCMTimebaseNotificationKey_EventTime"
+#pragma mark .. CMTime (v4)
+  - Name: kCMTimeInvalid
+    SwiftName: "kCMTimeInvalid"
+  - Name: kCMTimeIndefinite
+    SwiftName: "kCMTimeIndefinite"
+  - Name: kCMTimePositiveInfinity
+    SwiftName: "kCMTimePositiveInfinity"
+  - Name: kCMTimeNegativeInfinity
+    SwiftName: "kCMTimeNegativeInfinity"
+  - Name: kCMTimeZero
+    SwiftName: "kCMTimeZero"
+  - Name: kCMTimeValueKey
+    SwiftName: "kCMTimeValueKey"
+  - Name: kCMTimeScaleKey
+    SwiftName: "kCMTimeScaleKey"
+  - Name: kCMTimeEpochKey
+    SwiftName: "kCMTimeEpochKey"
+  - Name: kCMTimeFlagsKey
+    SwiftName: "kCMTimeFlagsKey"
+#pragma mark .. CMTimeRange (v4)
+  - Name: kCMTimeRangeZero
+    SwiftName: "kCMTimeRangeZero"
+  - Name: kCMTimeRangeInvalid
+    SwiftName: "kCMTimeRangeInvalid"
+  - Name: kCMTimeMappingInvalid
+    SwiftName: "kCMTimeMappingInvalid"
+  - Name: kCMTimeRangeStartKey
+    SwiftName: "kCMTimeRangeStartKey"
+  - Name: kCMTimeRangeDurationKey
+    SwiftName: "kCMTimeRangeDurationKey"
+  - Name: kCMTimeMappingSourceKey
+    SwiftName: "kCMTimeMappingSourceKey"
+  - Name: kCMTimeMappingTargetKey
+    SwiftName: "kCMTimeMappingTargetKey"
+#pragma mark -
+#pragma mark Typedefs
+  Typedefs:
+#pragma mark .. CMFormatDescriptionBridge (v4)
+  - Name: CMImageDescriptionFlavor
+    SwiftWrapper: none
+  - Name: CMSoundDescriptionFlavor
+    SwiftWrapper: none
+  - Name: CMTextDescriptionFlavor
+    SwiftWrapper: none
+  - Name: CMClosedCaptionDescriptionFlavor
+    SwiftWrapper: none
+  - Name: CMMetadataDescriptionFlavor
+    SwiftWrapper: none
+  - Name: CMTimeCodeDescriptionFlavor
+    SwiftWrapper: none
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CoreMedia.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CoreMedia.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CoreMedia.h	2018-03-03 20:52:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CoreMedia.h	2018-05-23 20:22:04.000000000 -0700
@@ -23,8 +23,9 @@
 #include <CoreMedia/CMSync.h>
 #include <CoreMedia/CMTextMarkup.h>
 #include <CoreMedia/CMMetadata.h>
-#if TARGET_OS_IPHONE
+#if ! TARGET_OS_WINDOWS
 #include <CoreMedia/CMAudioClock.h>
-#else
+#endif
+#if ! TARGET_OS_IPHONE
 #include <CoreMedia/CMAudioDeviceClock.h>
 #endif

```