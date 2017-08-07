#Vision.framework

``` diff
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNCoreMLRequest.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNCoreMLRequest.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNCoreMLRequest.h	2017-07-14 06:01:07.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNCoreMLRequest.h	2017-07-28 00:47:39.000000000 -0400
@@ -34,7 +34,7 @@
 @end
 
 /*!
-	@brief   The VNCoreMLRequest uses a VNCoreMLModel that is based on an CoreML based model to run predictions with that model. Depending on the model the returned
+	@brief   The VNCoreMLRequest uses a VNCoreMLModel, that is based on a CoreML MLModel object, to run predictions with that model. Depending on the model the returned
              observation is either a VNClassificationObservation for classifier models, VNPixelBufferObservations for image-to-image models or VNMLFeatureValueObservation for everything else.
  */
 
@@ -52,14 +52,14 @@
 /*!
 	@brief Create a new request with a model.
  
-	@param model		The VNModel to be used.
+	@param model		The VNCoreMLModel to be used.
  */
 - (instancetype) initWithModel:(VNCoreMLModel *)model;
 
 /*!
 	@brief Create a new request with a model.
  
-	@param model		The VNModel to be used.
+	@param model		The VNCoreMLModel to be used.
 	
 	@param	completionHandler	The block that is invoked when the request has been performed.
  */
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceLandmarksRequest.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceLandmarksRequest.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceLandmarksRequest.h	2017-07-14 06:01:07.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceLandmarksRequest.h	2017-07-28 00:47:39.000000000 -0400
@@ -16,7 +16,7 @@
 /*!
 	@brief A request that will produce face landmark information.
 
-	@details This request will generate VNFaceObservation objects with the landmarks property populated with information describing face landmarks.
+	@details This request will generate VNFaceObservation objects with the landmarks property populated with information describing face landmarks. If VNFaceObservations are provided via the VNFaceObservationAccepting protocol without the landmarks property populated, new observations will be created as copies of the input VNFaceObservations with the landmarks property populated. If the landmarks property has already been populated, the original VNFaceObservations will be returned. If no VNFaceObservations are provided, face detection will be run first. 
 */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNDetectFaceLandmarksRequest : VNImageBasedRequest <VNFaceObservationAccepting>
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectRectanglesRequest.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectRectanglesRequest.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectRectanglesRequest.h	2017-07-14 06:01:07.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectRectanglesRequest.h	2017-07-28 00:47:39.000000000 -0400
@@ -35,17 +35,17 @@
 @property (readwrite, nonatomic, assign) VNDegrees quadratureTolerance;
 
 /*!
- @brief Specifies the minimum size of the rectangle to be detected, as a proportion of the smallest dimension, range [0.0, 1.0], default .2
+ @brief Specifies the minimum size of the rectangle to be detected, as a proportion of the smallest dimension, range [0.0, 1.0], default .2. Any smaller rectangles that may have been detected will not be returned. 
  */
 @property (readwrite, nonatomic, assign) float minimumSize;
 
 /*!
- @brief Specifies the minimum confidence score of the rectangle to be detected, range [0.0, 1.0], default 0.0
+ @brief Specifies a minimum confidence score, range [0.0, 1.0], default 0.0. Any rectangles with a lower confidence score will not be returned.
  */
 @property (readwrite, nonatomic, assign) VNConfidence minimumConfidence;
 
 /*!
- @brief Specifies the maximum number of rectangles to be returned.  The default is 1.  Setting this property to 0 will not bound the resultant maximum observations.  
+ @brief Specifies the maximum number of rectangles to be returned.  The default is 1.  Setting this property to 0 will allow an unlimited number of observations to be returned.
  */
 @property (readwrite, nonatomic, assign) NSUInteger maximumObservations;
 
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTextRectanglesRequest.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTextRectanglesRequest.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTextRectanglesRequest.h	2017-07-14 06:01:07.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTextRectanglesRequest.h	2017-07-28 00:47:39.000000000 -0400
@@ -20,7 +20,7 @@
 @interface VNDetectTextRectanglesRequest : VNImageBasedRequest
 
 /*!
-	@brief Determine whether or not the bounding boxes of individual characters should also be defined in the resultant VNTextObservations.
+	@brief Specify whether or not the bounding boxes of individual characters should also be returned in the resultant VNTextObservations.
 */
 @property (readwrite, nonatomic, assign) BOOL reportCharacterBoxes;
 
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNFaceLandmarks.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNFaceLandmarks.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNFaceLandmarks.h	2017-07-14 06:01:07.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNFaceLandmarks.h	2017-07-28 02:16:19.000000000 -0400
@@ -6,21 +6,26 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <CoreGraphics/CGGeometry.h>
 #import <Vision/VNDefines.h>
 #import <Vision/VNTypes.h>
 #import <simd/simd.h>
 
 
+
 NS_ASSUME_NONNULL_BEGIN
 
 
 /*!
  @class VNFaceLandmarkRegion
- @brief VNFaceLandmarkRegion are accessors to the landmark points of that specific region. The VNFaceLandmarkRegion is an abstract baseclass.
+ @brief VNFaceLandmarkRegion the object acting as a collection of landmark points for defining a specific region of the face (including potentially all of the landmark points for a face). The VNFaceLandmarkRegion is an abstract base class.
  */
 
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNFaceLandmarkRegion : NSObject
+
+- (instancetype) init NS_UNAVAILABLE;
+
 /*!
  @brief pointCount returns the amount of points in a given region. This can be zero if no points for a region could be found.
  */
@@ -30,31 +35,64 @@
 
 
 /*!
- @class VNFaceLandmarkRegion
- @brief VNFaceLandmarkRegion2D gives access to the landmark points in 2D. The points are stored as vector_float2 and must not be modified..
+ @class VNFaceLandmarkRegion2D
+ @brief VNFaceLandmarkRegion2D gives access to the 2D landmark points for the region. The points are stored as vector_float2 and must not be modified.
  */
 
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNFaceLandmarkRegion2D : VNFaceLandmarkRegion
 
 /*!
- @brief All points in the region in form of a C array which can be accessed by points[idx].
+ @brief All points in the region in form of a C array which can be accessed by points[idx]. The points are normalized to the range [0,1] for each dimension of the image.
  */
-@property (readonly, nullable) const vector_float2 *points; // the values of the points cannot be modified
+@property (readonly, nullable) const vector_float2 *points API_DEPRECATED_WITH_REPLACEMENT("-normalizedPoints", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
+
 
 /*!
- @brief Returns a landmark point at the given index, if the index is valid otherwise vector_float2 of {0.0f, 0.0f} gets returned.
+ @brief Returns a landmark point at the given index, if the index is valid. Otherwise, a vector_float2 of {0.0f, 0.0f} gets returned.
  */
-- (vector_float2)pointAtIndex:(NSUInteger)index;
+- (vector_float2)pointAtIndex:(NSUInteger)index API_DEPRECATED_WITH_REPLACEMENT("-normalizedPoints", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
+
+
+/*!
+	@brief	Obtains the array of normalized landmark points.
+ 
+	@discussion	Provides the address of a buffer containing the array of CGPoints representing the landmark points.  This buffer is owned by the target object and is guaranteed to exist as long as the VNFaceLandmarkRegion2D does.
+
+	@return the address of the array of pointCount points.
+*/
+@property (readonly, assign, nullable) const CGPoint* normalizedPoints NS_RETURNS_INNER_POINTER;
 
-@end
+
+/*!
+	@brief	Provides the array of landmark points in the coordinate space of a specific image size.
+	
+	@discussion	Provides the address of a buffer containing the array of CGPoints representing the landmark points in the coordinate space of a specific image size.  This buffer is owned by the target object and is guaranteed to exist as long as the VNFaceLandmarkRegion2D does.
+
+	@param	imageSize			The pixel dimensions of the image in which the landmark points are being presented.
+	
+	@return the address of the array of pointCount points, or NULL if the conversion could not take place.
+*/
+- (const CGPoint*) pointsInImageOfSize:(CGSize)imageSize NS_RETURNS_INNER_POINTER;
 
 
+@end
+
 
 
+/*!
+ @class VNFaceLandmarks
+ @brief VNFaceLandmarks2D is the result of a face landmarks request. It is an abstract base class.
+ 
+ */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNFaceLandmarks : NSObject
 
+- (instancetype) init NS_UNAVAILABLE;
+
+/*!
+ @brief a confidence estimate for the returned landmarks.
+ */
 @property (readonly) VNConfidence confidence;
 
 @end
@@ -63,74 +101,74 @@
 
 /*!
  @class VNFaceLandmarks2D
- @brief VNFaceLandmarks2D is the result of a face landmarks 2D request.
+ @brief VNFaceLandmarks2D is the result of a face landmarks 2D request, containing detected facial landmark points organized into VNFaceLandmarkRegion2D regions. The points are accessible as a full list, or as sub-gruops representing pre-defined facial regions.
  
  */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNFaceLandmarks2D : VNFaceLandmarks
 /*!
- @brief allPoints contains all face landmark points.
+ @brief allPoints the region containing all face landmark points.
  */
 @property (readonly, nullable) VNFaceLandmarkRegion2D *allPoints;
 
 /*!
- @brief faceContour contains the point that describe the face contour from cheek over chin to cheek.
+ @brief faceContour the region containing the points that describe the face contour from cheek over chin to cheek.
  */
 @property (readonly, nullable) VNFaceLandmarkRegion2D *faceContour;
 
 /*!
- @brief leftEye contains the points describing the outline of the left eye.
+ @brief leftEye the region containing the points describing the outline of the left eye.
  */
 @property (readonly, nullable) VNFaceLandmarkRegion2D *leftEye;
 
 /*!
- @brief rightEye contains the points describing the outline of the right eye.
+ @brief rightEye the region containing the points describing the outline of the right eye.
  */
 @property (readonly, nullable) VNFaceLandmarkRegion2D *rightEye;
 
 /*!
- @brief leftEyebrow contains the points describing the trace of the left eyebrow.
+ @brief leftEyebrow the region containing the points describing the trace of the left eyebrow.
  */
 @property (readonly, nullable) VNFaceLandmarkRegion2D *leftEyebrow;
 
 /*!
- @brief rightEyebrow contains the points describing the trace of the right eyebrow.
+ @brief rightEyebrow the region containing the points describing the trace of the right eyebrow.
  */
 @property (readonly, nullable) VNFaceLandmarkRegion2D *rightEyebrow;
 
 /*!
- @brief nose contains the points describing the outline of the nose.
+ @brief nose the region containing the points describing the outline of the nose.
  */
 @property (readonly, nullable) VNFaceLandmarkRegion2D *nose;
 
 /*!
- @brief noseCrest contains the points describing the trace of the center crest of the nose.
+ @brief noseCrest the region containing the points describing the trace of the center crest of the nose.
  */
 @property (readonly, nullable) VNFaceLandmarkRegion2D *noseCrest;
 
 /*!
- @brief medianLine contains the points describing the trace of the center line of the face.
+ @brief medianLine the region containing the points describing the trace of the center line of the face.
  */
 @property (readonly, nullable) VNFaceLandmarkRegion2D *medianLine;
 
 /*!
- @brief outer lips contains the points describing the outline of the outside of the lips.
+ @brief outer lips the region containing the points describing the outline of the outside of the lips.
  */
 @property (readonly, nullable) VNFaceLandmarkRegion2D *outerLips;
 
 /*!
- @brief innerLips contains the points describing the outline of the space between the of the lips.
+ @brief innerLips the region containing the points describing the outline of the space between the of the lips.
  */
 @property (readonly, nullable) VNFaceLandmarkRegion2D *innerLips;
 
 /*!
- @brief leftPupil contains the point where the left pupil is located.  This value may be inaccurate if
+ @brief leftPupil the region containing the point where the left pupil is located.  This value may be inaccurate if
  the face isBlinking.
  */
 @property (readonly, nullable) VNFaceLandmarkRegion2D *leftPupil;
 
 /*!
- @brief rightPupil contains the point where the right pupil is located.  This value may be inaccurate if
+ @brief rightPupil the region containing the point where the right pupil is located.  This value may be inaccurate if
  the face isBlinking.
  */
 @property (readonly, nullable) VNFaceLandmarkRegion2D *rightPupil;
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNFaceObservationAccepting.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNFaceObservationAccepting.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNFaceObservationAccepting.h	2017-07-14 06:01:07.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNFaceObservationAccepting.h	2017-07-28 00:47:39.000000000 -0400
@@ -12,14 +12,14 @@
 
 
 /*!
-	@brief A protocol that can provide a collection of VNFaceObservations.
+	@brief A protocol that allows a user to provide an input collection of VNFaceObservations as part of a request. The protocol can be adopted by request objects that request additional information about detected faces, such as facial landmarks. 
 */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @protocol VNFaceObservationAccepting < NSObject >
 @required
 
 /*!
-	@brief	The VNFaceObservation objects to be processed by the request.
+	@brief	The VNFaceObservation objects to be processed as part of the request.
 */
 @property (readwrite, nonatomic, copy, nullable) NSArray<VNFaceObservation *> *inputFaceObservations;
 
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h	2017-07-14 18:55:22.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h	2017-07-27 22:31:06.000000000 -0400
@@ -39,9 +39,8 @@
 @property (readonly, nonatomic, strong) NSUUID *uuid;
 
 /*!
- * @brief the level of confidence normalized in [0, 1] where 1 is most confident
- * @discussion this can be constant == 1.0 if confidence is not supported or has no meaning
- * @note the confidence values are not plumbed in.  These values are unreliable at this time.
+ * @brief The level of confidence normalized to [0, 1] where 1 is most confident
+ * @discussion Confidence can always be returned as 1.0 if confidence is not supported or has no meaning
  */
 @property (readonly, nonatomic, assign) VNConfidence confidence;
 
@@ -63,7 +62,7 @@
 + (instancetype)observationWithBoundingBox:(CGRect)boundingBox;
 
 /*!
-    @brief The bounding box of detected object. The coordinates are normalized to the dimensions of the processed image, with the origin at the image's lower-left corner.
+    @brief The bounding box of the detected object. The coordinates are normalized to the dimensions of the processed image, with the origin at the image's lower-left corner.
  */
 @property (readonly, nonatomic, assign) CGRect boundingBox;
 
@@ -73,13 +72,16 @@
 /*!
  @class VNFaceObservation
  @superclass VNObservation
- @brief VNFaceObservation is the result of a face detection request.
- @discussion TBD.
+ @brief VNFaceObservation is the result of a face detection request or derivatives like a face landmark request.
+ @discussion The properties filled in this obervation depend on the request being performed. For instance if just a VNDetectFaceRectanglesRequest was performed the landmarks will not be populated. VNFaceObservation are also used as inputs to other request as defined by the VNFaceObservationAccepting protocol. An example would be the VNDetectFaceLandmarksRequest. This can be helpful for instance if the face rectangles in an image are not derived from a VNDetectFaceRectanglesRequest but instead come from other sources like EXIF or other face detectors. In that case the client of the API creates a VNFaceObservation with the boundingBox (in normalized coordinates) that were based on those detected faces.
  
  */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNFaceObservation: VNDetectedObjectObservation
 
+/*!
+ @brief The face landmarks populated by the VNDetectFaceLandmarksRequest. This is set to nil if only a VNDetectFaceRectanglesRequest was performed.
+ */
 @property (readonly, nonatomic, strong, nullable)  VNFaceLandmarks2D *landmarks;
 
 @end
@@ -88,12 +90,15 @@
  @class VNClassificationObservation
  @superclass VNObservation
  @brief VNClassificationObservation returns the classifcation in form of a string.
- @discussion TBD
+ @discussion VNClassificationObservation is the observation returned by VNCoreMLRequests that using a model that is a classifier. A classifier produces an arrary (this can be a single entry) of classifications which are labels (identifiers) and confidence scores.
  
  */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNClassificationObservation : VNObservation
 
+/*!
+ @brief The is the label or identifier of a classificaiton request. An example classification could be a string like 'cat' or 'hotdog'. The string is defined in the model that was used for the classification. Usually these are technical labels that are not localized and not meant to be used directly to be presented to an end user in the UI.
+ */
 @property (readonly, nonatomic, copy) NSString *identifier;
 
 @end
@@ -102,13 +107,16 @@
  @class VNCoreMLFeatureValueObservation
  @superclass VNObservation
  @brief VNCoreMLFeatureValueObservation returns the prediction of a model as an MLFeatureValue.
- @discussion This is the returned observations for models that are not classifiers and that do not return an image as a prediction. Also the confidence for these observations is always 1.0.
+ @discussion This is the returned observations for models that are not classifiers and that do not return an image as a prediction. The confidence for these observations is always 1.0.
  
  */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNCoreMLFeatureValueObservation : VNObservation
 
-@property (readonly, nonatomic, copy) MLFeatureValue *featureValue;
+/*!
+ @brief The result VNCoreMLRequest where the model produces an MLFeatureValue that is neither a classification or image. Refer to the Core ML documentation and the model itself for the handling of the content of the featureValue.
+ 
+ */@property (readonly, nonatomic, copy) MLFeatureValue *featureValue;
 
 @end
 
@@ -116,12 +124,16 @@
  @class VNPixelBufferObservation
  @superclass VNObservation
  @brief VNPixelBufferObservation returns the prediction of a model as a CVPixelBufferRef.
- @discussion This is the returned observations for models that are not classifiers and return an image as a prediction. Also the confidence for these observations is always 1.0.
+ @discussion This is the returned observations for models that are not classifiers and return an image as a prediction. The confidence for these observations is always 1.0.
  
  */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNPixelBufferObservation : VNObservation
 
+/*!
+ @brief The resulting image from a request like VNCoreMLRequest where the model produces an image as an output.
+ 
+ */
 @property (readonly, nonatomic) CVPixelBufferRef pixelBuffer;
 
 @end
@@ -131,7 +143,7 @@
  @class VNRectangleObservation
  @superclass VNObservation
  @brief VNRectangleObservation is the result of a rectangle detector
- @discussion TBD
+ @discussion The VNRectangleObservation has a bounding box that encompasses the rectangle found in the image. The rectangle itself is defined by the four corner point properties. The rectangle can be rotated in or even out of plane. A common use case is to use the CIPerspectiveTransform filter to correct a detected rectangle to its 'flat upright' representation. All coordinates are normalized and the coordinates can be outside teh image.
 
  */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
@@ -181,6 +193,12 @@
 */
 @property (readonly, nonatomic, strong, nullable) CIBarcodeDescriptor* barcodeDescriptor;
 
+
+/*!
+	@brief The string representation of the barcode's payload.  Depending on the symbology of the barcode and/or the payload data itself, a string representation of the payload may not be available.
+*/
+@property (readonly, nonatomic, copy, nullable) NSString* payloadStringValue;
+
 @end
 
 
@@ -189,7 +207,7 @@
  @class VNHorizonObservation
  @superclass VNObservation
  @brief VNHorizonObservation is the result of a VNDetectHorizonRequest
- @discussion TBD
+ @discussion Use the transform or angle to upright the image and make the detected horizon level.
  */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNHorizonObservation : VNObservation
@@ -202,7 +220,9 @@
 
 
 /*!
- @brief VNImageAlignmentObservation is generated from an image registration.
+ @class VNImageAlignmentObservation
+ @superclass VNObservation
+ @brief VNImageAlignmentObservation is generated from an image registration. This is an abstract base class. The type of registration request used defines which subclass describes the result.
  */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNImageAlignmentObservation : VNObservation
@@ -210,7 +230,9 @@
 
 
 /*!
-	@brief An observation describing the results of performing a translational image alignment.
+ @class VNImageTranslationAlignmentObservation
+ @superclass VNImageAlignmentObservation
+ @brief An observation describing the results of performing a translational image alignment.
 */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNImageTranslationAlignmentObservation : VNImageAlignmentObservation
@@ -219,7 +241,9 @@
 
 
 /*!
-	@brief An observation describing the results of performing a homorgraphic image alignment.
+ @class VNImageHomographicAlignmentObservation
+ @superclass VNImageAlignmentObservation
+ @brief An observation describing the results of performing a homorgraphic image alignment.
 */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNImageHomographicAlignmentObservation : VNImageAlignmentObservation
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequest.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequest.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequest.h	2017-07-14 06:01:07.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequest.h	2017-07-28 00:47:39.000000000 -0400
@@ -15,13 +15,13 @@
 
 
 /*!
- @header VNRequest The VNRequest class is at the heart of the Vision framework as it describes the task to be performed and is the recipient of the observation results.
+ @header VNRequest The VNRequest class is the object a client uses to describe any computer vision task to be performed by the Vision framework. They are submitted to a request handler in order to perform the task, and the resulting VNObservations are placed in the results property of the VNRequest.
  */
 @class VNRequest;
 
 /*!
  @abstract A block that is executed at the completion of a request.
- @param request The VNRequest that has been completed.
+ @param request The VNRequest that has been completed. The results of the request if no error was encountered are populated in the results array of the request.
  @param	error The error that caused the request to fail, or nil if completed successfully.
  */
 typedef void (^VNRequestCompletionHandler)(VNRequest *request, NSError * _Nullable error);
@@ -29,9 +29,9 @@
 
 /*!
 @class VNRequest
-@abstract VNRequest objects describe the operation to be performed as well as act as the receipient of the operation's resultant observations.
+@abstract VNRequest objects describe the operation to be performed as well as act as the recipient of the operation's resultant observations.
  
-@discussion VNRequest objects are instantiated in a pre-configured nominal state.  For more advanced operation, their properties can be modified prior to being performed.  The VNRequest class itself acts as a base class and is not meant to be directly instantiated.
+@discussion VNRequest objects are instantiated in a pre-configured nominal state. Prior to sending a VNRequest to a request handler to perform a desired operation, the default configuration can be changed by modifying the values of VNRequest properties. The VNRequest class itself acts as a base class and is not meant to be directly instantiated.
 */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNRequest : NSObject <NSCopying>
@@ -46,22 +46,21 @@
 /*!
  @abstract Creates a new VNRequest with an optional completion handler.
 
- @param completionHandler	The block to be invoked after the request has completed its processing.  The thread of execution in which this block is invoked is internal to the Vision framework and should not be relied upon by the client.
+ @param completionHandler	The block to be invoked after the request has completed its processing. The completion handler gets executed on the same dispatch queue as the request being executed.
 */
 - (instancetype) initWithCompletionHandler:(nullable VNRequestCompletionHandler)completionHandler NS_DESIGNATED_INITIALIZER;
 
 
 /*!
- @abstract A hint used to minimize the request's memory and processing footprint as well as its impact on the CPU and/or GPU as much as possible while sacrificing performance. Use this when you need to make sure that for instance your UI updates and rendering are not getting blocked by Vision processing.
+ @abstract A hint used to minimize the resource burden of the request. Memory footprint, processing footprint and/or CPU/GPU contention will be reduced (depending on the request), at the potential cost of longer execution time. This can help, for example, with ensuring UI updates and rendering are not getting blocked by Vision processing.
 */
 @property (readwrite, nonatomic, assign) BOOL preferBackgroundProcessing;
 
 
 /*!
- @abstract When being performed, a request requiring GPU capabilities will select a default Metal context to use. Providing a non-nil MTLDevice protocol implementing object will allow for explicit control over which GPU is to be used. Keep in mind that not all requests perform on the GPU. Rectangle detection and registration for example are purely CPU based.
-*/
-@property (readwrite, nonatomic, retain, nullable) id<MTLDevice> preferredMetalContext;
-
+ @abstract This property, if set to YES, signifies that the request should be performed exclusively on the CPU and not on the GPU. The default value is NO, which signifies that the request is free to leverage the GPU to accelerate any work the request may require.
+ */
+@property (readwrite, nonatomic) BOOL usesCPUOnly;
 
 /*!
  @property results
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h	2017-07-14 19:08:24.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h	2017-07-27 22:44:13.000000000 -0400
@@ -7,11 +7,7 @@
 /*!
  @header There are two types of request handlers: VNSequenceRequestHandler and VNImageRequestHandler.
  
- TODO:  re-document this
- 
- Each of them are for scheduling @link VNRequest @/link. But the type of request dictates which kind of request handler to use. Some VNRequests can be used on multiple classes of VNTrackingHandlers while other require a specific one. Please refer to the documentation of the specific request. The general distinction between the 3 is that requests that are specific to an image (or buffer) would use the VNImageRequestHandler. Face detection is an example for the VNImageRequestHandler. For requests that span over multiple image buffers the request handler will hold on to past request data to allow algorithms to work on multiple buffers in a sequence and that sequence can be dynamic. 
- 
- The base class VNSequenceRequestHandler is to be used for requests that are not tied to an image like Face Recognition that is based on already detected faces. Requests can be scheduled synchronous where the performRequests call waits for all requests to finish or asynchronous via performRequestsAsynchronous. performRequestsAsynchronous returns immediately. The client can monitor the completion of the requests through the completionHandler specified in each VNRequest.
+ Each of them are for scheduling one or more @link VNRequest @/link objects for processing. The type of request may dictate which kind of request handler to use. Some VNRequests can be used with both, while others can only be used with a specific one. Please refer to the documentation of the specific request. The general distinction between the two is that requests that are specific to an image (or buffer) would use the VNImageRequestHandler. For requests that span over multiple image buffers the VNSequenceRequestHandler will hold on to past request data to allow algorithms to work on multiple buffers in a sequence, and that sequence can be dynamic.
  
  */
 
@@ -31,13 +27,14 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-// Options keys  passed into the VNImageRequestHandler creations or requests that take an auxilary image
-
+/*!
+ @brief Options keys passed into the VNImageRequestHandler creations or requests that take an auxilary image. These are options that either describe specific properties of an image like the VNImageOptionCameraIntrinsics or how an image needs to be handled like the VNImageOptionCIContext.
+*/
 typedef NSString * VNImageOption NS_STRING_ENUM;
 
 /*!
  @const      VNImageOptionProperties
- @abstract   VNImageOptionProperties is the dictionary from CGImageSourceCopyPropertiesAtIndex. This contains metadata that can be used by some algorithms
+ @abstract   VNImageOptionProperties is the dictionary from CGImageSourceCopyPropertiesAtIndex. This contains metadata that can be used by some algorithms like horizon detection.
  */
 
 VN_EXPORT VNImageOption const VNImageOptionProperties API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
@@ -55,7 +52,11 @@
  */
 VN_EXPORT VNImageOption const VNImageOptionCameraIntrinsics API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 
+/*!
+ @brief VNImageOptionCIContext  Specifies the CIContext to be used in Core Image operations of request handler. If this is not specified, Vision will create its own CIContext. This option is helpful when the passed in CIImage is the result of a CIFilter chain that has been executed on a CIContext or uses outputs of a CIImage on a given CIContext as they don't have to transfer to other contexts.
+ */
 
+VN_EXPORT VNImageOption const VNImageOptionCIContext API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 
 
 /*!
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h	2017-07-14 06:01:07.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h	2017-07-27 22:44:13.000000000 -0400
@@ -6,10 +6,14 @@
 //
 
 #import <Vision/VNRequest.h>
+#import <Vision/VNRequestHandler.h>
+
 #import <CoreVideo/CVPixelBuffer.h>
+
 #import <CoreImage/CoreImage.h>
 
 
+
 NS_ASSUME_NONNULL_BEGIN
 
 
@@ -19,100 +23,253 @@
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNTargetedImageRequest : VNImageBasedRequest
 
+- (instancetype) init  NS_UNAVAILABLE;
+- (instancetype) initWithCompletionHandler:(nullable VNRequestCompletionHandler)completionHandler NS_UNAVAILABLE;
+
+
+
+#pragma mark • Targeting CVPixelBuffer
+
 
 /*!
 	@brief Create a new request that targets an image in a pixel buffer.
+	
+	@param	pixelBuffer			The pixel buffer containing the targeted image.
+	@param	options				A dictionary with options specifying auxilary information for the image.
+*/
+- (instancetype) initWithTargetedCVPixelBuffer:(CVPixelBufferRef)pixelBuffer options:(NSDictionary<VNImageOption, id> *)options;
+
 
-	@param pixelBuffer		The pixel buffer containing the targeted image.
+/*!
+	@brief Create a new request that targets an image in a pixel buffer.
+	
+	@param	pixelBuffer			The pixel buffer containing the targeted image.
+	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	completionHandler	The block that is invoked when the request has been performed.
 */
-- (instancetype) initWithTargetedCVPixelBuffer:(CVPixelBufferRef)pixelBuffer;
+- (instancetype) initWithTargetedCVPixelBuffer:(CVPixelBufferRef)pixelBuffer options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
 
 
 /*!
 	@brief Create a new request that targets an image in a pixel buffer.
+	
+	@param	pixelBuffer			The pixel buffer containing the targeted image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
+	@param	options				A dictionary with options specifying auxilary information for the image.
+*/
+- (instancetype) initWithTargetedCVPixelBuffer:(CVPixelBufferRef)pixelBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
 
-	@param pixelBuffer			The pixel buffer containing the targeted image.
+
+/*!
+	@brief Create a new request that targets an image in a pixel buffer.
 	
+	@param	pixelBuffer			The pixel buffer containing the targeted image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
+	@param	options				A dictionary with options specifying auxilary information for the image.
 	@param	completionHandler	The block that is invoked when the request has been performed.
 */
-- (instancetype) initWithTargetedCVPixelBuffer:(CVPixelBufferRef)pixelBuffer completionHandler:(nullable VNRequestCompletionHandler)completionHandler NS_DESIGNATED_INITIALIZER;
+- (instancetype) initWithTargetedCVPixelBuffer:(CVPixelBufferRef)pixelBuffer orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
+
+
+
+
+#pragma mark • Targeting CGImage
 
 
 /*!
-	@brief Create a new request with a targeted CGImageRef.
+	@brief Create a new request with a targeted CGImage.
+	
+	@param	cgImage				The CGImageRef of the targeted image.
+	@param	options				A dictionary with options specifying auxilary information for the image.
+*/
+- (instancetype) initWithTargetedCGImage:(CGImageRef)cgImage options:(NSDictionary<VNImageOption, id> *)options;
 
-	@param cgImage		The CGImageRef of the targeted image.
+
+/*!
+	@brief Create a new request with a targeted CGImage.
+	
+	@param	cgImage				The CGImageRef of the targeted image.
+	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	completionHandler	The block that is invoked when the request has been performed.
 */
-- (instancetype) initWithTargetedCGImage:(CGImageRef)cgImage;
+- (instancetype) initWithTargetedCGImage:(CGImageRef)cgImage options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
 
 
 /*!
-	@brief Create a new request with a targeted CGImageRef.
+	@brief Create a new request with a targeted CGImage.
+	
+	@param	cgImage				The CGImageRef of the targeted image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
+	@param	options				A dictionary with options specifying auxilary information for the image.
+*/
+- (instancetype) initWithTargetedCGImage:(CGImageRef)cgImage orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
 
-	@param cgImage				The CGImageRef of the targeted image.
+
+/*!
+	@brief Create a new request with a targeted CGImage.
 	
+	@param	cgImage				The CGImageRef of the targeted image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
+	@param	options				A dictionary with options specifying auxilary information for the image.
 	@param	completionHandler	The block that is invoked when the request has been performed.
 */
-- (instancetype) initWithTargetedCGImage:(CGImageRef)cgImage completionHandler:(nullable VNRequestCompletionHandler)completionHandler NS_DESIGNATED_INITIALIZER;
+- (instancetype) initWithTargetedCGImage:(CGImageRef)cgImage orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
+
+
+
+
+#pragma mark • Targeting CIImage
 
 
 /*!
 	@brief Create a new request with a targeted CIImage.
+	
+	@param	ciImage				The CIImage of the targeted image.
+	@param	options				A dictionary with options specifying auxilary information for the image.
+*/
+- (instancetype) initWithTargetedCIImage:(CIImage *)ciImage options:(NSDictionary<VNImageOption, id> *)options;
+
 
-	@param ciImage		The CIImage of the targeted image.
+/*!
+	@brief Create a new request with a targeted CIImage.
+	
+	@param	ciImage				The CIImage of the targeted image.
+	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	completionHandler	The block that is invoked when the request has been performed.
 */
-- (instancetype) initWithTargetedCIImage:(CIImage*)ciImage;
+- (instancetype) initWithTargetedCIImage:(CIImage *)ciImage options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
 
 
 /*!
 	@brief Create a new request with a targeted CIImage.
+	
+	@param	ciImage				The CIImage of the targeted image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
+	@param	options				A dictionary with options specifying auxilary information for the image.
+*/
+- (instancetype) initWithTargetedCIImage:(CIImage *)ciImage orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
 
-	@param ciImage		The CIImage of the targeted image.
+
+/*!
+	@brief Create a new request with a targeted CIImage.
 	
+	@param	ciImage				The CIImage of the targeted image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
+	@param	options				A dictionary with options specifying auxilary information for the image.
 	@param	completionHandler	The block that is invoked when the request has been performed.
 */
-- (instancetype) initWithTargetedCIImage:(CIImage*)ciImage completionHandler:(nullable VNRequestCompletionHandler)completionHandler NS_DESIGNATED_INITIALIZER;
+- (instancetype) initWithTargetedCIImage:(CIImage *)ciImage orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
+
+
+
+
+#pragma mark • Targeting NSURL
 
 
 /*!
 	@brief Create a new request with a targeted image URL.
+	
+	@param	imageURL			The URL of the targeted image.
+	@param	options				A dictionary with options specifying auxilary information for the image.
+*/
+- (instancetype) initWithTargetedImageURL:(NSURL *)imageURL options:(NSDictionary<VNImageOption, id> *)options;
 
-	@param imageURL		The URL of the targeted image.
+
+/*!
+	@brief Create a new request with a targeted image URL.
+	
+	@param	imageURL			The URL of the targeted image.
+	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	completionHandler	The block that is invoked when the request has been performed.
 */
-- (instancetype) initWithTargetedImageURL:(NSURL*)imageURL;
+- (instancetype) initWithTargetedImageURL:(NSURL *)imageURL options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
 
 
 /*!
 	@brief Create a new request with a targeted image URL.
+	
+	@param	imageURL			The URL of the targeted image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
+	@param	options				A dictionary with options specifying auxilary information for the image.
+*/
+- (instancetype) initWithTargetedImageURL:(NSURL *)imageURL orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
+
 
-	@param imageURL				The URL of the targeted image.
+/*!
+	@brief Create a new request with a targeted image URL.
 	
+	@param	imageURL			The URL of the targeted image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
+	@param	options				A dictionary with options specifying auxilary information for the image.
 	@param	completionHandler	The block that is invoked when the request has been performed.
 */
-- (instancetype) initWithTargetedImageURL:(NSURL*)imageURL completionHandler:(nullable VNRequestCompletionHandler)completionHandler NS_DESIGNATED_INITIALIZER;
+- (instancetype) initWithTargetedImageURL:(NSURL *)imageURL orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
+
 
 
-/*!
-	@brief Create a new request that targets an image stored in an NSData.
 
-	@param imageData	The data of the targeted image.
+#pragma mark • Targeting NSData
+
+
+/*!
+	@brief Create a new request with a targeted image data.
+	
+	@param imageData			The data of the targeted image.
+	@param	options				A dictionary with options specifying auxilary information for the image.
 */
-- (instancetype) initWithTargetedImageData:(NSData*)imageData;
+- (instancetype) initWithTargetedImageData:(NSData *)imageData options:(NSDictionary<VNImageOption, id> *)options;
 
 
 /*!
-	@brief Create a new request that targets an image stored in an NSData.
+	@brief Create a new request with a targeted image data.
+	
+	@param imageData			The data of the targeted image.
+	@param	options				A dictionary with options specifying auxilary information for the image.
+	@param	completionHandler	The block that is invoked when the request has been performed.
+*/
+- (instancetype) initWithTargetedImageData:(NSData *)imageData options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
 
+
+/*!
+	@brief Create a new request with a targeted image data.
+	
 	@param imageData			The data of the targeted image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
+	@param	options				A dictionary with options specifying auxilary information for the image.
+*/
+- (instancetype) initWithTargetedImageData:(NSData *)imageData orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options;
+
+
+/*!
+	@brief Create a new request with a targeted image data.
 	
+	@param imageData			The data of the targeted image.
+	@param	orientation			The orientation of the image/buffer based on the EXIF specification. For details see kCGImagePropertyOrientation. The value has to be an integer from 1 to 8. This superceeds every other orientation information.
+	@param	options				A dictionary with options specifying auxilary information for the image.
 	@param	completionHandler	The block that is invoked when the request has been performed.
 */
-- (instancetype) initWithTargetedImageData:(NSData*)imageData completionHandler:(nullable VNRequestCompletionHandler)completionHandler NS_DESIGNATED_INITIALIZER;
+- (instancetype) initWithTargetedImageData:(NSData *)imageData orientation:(CGImagePropertyOrientation)orientation options:(NSDictionary<VNImageOption, id> *)options completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
 
 
 
-- (instancetype) init  NS_UNAVAILABLE;
-- (instancetype) initWithCompletionHandler:(nullable VNRequestCompletionHandler)completionHandler NS_UNAVAILABLE;
+
+
+
+
+- (instancetype) initWithTargetedCVPixelBuffer:(CVPixelBufferRef)pixelBuffer                                                                           API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedCVPixelBuffer:options:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));;
+- (instancetype) initWithTargetedCVPixelBuffer:(CVPixelBufferRef)pixelBuffer completionHandler:(nullable VNRequestCompletionHandler)completionHandler  API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedCVPixelBuffer:options:completionHandler:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
+
+- (instancetype) initWithTargetedCGImage:(CGImageRef)cgImage                                                                           API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedCGImage:options:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));;
+- (instancetype) initWithTargetedCGImage:(CGImageRef)cgImage completionHandler:(nullable VNRequestCompletionHandler)completionHandler  API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedCGImage:options:completionHandler:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
+
+- (instancetype) initWithTargetedCIImage:(CIImage *)ciImage                                                                           API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedCIImage:options:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));;
+- (instancetype) initWithTargetedCIImage:(CIImage *)ciImage completionHandler:(nullable VNRequestCompletionHandler)completionHandler  API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedCIImage:options:completionHandler:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
+
+- (instancetype) initWithTargetedImageURL:(NSURL *)imageURL                                                                           API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedImageURL:options:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));;
+- (instancetype) initWithTargetedImageURL:(NSURL *)imageURL completionHandler:(nullable VNRequestCompletionHandler)completionHandler  API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedImageURL:options:completionHandler:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
+
+- (instancetype) initWithTargetedImageData:(NSData *)imageData                                                                           API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedImageData:options:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));;
+- (instancetype) initWithTargetedImageData:(NSData *)imageData completionHandler:(nullable VNRequestCompletionHandler)completionHandler  API_DEPRECATED_WITH_REPLACEMENT("-initWithTargetedImageData:options:completionHandler:", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
 
 
 @end
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackObjectRequest.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackObjectRequest.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackObjectRequest.h	2017-07-14 06:01:07.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackObjectRequest.h	2017-07-28 00:47:39.000000000 -0400
@@ -14,10 +14,27 @@
 @class VNDetectedObjectObservation;
 
 
+/*!
+ @brief VNTrackObjectRequest tracks an object in a sequence of images.
+ @discussion The VNTrackObjectRequest is a general purpose object tracker. This tracker is used when the tracked entity does not have a special tracker, like VNTrackRectangleRequest. The VNTrackObjectRequest is initialized with VNDetectedObjectObservation that contains bounding box for the object of interest. This tracker is processed using one of the [VNSequenceRequestHandler performRequests:...] methods.
+ */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNTrackObjectRequest : VNTrackingRequest
 
+/*!
+ @brief Create a new request with detected object observation.
+ 
+ @param    observation          Detected object observation with bounding box info.
+ */
 - (instancetype) initWithDetectedObjectObservation:(VNDetectedObjectObservation *)observation;
+
+
+/*!
+ @brief Create a new request with detected object observation.
+ 
+ @param    observation          Detected object observation with bounding box info.
+ @param    completionHandler    The block that is invoked when the request has been performed.
+ */
 - (instancetype) initWithDetectedObjectObservation:(VNDetectedObjectObservation *)observation completionHandler:(nullable VNRequestCompletionHandler)completionHandler;
 
 - (instancetype) init   NS_UNAVAILABLE;
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackRectangleRequest.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackRectangleRequest.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackRectangleRequest.h	2017-07-14 06:01:07.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackRectangleRequest.h	2017-07-28 00:47:39.000000000 -0400
@@ -14,10 +14,33 @@
 @class VNRectangleObservation;
 
 
+/*!
+ @brief VNTrackRectangleRequest tracks a rectangle in a sequence of images.
+ @discussion The VNTrackRectangleRequest is a special tracker to track rectangular shape objects. The VNTrackRectangleRequest is initialized with a VNRectangleObservation object that contains a rectangle bounding box and four corners locations. VNRectangleObservation can be obtained by running rectangle detector  (VNDetectRectanglesRequest). The VNTrackRectangleRequest is processed using one of the [VNSequenceRequestHandler performRequests:...] methods.
+ @note The rectangular object doesn't have to look like a rectangle when projected into the plane of the image of interest. For example, it may look like trapezoid.
+ */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNTrackRectangleRequest : VNTrackingRequest
 
+/*!
+ @property property inputObservation
+ @abstract Rectangle observation, coming from rectangle detector (VNDetectRectanglesRequest), for initial tracker setup or returned from previous rectangle tracking iteration. The rectangle must be defined in normalized coordinates (size and origin between [0,1] with origin at lower left corner).
+ */
+
+
+/*!
+ @brief Create a new rectangle tracking request with rectangle observation.
+ 
+ @param    observation          Rectangle observation with bounding box and rectangle corners location info.
+ */
 - (instancetype) initWithRectangleObservation:(VNRectangleObservation *)observation;
+
+/*!
+ @brief Create a new rectangle tracking request with rectangle observation.
+ 
+ @param    observation          Rectangle observation with bounding box and rectangle corners location info.
+ @param    completionHandler    The block that is invoked when the request has been performed.
+ */
 - (instancetype) initWithRectangleObservation:(VNRectangleObservation *)observation completionHandler:(nullable VNRequestCompletionHandler)completionHandler  NS_DESIGNATED_INITIALIZER;
 
 - (instancetype) init   NS_UNAVAILABLE;
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackingRequest.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackingRequest.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackingRequest.h	2017-07-14 06:01:07.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackingRequest.h	2017-07-28 00:47:39.000000000 -0400
@@ -11,6 +11,9 @@
 NS_ASSUME_NONNULL_BEGIN
 
 
+/*!
+ @brief    Tracking level options to favor speed or location accuracy. The VNRequestTrackingLevelFast is the default option used by trackers.   
+ */
 typedef NS_ENUM(NSUInteger, VNRequestTrackingLevel)
 {
     VNRequestTrackingLevelAccurate = 0,
@@ -27,7 +30,7 @@
 
 /*!
  @property property inputObservation
- @abstract The starting object observation for initial tracker setup or returned from previous object tracking iteration. In general, unless documented in the request's documentation, the rectangle must be defined in normalized coordinates (size and origin between [0,1] with origin at LLC).
+ @abstract The observation object that defines a region to track. Providing an observation not returned from a tracker (e.g. user-defined, or from a detector) begins a new tracker for the sequence. Providing an observation that was returned from a tracker continues the use of that tracker, to track the region to the next frame. In general, unless documented in the request's documentation, the rectangle must be defined in normalized coordinates (both dimensions normalized to [0,1] with the origin at the lower-left corner).
 */
 @property (readwrite, nonatomic, strong) VNDetectedObjectObservation * inputObservation;
 
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h	2017-07-14 06:01:07.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h	2017-07-28 04:29:36.000000000 -0400
@@ -34,22 +34,34 @@
 typedef NSString *VNBarcodeSymbology NS_STRING_ENUM;
 
 VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyAztec API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
-VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE39 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
-VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE39Checksum API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
-VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE39FullASCII API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
-VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE39FullASCIIChecksum API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
-VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE93 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
-VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE93i API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
-VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE128 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCode39 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCode39Checksum API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCode39FullASCII API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCode39FullASCIIChecksum API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCode93 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCode93i API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCode128 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyDataMatrix API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyEAN8 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyEAN13 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
-VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyI2OF5 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
-VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyI2OF5Checksum API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyI2of5 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyI2of5Checksum API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyITF14 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyPDF417 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyQR API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyUPCE API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 
 
+
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE39                  API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode39", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE39Checksum          API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode39Checksum", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE39FullASCII         API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode39FullASCII", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE39FullASCIIChecksum API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode39FullASCIIChecksum", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE93                  API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode93", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE93i                 API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode93i", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCODE128                 API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode128", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyI2OF5                   API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyI2of5", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyI2OF5Checksum           API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyI2of5Checksum", macos(10.13, 10.13), ios(11.0, 11.0), tvos(11.0, 11.0));
+
+
 #endif /* VNTYPES_H */
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.apinotes	2017-07-28 00:47:39.000000000 -0400
@@ -0,0 +1,52 @@
+---
+Name: Vision
+
+Globals:
+- Name: VNBarcodeSymbologyAztec
+  SwiftName: Aztec
+- Name: VNBarcodeSymbologyCODE39
+  SwiftName: Code39
+- Name: VNBarcodeSymbologyCODE39Checksum
+  SwiftName: Code39Checksum
+- Name: VNBarcodeSymbologyCODE39FullASCII
+  SwiftName: Code39FullASCII
+- Name: VNBarcodeSymbologyCODE39FullASCIIChecksum
+  SwiftName: Code39FullASCIIChecksum
+- Name: VNBarcodeSymbologyCODE93
+  SwiftName: Code93
+- Name: VNBarcodeSymbologyCODE93i
+  SwiftName: Code93i
+- Name: VNBarcodeSymbologyCODE128
+  SwiftName: Code128
+- Name: VNBarcodeSymbologyDataMatrix
+  SwiftName: DataMatrix
+- Name: VNBarcodeSymbologyEAN8
+  SwiftName: EAN8
+- Name: VNBarcodeSymbologyEAN13
+  SwiftName: EAN13
+- Name: VNBarcodeSymbologyI2OF5
+  SwiftName: I2of5
+- Name: VNBarcodeSymbologyI2OF5Checksum
+  SwiftName: I2of5Checksum
+- Name: VNBarcodeSymbologyITF14
+  SwiftName: ITF14
+- Name: VNBarcodeSymbologyPDF417
+  SwiftName: PDF417
+- Name: VNBarcodeSymbologyQR
+  SwiftName: QR
+- Name: VNBarcodeSymbologyUPCE
+  SwiftName: UPCE
+
+Classes:
+- Name: VNFaceLandmarkRegion2D
+  Properties:
+  - Name: normalizedPoints
+    PropertyKind: Instance
+    SwiftPrivate: true
+    Nullability: N
+  Methods:
+  - Selector: "pointsInImageOfSize:"
+    MethodKind: Instance
+    SwiftName: "__pointsInImage(imageSize:)"
+    SwiftPrivate: true
+    NullabilityOfRet: N

```