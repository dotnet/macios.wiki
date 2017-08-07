#MediaAccessibility.framework

``` diff
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MAAudibleMedia.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MAAudibleMedia.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MAAudibleMedia.h	2017-07-13 03:41:48.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MAAudibleMedia.h	2017-07-27 23:45:11.000000000 -0400
@@ -33,7 +33,7 @@
  @abstract User preference for audible media characteristic
  @result An array containing the preferred order of media characteristics for audible media.
  */
-MA_EXPORT CFArrayRef MAAudibleMediaCopyPreferredCharacteristics() CF_AVAILABLE(10_10, 8_0);
+MA_EXPORT CFArrayRef MAAudibleMediaCopyPreferredCharacteristics(void) CF_AVAILABLE(10_10, 8_0);
 
 CF_ASSUME_NONNULL_END
 MA_EXTERN_C_END

```