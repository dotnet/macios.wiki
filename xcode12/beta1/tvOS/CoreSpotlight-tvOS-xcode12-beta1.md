# CoreSpotlight.framework
https://github.com/xamarin/xamarin-macios/pull/9044

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet.h	2020-03-06 13:48:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet.h	2020-06-18 10:47:05.000000000 -0400
@@ -2,12 +2,13 @@
 //  CSSearchableItemAttributeSet.h
 //  CoreSpotlight
 //
-//  Copyright © 2015 Apple. All rights reserved.
+//  Copyright © 2020 Apple. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
 #import <CoreSpotlight/CSBase.h>
 #import <CoreSpotlight/CSPerson.h>
+#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -18,7 +19,8 @@
 @interface CSSearchableItemAttributeSet : NSObject <NSCopying,NSSecureCoding>
 
 //Creates an attribute set for the given content type.
-- (instancetype)initWithItemContentType:(nonnull NSString *)itemContentType;
+- (instancetype)initWithItemContentType:(nonnull NSString *)itemContentType API_DEPRECATED("Use initWithContentType instead", macos(10.13, API_TO_BE_DEPRECATED), ios(9.0, API_TO_BE_DEPRECATED));
+- (instancetype)initWithContentType:(nonnull UTType *)contentType NS_AVAILABLE(10_16, 14_0);
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_General.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_General.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_General.h	2020-02-29 03:27:17.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_General.h	2020-06-18 10:43:10.000000000 -0400
@@ -100,7 +100,7 @@
 @end
 
 @interface CSSearchableItemAttributeSet (CSItemProvider)
-// The string value of type identifer can only be used by one providerTypeIdentifier array.
+// The string value of type identifier can only be used by one providerTypeIdentifier array.
 
 // An array of types identifiers that owner can provided a NSData representation.
 @property(nullable, copy) NSArray<NSString *> *providerDataTypeIdentifiers CS_AVAILABLE(10_13, 11_0) CS_TVOS_UNAVAILABLE;

```