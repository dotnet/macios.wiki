#Metal.framework

##Alex

``` diff
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2019-09-19 11:08:54.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCommandBuffer.h	2019-09-27 07:02:18.000000000 -0400
@@ -288,7 +288,7 @@
  */
 - (nullable id <MTLParallelRenderCommandEncoder>)parallelRenderCommandEncoderWithDescriptor:(MTLRenderPassDescriptor *)renderPassDescriptor;
 
-- (nullable id<MTLResourceStateCommandEncoder>) resourceStateCommandEncoder API_AVAILABLE(macos(10.15), ios(13.0));
+- (nullable id<MTLResourceStateCommandEncoder>) resourceStateCommandEncoder API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
 
 /*!
  @method pushDebugGroup:
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2019-09-19 11:08:54.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2019-09-27 07:02:25.000000000 -0400
@@ -177,10 +177,10 @@
  @enum MTLSparseTextureRegionAlignmentMode
  @abstract MTLSparseTextureRegionAlignmentMode determines type of alignment used when converting from pixel region to tile region.
  */
-typedef NS_OPTIONS(NSUInteger, MTLSparseTextureRegionAlignmentMode)
+typedef NS_ENUM(NSUInteger, MTLSparseTextureRegionAlignmentMode)
 {
     MTLSparseTextureRegionAlignmentModeOutward   = 0,
-    MTLSparseTextureRegionAlignmentModeInward = 0x1,
+    MTLSparseTextureRegionAlignmentModeInward    = 1,
 } API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
 
 /*!
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStateCommandEncoder.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStateCommandEncoder.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStateCommandEncoder.h	2019-09-19 11:08:48.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResourceStateCommandEncoder.h	2019-09-27 07:02:25.000000000 -0400
@@ -24,20 +24,21 @@
  @enum MTLSparseTextureMappingMode
  @abstract Type of mapping operation for sparse texture
  */
-typedef NS_OPTIONS(NSUInteger, MTLSparseTextureMappingMode)
+typedef NS_ENUM(NSUInteger, MTLSparseTextureMappingMode)
 {
-    MTLSparseTextureMappingModeMap= 0,
-    MTLSparseTextureMappingModeUnmap = 0x1,
+    MTLSparseTextureMappingModeMap   = 0,
+    MTLSparseTextureMappingModeUnmap = 1,
 } API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst);
 
 /*!
  @enum MTLMapIndirectArguments
- @abstract Structure describing indirect mapping region.
- Correct layout of indirect mapping buffer:
- 
- uint32_t numMappings;
- MTLMapIndirectArguments mappings[numMappings];
+ @abstract Structure describing indirect mapping region. This structure is used to populate a buffer for the method  'MTLResourceStateCommandEncoder updateTextureMapping:indirectBuffer:indirectBufferOffset:'
+ @discussion The correct data format for the buffer used in 'MTLResourceStateCommandEncoder updateTextureMapping:indirectBuffer:indirectBufferOffset: is the following:
  
+ struct MTLMapIndirectBufferFormat{
+     uint32_t numMappings;
+     MTLMapIndirectArguments mappings[numMappings];
+ }
  */
 typedef struct {
     uint32_t regionOriginX;
@@ -77,24 +78,12 @@
 
 /*!
  @method updateTextureMapping:indirectBuffer:indirectBufferOffset:
- @abstract Updates mapping for given sparse texture. Updates are driven via a MTLBuffer with the structure format defined by MTLMapIndirectBufferFormat:
- @TODO: Should we expose these in the header for CPU generation?
-  struct {
-      uint32_t regionOriginX;
-      uint32_t regionOriginY;
-      uint32_t regionOriginZ;
-      uint32_t regionSizeWidth;
-      uint32_t regionSizeHeight;
-      uint32_t regionSizeDepth;
-      uint32_t mipMapLevel;
-      uint32_t sliceId;
-  } MTLMapIndirectArguments;
-  
+ @abstract Updates mapping for given sparse texture. Updates are driven via a MTLBuffer with the structure format defined by MTLMapIndirectBufferFormat.
+ 
   struct MTLMapIndirectBufferFormat{
       uint32_t numMappings;
       MTLMapIndirectArguments mappings[numMappings]; 
   }
-
  */
 -(void) updateTextureMapping:(id<MTLTexture>) texture
                         mode:(const MTLSparseTextureMappingMode)mode
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2019-08-17 00:14:21.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Metal.framework/Headers/Metal.apinotes	2019-09-21 22:49:55.000000000 -0400
@@ -484,6 +484,9 @@
   - Selector: 'computeCommandEncoderWithDispatchType:'
     SwiftName: makeComputeCommandEncoder(dispatchType:)
     MethodKind: Instance
+  - Selector: 'resourceStateCommandEncoder'
+    SwiftName: makeResourceStateCommandEncoder()
+    MethodKind: Instance
   - Selector: 'parallelRenderCommandEncoderWithDescriptor:'
     SwiftName: makeParallelRenderCommandEncoder(descriptor:)
     MethodKind: Instance

```
