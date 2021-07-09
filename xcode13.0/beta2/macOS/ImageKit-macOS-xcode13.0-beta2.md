#ImageKit.framework
https://github.com/xamarin/xamarin-macios/pull/12095

``` diff
diff -ruN /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKCameraDeviceView.h /Applications/Xcode_13.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKCameraDeviceView.h
--- /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKCameraDeviceView.h	2021-06-02 11:06:12.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKCameraDeviceView.h	2021-06-17 14:32:41.000000000 -0400
@@ -218,6 +218,44 @@
  @abstract download all items.
  */
 - (IBAction)downloadAllItems: (id)sender;
+
+
+/*!
+ @method setCustomIconSizeSlider:
+ @abstract provide your own NSSlider to resize item thumbnails
+ */
+- (void)setCustomIconSizeSlider: (NSSlider*)slider;
+
+/*!
+ @method setCustomModeControl:
+ @abstract provide your own control to toggle between IKCameraDeviceViewDisplayMode table / icon
+ */
+- (void)setCustomModeControl: (NSSegmentedControl*)control;
+
+/*!
+ @method setCustomActionButton:
+ @abstract provide your own control to toggle between IKCameraDeviceViewDisplayMode table / icon
+ */
+- (void)setCustomActionControl: (NSSegmentedControl*)control;
+
+/*!
+ @method setCustomRotateButton:
+ @abstract provide your own control to rotate items (multiple of 90º)
+ */
+- (void)setCustomRotateControl: (NSSegmentedControl*)control;
+
+/*!
+ @method setCustomDeleteControl:
+ @abstract provide your own control to delete selected items
+*/
+- (void)setCustomDeleteControl: (NSSegmentedControl*)control;
+
+/*!
+ @method setShowStatusInfoAsWindowSubtitle:
+ @abstract display status info as window subtitle
+ */
+- (void)setShowStatusInfoAsWindowSubtitle: (BOOL)value;
+
 @end
 
 #endif

```