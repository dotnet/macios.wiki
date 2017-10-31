#MetalKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKTextureLoader.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKTextureLoader.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKTextureLoader.h	2017-08-05 20:16:11.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKTextureLoader.h	2017-10-14 00:29:33.000000000 -0400
@@ -167,7 +167,7 @@
  @method newTextureWithName:scaleFactor:bundle:options:completionHandler:
  @abstract Asynchronously create a Metal texture and load image data from a given texture or image 
            asset name
- @param names An array of texture asset names
+ @param name A texture or image asset name
  @param scaleFactor scale factor of the texture to retrieve from the asset catalog.  Typically the 
                     value retrieved from -[UIView contentScale] or -[NSWindow backingScaleFactor].
  @param bundle Resource bundle in which the asset is located.  Main bundle used if nil.
@@ -194,7 +194,7 @@
  @method newTextureWithName:scaleFactor:displayGamut:bundle:options:completionHandler:
  @abstract Asynchronously create a Metal texture and load image data from a given texture or image 
            asset name
- @param names An array of texture asset names
+ @param name A texture or image asset name
  @param scaleFactor Scale factor of the texture to retrieve from the asset catalog.  Typically the
                     value retrieved from -[NSWindow backingScaleFactor].
  @param displayGamut Version of the texture based upon the "Gamut" trait in Xcode.  You'd typically
@@ -239,7 +239,8 @@
  @method newTexturesWithNames:scaleFactor:bundle:options:completionHandler:
  @abstract Asynchronously create Metal textures and load image data from a given texture or image
            asset names
- @param names An array of texture asset names
+ @param names An array texture or image asset names.  If an error occurs while loading a texture,
+              the corresponding index in the returned array contain [NSNull null]
  @param scaleFactor scale factor of the texture to retrieve from the asset catalog.  Typically the
                     value retrieved from -[UIView contentScale] or -[NSWindow backingScaleFactor].
  @param bundle Resource bundle in which the assets are located.  Main bundle used if nil.
@@ -269,7 +270,8 @@
 @method newTexturesWithNames:scaleFactor:displayGamut:bundle:options:completionHandler:
 @abstract Asynchronously create Metal textures and load image data from given texture or image
           asset names
-@param names An array of texture asset names
+@param names An array texture or image asset names.  If an error occurs while loading a texture,
+             the corresponding index in the returned array contain [NSNull null]
 @param scaleFactor Scale factor of the texture to retrieve from the asset catalog.  Typically the
                    value retrieved from -[UIView contentScale] or -[NSWindow backingScaleFactor]
 @param displayGamut Version of the texture based upon the "Gamut" trait in Xcode.  You'd typically
@@ -291,7 +293,11 @@
             with the name given does not exist, it will attempt to create a texture from an
             image asset with the given name.
             This method can be used on macOS to choose between sRGB and P3 versions of a texture
-            asset depending on the gamut of the display rendered to
+            asset depending on the gamut of the display rendered to,
+            If a texture with a name fails to load, the correposding index in the returned array
+            will be set to [NSNull null].  An error will also be set.  Thus, if there is a failure
+            to load a texture with a name, other names may succesfully be loaded.  Also, a set
+            error does not necessarily mean all textures in the names array have failed to load.
 */
 - (void)newTexturesWithNames:(nonnull NSArray<NSString *> *)names
                  scaleFactor:(CGFloat)scaleFactor
@@ -348,10 +354,14 @@
 /*!
  @method newTexturesWithContentsOfURLs:options:completionHandler:
  @abstract Synchronously create an array of Metal textures and load image data from the files at URLs
- @return An array of MTLTextures of the same length and in the same order as the requested array of paths. If an error occurs while loading a texture, the corresponding array index will contain NSNull.
+ @return An array of MTLTextures of the same length and in the same order as the requested array of
+         paths.  If an error occurs while loading a texture, the corresponding array index will
+         contain [NSNull null].
  @param URLs Locations of image files from which to create the textures
  @param options Dictonary of MTKTextureLoaderOptions, which will be used for every texture loaded
- @param error Pointer to an autoreleased NSError object which will be set if an error occurred. Will be null if all of the textures are loaded successfully, or will correspond to one of the textures which failed to load.
+ @param error Pointer to an autoreleased NSError object which will be set if an error occurred.
+              Will be null if all of the textures are loaded successfully, or will correspond to
+              one of the textures which failed to load.
  */
 - (NSArray <id <MTLTexture>> * __nonnull)newTexturesWithContentsOfURLs:(nonnull NSArray <NSURL *> *)URLs
                                                                options:(nullable NSDictionary <MTKTextureLoaderOption, id> *)options
@@ -448,7 +458,7 @@
  */
 - (nullable id <MTLTexture>)newTextureWithName:(nonnull NSString *)name
                                    scaleFactor:(CGFloat)scaleFactor
-                                  displayGamut:(nullable CGColorSpaceRef)displayGamut
+                                  displayGamut:(NSDisplayGamut)displayGamut
                                         bundle:(nullable NSBundle *)bundle
                                        options:(nullable NSDictionary <MTKTextureLoaderOption, id> *)options
                                          error:(NSError *__nullable *__nullable)error NS_AVAILABLE_MAC(10_12);
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h	2017-08-05 20:16:11.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalKit.framework/Headers/MTKView.h	2017-10-14 00:29:33.000000000 -0400
@@ -157,7 +157,7 @@
 /*!
  @property autoResizeDrawable
  @abstract Controls whether to resize the drawable as the view changes size.
- @discussion If true, the size of the currentDrawable's texture, depthStencilTexture, and multisampleColorTexture will automatically resize as the view resizes.  If false, these textures will take on the size of drawableSize and drawaableSize will not change. The default value is true.
+ @discussion If true, the size of the currentDrawable's texture, depthStencilTexture, and multisampleColorTexture will automatically resize as the view resizes.  If false, these textures will take on the size of drawableSize and drawableSize will not change. The default value is true.
  */
 @property (nonatomic) BOOL autoResizeDrawable;
 

```