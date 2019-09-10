#MPSCore.framework

``` diff
diff -ruN /tmp/9692-22193/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h
--- /tmp/9692-22193/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h	2019-09-10 16:33:43.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h	2019-09-03 21:30:19.000000000 -0400
@@ -285,7 +285,7 @@
     MPSPurgeableStateNonVolatile        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0)) = MTLPurgeableStateNonVolatile,
     MPSPurgeableStateVolatile           MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0)) = MTLPurgeableStateVolatile,
     MPSPurgeableStateEmpty              MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0)) = MTLPurgeableStateEmpty,
-} API_AVAILABLE(macos(10.11), ios(8.0))
+} NS_ENUM_AVAILABLE(10_11, 8_0)
 #if defined(DOXYGEN)
     MPSPurgeableState
 #endif
@@ -301,7 +301,7 @@
     MPSDataLayoutHeightxWidthxFeatureChannels MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)) MPS_SWIFT_NAME(HeightxWidthxFeatureChannels) = 0,
     // output as order [imageNum][numberOfFeatureChannels][imageHeight][imageWidth]
     MPSDataLayoutFeatureChannelsxHeightxWidth MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)) = 1,
-} API_AVAILABLE(macos(10.13), ios(11.0))
+} NS_ENUM_AVAILABLE(10_13, 11_0)
 #if defined(DOXYGEN)
     MPSDataLayout
 #endif
diff -ruN /tmp/9692-22193/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSMatrix.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSMatrix.h
--- /tmp/9692-22193/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSMatrix.h	2019-09-10 16:33:43.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSMatrix.h	2019-08-30 02:50:12.000000000 -0400
@@ -282,6 +282,12 @@
  */
 @property (readonly, nonatomic) NSUInteger matrixBytes MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
+/*! @property   offset
+ *  @discussion Byte-offset to the buffer where the matrix data begins - see @ref initWithBuffer: offset: descriptor: .
+ */
+@property (readonly, nonatomic) NSUInteger offset MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
+
+
 /*! @property   data
  *  @discussion An MTLBuffer to store the data.
  */
@@ -415,6 +421,12 @@
  */
 @property (readonly, nonatomic) NSUInteger vectorBytes;
 
+/*! @property   offset
+ *  @discussion Byte-offset to the buffer where the vector data begins - see @ref initWithBuffer: offset: descriptor: .
+ */
+@property (readonly, nonatomic) NSUInteger offset MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
+
+
 /*! @property   data
  *  @discussion An MTLBuffer to store the data.
  */

```