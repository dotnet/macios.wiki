#MPSMatrix.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h	2020-08-21 13:06:11.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h	2020-08-10 13:40:00.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSMatrixCombination.h
 //  MPSMatrix
 //
-//  Created on 6/5/17.
+//  Created by Ian Ollmann on 6/5/17.
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h	2020-08-21 13:03:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h	2020-08-10 13:40:01.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSMatrixFindTopK.h
 //  MPSMatrix
 //
-//  Created on 8/11/17.
+//  Created by Teemu Rantalaiho on 8/11/17.
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h	2020-08-21 12:59:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h	2020-08-10 13:40:00.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSMatrixRandom.h
 //  MPS
 //
-//  Created on 5/1/19.
+//  Created by Justin Voo on 5/1/19.
 //  Copyright © 2019 Apple. All rights reserved.
 //
 
@@ -25,10 +25,7 @@
     MPSMatrixRandomDistributionDefault    MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13)) MPS_SWIFT_NAME(default) = 1U,
     
     // Generate uniformly distributed random floating point values in the interval [0, 1).
-    MPSMatrixRandomDistributionUniform    MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13)) MPS_SWIFT_NAME(uniform) = 2U,
-    
-    // Generate normally distributed random floating point values.
-    MPSMatrixRandomDistributionNormal       MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14), macCatalyst(14), tvos(14)) MPS_SWIFT_NAME(normal) = 3U
+    MPSMatrixRandomDistributionUniform    MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13)) MPS_SWIFT_NAME(uniform) = 2U
 };
 
 /*!
@@ -75,32 +72,6 @@
                                                                                    maximum: (float) maximum;
 
 /*!
- *@abstract Make a descriptor for a normal distribution of floating point values.
- *@param    mean    The mean of the distribution
- *@param    standardDeviation   The standard deviation of the distribution.
- *
- *@return   A valid MPSMatrixRandomDistribution object or nil if failure.
- */
- +(nonnull MPSMatrixRandomDistributionDescriptor*) normalDistributionDescriptorWithMean: (float) mean
-                                                                      standardDeviation: (float) standardDeviation
-MPS_AVAILABLE_STARTING(macos(11.0), ios(14), macCatalyst(14), tvos(14));
-
-/*!
- *@abstract Make a descriptor for a truncated normal distribution of floating point values.
- *@param    mean    The mean of the distribution
- *@param    standardDeviation   The standard deviation of the distribution.
- *@param    minimum The lower bound of the distribution
- *@param    maximum The upper bound of the distribution
- *
- *@return   A valid MPSMatrixRandomDistribution object or nil if failure.
- */
- +(nonnull MPSMatrixRandomDistributionDescriptor*) normalDistributionDescriptorWithMean: (float) mean
-                                                                      standardDeviation: (float) standardDeviation
-                                                                                minimum: (float) minimum
-                                                                                maximum: (float) maximum
-MPS_AVAILABLE_STARTING(macos(11.0), ios(14), macCatalyst(14), tvos(14));
-
-/*!
  *  @abstract  Make a descriptor for a default distribution.
  *  @return    A valid MPSMatrixRandomDistribution object or nil, if failure.
  */
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h	2020-08-21 13:03:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h	2020-08-10 13:40:00.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSMatrixSoftmax.h
 //  MPSMatrix
 //
-//  Created on 7/23/17.
+//  Created by Teemu Rantalaiho on 7/23/17.
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h	2020-08-21 12:59:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h	2020-08-10 13:40:00.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSMatrixTypes.h
 //  MPS
 //
-//  Created on 8/20/16.
+//  Created by Ian Ollmann on 8/20/16.
 //  Copyright © 2016 Apple. All rights reserved.
 //
 

```