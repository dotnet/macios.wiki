#FinderSync.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h	2016-10-09 18:24:23.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/FinderSync.framework/Headers/FinderSync.h	2017-05-20 00:48:45.000000000 -0400
@@ -1,14 +1,14 @@
 /*
     FinderSync.h
 
-    Copyright (c) 2014-2016, Apple Inc.
+    Copyright (c) 2014-2017, Apple Inc.
     All rights reserved.
 */
 
 #import <Foundation/Foundation.h>
 #import <AppKit/NSMenu.h>
 
-#if __OBJC2__
+#if defined(__OBJC2__) && __OBJC2__
 
 NS_ASSUME_NONNULL_BEGIN
 @interface FIFinderSyncController : NSExtensionContext
@@ -31,6 +31,16 @@
  */
 - (nullable NSURL *)targetedURL;
 - (nullable NSArray<NSURL *> *)selectedItemURLs;
+
+
+/* Collaboration, starting in macOS 10.13.
+*/
+- (nullable NSDate *)lastUsedDateForItemWithURL:(NSURL *)itemURL;
+- (void)setLastUsedDate:(NSDate *)lastUsedDate forItemWithURL:(NSURL *)itemURL completion:(void(^)(NSError *error))completion;
+
+- (nullable NSData *)tagDataForItemWithURL:(NSURL *)itemURL;
+- (void)setTagData:(nullable NSData *)tagData forItemWithURL:(NSURL *)itemURL completion:(void(^)(NSError *error))completion;
+
 @end
 
 
@@ -60,11 +70,22 @@
  */
 - (void)requestBadgeIdentifierForURL:(NSURL *)url;
 
-/* To provide a toolbar item, the extension must implement toolbarItemName and toolbarItemImage. When the user clicks the item, -menuForMenuKind: will be called with FIExtensionToolbarMenu.
+/* To provide a toolbar item, the extension must implement toolbarItemName and toolbarItemImage. When the user clicks the item, -menuForMenuKind: will be called with FIMenuKindToolbarItemMenu.
  */
 @property (copy, readonly) NSString *toolbarItemName;
 @property (copy, readonly) NSImage *toolbarItemImage;
 @property (copy, readonly) NSString *toolbarItemToolTip;
+
+
+/* Collaboration, starting in macOS 10.13.
+*/
+- (NSArray <NSFileProviderMessageInterfaceName> *)supportedMessageInterfaceNamesForItemWithURL:(NSURL *)itemURL;
+
+- (Protocol *)protocolForMessageInterface:(NSFileProviderMessageInterface *)messageInterface;
+
+- (id)exportedObjectForMessageInterface:(NSFileProviderMessageInterface *)messageInterface itemURL:(NSURL *)itemURL error:(NSError **)error;
+
+- (void)valuesForAttributes:(NSArray<NSURLResourceKey> *)attributes forItemWithURL:(NSURL *)itemURL completion:(void(^)(NSDictionary<NSURLResourceKey, id> *, NSError * _Nullable))completion;
 @end
 
 /* The extension's NSExtensionPrincipalClass must be a subclass of FIFinderSync.

```