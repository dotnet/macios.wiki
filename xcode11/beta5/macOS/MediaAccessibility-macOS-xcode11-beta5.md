# MediaAccessibility.framework
https://github.com/xamarin/xamarin-macios/pull/6733

``` diff
diff -ruN /tmp/16603-10181/MediaAccessibility.framework/Headers/MACaptionAppearance.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MACaptionAppearance.h
--- /tmp/16603-10181/MediaAccessibility.framework/Headers/MACaptionAppearance.h	2019-07-29 14:47:25.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaAccessibility.framework/Headers/MACaptionAppearance.h	2019-07-20 08:04:48.000000000 -0400
@@ -166,6 +166,13 @@
  */
 MA_EXPORT CFStringRef const MAMediaCharacteristicTranscribesSpokenDialogForAccessibility CF_AVAILABLE(10_9, 7_0);
 
+/*!
+ @function MACaptionAppearanceDidDisplayCaptions
+ @abstract Called by clients to inform accessibility products that captions have been displayed onscreen.
+ @param strings An array of CFStringRef or CFAttributedStringRef objects that represent the text that is being displayed. An empty array is used to indicate that no captions are being displayed.
+ */
+void MACaptionAppearanceDidDisplayCaptions(CFArrayRef strings);
+
 #pragma mark Language preferences
 /*——————————————————————————————————————————————————————————————————————————————————————*/
 /*! @group Language preferences                                                         */

```