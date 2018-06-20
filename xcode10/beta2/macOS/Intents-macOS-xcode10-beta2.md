#Intents.framework
https://github.com/xamarin/xamarin-macios/pull/4303

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIdentifierString.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIdentifierString.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIdentifierString.h	2018-05-23 22:44:37.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INIdentifierString.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,25 +0,0 @@
-//
-//  INIdentifierString.h
-//  Intents
-//
-//  Copyright (c) 2018 Apple. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-#import <Intents/INSpeakable.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_DEPRECATED_WITH_REPLACEMENT("INObject", macosx(10.14, 10.14), ios(12.0, 12.0), watchos(5.0, 5.0))
-@interface INIdentifierString : NSObject <INSpeakable, NSCopying, NSSecureCoding>
-
-- (instancetype)initWithString:(NSString *)string;
-- (instancetype)initWithIdentifier:(nullable NSString *)identifier string:(NSString *)string;
-
-@property (readonly, strong, nullable, NS_NONATOMIC_IOSONLY) NSString *identifier;
-@property (readonly, strong, NS_NONATOMIC_IOSONLY) NSString *string;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntentResponse.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntentResponse.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntentResponse.h	2018-05-23 22:44:38.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/INPlayMediaIntentResponse.h	2018-06-12 02:41:04.000000000 -0400
@@ -18,6 +18,7 @@
     INPlayMediaIntentResponseCodeFailureRequiringAppLaunch,
     INPlayMediaIntentResponseCodeFailureUnknownMediaType,
     INPlayMediaIntentResponseCodeFailureNoUnplayedContent,
+    INPlayMediaIntentResponseCodeFailureRestrictedContent,
 } API_AVAILABLE(ios(12.0), watchos(5.0)) API_UNAVAILABLE(macosx);
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2018-05-23 22:44:39.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Intents.framework/Headers/Intents.h	2018-06-12 02:41:06.000000000 -0400
@@ -43,7 +43,6 @@
 #import <Intents/INPersonHandle.h>
 #import <Intents/INCurrencyAmount.h>
 #import <Intents/INDateComponentsRange.h>
-#import <Intents/INIdentifierString.h>
 #import <Intents/INImage.h>
 #import <Intents/INObject.h>
 #import <Intents/INPerson.h>

```