#AppKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2017-06-30 22:56:11.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2017-07-20 00:17:09.000000000 -0400
@@ -677,6 +677,17 @@
       Parameters:
       - Position: 0
         Nullability: U
+  - Name: NSFontDescriptor
+    Methods:
+    - Selector: 'fontDescriptorWithSymbolicTraits:'
+      MethodKind: Instance
+      Parameters:
+      - Position: 0
+        Type: "NSFontSymbolicTraits"
+    Properties:
+    - Name: symbolicTraits
+      PropertyKind: Instance
+      Type: "NSFontSymbolicTraits"
   - Name: NSGroupTouchBarItem
     Methods:
     - Selector: 'groupItemWithIdentifier:items:'
@@ -796,8 +807,9 @@
     Availability: available
   - Name: NSSpellingState
     SwiftName: NSSpellingState
+    EnumKind: none
   - Name: NSFontDescriptorSymbolicTraits
-    SwiftName: NSFontSymbolicTraits
+    SwiftName: NSFontDescriptorSymbolicTraits
   - Name: NSFontPanelModeMask
     SwiftName: NSFontPanelModeMask
   - Name: NSAlertStyle
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h	2017-06-30 22:56:11.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h	2017-07-20 00:17:09.000000000 -0400
@@ -89,7 +89,7 @@
 typedef NS_ENUM(NSInteger, NSSpellingState) {
     NSSpellingStateSpellingFlag NS_ENUM_AVAILABLE_MAC(10_5) = (1 << 0),
     NSSpellingStateGrammarFlag NS_ENUM_AVAILABLE_MAC(10_5)  = (1 << 1)
-} NS_ENUM_AVAILABLE_MAC(10_13);
+};
 
 /************************ Attribute fixing ************************/
 
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontAssetRequest.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontAssetRequest.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontAssetRequest.h	2017-06-30 22:56:11.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontAssetRequest.h	2017-07-20 00:17:09.000000000 -0400
@@ -10,6 +10,8 @@
 #import <Foundation/NSProgress.h>
 #import <AppKit/AppKitDefines.h>
 
+@class NSFontDescriptor;
+
 #if __OBJC2__
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h	2017-06-30 22:56:11.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h	2017-07-20 00:17:09.000000000 -0400
@@ -13,14 +13,11 @@
 #import <AppKit/AppKitDefines.h>
 
 
-/* Symbolic Font Traits */
-/*!
-    @enum NSFontSymbolicTraits
-    @abstract Symbolic representation of stylistic font attributes.
-    @discussion NSFontSymbolicTraits symbolically describes stylistic aspects of a font. The upper 16 bits is used to describe appearance of the font whereas the lower 16 bits for typeface. The font appearance information represented by the upper 16 bits can be used for stylistic font matching. The symbolic traits supersedes the existing NSFontTraitMask type used by NSFontManager. The corresponding values are kept compatible between NSFontTraitMask and NSFontSymbolicTraits.
-*/
 NS_ASSUME_NONNULL_BEGIN
 
+/* Symbolic Font Traits */
+typedef uint32_t NSFontSymbolicTraits; // Deprecated. Use NSFontDescriptorSymbolicTraits instead
+
 typedef NS_OPTIONS(uint32_t, NSFontDescriptorSymbolicTraits) {
     NSFontDescriptorTraitItalic = 1u << 0,
     NSFontDescriptorTraitBold = 1u << 1,
@@ -178,7 +175,6 @@
 APPKIT_EXTERN const NSFontWeight NSFontWeightBlack NS_AVAILABLE_MAC(10_11);
 
 // Deprecated
-typedef uint32_t NSFontSymbolicTraits; // Deprecated. Use NSFontDescriptorSymbolicTraits instead
 typedef uint32_t NSFontFamilyClass; // Deprecated. Use NSFontDescriptorSymbolicTraits instead
 
 // The following enum items are deprecated. Use NSFontDescriptorSymbolicTraits instead
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableColumn.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableColumn.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableColumn.h	2017-06-30 22:56:11.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableColumn.h	2017-07-20 00:17:09.000000000 -0400
@@ -80,7 +80,7 @@
 
 - (void)sizeToFit;
 
-/* A column is considered sortable if it has a sortDescriptorPrototype. This prototype defines several things about the columns sorting.  he prototype's ascending value defines the default sorting direction. Its key defines an arbitrary attribute which helps clients identify what to sort, while the selector defines how to sort. Note that, it is not required that the key be the same as the identifier. However, the key must be unique from the key used by other columns. The sortDescriptor is archived.
+/* A column is considered sortable if it has a sortDescriptorPrototype. This prototype defines several things about the columns sorting. The prototype's ascending value defines the default sorting direction. Its key defines an arbitrary attribute which helps clients identify what to sort, while the selector defines how to sort. Note that, it is not required that the key be the same as the identifier. However, the key must be unique from the key used by other columns. The sortDescriptor is archived.
  */
 @property (nullable, copy) NSSortDescriptor *sortDescriptorPrototype;
 
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceCompression.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceCompression.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceCompression.h	2017-06-30 22:56:11.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceCompression.h	2017-07-20 00:17:09.000000000 -0400
@@ -7,6 +7,7 @@
 
 #import <Foundation/NSObjCRuntime.h>
 #import <Foundation/NSGeometry.h>
+#import <Foundation/NSArray.h>
 
 NS_ASSUME_NONNULL_BEGIN
 

```