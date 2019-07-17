#MPSRayIntersector.framework

``` diff
diff -ruN /tmp/25765-3964/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSSVGF.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSSVGF.h
--- /tmp/25765-3964/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSSVGF.h	2019-07-17 15:22:35.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSRayIntersector.framework/Headers/MPSSVGF.h	2019-07-11 10:33:41.000000000 -0400
@@ -722,43 +722,12 @@
 @property (nonatomic) NSUInteger bilateralFilterIterations;
 
 /**
- * @brief Source image to denoiser
- */
-@property (nonatomic, retain) id <MTLTexture> _Nullable sourceTexture;
-
-/**
- * @brief Optional second source image to denoise
- */
-@property (nonatomic, retain) id <MTLTexture> _Nullable sourceTexture2;
-
-/**
- * @brief Motion vector texture describing how much each texel has moved, in texels, since the previous
- * frame. See the MPSSVGF object for more details.
- */
-@property (nonatomic, retain) id <MTLTexture> _Nullable motionVectorTexture;
-
-/**
- * @brief Texture containing linear depth in the X component and signed normals in the YZW components.
- * See the MPSSVGF object for more details.
- */
-@property (nonatomic, retain) id <MTLTexture> _Nullable depthNormalTexture;
-
-/**
- * @brief Depth/normal texture from the previous frame. See the MPSSVGF object for more details.
- */
-@property (nonatomic, retain) id <MTLTexture> _Nullable previousDepthNormalTexture;
-
-/**
- * @brief Denoised output image. This image will be valid after a call to encodeToCommandBuffer: and
- * before the next call to encodeToCommandBuffer:.
- */
-@property (nonatomic, readonly) id <MTLTexture> _Nullable destinationTexture;
-
-/**
- * @brief Denoised second output image, if there is a second source image. This image will be valid after
- * a call to encodeToCommandBuffer: and before the next call to encodeToCommandBuffer:.
+ * @brief Initialize the MPSSVGFDenoiser object
+ *
+ * @parameter device The Metal device to use for denoising
  */
-@property (nonatomic, readonly) id <MTLTexture> _Nullable destinationTexture2;
+- (nonnull instancetype)initWithDevice:(nonnull id <MTLDevice>)device
+    MPS_SWIFT_NAME(init(device:));
 
 /**
  * @brief Initialize the MPSSVGFDenoiser object
@@ -789,24 +758,73 @@
 /**
  * @brief Encode denoising kernels to a command buffer
  *
- * @discussion Simultaneously removes noise from the textures assigned to the sourceTexture and
- * (optional) sourceTexture2 properties, using the additional data in the textures assigned to the
- * motionVectorTexture, depthNormalTexture, and previousDepthNormalTexture properties. Returns
- * the result through the destinationTexture and destinationTexture2 properties. The destination
- * textures will be valid until the next call to encodeToCommandBuffer:. After calling this method,
- * the texture assigned to the depthNormalTexture property should be assigned to the
- * previousDepthNormalTexture property. This method will also update an internally managed temporal
- * history to aid the denoising process. To reset this history, call the clearTemporalHistory method.
- * This method will allocate and return several textures from and to the texture allocator the
- * MPSSVGFDenoiser was initialized with. The number of iterations of the bilateral filter is controlled
- * by the bilateralFilterIterations property. Larger numbers of iterations will improve the quality
- * but reduce performance. To configure other parameters of the denoising process, modify the properties
- * of the MPSSVGF object the MPSSVGFDenoiser was initialized with.
+ * @discussion Removes noise from the source texture, using the additional data in the motion vector,
+ * depth/normal, and previous depth/normal textures. Returns the resulting texture. The depth/normal
+ * texture should be provided as the previous depth/normal texture for the next call to this method.
+ * This method will also update an internally managed temporal history to aid the denoising process.
+ * To reset this history, call the clearTemporalHistory method. This method will allocate and return
+ * several textures from and to the texture allocator the MPSSVGFDenoiser was initialized with. The
+ * number of iterations of the bilateral filter is controlled by the bilateralFilterIterations property.
+ * Larger numbers of iterations will improve the quality but reduce performance. To configure other
+ * parameters of the denoising process, modify the properties of the MPSSVGF object the
+ * MPSSVGFDenoiser was initialized with.
+ *
+ * @parameter commandBuffer              Command buffer to encode into
+ * @parameter sourceTexture              Source image to denoiser
+ * @parameter motionVectorTexture        Motion vector texture describing how much each texel has moved,
+ *                                       in texels, since the previous frame. See the MPSSVGF object for
+ *                                       more details.
+ * @parameter depthNormalTexture         Texture containing linear depth in the X component and signed
+ *                                       normals in the YZW components. See the MPSSVGF object for more
+ *                                       details.
+ * @parameter previousDepthNormalTexture Depth/normal texture from the previous frame. See the MPSSVGF
+ *                                       object for more details.
+ */
+- (id <MTLTexture> _Nonnull)encodeToCommandBuffer:(nonnull id <MTLCommandBuffer>)commandBuffer
+                                    sourceTexture:(id <MTLTexture> _Nonnull)sourceTexture
+                              motionVectorTexture:(id <MTLTexture> _Nullable)motionVectorTexture
+                               depthNormalTexture:(id <MTLTexture> _Nonnull)depthNormalTexture
+                       previousDepthNormalTexture:(id <MTLTexture> _Nullable)previousDepthNormalTexture
+    MPS_SWIFT_NAME(encode(commandBuffer:sourceTexture:motionVectorTexture:depthNormalTexture:previousDepthNormalTexture:));
+
+/**
+ * @brief Encode denoising kernels to a command buffer
+ *
+ * @discussion Simultaneously removes noise from the source texture and optional second source texture,
+ * using the additional data in the motion vector, depth/normal, and previous depth/normal textures.
+ * Returns the result through the destination texture pointers. The depth/normal texture should be
+ * provided as the previous depth/normal texture for the next call to this method. This method will
+ * also update an internally managed temporal history to aid the denoising process. To reset this
+ * history, call the clearTemporalHistory method. This method will allocate and return several
+ * textures from and to the texture allocator the MPSSVGFDenoiser was initialized with. The number
+ * of iterations of the bilateral filter is controlled by the bilateralFilterIterations property.
+ * Larger numbers of iterations will improve the quality but reduce performance. To configure other
+ * parameters of the denoising process, modify the properties of the MPSSVGF object the
+ * MPSSVGFDenoiser was initialized with.
  *
- * @parameter commandBuffer Command buffer to encode into
+ * @parameter commandBuffer              Command buffer to encode into
+ * @parameter sourceTexture              Source image to denoiser
+ * @parameter destinationTexture         Denoised output image
+ * @parameter sourceTexture2             Optional second source image to denoise
+ * @parameter destinationTexture2        Denoised second output image, if there is a second source image
+ * @parameter motionVectorTexture        Motion vector texture describing how much each texel has moved,
+ *                                       in texels, since the previous frame. See the MPSSVGF object for
+ *                                       more details.
+ * @parameter depthNormalTexture         Texture containing linear depth in the X component and signed
+ *                                       normals in the YZW components. See the MPSSVGF object for more
+ *                                       details.
+ * @parameter previousDepthNormalTexture Depth/normal texture from the previous frame. See the MPSSVGF
+ *                                       object for more details.
  */
 - (void)encodeToCommandBuffer:(nonnull id <MTLCommandBuffer>)commandBuffer
-    MPS_SWIFT_NAME(encode(commandBuffer:));
+                sourceTexture:(id <MTLTexture> _Nonnull)sourceTexture
+           destinationTexture:(id <MTLTexture> _Nonnull * _Nonnull)destinationTexture
+               sourceTexture2:(id <MTLTexture> _Nullable)sourceTexture2
+          destinationTexture2:(id <MTLTexture> _Nonnull * _Nullable)destinationTexture2
+          motionVectorTexture:(id <MTLTexture> _Nullable)motionVectorTexture
+           depthNormalTexture:(id <MTLTexture> _Nonnull)depthNormalTexture
+   previousDepthNormalTexture:(id <MTLTexture> _Nullable)previousDepthNormalTexture
+    MPS_SWIFT_NAME(encode(commandBuffer:sourceTexture:destinationTexture:sourceTexture2:destinationTexture2:motionVectorTexture:depthNormalTexture:previousDepthNormalTexture:));
 
 @end
 

```