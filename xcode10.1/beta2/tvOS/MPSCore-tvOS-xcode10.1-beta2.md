#MPSCore.framework

``` diff
diff -ruN /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h
--- /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h	2018-09-14 03:50:13.000000000 -0400
+++ /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h	2018-09-15 03:38:49.000000000 -0400
@@ -137,6 +137,18 @@
     
     /*! Out of bound pixels are clamped to nearest edge pixel */
     MPSImageEdgeModeClamp               MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(9.0), tvos(9.0))  = 1,
+
+    /*! Out of bound pixels are mirrored wrt. the nearest edge pixel center - ie. the edge of the image is not repeated.
+     *  NOTE: The only filter that currently supports this mode is @ref MPSNNPad - using this with other filters results in undefined behavior. */
+    MPSImageEdgeModeMirror              MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1)),
+
+    /*! Out of bound pixels are mirrored wrt. the nearest edge pixel nearest border - ie. the edge of the image is repeated.
+     *  NOTE: The only filter that currently supports this mode is @ref MPSNNPad - using this with other filters results in undefined behavior. */
+    MPSImageEdgeModeMirrorWithEdge      MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1)),
+
+    /*! Out of bound pixels are filled with a constant value defined by the filter.
+     *  NOTE: The only filter that currently supports this mode is @ref MPSNNPad - using this with other filters results in undefined behavior. */
+    MPSImageEdgeModeConstant            MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1)),
 }
 #if defined(DOXYGEN)
     MPSImageEdgeMode
@@ -308,6 +320,28 @@
     double  translateY;                     /**< vertical translation */
 }MPSScaleTransform;
 
+/*!
+ *  @struct     MPSImageCoordinate
+ *  @memberof   MPSImage
+ *  @abstract   A unsigned coordinate with x, y and channel components
+ */
+typedef struct MPSImageCoordinate
+{
+    NSUInteger x;           /**<    The horizontal component of the coordinate. Units: pixels      */
+    NSUInteger y;           /**<    The vertical component of the coordinate. Units: pixels        */
+    NSUInteger channel;     /**<    The index of the channel or feature channel within the pixel   */
+}MPSImageCoordinate;
+
+/*!
+ *  @struct     MPSImageRegion
+ *  @memberof   MPSImage
+ *  @abstract   A rectangular subregion of a MPSImage
+ */
+typedef struct MPSImageRegion
+{
+    MPSImageCoordinate offset;      /**<    The position of the top left corner of the subregion */
+    MPSImageCoordinate size;        /**<    The size {pixels, pixels, channels} of the subregion */
+}MPSImageRegion;
 
     
 /*!

```