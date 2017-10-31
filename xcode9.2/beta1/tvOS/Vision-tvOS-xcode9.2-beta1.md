#Vision.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNImageRegistrationRequest.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNImageRegistrationRequest.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNImageRegistrationRequest.h	2017-08-05 02:14:03.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNImageRegistrationRequest.h	2017-10-25 23:21:22.000000000 -0400
@@ -37,6 +37,7 @@
 	@brief An image registration request that will calculate a homographic transformation for morphing a "floating" image onto an unchanging "reference" image.
 	
 	@discussion The request is created with the targeted image acting as the floating image. Processing the request will calculate the matrix warp transform that morph the floating image onto the reference image.
+	            Note that the request will fail unless the pixel dimensions of the reference image do not exactly match the resolved region of interest of the floating image.
 */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNHomographicImageRegistrationRequest : VNImageRegistrationRequest
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h	2017-08-03 19:13:08.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h	2017-10-25 23:22:00.000000000 -0400
@@ -143,7 +143,7 @@
  @class VNRectangleObservation
  @superclass VNObservation
  @brief VNRectangleObservation is the result of a rectangle detector
- @discussion The VNRectangleObservation has a bounding box that encompasses the rectangle found in the image. The rectangle itself is defined by the four corner point properties. The rectangle can be rotated in or even out of plane. A common use case is to use the CIPerspectiveTransform filter to correct a detected rectangle to its 'flat upright' representation. All coordinates are normalized and the coordinates can be outside teh image.
+ @discussion The VNRectangleObservation has a bounding box that encompasses the rectangle found in the image. The rectangle itself is defined by the four corner point properties. The rectangle can be rotated in or even out of plane. A common use case is to use the CIPerspectiveTransform filter to correct a detected rectangle to its 'flat upright' representation. All coordinates are normalized and the coordinates can be outside the image.
 
  */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h	2017-08-05 01:09:32.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h	2017-10-26 00:18:17.000000000 -0400
@@ -28,7 +28,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /*!
- @brief Options keys passed into the VNImageRequestHandler creations or requests that take an auxilary image. These are options that either describe specific properties of an image like the VNImageOptionCameraIntrinsics or how an image needs to be handled like the VNImageOptionCIContext.
+ @brief Options keys passed into the VNImageRequestHandler creations or requests that take an auxiliary image. These are options that either describe specific properties of an image like the VNImageOptionCameraIntrinsics or how an image needs to be handled like the VNImageOptionCIContext.
 */
 typedef NSString * VNImageOption NS_STRING_ENUM;
 
@@ -81,8 +81,8 @@
  @brief initWithCVPixelBuffer:options creates a VNImageRequestHandler to be used for performing requests against the image passed in as buffer.
  
  @param pixelBuffer A CVPixelBuffer containing the image to be used for performing the requests. The content of the buffer cannot be modified for the lifetime of the VNImageRequestHandler.
- @param orientation The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
- @param options A dictionary with options specifying auxilary information for the buffer/image like VNImageOptionCameraIntrinsics
+ @param orientation The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+ @param options A dictionary with options specifying auxiliary information for the buffer/image like VNImageOptionCameraIntrinsics
  */
 - (instancetype)initWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
 
@@ -100,8 +100,8 @@
  @brief initWithCGImage:options creates a VNImageRequestHandler to be used for performing requests against the image passed in as a CGImageRef.
  
  @param image A CGImageRef containing the image to be used for performing the requests. The content of the image cannot be modified.
- @param orientation The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
- @param options A dictionary with options specifying auxilary information for the buffer/image like VNImageOptionCameraIntrinsics
+ @param orientation The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+ @param options A dictionary with options specifying auxiliary information for the buffer/image like VNImageOptionCameraIntrinsics
 
  */
 - (instancetype)initWithCGImage:(CGImageRef)image orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
@@ -111,7 +111,7 @@
  @brief initWithCIImage:options creates a VNImageRequestHandler to be used for performing requests against the image passed in as a CIImage.
  
  @param image A CIImage containing the image to be used for performing the requests. The content of the image cannot be modified.
- @param options A dictionary with options specifying auxilary information for the buffer/image like VNImageOptionCameraIntrinsics
+ @param options A dictionary with options specifying auxiliary information for the buffer/image like VNImageOptionCameraIntrinsics
  
  
  @note:  Request results may not be accurate in simulator due to CI's inability to render certain pixel formats in the simulator. The orientation of the original image should be applied for instance by using imageByApplyingOrientation or use the initWithCIImage:options:orientation API.
@@ -123,8 +123,8 @@
  @brief initWithCIImage:options:orientation creates a VNImageRequestHandler to be used for performing requests against the image passed in as a CIImage.
  
  @param image A CIImage containing the image to be used for performing the requests. The content of the image cannot be modified.
- @param orientation The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
- @param options A dictionary with options specifying auxilary information for the buffer/image like VNImageOptionCameraIntrinsics
+ @param orientation The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+ @param options A dictionary with options specifying auxiliary information for the buffer/image like VNImageOptionCameraIntrinsics
 
  
  @note:  Request results may not be accurate in simulator due to CI's inability to render certain pixel formats in the simulator
@@ -136,7 +136,7 @@
  @brief initWithURL:options creates a VNImageRequestHandler to be used for performing requests against an image specified by it's URL
  
  @param imageURL A URL pointing at an image to be used for performing the requests. The image has to be in a format that is supported by ImageIO. The content of the image cannot be modified.
- @param options A dictionary with options specifying auxilary information for the buffer/image like VNImageOptionCameraIntrinsics
+ @param options A dictionary with options specifying auxiliary information for the buffer/image like VNImageOptionCameraIntrinsics
  
  @note:  Request results may not be accurate in simulator due to CI's inability to render certain pixel formats in the simulator
  */
@@ -147,8 +147,8 @@
  @brief initWithURL:options creates a VNImageRequestHandler to be used for performing requests against an image specified by it's URL
  
  @param imageURL A URL pointing at an image to be used for performing the requests. The image has to be in a format that is supported by ImageIO. The content of the image cannot be modified.
- @param orientation The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
- @param options A dictionary with options specifying auxilary information for the buffer/image like VNImageOptionCameraIntrinsics
+ @param orientation The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+ @param options A dictionary with options specifying auxiliary information for the buffer/image like VNImageOptionCameraIntrinsics
 
  @note:  Request results may not be accurate in simulator due to CI's inability to render certain pixel formats in the simulator
  */
@@ -159,7 +159,7 @@
  @brief initWithData:options creates a VNImageRequestHandler to be used for performing requests against an image contained in an NSData object.
  
  @param imageData An NSData object containing the content of the image to be used for performing the requests. See CIImage imageWithData for supported format. The content of the image cannot be modified.
- @param options A dictionary with options specifying auxilary information for the buffer/image like VNImageOptionCameraIntrinsics
+ @param options A dictionary with options specifying auxiliary information for the buffer/image like VNImageOptionCameraIntrinsics
  
  @note:  Request results may not be accurate in simulator due to CI's inability to render certain pixel formats in the simulator
  
@@ -171,8 +171,8 @@
  @brief initWithData:options creates a VNImageRequestHandler to be used for performing requests against an image contained in an NSData object.
  
  @param imageData An NSData object containing the content of the image to be used for performing the requests. See CIImage imageWithData for supported format. The content of the image cannot be modified.
- @param orientation The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
- @param options A dictionary with options specifying auxilary information for the buffer/image like VNImageOptionCameraIntrinsics
+ @param orientation The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+ @param options A dictionary with options specifying auxiliary information for the buffer/image like VNImageOptionCameraIntrinsics
 
  @note:  Request results may not be accurate in simulator due to CI's inability to render certain pixel formats in the simulator
  
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h	2017-08-03 19:13:08.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h	2017-10-15 20:13:07.000000000 -0400
@@ -35,7 +35,7 @@
 	@brief Create a new request that targets an image in a pixel buffer.
 	
 	@param	pixelBuffer			The pixel buffer containing the targeted image.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 */
 - (instancetype) initWithTargetedCVPixelBuffer:(CVPixelBufferRef)pixelBuffer options:(NSDictionary<VNImageOption, id> *)options;
 
@@ -44,7 +44,7 @@
 	@brief Create a new request that targets an image in a pixel buffer.
 	
 	@param	pixelBuffer			The pixel buffer containing the targeted image.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 	@param	completionHandler	The block that is invoked when the request has been performed.
 */
 - (instancetype) initWithTargetedCVPixelBuffer:(CVPixelBufferRef)pixelBuffer options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
@@ -54,8 +54,8 @@
 	@brief Create a new request that targets an image in a pixel buffer.
 	
 	@param	pixelBuffer			The pixel buffer containing the targeted image.
-	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 */
 - (instancetype) initWithTargetedCVPixelBuffer:(CVPixelBufferRef)pixelBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
 
@@ -64,8 +64,8 @@
 	@brief Create a new request that targets an image in a pixel buffer.
 	
 	@param	pixelBuffer			The pixel buffer containing the targeted image.
-	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 	@param	completionHandler	The block that is invoked when the request has been performed.
 */
 - (instancetype) initWithTargetedCVPixelBuffer:(CVPixelBufferRef)pixelBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
@@ -80,7 +80,7 @@
 	@brief Create a new request with a targeted CGImage.
 	
 	@param	cgImage				The CGImageRef of the targeted image.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 */
 - (instancetype) initWithTargetedCGImage:(CGImageRef)cgImage options:(NSDictionary<VNImageOption, id> *)options;
 
@@ -89,7 +89,7 @@
 	@brief Create a new request with a targeted CGImage.
 	
 	@param	cgImage				The CGImageRef of the targeted image.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 	@param	completionHandler	The block that is invoked when the request has been performed.
 */
 - (instancetype) initWithTargetedCGImage:(CGImageRef)cgImage options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
@@ -99,8 +99,8 @@
 	@brief Create a new request with a targeted CGImage.
 	
 	@param	cgImage				The CGImageRef of the targeted image.
-	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 */
 - (instancetype) initWithTargetedCGImage:(CGImageRef)cgImage orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
 
@@ -109,8 +109,8 @@
 	@brief Create a new request with a targeted CGImage.
 	
 	@param	cgImage				The CGImageRef of the targeted image.
-	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 	@param	completionHandler	The block that is invoked when the request has been performed.
 */
 - (instancetype) initWithTargetedCGImage:(CGImageRef)cgImage orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
@@ -125,7 +125,7 @@
 	@brief Create a new request with a targeted CIImage.
 	
 	@param	ciImage				The CIImage of the targeted image.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 */
 - (instancetype) initWithTargetedCIImage:(CIImage *)ciImage options:(NSDictionary<VNImageOption, id> *)options;
 
@@ -134,7 +134,7 @@
 	@brief Create a new request with a targeted CIImage.
 	
 	@param	ciImage				The CIImage of the targeted image.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 	@param	completionHandler	The block that is invoked when the request has been performed.
 */
 - (instancetype) initWithTargetedCIImage:(CIImage *)ciImage options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
@@ -144,8 +144,8 @@
 	@brief Create a new request with a targeted CIImage.
 	
 	@param	ciImage				The CIImage of the targeted image.
-	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 */
 - (instancetype) initWithTargetedCIImage:(CIImage *)ciImage orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
 
@@ -154,8 +154,8 @@
 	@brief Create a new request with a targeted CIImage.
 	
 	@param	ciImage				The CIImage of the targeted image.
-	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 	@param	completionHandler	The block that is invoked when the request has been performed.
 */
 - (instancetype) initWithTargetedCIImage:(CIImage *)ciImage orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
@@ -170,7 +170,7 @@
 	@brief Create a new request with a targeted image URL.
 	
 	@param	imageURL			The URL of the targeted image.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 */
 - (instancetype) initWithTargetedImageURL:(NSURL *)imageURL options:(NSDictionary<VNImageOption, id> *)options;
 
@@ -179,7 +179,7 @@
 	@brief Create a new request with a targeted image URL.
 	
 	@param	imageURL			The URL of the targeted image.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 	@param	completionHandler	The block that is invoked when the request has been performed.
 */
 - (instancetype) initWithTargetedImageURL:(NSURL *)imageURL options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
@@ -189,8 +189,8 @@
 	@brief Create a new request with a targeted image URL.
 	
 	@param	imageURL			The URL of the targeted image.
-	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 */
 - (instancetype) initWithTargetedImageURL:(NSURL *)imageURL orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
 
@@ -199,8 +199,8 @@
 	@brief Create a new request with a targeted image URL.
 	
 	@param	imageURL			The URL of the targeted image.
-	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 	@param	completionHandler	The block that is invoked when the request has been performed.
 */
 - (instancetype) initWithTargetedImageURL:(NSURL *)imageURL orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
@@ -215,7 +215,7 @@
 	@brief Create a new request with a targeted image data.
 	
 	@param imageData			The data of the targeted image.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 */
 - (instancetype) initWithTargetedImageData:(NSData *)imageData options:(NSDictionary<VNImageOption, id> *)options;
 
@@ -224,7 +224,7 @@
 	@brief Create a new request with a targeted image data.
 	
 	@param imageData			The data of the targeted image.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 	@param	completionHandler	The block that is invoked when the request has been performed.
 */
 - (instancetype) initWithTargetedImageData:(NSData *)imageData options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
@@ -234,8 +234,8 @@
 	@brief Create a new request with a targeted image data.
 	
 	@param imageData			The data of the targeted image.
-	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 */
 - (instancetype) initWithTargetedImageData:(NSData *)imageData orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
 
@@ -244,8 +244,8 @@
 	@brief Create a new request with a targeted image data.
 	
 	@param imageData			The data of the targeted image.
-	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
-	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This supersedes every other orientation information.
+	@param	options				A dictionary with options specifying auxiliary information for the image.
 	@param	completionHandler	The block that is invoked when the request has been performed.
 */
 - (instancetype) initWithTargetedImageData:(NSData *)imageData orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;

```