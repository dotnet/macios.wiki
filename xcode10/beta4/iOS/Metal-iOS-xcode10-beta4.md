#Metal.framework
https://github.com/xamarin/xamarin-macios/pull/4562

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h	2018-06-29 16:30:49.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgument.h	2018-07-12 11:49:20.000000000 +0200
@@ -250,7 +250,7 @@
 @property (readonly) NSUInteger      bufferAlignment;		// min alignment of starting offset in the buffer
 @property (readonly) NSUInteger      bufferDataSize; 		// sizeof(T) for T *argName
 @property (readonly) MTLDataType     bufferDataType; 		// MTLDataTypeFloat, MTLDataTypeFloat4, MTLDataTypeStruct, ...
-@property (readonly) MTLStructType  *bufferStructType;
+@property (readonly, nullable) MTLStructType  *bufferStructType;
 @property (readonly, nullable) MTLPointerType *bufferPointerType API_AVAILABLE(macos(10.13), ios(11.0));
 
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h	2018-06-29 18:41:49.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLArgumentEncoder.h	2018-07-12 06:47:12.000000000 +0200
@@ -53,7 +53,7 @@
  * @method setArgumentBuffer:offset:
  * @brief Sets the destination buffer and offset at which the arguments will be encoded.
  */
-- (void)setArgumentBuffer:(id <MTLBuffer>)argumentBuffer offset:(NSUInteger)offset;
+- (void)setArgumentBuffer:(nullable id <MTLBuffer>)argumentBuffer offset:(NSUInteger)offset;
 
 /*!
  * @method setArgumentBuffer:offset:arrayElement:
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCaptureManager.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCaptureManager.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCaptureManager.h	2018-06-29 16:30:49.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCaptureManager.h	2018-07-12 11:48:45.000000000 +0200
@@ -16,7 +16,6 @@
 @protocol MTLDevice;
 
 MTL_EXPORT API_AVAILABLE(macos(10.13), ios(11.0))
-MTL_EXPORT
 @interface MTLCaptureManager : NSObject
 {
     BOOL _isCapturing;
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2018-06-29 18:41:22.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2018-07-12 06:46:46.000000000 +0200
@@ -162,12 +162,12 @@
 
 /*!
  @property GPUStartTime
- @abstract The host time in seconds that GPU starts exeucting this command buffer. Returns zero if it has not started. This usually can be called in command buffer completion handler.
+ @abstract The host time in seconds that GPU starts executing this command buffer. Returns zero if it has not started. This usually can be called in command buffer completion handler.
  */
 @property (readonly) CFTimeInterval GPUStartTime API_AVAILABLE(ios(10.3)) API_UNAVAILABLE(macos);
 /*!
  @property GPUEndTime
- @abstract The host time in seconds that GPU finishes exeucting this command buffer. Returns zero if CPU has not received completion notification. This usually can be called in command buffer completion handler.
+ @abstract The host time in seconds that GPU finishes executing this command buffer. Returns zero if CPU has not received completion notification. This usually can be called in command buffer completion handler.
  */
 @property (readonly) CFTimeInterval GPUEndTime API_AVAILABLE(ios(10.3)) API_UNAVAILABLE(macos);
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2018-06-29 16:30:49.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2018-07-12 11:48:45.000000000 +0200
@@ -386,7 +386,7 @@
  @abstract Create a new texture from an IOSurface.
  @param descriptor A description of the properties for the new texture.
  @param iosurface The IOSurface to use as storage for the new texture.
- @param plane The plan within the IOSurface to use.
+ @param plane The plane within the IOSurface to use.
  @return A new texture object.
  */
 - (nullable id <MTLTexture>)newTextureWithDescriptor:(MTLTextureDescriptor *)descriptor iosurface:(IOSurfaceRef)iosurface plane:(NSUInteger)plane API_AVAILABLE(macos(10.11), ios(11.0));
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLEvent.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLEvent.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLEvent.h	2018-06-29 16:30:49.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLEvent.h	2018-07-12 11:48:45.000000000 +0200
@@ -13,6 +13,11 @@
 
 API_AVAILABLE(macos(10.14), ios(12.0))
 @protocol MTLEvent <NSObject>
+
+/*!
+ @property device
+ @abstract The device this event can be used with. Will be nil when the event is shared across devices (i.e. MTLSharedEvent).
+ */
 @property (nullable, readonly) id <MTLDevice> device;
 
 /*!
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLHeap.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLHeap.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLHeap.h	2018-06-29 16:30:49.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLHeap.h	2018-07-12 11:48:45.000000000 +0200
@@ -109,8 +109,8 @@
  @discussion The requested storage and CPU cache modes must match the storage and CPU cache modes of the heap.
  @return The buffer or nil if heap is full.
  */
-- (id <MTLBuffer>)newBufferWithLength:(NSUInteger)length 
-                              options:(MTLResourceOptions)options;
+- (nullable id <MTLBuffer>)newBufferWithLength:(NSUInteger)length
+                                       options:(MTLResourceOptions)options;
 
 /*!
  @method newTextureWithDescriptor:
@@ -118,7 +118,7 @@
  @discussion The requested storage and CPU cache modes must match the storage and CPU cache modes of the heap, with the exception that the requested storage mode can be MTLStorageModeMemoryless. 
  @return The texture or nil if heap is full.
  */
-- (id <MTLTexture>)newTextureWithDescriptor:(MTLTextureDescriptor *)desc;
+- (nullable id <MTLTexture>)newTextureWithDescriptor:(MTLTextureDescriptor *)desc;
 
 /*!
  @method setPurgeabilityState:
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h	2018-06-29 16:30:49.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h	2018-07-12 11:48:45.000000000 +0200
@@ -9,6 +9,8 @@
 #import <Metal/MTLDefines.h>
 #import <Metal/MTLIndirectCommandEncoder.h>
 
+NS_ASSUME_NONNULL_BEGIN
+
 
 /*!
  @abstract
@@ -75,3 +77,5 @@
 - (id <MTLIndirectRenderCommand>)indirectRenderCommandAtIndex:(NSUInteger)commandIndex;
 
 @end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLibrary.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLibrary.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLibrary.h	2018-06-29 16:31:26.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLLibrary.h	2018-07-12 11:48:45.000000000 +0200
@@ -32,7 +32,7 @@
 MTL_EXPORT API_AVAILABLE(macos(10.11), ios(8.0))
 @interface MTLVertexAttribute : NSObject
 
-@property (nullable, readonly) NSString          *name;
+@property (readonly) NSString                    *name;
 @property (readonly) NSUInteger                   attributeIndex;
 @property (readonly) MTLDataType                  attributeType API_AVAILABLE(macos(10.11), ios(8.3));
 @property (readonly, getter=isActive) BOOL        active;
@@ -44,7 +44,7 @@
 MTL_EXPORT API_AVAILABLE(macos(10.12), ios(10.0))
 @interface MTLAttribute : NSObject
 
-@property (nullable, readonly) NSString          *name;
+@property (readonly) NSString                    *name;
 @property (readonly) NSUInteger                   attributeIndex;
 @property (readonly) MTLDataType                  attributeType;
 @property (readonly, getter=isActive) BOOL        active;
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h	2018-06-29 16:31:26.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h	2018-07-12 11:48:45.000000000 +0200
@@ -261,7 +261,7 @@
  @property label:
  @abstract The descriptor label.
  */
-@property (copy, nonatomic) NSString *label;
+@property (copy, nonatomic, nullable) NSString *label;
 
 /*!
  @property tileFunction:
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2018-06-26 06:53:54.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2018-07-08 23:11:00.000000000 +0200
@@ -503,7 +503,7 @@
     SwiftPrivate: true
   - Selector: 'memoryBarrierWithScope:'
     MethodKind: Instance
-    SwiftName: memoryBarrier(_:)
+    SwiftName: memoryBarrier(scope:)
   - Selector: 'memoryBarrierWithResources:count:'
     MethodKind: Instance
     SwiftName: __memoryBarrier(resources:count:)
@@ -897,7 +897,7 @@
     SwiftPrivate: true
   - Selector: 'memoryBarrierWithScope:afterStages:beforeStages:'
     MethodKind: Instance
-    SwiftName: memoryBarrier(_:after:before:)
+    SwiftName: memoryBarrier(scope:after:before:)
   - Selector: 'memoryBarrierWithResources:count:afterStages:beforeStages:'
     MethodKind: Instance
     SwiftName: __memoryBarrier(resources:count:after:before:)
@@ -1358,6 +1358,40 @@
     - Selector: 'waitForFence:beforeStages:'
       SwiftName: wait(for:before:)
       MethodKind: Instance
+  - Name: MTLHeap
+    Methods:
+    - Selector: 'newBufferWithLength:options:'
+      SwiftName: makeBuffer(length:options:)
+      MethodKind: Instance
+      NullabilityOfRet: N
+    - Selector: 'newTextureWithDescriptor:'
+      SwiftName: makeTexture(descriptor:)
+      MethodKind: Instance
+      NullabilityOfRet: N
+  - Name: MTLArgumentEncoder
+    Methods:
+    - Selector: 'setArgumentBuffer:offset:'
+      MethodKind: Instance
+      Parameters:
+      - Position: 0
+        Nullability: N
+  Classes:
+  - Name: MTLArgument
+    Properties:
+    - Name: bufferStructType
+      Nullability: N
+  - Name: MTLAttribute
+    Properties:
+    - Name: name
+      Nullability: O
+  - Name: MTLVertexAttribute
+    Properties:
+    - Name: name
+      Nullability: O
+  - Name: MTLTileRenderPipelineDescriptor
+    Properties:
+    - Name: label
+      Nullability: N
   Enumerators:
   - Name: MTLPixelFormatBGRA10_XR
     SwiftName: BGRA10_XR

```