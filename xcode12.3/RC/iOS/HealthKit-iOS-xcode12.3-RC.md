#HealthKit.framework
https://github.com/xamarin/xamarin-macios/pull/10240

``` diff
diff -ruN /Applications/Xcode_12.3.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKMetadata.h /Applications/Xcode_12.3.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKMetadata.h
--- /Applications/Xcode_12.3.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKMetadata.h	2020-11-10 16:53:34.000000000 -0500
+++ /Applications/Xcode_12.3.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKMetadata.h	2020-11-30 07:33:02.000000000 -0500
@@ -527,6 +527,7 @@
  */
 typedef NS_ENUM(NSInteger, HKAppleECGAlgorithmVersion) {
     HKAppleECGAlgorithmVersion1 = 1,
+    HKAppleECGAlgorithmVersion2 API_AVAILABLE(ios(14.3), watchos(7.2)) = 2,
 } API_AVAILABLE(ios(14.0), watchos(7.0));
 
 /*!
@@ -587,22 +588,4 @@
 */
 HK_EXTERN NSString * const HKMetadataKeyLowCardioFitnessEventThreshold API_AVAILABLE(ios(14.3), watchos(7.2));
 
-/*!
- @enum          HKAppleSixMinuteWalkTestDistanceEstimateType
- @abstract      Specificies which alternate estimation algorithm was used when producing this six minute walk test distance sample.
- @constant      HKAppleSixMinuteWalkTestDistanceEstimateTypeLowLatency   Indicates that this sample was produced using a smaller window of
-                                                                         data. These lower latency estimates can be useful in scenarios where
-                                                                         a user may have recently had a mobility impacting event.
- */
-typedef NS_ENUM(NSInteger, HKAppleSixMinuteWalkTestDistanceEstimateType) {
-    HKAppleSixMinuteWalkTestDistanceEstimateTypeLowLatency = 1,
-} API_AVAILABLE(ios(14.3), watchos(7.2));
-
-/*!
- @constant      HKMetadataKeyAppleSixMinuteWalkTestDistanceEstimateType
- @abstract      Specifies that an alternate estimation algorithm was used when producing this six minute walk test distance sample.
- @discussion    The expected value type is an NSNumber containing a HKAppleSixMinuteWalkTestDistanceEstimateType value. This key is read-only.
- */
-HK_EXTERN NSString * const HKMetadataKeyAppleSixMinuteWalkTestDistanceEstimateType API_AVAILABLE(ios(14.3), watchos(7.2));
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.3.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSample.h /Applications/Xcode_12.3.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSample.h
--- /Applications/Xcode_12.3.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSample.h	2020-11-10 16:55:30.000000000 -0500
+++ /Applications/Xcode_12.3.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKSample.h	2020-11-30 05:08:24.000000000 -0500
@@ -28,7 +28,7 @@
  @abstract      Indicates whether a sample has an undetermined duration.
  @discussion    Computed based on the endDate of a sample.
  */
-@property (readonly) BOOL hasUndeterminedDuration API_AVAILABLE(ios(14.0), watchos(7.0));
+@property (readonly) BOOL hasUndeterminedDuration API_AVAILABLE(ios(14.3), watchos(7.2));
 
 
 @end

```