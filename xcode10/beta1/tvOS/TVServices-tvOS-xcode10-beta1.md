#TVServices.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentIdentifier.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentIdentifier.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentIdentifier.h	2018-04-25 17:25:21.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentIdentifier.h	2018-05-30 21:11:06.000000000 -0700
@@ -51,10 +51,9 @@
  */
 @property (nonatomic, readonly, copy, nullable) TVContentIdentifier *container;
 
-
-- (nullable instancetype)init NS_UNAVAILABLE;
-- (nullable instancetype)initWithIdentifier:(NSString *)identifier container:(TVContentIdentifier *__nullable)container NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithIdentifier:(NSString *)identifier container:(nullable TVContentIdentifier *)container NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)init NS_UNAVAILABLE;
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h	2018-04-25 17:41:20.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h	2018-05-30 21:11:06.000000000 -0700
@@ -227,10 +227,9 @@
  */
 @property (nonatomic, copy, nullable) NSArray <TVContentItem *> *topShelfItems;
 
-
-- (nullable instancetype)init NS_UNAVAILABLE;
-- (nullable instancetype)initWithContentIdentifier:(TVContentIdentifier *)ident NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithContentIdentifier:(TVContentIdentifier *)ident NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)init NS_UNAVAILABLE;
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVServices.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVServices.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVServices.apinotes	2018-04-25 17:25:21.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVServices.apinotes	2018-05-16 17:19:15.000000000 -0700
@@ -3,3 +3,16 @@
 Functions:
 - Name: TVTopShelfImageSizeForShape
   SwiftName: 'TVTopShelfImageSize(shape:style:)'
+SwiftVersions:
+  - Version: 4
+    Classes:
+    - Name: TVContentIdentifier
+      Methods:
+        - Selector: "initWithIdentifier:container:"
+          MethodKind: Instance
+          ResultType: TVContentIdentifier * _Nullable
+    - Name: TVContentItem
+      Methods:
+        - Selector: "initWithContentIdentifier:"
+          MethodKind: Instance
+          ResultType: TVContentItem * _Nullable

```