#MetalKit.framework

``` diff
diff -ruN /tmp/64254-22290/MetalKit.framework/Headers/MTKModel.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKModel.h
--- /tmp/64254-22290/MetalKit.framework/Headers/MTKModel.h	2019-06-05 16:03:01.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKModel.h	2019-06-01 13:41:53.000000000 -0700
@@ -21,11 +21,11 @@
 /*!
  @constant MTKModelErrorDomain
  */
-MTK_EXTERN MTKModelError __nonnull const MTKModelErrorDomain API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+MTK_EXTERN MTKModelError __nonnull const MTKModelErrorDomain NS_AVAILABLE(10_11, 9_0);
 /*!
  @constant MTKModelErrorKey
  */
-MTK_EXTERN MTKModelError __nonnull const MTKModelErrorKey API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+MTK_EXTERN MTKModelError __nonnull const MTKModelErrorKey NS_AVAILABLE(10_11, 9_0);
 
 
 /*!
@@ -260,40 +260,40 @@
  @abstract Partially converts a Metal vertex descriptor to a Model I/O vertex descriptor
  @discussion This method can only set vertex format, offset, bufferIndex, and stride information in the produced Model I/O vertex descriptor.  It does not add any semantic information such at attributes names.  Names must be set in the returned Model I/O vertex descriptor before it can be applied to a a Model I/O mesh.
  */
-MTK_EXTERN MDLVertexDescriptor* __nonnull MTKModelIOVertexDescriptorFromMetal(MTLVertexDescriptor* __nonnull metalDescriptor) API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+MTK_EXTERN MDLVertexDescriptor* __nonnull MTKModelIOVertexDescriptorFromMetal(MTLVertexDescriptor* __nonnull metalDescriptor) NS_AVAILABLE(10_11, 9_0);
 
 /*!
  @function MTKModelIOVertexDescriptorFromMetalWithError
  @abstract Partially converts a Metal vertex descriptor to a Model I/O vertex descriptor
  @discussion This method can only set vertex format, offset, bufferIndex, and stride information in the produced Model I/O vertex descriptor.  It does not add any semantic information such at attributes names.  Names must be set in the returned Model I/O vertex descriptor before it can be applied to a a Model I/O mesh. If error is nonnull, and the conversion cannot be made, it will be set.
  */
-MTK_EXTERN MDLVertexDescriptor* __nonnull MTKModelIOVertexDescriptorFromMetalWithError(MTLVertexDescriptor* __nonnull metalDescriptor, NSError * __nullable * __nullable error) API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+MTK_EXTERN MDLVertexDescriptor* __nonnull MTKModelIOVertexDescriptorFromMetalWithError(MTLVertexDescriptor* __nonnull metalDescriptor, NSError * __nullable * __nullable error) NS_AVAILABLE(10_12, 10_0);
 
 /*!
  @function MTKMetalVertexDescriptorFromModelIO
  @abstract Partially converts a Model I/O vertex descriptor to a Metal vertex descriptor
  @discussion This method can only set vertex format, offset, bufferIndex, and stride information in the produced Metal vertex descriptor. It simply copies attributes 1 for 1. Thus attributes in the given Model I/O vertex descriptor must be arranged in the correct order for the resulting descriptor to properly map mesh data to vertex shader inputs.  Layout stepFunction and stepRates for the resulting MTLVertexDescriptor must also be set by application.
  */
-MTK_EXTERN MTLVertexDescriptor* __nullable MTKMetalVertexDescriptorFromModelIO(MDLVertexDescriptor* __nonnull modelIODescriptor) API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+MTK_EXTERN MTLVertexDescriptor* __nullable MTKMetalVertexDescriptorFromModelIO(MDLVertexDescriptor* __nonnull modelIODescriptor) NS_AVAILABLE(10_11, 9_0);
 
 /*!
  @function MTKMetalVertexDescriptorFromModelIOWithError
  @abstract Partially converts a Model I/O vertex descriptor to a Metal vertex descriptor
  @discussion This method can only set vertex format, offset, bufferIndex, and stride information in the produced Metal vertex descriptor. It simply copies attributes 1 for 1. Thus attributes in the given Model I/O vertex descriptor must be arranged in the correct order for the resulting descriptor to properly map mesh data to vertex shader inputs.  Layout stepFunction and stepRates for the resulting MTLVertexDescriptor must also be set by application.  If error is nonnull, and the conversion cannot be made, it will be set.
  */
-MTK_EXTERN MTLVertexDescriptor* __nullable MTKMetalVertexDescriptorFromModelIOWithError(MDLVertexDescriptor* __nonnull modelIODescriptor, NSError * __nullable * __nullable error) API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+MTK_EXTERN MTLVertexDescriptor* __nullable MTKMetalVertexDescriptorFromModelIOWithError(MDLVertexDescriptor* __nonnull modelIODescriptor, NSError * __nullable * __nullable error) NS_AVAILABLE(10_12, 10_0);
 
 /*!
  @function MTKModelIOVertexFormatFromMetal
  @abstract Converts a Metal vertex format to a Model I/O vertex format
  @return A Model I/O vertexformat correspoinding to the given Metal vertex format.  Returns MDLVertexFormatInvalid if no matching Model I/O vertex format exists.
  */
-MTK_EXTERN MDLVertexFormat MTKModelIOVertexFormatFromMetal(MTLVertexFormat vertexFormat) API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+MTK_EXTERN MDLVertexFormat MTKModelIOVertexFormatFromMetal(MTLVertexFormat vertexFormat) NS_AVAILABLE(10_11, 9_0);
 
 /*!
 @function MTKMetalVertexFormatFromModelIO
 @abstract Converts a Model I/O vertex format to a Metal vertex format
 @return A Metal vertexformat correspoinding to the given Model I/O vertex format.  Returns MTLVertexFormatInvalid if no matching Metal vertex format exists.
 */
-MTK_EXTERN MTLVertexFormat MTKMetalVertexFormatFromModelIO(MDLVertexFormat vertexFormat) API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+MTK_EXTERN MTLVertexFormat MTKMetalVertexFormatFromModelIO(MDLVertexFormat vertexFormat) NS_AVAILABLE(10_11, 9_0);
 
diff -ruN /tmp/64254-22290/MetalKit.framework/Headers/MTKTextureLoader.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKTextureLoader.h
--- /tmp/64254-22290/MetalKit.framework/Headers/MTKTextureLoader.h	2019-06-05 16:03:01.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKTextureLoader.h	2019-06-01 22:39:37.000000000 -0700
@@ -24,11 +24,11 @@
 /*!
  @constant MTKTextureLoaderErrorDomain
  */
-MTK_EXTERN MTKTextureLoaderError __nonnull const MTKTextureLoaderErrorDomain API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+MTK_EXTERN MTKTextureLoaderError __nonnull const MTKTextureLoaderErrorDomain NS_AVAILABLE(10_11, 9_0);
 /*!
  @constant MTKTextureLoaderErrorKey
  */
-MTK_EXTERN MTKTextureLoaderError __nonnull const MTKTextureLoaderErrorKey API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+MTK_EXTERN MTKTextureLoaderError __nonnull const MTKTextureLoaderErrorKey NS_AVAILABLE(10_11, 9_0);
 
 /*!
  @group MTKTextureLoaderOptions
@@ -41,42 +41,42 @@
  @abstract Identifier to be used in an options NSDictionary with a boolean NSNumber specifying whether to allocate memory for mipmaps when creating the texture
  @discussion If the boolean value specified with this string is true, the resulting Metal texture will have been created with mipmaps whose contents are undefined. It is the responsibility of the caller to fill out the contents of the mipmap data unless MTLTextureLoaderOptionGenerateMipmaps is specified. If the file being loaded contains data for mipmaps (such as in a PVR or KTX file) this option does not need to be specified. In those cases the mipmap memory will be allocated and the image data loaded.
  */
-MTK_EXTERN MTKTextureLoaderOption __nonnull const MTKTextureLoaderOptionAllocateMipmaps API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+MTK_EXTERN MTKTextureLoaderOption __nonnull const MTKTextureLoaderOptionAllocateMipmaps NS_AVAILABLE(10_11, 9_0);
 
 /*!
  @constant MTKTextureLoaderOptionGenerateMipmaps
  @abstract Identifier to be used in an options NSDictionary with a boolean NSNumber specifying whether to generate mipmaps when creating the texture
  @discussion If the boolean value specified with this string is true, the resulting Metal texture will be created with mipmaps. If the file being loaded contains data for mipmaps (such as in a PVR or KTX file), specifying this option will overwrite the existing mipmap data in the loaded texture. This option can only be used if the pixel format of the texture is color filterable and color renderable. This option implies MTKTextureLoaderOptionAllocateMipmaps. Specifying this option will cause the MTKTextureLoader to submit work to the GPU on behalf of the caller.
  */
-MTK_EXTERN MTKTextureLoaderOption __nonnull const MTKTextureLoaderOptionGenerateMipmaps API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+MTK_EXTERN MTKTextureLoaderOption __nonnull const MTKTextureLoaderOptionGenerateMipmaps NS_AVAILABLE(10_12, 10_0);
 
 /*!
  @constant MTKTextureLoaderOptionSRGB
  @abstract Identifier to be used in an options NSDictionary with a boolean NSNumber specifying whether to create the texture with an sRGB (gamma corrected) pixel format
  @discussion If the boolean value specified with this string is true, the texture will be created with an sRGB pixel format regardless of whether the image file specifies that the data has already been gamma corrected. Likewise, if false, the texture will be created with a non-sRGB pixel format regardless of whether the image file specifies that the data has been gamma corrected. To use the sRGB information specified in the file, do not specify this in the options dictionary.
  */
-MTK_EXTERN MTKTextureLoaderOption __nonnull const MTKTextureLoaderOptionSRGB API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+MTK_EXTERN MTKTextureLoaderOption __nonnull const MTKTextureLoaderOptionSRGB NS_AVAILABLE(10_11, 9_0);
 
 /*!
  @constant MTKTextureLoaderOptionTextureUsage
  @abstract Identifier to be used with an NSNumber specifying the MTLTextureUsage flags
  @discussion The resulting Metal texture will be created with the MTLTextureUsage flags indicated by the NSNumber associated with this string.
  */
-MTK_EXTERN MTKTextureLoaderOption __nonnull const MTKTextureLoaderOptionTextureUsage API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+MTK_EXTERN MTKTextureLoaderOption __nonnull const MTKTextureLoaderOptionTextureUsage NS_AVAILABLE(10_11, 9_0);
 
 /*!
  @constant MTKTextureLoaderOptionTextureCPUCacheMode
  @abstract Identifier to be used with an NSNumber specifying the MTLCPUCacheMode
  @discussion The resulting Metal texture will be created with the MTLCPUCacheMode indicated by the NSNumber associated with this string.
  */
-MTK_EXTERN MTKTextureLoaderOption __nonnull const MTKTextureLoaderOptionTextureCPUCacheMode API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+MTK_EXTERN MTKTextureLoaderOption __nonnull const MTKTextureLoaderOptionTextureCPUCacheMode NS_AVAILABLE(10_11, 9_0);
 
 /*!
  @constant MTKTextureLoaderOptionTextureStorageMode
  @abstract Identifier to be used with an NSNumber specifying the MTLStorageMode
  @discussion The resulting Metal texture will be created with the MTLStorageMode indicated by the NSNumber associated with this string. If this option is omitted, the texture will be created with the default storage mode for Metal textures: MTLStorageModeShared on iOS, and MTLStorageModeManaged on OS X. Specifying this option with MTLTextureStorageModePrivate cause the MTKTextureLoader to submit work to the GPU on behalf of the caller.
  */
-MTK_EXTERN MTKTextureLoaderOption __nonnull const MTKTextureLoaderOptionTextureStorageMode API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+MTK_EXTERN MTKTextureLoaderOption __nonnull const MTKTextureLoaderOptionTextureStorageMode NS_AVAILABLE(10_12, 10_0);
 
 
 typedef NSString * MTKTextureLoaderCubeLayout NS_STRING_ENUM NS_SWIFT_NAME(MTKTextureLoader.CubeLayout);
@@ -86,14 +86,14 @@
  * @abstract Identifier to be used in an options NSDictionary with an MTKTextureLoaderCubeLayout NSString specifying whether to create a cubemap from a 2D image
  * @discussion The NSString value specified with this string must be one option of MTKTextureLoaderCubeLayout. If this option is omitted, the texture loader will not create cubemaps from 2D textures. This option cannot be used with PVR files, KTX files, or MDLTextures, which support cube textures directly.
  */
-MTK_EXTERN MTKTextureLoaderOption __nonnull const MTKTextureLoaderOptionCubeLayout API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+MTK_EXTERN MTKTextureLoaderOption __nonnull const MTKTextureLoaderOptionCubeLayout NS_AVAILABLE(10_12, 10_0);
 
 /*!
  * @constant MTKTextureLoaderCubeLayoutVertical
  * @abstract Identifier specifying that the texture loader will create a cube texture from six faces arranged vertically within a single 2D image
  * @discussion A texture cube will be created from six faces arranged vertically within a single 2D image. The image height must be six times the image width, with faces arranged in the following order from top to bottom: +X, -X, +Y, -Y, +Z, -Z.
  */
-MTK_EXTERN MTKTextureLoaderCubeLayout __nonnull const MTKTextureLoaderCubeLayoutVertical API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+MTK_EXTERN MTKTextureLoaderCubeLayout __nonnull const MTKTextureLoaderCubeLayoutVertical NS_AVAILABLE(10_12, 10_0);
 
 typedef NSString * MTKTextureLoaderOrigin NS_STRING_ENUM NS_SWIFT_NAME(MTKTextureLoader.Origin);
 
@@ -102,32 +102,32 @@
  * @abstract Identifier to be used in an options NSDictionary with an MTKTextureLoaderOrigin NSString specifying whether to flip textures vertically
  * @discussion The NSString value specified with this string must be one option of MTKTextureLoaderOrigin. If this option is omitted, the texture loader will not flip loaded textures. This option cannot be used with block-compressed texture formats, and can only be used with 2D, 2D array, and cube map textures. Each mipmap level and slice of a texture will be flipped.
  */
-MTK_EXTERN MTKTextureLoaderOption __nonnull const MTKTextureLoaderOptionOrigin API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+MTK_EXTERN MTKTextureLoaderOption __nonnull const MTKTextureLoaderOptionOrigin NS_AVAILABLE(10_12, 10_0);
 
 /*!
  @constant MTKTextureLoaderOriginTopLeft
  @abstract Identifier specifying that the texture loader should flip textures whose origin is in the bottom-left corner
  @discussion The texture will be flipped vertically if metadata in the file being loaded indicates that the source data starts with the bottom-left corner of the texture.
  */
-MTK_EXTERN MTKTextureLoaderOrigin __nonnull const MTKTextureLoaderOriginTopLeft API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+MTK_EXTERN MTKTextureLoaderOrigin __nonnull const MTKTextureLoaderOriginTopLeft NS_AVAILABLE(10_12, 10_0);
 
 /*!
  @constant MTKTextureLoaderOriginBottomLeft
  @abstract Identifier specifying that the texture loader should flip textures whose origin is in the top-left corner
  @discussion The texture will be flipped vertically if metadata in the file being loaded indicates that the source data starts with the top-left corner of the texture.
  */
-MTK_EXTERN MTKTextureLoaderOrigin __nonnull const MTKTextureLoaderOriginBottomLeft API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+MTK_EXTERN MTKTextureLoaderOrigin __nonnull const MTKTextureLoaderOriginBottomLeft NS_AVAILABLE(10_12, 10_0);
 
 /*!
  @constant MTKTextureLoaderOriginFlippedVertically
  @abstract Identifier specifying that the texture loader should always flip textures
  @discussion The texture will be flipped vertically regardless of any metadata in the file indicating the placement of the origin in the source data
  */
-MTK_EXTERN MTKTextureLoaderOrigin __nonnull const MTKTextureLoaderOriginFlippedVertically API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+MTK_EXTERN MTKTextureLoaderOrigin __nonnull const MTKTextureLoaderOriginFlippedVertically NS_AVAILABLE(10_12, 10_0);
 
 typedef void (^MTKTextureLoaderCallback) (id <MTLTexture> __nullable texture, NSError * __nullable error) NS_SWIFT_NAME(MTKTextureLoader.Callback);
 
-typedef void (^MTKTextureLoaderArrayCallback) (NSArray<id <MTLTexture>> * __nonnull textures, NSError * __nullable error) NS_SWIFT_NAME(MTKTextureLoader.ArrayCallback) API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+typedef void (^MTKTextureLoaderArrayCallback) (NSArray<id <MTLTexture>> * __nonnull textures, NSError * __nullable error) NS_SWIFT_NAME(MTKTextureLoader.ArrayCallback) NS_AVAILABLE(10_12, 10_0);
 
 /*!
  @class MTKTextureLoader
@@ -187,7 +187,7 @@
                scaleFactor:(CGFloat)scaleFactor
                     bundle:(nullable NSBundle *)bundle
                    options:(nullable NSDictionary <MTKTextureLoaderOption, id> *)options
-         completionHandler:(nonnull MTKTextureLoaderCallback)completionHandler API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+         completionHandler:(nonnull MTKTextureLoaderCallback)completionHandler NS_AVAILABLE(10_12, 10_0);
 
 
 /*!
@@ -199,7 +199,7 @@
  */
 - (void)newTexturesWithContentsOfURLs:(nonnull NSArray<NSURL *> *)URLs
                               options:(nullable NSDictionary <MTKTextureLoaderOption, id> *)options
-                    completionHandler:(nonnull MTKTextureLoaderArrayCallback)completionHandler API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+                    completionHandler:(nonnull MTKTextureLoaderArrayCallback)completionHandler NS_AVAILABLE(10_12, 10_0);
 
 /*!
  @method newTexturesWithNames:scaleFactor:bundle:options:completionHandler:
@@ -230,7 +230,7 @@
                  scaleFactor:(CGFloat)scaleFactor
                       bundle:(nullable NSBundle *)bundle
                      options:(nullable NSDictionary <MTKTextureLoaderOption, id> *)options
-           completionHandler:(nonnull MTKTextureLoaderArrayCallback)completionHandler API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+           completionHandler:(nonnull MTKTextureLoaderArrayCallback)completionHandler NS_AVAILABLE(10_12, 10_0);
 
 
 /*!
@@ -264,7 +264,7 @@
  */
 - (void)newTextureWithMDLTexture:(nonnull MDLTexture *)texture
                          options:(nullable NSDictionary <MTKTextureLoaderOption, id> *)options
-               completionHandler:(nonnull MTKTextureLoaderCallback)completionHandler API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+               completionHandler:(nonnull MTKTextureLoaderCallback)completionHandler NS_AVAILABLE(10_12, 10_0);
 
 /*!
  @method newTextureWithContentsOfURL:options:error:
@@ -292,7 +292,7 @@
  */
 - (NSArray <id <MTLTexture>> * __nonnull)newTexturesWithContentsOfURLs:(nonnull NSArray <NSURL *> *)URLs
                                                                options:(nullable NSDictionary <MTKTextureLoaderOption, id> *)options
-                                                                 error:(NSError *__nullable *__nullable)error API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+                                                                 error:(NSError *__nullable *__nullable)error NS_AVAILABLE(10_12, 10_0);
 
 /*!
  @method newTextureWithData:options:error:
@@ -328,7 +328,7 @@
  */
 - (nullable id <MTLTexture>)newTextureWithMDLTexture:(nonnull MDLTexture *)texture
                                              options:(nullable NSDictionary <MTKTextureLoaderOption, id> *)options
-                                               error:(NSError *__nullable *__nullable)error API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+                                               error:(NSError *__nullable *__nullable)error NS_AVAILABLE(10_12, 10_0);
 
 /*!
  @method newTextursWithName:scaleFactor:bundle:options:error:
@@ -355,7 +355,7 @@
                                    scaleFactor:(CGFloat)scaleFactor
                                         bundle:(nullable NSBundle *)bundle
                                        options:(nullable NSDictionary <MTKTextureLoaderOption, id> *)options
-                                         error:(NSError *__nullable *__nullable)error API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+                                         error:(NSError *__nullable *__nullable)error NS_AVAILABLE(10_12, 10_0);
 
 
 @end
diff -ruN /tmp/64254-22290/MetalKit.framework/Headers/MTKView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h
--- /tmp/64254-22290/MetalKit.framework/Headers/MTKView.h	2019-06-05 16:03:01.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h	2019-06-01 13:39:24.000000000 -0700
@@ -11,7 +11,6 @@
 #import <UIKit/UIKit.h>
 
 #import <QuartzCore/CAMetalLayer.h>
-
 #import <Metal/Metal.h>
 
 @protocol MTKViewDelegate;
@@ -66,6 +65,21 @@
 @property (nonatomic) BOOL framebufferOnly;
 
 /*!
+ @property depthStencilAttachmentTextureUsage
+ @abstract The usage flags set on the depth attachment.
+ @discussion This property controls the texture usage flags set on the MTKView's depth-stencil attachment on creation.  This value defaults to MTLTextureUsageUnknown. The recommended value for most applications is MTLTextureUsageRenderTarget. Changing this value re-creates the depth attachment, but any data currently in the depth attachment will be lost.
+ */
+@property (nonatomic) MTLTextureUsage depthStencilAttachmentTextureUsage API_AVAILABLE(macos(10.15), ios(13.0));
+
+/*!
+ @property multisampleColorAttachmentTextureUsage
+ @abstract The texture usage flags for the multisample color attachment.
+ @discussion This property controls the texture usage flags set on the the multisample color attachment attachment.  This value defaults to MTLTextureUsageUnknown. The recommended value for most applications is MTLTextureUsageRenderTarget. Changing this value re-creates the multisample color attachment, but any data currently in the multisample color attachment will be lost.
+ */
+@property (nonatomic) MTLTextureUsage multisampleColorAttachmentTextureUsage API_AVAILABLE(macos(10.15), ios(13.0));
+
+
+/*!
  @property presentsWithTransaction
  @abstract If the layer should be presented synchronously
  @discussion Defaults to NO. When NO, changes to the layer's render buffer appear on-screen asynchronously to normal layer updates. When YES, changes to the MTL content are sent to the screen via the standard CATransaction mechanisms.
@@ -168,6 +182,21 @@
  */
 @property (nonatomic) CGSize drawableSize;
 
+
+/*!
+ @property preferredDrawableSize
+ @abstract The preferred drawable size reported by the backing NSView to match a NSView's native resolution.
+ @discussion this value can be observed via key-value observation to determine if the current native drawable size has changed.
+ */
+@property (nonatomic, readonly) CGSize preferredDrawableSize API_AVAILABLE(macos(10.15));
+
+/*!
+ @property preferredDevice
+ @abstract The preferred device is updated per-frame by the system in order to identify the most efficient GPU for presentation (e.g. the one being used for compositing).
+ @discussion This value is determined by the underlying CAMetalLayer and this property is a convenience accessor for it.
+ */
+@property(nullable, readonly) id<MTLDevice> preferredDevice API_AVAILABLE(macos(10.15), ios(13.0));
+
 /*!
  @property paused
  @abstract Controls whether the draw methods should countinue at preferredFramesPerSecond

```