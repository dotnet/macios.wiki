#AccessorySetupKit.framework
https://github.com/xamarin/xamarin-macios/pull/20857

``` diff
diff -ruN /Applications/Xcode_16.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AccessorySetupKit.framework/Headers/ASPickerDisplayItem.h /Applications/Xcode_16.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AccessorySetupKit.framework/Headers/ASPickerDisplayItem.h
--- /Applications/Xcode_16.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AccessorySetupKit.framework/Headers/ASPickerDisplayItem.h	2024-07-27 10:28:34
+++ /Applications/Xcode_16.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AccessorySetupKit.framework/Headers/ASPickerDisplayItem.h	2024-08-07 20:52:54
@@ -30,11 +30,7 @@
 NS_SWIFT_SENDABLE
 @interface ASPickerDisplayItem : NSObject
 
-/// NOTE:-  `name` and `image` is ignored if display item matched with an already authorized accessory for another app
-
-/// Ask user to rename accessory.
-@property (readwrite, assign, nonatomic) BOOL allowsRename
-API_DEPRECATED_WITH_REPLACEMENT( "ASPickerDisplayItem.setupOptions", ios( 18.0, 18.0 ) );
+/// NOTE:-  `name` and `productImage` is ignored if display item matched with an already authorized accessory for another app
 
 /// Accessory's display name on picker as title.
 @property (readonly, copy, nonatomic) NSString *name;

```