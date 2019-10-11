#CoreTelephony.framework

``` diff
diff -ruN /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriber.h /Applications/Xcode112-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriber.h
--- /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriber.h	2019-08-19 20:42:24.000000000 -0400
+++ /Applications/Xcode112-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriber.h	2019-10-08 19:28:36.000000000 -0400
@@ -25,11 +25,12 @@
 
 @class CTSubscriber;
 
+API_AVAILABLE(ios(12.1)) API_UNAVAILABLE(macCatalyst, watchos) API_UNAVAILABLE(macos, tvos)
 @protocol CTSubscriberDelegate
 - (void)subscriberTokenRefreshed:(CTSubscriber *)subscriber;
 @end
 
-CORETELEPHONY_CLASS_AVAILABLE(7_0)
+CORETELEPHONY_CLASS_AVAILABLE(7_0) API_UNAVAILABLE(macCatalyst, watchos) API_UNAVAILABLE(macos, tvos)
 @interface CTSubscriber : NSObject
 
 /*
@@ -55,13 +56,15 @@
  */
 
 @property (nonatomic, readonly) NSString* identifier
-API_UNAVAILABLE(macos)
+API_UNAVAILABLE(macos, tvos)
 API_AVAILABLE(ios(12.1))
+API_UNAVAILABLE(macCatalyst, watchos)
 ;
 
 @property (nonatomic, weak) id<CTSubscriberDelegate> delegate
-API_UNAVAILABLE(macos)
+API_UNAVAILABLE(macos, tvos)
 API_AVAILABLE(ios(12.1))
+API_UNAVAILABLE(macCatalyst, watchos)
 ;
 
 @end
diff -ruN /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriberInfo.h /Applications/Xcode112-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriberInfo.h
--- /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriberInfo.h	2019-08-19 20:42:24.000000000 -0400
+++ /Applications/Xcode112-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriberInfo.h	2019-10-08 19:28:36.000000000 -0400
@@ -13,11 +13,12 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-CORETELEPHONY_CLASS_AVAILABLE(6_0)
+CORETELEPHONY_CLASS_AVAILABLE(6_0) API_UNAVAILABLE(macCatalyst, watchos) API_UNAVAILABLE(macos, tvos)
 @interface CTSubscriberInfo : NSObject
 
 + (NSArray<CTSubscriber *> *)subscribers
 API_AVAILABLE(ios(12.1))
+API_UNAVAILABLE(macCatalyst, watchos)
 ;
 
 + (CTSubscriber*) subscriber

```