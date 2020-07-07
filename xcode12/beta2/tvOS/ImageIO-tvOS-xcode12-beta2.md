#ImageIO.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageMetadata.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageMetadata.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageMetadata.h	2020-06-18 10:55:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageMetadata.h	2020-07-06 00:32:07.000000000 -0400
@@ -469,7 +469,7 @@
 
 
 #ifdef __BLOCKS__
-///*! @functiongroup Iterating through tags of CGImageMetadataRef */
+/*  Iterating through tags of CGImageMetadataRef */
 /*!
  * @typedef CGImageMetadataTagBlock
  * @abstract The block type used by CGImageMetadataEnumerateTagsUsingBlock

```