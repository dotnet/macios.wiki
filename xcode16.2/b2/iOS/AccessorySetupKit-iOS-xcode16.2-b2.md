#AccessorySetupKit.framework
https://github.com/xamarin/xamarin-macios/pull/21692

``` diff
diff -ruN /Applications/Xcode_16.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AccessorySetupKit.framework/Headers/ASDiscoveryDescriptor.h /Applications/Xcode_16.2.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AccessorySetupKit.framework/Headers/ASDiscoveryDescriptor.h
--- /Applications/Xcode_16.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AccessorySetupKit.framework/Headers/ASDiscoveryDescriptor.h	2024-09-29 04:29:37
+++ /Applications/Xcode_16.2.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AccessorySetupKit.framework/Headers/ASDiscoveryDescriptor.h	2024-10-27 06:50:21
@@ -45,6 +45,10 @@
 /// The accessory's Bluetooth manufacturer data mask.
 @property (readwrite, copy, nullable, nonatomic) NSData *bluetoothManufacturerDataMask;
 
+/// The accessory's over-the-air Bluetooth name substring compare options.
+@property (readwrite, assign, nonatomic) NSStringCompareOptions bluetoothNameSubstringCompareOptions
+API_AVAILABLE( ios( 18.2 ) ) API_UNAVAILABLE(macos, macCatalyst, watchos, tvos, visionos);
+
 /// The accessory's over-the-air Bluetooth name substring.
 @property (readwrite, copy, nullable, nonatomic) NSString *bluetoothNameSubstring;
 

```