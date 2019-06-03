#CoreAudioKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUViewController.h	2018-10-19 17:05:49.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/AUViewController.h	2019-05-18 23:22:00.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CABTMIDICentralViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CABTMIDICentralViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CABTMIDICentralViewController.h	2018-10-19 17:05:49.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CABTMIDICentralViewController.h	2019-06-01 16:41:48.000000000 -0400
@@ -10,6 +10,6 @@
 
 #import <UIKit/UIKit.h>
 
-NS_CLASS_AVAILABLE_IOS(8_0)
+API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, watchos)
 @interface CABTMIDICentralViewController : UITableViewController
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CABTMIDILocalPeripheralViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CABTMIDILocalPeripheralViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CABTMIDILocalPeripheralViewController.h	2018-10-19 17:05:49.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CABTMIDILocalPeripheralViewController.h	2019-06-01 16:41:48.000000000 -0400
@@ -10,6 +10,6 @@
 
 #import <UIKit/UIKit.h>
 
-NS_CLASS_AVAILABLE_IOS(8_0)
+API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, tvos, watchos)
 @interface CABTMIDILocalPeripheralViewController : UIViewController
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CAInterAppAudioSwitcherView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CAInterAppAudioSwitcherView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CAInterAppAudioSwitcherView.h	2018-10-19 17:05:49.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CAInterAppAudioSwitcherView.h	2019-06-01 16:44:16.000000000 -0400
@@ -12,9 +12,9 @@
 #import <AudioUnit/AudioUnit.h>
 #import <UIKit/UIKit.h>
 
-NS_CLASS_AVAILABLE_IOS(8_0)
-
 NS_ASSUME_NONNULL_BEGIN
+
+API_DEPRECATED("Inter-App Audio API is deprecated in favor of Audio Units", ios(8.0, 13.0)) API_UNAVAILABLE(uikitformac, macos, tvos, watchos)
 @interface CAInterAppAudioSwitcherView : UIView
 @property (getter = isShowingAppNames) BOOL showingAppNames; // Defaults to NO
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CAInterAppAudioTransportView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CAInterAppAudioTransportView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CAInterAppAudioTransportView.h	2018-10-19 17:05:49.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreAudioKit.framework/Headers/CAInterAppAudioTransportView.h	2019-06-01 16:44:16.000000000 -0400
@@ -11,9 +11,10 @@
 #import <UIKit/UIKit.h>
 #import <AudioUnit/AudioUnit.h>
 
-NS_CLASS_AVAILABLE_IOS(8_0)
 
 NS_ASSUME_NONNULL_BEGIN
+
+API_DEPRECATED("Inter-App Audio API is deprecated in favor of Audio Units", ios(8.0, 13.0)) API_UNAVAILABLE(uikitformac, macos, tvos, watchos)
 @interface CAInterAppAudioTransportView : UIView
 @property(getter=isEnabled)							BOOL enabled;
 

```