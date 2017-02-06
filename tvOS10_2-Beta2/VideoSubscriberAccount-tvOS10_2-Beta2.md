#VideoSubscriberAccount.framework

``` diff
diff -ruN /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccount.h /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccount.h
--- /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccount.h	2017-01-17 02:07:35.000000000 -0500
+++ /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccount.h	2017-02-01 01:17:45.000000000 -0500
@@ -6,11 +6,9 @@
 //
 
 #import <VideoSubscriberAccount/VideoSubscriberAccountDefines.h>
-#if TARGET_OS_IPHONE
 #import <VideoSubscriberAccount/VideoSubscriberAccountErrors.h>
 #import <VideoSubscriberAccount/VSAccountManager.h>
 #import <VideoSubscriberAccount/VSAccountManagerResult.h>
 #import <VideoSubscriberAccount/VSAccountMetadata.h>
 #import <VideoSubscriberAccount/VSAccountMetadataRequest.h>
 #import <VideoSubscriberAccount/VSAccountProviderResponse.h>
-#endif // TARGET_OS_IPHONE

```