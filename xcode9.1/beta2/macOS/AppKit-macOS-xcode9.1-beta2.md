#AppKit.framework

``` 
diff -ruN /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontPanel.h /Applications/Xcode91-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontPanel.h
--- /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontPanel.h	2017-08-28 23:45:31.000000000 -0400
+++ /Applications/Xcode91-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontPanel.h	2017-10-04 21:16:55.000000000 -0400
@@ -24,7 +24,7 @@
     NSFontPanelModeMaskAllEffects = 0XFFF00,
     NSFontPanelModesMaskStandardModes = 0xFFFF,
     NSFontPanelModesMaskAllModes = 0xFFFFFFFF
-} NS_ENUM_AVAILABLE_MAC(10_13);
+};
 
 @interface NSObject (NSFontPanelValidationAdditions)
 - (NSFontPanelModeMask)validModesForFontPanel:(NSFontPanel *)fontPanel;
diff -ruN /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSText.h /Applications/Xcode91-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSText.h
--- /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSText.h	2017-08-28 23:45:31.000000000 -0400
+++ /Applications/Xcode91-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSText.h	2017-10-04 21:16:55.000000000 -0400
@@ -60,7 +60,7 @@
     NSTextMovementDown          = 0x16,
     NSTextMovementCancel        = 0x17,
     NSTextMovementOther         = 0
-} NS_ENUM_AVAILABLE_MAC(10_13);
+};
 
 @interface NSText : NSView <NSChangeSpelling, NSIgnoreMisspelledWords> {
     /*All instance variables are private*/

```