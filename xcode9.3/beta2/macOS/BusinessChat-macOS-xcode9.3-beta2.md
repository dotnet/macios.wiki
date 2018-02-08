#BusinessChat.framework
## mandel
``` diff
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatAction.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatAction.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatAction.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatAction.h	2018-01-29 05:51:11.000000000 -0500
@@ -0,0 +1,36 @@
+//
+//  BCChatAction.h
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ BCParameterName is used to define custom parameters when opening the transcript.
+ */
+typedef NSString *BCParameterName _NS_TYPED_EXTENSIBLE_ENUM NS_SWIFT_NAME(BCChatAction.Parameter);
+
+/** Intent is used to help the support agent or business system identify the product, service, account, or other context when the customer tapped the button to send the message. */
+extern BCParameterName const BCParameterNameIntent API_AVAILABLE(macos(10.13.4), ios(11.3));
+/** Group is used to help the business or customer service platform route the message to the appropriate support agent group. */
+extern BCParameterName const BCParameterNameGroup API_AVAILABLE(macos(10.13.4), ios(11.3));
+/** Body is used to help the customer by providing a pre-configured contextual message that the customer can tap to send to smooth the transition into Business Chat. */
+extern BCParameterName const BCParameterNameBody API_AVAILABLE(macos(10.13.4), ios(11.3));
+
+API_AVAILABLE(macos(10.13.4), ios(11.3))
+@interface BCChatAction : NSObject
+
+/**
+ Open the chat transcript configured for a given business.
+ 
+ @param businessIdentifier The business identifier for the given business.
+ @param intentParameters Parameters to be sent with the initial message.
+ */
++ (void)openTranscript:(NSString *)businessIdentifier intentParameters:(NSDictionary<BCParameterName, NSString *> *)intentParameters NS_SWIFT_NAME(openTranscript(businessIdentifier:intentParameters:)) API_AVAILABLE(macos(10.13.4), ios(11.3));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatButton.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatButton.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatButton.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BCChatButton.h	2018-01-29 05:51:11.000000000 -0500
@@ -0,0 +1,42 @@
+//
+//  BCChatButton.h
+//
+//  Copyright © 2018 Apple, Inc. All rights reserved.
+//
+
+#import <TargetConditionals.h>
+#if TARGET_OS_OSX
+#import <Cocoa/Cocoa.h>
+#else
+#import <UIKit/UIKit.h>
+#endif
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ BCChatButtonStyle is used to define the visual style of the button.
+ */
+typedef NS_ENUM(NSInteger, BCChatButtonStyle) { BCChatButtonStyleLight = 0, BCChatButtonStyleDark } NS_SWIFT_NAME(BCChatButton.Style) API_AVAILABLE(macos(10.13.4), ios(11.3));
+
+/**
+ BCChatButton is a button allowing users to initiate a conversation with a business.
+ */
+API_AVAILABLE(macos(10.13.4), ios(11.3))
+#if TARGET_OS_OSX
+@interface BCChatButton : NSControl
+#else
+@interface BCChatButton : UIControl
+#endif
+
+/**
+ Creates and returns a BCChatButton configured for a given style.
+
+ @param style The visual style of the button.
+
+ @return BCChatButton instance.
+ */
+-(instancetype)initWithStyle:(BCChatButtonStyle)style API_AVAILABLE(macos(10.13.4), ios(11.3)) NS_DESIGNATED_INITIALIZER;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BusinessChat.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BusinessChat.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BusinessChat.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/BusinessChat.framework/Headers/BusinessChat.h	2018-01-29 05:51:11.000000000 -0500
@@ -0,0 +1,9 @@
+//
+//  BusinessChat.h
+//  BusinessChat
+//
+//  Copyright (c) 2017 Apple, Inc. All rights reserved.
+//
+
+#import <BusinessChat/BCChatButton.h>
+#import <BusinessChat/BCChatAction.h>

```