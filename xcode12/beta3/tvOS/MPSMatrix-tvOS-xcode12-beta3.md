#MPSMatrix.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h	2020-07-01 15:11:20.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixRandom.h	2020-07-16 19:35:47.000000000 -0400
@@ -28,7 +28,7 @@
     MPSMatrixRandomDistributionUniform    MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13), macCatalyst(13), tvos(13)) MPS_SWIFT_NAME(uniform) = 2U,
     
     // Generate normally distributed random floating point values.
-    MPSMatrixRandomDistributionNormal       MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14), macCatalyst(14), tvos(14)) MPS_SWIFT_NAME(normal) = 3U
+    MPSMatrixRandomDistributionNormal       MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14), macCatalyst(14), tvos(14)) MPS_SWIFT_NAME(normal) = 3U
 };
 
 /*!
@@ -83,7 +83,7 @@
  */
  +(nonnull MPSMatrixRandomDistributionDescriptor*) normalDistributionDescriptorWithMean: (float) mean
                                                                       standardDeviation: (float) standardDeviation
-MPS_AVAILABLE_STARTING(macos(10.16), ios(14), macCatalyst(14), tvos(14));
+MPS_AVAILABLE_STARTING(macos(11.0), ios(14), macCatalyst(14), tvos(14));
 
 /*!
  *@abstract Make a descriptor for a truncated normal distribution of floating point values.
@@ -98,7 +98,7 @@
                                                                       standardDeviation: (float) standardDeviation
                                                                                 minimum: (float) minimum
                                                                                 maximum: (float) maximum
-MPS_AVAILABLE_STARTING(macos(10.16), ios(14), macCatalyst(14), tvos(14));
+MPS_AVAILABLE_STARTING(macos(11.0), ios(14), macCatalyst(14), tvos(14));
 
 /*!
  *  @abstract  Make a descriptor for a default distribution.

```