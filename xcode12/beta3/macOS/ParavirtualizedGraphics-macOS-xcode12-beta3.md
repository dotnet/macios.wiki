#ParavirtualizedGraphics.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ParavirtualizedGraphics.framework/Headers/PGDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ParavirtualizedGraphics.framework/Headers/PGDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ParavirtualizedGraphics.framework/Headers/PGDevice.h	2020-06-13 20:56:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ParavirtualizedGraphics.framework/Headers/PGDevice.h	2020-07-17 06:22:40.000000000 -0400
@@ -27,21 +27,21 @@
 {
     uint64_t physicalAddress;
     uint64_t physicalLength;
-} PGPhysicalMemoryRange_t API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+} PGPhysicalMemoryRange_t API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @typedef PGTask_t
  @abstract Opaque type to represent a Task.  The ParavirtualizedGraphics framework will not
  access the contents of this type.
  */
-typedef struct PGTask_s PGTask_t API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+typedef struct PGTask_s PGTask_t API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @typedef PGTraceRange_t
  @abstract Opaque type to represent a memory trace range.  The ParavirtualizedGraphics framework will not
  access the contents of this type.
  */
-typedef struct PGTraceRange_s PGTraceRange_t API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+typedef struct PGTraceRange_s PGTraceRange_t API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @typedef PGCreateTask
@@ -53,14 +53,14 @@
  @return A PGTask_t pointer.  The framework will not attempt to access the contents of this pointer.
  Implementation should return NULL on failure.  This pointer will be passed to other task access blocks.
  */
-typedef PGTask_t * _Nullable (^PGCreateTask)(uint64_t vmSize, void * _Nullable * _Nonnull baseAddress) API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+typedef PGTask_t * _Nullable (^PGCreateTask)(uint64_t vmSize, void * _Nullable * _Nonnull baseAddress) API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @typedef PGDestroyTask
  @abstract A block that will be invoked to destroy a task object.
  @param task The APVTask object created by an invocation of the APVCreateTask block.
  */
-typedef void (^PGDestroyTask)(PGTask_t * _Nonnull task) API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+typedef void (^PGDestroyTask)(PGTask_t * _Nonnull task) API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @typedef PGMapMemory
@@ -72,7 +72,7 @@
  @param ranges The set of PGPhysicalMemoryRange to map.
  @return true if the mapping was successful, false otherwise.
  */
-typedef bool(^PGMapMemory)(PGTask_t * _Nonnull task, uint32_t rangeCount, uint64_t virtualOffset, bool readOnly, PGPhysicalMemoryRange_t * _Nonnull ranges) API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+typedef bool(^PGMapMemory)(PGTask_t * _Nonnull task, uint32_t rangeCount, uint64_t virtualOffset, bool readOnly, PGPhysicalMemoryRange_t * _Nonnull ranges) API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @typedef PGUnmapMemory
@@ -81,7 +81,7 @@
  @param virtualOffset The offset to start unmapping from.
  @param length The number of bytes to unmap.
  */
-typedef bool(^PGUnmapMemory)(PGTask_t * _Nonnull task, uint64_t virtualOffset, uint64_t length) API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+typedef bool(^PGUnmapMemory)(PGTask_t * _Nonnull task, uint64_t virtualOffset, uint64_t length) API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @typedef PGReadMemory
@@ -90,14 +90,14 @@
  @param length The length of region to read.
  @param dst The destination to write the read bytes into.
  */
-typedef bool(^PGReadMemory)(uint64_t physicalAddress, uint64_t length, void * _Nonnull dst) API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+typedef bool(^PGReadMemory)(uint64_t physicalAddress, uint64_t length, void * _Nonnull dst) API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @typedef PGRaiseInterrupt
  @abstract A block that is invoked to raise an interrupt to the guest.
  @param vector The MSI vector to raise an interrupt on.
  */
-typedef void(^PGRaiseInterrupt)(uint32_t vector) API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+typedef void(^PGRaiseInterrupt)(uint32_t vector) API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @typedef PGTraceRangeHandler
@@ -109,7 +109,7 @@
  @discussion The returned range may be larger than the range that was actually written, for example, if the client can only determine at page granularity the memory that was
  affected by guest writes, then it may report a larger region.  Clients are also encouraged to coalesce writes over a period of time into a single notification of activity.
  */
-typedef void(^PGTraceRangeHandler)(PGPhysicalMemoryRange_t * _Nonnull dirty) API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+typedef void(^PGTraceRangeHandler)(PGPhysicalMemoryRange_t * _Nonnull dirty) API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @typedef PGAddTraceRange
@@ -119,7 +119,7 @@
  @param handler The handler to invoke when a range has been modified by the guest.
  @return An opaque handle to the trace range.  The device code will not attempt to access the contents of this structure.
  */
-typedef PGTraceRange_t* _Nullable(^PGAddTraceRange)(PGPhysicalMemoryRange_t * _Nonnull range, PGTraceRangeHandler _Nonnull handler) API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+typedef PGTraceRange_t* _Nullable(^PGAddTraceRange)(PGPhysicalMemoryRange_t * _Nonnull range, PGTraceRangeHandler _Nonnull handler) API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @typedef PGRemoveTraceRange
@@ -127,16 +127,16 @@
  @param range The range to remove.
  @discussion The client should consume any pending invocations of the range handler before the end of this block invocation.
  */
-typedef void(^PGRemoveTraceRange)(PGTraceRange_t * _Nonnull range) API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+typedef void(^PGRemoveTraceRange)(PGTraceRange_t * _Nonnull range) API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 
-PG_EXTERN API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios)
+PG_EXTERN API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
 @interface PGDeviceDescriptor : NSObject
 /*!
  @property device
  @abstract The metal device to use to back the PGDevice
  */
-@property (readwrite, nonatomic, retain, nullable) id<MTLDevice> device API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property (readwrite, nonatomic, retain, nullable) id<MTLDevice> device API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property mmioLength
@@ -144,65 +144,65 @@
  @discussion By default, the value of mmioLength will be the recommended default size for
  the MMIO memory.
  */
-@property (readwrite, nonatomic) size_t mmioLength API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property (readwrite, nonatomic) size_t mmioLength API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property createTask
  @abstract The block to invoke to create a task.
  */
-@property (readwrite, nonatomic, copy, nullable) PGCreateTask createTask API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property (readwrite, nonatomic, copy, nullable) PGCreateTask createTask API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property destroyTask
  @abstract The block to invoke to destroy a task.
  */
-@property (readwrite, nonatomic, copy, nullable) PGDestroyTask destroyTask API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property (readwrite, nonatomic, copy, nullable) PGDestroyTask destroyTask API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property mapMemory
  @abstract The block to invoke to map guest memory into a task.
  */
-@property (readwrite, nonatomic, copy, nullable) PGMapMemory mapMemory API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property (readwrite, nonatomic, copy, nullable) PGMapMemory mapMemory API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property unmapMemory
  @abstract The block to invoke to unmap guest memory from a task.
  */
-@property (readwrite, nonatomic, copy, nullable) PGUnmapMemory unmapMemory API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property (readwrite, nonatomic, copy, nullable) PGUnmapMemory unmapMemory API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property readMemory
  @abstract The block to invoke to perform a read of guest memory
  */
-@property (readwrite, nonatomic, copy, nullable) PGReadMemory readMemory API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property (readwrite, nonatomic, copy, nullable) PGReadMemory readMemory API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property raiseInterrupt
  @abstract The block to invoke to raise an interrupt to the guest.  May be raised from a dispatch queue
  must be thread safe.
  */
-@property (readwrite, nonatomic, copy, nullable) PGRaiseInterrupt raiseInterrupt API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property (readwrite, nonatomic, copy, nullable) PGRaiseInterrupt raiseInterrupt API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property addTraceRange
  @abstract The block to invoke to add a trace range.
  @discussion If the client is unable to provide range tracing, it should not populate this property or removeTraceRange.
  */
-@property (readwrite, nonatomic, copy, nullable) PGAddTraceRange addTraceRange API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property (readwrite, nonatomic, copy, nullable) PGAddTraceRange addTraceRange API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property removeTraceRange
  @abstract The block to invoke to remove a trace range.
  @discussion This property must be populated if addTraceRange is populated.
  */
-@property (readwrite, nonatomic, copy, nullable) PGRemoveTraceRange removeTraceRange API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property (readwrite, nonatomic, copy, nullable) PGRemoveTraceRange removeTraceRange API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 @end
 
 /*!
  @protocol PGDevice
  @abstract The PGDevice protocol represents a paravirtualized GPU device.
  */
-API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios)
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
 @protocol PGDevice<NSObject>
 /*!
  @method mmioReadAtOffset:
@@ -210,7 +210,7 @@
  @param offset The offset into the MMIO BAR to read from.
  @return The 32-bit value for the read.
  */
--(uint32_t)mmioReadAtOffset:(size_t) offset API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+-(uint32_t)mmioReadAtOffset:(size_t) offset API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @method mmioWriteAtOffset:value:
@@ -218,7 +218,7 @@
  @param offset The offset into the MMIO bar to write to.
  @param value The 32-bit value to write to the device.
  */
--(void)mmioWriteAtOffset:(size_t) offset value:(uint32_t)value API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+-(void)mmioWriteAtOffset:(size_t) offset value:(uint32_t)value API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @method newDisplayWithDescriptor:port:serialNum
@@ -228,7 +228,7 @@
  @param serialNum Serial Number of display (should be unique so Guest compositor can maintain persistent layout of displays on desktop across boots).
  @discussion New display won't hot-plug until first modeList is established.  Releasing this object emulates a hot-unplug.
  */
--(id<PGDisplay> _Nullable)newDisplayWithDescriptor:(PGDisplayDescriptor * _Nonnull)descriptor port:(NSUInteger)port serialNum:(uint32_t)serialNum API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+-(id<PGDisplay> _Nullable)newDisplayWithDescriptor:(PGDisplayDescriptor * _Nonnull)descriptor port:(NSUInteger)port serialNum:(uint32_t)serialNum API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @method willSuspend
@@ -237,7 +237,7 @@
  @note Mac guests have several wall-clock time limits on command buffer completion so the guest CPUs need to be halted within a short interval
  after this method is called.
  */
--(void)willSuspend API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+-(void)willSuspend API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @method finishSuspend
@@ -245,7 +245,7 @@
  @return The suspend state data.  This data should be serialized and returned to the device on resume.  Returns nil on suspend failure.
  @note It is not legal to perform any further operations on this device after finishSuspend is called, the device must be released.
  */
--(NSData *_Nullable)finishSuspend NS_RETURNS_RETAINED API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+-(NSData *_Nullable)finishSuspend NS_RETURNS_RETAINED API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @method willResumeWithSuspendState:error:
@@ -257,14 +257,14 @@
  @note Suspended displays should be reattached after this method has been called, but before -[PGDevice didResume:] is invoked.
  @note For resume, this must be the first method invoked on a newly created device.
  */
--(bool)willResumeWithSuspendState:(NSData *_Nonnull)suspendState error:(NSError * __autoreleasing _Nullable * _Nullable)error API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+-(bool)willResumeWithSuspendState:(NSData *_Nonnull)suspendState error:(NSError * __autoreleasing _Nullable * _Nullable)error API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @method didResume
  @abstract Complete the resume.  After this method is invoked, new interrupts may be generated by the device.  Guest memory must be accessible at the time this method is invoked.
  @note An initial interrupt may be generated during the duration of this call.
  */
--(void)didResume API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+-(void)didResume API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 @end
 
 /*!
@@ -272,12 +272,12 @@
  @abstract Create a new PGDevice implementation object based on the provided descriptor.
  @param descriptor The device descriptor for the new device.
  */
-PG_EXTERN id<PGDevice> _Nullable PGNewDeviceWithDescriptor(PGDeviceDescriptor * _Nonnull descriptor) API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+PG_EXTERN id<PGDevice> _Nullable PGNewDeviceWithDescriptor(PGDeviceDescriptor * _Nonnull descriptor) API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @const PGResumeErrorDomain The error domain for reporting errors in resume.
  */
-PG_EXTERN NSErrorDomain const _Nonnull PGResumeErrorDomain API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+PG_EXTERN NSErrorDomain const _Nonnull PGResumeErrorDomain API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @enum PGResumeErrorCode
@@ -294,7 +294,7 @@
     PGResumeErrorCodeInvalidContent,
     PGResumeErrorCodeInvalidGuestVersion,
     PGResumeErrorCodeIncompatibleDevice,
-} API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+} API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @function PGCopyOptionROMURL
@@ -303,6 +303,6 @@
  the device.
  @return The URL.
  */
-PG_EXTERN NSURL * _Nonnull PGCopyOptionROMURL(void)  API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+PG_EXTERN NSURL * _Nonnull PGCopyOptionROMURL(void)  API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 #endif /* PGDevice_h */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ParavirtualizedGraphics.framework/Headers/PGDisplay.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ParavirtualizedGraphics.framework/Headers/PGDisplay.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ParavirtualizedGraphics.framework/Headers/PGDisplay.h	2020-06-13 20:56:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ParavirtualizedGraphics.framework/Headers/PGDisplay.h	2020-07-17 06:22:40.000000000 -0400
@@ -25,9 +25,9 @@
 typedef struct {
     uint16_t x;
     uint16_t y;
-} PGDisplayCoord_t API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+} PGDisplayCoord_t API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
-API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios)
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
 @protocol PGDisplay;
 
 /*!
@@ -36,14 +36,14 @@
  @param sizeInPixels Size of upcoming frames.
  @param pixelFormat Pixel format of upcoming frames.
  */
-typedef void (^PGDisplayModeChangeHandler)(PGDisplayCoord_t sizeInPixels, OSType pixelFormat) API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+typedef void (^PGDisplayModeChangeHandler)(PGDisplayCoord_t sizeInPixels, OSType pixelFormat) API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @typedef PGDisplayNewFrameEventHandler
  @abstract A block that will be invoked to notify client of availability of new Guest compositor frame to be further processed.
  @discussion See encodeCurrentFrameToCommandBuffer:texture:region: below to get further processing underway.
  */
-typedef void (^PGDisplayNewFrameEventHandler)(void) API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+typedef void (^PGDisplayNewFrameEventHandler)(void) API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @typedef PGDisplayCursorGlyphHandler
@@ -51,21 +51,21 @@
  @param glyph Cursor glyph to apply.
  @param hotSpot Top,left relative location of hotSpot.
  */
-typedef void (^PGDisplayCursorGlyphHandler)(NSBitmapImageRep * _Nonnull glyph, PGDisplayCoord_t hotSpot) API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+typedef void (^PGDisplayCursorGlyphHandler)(NSBitmapImageRep * _Nonnull glyph, PGDisplayCoord_t hotSpot) API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @typedef PGDisplayCursorShowHandler_t
  @abstract A block that will be invoked to handle cursor show/hide updates.
  @param show Flag indicating whether to show cursor glyph.
  */
-typedef void (^PGDisplayCursorShowHandler)(BOOL show) API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+typedef void (^PGDisplayCursorShowHandler)(BOOL show) API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @interface PGDisplayDescriptor:
  @abstract Descriptor to facilitate creation of PGDisplay.
  @discussion See [PGDevice newDisplayWithDescriptor:port:serialNum]
  */
-API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios)
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
 @interface PGDisplayDescriptor : NSObject
 
 /*!
@@ -73,49 +73,49 @@
  @abstract Client supplied name of display, as seen by guest.
  @discussion Truncates to 13 characters.  Defaults to "Apple Virtual".  Value provided here may be made visible via guest UI.
  */
-@property(readwrite, nonatomic, nullable, copy) NSString *name API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readwrite, nonatomic, nullable, copy) NSString *name API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property sizeInMillimeters
  @abstract Client supplied display size conveyed to guest compositor.
  @discussion Conveyed size contributes to guest compositor layout, but host-side VM app can scale to UI of its own choosing.
  */
-@property(readwrite, nonatomic) NSSize sizeInMillimeters API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readwrite, nonatomic) NSSize sizeInMillimeters API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property queue
  @abstract Client supplied dispatch_queue on which to invoke client supplied blocks.
  @discussion Typical client provides serial queue, and redispatches if beneficial to process out of order.
  */
-@property(readwrite, nonatomic, nullable, retain) dispatch_queue_t queue API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readwrite, nonatomic, nullable, retain) dispatch_queue_t queue API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property presentModeChangeHandler
  @abstract The block to invoke to handle display mode change.
  @discussion Handler invocation indicative of display mode change.
  */
-@property(readwrite, nonatomic, nullable, copy) PGDisplayModeChangeHandler modeChangeHandler API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readwrite, nonatomic, nullable, copy) PGDisplayModeChangeHandler modeChangeHandler API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property newFrameEventHandler
  @abstract The block to invoke to handle notification of the presence of a new Guest compositor frame.
  @discussion Handler invocation indicates presence of new frame to be processed for display.  Only one of newFrameEventHandler or presentHandler may be non-nil.
  */
-@property(readwrite, nonatomic, nullable, copy) PGDisplayNewFrameEventHandler newFrameEventHandler API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readwrite, nonatomic, nullable, copy) PGDisplayNewFrameEventHandler newFrameEventHandler API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property cursorGlyphHandler
  @abstract The block to invoke to handle cursor glyph updates.
  @discussion Handler invocation indicative of new cursor image for display.  If this block is not set, cursor will be precomposited in presented image.
  */
-@property(readwrite, nonatomic, nullable, copy) PGDisplayCursorGlyphHandler cursorGlyphHandler API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readwrite, nonatomic, nullable, copy) PGDisplayCursorGlyphHandler cursorGlyphHandler API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property cursorShowHandler
  @abstract The block to invoke to handle cursor show/hide updates.
  @discussion Handler invocation indicative of hide/show of cursor glyph.  If this block is not set, cursor will be precomposited in presented image.
  */
-@property(readwrite, nonatomic, nullable, copy) PGDisplayCursorShowHandler cursorShowHandler API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readwrite, nonatomic, nullable, copy) PGDisplayCursorShowHandler cursorShowHandler API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 @end
 
@@ -124,20 +124,20 @@
  @abstract Description of supported display mode.
  @discussion Client of PGDisplay can dynamically supply NSArray of PGDisplayMode objects to convey supported modes.  The first mode in array is preferred.
  */
-API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios)
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
 @interface PGDisplayMode : NSObject
 
 /*!
  @property sizeInPixels
  @abstract Width/height of supported display mode.
  */
-@property(readonly, nonatomic) PGDisplayCoord_t sizeInPixels API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readonly, nonatomic) PGDisplayCoord_t sizeInPixels API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property refreshRateInHz
  @abstract refreshRate of supported display mode.  Consider only supplying modes using a refreshRate equal to that of host OS's physical display where representation is ultimately shown.
  */
- @property(readonly, nonatomic) double refreshRate API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+ @property(readonly, nonatomic) double refreshRate API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @method initWithSizeInPixels:refreshRateInHz
@@ -146,7 +146,7 @@
  @param refreshRateInHz Refresh rate of supported display mode.
  */
 - (nullable PGDisplayMode *)initWithSizeInPixels:(PGDisplayCoord_t)sizeInPixels
-                                 refreshRateInHz:(double)refreshRateInHz API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+                                 refreshRateInHz:(double)refreshRateInHz API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 @end
 
 /*!
@@ -154,101 +154,101 @@
  @abstract Object providing display functionality to guest in a way that host-side VM app can intercept (and process as it chooses).
  @discussion The first time the modeList is set for a display, the guest will receive a simulated hot-plug of a display on its port. When this object is freed, the guest will receive a simulated hot-unplug of the display on its port.
  */
-API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios)
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios)
 @protocol PGDisplay<NSObject>
 
 /*!
  @property name
  @abstract The name of the display.
  */
-@property(readonly, nonatomic, nullable) NSString *name API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readonly, nonatomic, nullable) NSString *name API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property sizeInMillimeters
  @abstract The size of the display.
  @discussion Mostly for debug visibility.
  */
-@property(readonly, nonatomic) NSSize sizeInMillimeters API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readonly, nonatomic) NSSize sizeInMillimeters API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property queue
  @abstract The dispatch_queue on which to invoke client supplied blocks.
 */
-@property(readonly, nonatomic, nullable) dispatch_queue_t queue API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readonly, nonatomic, nullable) dispatch_queue_t queue API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property modeChangeHandler
  @abstract The block to invoke to handle display mode change.
  */
-@property(readonly, nonatomic, nullable) PGDisplayModeChangeHandler modeChangeHandler API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readonly, nonatomic, nullable) PGDisplayModeChangeHandler modeChangeHandler API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property newFrameEventHandler
  @abstract The block to invoke to notify presence of new Guest frame to be processed.
  @discussion See encodeCurrentFrameToCommandBuffer:texture:region: below to get further processing underway.
  */
-@property(readonly, nonatomic, nullable) PGDisplayNewFrameEventHandler newFrameEventHandler API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readonly, nonatomic, nullable) PGDisplayNewFrameEventHandler newFrameEventHandler API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property cursorGlyphHandler
  @abstract The block to invoke to handle cursor glyph updates.
  */
-@property(readonly, nonatomic, nullable) PGDisplayCursorGlyphHandler cursorGlyphHandler API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readonly, nonatomic, nullable) PGDisplayCursorGlyphHandler cursorGlyphHandler API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property cursorShowHandler
  @abstract The block to invoke to handle cursor show/hide updates.
  */
-@property(readonly, nonatomic, nullable) PGDisplayCursorShowHandler cursorShowHandler API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readonly, nonatomic, nullable) PGDisplayCursorShowHandler cursorShowHandler API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property cursorPosition
  @abstract Top,left display relative position of cursor hotSpot.
  @discussion This is a low overhead mechanism to sample cursor location on this display of guest compositor.  Sentinel value for cursor not on display is {0xffff,0xffff}.
  */
-@property(readonly, nonatomic) PGDisplayCoord_t cursorPosition API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readonly, nonatomic) PGDisplayCoord_t cursorPosition API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property serialNum
  @abstract Create-time serialNum of display.
  @discussion Mostly for debug visibility.  Param of [PGDevice newDisplayWithDescriptor:port:serialNum].
  */
-@property(readonly, nonatomic) uint32_t serialNum API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readonly, nonatomic) uint32_t serialNum API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property port
  @abstract Create-time port number of display.
  @discussion Mostly for debug visibility.  Param of [PGDevice newDisplayWithDescriptor:port:serialNum].
  */
-@property(readonly, nonatomic) NSUInteger port API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readonly, nonatomic) NSUInteger port API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property minimumTextureUsage
  @abstract Minimally required textureUsage bits for destination texture of encodeCurrentFrameToCommandBuffer:texture:region:.
  @discussion If destination texture doesn't meet this requirement, encodeCurrentFrameToCommandBuffer:texture:region: will fail.
  */
-@property(readonly, nonatomic) MTLTextureUsage minimumTextureUsage API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readonly, nonatomic) MTLTextureUsage minimumTextureUsage API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property guestPresentCount
  @abstract The number of frame presents generated by the guest since object creation.
  @discussion This value could exceed the number of times newFrameEventHandler block is invoked when host is not encoding frames fast enough to keep up.
  */
-@property(readonly, nonatomic) NSUInteger guestPresentCount API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readonly, nonatomic) NSUInteger guestPresentCount API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property hostPresentCount
  @abstract The number of unique frames encoded for present by the host since object creation.
  @discussion This value could be smaller than than the count of times encodeCurrentFrameToCommandBuffer:texture:region: is invoked when same frame is encoded multiple times.
  */
-@property(readonly, nonatomic) NSUInteger hostPresentCount API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readonly, nonatomic) NSUInteger hostPresentCount API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @property modeList
  @abstract Supported list of display modes.
  @discussion This is the only writeable property of display object.  Setting it will update supported mode list (up to 128 modes) and potentially trigger a mode change.  First setting looks like hot-plug.
  */
-@property(readwrite, nonatomic, copy, nonnull) NSArray<PGDisplayMode *>  *modeList API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+@property(readwrite, nonatomic, copy, nonnull) NSArray<PGDisplayMode *>  *modeList API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 /*!
  @method encodeCurrentFrameToCommandBuffer:texture:region:
@@ -259,7 +259,7 @@
  @return True if encoding was successful, otherwise, false.
  @discussion Client calls this method to direct display object to append encoded display processing Metal pass to client supplied commandBuffer.  Processed frame will land in specified region of client supplied texture.  Nothing outside the specified region will be written.  Note that commandBuffer and texture objects must both be descendants of host Metal device being used for guest acceleration.  Note that texture.textureUsage must contain the bits specified in self.minimumTextureUsage.  See newFrameEventHandler above since it notifies client of the existence of a new frame.
  */
-- (bool) encodeCurrentFrameToCommandBuffer:(id<MTLCommandBuffer>_Nonnull)commandBuffer texture:(id<MTLTexture>_Nonnull)texture region:(MTLRegion)region API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios);
+- (bool) encodeCurrentFrameToCommandBuffer:(id<MTLCommandBuffer>_Nonnull)commandBuffer texture:(id<MTLTexture>_Nonnull)texture region:(MTLRegion)region API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios);
 
 @end
 

```