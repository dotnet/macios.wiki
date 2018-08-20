#CarPlay.framework
https://github.com/xamarin/xamarin-macios/pull/4650

``` diff
diff -ruN /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h
--- /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h	2018-07-28 01:15:35.000000000 -0400
+++ /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h	2018-08-10 15:06:33.000000000 -0400
@@ -280,6 +280,10 @@
 
 /**
  Called when navigation has been canceled by the system.
+ 
+ @note In CarPlay systems that have native navigation, it is expected that only either the native navigation or the iPhone
+ can be actively navigating. When navigation begins in the native system, all CarPlay supported navigation
+ apps that are actively navigating will need to end their navigation session.
  */
 - (void)mapTemplateDidCancelNavigation:(CPMapTemplate *)mapTemplate;
 
diff -ruN /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplate.h /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplate.h
--- /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplate.h	2018-07-28 01:15:36.000000000 -0400
+++ /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplate.h	2018-08-10 15:06:33.000000000 -0400
@@ -15,6 +15,11 @@
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPTemplate : NSObject <NSSecureCoding>
 
+/**
+ Any custom data or an object associated with this template can be stored in this property.
+ */
+@property (nullable, nonatomic, strong) id userInfo;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTravelEstimates.h /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTravelEstimates.h
--- /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTravelEstimates.h	2018-07-28 01:15:36.000000000 -0400
+++ /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTravelEstimates.h	2018-08-10 15:06:33.000000000 -0400
@@ -17,6 +17,12 @@
 
 /**
  Initialize a @c CPTravelEstimates with distance and time remaining.
+
+ @note A distance value less than 0 or a time remaining value less than 0 will render
+ as "--" in the ETA and trip preview cards, indicating that distance or time remaining are
+ unavailable, due to route calculations/rerouting or internet connectivity problems.
+ Values less than 0 are distinguished from distance or time values equal to 0; your app may
+ display 0 as the user is imminently arriving at their destination.
  */
 - (instancetype)initWithDistanceRemaining:(NSMeasurement<NSUnitLength *> *)distance timeRemaining:(NSTimeInterval)time NS_DESIGNATED_INITIALIZER;
 
diff -ruN /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h
--- /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h	2018-07-28 01:15:36.000000000 -0400
+++ /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h	2018-08-10 15:06:33.000000000 -0400
@@ -29,6 +29,7 @@
  variant that fits your specified content.
  @param image An image to be animated while this template is visible. The system
  enforces a minimum cycle duration of 0.3 seconds and a maximum cycle duration of 5 seconds.
+ Voice Control state images may be a maximum of 150 by 150 points.
  @param repeats For an animated image, YES if the animation should repeat indefinitely, NO
  to run the animation only once.
  */

```