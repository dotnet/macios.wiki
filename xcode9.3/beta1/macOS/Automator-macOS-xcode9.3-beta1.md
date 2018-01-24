#Automator.framework

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMBundleAction.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMBundleAction.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMBundleAction.h	2017-08-10 18:25:58.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Automator.framework/Headers/AMBundleAction.h	2017-11-08 21:47:27.000000000 -0500
@@ -15,7 +15,7 @@
 // AMBundleAction
 
 NS_CLASS_AVAILABLE_MAC(10_4)
-@interface AMBundleAction : AMAction <NSCoding, NSCopying> {
+@interface AMBundleAction : AMAction <NSCopying, NSSecureCoding> {
    @private
 	__weak NSView *_view;
 	NSBundle *_bundle;

```