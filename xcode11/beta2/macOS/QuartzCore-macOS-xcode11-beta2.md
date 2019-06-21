# QuartzCore.framework
https://github.com/xamarin/xamarin-macios/pull/6397

``` diff
diff -ruN /tmp/62023-8627/QuartzCore.framework/Headers/CAEDRMetadata.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEDRMetadata.h
--- /tmp/62023-8627/QuartzCore.framework/Headers/CAEDRMetadata.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEDRMetadata.h	2019-06-09 21:32:44.000000000 -0400
@@ -0,0 +1,93 @@
+/* CoreAnimation - CAEDRMetadata.h
+
+ Copyright (c) 2018, Apple Inc.
+ All rights reserved. */
+
+#ifndef CAEDRMetadata_h
+#define CAEDRMetadata_h
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macos(10.14.6))
+@interface CAEDRMetadata : NSObject
+{
+@private
+  struct _CAEDRMetadataPrivate *_priv;
+}
+
+/* Use one of the class methods to instantiate CAEDRMetadata. */
+
+- (instancetype)init NS_UNAVAILABLE;
+
+/* The following two selectors are for static mastering display color volume and
+ * content light level info - typically associated with "HDR10" content. The
+ * data is treated as display referred with 1.0 mapping to diffuse white of 100
+ * nits in a reference grading environment. */
+
+/* Initialize with SEI MDCV and CLLI as defined by ISO/IEC 23008-2:2017
+ *
+ * `displayData'
+ * The value is 24 bytes containing a big-endian structure as defined in D.2.28
+ * Mastering display colour volume SEI message. If nil, uses system defaults.
+ *
+ * `contentData'
+ * The value is 4 bytes containing a big-endian structure as defined in D.2.35
+ * Content light level information SEI message. If nil, uses system defaults.
+ *
+ * `scale'
+ * Scale factor relating (display-referred linear) extended range buffer values
+ * (such as MTLPixelFormatRGBA16Float) to optical output of a reference display.
+ * Values y in the buffer are assumed to be proportional to the optical output
+ * C (in cd/m^2) of a reference display; denoting the opticalOutputScale as C1
+ * (cd/m^2), the relationship is C = C1 * y. As an example, if C1 = 100 cd/m^2,
+ * the optical output corresponding to y = 1 is C = C1 = 100 cd/m^2, and the
+ * display-referred linear value corresponding to C = 4,000 cd/m^2 is y = 40.
+ * If the content, y, is in a normalized pixel format then `scale' is
+ * assumed to be 10,000. */
+
+
++ (CAEDRMetadata *)HDR10MetadataWithDisplayInfo:(nullable NSData *)displayData
+                                    contentInfo:(nullable NSData *)contentData
+                             opticalOutputScale:(float)scale NS_SWIFT_NAME(hdr10(displayInfo:contentInfo:opticalOutputScale:));
+
+/* Simplified HDR10 initializer based on the minimum and maximum candelas per
+ * meters squared ("nits") of the mastering display. Any content greater than
+ * `maxNits' may be clamped when displayed.
+ *
+ * `minNits'
+ * Minimum nits (cd/m^2) of the mastering display
+ *
+ * `maxNits'
+ * Maximum nits (cd/m^2) of the mastering display
+ *
+ * `scale'
+ * Scale factor relating (display-referred linear) extended range buffer values
+ * (such as MTLPixelFormatRGBA16Float) to optical output of a reference display.
+ * Values y in the buffer are assumed to be proportional to the optical output
+ * C (in cd/m^2) of a reference display; denoting the opticalOutputScale as C1
+ * (cd/m^2), the relationship is C = C1 * y. As an example, if C1 = 100 cd/m^2,
+ * the optical output corresponding to y = 1 is C = C1 = 100 cd/m^2, and the
+ * display-referred linear value corresponding to C = 4,000 cd/m^2 is y = 40.
+ * If the content, y, is in a normalized pixel format then `scale' is
+ * assumed to be 10,000.
+ */
+
++ (CAEDRMetadata *)HDR10MetadataWithMinLuminance:(float)minNits
+                                    maxLuminance:(float)maxNits
+                              opticalOutputScale:(float)scale NS_SWIFT_NAME(hdr10(minLuminance:maxLuminance:opticalOutputScale:));
+
+/* Content is scene referred and originally encoded with the ITU-R BT.2100-2
+ * Hybrid Log Gamma (HLG) opto-electrical transfer function (OETF). The system
+ * will apply the opto-optical transfer function (OOTF) based on peak display
+ * brightness and ambient. If rendering to a CAMetalLayer with a linear
+ * colorspace (for floating point extended dynamic range layers), the content
+ * provider must have already applied the HLG inverse OETF. */
+
+@property (class, readonly, retain) CAEDRMetadata *HLGMetadata;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
+#endif /* CAEDRMetadata_h */
diff -ruN /tmp/62023-8627/QuartzCore.framework/Headers/CAMetalLayer.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h
--- /tmp/62023-8627/QuartzCore.framework/Headers/CAMetalLayer.h	2019-06-17 14:07:12.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h	2019-06-09 21:32:44.000000000 -0400
@@ -4,6 +4,7 @@
    All rights reserved. */
 
 #import <QuartzCore/CALayer.h>
+#import <QuartzCore/CAEDRMetadata.h>
 #import <Metal/MTLPixelFormat.h>
 #import <Metal/MTLDrawable.h>
 
@@ -117,6 +118,13 @@
 
 @property BOOL wantsExtendedDynamicRangeContent;
 
+/* Metadata describing extended dynamic range content in the layer's drawable.
+ * Must be set before calling nextDrawable. If non-nil, content may be
+ * tone mapped to match the current display characteristics. If nil, samples
+ * will be rendered without tone mapping and values above the maximum EDR value
+ * -[NSScreen maximumExtendedDynamicRangeColorComponentValue] may be clamped.
+ * Defaults to nil. */
+@property (strong, nullable) CAEDRMetadata *EDRMetadata API_AVAILABLE(macos(10.14.6));
 
 /* This property controls if this layer and its drawables will be synchronized
  * to the display's Vsync. The default value is YES. */
diff -ruN /tmp/62023-8627/QuartzCore.framework/Headers/CoreAnimation.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h
--- /tmp/62023-8627/QuartzCore.framework/Headers/CoreAnimation.h	2019-06-17 14:07:12.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h	2019-06-09 21:32:44.000000000 -0400
@@ -34,6 +34,7 @@
 #import <QuartzCore/CATransform3D.h>
 #import <QuartzCore/CATransformLayer.h>
 #import <QuartzCore/CAValueFunction.h>
+#import <QuartzCore/CAEDRMetadata.h>
 #endif
 
 #endif /* COREANIMATION_H */

```