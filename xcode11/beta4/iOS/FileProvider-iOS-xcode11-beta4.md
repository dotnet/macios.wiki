#FileProvider.framework

``` diff
diff -ruN /tmp/17156-27388/FileProvider.framework/Headers/NSFileProviderExtension.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h
--- /tmp/17156-27388/FileProvider.framework/Headers/NSFileProviderExtension.h	2019-07-17 15:20:46.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h	2019-07-12 11:17:49.000000000 -0400
@@ -146,6 +146,10 @@
  associated content. In that case, you should return a nil item if you are not
  able to match the imported item with existing items from the provider.
 
+ The provider can indicates it has merged the new item into an existing one by
+ returning an item with the identifier of the existing one. Only merging directories
+ is supported.
+
  Note that the itemIdentifier on the returned item should be assigned without a
  network call.  It doesn't have to be the final identifier.  If the identifier
  changes after talking to the server then the file provider should send a delete

```