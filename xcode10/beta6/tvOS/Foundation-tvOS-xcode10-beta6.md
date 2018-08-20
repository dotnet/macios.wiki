#Foundation.framework
https://github.com/xamarin/xamarin-macios/pull/4625

``` diff
diff -ruN /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.apinotes /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.apinotes
--- /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.apinotes	2018-07-25 01:57:25.000000000 -0400
+++ /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.apinotes	2018-08-06 00:04:58.000000000 -0400
@@ -1814,6 +1814,12 @@
   Enumerators:
   - Name: NSURLNetworkServiceTypeCallSignaling
     SwiftName: networkServiceTypeCallSignaling
+  Classes:
+  - Name: NSExtensionItem
+    Properties:
+    - Name: 'attachments'
+      PropertyKind: Instance
+      Type: 'NSArray * _Nullable'
 - Version: 3
   Classes:
   - Name: NSDimension
diff -ruN /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSExtensionItem.h /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSExtensionItem.h
--- /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSExtensionItem.h	2018-07-27 10:06:42.000000000 -0400
+++ /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSExtensionItem.h	2018-08-10 17:39:49.000000000 -0400
@@ -18,8 +18,8 @@
 // (optional) content text
 @property(nullable, copy, NS_NONATOMIC_IOSONLY) NSAttributedString *attributedContentText;
 
-// (optional) Contains images, videos, URLs, etc. This is not meant to be an array of alternate data formats/types, but instead a collection to include in a social media post for example. These items are always typed NSItemProvider.
-@property(nullable, copy, NS_NONATOMIC_IOSONLY) NSArray *attachments;
+// (optional) Contains images, videos, URLs, etc. This is not meant to be an array of alternate data formats/types, but instead a collection to include in a social media post for example.
+@property(nullable, copy, NS_NONATOMIC_IOSONLY) NSArray<NSItemProvider *> *attachments;
 
 // (optional) dictionary of key-value data. The key/value pairs accepted by the service are expected to be specified in the extension's Info.plist. The values of NSExtensionItem's properties will be reflected into the dictionary.
 @property(nullable, copy, NS_NONATOMIC_IOSONLY) NSDictionary *userInfo;
diff -ruN /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSItemProvider.h /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSItemProvider.h
--- /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSItemProvider.h	2018-07-27 12:34:51.000000000 -0400
+++ /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSItemProvider.h	2018-08-10 17:40:20.000000000 -0400
@@ -129,7 +129,7 @@
 #pragma mark Metadata
 
 
-@property (atomic, copy, nullable) NSString *suggestedName API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
+@property (atomic, copy, nullable) NSString *suggestedName API_AVAILABLE(macos(10.14), ios(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 
 #pragma mark - NSItemProviderReading and Writing interface

```