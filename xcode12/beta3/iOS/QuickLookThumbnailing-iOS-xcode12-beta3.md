#QuickLookThumbnailing.framework
https://github.com/xamarin/xamarin-macios/pull/9388

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLookThumbnailing.framework/Headers/QLThumbnailGenerationRequest.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLookThumbnailing.framework/Headers/QLThumbnailGenerationRequest.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLookThumbnailing.framework/Headers/QLThumbnailGenerationRequest.h	2020-07-01 15:13:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLookThumbnailing.framework/Headers/QLThumbnailGenerationRequest.h	2020-07-17 21:40:15.000000000 -0400
@@ -10,7 +10,7 @@
 #import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
 #import <QuickLookThumbnailing/QLThumbnailingBase.h>
-
+#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>
 
 @class QLThumbnailRepresentation;
 
@@ -42,6 +42,11 @@
               representationTypes:(QLThumbnailGenerationRequestRepresentationTypes)representationTypes;
 
 /**
+The content type of the file being thumbnailed is used to determine the provider of the thumbnail and the icon styles applied if iconMode is requested. By default the content type is derived from the file extension. Setting this property will override the derived content type. This is useful for files that don't have meaningful extensions but for which you may already know the content type. 
+ */
+@property (nonatomic, copy, null_resettable) UTType *contentType API_AVAILABLE(ios(14.0), macos(11.0));
+
+/**
  Defaults to 0. If set, the thumbnail will have a width and height greater or equal to minimumDimension * scale.
  If set and it is not possible to generate thumbnails of minimumDimension for any of the requested QLThumbnailGenerationRequestRepresentationTypes, no thumbnail will be provided.
  */

```