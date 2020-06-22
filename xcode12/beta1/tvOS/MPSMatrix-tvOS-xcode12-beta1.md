#MPSMatrix.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h	2020-03-06 13:50:45.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixCombination.h	2020-06-18 10:44:48.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSMatrixCombination.h
 //  MPSMatrix
 //
-//  Created by Ian Ollmann on 6/5/17.
+//  Created on 6/5/17.
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h	2020-05-02 22:41:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h	2020-06-18 10:50:01.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSMatrixFindTopK.h
 //  MPSMatrix
 //
-//  Created by Teemu Rantalaiho on 8/11/17.
+//  Created on 8/11/17.
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h	2020-05-02 22:41:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h	2020-06-18 10:44:48.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSMatrixRandom.h
 //  MPS
 //
-//  Created by Justin Voo on 5/1/19.
+//  Created on 5/1/19.
 //  Copyright © 2019 Apple. All rights reserved.
 //
 
@@ -25,7 +25,10 @@
     MPSMatrixRandomDistributionDefault    MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13)) MPS_SWIFT_NAME(default) = 1U,
     
     // Generate uniformly distributed random floating point values in the interval [0, 1).
-    MPSMatrixRandomDistributionUniform    MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13)) MPS_SWIFT_NAME(uniform) = 2U
+    MPSMatrixRandomDistributionUniform    MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13)) MPS_SWIFT_NAME(uniform) = 2U,
+    
+    // Generate normally distributed random floating point values.
+    MPSMatrixRandomDistributionNormal       MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14), macCatalyst(14), tvos(14)) MPS_SWIFT_NAME(normal) = 3U
 };
 
 /*!
@@ -72,6 +75,32 @@
                                                                                    maximum: (float) maximum;
 
 /*!
+ *@abstract Make a descriptor for a normal distribution of floating point values.
+ *@param    mean    The mean of the distribution
+ *@param    standardDeviation   The standard deviation of the distribution.
+ *
+ *@return   A valid MPSMatrixRandomDistribution object or nil if failure.
+ */
+ +(nonnull MPSMatrixRandomDistributionDescriptor*) normalDistributionDescriptorWithMean: (float) mean
+                                                                      standardDeviation: (float) standardDeviation
+MPS_AVAILABLE_STARTING(macos(10.16), ios(14), macCatalyst(14), tvos(14));
+
+/*!
+ *@abstract Make a descriptor for a truncated normal distribution of floating point values.
+ *@param    mean    The mean of the distribution
+ *@param    standardDeviation   The standard deviation of the distribution.
+ *@param    minimum The lower bound of the distribution
+ *@param    maximum The upper bound of the distribution
+ *
+ *@return   A valid MPSMatrixRandomDistribution object or nil if failure.
+ */
+ +(nonnull MPSMatrixRandomDistributionDescriptor*) normalDistributionDescriptorWithMean: (float) mean
+                                                                      standardDeviation: (float) standardDeviation
+                                                                                minimum: (float) minimum
+                                                                                maximum: (float) maximum
+MPS_AVAILABLE_STARTING(macos(10.16), ios(14), macCatalyst(14), tvos(14));
+
+/*!
  *  @abstract  Make a descriptor for a default distribution.
  *  @return    A valid MPSMatrixRandomDistribution object or nil, if failure.
  */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h	2020-05-02 22:41:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h	2020-06-18 10:49:57.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSMatrixSoftmax.h
 //  MPSMatrix
 //
-//  Created by Teemu Rantalaiho on 7/23/17.
+//  Created on 7/23/17.
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h	2020-03-06 13:50:45.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h	2020-06-18 10:50:01.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSMatrixTypes.h
 //  MPS
 //
-//  Created by Ian Ollmann on 8/20/16.
+//  Created on 8/20/16.
 //  Copyright © 2016 Apple. All rights reserved.
 //
 

```