#Vision.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNCoreMLRequest.h /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNCoreMLRequest.h
--- /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNCoreMLRequest.h	2017-07-28 00:47:39.000000000 -0400
+++ /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNCoreMLRequest.h	2017-08-08 22:44:10.000000000 -0400
@@ -22,11 +22,11 @@
 - (instancetype) init  NS_UNAVAILABLE;
 
 /*!
-	@brief Create a new request with a model.
+	@brief Create a model container to be used with VNCoreMLRequest based on a Core ML model. This can fail if the model is not supported. Examples for a model that is not supported is a model that does not take an image as any of its inputs.
  
-	@param asset		The MLModel from CoreML to be used.
+	@param model	The MLModel from CoreML to be used.
 	
-	@param	error	Returns the error code and description, if the model is not supported
+	@param	error	Returns the error code and description, if the model is not supported.
  */
 
 + (nullable instancetype) modelForMLModel:(MLModel*)model error:(NSError**)error;
diff -ruN /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNFaceLandmarks.h /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNFaceLandmarks.h
--- /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNFaceLandmarks.h	2017-07-28 02:16:19.000000000 -0400
+++ /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNFaceLandmarks.h	2017-08-08 21:44:54.000000000 -0400
@@ -43,18 +43,6 @@
 @interface VNFaceLandmarkRegion2D : VNFaceLandmarkRegion
 
 /*!
- @brief All points in the region in form of a C array which can be accessed by points[idx]. The points are normalized to the range [0,1] for each dimension of the image.
- */
-@property (readonly, nullable) const vector_float2 *points API_DEPRECATED_WITH_REPLACEMENT("-normalizedPoints", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
-
-
-/*!
- @brief Returns a landmark point at the given index, if the index is valid. Otherwise, a vector_float2 of {0.0f, 0.0f} gets returned.
- */
-- (vector_float2)pointAtIndex:(NSUInteger)index API_DEPRECATED_WITH_REPLACEMENT("-normalizedPoints", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
-
-
-/*!
 	@brief	Obtains the array of normalized landmark points.
  
 	@discussion	Provides the address of a buffer containing the array of CGPoints representing the landmark points.  This buffer is owned by the target object and is guaranteed to exist as long as the VNFaceLandmarkRegion2D does.
diff -ruN /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequest.h /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequest.h
--- /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequest.h	2017-07-28 00:47:39.000000000 -0400
+++ /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequest.h	2017-08-08 21:44:54.000000000 -0400
@@ -91,7 +91,7 @@
 /*!
 	@brief The region of the image in which the request will be performed.  The rectangle is normalized to the dimensions of the image being processed and has its origin specified relative to the image's lower-left corner.
 	
-	@discussion The default value for this property is { { 0, 0 }, { 1, 1 } }.  Any attempt to set this property to a rectangle that is outside of the normalized coordinate space will be ignored, but zero-dimensioned rectangles will be accepted.
+	@discussion The default value for this property is { { 0, 0 }, { 1, 1 } }.  Setting this property to a rectangle that is outside of the normalized coordinate space will be accepted but result in the request failing to be performed.
 */
 @property (readwrite, nonatomic, assign) CGRect regionOfInterest;
 
diff -ruN /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h
--- /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h	2017-07-27 22:44:13.000000000 -0400
+++ /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h	2017-08-08 21:44:54.000000000 -0400
@@ -251,27 +251,6 @@
 - (instancetype) initWithTargetedImageData:(NSData *)imageData orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
 
 
-
-
-
-
-
-- (instancetype) initWithTargetedCVPixelBuffer:(CVPixelBufferRef)pixelBuffer                                                                           API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedCVPixelBuffer:options:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));;
-- (instancetype) initWithTargetedCVPixelBuffer:(CVPixelBufferRef)pixelBuffer completionHandler:(nullable VNRequestCompletionHandler)completionHandler  API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedCVPixelBuffer:options:completionHandler:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
-
-- (instancetype) initWithTargetedCGImage:(CGImageRef)cgImage                                                                           API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedCGImage:options:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));;
-- (instancetype) initWithTargetedCGImage:(CGImageRef)cgImage completionHandler:(nullable VNRequestCompletionHandler)completionHandler  API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedCGImage:options:completionHandler:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
-
-- (instancetype) initWithTargetedCIImage:(CIImage *)ciImage                                                                           API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedCIImage:options:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));;
-- (instancetype) initWithTargetedCIImage:(CIImage *)ciImage completionHandler:(nullable VNRequestCompletionHandler)completionHandler  API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedCIImage:options:completionHandler:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
-
-- (instancetype) initWithTargetedImageURL:(NSURL *)imageURL                                                                           API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedImageURL:options:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));;
-- (instancetype) initWithTargetedImageURL:(NSURL *)imageURL completionHandler:(nullable VNRequestCompletionHandler)completionHandler  API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedImageURL:options:completionHandler:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
-
-- (instancetype) initWithTargetedImageData:(NSData *)imageData                                                                           API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedImageData:options:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));;
-- (instancetype) initWithTargetedImageData:(NSData *)imageData completionHandler:(nullable VNRequestCompletionHandler)completionHandler  API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedImageData:options:completionHandler:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
-
-
 @end
 
 
diff -ruN /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h
--- /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h	2017-07-28 04:29:36.000000000 -0400
+++ /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h	2017-08-08 22:44:10.000000000 -0400
@@ -51,17 +51,4 @@
 VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyQR API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyUPCE API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 
-
-
-VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE39                  API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode39", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
-VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE39Checksum          API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode39Checksum", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
-VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE39FullASCII         API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode39FullASCII", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
-VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE39FullASCIIChecksum API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode39FullASCIIChecksum", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
-VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE93                  API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode93", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
-VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE93i                 API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode93i", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
-VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE128                 API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode128", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
-VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyI2OF5                   API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyI2of5", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
-VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyI2OF5Checksum           API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyI2of5Checksum", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
-
-
 #endif /* VNTYPES_H */

```