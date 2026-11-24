#AppKit.framework

``` diff
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextField.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextField.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextField.h	2026-11-04 03:32:07
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextField.h	2026-11-23 18:18:33
@@ -43,7 +43,7 @@
 /// Set border shape
 /// `NSControlBorderShapeAutomatic` sets text field or subclass to default system shape.
 /// `NSControlBorderShapeCircle` sets text field or subclass to `NSControlBorderShapeAutomatic`.
-@property NSControlBorderShape borderShape API_AVAILABLE(macos(26.0));
+@property NSControlBorderShape borderShape API_AVAILABLE(macos(26.1));
 
 /* The preferredMaxLayoutWidth determines the maximum width of the intrinsicContentSize. If the text field wraps, the intrinsic height will be large enough to show the entire text contents at that width. The default is 0, which implies no maximum preferred width.
  */

```