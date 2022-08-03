#HealthKit.framework
https://github.com/xamarin/xamarin-macios/pull/15612

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKMetadata.h /Applications/Xcode_14.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKMetadata.h
--- /Applications/Xcode_14.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKMetadata.h	2022-06-30 19:25:59.000000000 -0400
+++ /Applications/Xcode_14.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKMetadata.h	2022-07-22 09:57:30.000000000 -0400
@@ -676,14 +676,14 @@
 
 /*!
  @constant      HKMetadataKeyQuantityClampedToLowerBound
- @abstract      Represents the quantity being clamped to a lower bound.
+ @abstract      Indicates the quantity was clamped to a lower bound.
  @discussion    Value is a BOOL indicating whether or not the quantity value in the sample has been clamped to some lower bound
  */
 HK_EXTERN NSString * const HKMetadataKeyQuantityClampedToLowerBound API_AVAILABLE(ios(16.0), watchos(9.0), macCatalyst(16.0), macos(13.0));
 
 /*!
  @constant      HKMetadataKeyQuantityClampedToUpperBound
- @abstract      Represents the quantity being clamped to an upper bound.
+ @abstract      Indicates the quantity was clamped to an upper bound.
  @discussion    Value is a BOOL indicating whether or not the quantity value in the sample has been clamped to some upper bound
  */
 HK_EXTERN NSString * const HKMetadataKeyQuantityClampedToUpperBound API_AVAILABLE(ios(16.0), watchos(9.0), macCatalyst(16.0), macos(13.0));

```