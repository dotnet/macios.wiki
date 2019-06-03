#MediaAccessibility.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MACaptionAppearance.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MACaptionAppearance.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MACaptionAppearance.h	2018-10-19 17:06:38.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MACaptionAppearance.h	2019-06-01 16:39:16.000000000 -0400
@@ -36,12 +36,12 @@
  @constant kMACaptionAppearanceDomainDefault
     The system defaults which will not change during a user session. These settings should be used for comparison, not to render captions. For example, when rendering a glyph some caption render engines need to get the user-defined font and the system-defined font to determeine the final pixel size to render a glyph. Most render engines will never need to use this domain.
  */
-typedef CF_ENUM(CFIndex, MACaptionAppearanceDomain) {
-    kMACaptionAppearanceDomainDefault   = 0,
-    kMACaptionAppearanceDomainUser      = 1,
+typedef CF_ENUM(CFIndex, MACaptionAppearanceDomain)
+{
+    kMACaptionAppearanceDomainDefault = 0,
+    kMACaptionAppearanceDomainUser = 1,
 } CF_ENUM_AVAILABLE(10_9, 7_0);
 
-
 /*!
  @enum MACaptionAppearanceDisplayType
  
@@ -55,10 +55,11 @@
  @constant kMACaptionAppearanceDisplayTypeAlwaysOn
     The best available captioning track should always be displayed, whether it be CC, SDH, or subtitles.
  */
-typedef CF_ENUM(CFIndex, MACaptionAppearanceDisplayType) {
-    kMACaptionAppearanceDisplayTypeForcedOnly     = 0,
-    kMACaptionAppearanceDisplayTypeAutomatic      = 1,
-    kMACaptionAppearanceDisplayTypeAlwaysOn       = 2,
+typedef CF_ENUM(CFIndex, MACaptionAppearanceDisplayType)
+{
+    kMACaptionAppearanceDisplayTypeForcedOnly = 0,
+    kMACaptionAppearanceDisplayTypeAutomatic = 1,
+    kMACaptionAppearanceDisplayTypeAlwaysOn = 2,
 } CF_ENUM_AVAILABLE(10_9, 7_0);
 
 /*!
@@ -72,9 +73,10 @@
  @constant kMACaptionAppearanceBehaviorUseContentIfAvailable
     Content, application, or otherwise-defined values should override the returned value. If no other value is defined, then the return value should be used.
  */
-typedef CF_ENUM(CFIndex, MACaptionAppearanceBehavior) {
-    kMACaptionAppearanceBehaviorUseValue                = 0,
-    kMACaptionAppearanceBehaviorUseContentIfAvailable   = 1,
+typedef CF_ENUM(CFIndex, MACaptionAppearanceBehavior)
+{
+    kMACaptionAppearanceBehaviorUseValue = 0,
+    kMACaptionAppearanceBehaviorUseContentIfAvailable = 1,
 } CF_ENUM_AVAILABLE(10_9, 7_0);
 
 /*!
@@ -100,15 +102,16 @@
  @constant kMACaptionAppearanceFontStyleSmallCapital
     Font style for fonts similar to Engravers Gothic.
  */
-typedef CF_ENUM(CFIndex, MACaptionAppearanceFontStyle) {
-    kMACaptionAppearanceFontStyleDefault                    = 0,
-    kMACaptionAppearanceFontStyleMonospacedWithSerif        = 1,
-    kMACaptionAppearanceFontStyleProportionalWithSerif      = 2,
-    kMACaptionAppearanceFontStyleMonospacedWithoutSerif     = 3,
-    kMACaptionAppearanceFontStyleProportionalWithoutSerif   = 4,
-    kMACaptionAppearanceFontStyleCasual                     = 5,
-    kMACaptionAppearanceFontStyleCursive                    = 6,
-    kMACaptionAppearanceFontStyleSmallCapital               = 7,
+typedef CF_ENUM(CFIndex, MACaptionAppearanceFontStyle)
+{
+    kMACaptionAppearanceFontStyleDefault = 0,
+    kMACaptionAppearanceFontStyleMonospacedWithSerif = 1,
+    kMACaptionAppearanceFontStyleProportionalWithSerif = 2,
+    kMACaptionAppearanceFontStyleMonospacedWithoutSerif = 3,
+    kMACaptionAppearanceFontStyleProportionalWithoutSerif = 4,
+    kMACaptionAppearanceFontStyleCasual = 5,
+    kMACaptionAppearanceFontStyleCursive = 6,
+    kMACaptionAppearanceFontStyleSmallCapital = 7,
 } CF_ENUM_AVAILABLE(10_9, 7_0);
 
 /*!
@@ -130,13 +133,14 @@
  @constant kMACaptionAppearanceTextEdgeStyleDropShadow
     Shadow edge style.
  */
-typedef CF_ENUM(CFIndex, MACaptionAppearanceTextEdgeStyle) {
-    kMACaptionAppearanceTextEdgeStyleUndefined      = 0,
-    kMACaptionAppearanceTextEdgeStyleNone           = 1,
-    kMACaptionAppearanceTextEdgeStyleRaised         = 2,
-    kMACaptionAppearanceTextEdgeStyleDepressed      = 3,
-    kMACaptionAppearanceTextEdgeStyleUniform        = 4,
-    kMACaptionAppearanceTextEdgeStyleDropShadow     = 5,
+typedef CF_ENUM(CFIndex, MACaptionAppearanceTextEdgeStyle)
+{
+    kMACaptionAppearanceTextEdgeStyleUndefined = 0,
+    kMACaptionAppearanceTextEdgeStyleNone = 1,
+    kMACaptionAppearanceTextEdgeStyleRaised = 2,
+    kMACaptionAppearanceTextEdgeStyleDepressed = 3,
+    kMACaptionAppearanceTextEdgeStyleUniform = 4,
+    kMACaptionAppearanceTextEdgeStyleDropShadow = 5,
 } CF_ENUM_AVAILABLE(10_9, 7_0);
 
 /*!
@@ -162,7 +166,6 @@
  */
 MA_EXPORT CFStringRef const MAMediaCharacteristicTranscribesSpokenDialogForAccessibility CF_AVAILABLE(10_9, 7_0);
 
-
 #pragma mark Language preferences
 /*——————————————————————————————————————————————————————————————————————————————————————*/
 /*! @group Language preferences                                                         */
@@ -232,8 +235,6 @@
 MA_EXPORT
 CFArrayRef MACaptionAppearanceCopyPreferredCaptioningMediaCharacteristics(MACaptionAppearanceDomain domain) CF_AVAILABLE(10_9, 7_0);
 
-
-
 #pragma mark Color preferences
 /*——————————————————————————————————————————————————————————————————————————————————————*/
 /*! @group Color preferences                                                            */
@@ -246,7 +247,7 @@
  @result User preference for foreground/text color.
  */
 MA_EXPORT
-CGColorRef MACaptionAppearanceCopyForegroundColor(MACaptionAppearanceDomain domain, MACaptionAppearanceBehavior * __nullable behavior) CF_AVAILABLE(10_9, 7_0);
+CGColorRef MACaptionAppearanceCopyForegroundColor(MACaptionAppearanceDomain domain, MACaptionAppearanceBehavior *__nullable behavior) CF_AVAILABLE(10_9, 7_0);
 
 /*!
  @function MACaptionAppearanceCopyBackgroundColor
@@ -257,7 +258,7 @@
  @result User preference for background color.
  */
 MA_EXPORT
-CGColorRef MACaptionAppearanceCopyBackgroundColor(MACaptionAppearanceDomain domain, MACaptionAppearanceBehavior * __nullable behavior) CF_AVAILABLE(10_9, 7_0);
+CGColorRef MACaptionAppearanceCopyBackgroundColor(MACaptionAppearanceDomain domain, MACaptionAppearanceBehavior *__nullable behavior) CF_AVAILABLE(10_9, 7_0);
 
 /*!
  @function MACaptionAppearanceCopyWindowColor
@@ -268,7 +269,7 @@
  @result User preference for window color.
  */
 MA_EXPORT
-CGColorRef MACaptionAppearanceCopyWindowColor(MACaptionAppearanceDomain domain,MACaptionAppearanceBehavior * __nullable behavior) CF_AVAILABLE(10_9, 7_0);
+CGColorRef MACaptionAppearanceCopyWindowColor(MACaptionAppearanceDomain domain, MACaptionAppearanceBehavior *__nullable behavior) CF_AVAILABLE(10_9, 7_0);
 
 /*!
  @function MACaptionAppearanceGetForegroundOpacity
@@ -278,7 +279,7 @@
  @result User preference for foreground opacity.
  */
 MA_EXPORT
-CGFloat MACaptionAppearanceGetForegroundOpacity(MACaptionAppearanceDomain domain, MACaptionAppearanceBehavior * __nullable behavior) CF_AVAILABLE(10_9, 7_0);
+CGFloat MACaptionAppearanceGetForegroundOpacity(MACaptionAppearanceDomain domain, MACaptionAppearanceBehavior *__nullable behavior) CF_AVAILABLE(10_9, 7_0);
 
 /*!
  @function MACaptionAppearanceGetBackgroundOpacity
@@ -288,7 +289,7 @@
  @result User preference for background opacity.
  */
 MA_EXPORT
-CGFloat MACaptionAppearanceGetBackgroundOpacity(MACaptionAppearanceDomain domain, MACaptionAppearanceBehavior * __nullable behavior) CF_AVAILABLE(10_9, 7_0);
+CGFloat MACaptionAppearanceGetBackgroundOpacity(MACaptionAppearanceDomain domain, MACaptionAppearanceBehavior *__nullable behavior) CF_AVAILABLE(10_9, 7_0);
 
 /*!
  @function MACaptionAppearanceGetWindowOpacity
@@ -298,7 +299,7 @@
  @result User preference for window opacity.
  */
 MA_EXPORT
-CGFloat MACaptionAppearanceGetWindowOpacity(MACaptionAppearanceDomain domain,MACaptionAppearanceBehavior * __nullable behavior) CF_AVAILABLE(10_9, 7_0);
+CGFloat MACaptionAppearanceGetWindowOpacity(MACaptionAppearanceDomain domain, MACaptionAppearanceBehavior *__nullable behavior) CF_AVAILABLE(10_9, 7_0);
 
 /*!
  @function MACaptionAppearanceGetWindowRoundedCornerRadius
@@ -308,7 +309,7 @@
  @result User preference for caption-window corner radius.
  */
 MA_EXPORT
-CGFloat MACaptionAppearanceGetWindowRoundedCornerRadius(MACaptionAppearanceDomain domain, MACaptionAppearanceBehavior * __nullable behavior) CF_AVAILABLE(10_9, 7_0);
+CGFloat MACaptionAppearanceGetWindowRoundedCornerRadius(MACaptionAppearanceDomain domain, MACaptionAppearanceBehavior *__nullable behavior) CF_AVAILABLE(10_9, 7_0);
 
 #pragma mark Text Preferences
 /*——————————————————————————————————————————————————————————————————————————————————————*/
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MADefinitions.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MADefinitions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MADefinitions.h	2019-03-14 06:23:29.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MADefinitions.h	2019-06-02 01:37:46.000000000 -0400
@@ -8,21 +8,21 @@
 
 
 #if defined(__cplusplus)
-#    define MA_EXTERN_C_BEGIN extern "C" {
-#    define MA_EXTERN_C_END   }
+#define MA_EXTERN_C_BEGIN extern "C" {
+#define MA_EXTERN_C_END }
 #else
-#    define MA_EXTERN_C_BEGIN
-#    define MA_EXTERN_C_END
+#define MA_EXTERN_C_BEGIN
+#define MA_EXTERN_C_END
 #endif
 
 
-#   define MA_VISIBLE __attribute__((visibility ("default")))
+#define MA_VISIBLE __attribute__((visibility("default")))
 
 
 #if defined(__cplusplus)
-#   define MA_EXTERN extern "C"
+#define MA_EXTERN extern "C"
 #else
-#   define MA_EXTERN extern
+#define MA_EXTERN extern
 #endif
 
 #define MA_EXPORT MA_EXTERN MA_VISIBLE
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MAImageCaptioning.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MAImageCaptioning.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MAImageCaptioning.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MAImageCaptioning.h	2019-06-02 01:37:46.000000000 -0400
@@ -0,0 +1,55 @@
+/*!
+ @header
+ 
+ @discussion
+ Methods to set and get an image's accessibility caption embedded in image metadata.
+ */
+
+#ifndef MediaAccessibility_MAImageCaptioning_h
+#define MediaAccessibility_MAImageCaptioning_h
+
+#include <AvailabilityMacros.h>
+
+#include <MediaAccessibility/MADefinitions.h>
+#include <CoreFoundation/CoreFoundation.h>
+
+CF_ASSUME_NONNULL_BEGIN
+
+/*!
+ @function MAImageCaptioningCopyCaption
+ @abstract Returns an accessibility caption from an image's metadata.
+ @param url The URL locating the image on disk.
+ @param error If an error occurs, a description will be provided.
+ @result A string with the image caption. Nil if there's no caption.
+ @discussion A convenience function for retrieving a caption from an image file that aims to describe the photo accurately.
+ This checks for XMP metadata field: Iptc4xmpExt:AOContentDescription.
+ */
+MA_EXPORT
+_Nullable CFStringRef MAImageCaptioningCopyCaption(CFURLRef url, CFErrorRef _Nullable * _Nullable CF_RETURNS_RETAINED error) API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0), macos(10.15)) CF_RETURNS_RETAINED;
+
+/*!
+ @function MAImageCaptioningSetCaption
+ @abstract Sets the accessibility caption into an image's metadata.
+ @param url The URL locating the image on disk.
+ @param error If an error occurs, a description will be provided.
+ @param string The accessility caption.
+ @result A bool representing whether the operation was successful.
+ @discussion A convenience function for setting a caption to an image file that aims to describe the photo accurately.
+ This sets the XMP metadata field: Iptc4xmpExt:AOContentDescription.
+ */
+MA_EXPORT
+bool MAImageCaptioningSetCaption(CFURLRef url, CFStringRef __nullable string, CFErrorRef _Nullable * _Nullable CF_RETURNS_RETAINED error) API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0), macos(10.15));
+
+/*!
+ @function MAImageCaptioningCopyMetadataTagPath
+ @abstract Returns the metadata tagpath for this key.
+ This tag path can be used to copy metadata directly using CGImageMetadataCopyTagWithPath from the CGImageMetadataRef, for example.
+ @result A string representing the tag path.
+ @discussion This returns the appropriate metadata tag path to be used.
+ */
+MA_EXPORT
+CFStringRef MAImageCaptioningCopyMetadataTagPath(void) API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0), macos(10.15)) CF_RETURNS_RETAINED;
+
+CF_ASSUME_NONNULL_END
+
+#endif /* MediaAccessibility_MAImageCaptioning_h */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MediaAccessibility.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MediaAccessibility.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MediaAccessibility.h	2018-10-16 01:39:14.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MediaAccessibility.h	2019-06-02 01:37:46.000000000 -0400
@@ -7,5 +7,6 @@
 #include <MediaAccessibility/MADefinitions.h>
 #include <MediaAccessibility/MACaptionAppearance.h>
 #include <MediaAccessibility/MAAudibleMedia.h>
+#include <MediaAccessibility/MAImageCaptioning.h>
 
 #endif

```