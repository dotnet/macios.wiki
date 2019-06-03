#HealthKitUI.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKitUI.framework/Headers/HKActivityRingView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKitUI.framework/Headers/HKActivityRingView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKitUI.framework/Headers/HKActivityRingView.h	2018-10-19 17:05:57.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKitUI.framework/Headers/HKActivityRingView.h	2019-06-01 16:41:43.000000000 -0400
@@ -18,7 +18,7 @@
 /**
  @property      activitySummary
  @abstract      The activity summary that is currently being displayed in the activity ring view
- @discussion    Setting this properly directly will not animate ring changes
+ @discussion    Setting this property directly will not animate ring changes
  */
 @property (nonatomic, strong, nullable) HKActivitySummary *activitySummary;
 

```