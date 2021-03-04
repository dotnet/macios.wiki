#PassKit.framework
https://github.com/xamarin/xamarin-macios/pull/10779

``` diff
diff -ruN /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSuicaPassProperties.h /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSuicaPassProperties.h
--- /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSuicaPassProperties.h	2021-02-15 02:45:25.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKSuicaPassProperties.h	2021-02-25 10:00:28.000000000 -0500
@@ -29,7 +29,8 @@
 @property (nonatomic, assign, getter=isLowBalanceGateNotificationEnabled, readonly) BOOL lowBalanceGateNotificationEnabled API_AVAILABLE(ios(11.3), watchos(4.3));
 
 @property (nonatomic, assign, readonly, getter=isGreenCarTicketUsed) BOOL greenCarTicketUsed;
-@property (nonatomic, assign, readonly, getter=isBlacklisted) BOOL blacklisted;
+
+@property (nonatomic, assign, readonly, getter=isBlacklisted) BOOL blacklisted API_DEPRECATED_WITH_REPLACEMENT("isBlocked", ios(10.1, 14.5), watchos(3.1, 7.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKTransitPassProperties.h /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKTransitPassProperties.h
--- /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKTransitPassProperties.h	2021-02-15 02:45:26.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKTransitPassProperties.h	2021-02-25 10:00:29.000000000 -0500
@@ -19,8 +19,11 @@
 @property (nonatomic, copy, readonly) NSDecimalNumber *transitBalance;
 @property (nonatomic, copy, readonly) NSString *transitBalanceCurrencyCode;
 
+@property (nonatomic, assign, readonly, getter=isBlacklisted) BOOL blacklisted API_DEPRECATED_WITH_REPLACEMENT("isBlocked", ios(11.3, 14.5), watchos(4.3, 6.4));
+
+@property (nonatomic, assign, readonly, getter=isBlocked) BOOL blocked API_AVAILABLE(ios(14.5), watchos(6.4));
+
 @property (nonatomic, assign, readonly, getter=isInStation) BOOL inStation;
-@property (nonatomic, assign, readonly, getter=isBlacklisted) BOOL blacklisted;
 
 @property (nonatomic, nullable, copy, readonly) NSDate *expirationDate; // nil if pass does not expire
 

```