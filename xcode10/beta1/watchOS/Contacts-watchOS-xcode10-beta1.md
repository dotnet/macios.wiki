#Contacts.framework
https://github.com/xamarin/xamarin-macios/pull/4291

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNError.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNError.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNError.h	2018-03-14 01:32:21.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNError.h	2018-05-31 01:39:35.000000000 -0700
@@ -36,6 +36,7 @@
     CNErrorCodeClientIdentifierDoesNotExist = 601,
     
     CNErrorCodeVCardMalformed NS_ENUM_AVAILABLE(10_13, 11_0) = 700,
+    CNErrorCodeVCardSummarizationError NS_ENUM_AVAILABLE(10_14, 12_0) = 701,
     
 }  NS_ENUM_AVAILABLE(10_11, 9_0);
 

```