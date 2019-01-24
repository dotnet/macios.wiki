#CoreMedia.framework

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h	2018-10-16 01:39:09.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h	2019-01-16 04:17:58.000000000 -0500
@@ -14,6 +14,26 @@
 #include <Availability.h>
 #include <AvailabilityMacros.h>
 
+// Pre-10.14.4, weak import
+#ifndef __AVAILABILITY_INTERNAL__MAC_10_14_4
+#define __AVAILABILITY_INTERNAL__MAC_10_14_4 __AVAILABILITY_INTERNAL_WEAK_IMPORT
+#endif
+
+// Pre- iOS 12.2 weak import
+#ifndef __AVAILABILITY_INTERNAL__IPHONE_12_2
+#define __AVAILABILITY_INTERNAL__IPHONE_12_2 __AVAILABILITY_INTERNAL_WEAK_IMPORT
+#endif
+
+
+// Pre-10.14, weak import
+#ifndef __AVAILABILITY_INTERNAL__MAC_10_14
+#define __AVAILABILITY_INTERNAL__MAC_10_14 __AVAILABILITY_INTERNAL_WEAK_IMPORT
+#endif
+
+// Pre- iOS 12.0 weak import
+#ifndef __AVAILABILITY_INTERNAL__IPHONE_12_0
+#define __AVAILABILITY_INTERNAL__IPHONE_12_0 __AVAILABILITY_INTERNAL_WEAK_IMPORT
+#endif
 
 // Pre-10.13, weak import
 #ifndef __AVAILABILITY_INTERNAL__MAC_10_13
@@ -120,7 +140,7 @@
 #include <stddef.h>						// size_t
 
 #include <CoreFoundation/CFBase.h>		// OSStatus, Boolean, Float32, Float64, CF_NOESCAPE
-#if ! TARGET_OS_WINDOWS
+#if ! 0
 #include <CoreFoundation/CFAvailability.h>	// CF_EXTENSIBLE_STRING_ENUM
 #endif
 
@@ -146,21 +166,14 @@
 	#define CM_EXPORT extern
 	#define VT_EXPORT extern
 	#define MT_EXPORT extern
-#elif TARGET_OS_WIN32
-	#define CM_EXPORT __declspec( dllimport ) extern
-	#define VT_EXPORT __declspec( dllimport ) extern
-	#define MT_EXPORT __declspec( dllimport ) extern
 #else
 	#error "specify your platform"
 #endif
 
-#if TARGET_OS_WINDOWS && TARGET_CPU_X86_64
-typedef int64_t CMItemCount;
-typedef int64_t CMItemIndex;
-#else
+
 typedef signed long	CMItemCount;
 typedef signed long	CMItemIndex;
-#endif
+
 
 #ifndef COREMEDIA_USE_ALIGNED_CMBASECLASS_VERSION
 #define COREMEDIA_USE_ALIGNED_CMBASECLASS_VERSION COREMEDIA_TRUE
@@ -169,7 +182,7 @@
 #if ! COREMEDIA_USE_ALIGNED_CMBASECLASS_VERSION
 	typedef uint32_t CMBaseClassVersion, CMStructVersion;
 #else
-#if (TARGET_OS_OSX || 0 || TARGET_OS_WINDOWS) && TARGET_CPU_X86_64
+#if (TARGET_OS_OSX || 0 || 0) && TARGET_CPU_X86_64
 	typedef uint32_t CMBaseClassVersion, CMStructVersion;
 #else
 	typedef uintptr_t CMBaseClassVersion, CMStructVersion;
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBufferQueue.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBufferQueue.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBufferQueue.h	2018-10-19 17:05:51.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBufferQueue.h	2019-01-22 12:27:02.000000000 -0500
@@ -151,6 +151,17 @@
 	CMBufferRef CM_NONNULL buf,		/*! @param buf Buffer being interrogated. */
 	void * CM_NULLABLE refcon);		/*! @param refcon Client refcon. Can be NULL. */
 
+#if __BLOCKS__
+/*!
+	@typedef	CMBufferGetTimeHandler
+	@abstract	Client block that returns a CMTime from a CMBufferRef
+	@discussion	There are three blocks of this type that can be provided to CMBufferQueueCreate: getDuration (required),
+				getDecodeTimeStamp (optional), and getPresentationTimeStamp (optional).
+*/
+typedef CMTime (^CMBufferGetTimeHandler)(
+	CMBufferRef CM_NONNULL buf);	/*! @param buf Buffer being interrogated. */
+#endif // __BLOCKS__
+
 /*!
 	@typedef	CMBufferGetBooleanCallback
 	@abstract	Client callback that returns a Boolean from a CMBufferRef
@@ -160,6 +171,16 @@
 	CMBufferRef CM_NONNULL buf,		/*! @param buf Buffer being interrogated. */
 	void * CM_NULLABLE refcon);		/*! @param refcon Client refcon. Can be NULL. */
 
+#if __BLOCKS__
+/*!
+	@typedef	CMBufferGetBooleanHandler
+	@abstract	Client block that returns a Boolean from a CMBufferRef
+	@discussion	There is one callback of this type that can be provided to CMBufferQueueCreate: isDataReady (optional).
+*/
+typedef Boolean (^CMBufferGetBooleanHandler)(
+	CMBufferRef CM_NONNULL buf);	/*! @param buf Buffer being interrogated. */
+#endif // __BLOCKS__
+
 /*!
 	@typedef	CMBufferCompareCallback
 	@abstract	Client callback that compares one CMBufferRef with another.
@@ -170,6 +191,16 @@
 	CMBufferRef CM_NONNULL buf2,	/*! @param buf Other buffer being compared. */
 	void * CM_NULLABLE refcon);		/*! @param refcon Client refcon. Can be NULL. */
 
+#if __BLOCKS__
+/*!
+	@typedef	CMBufferCompareHandler
+	@abstract	Client block that compares one CMBufferRef with another.
+*/
+typedef CFComparisonResult (^CMBufferCompareHandler)(
+	CMBufferRef CM_NONNULL buf1,	/*! @param buf Buffer being compared. */
+	CMBufferRef CM_NONNULL buf2);	/*! @param buf Other buffer being compared. */
+#endif // __BLOCKS__
+
 /*!
 	 @typedef	CMBufferGetSizeCallback
 	 @abstract	Client callback that returns a size_t from a CMBufferRef
@@ -178,6 +209,16 @@
 typedef size_t (*CMBufferGetSizeCallback)(
 	CMBufferRef CM_NONNULL buf,		/*! @param buf Buffer being interrogated. */
 	void * CM_NULLABLE refcon);		/*! @param refcon Client refcon. Can be NULL. */
+
+#if __BLOCKS__
+/*!
+	 @typedef	CMBufferGetSizeHandler
+	 @abstract	Client block that returns a size_t from a CMBufferRef
+	 @discussion	There is one block of this type that can be provided to CMBufferQueueCreate: getTotalSize.
+ */
+typedef size_t (^CMBufferGetSizeHandler)(
+	CMBufferRef CM_NONNULL buf);	/*! @param buf Buffer being interrogated. */
+#endif // __BLOCKS__
 	
 /*!
 	@typedef	CMBufferCallbacks
@@ -227,6 +268,48 @@
 																	update the total size of the queue. Can be NULL.  Ignored if version < 1. */
 } CMBufferCallbacks;
 
+#if __BLOCKS__
+#pragma pack(push)
+#pragma pack()
+typedef struct {
+	uintptr_t version;											/*! @field version
+																	Must be 1. */
+	CMBufferGetTimeHandler CM_NULLABLE getDecodeTimeStamp;		/*! @field getDecodeTimeStamp
+																	This block is called from CMBufferQueueGetFirstDecodeTimeStamp (once),
+																	and from CMBufferQueueGetMinDecodeTimeStamp (multiple times).  It should
+																	return the decode timestamp of the buffer.  If there are multiple samples
+																	in the buffer, this block should return the minimum decode timestamp
+																	in the buffer. Can be NULL (CMBufferQueueGetFirstDecodeTimeStamp and
+																	CMBufferQueueGetMinDecodeTimeStamp will return kCMTimeInvalid). */
+	CMBufferGetTimeHandler CM_NULLABLE getPresentationTimeStamp;/*! @field getPresentationTimeStamp
+																	This block is called from CMBufferQueueGetFirstPresentationTimeStamp
+																	(once) and from CMBufferQueueGetMinPresentationTimeStamp (multiple times).
+																	It should return the presentation timestamp of the buffer.  If there are
+																	multiple samples in the buffer, this block should return the minimum
+																	presentation timestamp in the buffer. Can be NULL
+																	(CMBufferQueueGetFirstPresentationTimeStamp and
+																	CMBufferQueueGetMinPresentationTimeStamp will return kCMTimeInvalid). */
+	CMBufferGetTimeHandler CM_NONNULL getDuration;				/*! @field getDuration
+																	This block is called (once) during enqueue and dequeue operations to
+																	update the total duration of the queue.  Must not be NULL. */
+	CMBufferGetBooleanHandler CM_NULLABLE isDataReady;			/*! @field isDataReady
+																	This block is called from CMBufferQueueDequeueIfDataReadyAndRetain, to
+																	ask if the buffer that is about to be dequeued is ready.  Can be NULL
+																	(data will be assumed to be ready). */
+	CMBufferCompareHandler CM_NULLABLE compare;					/*! @field compare
+																	This block is called (multiple times) from CMBufferQueueEnqueue, to
+																	perform an insertion sort. Can be NULL (queue will be FIFO). */
+	CFStringRef CM_NULLABLE dataBecameReadyNotification;		/*! @field dataBecameReadyNotification
+																	If triggers of type kCMBufferQueueTrigger_WhenDataBecomesReady are installed,
+																	the queue will listen for this notification on the head buffer. 
+																	Can be NULL (then the queue won't listen for it). */
+	CMBufferGetSizeHandler CM_NULLABLE getSize;					/*! @field getSize
+																	This block is called (once) during enqueue and dequeue operation to
+																	update the total size of the queue. Can be NULL. */
+} CMBufferHandlers;
+#pragma pack(pop)
+#endif // __BLOCKS__
+
 /*!
 	@function	CMBufferQueueGetCallbacksForUnsortedSampleBuffers
 	@abstract	Returns a pointer to a callback struct for unsorted CMSampleBuffers, provided as a convenience.
@@ -262,6 +345,28 @@
 	CM_RETURNS_RETAINED_PARAMETER CMBufferQueueRef CM_NULLABLE * CM_NONNULL queueOut)	/*! @param queueOut
 												Returned newly created CMBufferQueue. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+
+#if __BLOCKS__
+/*!
+	@function	CMBufferQueueCreateWithHandlers
+	@abstract	Creates a CMBufferQueue object.
+	@discussion	On return, the caller owns the returned CMBufferQueue, and must release it when done with it.
+*/
+CM_EXPORT OSStatus CMBufferQueueCreateWithHandlers(
+	CFAllocatorRef CM_NULLABLE allocator,	/*! @param allocator
+												The allocator to use for allocating the CMBufferQueue object.
+												Pass kCFAllocatorDefault to use the default allocator. */
+	CMItemCount	capacity,					/*! @param capacity
+												Maximum number of buffers in the queue.  Pass 0 to create
+												a queue that will grow as needed. */
+	const CMBufferHandlers * CM_NONNULL handlers,	/*! @param handlers
+												Blocks the queue should use to interrogate the buffer objects.
+												This struct is copied internally, so the client can pass a pointer
+												to a temporary struct on the stack. */
+	CM_RETURNS_RETAINED_PARAMETER CMBufferQueueRef CM_NULLABLE * CM_NONNULL queueOut)	/*! @param queueOut
+												Returned newly created CMBufferQueue. */
+							__OSX_AVAILABLE_STARTING(__MAC_10_14_4,__IPHONE_12_2);
+#endif // __BLOCKS__
 	
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -501,9 +606,9 @@
 
 	
 /*!
-	 @function	CMBufferQueueGetTotalSize
-	 @abstract	Gets the total size of all sample buffers of a CMBufferQueue.
- @discussion	The total size of the CMBufferQueue is the sum of all the individual
+	@function	CMBufferQueueGetTotalSize
+	@abstract	Gets the total size of all sample buffers of a CMBufferQueue.
+	@discussion	The total size of the CMBufferQueue is the sum of all the individual
 				buffer sizes, as reported by the getTotalSize callback (provided to
 				CMBufferQueueCreate).  If there are no buffers in the queue,
 				0 will be returned.
@@ -546,7 +651,10 @@
 typedef void (*CMBufferQueueTriggerCallback)(
 	void * CM_NULLABLE triggerRefcon,						/*! @param triggerRefcon Refcon for trigger callback.  */
 	CMBufferQueueTriggerToken CM_NONNULL triggerToken );	/*! @param triggerToken Trigger whose condition became true. */
-
+#if __BLOCKS__
+typedef void (^CMBufferQueueTriggerHandler)(
+	CMBufferQueueTriggerToken CM_NONNULL triggerToken );	/*! @param triggerToken Trigger whose condition became true. */
+#endif // __BLOCKS__
 /*!
 	@enum		CMBufferQueueTriggerCondition
 	@abstract	A condition to be associated with a CMBufferQueueTrigger.
@@ -651,6 +759,50 @@
 																				is NULL, since then the trigger would be meaningless. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
+#if __BLOCKS__
+CM_EXPORT OSStatus CMBufferQueueInstallTriggerHandler(
+	CMBufferQueueRef CM_NONNULL queue,					/*! @param queue
+															CMBufferQueue on which the trigger is being set. */
+	CMBufferQueueTriggerCondition condition,			/*! @param condition
+															The condition to be tested when evaluating the trigger. */
+	CMTime time,										/*! @param time
+															The time value to compare against when evaluating the trigger.
+															Must be numeric (ie. not invalid, indefinite, or infinite),
+															except for certain trigger conditions which ignore it
+															(eg, kCMBufferQueueTrigger_WhenMinPresentationTimeStampChanges). */
+	CMBufferQueueTriggerToken CM_NULLABLE * CM_NULLABLE triggerTokenOut,	/*! @param triggerTokenOut
+															Address where created trigger token will be written.
+															Can be NULL, if client has no need to explicitly test
+															or remove the trigger. Cannot be NULL if handler
+															is NULL, since then the trigger would be meaningless. */
+	CMBufferQueueTriggerHandler CM_NULLABLE handler )	/*! @param handler
+															Handler to be called when the trigger condition becomes true.
+															Can be NULL, if client intends only to explicitly test the
+															condition.  Cannot be NULL if triggerTokenOut is NULL,
+															since then the trigger would be meaningless. */
+							__OSX_AVAILABLE_STARTING(__MAC_10_14_4,__IPHONE_12_2);
+
+CM_EXPORT OSStatus CMBufferQueueInstallTriggerHandlerWithIntegerThreshold(
+	CMBufferQueueRef CM_NONNULL queue,										/*! @param queue
+																				CMBufferQueue on which the trigger is being set. */
+	CMBufferQueueTriggerCondition condition,								/*! @param triggerCondition
+																				The condition to be tested when evaluating the trigger.
+																				Must be a valid condition for an integer threshold. */
+	CMItemCount threshold,													/*! @param threshold
+																				The integer value to compare against when evaluating the trigger. */
+	CMBufferQueueTriggerToken CM_NULLABLE * CM_NULLABLE triggerTokenOut,	/*! @param triggerTokenOut
+																				Address where created trigger token will be written.
+																				Can be NULL, if client has no need to explicitly test
+																				or remove the trigger. Cannot be NULL if handler
+																				is NULL, since then the trigger would be meaningless. */
+	CMBufferQueueTriggerHandler CM_NULLABLE handler )						/*! @param handler
+																				Handler to be called when the trigger condition becomes true.
+																				Can be NULL, if client intends only to explicitly test the
+																				condition.  Cannot be NULL if triggerTokenOut is NULL,
+																				since then the trigger would be meaningless. */
+							__OSX_AVAILABLE_STARTING(__MAC_10_14_4,__IPHONE_12_2);
+#endif // __BLOCKS__
+
 /*!
 	@function	CMBufferQueueRemoveTrigger
 	@abstract	Removes a previously installed trigger from a CMBufferQueue.
@@ -712,6 +864,20 @@
 */
 typedef OSStatus (*CMBufferValidationCallback)(CMBufferQueueRef CM_NONNULL queue, CMBufferRef CM_NONNULL buf, void * CM_NULLABLE validationRefCon );
 
+#if __BLOCKS__
+/*!
+	@typedef	CMBufferValidationHandler
+	@abstract	Tests whether a buffer is OK to add to a queue.
+	@discussion
+		CMBufferQueueEnqueue will call this block to validate buffers.
+		Return noErr if the buffer is OK to add.  
+		Return a nonzero error code if the buffer should be rejected; 
+		CMBufferQueueEnqueue will return this error to the caller.
+		If you do not have a more descriptive error code, use kCMBufferQueueError_InvalidBuffer.
+*/
+typedef OSStatus (^CMBufferValidationHandler)(CMBufferQueueRef CM_NONNULL queue, CMBufferRef CM_NONNULL buf);
+#endif // __BLOCKS__
+
 /*!
 	@function	CMBufferQueueSetValidationCallback
 	@abstract	Sets a function that CMBufferQueueEnqueue will call to validate buffers before adding them to the queue.
@@ -724,7 +890,24 @@
 		void * CM_NULLABLE refcon )							/*! @param refcon
 																	Context refcon for validation callback. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
-	
+
+#if __BLOCKS__
+/*!
+	@function	CMBufferQueueSetValidationHandler
+	@abstract	Sets a block that CMBufferQueueEnqueue will call to validate buffers before adding them to the queue.
+	@discussion
+		Both a validation callback and a validation handler can be set at the
+		same time, in which case they will both be called when enqueueing
+		buffers. They both need to return noErr for the buffer to be enqueued.
+*/
+CM_EXPORT OSStatus CMBufferQueueSetValidationHandler( 
+		CMBufferQueueRef CM_NONNULL queue,					/*! @param queue
+																	CMBufferQueue that will use the validation callback. */
+		CMBufferValidationHandler CM_NONNULL handler)		/*! @param handler
+																	Handler that will validate each buffer enqueued. */
+							__OSX_AVAILABLE_STARTING(__MAC_10_14_4,__IPHONE_12_2);
+#endif // __BLOCKS__
+
 CF_IMPLICIT_BRIDGING_DISABLED
 
 #pragma pack(pop)
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h	2018-10-14 00:05:42.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h	2019-01-22 13:14:00.000000000 -0500
@@ -847,6 +847,8 @@
 							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
 CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_ContentLightLevelInfo			// CFData(4 bytes); big-endian structure; same as kCVImageBufferContentLightLevelInfoKey
 							__OSX_AVAILABLE_STARTING(__MAC_10_13,__IPHONE_11_0);
+CM_EXPORT const CFStringRef kCMFormatDescriptionExtension_AlternativeTransferCharacteristics	// CFString (usually kCMFormatDescriptionTransferFunction_ITU_R_2100_HLG when used); corresponds to D.2.38 Alternative Transfer Characteristics SEI message
+							__OSX_AVAILABLE_STARTING(__MAC_10_14,__IPHONE_12_0);
 
 CM_ASSUME_NONNULL_END
 
@@ -1588,6 +1590,7 @@
 	@constant	kCMMetadataFormatType_ICY		SHOUTCast format.
 	@constant	kCMMetadataFormatType_ID3		ID3 format.
 	@constant	kCMMetadataFormatType_Boxed		Boxed format.
+	@constant	kCMMetadataFormatType_EMSG		EMSG format.
 */
 typedef FourCharCode CMMetadataFormatType;
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
@@ -1599,6 +1602,7 @@
 	kCMMetadataFormatType_ICY   = 'icy ',
 	kCMMetadataFormatType_ID3   = 'id3 ',
 	kCMMetadataFormatType_Boxed = 'mebx',
+	kCMMetadataFormatType_EMSG 	= 'emsg',
 };
 
 CM_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h	2018-10-16 01:39:37.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMSampleBuffer.h	2019-01-22 12:27:02.000000000 -0500
@@ -172,6 +172,19 @@
 												For example, it could point at info about the
 												scheduled read that needs to be forced to finish. */
 
+#if __BLOCKS__
+/*!
+	@typedef	CMSampleBufferMakeDataReadyHandler
+	@abstract	Client block called by CMSampleBufferMakeDataReady (client provides it when calling CMSampleBufferCreateWithMakeDataReadyHandler).
+	@discussion	This block must make the data ready (e.g. force a scheduled read to finish). If this block
+				succeeds and returns 0, the CMSampleBuffer will then be marked as "data ready".
+*/
+typedef OSStatus (^CMSampleBufferMakeDataReadyHandler)
+	(CMSampleBufferRef CM_NONNULL sbuf);	/*! @param sbuf
+									The CMSampleBuffer to make ready. */
+
+#endif // __BLOCKS__
+
 CF_IMPLICIT_BRIDGING_DISABLED
 
 /*! 
@@ -295,6 +308,54 @@
 																Returned newly created CMSampleBuffer. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
+#if __BLOCKS__
+/*!
+	@function	CMSampleBufferCreateWithMakeDataReadyHandler
+	@abstract	Creates a CMSampleBuffer.
+	@discussion	See CMSampleBufferCreate; this variant allows for passing a block to make the data ready.
+*/
+
+OSStatus CMSampleBufferCreateWithMakeDataReadyHandler(
+	CFAllocatorRef CM_NULLABLE allocator,						/*! @param allocator
+																	The allocator to use for allocating the CMSampleBuffer object.
+																	Pass kCFAllocatorDefault to use the default allocator. */
+	CMBlockBufferRef CM_NULLABLE dataBuffer,					/*! @param dataBuffer
+																	CMBlockBuffer for the media data. This can be NULL, a CMBlockBuffer with
+																	no backing memory, a CMBlockBuffer with backing memory but no data yet,
+																	or a CMBlockBuffer that already contains the media data. Only in that
+																	last case (or if NULL and numSamples is 0) should dataReady be true. */
+	Boolean dataReady,											/*! @param dataReady
+																	Indicates whether or not the BlockBuffer already contains the media data. */
+	CMSampleBufferMakeDataReadyHandler CM_NULLABLE makeDataReadyHandler,
+																/*! @param makeDataReadyHandler
+																	Block that CMSampleBufferMakeDataReady should call to make the
+																	data ready. Can be NULL. */
+	CMFormatDescriptionRef CM_NULLABLE formatDescription,		/*! @param formatDescription
+																	A description of the media data's format. Can be NULL. */
+	CMItemCount numSamples,										/*! @param numSamples
+																	Number of samples in the CMSampleBuffer. Can be 0. */
+	CMItemCount numSampleTimingEntries,							/*! @param numSampleTimingEntries
+																	Number of entries in sampleTimingArray. Must be 0, 1, or numSamples. */
+	const CMSampleTimingInfo * CM_NULLABLE sampleTimingArray,	/*! @param sampleTimingArray
+																	Array of CMSampleTimingInfo structs, one struct per sample.
+																	If all samples have the same duration and are in presentation order, you can pass a single
+																	CMSampleTimingInfo struct with duration set to the duration of one sample, presentationTimeStamp
+																	set to the presentation time of the numerically earliest sample, and decodeTimeStamp set to
+																	kCMTimeInvalid. Behaviour is undefined if samples in a CMSampleBuffer (or even in multiple
+																	buffers in the same stream) have the same presentationTimeStamp. Can be NULL. */
+	CMItemCount numSampleSizeEntries,							/*! @param numSampleSizeEntries
+																	Number of entries in sampleSizeArray. Must be 0, 1, or numSamples. */
+	const size_t * CM_NULLABLE sampleSizeArray,					/*! @param sampleSizeArray
+																	Array of size entries, one entry per sample. If all samples have the
+																	same size, you can pass a single size entry containing the size of one sample. Can be NULL. Must be
+																	NULL if the samples are non-contiguous in the buffer (eg. non-interleaved audio, where the channel
+																	values for a single sample are scattered through the buffer). */
+	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)
+																/*! @param sampleBufferOut
+																	Returned newly created CMSampleBuffer. */
+							__OSX_AVAILABLE_STARTING(__MAC_10_14_4,__IPHONE_12_2);
+#endif // __BLOCKS__
+
 /*!
 	@function	CMSampleBufferCreateReady
 	@abstract	Creates a CMSampleBuffer.
@@ -442,6 +503,45 @@
 																Returned newly created CMSampleBuffer. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
+#if __BLOCKS__
+/*!
+	@function	CMAudioSampleBufferCreateWithPacketDescriptionsAndMakeDataReadyHandler
+	@abstract	Creates an CMSampleBuffer containing audio given packetDescriptions instead of sizing and timing info
+	@discussion	See CMAudioSampleBufferCreateWithPacketDescriptions; this variant allows for passing a block to make the data ready.
+*/
+CM_EXPORT
+OSStatus CMAudioSampleBufferCreateWithPacketDescriptionsAndMakeDataReadyHandler(
+	CFAllocatorRef CM_NULLABLE allocator,					/*! @param allocator
+																The allocator to use for allocating the CMSampleBuffer object.
+																Pass kCFAllocatorDefault to use the default allocator. */
+	CMBlockBufferRef CM_NULLABLE dataBuffer,				/*! @param dataBuffer
+																CMBlockBuffer for the media data. This can be NULL, a CMBlockBuffer with
+																no backing memory, a CMBlockBuffer with backing memory but no data yet,
+																or a CMBlockBuffer that already contains the media data. Only in that
+																last case should dataReady be true. */
+	Boolean dataReady,										/*! @param dataReady
+																Indicates whether or not the BlockBuffer already contains the media data. */
+	CMSampleBufferMakeDataReadyHandler CM_NULLABLE makeDataReadyHandler,
+															/*! @param makeDataReadyHandler
+																Block that CMSampleBufferMakeDataReady should call to make the
+																data ready. Can be NULL. */
+	CMFormatDescriptionRef CM_NONNULL formatDescription,	/*! @param formatDescription
+																A description of the media data's format. Cannot be NULL. */
+	CMItemCount numSamples,									/*! @param numSamples
+																Number of samples in the CMSampleBuffer. Must not be 0. */
+	CMTime	presentationTimeStamp,							/*! @param presentationTimeStamp
+																Timestamp of the first sample in the buffer. Must be a numeric CMTime. */
+	const AudioStreamPacketDescription * CM_NULLABLE packetDescriptions,
+															/*! @param packetDescriptions
+																Array of packetDescriptions, one for each of numSamples. May be NULL
+																if the samples are known to have a constant number of frames per
+																packet and a constant size. */
+	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)
+															/*! @param sampleBufferOut
+															Returned newly created CMSampleBuffer. */
+							__OSX_AVAILABLE_STARTING(__MAC_10_14_4,__IPHONE_12_2);
+#endif // __BLOCKS__
+
 /*!
 	@function	CMAudioSampleBufferCreateReadyWithPacketDescriptions
 	@abstract	Creates an CMSampleBuffer containing audio given packetDescriptions instead of sizing and timing info
@@ -522,6 +622,39 @@
 																Returned newly created CMSampleBuffer. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
+#if __BLOCKS__
+/*!
+	@function	CMSampleBufferCreateForImageBufferWithMakeDataReadyHandler
+	@abstract	Creates a CMSampleBuffer that contains a CVImageBuffer instead of a CMBlockBuffer.
+	@discussion	See CMSampleBufferCreateForImageBuffer; this variant allows for passing a block to make the data ready.
+*/
+CM_EXPORT
+OSStatus CMSampleBufferCreateForImageBufferWithMakeDataReadyHandler(
+	CFAllocatorRef CM_NULLABLE allocator,					/*! @param allocator
+																The allocator to use for allocating the CMSampleBuffer object.
+																Pass kCFAllocatorDefault to use the default allocator. */
+	CVImageBufferRef CM_NONNULL imageBuffer,				/*! @param imageBuffer
+																CVImageBuffer for the media data. This can be a CVImageBuffer whose content
+																has not yet been rendered, or a CVImageBuffer that already contains the media data
+																(in which case dataReady should be true).  May not be NULL. */
+	Boolean dataReady,										/*! @param dataReady
+																Indicates whether or not the CVImageBuffer already contains the media data. */
+	CMSampleBufferMakeDataReadyHandler CM_NULLABLE makeDataReadyHandler,
+															/*! @param makeDataReadyHandler
+																Block that CMSampleBufferMakeDataReady should call to make the
+																data ready. Can be NULL. */
+	CMVideoFormatDescriptionRef CM_NONNULL formatDescription,
+															/*! @param formatDescription
+																A description of the media data's format. See discussion above for constraints.
+																May not be NULL. */
+	const CMSampleTimingInfo * CM_NONNULL sampleTiming,		/*! @param sampleTiming
+																A CMSampleTimingInfo struct that provides the timing information for the media
+																represented by the CVImageBuffer. */
+	CM_RETURNS_RETAINED_PARAMETER CMSampleBufferRef CM_NULLABLE * CM_NONNULL sampleBufferOut)
+															/*! @param sampleBufferOut
+																Returned newly created CMSampleBuffer. */
+							__OSX_AVAILABLE_STARTING(__MAC_10_14_4,__IPHONE_12_2);
+#endif // __BLOCKS__
 /*!
 	@function	CMSampleBufferCreateReadyWithImageBuffer
 	@abstract	Creates a CMSampleBuffer that contains a CVImageBuffer instead of a CMBlockBuffer.
@@ -801,7 +934,7 @@
 CM_EXPORT
 OSStatus CMSampleBufferGetAudioStreamPacketDescriptionsPtr(
     CMSampleBufferRef CM_NONNULL 						sbuf,							/*! @param sbuf CMSampleBuffer being modified. */
-    const AudioStreamPacketDescription   * CM_NULLABLE * CM_NULLABLE packetDescriptionsPtrOut,		/*! @param packetDescriptionsPtrOut returned pointer to constant array of AudioStreamPacketDescriptions. May be NULL. */
+    const AudioStreamPacketDescription   * CM_NULLABLE * CM_NULLABLE packetDescriptionsPointerOut,		/*! @param packetDescriptionsPointerOut returned pointer to constant array of AudioStreamPacketDescriptions. May be NULL. */
     size_t								  * CM_NULLABLE packetDescriptionsSizeOut )		/*! @param packetDescriptionsSizeOut size in bytes of constant array of AudioStreamPacketDescriptions. May be NULL. */
 							__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
 
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CoreMedia.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CoreMedia.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CoreMedia.h	2018-10-16 01:39:09.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CoreMedia.h	2019-01-22 13:13:28.000000000 -0500
@@ -23,7 +23,7 @@
 #include <CoreMedia/CMSync.h>
 #include <CoreMedia/CMTextMarkup.h>
 #include <CoreMedia/CMMetadata.h>
-#if ! TARGET_OS_WINDOWS
+#if ! 0
 #include <CoreMedia/CMAudioClock.h>
 #endif
 #if ! TARGET_OS_IPHONE

```