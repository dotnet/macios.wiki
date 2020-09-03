# FileProvider.framework
https://github.com/xamarin/xamarin-macios/pull/9581

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-06-18 10:42:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-07-01 15:12:42.000000000 -0400
@@ -8,6 +8,8 @@
 #import <FileProvider/NSFileProviderDefines.h>
 #import <Foundation/Foundation.h>
 
+@class UTType;
+
 NS_ASSUME_NONNULL_BEGIN
 
 typedef NSString *NSFileProviderItemIdentifier NS_EXTENSIBLE_STRING_ENUM;
@@ -118,12 +120,25 @@
  */
 @property (nonatomic, readonly, copy) NSString *filename;
 
+@optional
+
 /**
- Uniform type identifier (UTI) for the item
+ ContentType (UTType) for the item.
+
+ An item should implement at least one of typeIdentifier and contentType. Note
+ that typeIdentifier is required on iOS 13 and earlier.
  */
-@property (nonatomic, readonly, copy) NSString *typeIdentifier;
+@property (nonatomic, readonly, copy) UTType *contentType API_AVAILABLE(ios(14.0), macos(10.16));
 
-@optional
+/**
+ Uniform type identifier (UTI) for the item.
+
+ An item should implement at least one of typeIdentifier and contentType. Note
+ that typeIdentifier is required on iOS 13 and earlier.
+ */
+@property (nonatomic, readonly, copy) NSString *typeIdentifier
+    API_DEPRECATED_WITH_REPLACEMENT("contentType", ios(11.0, API_TO_BE_DEPRECATED))
+    API_UNAVAILABLE(macos);
 
 /**
  The capabilities of the item.  This controls the list of actions that the UI

```