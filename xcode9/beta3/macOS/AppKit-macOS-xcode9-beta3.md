#AppKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h	2017-06-15 22:25:10.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h	2017-06-30 22:56:11.000000000 -0400
@@ -446,6 +446,7 @@
 APPKIT_EXTERN NSImageName const NSImageNameTouchBarRecordStartTemplate NS_AVAILABLE_MAC(10_12_2);
 APPKIT_EXTERN NSImageName const NSImageNameTouchBarRecordStopTemplate NS_AVAILABLE_MAC(10_12_2);
 APPKIT_EXTERN NSImageName const NSImageNameTouchBarRefreshTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarRemoveTemplate NS_AVAILABLE_MAC(10_13);
 APPKIT_EXTERN NSImageName const NSImageNameTouchBarRewindTemplate NS_AVAILABLE_MAC(10_12_2);
 APPKIT_EXTERN NSImageName const NSImageNameTouchBarRotateLeftTemplate NS_AVAILABLE_MAC(10_12_2);
 APPKIT_EXTERN NSImageName const NSImageNameTouchBarRotateRightTemplate NS_AVAILABLE_MAC(10_12_2);
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicator.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicator.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicator.h	2017-06-15 22:25:10.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicator.h	2017-06-30 22:56:11.000000000 -0400
@@ -24,6 +24,8 @@
 
 @property NSLevelIndicatorStyle levelIndicatorStyle NS_AVAILABLE_MAC(10_10);
 
+@property (getter=isEditable) BOOL editable NS_AVAILABLE_MAC(10_13);
+
 #pragma mark Value Thresholds
 
 @property double minValue;
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h	2017-06-15 22:25:10.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h	2017-06-30 22:56:11.000000000 -0400
@@ -34,6 +34,8 @@
 APPKIT_EXTERN NSPasteboardType const NSPasteboardTypeSound 			NS_AVAILABLE_MAC(10_6); // Replaces NSSoundPboardType
 APPKIT_EXTERN NSPasteboardType const NSPasteboardTypeMultipleTextSelection 	NS_AVAILABLE_MAC(10_6); // Replaces NSMultipleTextSelectionPboardType
 APPKIT_EXTERN NSPasteboardType const NSPasteboardTypeTextFinderOptions		NS_AVAILABLE_MAC(10_7); // Replaces NSPasteboardTypeFindPanelSearchOptions
+APPKIT_EXTERN NSPasteboardType const NSPasteboardTypeURL                        NS_AVAILABLE_MAC(10_13); // Equivalent to kUTTypeURL
+APPKIT_EXTERN NSPasteboardType const NSPasteboardTypeFileURL                    NS_AVAILABLE_MAC(10_13); // Equivalent to kUTTypeFileURL
 
 
 /* Standard Pasteboard Names */
```
