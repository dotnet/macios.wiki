#Metal.framework
https://github.com/xamarin/xamarin-macios/pull/7007

``` diff
diff -ruN /tmp/62023-8627/Metal.framework/Headers/MTLBuffer.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBuffer.h
--- /tmp/62023-8627/Metal.framework/Headers/MTLBuffer.h	2019-06-17 14:07:12.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLBuffer.h	2019-06-13 05:46:58.000000000 -0400
@@ -82,6 +82,18 @@
  */
 - (void)removeAllDebugMarkers API_AVAILABLE(macos(10.12), ios(10.0));
 
+/*!
+ @property remoteStorageBuffer
+ @abstract For Metal buffer objects that are remote views, this returns the buffer associated with the storage on the originating device.
+ */
+@property (nullable, readonly) id<MTLBuffer> remoteStorageBuffer API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
+
+/*!
+ @method newRemoteBufferViewForDevice:
+ @abstract On Metal devices that support peer to peer transfers, this method is used to create a remote buffer view on another device
+ within the peer group.  The receiver must use MTLStorageModePrivate or be backed by an IOSurface.
+ */
+- (nullable id <MTLBuffer>) newRemoteBufferViewForDevice:(id <MTLDevice>)device API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/62023-8627/Metal.framework/Headers/MTLDevice.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /tmp/62023-8627/Metal.framework/Headers/MTLDevice.h	2019-06-17 14:07:11.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2019-06-13 05:46:58.000000000 -0400
@@ -180,6 +180,17 @@
     MTLSoftwareVersion3_0 = 0x00030000,
 } API_AVAILABLE(macos(10.15), ios(13.0));
 
+/*!
+ @enum MTLDeviceLocation
+ @abstract Specifies the location of the GPU on macOS
+ */
+typedef NS_ENUM(NSUInteger, MTLDeviceLocation)
+{
+    MTLDeviceLocationBuiltIn = 0,
+    MTLDeviceLocationSlot = 1,
+    MTLDeviceLocationExternal = 2,
+    MTLDeviceLocationUnspecified = NSUIntegerMax,
+} API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
 
 /*!
  @enum MTLPipelineOption
@@ -357,6 +368,29 @@
  performance penalty. */
 @property (readonly) uint64_t recommendedMaxWorkingSetSize API_AVAILABLE(macos(10.12), uikitformac(13.0)) API_UNAVAILABLE(ios);
 
+/*!
+ @property location
+ @abstract Returns an enum that indicates where the GPU is located relative to the host computer.
+ @discussion The returned value indicates if the GPU is built into the computer, inserted into
+ a slot internal to the computer, or external to the computer. Otherwise it is Unspecified */
+@property (readonly) MTLDeviceLocation location API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
+
+/*!
+ @property locationNumber
+ @abstract Returns a value that further specifies the GPU's location
+ @discussion The returned value indicates which slot or Thunderbolt port the GPU is attached
+ to. For Built-in GPUs, if LowPower this value is 0, otherwise it is 1.  It is possible for multiple GPUs to have
+ the same location and locationNumber; e.g.: A PCI card with multiple GPUs, or an eGPU
+ daisy-chained off of another eGPU attached to a host Thunderbolt port. */
+@property (readonly) NSUInteger locationNumber API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
+
+/*!
+ @property maxTransferRate
+ @abstract Upper bound of System RAM <=> VRAM transfer rate in bytes/sec
+ @discussion The returned value indicates the theoretical maximum data rate in bytes/second
+ from host memory to the GPU's VRAM. This is derived from the raw data clock rate and as
+ such may not be reachable under real-world conditions. For Built-in GPUs this value is 0. */
+@property (readonly) uint64_t maxTransferRate API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
 
 /*!
  @property depth24Stencil8PixelFormatSupported
@@ -389,11 +423,13 @@
 
 /*!
  @property barycentricsSupported
- @abstract Query device for Barycentric coordinates support
+ @abstract Query device for Barycentric coordinates support; deprecated, use supportsShaderBarycentricCoordinates
  @return BOOL value. If YES, the device barycentric coordinates
  */
 @property(readonly, getter=areBarycentricCoordsSupported) BOOL barycentricCoordsSupported API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
 
+@property (readonly) BOOL supportsShaderBarycentricCoordinates API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+
 
 
 
@@ -725,6 +761,25 @@
 - (nullable id <MTLSharedEvent>)newSharedEventWithHandle:(MTLSharedEventHandle *)sharedEventHandle API_AVAILABLE(macos(10.14), ios(12.0));
 
 
+/*!
+ @property peerGroupID
+ @abstract If a device supports peer to peer transfers with another device (or devices), this property will return
+ a unique 64-bit identifier associated with all devices in the same peer group.
+ */
+@property (readonly) uint64_t peerGroupID API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
+
+/*!
+ @property peerIndex
+ @abstract All Metal devices that are part of the same peer group will have a unique index value within the group in
+ the range from 0 to peerCount - 1.
+ */
+@property (readonly) uint32_t peerIndex API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
+
+/*!
+ @property peerCount
+ @abstract For Metal devices that are part of a peer group, this property returns the total number of devices in that group.
+ */
+@property (readonly) uint32_t peerCount API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
 
 
 
diff -ruN /tmp/62023-8627/Metal.framework/Headers/MTLTexture.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h
--- /tmp/62023-8627/Metal.framework/Headers/MTLTexture.h	2019-06-17 14:07:11.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLTexture.h	2019-06-08 17:58:00.000000000 -0400
@@ -422,6 +422,18 @@
 - (nullable MTLSharedTextureHandle *)newSharedTextureHandle API_AVAILABLE(macos(10.14), ios(13.0));
 
 
+/*!
+ @property remoteStorageTexture
+ @abstract For Metal texture objects that are remote views, this returns the texture associated with the storage on the originating device.
+ */
+@property (nullable, readonly) id<MTLTexture> remoteStorageTexture API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
+
+/*!
+ @method newRemoteTextureViewForDevice:
+ @abstract On Metal devices that support peer to peer transfers, this method is used to create a remote texture view on another device
+ within the peer group.  The receiver must use MTLStorageModePrivate or be backed by an IOSurface.
+ */
+- (nullable id <MTLTexture>) newRemoteTextureViewForDevice:(id <MTLDevice>)device API_AVAILABLE(macos(10.14.6)) API_UNAVAILABLE(ios);
 
 /*!
  @property swizzle
diff -ruN /tmp/62023-8627/Metal.framework/Headers/Metal.apinotes /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes
--- /tmp/62023-8627/Metal.framework/Headers/Metal.apinotes	2019-05-18 21:32:10.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2019-06-08 17:52:32.000000000 -0400
@@ -418,7 +418,12 @@
   - Selector: 'addDebugMarker:range:'
     MethodKind: Instance
     SwiftPrivate: true
+  - Selector: 'newRemoteBufferViewForDevice:'
+    SwiftName: makeRemoteBufferView(_:)
+    MethodKind: Instance
   Properties:
+  - Name: remoteStorageBuffer
+    SwiftName: remoteStorageBuffer
 - Name: MTLCommandBuffer
   Methods:
   - Selector: 'blitCommandEncoder'
@@ -920,7 +925,12 @@
   - Selector: 'newSharedTextureHandle'
     SwiftName: makeSharedTextureHandle()
     MethodKind: Instance
+  - Selector: 'newRemoteTextureViewForDevice:'
+    SwiftName: makeRemoteTextureView(_:)
+    MethodKind: Instance
   Properties:
+  - Name: remoteStorageTexture
+    SwiftName: remoteStorageTexture
 - Name: MTLIndirectCommandBuffer
   Methods:
   - Selector: 'indirectRenderCommandAtIndex:'

```