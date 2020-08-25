#AppKit.framework
https://github.com/xamarin/xamarin-macios/pull/9481

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2020-07-30 04:40:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2020-08-13 09:32:57.000000000 -0400
@@ -4894,9 +4894,19 @@
   - Selector: "bestMatchFromAppearancesWithNames:"
     MethodKind: Instance
     SwiftName: bestMatch(from:)
+  - Selector: "performAsCurrentDrawingAppearance:"
+    MethodKind: Instance
+    SwiftName: performAsCurrentDrawingAppearance(_:)
   - Selector: "setCurrentAppearance:"
     MethodKind: Class
     SwiftName: setCurrent(_:)
+  - Selector: currentDrawingAppearance
+    MethodKind: Class
+    ResultType: "NSAppearance * _Nonnull"
+  Properties:
+  - Name: currentDrawingAppearance
+    PropertyKind: Class
+    SwiftImportAsAccessors: true
 - Name: NSApplication
   Methods:
   - Selector: "activateIgnoringOtherApps:"
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAppearance.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAppearance.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAppearance.h	2020-07-30 08:15:03.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAppearance.h	2020-08-13 13:17:35.000000000 -0400
@@ -21,8 +21,19 @@
 
 @property (readonly, copy) NSAppearanceName name API_AVAILABLE(macos(10.9));
 
-// Setting and identifying the current appearance in the thread.
-@property (class, null_resettable, strong) NSAppearance *currentAppearance; // setting to nil indicates the default appearance
+// Sets the current thread's appearance, which is used for drawing, resolving colors/images, and laying out views.
+// Automatically set by NSView before that view's drawRect:, updateLayer, and layout methods are invoked.
+// At other times its return value is unreliable (depending on if the previous caller restored it to a previous value after setting it).
+// This is not the correct way to determine the 'system' appearance. Use a view's, window's, or the app's effectiveAppearance.
+@property (class, null_resettable, strong) NSAppearance *currentAppearance API_DEPRECATED("Use -performAsCurrentDrawingAppearance: to temporarily set the drawing appearance, or +currentDrawingAppearance to access the currently drawing appearance.", macos(10.9, API_TO_BE_DEPRECATED));
+
+// The appearance which has been made active for drawing (usually by locking focus on a view)
+// and is used for color and asset resolution.
+@property (class, readonly, strong) NSAppearance *currentDrawingAppearance API_AVAILABLE(macos(11.0));
+
+// Make the receiver the active drawing appearance and perform the block.
+// Saves and restores the previous current appearance.
+- (void)performAsCurrentDrawingAppearance:(void (NS_NOESCAPE ^)(void))block API_AVAILABLE(macos(11.0));
 
 /* Finds and returns an NSAppearance based on the name. 
  For standard appearances such as NSAppearanceNameAqua, a built-in appearance is returned.
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchToolbarItem.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchToolbarItem.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchToolbarItem.h	2020-07-30 08:15:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchToolbarItem.h	2020-08-13 13:17:40.000000000 -0400
@@ -22,19 +22,22 @@
 // An NSSearchField displayed in the toolbar item. While inside the toolbar item, the field properties and layout constraints are managed by the item. The field should be configured before assigned. The width constraint for the field could be updated after assigned. When set to nil, will reset to a search field with the default configuration.
 @property (strong) NSSearchField *searchField;
 
+// The base view property is owned by the toolbar item and not available for customization.
+@property (nullable, strong) NSView *view NS_UNAVAILABLE;
+
 // When YES, the cancel button in the field resigns the first responder status of the search field as clearing the contents. The default is YES.
 @property BOOL resignsFirstResponderWithCancel;
 
-// The minimum width for the toolbar item when keyboard focused.
-// WARNING This property is still under review. It is subject to change.
-@property CGFloat minimumWidthForSearchFieldRepresentation;
-
-// The preferred width for the toolbar item when keyboard focused. This value is used to configure the toolbar item whenever its search field gets the keyboard focus.
-// WARNING This property is still under review. It is subject to change.
-@property CGFloat preferredWidthForSearchFieldRepresentation;
+// The preferred width for the search field. This value is used to configure the search field width whenever it gets the keyboard focus.If specifying custom width constraints to the search field, they should not conflict with this value.
+@property CGFloat preferredWidthForSearchField;
+
+// With the following two methods, clients of this toolbar item API can explicitly control the search interaction session programatically.
+// Starts a search interaction. If necessary, expands to the preferred width and moves the keyboard focus to the search field.
+- (void)beginSearchInteraction;
+
+// Ends a search interaction. Gives up the first responder by calling -endEditing: to the search field. Adjusts to the natural available width for the toolbar item if necessary.
+- (void)endSearchInteraction;
 
-// The base view property is owned by the toolbar item and not available for customization.
-@property (nullable, strong) NSView *view NS_UNAVAILABLE;
 @end
 
 API_UNAVAILABLE_END

```
