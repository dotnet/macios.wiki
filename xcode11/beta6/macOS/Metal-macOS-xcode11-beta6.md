#Metal.framework
https://github.com/xamarin/xamarin-macios/pull/7007

``` diff
diff -ruN /tmp/94691-22895/Metal.framework/Headers/MTLBuffer.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBuffer.h
--- /tmp/94691-22895/Metal.framework/Headers/MTLBuffer.h	2019-08-19 19:26:06.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBuffer.h	2019-08-08 04:09:18.000000000 -0400
@@ -86,14 +86,14 @@
  @property remoteStorageBuffer
  @abstract For Metal buffer objects that are remote views, this returns the buffer associated with the storage on the originating device.
  */
-@property (nullable, readonly) id<MTLBuffer> remoteStorageBuffer API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
+@property (nullable, readonly) id<MTLBuffer> remoteStorageBuffer API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 /*!
  @method newRemoteBufferViewForDevice:
  @abstract On Metal devices that support peer to peer transfers, this method is used to create a remote buffer view on another device
  within the peer group.  The receiver must use MTLStorageModePrivate or be backed by an IOSurface.
  */
-- (nullable id <MTLBuffer>) newRemoteBufferViewForDevice:(id <MTLDevice>)device API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
+- (nullable id <MTLBuffer>) newRemoteBufferViewForDevice:(id <MTLDevice>)device API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/94691-22895/Metal.framework/Headers/MTLDevice.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /tmp/94691-22895/Metal.framework/Headers/MTLDevice.h	2019-08-19 19:26:06.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2019-08-08 04:09:17.000000000 -0400
@@ -184,7 +184,7 @@
     MTLDeviceLocationSlot = 1,
     MTLDeviceLocationExternal = 2,
     MTLDeviceLocationUnspecified = NSUIntegerMax,
-} API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
+} API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 /*!
  @enum MTLPipelineOption
@@ -365,7 +365,7 @@
  @abstract Returns an enum that indicates where the GPU is located relative to the host computer.
  @discussion The returned value indicates if the GPU is built into the computer, inserted into
  a slot internal to the computer, or external to the computer. Otherwise it is Unspecified */
-@property (readonly) MTLDeviceLocation location API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
+@property (readonly) MTLDeviceLocation location API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 /*!
  @property locationNumber
@@ -374,7 +374,7 @@
  to. For Built-in GPUs, if LowPower this value is 0, otherwise it is 1.  It is possible for multiple GPUs to have
  the same location and locationNumber; e.g.: A PCI card with multiple GPUs, or an eGPU
  daisy-chained off of another eGPU attached to a host Thunderbolt port. */
-@property (readonly) NSUInteger locationNumber API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
+@property (readonly) NSUInteger locationNumber API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 /*!
  @property maxTransferRate
@@ -382,7 +382,7 @@
  @discussion The returned value indicates the theoretical maximum data rate in bytes/second
  from host memory to the GPU's VRAM. This is derived from the raw data clock rate and as
  such may not be reachable under real-world conditions. For Built-in GPUs this value is 0. */
-@property (readonly) uint64_t maxTransferRate API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
+@property (readonly) uint64_t maxTransferRate API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 /*!
  @property depth24Stencil8PixelFormatSupported
@@ -750,20 +750,20 @@
  @abstract If a device supports peer to peer transfers with another device (or devices), this property will return
  a unique 64-bit identifier associated with all devices in the same peer group.
  */
-@property (readonly) uint64_t peerGroupID API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
+@property (readonly) uint64_t peerGroupID API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 /*!
  @property peerIndex
  @abstract All Metal devices that are part of the same peer group will have a unique index value within the group in
  the range from 0 to peerCount - 1.
  */
-@property (readonly) uint32_t peerIndex API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
+@property (readonly) uint32_t peerIndex API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 /*!
  @property peerCount
  @abstract For Metal devices that are part of a peer group, this property returns the total number of devices in that group.
  */
-@property (readonly) uint32_t peerCount API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
+@property (readonly) uint32_t peerCount API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 
 //Keep around to keep building
diff -ruN /tmp/94691-22895/Metal.framework/Headers/MTLTexture.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h
--- /tmp/94691-22895/Metal.framework/Headers/MTLTexture.h	2019-08-19 19:26:06.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h	2019-08-05 02:02:14.000000000 -0400
@@ -426,14 +426,14 @@
  @property remoteStorageTexture
  @abstract For Metal texture objects that are remote views, this returns the texture associated with the storage on the originating device.
  */
-@property (nullable, readonly) id<MTLTexture> remoteStorageTexture API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
+@property (nullable, readonly) id<MTLTexture> remoteStorageTexture API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 /*!
  @method newRemoteTextureViewForDevice:
  @abstract On Metal devices that support peer to peer transfers, this method is used to create a remote texture view on another device
  within the peer group.  The receiver must use MTLStorageModePrivate or be backed by an IOSurface.
  */
-- (nullable id <MTLTexture>) newRemoteTextureViewForDevice:(id <MTLDevice>)device API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
+- (nullable id <MTLTexture>) newRemoteTextureViewForDevice:(id <MTLDevice>)device API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
 /*!
  @property swizzle

```