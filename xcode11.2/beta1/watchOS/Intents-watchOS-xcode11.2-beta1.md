#Intents.framework

## pramit

``` diff
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INFile.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INFile.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INFile.h	2019-09-11 21:45:13.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INFile.h	2019-09-26 05:49:49.000000000 -0400
@@ -9,6 +9,10 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+/**
+ An object that describes a piece of data and its associated name and uniform type identifier.
+ This data can either be stored in a file on disk, or in memory.
+ */
 API_AVAILABLE(ios(13.0), watchos(6.0))
 API_UNAVAILABLE(macosx)
 @interface INFile : NSObject
@@ -16,9 +20,30 @@
 + (INFile *)fileWithData:(NSData *)data filename:(NSString *)filename typeIdentifier:(nullable NSString *)typeIdentifier;
 + (INFile *)fileWithFileURL:(NSURL *)fileURL filename:(nullable NSString *)filename typeIdentifier:(nullable NSString *)typeIdentifier;
 
+/**
+ The contents of the file.
+ If the file was created with a URL, accessing this property will memory map the file contents.
+ */
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSData *data;
+
+/**
+ The human-readable name of the file, which will be displayed to the user.
+ */
 @property (copy, NS_NONATOMIC_IOSONLY) NSString *filename;
+
+/**
+ The uniform type identifier of the file. (i.e. "public.json", "public.png", or any custom type)
+ More information about uniform type identifiers can be found in <CoreServices/UTCoreTypes.h>
+ */
 @property (nullable, readonly, copy, NS_NONATOMIC_IOSONLY) NSString *typeIdentifier;
+
+/**
+ URL to the file on disk, if any.
+ If the file isn't stored on disk, access the contents using the `data` property.
+ 
+ If the file was created elsewhere on the system, make sure to surround access to file contents
+ with `-[NSURL startAccessingSecurityScopedResource]` and `-[NSURL stopAccessingSecurityScopedResource]`.
+ */
 @property (nullable, readonly, strong, NS_NONATOMIC_IOSONLY) NSURL *fileURL;
 
 @end
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h	2019-09-11 21:45:11.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INMessage.h	2019-09-26 05:48:01.000000000 -0400
@@ -54,6 +54,16 @@
                             sender:(nullable INPerson *)sender
                         recipients:(nullable NSArray<INPerson *> *)recipients
                          groupName:(nullable INSpeakableString *)groupName
+                       messageType:(INMessageType)messageType
+                       serviceName:(nullable NSString *)serviceName NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(13.2), watchos(6.1)) API_UNAVAILABLE(macosx);
+
+- (instancetype)initWithIdentifier:(NSString *)identifier
+            conversationIdentifier:(nullable NSString *)conversationIdentifier
+                           content:(nullable NSString *)content
+                          dateSent:(nullable NSDate *)dateSent
+                            sender:(nullable INPerson *)sender
+                        recipients:(nullable NSArray<INPerson *> *)recipients
+                         groupName:(nullable INSpeakableString *)groupName
                        messageType:(INMessageType)messageType NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
 
 - (instancetype)initWithIdentifier:(NSString *)identifier
@@ -86,6 +96,8 @@
 
 @property (readonly, NS_NONATOMIC_IOSONLY) INMessageType messageType API_AVAILABLE(ios(11.0), watchos(4.0)) API_UNAVAILABLE(macosx);
 
+@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *serviceName API_AVAILABLE(ios(13.2), watchos(6.1)) API_UNAVAILABLE(macosx);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntentResponse.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntentResponse.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntentResponse.h	2019-09-11 21:45:11.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INStartCallIntentResponse.h	2019-09-26 05:49:47.000000000 -0400
@@ -20,6 +20,7 @@
     INStartCallIntentResponseCodeFailureUnableToHandOff,
     INStartCallIntentResponseCodeFailureAppConfigurationRequired,
     INStartCallIntentResponseCodeFailureCallInProgress,
+    INStartCallIntentResponseCodeFailureCallRinging API_UNAVAILABLE(ios, watchos, macosx),
 } API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INUserContext.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INUserContext.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INUserContext.h	2019-09-11 21:45:10.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Intents.framework/Headers/INUserContext.h	2019-09-26 05:49:45.000000000 -0400
@@ -10,7 +10,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(tvos, macosx)
-@interface INUserContext : NSObject
+@interface INUserContext : NSObject<NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
 

```
