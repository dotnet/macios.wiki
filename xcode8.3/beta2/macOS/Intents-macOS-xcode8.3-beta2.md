#Intents.framework
## Alex

``` diff
diff -ruN /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h
--- /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h	2017-01-16 02:15:49.000000000 -0500
+++ /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/INImage.h	2017-01-30 05:43:38.000000000 -0500
@@ -16,7 +16,7 @@
 
 + (instancetype)imageNamed:(NSString *)name;
 + (instancetype)imageWithImageData:(NSData *)imageData;
-+ (instancetype)imageWithURL:(NSURL *)URL;
++ (nullable instancetype)imageWithURL:(NSURL *)URL;
 
 @end
 
diff -ruN /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult.h /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult.h
--- /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult.h	2017-01-16 02:15:49.000000000 -0500
+++ /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/INIntentResolutionResult.h	2017-01-30 05:43:38.000000000 -0500
@@ -17,15 +17,12 @@
 // This result is to tell Siri that the user must provide a non-nil value for this parameter in order to continue
 + (instancetype)needsValue NS_SWIFT_NAME(needsValue());
 
-// This result is to tell Siri to continue whether or the user has provided a value for this parameter
+// This result is to tell Siri to continue regardless of whether the user has provided a value for this parameter or not
 + (instancetype)notRequired NS_SWIFT_NAME(notRequired());
 
 // This result is for informing Siri that this value is unsupported
 + (instancetype)unsupported NS_SWIFT_NAME(unsupported());
 
-// This result is for informing Siri that it should take over the resolution for this parameter
-+ (instancetype)callerToResolve NS_SWIFT_NAME(callerToResolve());
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandle.h /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandle.h
--- /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandle.h	2017-01-16 02:15:50.000000000 -0500
+++ /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/INPersonHandle.h	2017-01-30 05:43:38.000000000 -0500
@@ -25,7 +25,7 @@
 @property (readonly, nullable, NS_NONATOMIC_IOSONLY) INPersonHandleLabel label API_AVAILABLE(ios(10.2), macosx(10.12.2));
 
 - (instancetype)init NS_UNAVAILABLE;
-- (instancetype)initWithValue:(NSString *)value type:(INPersonHandleType)type label:(nullable INPersonHandleLabel)label NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithValue:(NSString *)value type:(INPersonHandleType)type label:(nullable INPersonHandleLabel)label NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(10.2), macosx(10.12.2));
 - (instancetype)initWithValue:(NSString *)value type:(INPersonHandleType)type;
 
 @end
diff -ruN /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson_Deprecated.h /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson_Deprecated.h
--- /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson_Deprecated.h	2017-01-16 02:15:50.000000000 -0500
+++ /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/INPerson_Deprecated.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,38 +0,0 @@
-//
-//  INPerson_Deprecated.h
-//  Intents
-//
-//  Copyright © 2016 Apple. All rights reserved.
-//
-
-#import <Intents/INPerson.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@interface INPerson (Deprecated)
-
-// The identity of the person in the application (e.g. email address, phone number, user handle, etc.)
-@property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSString *handle  API_DEPRECATED("Use personHandle instead", ios(10.0, 10.0), macosx(10.12, 10.12));
-
-//  This is the preferred convenience initializer if the app knows the name components of the person (e.g. given name, family name, etc).
-- (instancetype)initWithHandle:(NSString *)handle
-                nameComponents:(NSPersonNameComponents *)nameComponents
-             contactIdentifier:(nullable NSString *)contactIdentifier API_DEPRECATED("Use the designated initializer instead", ios(10.0, 10.0), macosx(10.12, 10.12));
-
-// Use this convenience initializer if the person's name is unknown
-- (instancetype)initWithHandle:(NSString *)handle
-                   displayName:(nullable NSString *)displayName
-             contactIdentifier:(nullable NSString *)contactIdentifier API_DEPRECATED("Use the designated initializer instead", ios(10.0, 10.0), macosx(10.12, 10.12));
-
-- (instancetype)initWithHandle:(NSString *)handle
-                nameComponents:(nullable NSPersonNameComponents *)nameComponents
-                   displayName:(nullable NSString *)displayName
-                         image:(nullable INImage *)image
-             contactIdentifier:(nullable NSString *)contactIdentifier API_DEPRECATED("Use the designated initializer instead", ios(10.0, 10.0), macosx(10.12, 10.12));
-
-
-
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h
--- /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2017-01-16 02:15:49.000000000 -0500
+++ /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2017-01-30 05:43:38.000000000 -0500
@@ -66,6 +66,3 @@
 // Utilities
 #import <Intents/CLPlacemark+IntentsAdditions.h>
 #import <Intents/NSUserActivity+IntentsAdditions.h>
-
-// Deprecated
-#import <Intents/INPerson_Deprecated.h>

```