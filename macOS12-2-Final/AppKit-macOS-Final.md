#AppKit.framework

``` diff
diff -ruN /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopoverTouchBarItem.h /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopoverTouchBarItem.h
--- /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopoverTouchBarItem.h	2016-11-09 23:55:16.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopoverTouchBarItem.h	2016-11-18 16:36:10.000000000 -0500
@@ -86,9 +86,4 @@
 - (NSGestureRecognizer *)makeStandardActivatePopoverGestureRecognizer;
 @end
 
-@interface NSPopoverTouchBarItem (NSOldAPI)
-/* The following API was introduced internally on 10.12.1 and deprecated before FCS, but claim deprecation on 10.12 in order to trigger build warnings on the default deployment target of 10.12 */
-@property BOOL supportsPressAndHold NS_DEPRECATED_MAC(10_12, 10_12, "Use pressAndHoldTouchBar instead.");
-@end
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h
--- /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h	2016-11-09 23:55:17.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h	2016-11-18 16:36:10.000000000 -0500
@@ -211,11 +211,4 @@
 - (IBAction)toggleTouchBarCustomizationPalette:(nullable id)sender NS_AVAILABLE_MAC(10_12_2);
 @end
 
-@interface NSTouchBar (NSOldAPI)
-/* The following API were introduced internally on 10.12.1 and deprecated before FCS, but claim deprecation on 10.12 in order to trigger build warnings on the default deployment target of 10.12 */
-@property (copy) NSArray<NSTouchBarItemIdentifier> *customizationDefaultItemIdentifiers  NS_DEPRECATED_WITH_REPLACEMENT_MAC("defaultItemIdentifiers", 10_12, 10_12) ;
-@property (copy) NSArray<NSTouchBarItemIdentifier> *itemIdentifiers  NS_DEPRECATED_WITH_REPLACEMENT_MAC("defaultItemIdentifiers", 10_12, 10_12);
-@property (copy) NSSet<NSTouchBarItem *> *defaultItems NS_DEPRECATED_WITH_REPLACEMENT_MAC("templateItems", 10_12, 10_12);
-@end
-
 NS_ASSUME_NONNULL_END

```