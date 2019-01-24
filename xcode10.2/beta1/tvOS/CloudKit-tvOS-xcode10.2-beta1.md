#CloudKit.framework

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKAsset.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKAsset.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKAsset.h	2018-10-16 01:39:06.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKAsset.h	2019-01-22 13:13:25.000000000 -0500
@@ -18,7 +18,7 @@
 - (instancetype)initWithFileURL:(NSURL *)fileURL;
 
 /*! Local file URL where fetched records are cached and saved records originate from. */
-@property (nonatomic, readonly, copy) NSURL *fileURL;
+@property (nonatomic, readonly, copy, nullable) NSURL *fileURL;
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKNotification.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKNotification.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKNotification.h	2018-10-19 17:07:26.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CKNotification.h	2019-01-22 12:26:59.000000000 -0500
@@ -37,7 +37,7 @@
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
 
-+ (instancetype)notificationFromRemoteNotificationDictionary:(NSDictionary *)notificationDictionary;
++ (nullable instancetype)notificationFromRemoteNotificationDictionary:(NSDictionary *)notificationDictionary;
 
 /*! When you instantiate a CKNotification from a remote notification dictionary, you will get back a concrete
  subclass defined below.  Use notificationType to avoid -isKindOfClass: checks */
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CloudKit.apinotes /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CloudKit.apinotes
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CloudKit.apinotes	2018-10-08 13:35:54.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CloudKit.framework/Headers/CloudKit.apinotes	2019-01-14 23:36:49.000000000 -0500
@@ -365,6 +365,18 @@
   Availability: nonswift
 
 SwiftVersions:
+- Version: 4.2
+  Classes:
+  - Name: CKNotification
+    Methods:
+    - Selector: "notificationFromRemoteNotificationDictionary:"
+      MethodKind: Class
+      ResultType: "CKNotification * _Nonnull"
+  - Name: CKAsset
+    Properties:
+    - Name: fileURL
+      Nullability: N
+
 - Version: 4
   Classes:
   - Name: CKDatabase

```