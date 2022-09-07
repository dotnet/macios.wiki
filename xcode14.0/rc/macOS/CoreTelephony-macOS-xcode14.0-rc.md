#CoreTelephony.framework

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCall.h /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCall.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCall.h	2022-08-05 12:40:35.000000000 -0500
+++ /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCall.h	2022-08-03 21:05:52.000000000 -0500
@@ -6,8 +6,6 @@
  *
  */
 
-#ifdef __OBJC__
-
 #import <Foundation/Foundation.h>
 #import <CoreTelephony/CoreTelephonyDefines.h>
 
@@ -49,5 +47,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-
-#endif // __OBJC__
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCallCenter.h /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCallCenter.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCallCenter.h	2022-08-05 12:40:35.000000000 -0500
+++ /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCallCenter.h	2022-08-03 21:05:52.000000000 -0500
@@ -6,8 +6,6 @@
  *
  */
 
-#ifdef __OBJC__
-
 #import <Foundation/Foundation.h>
 #import <CoreTelephony/CoreTelephonyDefines.h>
 
@@ -41,5 +39,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-
-#endif // __OBJC__
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCarrier.h /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCarrier.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCarrier.h	2022-08-05 12:40:35.000000000 -0500
+++ /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCarrier.h	2022-08-03 21:05:53.000000000 -0500
@@ -6,14 +6,12 @@
  *
  */
 
-#ifdef __OBJC__
-
 #import <Foundation/Foundation.h>
 #import <CoreTelephony/CoreTelephonyDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-CORETELEPHONY_CLASS_DEPRECATED(4_0, 16_0, "Deprecated with no replacement")
+CORETELEPHONY_CLASS_AVAILABLE(4_0)
 @interface CTCarrier : NSObject
 
 /*
@@ -22,10 +20,7 @@
  * Discussion:
  *   An NSString containing the name of the subscriber's cellular service provider.
  */
-@property (nonatomic, readonly, retain, nullable) NSString *carrierName
-API_UNAVAILABLE(macos, tvos)
-API_DEPRECATED("Deprecated; returns '--' at some point in the future", ios(4.0, 16.0), watchos(3.0, 9.0))
-;
+@property (nonatomic, readonly, retain, nullable) NSString *carrierName __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_4_0);
 
 /*
  * mobileCountryCode
@@ -34,11 +29,7 @@
  *   An NSString containing the mobile country code for the subscriber's 
  *   cellular service provider, in its numeric representation
  */
-@property (nonatomic, readonly, retain, nullable) NSString *mobileCountryCode
-API_UNAVAILABLE(macos, tvos)
-API_DEPRECATED("Deprecated; returns '65535' at some point in the future", ios(4.0, 16.0), watchos(3.0, 9.0))
-;
-
+@property (nonatomic, readonly, retain, nullable) NSString *mobileCountryCode __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_4_0);
 
 /*
  * mobileNetworkCode
@@ -47,11 +38,7 @@
  *   An NSString containing the  mobile network code for the subscriber's 
  *   cellular service provider, in its numeric representation
  */
-@property (nonatomic, readonly, retain, nullable) NSString *mobileNetworkCode
-API_UNAVAILABLE(macos, tvos)
-API_DEPRECATED("Deprecated; returns '65535' at some point in the future", ios(4.0, 16.0), watchos(3.0, 9.0))
-;
-
+@property (nonatomic, readonly, retain, nullable) NSString *mobileNetworkCode __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_4_0);
 
 /*
  * isoCountryCode
@@ -62,10 +49,7 @@
  *   country code string
  */
 
-@property (nonatomic, readonly, retain, nullable) NSString* isoCountryCode
-API_UNAVAILABLE(macos, tvos)
-API_DEPRECATED("Deprecated; returns '--' at some point in the future", ios(4.0, 16.0), watchos(3.0, 9.0))
-;
+@property (nonatomic, readonly, retain, nullable) NSString* isoCountryCode __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_4_0);
 
 /*
  * allowsVOIP
@@ -75,13 +59,9 @@
  *   made on its network, NO otherwise.
  */
 
-@property (nonatomic, readonly, assign) BOOL allowsVOIP
-API_UNAVAILABLE(macos, tvos)
-API_DEPRECATED("Deprecated; returns YES at some point in the future", ios(4.0, 16.0), watchos(3.0, 9.0))
-;
+@property (nonatomic, readonly, assign) BOOL allowsVOIP __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_4_0);
 
 @end
 
 NS_ASSUME_NONNULL_END
 
-#endif // __OBJC__
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriber.h /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriber.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriber.h	2022-08-05 12:40:35.000000000 -0500
+++ /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriber.h	2022-08-03 21:05:53.000000000 -0500
@@ -6,8 +6,6 @@
  *
  */
 
-#ifdef __OBJC__
-
 #import <Foundation/Foundation.h>
 #import <CoreTelephony/CoreTelephonyDefines.h>
 
@@ -72,5 +70,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-
-#endif // __OBJC__
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriberInfo.h /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriberInfo.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriberInfo.h	2022-08-05 12:40:35.000000000 -0500
+++ /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTSubscriberInfo.h	2022-08-03 21:05:53.000000000 -0500
@@ -6,8 +6,6 @@
  *
  */
 
-#ifdef __OBJC__
-
 #import <Foundation/Foundation.h>
 #import <CoreTelephony/CoreTelephonyDefines.h>
 
@@ -30,5 +28,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-
-#endif // __OBJC__
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h	2022-08-05 15:55:34.000000000 -0500
+++ /Applications/Xcode_14.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h	2022-08-03 21:05:53.000000000 -0500
@@ -6,8 +6,6 @@
  *
  */
 
-#ifdef __OBJC__
-
 #import <Foundation/Foundation.h>
 #import <CoreTelephony/CoreTelephonyDefines.h>
 
@@ -159,4 +157,3 @@
 
 NS_ASSUME_NONNULL_END
 
-#endif // __OBJC__

```