#CoreData.framework

``` diff
diff -ruN /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainerEvent.h /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainerEvent.h
--- /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainerEvent.h	2026-07-11 00:48:23
+++ /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentCloudKitContainerEvent.h	2026-08-04 01:26:28
@@ -26,6 +26,7 @@
 
 API_AVAILABLE(macosx(11.0),ios(14.0),tvos(14.0),watchos(7.0))
 NS_SWIFT_NAME(NSPersistentCloudKitContainer.Event)
+NS_SWIFT_SENDABLE
 @interface NSPersistentCloudKitContainerEvent : NSObject<NSCopying>
 @property(nonatomic, strong, readonly) NSUUID *identifier;
 @property(nonatomic, strong, readonly) NSString *storeIdentifier;

```