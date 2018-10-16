#CoreTelephony.framework
https://github.com/xamarin/xamarin-macios/pull/4993

``` diff
diff -ruN /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriber.h /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriber.h
--- /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriber.h	2018-09-14 03:49:28.000000000 -0400
+++ /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriber.h	2018-09-28 12:06:09.000000000 -0400
@@ -16,8 +16,18 @@
  *
  * Description:
  *     The name of the NSNotification sent when the carrier token is available.
+ *     The `object' argument is set to the CTSubscriber instance for which the token was refreshed.
  */
-CORETELEPHONY_EXTERN NSString * const CTSubscriberTokenRefreshed  __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_7_0);
+CORETELEPHONY_EXTERN NSString * const CTSubscriberTokenRefreshed
+API_UNAVAILABLE(macos)
+API_DEPRECATED_WITH_REPLACEMENT("-[CTSubscriberDelegate subscriberTokenRefreshed:]", ios(7.0, 12.1))
+;
+
+@class CTSubscriber;
+
+@protocol CTSubscriberDelegate
+- (void)subscriberTokenRefreshed:(CTSubscriber *)subscriber;
+@end
 
 CORETELEPHONY_CLASS_AVAILABLE(7_0)
 @interface CTSubscriber : NSObject
@@ -30,8 +40,28 @@
  *     This API is deprecated without replacement. Starting in iOS 11.3, this API returns nil.
  */
 @property (nonatomic, readonly, retain, nullable) NSData* carrierToken
-__API_UNAVAILABLE(macos, watchos, tvos)
-__API_DEPRECATED("Deprecated; returns nil starting in iOS 11.3.", ios(7.0, 11.0))
+API_UNAVAILABLE(macos, watchos, tvos)
+API_DEPRECATED("Deprecated; returns nil starting in iOS 11.3.", ios(7.0, 11.0))
+;
+
+/*
+ * identifier
+ *
+ * Description:
+ *     An implementation-defined identifier that can be used to correlate this CTSubscriber
+ *     with information vended by other API's.
+ *     The format of the identifier can change across software releases. Therefore, applications
+ *     should not persist it.
+ */
+
+@property (nonatomic, readonly) NSString* identifier
+API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(12.1))
+;
+
+@property (nonatomic, weak) id<CTSubscriberDelegate> delegate
+API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(12.1))
 ;
 
 @end
diff -ruN /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriberInfo.h /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriberInfo.h
--- /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriberInfo.h	2018-09-14 03:49:28.000000000 -0400
+++ /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriberInfo.h	2018-09-28 12:06:09.000000000 -0400
@@ -16,7 +16,13 @@
 CORETELEPHONY_CLASS_AVAILABLE(6_0)
 @interface CTSubscriberInfo : NSObject
 
-+ (CTSubscriber*) subscriber;
++ (NSArray<CTSubscriber *> *)subscribers
+API_AVAILABLE(ios(12.1))
+;
+
++ (CTSubscriber*) subscriber
+API_DEPRECATED_WITH_REPLACEMENT("Use subscribers instead", ios(6.0, 12.1))
+;
 
 @end
 

```