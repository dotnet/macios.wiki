#Metal.framework
https://github.com/xamarin/xamarin-macios/pull/7007

``` diff
diff -ruN /tmp/1499-6498/Metal.framework/Headers/MTLDevice.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h
--- /tmp/1499-6498/Metal.framework/Headers/MTLDevice.h	2019-07-02 15:23:27.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h	2019-06-28 06:35:19.000000000 -0400
@@ -175,8 +175,6 @@
 } API_AVAILABLE(macos(10.13), ios(11.0));
 
 
-
-
 /*!
  @abstract Represent a memory size and alignment in bytes.
  */
@@ -348,8 +346,6 @@
 
 
 
-
-
 /*!
  @property currentAllocatedSize
  @abstract The current size in bytes of all resources allocated by this device
@@ -680,6 +676,8 @@
 
 
 
+//Keep around to keep building
+
 
 
 
diff -ruN /tmp/1499-6498/Metal.framework/Headers/MTLIndirectCommandBuffer.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h
--- /tmp/1499-6498/Metal.framework/Headers/MTLIndirectCommandBuffer.h	2019-07-02 15:23:28.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandBuffer.h	2019-06-28 06:35:19.000000000 -0400
@@ -20,7 +20,6 @@
     MTLIndirectCommandTypeDraw                = (1 << 0),
     MTLIndirectCommandTypeDrawIndexed         = (1 << 1),
 
-    MTLIndirectCommandTypeDispatch            API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos) = (1 << 4), /* Traditional compute semantics */
     MTLIndirectCommandTypeConcurrentDispatch  API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos) = (1 << 5), /* Dispatch threadgroups with concurrent execution */
      MTLIndirectCommandTypeConcurrentDispatchThreads  API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos) = (1 << 6), /* Dispatch threads with concurrent execution */
 } API_AVAILABLE(macos(10.14), ios(12.0));
diff -ruN /tmp/1499-6498/Metal.framework/Headers/MTLIndirectCommandEncoder.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h
--- /tmp/1499-6498/Metal.framework/Headers/MTLIndirectCommandEncoder.h	2019-07-02 15:23:28.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLIndirectCommandEncoder.h	2019-06-28 06:35:19.000000000 -0400
@@ -47,10 +47,7 @@
 
 - (void)clearBarrier;
 
-- (void)setImageBlockWidth:(NSUInteger)width height:(NSUInteger)height API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, uikitformac);
 
-- (void)dispatchThreadgroups:(MTLSize)threadgroupsPerGrid
-       threadsPerThreadgroup:(MTLSize)threadsPerThreadgroup;
 - (void)reset;
 
 
diff -ruN /tmp/1499-6498/Metal.framework/Headers/MTLRenderPass.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h
--- /tmp/1499-6498/Metal.framework/Headers/MTLRenderPass.h	2019-07-02 15:23:28.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPass.h	2019-06-28 06:31:37.000000000 -0400
@@ -222,7 +222,7 @@
  @property renderTargetArrayLength:
  @abstract The number of active layers
  */
-@property (nonatomic) NSUInteger renderTargetArrayLength API_AVAILABLE(macos(10.11), ios(12.0));
+@property (nonatomic) NSUInteger renderTargetArrayLength API_AVAILABLE(macos(10.11), ios(12.0)) API_UNAVAILABLE(tvos);
 
 
 
diff -ruN /tmp/1499-6498/Metal.framework/Headers/MTLRenderPipeline.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h
--- /tmp/1499-6498/Metal.framework/Headers/MTLRenderPipeline.h	2019-07-02 15:23:28.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLRenderPipeline.h	2019-06-28 06:31:36.000000000 -0400
@@ -156,7 +156,7 @@
 @property (nonatomic) MTLPixelFormat depthAttachmentPixelFormat;
 @property (nonatomic) MTLPixelFormat stencilAttachmentPixelFormat;
 
-@property (readwrite, nonatomic) MTLPrimitiveTopologyClass inputPrimitiveTopology API_AVAILABLE(macos(10.11), ios(12.0));
+@property (readwrite, nonatomic) MTLPrimitiveTopologyClass inputPrimitiveTopology API_AVAILABLE(macos(10.11), ios(12.0)) API_UNAVAILABLE(tvos);
 
 @property (readwrite, nonatomic) MTLTessellationPartitionMode tessellationPartitionMode API_AVAILABLE(macos(10.12), ios(10.0));
 @property (readwrite, nonatomic) NSUInteger maxTessellationFactor API_AVAILABLE(macos(10.12), ios(10.0));

```