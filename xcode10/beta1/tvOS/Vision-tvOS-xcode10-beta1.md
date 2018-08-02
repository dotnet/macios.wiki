#Vision.framework
https://github.com/xamarin/xamarin-macios/pull/4321

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNCoreMLRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNCoreMLRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNCoreMLRequest.h	2018-04-25 17:03:25.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNCoreMLRequest.h	2018-05-30 21:11:09.000000000 -0700
@@ -4,19 +4,21 @@
 //
 //  Copyright © 2017 Apple Inc. All rights reserved.
 //
-#import <Vision/VNRequest.h>
+
 #import <CoreML/CoreML.h>
 
+#import <Vision/VNRequest.h>
+#import <Vision/VNTypes.h>
 
-NS_ASSUME_NONNULL_BEGIN
 
+NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 
 /*!
 	@brief The VNCoreMLModel uses an CoreML based model and prepares it for use with VNCoreMLRequests.
  */
 
+API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
 @interface VNCoreMLModel : NSObject
 
 - (instancetype) init  NS_UNAVAILABLE;
@@ -72,4 +74,9 @@
 
 @end
 
+
+API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0))
+static const NSUInteger VNCoreMLRequestRevision1 = 1;
+
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectBarcodesRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectBarcodesRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectBarcodesRequest.h	2018-04-25 17:03:25.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectBarcodesRequest.h	2018-05-30 21:11:09.000000000 -0700
@@ -6,6 +6,7 @@
 //
 
 #import <Vision/VNRequest.h>
+#import <Vision/VNTypes.h>
 
 
 NS_ASSUME_NONNULL_BEGIN
@@ -29,8 +30,6 @@
 @property (class, nonatomic, readonly, copy) NSArray<VNBarcodeSymbology> *supportedSymbologies;
 
 
-
-
 /*!
 	@discussion The collection of barcode symbologies that are to be detected in the image.  The default is to scan for all possible symbologies.
 */
@@ -39,4 +38,8 @@
 @end
 
 
+API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0))
+static const NSUInteger VNDetectBarcodesRequestRevision1 = 1;
+
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceLandmarksRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceLandmarksRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceLandmarksRequest.h	2018-04-25 17:03:25.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceLandmarksRequest.h	2018-05-30 21:11:09.000000000 -0700
@@ -9,7 +9,6 @@
 #import <Vision/VNFaceObservationAccepting.h>
 
 
-
 NS_ASSUME_NONNULL_BEGIN
 
 
@@ -23,4 +22,11 @@
 @end
 
 
+API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0))
+static const NSUInteger VNDetectFaceLandmarksRequestRevision1 = 1;
+
+API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0))
+static const NSUInteger VNDetectFaceLandmarksRequestRevision2 = 2;
+
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceRectanglesRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceRectanglesRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceRectanglesRequest.h	2018-04-25 17:03:25.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceRectanglesRequest.h	2018-05-30 21:11:09.000000000 -0700
@@ -21,5 +21,11 @@
 @end
 
 
+API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0))
+static const NSUInteger VNDetectFaceRectanglesRequestRevision1 = 1;
+
+API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0))
+static const NSUInteger VNDetectFaceRectanglesRequestRevision2 = 2;
+
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHorizonRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHorizonRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHorizonRequest.h	2018-04-25 17:03:25.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectHorizonRequest.h	2018-05-30 21:11:09.000000000 -0700
@@ -21,4 +21,8 @@
 @end
 
 
+API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0))
+static const NSUInteger VNDetectHorizonRequestRevision1 = 1;
+
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectRectanglesRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectRectanglesRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectRectanglesRequest.h	2018-04-25 17:03:25.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectRectanglesRequest.h	2018-05-30 21:11:09.000000000 -0700
@@ -6,6 +6,7 @@
 //
 
 #import <Vision/VNRequest.h>
+#import <Vision/VNTypes.h>
 
 
 NS_ASSUME_NONNULL_BEGIN
@@ -53,4 +54,8 @@
 @end
 
 
+API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0))
+static const NSUInteger VNDetectRectanglesRequestRevision1 = 1;
+
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTextRectanglesRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTextRectanglesRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTextRectanglesRequest.h	2018-04-25 17:03:25.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectTextRectanglesRequest.h	2018-05-30 21:11:09.000000000 -0700
@@ -20,10 +20,14 @@
 @interface VNDetectTextRectanglesRequest : VNImageBasedRequest
 
 /*!
-	@brief Specify whether or not the bounding boxes of individual characters should also be returned in the resultant VNTextObservations.
+	@brief Specify whether or not the bounding boxes of individual characters should also be returned in the resultant VNTextObservations. Default is NO.
 */
 @property (readwrite, nonatomic, assign) BOOL reportCharacterBoxes;
 
 @end
 
+
+API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0))
+static const NSUInteger VNDetectTextRectanglesRequestRevision1 = 1;
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNError.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNError.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNError.h	2018-04-25 17:03:25.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNError.h	2018-05-30 21:11:09.000000000 -0700
@@ -5,6 +5,9 @@
 //  Copyright © 2017 Apple Inc. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
+
+
 extern NSString* const VNErrorDomain API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 
 
@@ -25,6 +28,6 @@
     VNErrorInvalidOperation,
     VNErrorInvalidImage,
     VNErrorInvalidArgument,
-    VNErrorInvalidModel
+    VNErrorInvalidModel,
+    VNErrorUnsupportedRevision API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0))
 };
-
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNFaceObservationAccepting.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNFaceObservationAccepting.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNFaceObservationAccepting.h	2018-04-25 17:03:25.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNFaceObservationAccepting.h	2018-05-30 21:11:09.000000000 -0700
@@ -5,12 +5,15 @@
 //  Copyright © 2017 Apple Inc. All rights reserved.
 //
 
-@class VNFaceObservation;
+#import <Foundation/Foundation.h>
 
 
 NS_ASSUME_NONNULL_BEGIN
 
 
+@class VNFaceObservation;
+
+
 /*!
 	@brief A protocol that allows a user to provide an input collection of VNFaceObservations as part of a request. The protocol can be adopted by request objects that request additional information about detected faces, such as facial landmarks. 
 */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNImageRegistrationRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNImageRegistrationRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNImageRegistrationRequest.h	2018-04-25 17:03:25.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNImageRegistrationRequest.h	2018-05-30 21:11:09.000000000 -0700
@@ -32,6 +32,9 @@
 @end
 
 
+static const NSUInteger VNTranslationalImageRegistrationRequestRevision1 = 1;
+
+
 
 /*!
 	@brief An image registration request that will calculate a homographic transformation for morphing a "floating" image onto an unchanging "reference" image.
@@ -44,4 +47,7 @@
 @end
 
 
+static const NSUInteger VNHomographicImageRegistrationRequestRevision1 = 1;
+
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h	2018-04-27 19:40:06.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNObservation.h	2018-05-31 01:40:45.000000000 -0700
@@ -11,6 +11,7 @@
 #import <simd/simd.h>
 
 #import <Vision/VNTypes.h>
+#import <Vision/VNRequestRevisionProviding.h>
 
 
 /*!
@@ -18,12 +19,14 @@
  */
 
 
+NS_ASSUME_NONNULL_BEGIN
+
+
 @class CIBarcodeDescriptor;
 @class MLFeatureValue;
 @class VNFaceLandmarks2D;
 
 
-NS_ASSUME_NONNULL_BEGIN
 
 /*!
  @class VNObservation
@@ -31,10 +34,10 @@
  
  */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
-@interface VNObservation : NSObject < NSCopying, NSSecureCoding >
+@interface VNObservation : NSObject < NSCopying, NSSecureCoding, VNRequestRevisionProviding >
 
 /*!
- * @brief The unique identifier assigned to an observation.
+   @brief The unique identifier assigned to an observation.
  */
 @property (readonly, nonatomic, strong) NSUUID *uuid;
 
@@ -61,6 +64,8 @@
  */
 + (instancetype)observationWithBoundingBox:(CGRect)boundingBox;
 
++ (instancetype)observationWithRequestRevision:(NSUInteger)requestRevision boundingBox:(CGRect)boundingBox API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0));
+
 /*!
     @brief The bounding box of the detected object. The coordinates are normalized to the dimensions of the processed image, with the origin at the image's lower-left corner.
  */
@@ -80,10 +85,25 @@
 @interface VNFaceObservation: VNDetectedObjectObservation
 
 /*!
+ @brief create a new VNFaceObservation with a normalized bounding box, roll and yaw
+ */
++ (instancetype)faceObservationWithRequestRevision:(NSUInteger)requestRevision boundingBox:(CGRect)boundingBox roll:(nullable NSNumber *)roll yaw:(nullable NSNumber *)yaw API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0));
+
+/*!
  @brief The face landmarks populated by the VNDetectFaceLandmarksRequest. This is set to nil if only a VNDetectFaceRectanglesRequest was performed.
  */
 @property (readonly, nonatomic, strong, nullable)  VNFaceLandmarks2D *landmarks;
 
+/*!
+ @brief Face roll angle populated by VNDetectFaceRectanglesRequest. The roll is reported in radians, positive angle corresponds to counterclockwise direction, range [-Pi, Pi). nil value indicated that the roll angle hasn't been computed
+ */
+@property (readonly, nonatomic, strong, nullable) NSNumber *roll API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0));
+
+/*!
+ @brief Face yaw angle populated by VNDetectFaceRectanglesRequest. The yaw is reported in radians, positive angle corresponds to counterclockwise direction, range [-Pi/2, Pi/2). nil value indicated that the yaw angle hasn't been computed
+ */
+@property (readonly, nonatomic, strong, nullable) NSNumber *yaw API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0));
+
 @end
 
 /*!
@@ -104,6 +124,18 @@
 @end
 
 /*!
+ @class VNRecognizedObjectObservation
+ @superclass VNDetectedObjectObservation
+ @brief VNRecognizedObjectObservation is a VNDetectedObjectObservation with an array of classifications that classify the recognized object. The confidence of the classifications sum up to 1.0. It is common practice to multiply the classification confidence with the confidence of this observation.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0))
+@interface VNRecognizedObjectObservation : VNDetectedObjectObservation
+
+@property (readonly, nonatomic, copy) NSArray<VNClassificationObservation *> *labels;
+
+@end
+
+/*!
  @class VNCoreMLFeatureValueObservation
  @superclass VNObservation
  @brief VNCoreMLFeatureValueObservation returns the prediction of a model as an MLFeatureValue.
@@ -163,7 +195,7 @@
  @brief VNTextObservation Describes a text area detected by the VNRequestNameDetectTextRectangles request.
  */
 API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0))
-@interface VNTextObservation : VNDetectedObjectObservation
+@interface VNTextObservation : VNRectangleObservation
 
 /*!
 	@brief		Array of individual character bounding boxes found within the observation's boundingBox.
@@ -251,6 +283,4 @@
 @end
 
 
-
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequest.h	2018-04-25 17:11:32.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequest.h	2018-05-30 21:11:09.000000000 -0700
@@ -6,14 +6,13 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <CoreGraphics/CoreGraphics.h>
 #import <Metal/Metal.h>
-#import <Vision/VNObservation.h>
 
 
 NS_ASSUME_NONNULL_BEGIN
 
 
-
 /*!
  @header VNRequest The VNRequest class is the object a client uses to describe any computer vision task to be performed by the Vision framework. They are submitted to a request handler in order to perform the task, and the resulting VNObservations are placed in the results property of the VNRequest.
  */
@@ -77,9 +76,33 @@
 @property (readonly, nonatomic, copy, nullable) VNRequestCompletionHandler completionHandler;
 
 
+/*!
+ @abstract The specific algorithm or implementation revision that is to be used to perform the request.
+ */
+@property (readwrite, nonatomic, assign) NSUInteger revision API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0));
+
+
+/*!
+ @abstract Provides the collection of currently-supported algorithm or implementation versions for the class of request.
+ @discussion This method allows clients to introspect at runtime what capabilities are available for each class of VNRequest in the Vision framework.
+ */
+@property (class, readonly, nonatomic, copy) NSIndexSet* supportedRevisions API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0));
+
+/*! @abstract Provides the revision of the request that was latest for the particular SDK that was linked with the client application. */
+@property (class, readonly, nonatomic, assign) NSUInteger defaultRevision API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0));
+
+/*! @abstract Provides the current revison supported by the request. */
+@property (class, readonly, nonatomic, assign) NSUInteger currentRevision API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0));
+
 @end
 
 
+/*!
+	@brief	A value that indicates that the request revision is either unknown or not applicable.
+*/
+API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0))
+static const NSUInteger VNRequestRevisionUnspecified = 0;
+
 
 
 /*!
@@ -98,8 +121,6 @@
 @end
 
 
-
-
 NS_ASSUME_NONNULL_END
 
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h	2017-11-05 15:57:23.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestHandler.h	2018-05-18 10:05:25.000000000 -0700
@@ -13,20 +13,17 @@
 
 
 #import <Foundation/Foundation.h>
-
 #import <CoreVideo/CVPixelBuffer.h>
-
 #import <CoreImage/CoreImage.h>
-
 #import <ImageIO/ImageIO.h>
 
 #import <Vision/VNDefines.h>
 #import <Vision/VNRequest.h>
 
 
-
 NS_ASSUME_NONNULL_BEGIN
 
+
 /*!
  @brief Options keys passed into the VNImageRequestHandler creations or requests that take an auxiliary image. These are options that either describe specific properties of an image like the VNImageOptionCameraIntrinsics or how an image needs to be handled like the VNImageOptionCIContext.
 */
@@ -340,7 +337,6 @@
  */
 - (BOOL)performRequests:(NSArray<VNRequest *> *)requests onImageData:(NSData*)imageData orientation:(CGImagePropertyOrientation)orientation error:(NSError **)error;
 
-
 @end
 
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestRevisionProviding.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestRevisionProviding.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestRevisionProviding.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNRequestRevisionProviding.h	2018-05-30 21:11:09.000000000 -0700
@@ -0,0 +1,26 @@
+//
+//  VNRequestRevisionProviding.h
+//  Vision
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+
+API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0))
+@protocol VNRequestRevisionProviding
+@required
+
+/*!
+	@brief	The revision of the VNRequest subclass that was used to generate the object that implements this protocol.
+ */
+@property (readonly, nonatomic, assign) NSUInteger requestRevision;
+
+@end
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h	2018-04-25 17:11:32.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTargetedImageRequest.h	2018-05-30 21:11:09.000000000 -0700
@@ -5,13 +5,11 @@
 //  Copyright © 2017 Apple Inc. All rights reserved.
 //
 
-#import <Vision/VNRequest.h>
-#import <Vision/VNRequestHandler.h>
-
 #import <CoreVideo/CVPixelBuffer.h>
-
 #import <CoreImage/CoreImage.h>
 
+#import <Vision/VNRequest.h>
+#import <Vision/VNRequestHandler.h>
 
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackObjectRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackObjectRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackObjectRequest.h	2018-04-25 17:03:25.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackObjectRequest.h	2018-05-30 21:11:09.000000000 -0700
@@ -43,4 +43,8 @@
 @end
 
 
+API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0))
+static const NSUInteger VNTrackObjectRequestRevision1 = 1;
+
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackRectangleRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackRectangleRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackRectangleRequest.h	2018-04-25 17:03:25.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackRectangleRequest.h	2018-05-30 21:11:09.000000000 -0700
@@ -49,4 +49,8 @@
 @end
 
 
+API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0))
+static const NSUInteger VNTrackRectangleRequestRevision1 = 1;
+
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackingRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackingRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackingRequest.h	2018-04-25 17:03:25.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTrackingRequest.h	2018-05-30 21:11:09.000000000 -0700
@@ -11,6 +11,9 @@
 NS_ASSUME_NONNULL_BEGIN
 
 
+@class VNDetectedObjectObservation;
+
+
 /*!
  @brief    Tracking level options to favor speed or location accuracy. The VNRequestTrackingLevelFast is the default option used by trackers.   
  */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h	2018-04-25 17:03:25.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h	2018-05-30 21:11:09.000000000 -0700
@@ -5,9 +5,6 @@
 //  Copyright © 2017 Apple Inc. All rights reserved.
 //
 
-#ifndef VNTYPES_H
-#define VNTYPES_H
-
 #import <Foundation/Foundation.h>
 
 #import <Vision/VNDefines.h>
@@ -51,4 +48,3 @@
 VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyQR API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyUPCE API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 
-#endif /* VNTYPES_H */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNUtils.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNUtils.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNUtils.h	2018-04-25 17:03:25.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNUtils.h	2018-05-30 21:11:09.000000000 -0700
@@ -5,11 +5,14 @@
 //  Copyright © 2017 Apple Inc. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
 #import <simd/simd.h>
+
 #import <Vision/VNDefines.h>
 
 
+NS_ASSUME_NONNULL_BEGIN
 
 
 /*!
@@ -37,7 +40,7 @@
 
 	@param	imageHeight				The pixel height of the image.
 
-	@return the point in image coordinates.
+	@return the point in normalized coordinates.
 */
 VN_EXPORT CGPoint VNImagePointForNormalizedPoint(CGPoint normalizedPoint, size_t imageWidth, size_t imageHeight) API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 
@@ -57,7 +60,7 @@
 
 
 /*!
-	@discussion	Returns a region of interest rectangle in pixel coordinates.
+	@discussion	Returns an image rectangle in normalized coordinates.
 
 	@param	imageRect				The rectangle in image coordinate space.
 	
@@ -100,3 +103,6 @@
 	@return	the face landmark point in image coordinates.
 */
 VN_EXPORT CGPoint VNImagePointForFaceLandmarkPoint(vector_float2 faceLandmarkPoint, CGRect faceBoundingBox, size_t imageWidth, size_t imageHeight) API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.h	2018-04-25 17:03:25.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/Vision.h	2018-05-30 21:11:09.000000000 -0700
@@ -6,13 +6,14 @@
 //
 #import <Foundation/Foundation.h>
 
-
 #import <Vision/VNDefines.h>
 #import <Vision/VNTypes.h>
 #import <Vision/VNError.h>
 #import <Vision/VNUtils.h>
 #import <Vision/VNFaceLandmarks.h>
 #import <Vision/VNRequest.h>
+#import <Vision/VNRequestRevisionProviding.h>
+#import <Vision/VNFaceObservationAccepting.h>
 #import <Vision/VNDetectBarcodesRequest.h>
 #import <Vision/VNDetectFaceRectanglesRequest.h>
 #import <Vision/VNDetectFaceLandmarksRequest.h>
@@ -28,5 +29,6 @@
 #import <Vision/VNTrackObjectRequest.h>
 #import <Vision/VNTrackRectangleRequest.h>
 
+
 /* The version of the Vision framework */
 VN_EXPORT double VNVisionVersionNumber API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));

```