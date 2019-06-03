#MPSMatrix.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrix.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrix.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrix.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrix.h	2019-06-02 01:37:59.000000000 -0400
@@ -12,4 +12,5 @@
 #import <MPSMatrix/MPSMatrixCombination.h>
 #import <MPSMatrix/MPSMatrixSoftMax.h>
 #import <MPSMatrix/MPSMatrixFindTopK.h>
+#import <MPSMatrix/MPSMatrixRandom.h>
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h	2018-10-19 17:06:40.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h	2019-06-01 16:49:33.000000000 -0400
@@ -44,13 +44,13 @@
  *              The MPSMatriceCopyDescriptor provides a container to list the operations.
  *              The operations occur in any order, and may not alias.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSMatrixCopyDescriptor : NSObject
 /*! @abstract   convenience allocator for single copies */
 +(nonnull instancetype) descriptorWithSourceMatrix: (MPSMatrix * __nonnull) sourceMatrix
                                  destinationMatrix: (MPSMatrix * __nonnull) destinationMatrix
                                            offsets: (MPSMatrixCopyOffsets) offsets
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0) );
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
 
 /*! @abstract       initialize a MPSMatrixCopyDescriptor with default values.
  *  @discussion     Use -setCopyOperationAtIndex:sourceMatrix:destinationMatrix:copyOffsets
@@ -62,7 +62,7 @@
 -(nonnull instancetype)     initWithDevice: (nonnull id <MTLDevice>) device
                                      count: (NSUInteger) count
 NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0) );
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
 
 /*! @abstract    Initialize a MPSMatrixCopyDescriptor using offsets generated on the CPU
  *  @discussion  This is for one at a time intialization of the copy operations
@@ -74,7 +74,7 @@
                    sourceMatrix: (MPSMatrix * __nonnull) sourceMatrix
               destinationMatrix: (MPSMatrix * __nonnull) destinationMatrix
                         offsets: (MPSMatrixCopyOffsets) offsets
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0) );
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
 
 
 /*! @abstract       Initialize a MPSMatrixCopyDescriptor using offsets generated on the GPU
@@ -93,14 +93,14 @@
                                   offsetVector: (MPSVector * __nullable) offsets
                                         offset: (NSUInteger) byteOffset
 NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0) );
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
 
 
 -(nonnull instancetype) init    NS_UNAVAILABLE;
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSMatrixCopy : MPSKernel
 
 /*
@@ -120,7 +120,7 @@
                   sourcesAreTransposed: (BOOL) sourcesAreTransposed
              destinationsAreTransposed: (BOOL) destinationsAreTransposed
 NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0) );
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
 
 /*! @abstract   The number of rows to copy for each copy operation */
 @property (nonatomic, readonly) NSUInteger copyRows;
@@ -190,7 +190,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixDecomposition.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixDecomposition.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixDecomposition.h	2018-10-19 17:06:40.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixDecomposition.h	2019-06-01 16:49:33.000000000 -0400
@@ -34,10 +34,10 @@
 typedef NS_ENUM( int, MPSMatrixDecompositionStatus)
 #endif
 {
-    MPSMatrixDecompositionStatusSuccess             MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))  =   0,
-    MPSMatrixDecompositionStatusFailure             MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))  =  -1,
-    MPSMatrixDecompositionStatusSingular            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))  =  -2,
-    MPSMatrixDecompositionStatusNonPositiveDefinite MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))  =  -3,
+    MPSMatrixDecompositionStatusSuccess             MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  =   0,
+    MPSMatrixDecompositionStatusFailure             MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  =  -1,
+    MPSMatrixDecompositionStatusSingular            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  =  -2,
+    MPSMatrixDecompositionStatusNonPositiveDefinite MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  =  -3,
 }
 #ifdef DOXYGEN
     MPSMatrixDecompositionStatus
@@ -60,7 +60,7 @@
  *              L is a unit lower triangular matrix and U is an upper triangular
  *              matrix.  P is a permutation matrix.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSMatrixDecompositionLU : MPSMatrixUnaryKernel
 
 /*!
@@ -144,7 +144,7 @@
  *              factorization is to be computed. L and U are lower and upper
  *              triangular matrices respectively.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSMatrixDecompositionCholesky : MPSMatrixUnaryKernel
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h	2019-06-01 16:49:34.000000000 -0400
@@ -27,7 +27,7 @@
  *
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSMatrixFindTopK : MPSMatrixUnaryKernel
 
 /*! @property   sourceRows
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixMultiplication.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixMultiplication.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixMultiplication.h	2018-10-19 17:06:40.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixMultiplication.h	2019-06-01 16:49:33.000000000 -0400
@@ -10,6 +10,7 @@
 
 #import <MPSCore/MPSKernel.h>
 #import <MPSMatrix/MPSMatrixTypes.h>
+#import <MPSCore/MPSNDArray.h>
 
 /*!
  *  @class      MPSMatrixMultiplication
@@ -35,7 +36,7 @@
  *              and the scalar values alpha and beta.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface MPSMatrixMultiplication : MPSKernel
 /*! @property   resultMatrixOrigin
  *
@@ -146,7 +147,7 @@
                             resultRows: (NSUInteger) resultRows
                          resultColumns: (NSUInteger) resultColumns
                        interiorColumns: (NSUInteger) interiorColumns
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*!
  @discussion Use the above initialization method instead.
@@ -213,7 +214,7 @@
  *              and the scalar values alpha and beta.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSMatrixVectorMultiplication : MPSMatrixBinaryKernel
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h	2019-06-01 16:44:14.000000000 -0400
@@ -0,0 +1,227 @@
+//
+//  MPSMatrixRandom.h
+//  MPS
+//
+//  Created by Justin Voo on 5/1/19.
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#ifndef MPSMatrixRandom_h
+#define MPSMatrixRandom_h
+
+#import <MPSCore/MPSKernel.h>
+#import <MPSMatrix/MPSMatrixTypes.h>
+
+/*! @enum       MPSMatrixRandomDistribution
+ *  @abstract   Type of distribution from which to generate values.
+ */
+#if defined(DOXYGEN)
+    typedef enum MPSMatrixRandomDistribution
+#else
+    typedef NS_OPTIONS(NSUInteger, MPSMatrixRandomDistribution)
+#endif
+{
+    // Generate random bits according to the distribution of the underlying generator.
+    MPSMatrixRandomDistributionDefault    MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13)) MPS_SWIFT_NAME(default)           = 1U,
+    
+    // Generate uniformly distributed random floating point values in the interval [0, 1).
+    MPSMatrixRandomDistributionUniform    MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13)) MPS_SWIFT_NAME(uniform) = 2U
+};
+
+/*!
+ *  @class      MPSMatrixRandomDistributionDescriptor
+ *  @dependency This depends on Metal.framework
+ *  @discussion Decribes properties of a distribution of random values.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+@interface MPSMatrixRandomDistributionDescriptor : NSObject <NSCopying>
+
+/*! @property   distributionType
+ *  @abstract   The type of distribution.
+ */
+@property (readwrite, nonatomic) MPSMatrixRandomDistribution distributionType;
+
+/*! @property   minimum
+ *  @abstract   For distributions of values bounded below, this value describes the minimum.
+ */
+@property (readwrite, nonatomic) float minimum;
+
+/*! @property   maximum
+ *  @abstract   For distributions of values bounded above, this value describes the maximum.
+ */
+@property (readwrite, nonatomic) float maximum;
+
+/*! @property   mean
+ *  @abstract   The value to use for distributions described by their mean.
+ */
+@property (readwrite, nonatomic) float mean;
+
+/*! @property   standardDeviation
+ *  @abstract   The value to use for distributions described by their standardDeviation.
+ */
+@property (readwrite, nonatomic) float standardDeviation;
+
+/*!
+ *  @abstract  Make a descriptor for a uniform distribution of floating point values in
+ *              the range [minimum, maximum).
+ *  @param     minimum  The lower bound of the range.
+ *  @param     maximum  The upper bound of the range.
+ *  @return    A valid MPSMatrixRandomDistribution object or nil, if failure.
+ */
++(nonnull MPSMatrixRandomDistributionDescriptor*) uniformDistributionDescriptorWithMinimum: (float) minimum
+                                                                                   maximum: (float) maximum;
+
+/*!
+ *  @abstract  Make a descriptor for a default distribution.
+ *  @return    A valid MPSMatrixRandomDistribution object or nil, if failure.
+ */
++(nonnull MPSMatrixRandomDistributionDescriptor*) defaultDistributionDescriptor;
+
+@end    /* MPSMatrixRandomDistributionDescriptor */
+
+/*!
+ *  @class      MPSMatrixRandom
+ *  @discussion Kernels that implement random number generation.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+@interface  MPSMatrixRandom : MPSKernel
+
+/*! @property   destinationDataType
+ *  @discussion The type of the data which makes up the values of the result.
+ *              Supported values are:
+ *                  MPSDataTypeUInt32
+ *                  MPSDataTypeFloat32
+ *
+ *              Default is MPSDataTypeUInt32
+ */
+@property (readonly, nonatomic) MPSDataType destinationDataType;
+
+/*! @property   distributionType
+ *  @discussion The distribution from which to generate random values.
+ *
+ *              Default is MPSMatrixRandomDistributionDefault
+ */
+@property (readonly, nonatomic) MPSMatrixRandomDistribution distributionType;
+
+/*! @property   batchStart
+ *
+ *  @discussion The starting index in the destination batch.
+ */
+@property (readwrite, nonatomic) NSUInteger batchStart;
+
+/*! @property   batchSize
+ *
+ *  @discussion The size of the batch to process.
+ */
+@property (readwrite, nonatomic) NSUInteger batchSize;
+
+/*
+ * You must use one of the sub-classes of MPSMatrixRandom.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+/*!
+ *  @abstract   Encode a MPSKernel into a command Buffer.
+ *  @param      commandBuffer       A valid MTLCommandBuffer to receive the encoded filter
+ *  @param      destinationVector   A valid MPSVector to contain the result.
+ */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+            destinationVector: (MPSVector* __nonnull) destinationVector
+MPS_SWIFT_NAME(encode(commandBuffer:destinationVector:));
+
+@end  /* MPSMatrixRandom */
+
+/*!
+ *  @class      MPSMatrixRandomMTGP32
+ *  @discussion Generates random numbers using a Mersenne Twister algorithm
+ *              suitable for GPU execution.  It uses a period of 2**11214.
+ *              For further details see:
+ *          Mutsuo Saito. A Variant of Mersenne Twister Suitable for Graphic Processors. arXiv:1005.4973
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+@interface  MPSMatrixRandomMTGP32 : MPSMatrixRandom
+
+/*!
+ *  @abstract   initialize a MPSMatrixRandomMTGP32 filter to generate 32-bit unsigned
+ *              integer values with an initial seed of 0.
+ *  @param      device          The device the filter will run on
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device;
+
+/*!
+ *  @abstract   initialize a MPSMatrixRandomMTGP32 filter
+ *  @param      device                  The device the filter will run on
+ *  @param      destinationDataType     The data type of the result.
+ *  @param      seed                    The seed to initialize the random number generators with.
+ *  @param      distributionDescriptor  A descriptor containing information about the distribution.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                   destinationDataType: (MPSDataType) destinationDataType
+                                  seed: (NSUInteger) seed
+                distributionDescriptor: (MPSMatrixRandomDistributionDescriptor* __nonnull) distributionDescriptor NS_DESIGNATED_INITIALIZER;
+
+/*!
+ *  @abstract   Synchronize internal MTGP32 state between GPU and CPU.
+ *  @param      commandBuffer       The command buffer on which to encode the synchronization.
+ */
+-(void) synchronizeStateOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer;
+
+/*!
+ *  @abstract   initialize a MPSMatrixRandomMTGP32 filter using a default distribution.
+ *  @param      device                  The device the filter will run on
+ *  @param      destinationDataType     The data type of the result.
+ *  @param      seed                    The seed to initialize the random number generators with.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                   destinationDataType: (MPSDataType) destinationDataType
+                                  seed: (NSUInteger) seed;
+
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSMatrixRandomMTGP32 */
+
+/*!
+ *  @class      MPSMatrixRandomPhilox
+ *  @discussion Generates random numbers using a counter based algorithm.
+ *              For further details see:
+ *          John K. Salmon, Mark A. Moraes, Ron O. Dror, and David E. Shaw. Parallel Random Numbers: As Easy as 1, 2, 3.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13))
+@interface  MPSMatrixRandomPhilox : MPSMatrixRandom
+
+/*!
+ *  @abstract   initialize a MPSMatrixRandomPhilox filter to generate 32-bit unsigned
+ *              integer values with an initial seed of 0.
+ *  @param      device          The device the filter will run on
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device;
+
+/*!
+ *  @abstract   initialize a MPSMatrixRandomPhilox filter
+ *  @param      device                  The device the filter will run on
+ *  @param      destinationDataType     The data type of the result.
+ *  @param      seed                    The seed to initialize the random number generators with.
+ *  @param      distributionDescriptor  A descriptor containing information about the distribution.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                   destinationDataType: (MPSDataType) destinationDataType
+                                  seed: (NSUInteger) seed
+                distributionDescriptor: (MPSMatrixRandomDistributionDescriptor* __nonnull) distributionDescriptor NS_DESIGNATED_INITIALIZER;
+
+/*!
+ *  @abstract   initialize a MPSMatrixRandomPhilox filter using a default distribution.
+ *  @param      device                  The device the filter will run on
+ *  @param      destinationDataType     The data type of the result.
+ *  @param      seed                    The seed to initialize the random number generators with.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                   destinationDataType: (MPSDataType) destinationDataType
+                                  seed: (NSUInteger) seed;
+
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSMatrixRandomPhilox */
+
+#endif /* MPSMatrixRandom_h */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h	2018-10-19 17:06:40.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h	2019-06-01 16:44:14.000000000 -0400
@@ -30,7 +30,7 @@
  *              of the matrix as feature channels, that is the sum runs over column indices.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSMatrixSoftMax : MPSMatrixUnaryKernel
 
 /*! @property   sourceRows
@@ -79,7 +79,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id<MTLDevice>) device
 NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0) );
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
 
 
 /*!
@@ -119,7 +119,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*!
  *  @abstract   Make a copy of this kernel for a new device - @see MPSKernel
@@ -154,7 +154,7 @@
  *              of the matrix as feature channels, that is the sum runs over column indices.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSMatrixLogSoftMax : MPSMatrixSoftMax
 
 @end // MPSMatrixLogSoftMax
@@ -176,7 +176,7 @@
  *              gradient of the loss function with respect to Y.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface MPSMatrixSoftMaxGradient : MPSMatrixBinaryKernel
 
 /*! @property   sourceRows
@@ -287,7 +287,7 @@
  *              the output of the forward MPSMatrixLogSoftMax operation, and dL_dY is the
  *              gradient of the loss function with respect to Y.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface MPSMatrixLogSoftMaxGradient : MPSMatrixSoftMaxGradient
 
 @end // MPSMatrixLogSoftMaxGradient
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSolve.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSolve.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSolve.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSolve.h	2019-06-02 01:41:24.000000000 -0400
@@ -29,7 +29,7 @@
  *              equations are to be solved.  X is the resulting matrix of
  *              solutions.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSMatrixSolveTriangular : MPSMatrixBinaryKernel
 
 /*!
@@ -129,7 +129,7 @@
  *              Where op(A) is A**T or A.  B is the array of right hand sides for which
  *              the equations are to be solved.  X is the resulting matrix of solutions.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSMatrixSolveLU : MPSMatrixBinaryKernel
 /*!
  *  @abstract   Initialize an MPSMatrixSolveLU object on a device
@@ -208,7 +208,7 @@
  *              right hand sides for which the equations are to be solved.
  *              X is the resulting matrix of solutions.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSMatrixSolveCholesky : MPSMatrixBinaryKernel
 /*!
  *  @abstract   Initialize an MPSMatrixSolveCholesky object on a device
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h	2018-09-15 03:38:49.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h	2019-06-01 16:44:14.000000000 -0400
@@ -12,643 +12,24 @@
 #ifndef __METAL_VERSION__
 #   include <stdint.h>  // For uint32_t.
 #endif
-/*!
- *  @struct     MPSMatrixOffset
- *  @memberof   MPSMatrix
- *  @abstract   Specifies a row and column offset into an MPSMatrix.
- */
-typedef struct
-{
-    uint32_t    rowOffset;        /**< offset to start of source region to read in rows */
-    uint32_t    columnOffset;     /**< offset to start of source region to read in columns */
-} MPSMatrixOffset;
 
 // Hide the rest of the header from metal shading language
 #ifndef __METAL_VERSION__
 
 #import <MPSCore/MPSKernel.h>
 #import <MPSCore/MPSCoreTypes.h>
+#import <MPSCore/MPSKernelTypes.h>
+#import <MPSCore/MPSMatrix.h>
 
 #ifdef __cplusplus
 extern "C" {
 #endif
-/*!
-*  @class      MPSMatrixDescriptor
-*
-*  @dependency This depends on Metal.framework
-*
-*  @discussion A MPSMatrixDescriptor describes the sizes, strides, and data type of a
-*              an array of 2-dimensional matrices.  All storage is assumed to be in 
-*              "matrix-major".  See the description for MPSMatrix for further details.
-*/
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
-@interface MPSMatrixDescriptor: NSObject
-
-/*! @property   rows
- *  @discussion The number of rows in a matrix.
- */
-@property (readwrite, nonatomic) NSUInteger rows;
-
-/*! @property   columns
- *  @discussion The number of columns in a matrix.
- */
-@property (readwrite, nonatomic) NSUInteger columns;
-
-/*! @property   matrices
- *  @discussion The number of matrices.
- */
-@property (readonly, nonatomic) NSUInteger matrices MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
-
-/*! @property   dataType
- *  @discussion The type of the data which makes up the values of the matrix.
- */
-@property (readwrite, nonatomic) MPSDataType dataType;
-
-/*! @property   rowBytes
- *  @discussion The stride, in bytes, between corresponding elements of
- *              consecutive rows.  Must be a multiple of the element size.
- */
-@property (readwrite, nonatomic) NSUInteger rowBytes;
-
-/*! @property   matrixBytes
- *  @discussion The stride, in bytes, between corresponding elements of
- *              consecutive matrices.  Must be a multiple of rowBytes.
- */
-@property (readonly, nonatomic) NSUInteger matrixBytes MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
-
-/*!
- *  @abstract   Create a MPSMatrixDescriptor with the specified dimensions and data type.
- *
- *  @param      rows                The number of rows of the matrix.
- *
- *  @param      columns             The number of columns of the matrix.
- *
- *  @param      rowBytes            The number of bytes between starting elements of consecutive
- *                                  rows.  Must be a multiple of the element size.
- *
- *  @param      dataType            The type of the data to be stored in the matrix.
- *
- *  @discussion For performance considerations the optimal row stride may not necessarily be equal
- *              to the number of columns in the matrix.  The MPSMatrix class provides a method which
- *              may be used to determine this value, see the rowBytesForColumns API in the MPSMatrix
- *              class.
- *              The number of matrices described is initialized to 1.
- */
-+(__nonnull instancetype) matrixDescriptorWithDimensions: (NSUInteger)              rows
-                                                 columns: (NSUInteger)              columns
-                                                rowBytes: (NSUInteger)              rowBytes
-                                                dataType: (MPSDataType)             dataType
-MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use matrixDescriptorWithRows:columns:rowBytes:dataType instead.",
-                                      ios(10.0, 11.0), tvos(10.0, 11.0));
-
-+(__nonnull instancetype) matrixDescriptorWithRows: (NSUInteger)              rows
-                                           columns: (NSUInteger)              columns
-                                          rowBytes: (NSUInteger)              rowBytes
-                                          dataType: (MPSDataType)             dataType
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
-/*!
- *  @abstract   Create a MPSMatrixDescriptor with the specified dimensions and data type.
- *
- *  @param      rows                The number of rows of a single matrix.
- *
- *  @param      columns             The number of columns of a single matrix.
- *
- *  @param      matrices            The number of matrices in the MPSMatrix object.
- *
- *  @param      rowBytes            The number of bytes between starting elements of consecutive
- *                                  rows.  Must be a multiple of the element size.
- *
- *  @param      matrixBytes         The number of bytes between starting elements of consecutive
- *                                  matrices.  Must be a multiple of rowBytes.
- *
- *  @param      dataType            The type of the data to be stored in the matrix.
- *
- *  @discussion For performance considerations the optimal row stride may not necessarily be equal
- *              to the number of columns in the matrix.  The MPSMatrix class provides a method which
- *              may be used to determine this value, see the rowBytesForColumns API in the MPSMatrix
- *              class.
- */
-+(__nonnull instancetype) matrixDescriptorWithRows: (NSUInteger)              rows
-                                           columns: (NSUInteger)              columns
-                                          matrices: (NSUInteger)              matrices
-                                          rowBytes: (NSUInteger)              rowBytes
-                                       matrixBytes: (NSUInteger)              matrixBytes
-                                          dataType: (MPSDataType)             dataType
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
-/*!
- *  @abstract   Return the recommended row stride, in bytes, for a given number of
- *              columns.
- *
- *  @param      columns         The number of columns in the matrix for which the recommended
- *                              row stride, in bytes, is to be determined.
- *
- *  @param      dataType        The type of matrix data values.
- *
- *  @discussion To achieve best performance the optimal stride between rows of a matrix is not
- *              necessarily equivalent to the number of columns.  This method returns the row stride, in
- *              bytes, which gives best performance for a given number of columns.  Using this row stride
- *              to construct your array is recommended, but not required (provided that the stride
- *              used is still large enough to allocate a full row of data).
- */
-+(size_t) rowBytesFromColumns: (NSUInteger) columns
-                     dataType: (MPSDataType) dataType
-MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use rowBytesForColumns:dataType instead.",
-                                      ios(10.0, 11.0), tvos(10.0, 11.0));
-
-+(size_t) rowBytesForColumns:   (NSUInteger) columns
-                    dataType:   (MPSDataType) dataType
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
-@end // MPSMatrixDescriptor
-    
-/*!
-*  @class      MPSVectorDescriptor
-*
-*  @dependency This depends on Metal.framework
-*
-*  @discussion A MPSVectorDescriptor describes the length and data type of a
-*              an array of 1-dimensional vectors.  All vectors are stored as
-*              contiguous arrays of data.
-*/
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
-@interface MPSVectorDescriptor: NSObject
-
-/*! @property   length
- *  @discussion The number of elements in the vector.
- */
-@property (readwrite, nonatomic) NSUInteger length;
-
-/*! @property   vectors
- *  @discussion The number of vectors.
- */
-@property (readonly, nonatomic) NSUInteger vectors;
 
-/*! @property   dataType
- *  @discussion The type of the data which makes up the values of the vector.
- */
-@property (readwrite, nonatomic) MPSDataType dataType;
-
-/*! @property   vectorBytes
- *  @discussion The stride, in bytes, between corresponding elements of
- *              consecutive vectors.  Must be a multiple of the element size
- */
-@property (readonly, nonatomic) NSUInteger vectorBytes;
-
-/*!
- *  @abstract   Create a MPSVectorDescriptor with the specified length and data type.
- *
- *  @param      length              The number of elements in a single vector.
- *
- *  @param      dataType            The type of the data to be stored in the vector.
- *
- *  @discussion Use this function for creating a descriptor of a MPSVector object
- *              containing a single vector.
- */
-+(__nonnull instancetype) vectorDescriptorWithLength: (NSUInteger)              length
-                                            dataType: (MPSDataType)             dataType;
-
-/*!
- *  @abstract   Create a MPSVectorDescriptor with the specified length and data type.
- *
- *  @param      length              The number of elements in a single vector.
- *
- *  @param      vectors             The number of vectors in the MPSVector object.
- *
- *  @param      vectorBytes         The number of bytes between starting elements of consecutive
- *                                  vectors.
- *
- *  @param      dataType            The type of the data to be stored in the vector.
- *
- *  @discussion For performance considerations the optimal stride between vectors may not necessarily be equal
- *              to the vector length.  The MPSVectorDescriptor class provides a method which
- *              may be used to determine this value, see the vectorBytesForLength API.
- */
-+(__nonnull instancetype) vectorDescriptorWithLength: (NSUInteger)              length
-                                             vectors: (NSUInteger)              vectors
-                                         vectorBytes: (NSUInteger)              vectorBytes
-                                            dataType: (MPSDataType)             dataType;
-
-/*!
- *  @abstract   Return the recommended stride, in bytes, to be used for an array
- *              of vectors of a given length.
- *
- *  @param      length          The number of elements in a single vector.
- *
- *  @param      dataType        The type of vector data values.
- *
- *  @discussion To achieve best performance the optimal stride between vectors within an array of
- *              vectors is not necessarily equivalent to the number of elements per vector.  This method 
- *              returns the stride, in bytes, which gives best performance for a given vector length.  
- *              Using this stride to construct your array is recommended, but not required (provided that
- *              the stride used is still large enough to allocate a full vector of data).
- */
-+(size_t) vectorBytesForLength:   (NSUInteger) length
-                      dataType:   (MPSDataType) dataType;
-@end // MPSVectorDescriptor
-    
-/*!
-*  @class      MPSMatrix
-*
-*  @dependency This depends on Metal.framework
-*
-*  @discussion A MPSMatrix object describes a set of 2-dimensional arrays of data and provides storage
-*              for its values.  MPSMatrix objects serve as inputs and outputs of MPSMatrixKernel
-*              objects.
-*
-*              Implementation note:
-*              A MPSMatrix object maintains its internal storage using a MTLBuffer object and thus
-*              the same rules for maintaining coherency of a MTLBuffer's data between CPU memory and GPU
-*              memory apply to a MPSMatrix.  An MPSMatrix object's data refers to an array of matrices.
-*              Data is assumed to be ordered by matrix first, followed by row, followed by column.
-*
-*              For example, index [i,j] of the k'th matrix of an MPSMatrix is located at byte offset:
-*                       k * matrixBytes + i * rowBytes + j * sizeof(dataType)
-*               
-*               Where matrixBytes is a multiple of rowBytes at least equal to rows * rowBytes.
-*/
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
-@interface MPSMatrix: NSObject
-
-/*! @property   device
- *  @discussion The device on which the MPSMatrix will be used.
- */
-@property (readonly, retain, nonatomic, nonnull) id<MTLDevice> device;
-
-/*! @property   rows
- *  @discussion The number of rows in a matrix in the MPSMatrix.
- */
-@property (readonly, nonatomic) NSUInteger rows;
-
-/*! @property   columns
- *  @discussion The number of columns in a matrix in the MPSMatrix.
- */
-@property (readonly, nonatomic) NSUInteger columns;
-
-/*! @property   matrices
- *  @discussion The number of matrices in the MPSMatrix.
- */
-@property (readonly, nonatomic) NSUInteger matrices MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
-
-/*! @property   dataType
- *  @discussion The type of the MPSMatrix data.
- */
-@property (readonly, nonatomic) MPSDataType dataType;
-
-/*! @property   rowBytes
- *  @discussion The stride, in bytes, between corresponding elements of
- *              consecutive rows.
- */
-@property (readonly, nonatomic) NSUInteger rowBytes;
-
-/*! @property   matrixBytes
- *  @discussion The stride, in bytes, between corresponding elements of
- *              consecutive matrices.
- */
-@property (readonly, nonatomic) NSUInteger matrixBytes MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
-
-/*! @property   data
- *  @discussion An MTLBuffer to store the data.
- */
-@property (readonly, nonnull, nonatomic) id<MTLBuffer> data;
-
-/*!
- *  @abstract   Initialize a MPSMatrix object with a MTLBuffer.
- *
- *  @param      buffer          The MTLBuffer object which contains the data to use for the
- *                              MPSMatrix. May not be NULL.
- *
- *  @param      descriptor      The MPSMatrixDescriptor. May not be NULL.
- *
- *  @return     A valid MPSMatrix object or nil, if failure.
- *
- *  @discussion This function returns a MPSMatrix object which uses the supplied MTLBuffer.  The
- *              dimensions and stride of the matrix are specified by the MPSMatrixDescriptor object.
- *
- *              The provided MTLBuffer must have enough storage to hold
- *
- *                  (descriptor.matrices-1) * descriptor.matrixBytes +
- *                  (descriptor.rows-1) * descriptor.rowBytes +
- *                   descriptor.columns * (element size) bytes.
- *
- */
--(nonnull instancetype) initWithBuffer: (nonnull id<MTLBuffer>) buffer
-                            descriptor: (nonnull MPSMatrixDescriptor*) descriptor;
-
-/*! @abstract   Initialize a MPSMatrix object with a descriptor. Allocate the buffer.
- *  @param      device      The device with which it will be used
- *  @param      descriptor  The shape and style of the matrix
- *  @return     A valid MPSMatrix object or nil
- *  @discussion The matrix object will be created, but the storage to hold the
- *              matrix data will only be allocated when it is needed, typically
- *              when the data property is invoked.  In conjunction
- *              with -resourceSize, this will allow you to estimate storage needs
- *              without actually creating the backing store for the matrix.
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                            descriptor: (MPSMatrixDescriptor * __nonnull) descriptor;
-
-/*
- * Use one of the above initialization methods instead.
- */
--(nonnull instancetype) init NS_UNAVAILABLE;
-
-
-/*! @abstract   Flush the underlying MTLBuffer from the device's caches, and invalidate any CPU caches if needed.
- *  @discussion This will call [id <MTLBlitEncoder> synchronizeResource: ] on the matrix's MTLBuffer, if any.
- *              This is necessary for all MTLStorageModeManaged resources. For other resources, including temporary
- *              resources (these are all MTLStorageModePrivate), and buffers that have not yet been allocated, nothing is done.
- *              It is more efficient to use this method than to attempt to do this yourself with the data property.
- *  @param      commandBuffer       The commandbuffer on which to synchronize   */
--(void) synchronizeOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
-
-/*! @abstract       Get the number of bytes used to allocate underyling MTLResources
- *  @discussion     This is the size of the backing store of underlying MTLResources.
- *                  It does not include all storage used by the object, for example
- *                  the storage used to hold the MPSMatrix instantiation and MTLBuffer
- *                  is not included. It only measures the size of the allocation used
- *                  to hold the matrix data in the buffer. This value is subject to
- *                  change between different devices and operating systems.
- *
- *                  Except when -initWithBuffer:descriptor: is used, most MPSMatrixes are allocated
- *                  without a backing store. The backing store is allocated lazily when
- *                  it is needed, typically when the .texture property is called.
- *                  Consequently, in most cases, it should be inexpensive to make
- *                  a MPSImage to see how much memory it will need, and release it
- *                  if it is too large.
- *
- *                  This method may fail in certain circumstances, such as when the
- *                  MPSImage is created with -initWithTexture:featureChannels:. In
- *                  such cases, 0 will be returned.
- */
--(NSUInteger)  resourceSize
-    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
-
-@end // MPSMatrix
-    
-/*!
-*  @class      MPSVector
-*
-*  @dependency This depends on Metal.framework
-*
-*  @discussion A MPSVector object describes a 1-dimensional array of data and provides storage
-*              for its values.  Some MPSMatrixKernel objects operate on MPSVector objects
-*              for convenience.
-*/
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
-@interface MPSVector: NSObject
-
-/*! @property   device
- *  @discussion The device on which the MPSVector will be used.
- */
-@property (readonly, retain, nonatomic, nonnull) id<MTLDevice> device;
-
-/*! @property   length
- *  @discussion The number of elements in the vector.
- */
-@property (readonly, nonatomic) NSUInteger length;
-
-/*! @property   vectors
- *  @discussion The number of vectors in the MPSVector.
- */
-@property (readonly, nonatomic) NSUInteger vectors;
-
-/*! @property   dataType
- *  @discussion The type of the MPSVector data.
- */
-@property (readonly, nonatomic) MPSDataType dataType;
-
-/*! @property   vectorBytes
- *  @discussion The stride, in bytes, between corresponding elements of
- *              consecutive vectors.
- */
-@property (readonly, nonatomic) NSUInteger vectorBytes;
-
-/*! @property   data
- *  @discussion An MTLBuffer to store the data.
- */
-@property (readonly, nonnull, nonatomic) id<MTLBuffer> data;
-
-/*!
- *  @abstract   Initialize a MPSVector object with a MTLBuffer.
- *
- *  @param      buffer          The MTLBuffer object which contains the data to use for the
- *                              MPSVector. May not be NULL.
- *
- *  @param      descriptor      The MPSVectorDescriptor. May not be NULL.
- *
- *  @return     A valid MPSVector object or nil, if failure.
- *
- *  @discussion This function returns a MPSVector object which uses the supplied MTLBuffer.  The
- *              length, number of vectors, and stride between vectors are specified by the
- *              MPSVectorDescriptor object.
- *
- *              The provided MTLBuffer must have enough storage to hold
- *
- *                  (descriptor.vectors-1) * descriptor.vectorBytes +
- *                   descriptor.length * (element size) bytes.
- *
- */
--(nonnull instancetype) initWithBuffer: (nonnull id<MTLBuffer>) buffer
-                            descriptor: (nonnull MPSVectorDescriptor*) descriptor;
-
-/*! @abstract   Initialize a lazily backed MPSVector object with a descriptor
- *  @param      device      The device with which it will be used
- *  @param      descriptor  The shape and style of the matrix
- *  @return     A valid MPSVector object or nil
- *  @discussion The vector object will be created, but the storage to hold the
- *              vector data will only be allocated when it is needed, typically
- *              when the data property is invoked.  In conjunction
- *              with -resourceSize, this will allow you to estimate storage needs
- *              without actually creating the backing store for the vector.
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                            descriptor: (MPSVectorDescriptor * __nonnull) descriptor
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
-
-/*
- * Use the above initialization methods instead.
- */
--(nonnull instancetype) init NS_UNAVAILABLE;
-
-
-/*! @abstract   Flush the underlying MTLBuffer from the device's caches, and invalidate any CPU caches if needed.
- *  @discussion This will call [id <MTLBlitEncoder> synchronizeResource: ] on the vector's MTLBuffer, if any.
- *              This is necessary for all MTLStorageModeManaged resources. For other resources, including temporary
- *              resources (these are all MTLStorageModePrivate), and buffers that have not yet been allocated, nothing is done.
- *              It is more efficient to use this method than to attempt to do this yourself with the data property.
- *  @param      commandBuffer       The commandbuffer on which to synchronize   */
--(void) synchronizeOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
-
-/*! @abstract       Get the number of bytes used to allocate underyling MTLResources
- *  @discussion     This is the size of the backing store of underlying MTLResources.
- *                  It does not include all storage used by the object, for example
- *                  the storage used to hold the MPSVector instantiation and MTLBuffer
- *                  is not included. It only measures the size of the allocation used
- *                  to hold the vector data in the buffer. This value is subject to
- *                  change between different devices and operating systems.
- *
- *                  Except when -initWithBuffer:descriptor: is used, most MPSVectors are allocated
- *                  without a backing store. The backing store is allocated lazily when
- *                  it is needed, typically when the .texture property is called.
- *                  Consequently, in most cases, it should be inexpensive to make
- *                  a MPSMatrix to see how much memory it will need, and release it
- *                  if it is too large.
- *
- *                  This method may fail in certain circumstances, such as when the
- *                  MPSMatrix is created with -initWithBuffer:descriptor:. In
- *                  such cases, 0 will be returned.
- */
--(NSUInteger)  resourceSize
-    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
-
-@end // MPSVector
-    
-/*! @abstract A MPSMatrix allocated on GPU private memory. 
- *  @discussion It may alias one or more other MPSTemporaryMatrices. Undesired data destruction
- *              due to aliasing is avoided using the readCount property.
- */    
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
-@interface MPSTemporaryMatrix : MPSMatrix
-
-/*!
- *  @abstract   Initialize a MPSTemporaryMatrix for use on a MTLCommandBuffer
- *  @param      commandBuffer       The MTLCommandBuffer on which the MPSTemporaryMatrix will be exclusively used
- *  @param      matrixDescriptor    A valid MPSMatrixDescriptor describing the MPSMatrix format to create
- *  @return     A valid MPSTemporaryMatrix.  The object is not managed by a NSAutoreleasePool. The object will be 
- *              released when the command buffer is committed. The underlying buffer will become invalid before 
- *              this time due to the action of the readCount property.  Please read and understand the use of 
- *              the readCount property before using this object.
- */
-+(nonnull instancetype) temporaryMatrixWithCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                                        matrixDescriptor: (nonnull MPSMatrixDescriptor*) matrixDescriptor;
-
-/*!
- *  @abstract       Help MPS decide which allocations to make ahead of time
- *  @discussion     The buffer cache that underlies the MPSTemporaryMatrix can automatically allocate new storage as
- *                  needed as you create new temporary matrices.  However, sometimes a more global view of what you
- *                  plan to make is useful for maximizing memory reuse to get the most efficient operation.
- *                  This class method hints to the cache what the list of matrices will be.
- *
- *                  It is never necessary to call this method. It is purely a performance and memory optimization.
- *
- *  @param commandBuffer        The command buffer on which the MPSTemporaryMatrix will be used
- *  @param descriptorList       A NSArray of MPSMatrixDescriptor, indicating matrices that will be created
- */
-+(void) prefetchStorageWithCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                    matrixDescriptorList: (NSArray <MPSMatrixDescriptor*> * __nonnull) descriptorList;
-
-/* MPS can not make a temporary matrix with a outside buffer. Please use the above methods. */
-/*! @abstract *** unavailable */
--(nonnull instancetype) initWithBuffer: (nonnull id<MTLBuffer>) buffer
-                            descriptor: (nonnull MPSMatrixDescriptor*) descriptor NS_UNAVAILABLE;
-
-/*!
- *  @abstract       The number of times a temporary matrix may be read by a MPSMatrix... kernel
- *                  before its contents become undefined.
- *
- *  @discussion     MPSTemporaryMatrices must release their underlying buffers for reuse
- *                  immediately after last use. So as to facilitate *prompt* convenient
- *                  memory recycling, each time a MPSTemporaryMatrix is read by a
- *                  MPSMatrix... -encode... method, its readCount is automatically
- *                  decremented. When the readCount reaches 0, the underlying buffer is
- *                  automatically made available for reuse to MPS for its own needs and for
- *                  other MPSTemporaryMatrices prior to return from the -encode.. function.
- *                  The contents of the buffer become undefined at this time.
- *
- *                  By default, the readCount is initialized to 1, indicating a matrix that
- *                  may be overwritten any number of times, but read only once.
- *
- *                  You may change the readCount as desired to allow MPSMatrixKernels to read
- *                  the MPSTemporaryMatrix additional times. However, it is an error to change
- *                  the readCount once it is zero. It is an error to read or write to a
- *                  MPSTemporaryMatrix with a zero readCount. You may set the readCount to 0
- *                  yourself to cause the underlying buffer to be returned to MPS. Writing
- *                  to a MPSTemporaryMatrix does not adjust the readCount.
- *
- *                  The Metal API Validation layer will assert if a MPSTemporaryMatrix is
- *                  deallocated with non-zero readCount to help identify cases when resources
- *                  are not returned promptly.
- */
-@property (readwrite, nonatomic)  NSUInteger  readCount;
-
-@end
-    
-/*! @abstract A MPSVector allocated on GPU private memory.
- *  @discussion It may alias one or more other MPSTemporaryVector objects. Undesired data destruction
- *              due to aliasing is avoided using the readCount property.
- */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
-@interface MPSTemporaryVector : MPSVector
-/*!
- *  @abstract   Initialize a MPSTemporaryVector for use on a MTLCommandBuffer
- *  @param      commandBuffer       The MTLCommandBuffer on which the MPSTemporaryMatrix will be exclusively used
- *  @param      descriptor    A valid MPSVectorDescriptor describing the MPSVector format to create
- *  @return     A valid MPSTemporaryVector.  The object is not managed by a NSAutoreleasePool. The object will be
- *              released when the command buffer is committed. The underlying buffer will become invalid before
- *              this time due to the action of the readCount property.  Please read and understand the use of
- *              the readCount property before using this object.
- */
-+(nonnull instancetype) temporaryVectorWithCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                                              descriptor: (nonnull MPSVectorDescriptor*) descriptor;
-
-/*!
- *  @abstract       Help MPS decide which allocations to make ahead of time
- *  @discussion     The buffer cache that underlies the MPSTemporaryVector can automatically allocate new storage as
- *                  needed as you create new temporary vectors.  However, sometimes a more global view of what you
- *                  plan to make is useful for maximizing memory reuse to get the most efficient operation.
- *                  This class method hints to the cache what the list of matrices will be.
- *
- *                  It is never necessary to call this method. It is purely a performance and memory optimization.
- *
- *  @param commandBuffer        The command buffer on which the MPSTemporaryVector will be used
- *  @param descriptorList       A NSArray of MPSVectorDescriptor objects, indicating vectors that will be created
- */
-+(void) prefetchStorageWithCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                          descriptorList: (NSArray <MPSVectorDescriptor*> * __nonnull) descriptorList;
-
-/* MPS can not make a temporary vector with an outside buffer. Please use the above methods. */
-/*! @abstract *** unavailable */
--(nonnull instancetype) initWithBuffer: (nonnull id<MTLBuffer>) buffer
-                            descriptor: (nonnull MPSVectorDescriptor*) descriptor NS_UNAVAILABLE;
-
-/*!
- *  @abstract       The number of times a temporary vector may be read by a MPSMatrix... kernel
- *                  before its contents become undefined.
- *
- *  @discussion     MPSTemporaryVector objects must release their underlying buffers for reuse
- *                  immediately after last use. So as to facilitate *prompt* convenient
- *                  memory recycling, each time a MPSTemporaryVector is read by a
- *                  MPSMatrix... -encode... method, its readCount is automatically
- *                  decremented. When the readCount reaches 0, the underlying buffer is
- *                  automatically made available for reuse to MPS for its own needs and for
- *                  other MPSTemporaryVector objects prior to return from the -encode.. function.
- *                  The contents of the buffer become undefined at this time.
- *
- *                  By default, the readCount is initialized to 1, indicating a matrix that
- *                  may be overwritten any number of times, but read only once.
- *
- *                  You may change the readCount as desired to allow MPSMatrix kernels to read
- *                  the MPSTemporaryVector additional times. However, it is an error to change
- *                  the readCount once it is zero. It is an error to read or write to a
- *                  MPSTemporaryVector with a zero readCount. You may set the readCount to 0
- *                  yourself to cause the underlying buffer to be returned to MPS. Writing
- *                  to a MPSTemporaryVector does not adjust the readCount.
- *
- *                  The Metal API Validation layer will assert if a MPSTemporaryVector is
- *                  deallocated with non-zero readCount to help identify cases when resources
- *                  are not returned promptly.
- */
-@property (readwrite, nonatomic)  NSUInteger  readCount;
-
-@end    // MPSTemporaryVector
-
-/*!
- *  @class      MPSMatrixUnaryKernel
+/*! @class      MPSMatrixUnaryKernel
  *  @dependency This depends on Metal.framework
  *  @discussion A MPSMatrixUnaryKernel consumes one MPSMatrix and produces one MPSMatrix.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSMatrixUnaryKernel : MPSKernel
 
 /*! @property   sourceMatrixOrigin
@@ -697,7 +78,7 @@
  *  @discussion A MPSMatrixBinaryKernel consumes two MPSMatrix objects and produces
  *              one MPSMatrix object.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSMatrixBinaryKernel : MPSKernel
 /*! @property   primarySourceMatrixOrigin
  *

```