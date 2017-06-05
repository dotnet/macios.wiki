#AdSupport.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h	2016-09-23 20:36:19.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h	2017-05-19 22:43:33.000000000 -0400
@@ -11,9 +11,9 @@
 NS_CLASS_AVAILABLE(NA, 6_0)
 @interface ASIdentifierManager : NSObject
 
-+ (ASIdentifierManager *)sharedManager;
++ (ASIdentifierManager * _Nonnull)sharedManager;
 
-@property (nonatomic,readonly) NSUUID *advertisingIdentifier;
-@property (nonatomic,readonly,getter=isAdvertisingTrackingEnabled) BOOL advertisingTrackingEnabled;
+@property (nonnull, nonatomic, readonly) NSUUID *advertisingIdentifier;
+@property (nonatomic, readonly, getter=isAdvertisingTrackingEnabled) BOOL advertisingTrackingEnabled;
 
 @end

```