#VideoSubscriberAccount.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSAccountMetadataRequest.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSAccountMetadataRequest.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSAccountMetadataRequest.h	2017-05-28 01:06:06.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSAccountMetadataRequest.h	2017-06-14 00:53:32.000000000 -0400
@@ -26,6 +26,11 @@
 /// If non-empty, limits which account providers can respond to the request.
 @property (nonatomic, copy) NSArray<NSString *> *supportedAccountProviderIdentifiers;
 
+/// If non-empty, specifies providers which may be given more prominent placement
+/// when choosing an account provider during authentication.
+@property (nonatomic, copy) NSArray<NSString *> *featuredAccountProviderIdentifiers
+API_AVAILABLE(ios(11.0), tvos(11.0));
+
 /// A value that the account provider may use to verify the identity of the requesting app.
 @property (nonatomic, copy, nullable) NSString *verificationToken;
 

```