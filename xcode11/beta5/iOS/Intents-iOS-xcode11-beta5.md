#Intents.framework

``` diff
diff -ruN /tmp/13627-3954/Intents.framework/Headers/INMediaSearch.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaSearch.h
--- /tmp/13627-3954/Intents.framework/Headers/INMediaSearch.h	2019-07-29 14:46:22.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaSearch.h	2019-07-25 17:45:47.000000000 -0400
@@ -28,7 +28,6 @@
                         albumName:(nullable NSString *)albumName
                        genreNames:(nullable NSArray<NSString *> *)genreNames
                         moodNames:(nullable NSArray<NSString *> *)moodNames
-                    activityNames:(nullable NSArray<NSString *> *)activityNames
                       releaseDate:(nullable INDateComponentsRange *)releaseDate
                         reference:(INMediaReference)reference
                   mediaIdentifier:(nullable NSString *)mediaIdentifier NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
@@ -47,8 +46,6 @@
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *moodNames;
 
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *activityNames;
-
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INDateComponentsRange *releaseDate;
 
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INMediaReference reference;
diff -ruN /tmp/13627-3954/Intents.framework/Headers/INMediaSearch_Deprecated.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaSearch_Deprecated.h
--- /tmp/13627-3954/Intents.framework/Headers/INMediaSearch_Deprecated.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMediaSearch_Deprecated.h	2019-07-25 17:45:44.000000000 -0400
@@ -0,0 +1,30 @@
+//
+//  INMediaSearch_Deprecated.h
+//  Intents
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Intents/INMediaSearch.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface INMediaSearch (Deprecated)
+
+- (instancetype)initWithMediaType:(INMediaItemType)mediaType
+                        sortOrder:(INMediaSortOrder)sortOrder
+                        mediaName:(nullable NSString *)mediaName
+                       artistName:(nullable NSString *)artistName
+                        albumName:(nullable NSString *)albumName
+                       genreNames:(nullable NSArray<NSString *> *)genreNames
+                        moodNames:(nullable NSArray<NSString *> *)moodNames
+                    activityNames:(nullable NSArray<NSString *> *)activityNames
+                      releaseDate:(nullable INDateComponentsRange *)releaseDate
+                        reference:(INMediaReference)reference
+                  mediaIdentifier:(nullable NSString *)mediaIdentifier NS_REFINED_FOR_SWIFT API_DEPRECATED("Use the designated initializer instead", ios(13.0, 13.0), watchos(6.0, 6.0));
+
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSArray<NSString *> *activityNames API_DEPRECATED("Use `moodNames` property instead.", ios(13.0, 13.0), watchos(6.0, 6.0));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/13627-3954/Intents.framework/Headers/Intents.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h
--- /tmp/13627-3954/Intents.framework/Headers/Intents.h	2019-07-29 14:46:24.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2019-07-25 17:38:02.000000000 -0400
@@ -156,4 +156,4 @@
 #import <Intents/INPlayMediaIntent_Deprecated.h>
 #import <Intents/INSetTaskAttributeIntent_Deprecated.h>
 #import <Intents/INAddTasksIntent_Deprecated.h>
-
+#import <Intents/INMediaSearch_Deprecated.h>

```