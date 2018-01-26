#PassKit.framework
## Alex PR3340

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSuicaPassProperties.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSuicaPassProperties.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSuicaPassProperties.h	2017-09-01 18:41:00.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSuicaPassProperties.h	2018-01-18 00:58:45.000000000 -0500
@@ -6,14 +6,14 @@
 //
 //
 
-#import <Foundation/Foundation.h>
+#import <PassKit/PKTransitPassProperties.h>
 
 @class PKPass;
 
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(10.1), watchos(3.1))
-@interface PKSuicaPassProperties : NSObject
+@interface PKSuicaPassProperties : PKTransitPassProperties
 
 /// Properties for a given pass, or nil if the pass doesn’t support the set of properties being requested
 + (nullable instancetype)passPropertiesForPass:(PKPass *)pass;
@@ -25,6 +25,9 @@
 /// Note: isInShinkansenStation is not a subset of isInStation.
 @property (nonatomic, assign, readonly, getter=isInShinkansenStation) BOOL inShinkansenStation;
 
+@property (nonatomic, assign, getter=isBalanceAllowedForCommute, readonly) BOOL balanceAllowedForCommute API_AVAILABLE(ios(11.3), watchos(4.3));
+@property (nonatomic, assign, getter=isLowBalanceGateNotificationEnabled, readonly) BOOL lowBalanceGateNotificationEnabled API_AVAILABLE(ios(11.3), watchos(4.3));
+
 @property (nonatomic, assign, readonly, getter=isGreenCarTicketUsed) BOOL greenCarTicketUsed;
 @property (nonatomic, assign, readonly, getter=isBlacklisted) BOOL blacklisted;
 
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKTransitPassProperties.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKTransitPassProperties.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKTransitPassProperties.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKTransitPassProperties.h	2018-01-18 00:58:45.000000000 -0500
@@ -0,0 +1,29 @@
+//
+//  PKTransitPassProperties.h
+//  PassKit
+//
+//  Copyright © 2017 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PKPass;
+
+API_AVAILABLE(ios(11.3), watchos(4.3))
+@interface PKTransitPassProperties : NSObject
+
++ (nullable instancetype)passPropertiesForPass:(PKPass *)pass;
+
+@property (nonatomic, copy, readonly) NSDecimalNumber *transitBalance;
+@property (nonatomic, copy, readonly) NSString *transitBalanceCurrencyCode;
+
+@property (nonatomic, assign, readonly, getter=isInStation) BOOL inStation;
+@property (nonatomic, assign, readonly, getter=isBlacklisted) BOOL blacklisted;
+
+@property (nonatomic, nullable, copy, readonly) NSDate *expirationDate; // nil if pass does not expire
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h	2017-09-01 18:41:00.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PassKit.h	2018-01-18 00:58:45.000000000 -0500
@@ -15,6 +15,9 @@
 #import <PassKit/PKLabeledValue.h>
 #endif
 #import <PassKit/PKContact.h>
+#if __has_include(<PassKit/PKTransitPassProperties.h>)
+#import <PassKit/PKTransitPassProperties.h>
+#endif
 #if __has_include(<PassKit/PKSuicaPassProperties.h>)
 #import <PassKit/PKSuicaPassProperties.h>
 #endif

```