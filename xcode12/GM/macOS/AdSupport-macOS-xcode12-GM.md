#AdSupport.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h	2020-08-13 13:17:32.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h	2020-08-10 13:40:23.000000000 -0400
@@ -7,19 +7,17 @@
 */
 
 #import <Foundation/Foundation.h>
+#import <os/availability.h>
 
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(6), macosx(10.14), tvos(6))
+NS_CLASS_AVAILABLE(10_14, 6_0)
 @interface ASIdentifierManager : NSObject
 
-+ (ASIdentifierManager *)sharedManager;
++ (ASIdentifierManager * _Nonnull)sharedManager;
 
-@property (nonatomic, readonly) NSUUID *advertisingIdentifier;
-@property (nonatomic, readonly, getter=isAdvertisingTrackingEnabled) BOOL advertisingTrackingEnabled API_DEPRECATED("This has been replaced by functionality in AppTrackingTransparency's ATTrackingManager class.", ios(6, 14), macosx(10.14, 11.0), tvos(6, 14));
+- (void)clearAdvertisingIdentifier API_UNAVAILABLE(ios, tvos);
 
-- (void)clearAdvertisingIdentifier API_UNAVAILABLE(ios, macos, tvos);
+@property (nonnull, nonatomic, readonly) NSUUID *advertisingIdentifier;
+@property (nonatomic, readonly, getter=isAdvertisingTrackingEnabled) BOOL advertisingTrackingEnabled;
 
-@end
 
-NS_ASSUME_NONNULL_END
+@end

```