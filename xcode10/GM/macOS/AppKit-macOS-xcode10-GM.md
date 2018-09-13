#AppKit.framework
https://github.com/xamarin/xamarin-macios/pull/4795

``` diff
diff -ruN /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSKeyValueBinding.h /Applications/Xcode10GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSKeyValueBinding.h
--- /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSKeyValueBinding.h	2018-08-08 00:24:43.000000000 -0400
+++ /Applications/Xcode10GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSKeyValueBinding.h	2018-08-30 22:23:04.000000000 -0400
@@ -10,18 +10,20 @@
+NS_CLASS_AVAILABLE_MAC(10_14)
 @interface NSBindingSelectionMarker : NSObject <NSCopying>
 // Subclassing or instantiating NSBindingSelectionMarker is not supported.
 - (instancetype)init NS_UNAVAILABLE;
 
-@property (class, readonly, strong) NSBindingSelectionMarker *multipleValuesSelectionMarker;
-@property (class, readonly, strong) NSBindingSelectionMarker *noSelectionMarker;
-@property (class, readonly, strong) NSBindingSelectionMarker *notApplicableSelectionMarker;
+@property (class, readonly, strong) NSBindingSelectionMarker *multipleValuesSelectionMarker NS_AVAILABLE_MAC(10_14);
+@property (class, readonly, strong) NSBindingSelectionMarker *noSelectionMarker NS_AVAILABLE_MAC(10_14);
+@property (class, readonly, strong) NSBindingSelectionMarker *notApplicableSelectionMarker NS_AVAILABLE_MAC(10_14);
 @end
 
 APPKIT_EXTERN NSBindingSelectionMarker * NSMultipleValuesMarker NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBindingSelectionMarker.multipleValuesSelectionMarker", 10_0, API_TO_BE_DEPRECATED);
@@ -229,5 +231,9 @@
 APPKIT_EXTERN NSBindingOption NSValueTransformerNameBindingOption;
 APPKIT_EXTERN NSBindingOption NSValueTransformerBindingOption;
 
+/// NSManagedObjectContext implements the NSEditor and NSEditorRegistration protocols for use with NSControllers and NSDocument
+@interface NSManagedObjectContext (NSEditorAndEditorRegistrationConformance) <NSEditor, NSEditorRegistration>
+@end
+
 NS_ASSUME_NONNULL_END
```
