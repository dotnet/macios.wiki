#AdSupport.framework
https://github.com/xamarin/xamarin-macios/pull/4213

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h	2018-04-27 19:05:36.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h	2018-05-31 01:40:20.000000000 -0700
@@ -7,13 +7,17 @@
 */
 
 #import <Foundation/Foundation.h>
+#import <os/availability.h>
 
-NS_CLASS_AVAILABLE(NA, 6_0)
+NS_CLASS_AVAILABLE(10_14, 6_0)
 @interface ASIdentifierManager : NSObject
 
 + (ASIdentifierManager * _Nonnull)sharedManager;
 
+- (void)clearAdvertisingIdentifier API_UNAVAILABLE(ios, tvos);
+
 @property (nonnull, nonatomic, readonly) NSUUID *advertisingIdentifier;
 @property (nonatomic, readonly, getter=isAdvertisingTrackingEnabled) BOOL advertisingTrackingEnabled;
 
+
 @end

```