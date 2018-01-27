#VideoSubscriberAccount.framework
## Alex PR3348

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSSubscription.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSSubscription.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSSubscription.h	2017-08-10 01:38:50.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSSubscription.h	2018-01-13 03:21:36.000000000 -0500
@@ -66,6 +66,16 @@
 /// Only provide values that are used in your availability feed's tier restrictions.
 @property (nonatomic, copy, null_resettable) NSArray<NSString *> *tierIdentifiers;
 
+/// Identifies the billing group associated with the subscription.  May be used,
+/// for example, to restrict content availability based on the proximity of the
+/// billing address to a specific venue.
+@property (nonatomic, copy, nullable) NSString *billingIdentifier
+#if TARGET_OS_IPHONE
+API_AVAILABLE(ios(11.3), tvos(11.3));
+#else
+;
+#endif // TARGET_OS_IPHONE
+
 @end
 
 NS_ASSUME_NONNULL_END

```