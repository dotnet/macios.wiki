#Intents.framework
https://github.com/xamarin/xamarin-macios/pull/13497

``` diff
diff -ruN /Applications/Xcode_13.2.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaUserContext.h /Applications/Xcode_13.2.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaUserContext.h
--- /Applications/Xcode_13.2.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaUserContext.h	2021-11-11 13:11:35.000000000 -0500
+++ /Applications/Xcode_13.2.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaUserContext.h	2021-11-19 09:39:55.000000000 -0500
@@ -15,9 +15,7 @@
     /// The user is not a subscriber, but subscriptions are offered
     INMediaUserContextSubscriptionStatusNotSubscribed,
     /// The user is registered with a subscription (free, trial, or paid)
-    INMediaUserContextSubscriptionStatusSubscribed,
-    /// The user is registered with a Music Voice subscription
-    INMediaUserContextSubscriptionStatusVoice API_AVAILABLE(ios(15.2), watchos(8.3), tvos(15.2)) API_UNAVAILABLE(macos)
+    INMediaUserContextSubscriptionStatusSubscribed
 } API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos) NS_SWIFT_NAME(INMediaUserContext.SubscriptionStatus);
 
 API_AVAILABLE(ios(13.0), watchos(6.0), tvos(14.0)) API_UNAVAILABLE(macos)

```