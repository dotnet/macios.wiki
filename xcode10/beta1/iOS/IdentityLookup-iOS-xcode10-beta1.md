#IdentityLookup.framework
https://github.com/xamarin/xamarin-macios/pull/4276

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILCallClassificationRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILCallClassificationRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILCallClassificationRequest.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILCallClassificationRequest.h	2018-05-31 01:40:31.000000000 -0700
@@ -0,0 +1,24 @@
+//
+//  ILCallClassificationRequest.h
+//  IdentityLookup
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <IdentityLookup/ILClassificationRequest.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class ILCallCommunication;
+
+IL_EXTERN API_AVAILABLE(ios(12.0))
+@interface ILCallClassificationRequest : ILClassificationRequest <NSSecureCoding>
+
+// An array of call communications sorted by date received
+@property (nonatomic, readonly, copy) NSArray<ILCallCommunication *> *callCommunications;
+
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILCallCommunication.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILCallCommunication.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILCallCommunication.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILCallCommunication.h	2018-05-31 01:40:31.000000000 -0700
@@ -0,0 +1,21 @@
+//
+//  ILCallCommunication.h
+//  IdentityLookup
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <IdentityLookup/ILCommunication.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+IL_EXTERN API_AVAILABLE(ios(12.0))
+@interface ILCallCommunication : ILCommunication
+
+- (BOOL)isEqualToCallCommunication:(ILCallCommunication *)communication NS_SWIFT_UNAVAILABLE("Use == operator instead");;
+
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILClassificationActions.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILClassificationActions.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILClassificationActions.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILClassificationActions.h	2018-05-31 01:40:31.000000000 -0700
@@ -0,0 +1,26 @@
+//
+//  ILClassificationActions.h
+//  IdentityLookup
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// Describes various classification actions.
+typedef NS_ENUM(NSInteger, ILClassificationAction) {
+    /// Indicate that no action is requested.
+    ILClassificationActionNone = 0,
+    
+    /// Report communication(s) as not junk.
+    ILClassificationActionReportNotJunk = 1,
+    
+    /// Report communication(s) as junk.
+    ILClassificationActionReportJunk = 2,
+    
+    /// Report communication(s) as junk and block the sender.
+    ILClassificationActionReportJunkAndBlockSender = 3,
+} API_AVAILABLE(ios(12.0));
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILClassificationRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILClassificationRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILClassificationRequest.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILClassificationRequest.h	2018-05-31 01:40:31.000000000 -0700
@@ -0,0 +1,18 @@
+//
+//  ILClassificationRequest.h
+//  IdentityLookup
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// A request to classify a communication.
+IL_EXTERN API_AVAILABLE(ios(12.0))
+@interface ILClassificationRequest : NSObject <NSSecureCoding>
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILClassificationResponse.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILClassificationResponse.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILClassificationResponse.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILClassificationResponse.h	2018-05-31 01:40:31.000000000 -0700
@@ -0,0 +1,37 @@
+//
+//  ILClassificationResponse.h
+//  IdentityLookup
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <IdentityLookup/ILClassificationActions.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// A response to an ILClassificationRequest.
+IL_EXTERN API_AVAILABLE(ios(12.0))
+@interface ILClassificationResponse : NSObject <NSSecureCoding>
+
+@property (nonatomic, readonly, assign) ILClassificationAction action;
+
+/*
+ This data will be sent to developers as either a JSON string or object,
+ depending on the transport medium. The keys and values in this
+ dictionary must conform to the NSJSONSerialization specifications:
+ 
+ - Top level object is an NSDictionary
+ - All objects are NSString, NSNumber, NSArray, NSDictionary, or NSNull
+ - All dictionary keys are NSStrings
+ - NSNumbers are not NaN or infinity
+ */
+@property (nonatomic, readwrite, copy, nullable) NSDictionary<NSString *, id> *userInfo;
+
+- (instancetype)initWithClassificationAction:(ILClassificationAction)action NS_SWIFT_NAME(init(action:)) NS_DESIGNATED_INITIALIZER;
+
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILCommunication.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILCommunication.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILCommunication.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILCommunication.h	2018-05-31 01:40:31.000000000 -0700
@@ -0,0 +1,28 @@
+//
+//  ILCommunication.h
+//  IdentityLookup
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <IdentityLookup/ILBase.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// An incident of communication via some medium.
+IL_EXTERN API_AVAILABLE(ios(12.0))
+@interface ILCommunication : NSObject <NSSecureCoding>
+
+/// The phone number or e-mail address of the sender.  The value will be nil if the sender is unknown.
+@property (nonatomic, readonly, copy, nullable) NSString *sender;
+
+@property (nonatomic, readonly, copy) NSDate *dateReceived;
+
+- (BOOL)isEqualToCommunication:(ILCommunication *)communication NS_SWIFT_UNAVAILABLE("Use == operator instead");
+
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILMessageClassificationRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILMessageClassificationRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILMessageClassificationRequest.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILMessageClassificationRequest.h	2018-05-31 01:40:31.000000000 -0700
@@ -0,0 +1,24 @@
+//
+//  ILMessageClassificationRequest.h
+//  IdentityLookup
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <IdentityLookup/ILClassificationRequest.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class ILMessageCommunication;
+
+IL_EXTERN API_AVAILABLE(ios(12.0))
+@interface ILMessageClassificationRequest : ILClassificationRequest <NSSecureCoding>
+
+// An array of message communications sorted by date received
+@property (nonatomic, readonly, copy) NSArray<ILMessageCommunication *> *messageCommunications;
+
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILMessageCommunication.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILMessageCommunication.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILMessageCommunication.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILMessageCommunication.h	2018-05-31 01:40:31.000000000 -0700
@@ -0,0 +1,24 @@
+//
+//  ILMessageCommunication.h
+//  IdentityLookup
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <IdentityLookup/ILCommunication.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+IL_EXTERN API_AVAILABLE(ios(12.0))
+@interface ILMessageCommunication : ILCommunication
+
+// Contains the contents of the message
+@property (nonatomic, readonly, copy, nullable) NSString *messageBody;
+
+- (BOOL)isEqualToMessageCommunication:(ILMessageCommunication *)communication NS_SWIFT_UNAVAILABLE("Use == operator instead");
+
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/IdentityLookup.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/IdentityLookup.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/IdentityLookup.apinotes	2018-04-27 19:41:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/IdentityLookup.apinotes	2018-05-22 19:15:24.000000000 -0700
@@ -6,6 +6,14 @@
   - Selector: 'deferQueryRequestToNetworkWithCompletion:'
     SwiftName: deferQueryRequestToNetwork(completion:)
     MethodKind: Instance
+Protocols:
+- Name: ILClassificationHandling
+  Methods:
+  - Selector: 'handleJunkCommunication:completion:'
+    SwiftName: handle(junkCommunication:completion:)
+    MethodKind: Instance
 Tags:
 - Name: ILMessageFilterError
   NSErrorDomain: ILMessageFilterErrorDomain
+- Name: ILCommunicationType
+  SwiftName: ILCommunication.CommunicationType
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/IdentityLookup.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/IdentityLookup.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/IdentityLookup.h	2018-04-27 19:41:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/IdentityLookup.h	2018-05-31 01:40:31.000000000 -0700
@@ -17,7 +17,17 @@
 
 #import <IdentityLookup/ILMessageFilterExtension.h>
 #import <IdentityLookup/ILMessageFilterExtensionContext.h>
-
 #import <IdentityLookup/ILMessageFilterQueryHandling.h>
 #import <IdentityLookup/ILMessageFilterQueryRequest.h>
 #import <IdentityLookup/ILMessageFilterQueryResponse.h>
+
+#import <IdentityLookup/ILCommunication.h>
+#import <IdentityLookup/ILCallCommunication.h>
+#import <IdentityLookup/ILMessageCommunication.h>
+
+#import <IdentityLookup/ILClassificationRequest.h>
+#import <IdentityLookup/ILClassificationResponse.h>
+#import <IdentityLookup/ILClassificationActions.h>
+
+#import <IdentityLookup/ILMessageClassificationRequest.h>
+#import <IdentityLookup/ILCallClassificationRequest.h>

```