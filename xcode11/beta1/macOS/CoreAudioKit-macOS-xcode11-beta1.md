#CoreAudioKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUCustomViewPersistentData.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUCustomViewPersistentData.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUCustomViewPersistentData.h	2018-08-17 20:15:49.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUCustomViewPersistentData.h	2019-05-21 23:17:11.000000000 -0400
@@ -11,12 +11,13 @@
                      http://developer.apple.com/bugreporter/
 */
 
-#import <Foundation/NSObjCRuntime.h> // NS_ASSUME_NONNULL_BEGIN
+#import <Foundation/NSObjCRuntime.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 @class NSDictionary;
 
+API_AVAILABLE(macos(10.6)) API_UNAVAILABLE(ios, tvos, watchos)
 @protocol AUCustomViewPersistentData
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUGenericView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUGenericView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUGenericView.h	2018-08-17 20:15:49.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUGenericView.h	2019-05-21 23:17:11.000000000 -0400
@@ -28,12 +28,15 @@
 @class AUGenericView
 @abstract  An AUGenericView object retrieves and instantiates a generic user interface view for the given audio unit
 */
+API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos)
 @interface AUGenericView : NSView <AUCustomViewPersistentData> {
+    @private
 #if __OBJC_GC__
 	__strong
 #endif
 	void *		_reserved[32];
 }
+
 /* @property audioUnit
 @abstract Read-only property for the audio unit associated with the view
 @result	  The audio unit associated with the generic view
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUPannerView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUPannerView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUPannerView.h	2018-08-17 20:15:49.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUPannerView.h	2019-05-21 23:17:12.000000000 -0400
@@ -18,6 +18,8 @@
 @abstract  An AUPannerView object retrieves and instantiates a generic panner view for the given panner unit
 */
 NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos)
 @interface AUPannerView : NSView {}
 /*! @property audioUnit
 	@abstract Read-only property for the audio unit associated with the view
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUViewController.h	2018-10-19 17:05:49.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUViewController.h	2019-05-18 23:22:00.000000000 -0400
@@ -4,6 +4,7 @@
 //
 //  Copyright © 2015 Apple Inc. All rights reserved.
 //
+#if __OBJC2__
 
 #import <AudioUnit/AudioUnit.h>
 #import <Foundation/NSExtensionRequestHandling.h>
@@ -18,7 +19,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos)
 @interface AUViewController : AUViewControllerBase <NSExtensionRequestHandling>
 @end
 
@@ -32,7 +33,7 @@
 
 		See the documentation for supportedViewConfigurations.
 */
-NS_CLASS_AVAILABLE(10_13, 11_0)
+API_AVAILABLE(macos(10.13), ios(11.0)) API_UNAVAILABLE(watchos)
 @interface AUAudioUnitViewConfiguration : NSObject <NSSecureCoding>
 
 /*!	@method		initWithWidth
@@ -70,6 +71,7 @@
 
 @end
 
+API_AVAILABLE(macos(10.12), ios(10.0)) API_UNAVAILABLE(watchos)
 @interface AUAudioUnit (AUAudioUnit_ViewController)
 /*!	@method	requestViewControllerWithCompletionHandler:
 	@brief	Obtains an audio unit's view controller (and thereby a view).
@@ -103,7 +105,7 @@
 		In case an empty set is returned from this method, it is considered that the plugin only 
 		supports the largest available view configuration.
 */
-- (NSIndexSet *)supportedViewConfigurations:(NSArray<AUAudioUnitViewConfiguration *> *)availableViewConfigurations API_AVAILABLE(macosx(10.13), ios(11.0));
+- (NSIndexSet *)supportedViewConfigurations:(NSArray<AUAudioUnitViewConfiguration *> *)availableViewConfigurations API_AVAILABLE(macosx(10.13), ios(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!	@method		selectViewConfiguration
 	@param		viewConfiguration
@@ -120,8 +122,11 @@
 		Audio Units should override this method with the logic needed to adapt their view controller 
 		to the requested configuration.
 */
-- (void)selectViewConfiguration:(AUAudioUnitViewConfiguration *)viewConfiguration API_AVAILABLE(macosx(10.13), ios(11.0));
+- (void)selectViewConfiguration:(AUAudioUnitViewConfiguration *)viewConfiguration API_AVAILABLE(macosx(10.13), ios(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
 NS_ASSUME_NONNULL_END
+
+#endif
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CABTLEMIDIWindowController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CABTLEMIDIWindowController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CABTLEMIDIWindowController.h	2018-08-17 20:15:49.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CABTLEMIDIWindowController.h	2019-05-21 23:17:12.000000000 -0400
@@ -20,6 +20,7 @@
  
  @discussion To use this class, create an instance of the CABTLEMIDIWindowController, initialize it, and call showWindow: to display the UI.
  */
+API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios, tvos, watchos)
 @interface CABTLEMIDIWindowController : NSWindowController {
 @private
     CABTLEMIDIImpl     *_impl;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CAInterDeviceAudioViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CAInterDeviceAudioViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CAInterDeviceAudioViewController.h	2018-08-17 20:15:49.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CAInterDeviceAudioViewController.h	2019-05-21 23:17:12.000000000 -0400
@@ -15,6 +15,7 @@
  
  @discussion To use this class, create an instance of the CAInterDeviceAudioController, get the view and add it as a subview of a NSWindow.
  */
+API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios, tvos, watchos)
 @interface CAInterDeviceAudioViewController : NSViewController
 @end
 #endif
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CANetworkBrowserWindowController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CANetworkBrowserWindowController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CANetworkBrowserWindowController.h	2018-08-17 20:15:49.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CANetworkBrowserWindowController.h	2019-05-21 23:17:11.000000000 -0400
@@ -22,6 +22,7 @@
  
  @discussion To use this class, create an instance of the CANetworkBrowserWindowController, initialize it, and call showWindow: to display the UI.
  */
+API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios, tvos, watchos)
 @interface CANetworkBrowserWindowController : NSWindowController {
 @private
     CANetworkBrowserImpl *_impl;

```