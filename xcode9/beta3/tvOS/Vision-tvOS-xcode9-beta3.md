#Vision.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h	2017-06-11 02:55:03.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h	2017-06-29 01:06:37.000000000 -0400
@@ -22,6 +22,8 @@
 
 #import <CoreImage/CoreImage.h>
 
+#import <ImageIO/ImageIO.h>
+
 #import <Vision/VNDefines.h>
 #import <Vision/VNRequest.h>
 
@@ -81,7 +83,7 @@
  @param orientation The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
  @param options A dictionary with options specifying auxilary information for the buffer/image like VNImageOptionCameraIntrinsics
  */
-- (instancetype)initWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer orientation:(int32_t)orientation options:(NSDictionary<VNImageOption, id> *)options;
+- (instancetype)initWithCVPixelBuffer:(CVPixelBufferRef)pixelBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
 
 /*!
  @brief initWithCGImage:options creates a VNImageRequestHandler to be used for performing requests against the image passed in as a CGImageRef.
@@ -101,7 +103,7 @@
  @param options A dictionary with options specifying auxilary information for the buffer/image like VNImageOptionCameraIntrinsics
 
  */
-- (instancetype)initWithCGImage:(CGImageRef)image orientation:(int32_t)orientation options:(NSDictionary<VNImageOption, id> *)options;
+- (instancetype)initWithCGImage:(CGImageRef)image orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
 
 
 /*!
@@ -126,7 +128,7 @@
  
  @note:  Request results may not be accurate in simulator due to CI's inability to render certain pixel formats in the simulator
  */
-- (instancetype)initWithCIImage:(CIImage *)image orientation:(int32_t)orientation options:(NSDictionary<VNImageOption, id> *)options;
+- (instancetype)initWithCIImage:(CIImage *)image orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
 
 
 /*!
@@ -149,7 +151,7 @@
 
  @note:  Request results may not be accurate in simulator due to CI's inability to render certain pixel formats in the simulator
  */
-- (instancetype)initWithURL:(NSURL *)imageURL orientation:(int32_t)orientation options:(NSDictionary<VNImageOption, id> *)options;
+- (instancetype)initWithURL:(NSURL *)imageURL orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
 
 
 /*!
@@ -174,7 +176,7 @@
  @note:  Request results may not be accurate in simulator due to CI's inability to render certain pixel formats in the simulator
  
  */
-- (instancetype)initWithData:(NSData *)imageData orientation:(int32_t)orientation options:(NSDictionary<VNImageOption, id> *)options;
+- (instancetype)initWithData:(NSData *)imageData orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
 
 
 /*!
@@ -232,7 +234,7 @@
 	
 	@param	error			On input, a pointer to an error object. If an error occurs, this pointer is set to an actual error object containing the error information. You may specify NULL for this parameter if you do not want the error information.
  */
-- (BOOL)performRequests:(NSArray<VNRequest *> *)requests onCVPixelBuffer:(CVPixelBufferRef)pixelBuffer orientation:(int32_t)orientation error:(NSError **)error;
+- (BOOL)performRequests:(NSArray<VNRequest *> *)requests onCVPixelBuffer:(CVPixelBufferRef)pixelBuffer orientation:(CGImagePropertyOrientation)orientation error:(NSError **)error;
 
 /*!
 	@brief Perform requests on an image in a CGImageRef.
@@ -257,7 +259,7 @@
 	
 	@param	error			On input, a pointer to an error object. If an error occurs, this pointer is set to an actual error object containing the error information. You may specify NULL for this parameter if you do not want the error information.
  */
-- (BOOL)performRequests:(NSArray<VNRequest *> *)requests onCGImage:(CGImageRef)image orientation:(int32_t)orientation error:(NSError **)error;
+- (BOOL)performRequests:(NSArray<VNRequest *> *)requests onCGImage:(CGImageRef)image orientation:(CGImagePropertyOrientation)orientation error:(NSError **)error;
 
 
 /*!
@@ -283,7 +285,7 @@
 	
 	@param	error			On input, a pointer to an error object. If an error occurs, this pointer is set to an actual error object containing the error information. You may specify NULL for this parameter if you do not want the error information.
  */
-- (BOOL)performRequests:(NSArray<VNRequest *> *)requests onCIImage:(CIImage*)image orientation:(int32_t)orientation error:(NSError **)error;
+- (BOOL)performRequests:(NSArray<VNRequest *> *)requests onCIImage:(CIImage*)image orientation:(CGImagePropertyOrientation)orientation error:(NSError **)error;
 
 
 /*!
@@ -309,7 +311,7 @@
 	
 	@param	error			On input, a pointer to an error object. If an error occurs, this pointer is set to an actual error object containing the error information. You may specify NULL for this parameter if you do not want the error information.
  */
-- (BOOL)performRequests:(NSArray<VNRequest *> *)requests onImageURL:(NSURL*)imageURL orientation:(int32_t)orientation error:(NSError **)error;
+- (BOOL)performRequests:(NSArray<VNRequest *> *)requests onImageURL:(NSURL*)imageURL orientation:(CGImagePropertyOrientation)orientation error:(NSError **)error;
 
 
 /*!
@@ -335,7 +337,7 @@
 	
 	@param	error			On input, a pointer to an error object. If an error occurs, this pointer is set to an actual error object containing the error information. You may specify NULL for this parameter if you do not want the error information.
  */
-- (BOOL)performRequests:(NSArray<VNRequest *> *)requests onImageData:(NSData*)imageData orientation:(int32_t)orientation error:(NSError **)error;
+- (BOOL)performRequests:(NSArray<VNRequest *> *)requests onImageData:(NSData*)imageData orientation:(CGImagePropertyOrientation)orientation error:(NSError **)error;
 
 
 @end
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h	2017-06-11 02:55:03.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h	2017-06-29 01:21:52.000000000 -0400
@@ -19,13 +19,12 @@
 
 typedef float VNDegrees;
 
-
-typedef enum VNImageCropAndScaleOption
+typedef NS_ENUM(NSUInteger, VNImageCropAndScaleOption)
 {
-    VNImageCropAndScaleOptionCenterCrop = 0,  // scale image maintaing aspect ratio to fit on the short side and crop centered on the long side
+    VNImageCropAndScaleOptionCenterCrop = 0,  // scale image maintaining aspect ratio to fit on the short side and crop centered on the long side
     VNImageCropAndScaleOptionScaleFit = 1,    // scale to size required by algorithm
     VNImageCropAndScaleOptionScaleFill
-} VNImageCropAndScaleOption;
+};
 
 /*!
 	@brief Barcode symbologies that are supported by the Vision framework.

```