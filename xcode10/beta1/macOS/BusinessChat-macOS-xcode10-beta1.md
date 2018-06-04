#BusinessChat.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatAction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatAction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatAction.h	2018-02-24 23:52:50.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatAction.h	2018-05-15 13:32:13.000000000 -0700
@@ -7,6 +7,7 @@
 
 #import <Foundation/Foundation.h>
 
+// clang-format off
 NS_ASSUME_NONNULL_BEGIN
 
 /**
@@ -26,11 +27,12 @@
 
 /**
  Open the chat transcript configured for a given business.
- 
+
  @param businessIdentifier The business identifier for the given business.
  @param intentParameters Parameters to be sent with the initial message.
  */
-+ (void)openTranscript:(NSString *)businessIdentifier intentParameters:(NSDictionary<BCParameterName, NSString *> *)intentParameters NS_SWIFT_NAME(openTranscript(businessIdentifier:intentParameters:)) API_AVAILABLE(macos(10.13.4), ios(11.3));
++ (void)openTranscript:(NSString *)businessIdentifier
+      intentParameters:(NSDictionary<BCParameterName, NSString *> *)intentParameters NS_SWIFT_NAME(openTranscript(businessIdentifier:intentParameters:))API_AVAILABLE(macos(10.13.4), ios(11.3));
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatButton.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatButton.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatButton.h	2018-02-24 23:52:50.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatButton.h	2018-05-15 13:32:13.000000000 -0700
@@ -36,7 +36,7 @@
 
  @return BCChatButton instance.
  */
--(instancetype)initWithStyle:(BCChatButtonStyle)style API_AVAILABLE(macos(10.13.4), ios(11.3)) NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithStyle:(BCChatButtonStyle)style API_AVAILABLE(macos(10.13.4), ios(11.3))NS_DESIGNATED_INITIALIZER;
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BusinessChat.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BusinessChat.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BusinessChat.h	2018-02-24 23:52:50.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BusinessChat.h	2018-05-15 13:32:13.000000000 -0700
@@ -5,5 +5,5 @@
 //  Copyright © 2018 Apple, Inc. All rights reserved.
 //
 
-#import <BusinessChat/BCChatButton.h>
 #import <BusinessChat/BCChatAction.h>
+#import <BusinessChat/BCChatButton.h>

```