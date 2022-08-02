#AdSupport.framework
https://github.com/xamarin/xamarin-macios/pull/8999

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h	2020-05-02 22:40:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h	2020-06-18 10:43:11.000000000 -0400
@@ -7,17 +7,19 @@
 */
 
 #import <Foundation/Foundation.h>
-#import <os/availability.h>
 
-NS_CLASS_AVAILABLE(10_14, 6_0)
-@interface ASIdentifierManager : NSObject
+NS_ASSUME_NONNULL_BEGIN
 
-+ (ASIdentifierManager * _Nonnull)sharedManager;
+API_AVAILABLE(ios(6), macosx(10.14), tvos(6))
+@interface ASIdentifierManager : NSObject
 
-- (void)clearAdvertisingIdentifier API_UNAVAILABLE(ios, tvos);
++ (ASIdentifierManager *)sharedManager;
 
-@property (nonnull, nonatomic, readonly) NSUUID *advertisingIdentifier;
-@property (nonatomic, readonly, getter=isAdvertisingTrackingEnabled) BOOL advertisingTrackingEnabled;
+@property (nonatomic, readonly) NSUUID *advertisingIdentifier;
+@property (nonatomic, readonly, getter=isAdvertisingTrackingEnabled) BOOL advertisingTrackingEnabled API_DEPRECATED("This has been replaced by functionality in AppTrackingTransparency's ATTrackingManager class.", ios(6, 14), macosx(10.14, 10.16), tvos(6, 14));
 
+- (void)clearAdvertisingIdentifier API_UNAVAILABLE(ios, macos, tvos);
 
 @end
+
+NS_ASSUME_NONNULL_END

```