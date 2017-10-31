#Intents.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForNotebookItemsIntent.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForNotebookItemsIntent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForNotebookItemsIntent.h	2017-08-05 01:04:35.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForNotebookItemsIntent.h	2017-10-26 00:39:07.000000000 -0400
@@ -38,7 +38,8 @@
                      location:(nullable CLPlacemark *)location
            locationSearchType:(INLocationSearchType)locationSearchType
                      dateTime:(nullable INDateComponentsRange *)dateTime
-               dateSearchType:(INDateSearchType)dateSearchType NS_DESIGNATED_INITIALIZER;
+               dateSearchType:(INDateSearchType)dateSearchType
+       notebookItemIdentifier:(nullable NSString *)notebookItemIdentifier NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(11.2), watchos(4.2));
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) INSpeakableString *title;
 
@@ -56,6 +57,8 @@
 
 @property (readonly, assign, NS_NONATOMIC_IOSONLY) INDateSearchType dateSearchType;
 
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *notebookItemIdentifier API_AVAILABLE(ios(11.2), watchos(4.2));
+
 @end
 
 @class INSearchForNotebookItemsIntentResponse;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForNotebookItemsIntent_Deprecated.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForNotebookItemsIntent_Deprecated.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForNotebookItemsIntent_Deprecated.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSearchForNotebookItemsIntent_Deprecated.h	2017-10-26 00:09:27.000000000 -0400
@@ -0,0 +1,26 @@
+//
+//  INSearchForNotebookItemsIntent_Deprecated.h
+//  Intents
+//
+//  Created by Kyle Zhao on 9/18/17.
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <Intents/INSearchForNotebookItemsIntent.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface INSearchForNotebookItemsIntent (Deprecated)
+
+- (instancetype)initWithTitle:(nullable INSpeakableString *)title
+                      content:(nullable NSString *)content
+                     itemType:(INNotebookItemType)itemType
+                       status:(INTaskStatus)status
+                     location:(nullable CLPlacemark *)location
+           locationSearchType:(INLocationSearchType)locationSearchType
+                     dateTime:(nullable INDateComponentsRange *)dateTime
+               dateSearchType:(INDateSearchType)dateSearchType API_DEPRECATED("Use the designated initializer instead", ios(11.0, 11.2), watchos(4.0, 4.2));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakable.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakable.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakable.h	2017-08-05 00:56:30.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INSpeakable.h	2017-10-26 00:09:27.000000000 -0400
@@ -9,14 +9,14 @@
 
 @protocol INSpeakable <NSObject>
 
-@property (readonly, nonnull, NS_NONATOMIC_IOSONLY) NSString *spokenPhrase;
-@property (readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *pronunciationHint;
-@property (readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *vocabularyIdentifier;
+@property (readonly, strong, nonnull, NS_NONATOMIC_IOSONLY) NSString *spokenPhrase;
+@property (readonly, strong, nullable, NS_NONATOMIC_IOSONLY) NSString *pronunciationHint;
+@property (readonly, strong, nullable, NS_NONATOMIC_IOSONLY) NSString *vocabularyIdentifier;
 
-@property (readonly, nullable, NS_NONATOMIC_IOSONLY) NSArray<id<INSpeakable>> *alternativeSpeakableMatches;
+@property (readonly, strong, nullable, NS_NONATOMIC_IOSONLY) NSArray<id<INSpeakable>> *alternativeSpeakableMatches;
 
 @optional
 
-@property (readonly, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier API_DEPRECATED("Please use vocabularyIdentifier", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
+@property (readonly, strong, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier API_DEPRECATED("Please use vocabularyIdentifier", ios(10.0, 11.0), watchos(3.2, 4.0), macosx(10.12, 10.13));
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2017-08-04 23:31:56.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2017-10-26 00:10:03.000000000 -0400
@@ -198,3 +198,4 @@
 #import <Intents/INSearchForMessagesIntent_Deprecated.h>
 #import <Intents/INSendMessageIntent_Deprecated.h>
 #import <Intents/INSetProfileInCarIntent_Deprecated.h>
+#import <Intents/INSearchForNotebookItemsIntent_Deprecated.h>

```