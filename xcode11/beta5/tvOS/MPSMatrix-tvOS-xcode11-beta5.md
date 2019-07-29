#MPSMatrix.framework

``` diff
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h	2019-07-25 17:47:37.000000000 -0400
@@ -44,13 +44,13 @@
  *              The MPSMatriceCopyDescriptor provides a container to list the operations.
  *              The operations occur in any order, and may not alias.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface  MPSMatrixCopyDescriptor : NSObject
 /*! @abstract   convenience allocator for single copies */
 +(nonnull instancetype) descriptorWithSourceMatrix: (MPSMatrix * __nonnull) sourceMatrix
                                  destinationMatrix: (MPSMatrix * __nonnull) destinationMatrix
                                            offsets: (MPSMatrixCopyOffsets) offsets
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0) );
 
 /*! @abstract       initialize a MPSMatrixCopyDescriptor with default values.
  *  @discussion     Use -setCopyOperationAtIndex:sourceMatrix:destinationMatrix:copyOffsets
@@ -62,7 +62,7 @@
 -(nonnull instancetype)     initWithDevice: (nonnull id <MTLDevice>) device
                                      count: (NSUInteger) count
 NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0) );
 
 /*! @abstract    Initialize a MPSMatrixCopyDescriptor using offsets generated on the CPU
  *  @discussion  This is for one at a time intialization of the copy operations
@@ -74,7 +74,7 @@
                    sourceMatrix: (MPSMatrix * __nonnull) sourceMatrix
               destinationMatrix: (MPSMatrix * __nonnull) destinationMatrix
                         offsets: (MPSMatrixCopyOffsets) offsets
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0) );
 
 
 /*! @abstract       Initialize a MPSMatrixCopyDescriptor using offsets generated on the GPU
@@ -93,14 +93,14 @@
                                   offsetVector: (MPSVector * __nullable) offsets
                                         offset: (NSUInteger) byteOffset
 NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0) );
 
 
 -(nonnull instancetype) init    NS_UNAVAILABLE;
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSMatrixCopy : MPSKernel
 
 /*
@@ -120,7 +120,7 @@
                   sourcesAreTransposed: (BOOL) sourcesAreTransposed
              destinationsAreTransposed: (BOOL) destinationsAreTransposed
 NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0) );
 
 /*! @abstract   The number of rows to copy for each copy operation */
 @property (nonatomic, readonly) NSUInteger copyRows;
@@ -190,7 +190,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 @end
 
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixDecomposition.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixDecomposition.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixDecomposition.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixDecomposition.h	2019-07-25 17:56:57.000000000 -0400
@@ -34,10 +34,10 @@
 typedef NS_ENUM( int, MPSMatrixDecompositionStatus)
 #endif
 {
-    MPSMatrixDecompositionStatusSuccess             MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  =   0,
-    MPSMatrixDecompositionStatusFailure             MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  =  -1,
-    MPSMatrixDecompositionStatusSingular            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  =  -2,
-    MPSMatrixDecompositionStatusNonPositiveDefinite MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  =  -3,
+    MPSMatrixDecompositionStatusSuccess             MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  =   0,
+    MPSMatrixDecompositionStatusFailure             MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  =  -1,
+    MPSMatrixDecompositionStatusSingular            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  =  -2,
+    MPSMatrixDecompositionStatusNonPositiveDefinite MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  =  -3,
 }
 #ifdef DOXYGEN
     MPSMatrixDecompositionStatus
@@ -60,7 +60,7 @@
  *              L is a unit lower triangular matrix and U is an upper triangular
  *              matrix.  P is a permutation matrix.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSMatrixDecompositionLU : MPSMatrixUnaryKernel
 
 /*!
@@ -144,7 +144,7 @@
  *              factorization is to be computed. L and U are lower and upper
  *              triangular matrices respectively.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSMatrixDecompositionCholesky : MPSMatrixUnaryKernel
 
 /*!
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h	2019-07-25 17:47:30.000000000 -0400
@@ -27,7 +27,7 @@
  *
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSMatrixFindTopK : MPSMatrixUnaryKernel
 
 /*! @property   sourceRows
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixMultiplication.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixMultiplication.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixMultiplication.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixMultiplication.h	2019-07-25 17:55:30.000000000 -0400
@@ -36,7 +36,7 @@
  *              and the scalar values alpha and beta.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface MPSMatrixMultiplication : MPSKernel
 /*! @property   resultMatrixOrigin
  *
@@ -147,7 +147,7 @@
                             resultRows: (NSUInteger) resultRows
                          resultColumns: (NSUInteger) resultColumns
                        interiorColumns: (NSUInteger) interiorColumns
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*!
  @discussion Use the above initialization method instead.
@@ -214,7 +214,7 @@
  *              and the scalar values alpha and beta.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSMatrixVectorMultiplication : MPSMatrixBinaryKernel
 
 /*!
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h	2019-07-25 17:56:57.000000000 -0400
@@ -22,10 +22,10 @@
 #endif
 {
     // Generate random bits according to the distribution of the underlying generator.
-    MPSMatrixRandomDistributionDefault    MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13)) MPS_SWIFT_NAME(default) = 1U,
+    MPSMatrixRandomDistributionDefault    MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13)) MPS_SWIFT_NAME(default) = 1U,
     
     // Generate uniformly distributed random floating point values in the interval [0, 1).
-    MPSMatrixRandomDistributionUniform    MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13)) MPS_SWIFT_NAME(uniform) = 2U
+    MPSMatrixRandomDistributionUniform    MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13)) MPS_SWIFT_NAME(uniform) = 2U
 };
 
 /*!
@@ -33,7 +33,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion Decribes properties of a distribution of random values.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13))
 @interface MPSMatrixRandomDistributionDescriptor : NSObject <NSCopying>
 
 /*! @property   distributionType
@@ -83,7 +83,7 @@
  *  @class      MPSMatrixRandom
  *  @discussion Kernels that implement random number generation.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13))
 @interface  MPSMatrixRandom : MPSKernel
 
 /*! @property   destinationDataType
@@ -147,7 +147,7 @@
  *              For further details see:
  *          Mutsuo Saito. A Variant of Mersenne Twister Suitable for Graphic Processors. arXiv:1005.4973
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13))
 @interface  MPSMatrixRandomMTGP32 : MPSMatrixRandom
 
 /*!
@@ -196,7 +196,7 @@
  *              For further details see:
  *          John K. Salmon, Mark A. Moraes, Ron O. Dror, and David E. Shaw. Parallel Random Numbers: As Easy as 1, 2, 3.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13))
 @interface  MPSMatrixRandomPhilox : MPSMatrixRandom
 
 /*!
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h	2019-07-25 17:47:30.000000000 -0400
@@ -30,7 +30,7 @@
  *              of the matrix as feature channels, that is the sum runs over column indices.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSMatrixSoftMax : MPSMatrixUnaryKernel
 
 /*! @property   sourceRows
@@ -79,7 +79,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id<MTLDevice>) device
 NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0) );
 
 
 /*!
@@ -119,7 +119,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*!
  *  @abstract   Make a copy of this kernel for a new device - @see MPSKernel
@@ -154,7 +154,7 @@
  *              of the matrix as feature channels, that is the sum runs over column indices.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSMatrixLogSoftMax : MPSMatrixSoftMax
 
 @end // MPSMatrixLogSoftMax
@@ -176,7 +176,7 @@
  *              gradient of the loss function with respect to Y.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface MPSMatrixSoftMaxGradient : MPSMatrixBinaryKernel
 
 /*! @property   sourceRows
@@ -287,7 +287,7 @@
  *              the output of the forward MPSMatrixLogSoftMax operation, and dL_dY is the
  *              gradient of the loss function with respect to Y.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface MPSMatrixLogSoftMaxGradient : MPSMatrixSoftMaxGradient
 
 @end // MPSMatrixLogSoftMaxGradient
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSolve.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSolve.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSolve.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSolve.h	2019-07-25 17:56:57.000000000 -0400
@@ -29,7 +29,7 @@
  *              equations are to be solved.  X is the resulting matrix of
  *              solutions.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSMatrixSolveTriangular : MPSMatrixBinaryKernel
 
 /*!
@@ -129,7 +129,7 @@
  *              Where op(A) is A**T or A.  B is the array of right hand sides for which
  *              the equations are to be solved.  X is the resulting matrix of solutions.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSMatrixSolveLU : MPSMatrixBinaryKernel
 /*!
  *  @abstract   Initialize an MPSMatrixSolveLU object on a device
@@ -208,7 +208,7 @@
  *              right hand sides for which the equations are to be solved.
  *              X is the resulting matrix of solutions.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSMatrixSolveCholesky : MPSMatrixBinaryKernel
 /*!
  *  @abstract   Initialize an MPSMatrixSolveCholesky object on a device
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h	2019-07-25 17:47:30.000000000 -0400
@@ -29,7 +29,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion A MPSMatrixUnaryKernel consumes one MPSMatrix and produces one MPSMatrix.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSMatrixUnaryKernel : MPSKernel
 
 /*! @property   sourceMatrixOrigin
@@ -78,7 +78,7 @@
  *  @discussion A MPSMatrixBinaryKernel consumes two MPSMatrix objects and produces
  *              one MPSMatrix object.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSMatrixBinaryKernel : MPSKernel
 /*! @property   primarySourceMatrixOrigin
  *

```