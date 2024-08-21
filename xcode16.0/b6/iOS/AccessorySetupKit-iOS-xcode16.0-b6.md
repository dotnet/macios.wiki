#AccessorySetupKit.framework

``` diff
diff -ruN /Applications/Xcode_16.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AccessorySetupKit.framework/Headers/ASAccessorySettings.h /Applications/Xcode_16.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AccessorySetupKit.framework/Headers/ASAccessorySettings.h
--- /Applications/Xcode_16.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AccessorySetupKit.framework/Headers/ASAccessorySettings.h	2024-07-27 10:28:34
+++ /Applications/Xcode_16.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AccessorySetupKit.framework/Headers/ASAccessorySettings.h	2024-08-07 20:52:54
@@ -31,7 +31,8 @@
 
 /*!
     @property    bluetoothTransportBridgingIdentifier
-    @abstract    6-byte Identifier for bridging classic transport profiles.
+    @abstract    6-byte Identifier for bridging classic transport profiles. This property is ignored if accessory is already authorized and bridged from another app.
+
 */
 @property (readwrite, copy, nullable, nonatomic) NSData *bluetoothTransportBridgingIdentifier;
 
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