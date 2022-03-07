#PassKit.framework
https://github.com/xamarin/xamarin-macios/pull/14325

``` diff
diff -ruN /Applications/Xcode_13.3.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKVehicleConnectionSession.h /Applications/Xcode_13.3.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKVehicleConnectionSession.h
--- /Applications/Xcode_13.3.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKVehicleConnectionSession.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_13.3.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PassKit.framework/Headers/PKVehicleConnectionSession.h	2022-02-16 01:22:00.000000000 -0500
@@ -0,0 +1,60 @@
+//
+//  PKVehicleConnectionSession.h
+//  PKVehicleConnectionSession
+//
+//  Created by Russell Fenenga on 9/13/21.
+//  Copyright © 2021 Apple, Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class PKSecureElementPass;
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, PKVehicleConnectionErrorCode) {
+    PKVehicleConnectionErrorCodeUnknown = 0,
+    PKVehicleConnectionErrorCodeSessionUnableToStart,
+    PKVehicleConnectionErrorCodeSessionNotActive
+};
+
+typedef NS_ENUM(NSInteger, PKVehicleConnectionSessionConnectionState) {
+    PKVehicleConnectionSessionConnectionStateDisconnected = 0,
+    PKVehicleConnectionSessionConnectionStateConnected,
+    PKVehicleConnectionSessionConnectionStateConnecting,
+    PKVehicleConnectionSessionConnectionStateFailedToConnect
+};
+
+@protocol PKVehicleConnectionDelegate <NSObject>
+
+- (void)sessionDidChangeConnectionState:(PKVehicleConnectionSessionConnectionState)newState;
+
+// Called when the session receives the message from the destination.
+- (void)sessionDidReceiveData:(NSData *)data;
+
+@end
+
+
+@interface PKVehicleConnectionSession : NSObject
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+
+@property (nonatomic, weak, readonly) id<PKVehicleConnectionDelegate>delegate;
+@property (nonatomic, assign, readonly) PKVehicleConnectionSessionConnectionState connectionStatus;
+
+// Factory method that returns in the completion handler a session in the PKVehicleConnectionSessionConnectionStateConnecting state for the given passUniqueIdentifier
++ (void)sessionForPass:(PKSecureElementPass *)pass
+              delegate:(id<PKVehicleConnectionDelegate>)delegate
+            completion:(void(^)(PKVehicleConnectionSession * _Nullable session, NSError * _Nullable error))completion;
+
+// Send data to the car
+- (BOOL)sendData:(NSData *)message error:(NSError **)error;
+
+// Invalidate this session. Session will also invalidate on dealloc
+- (void)invalidate;
+
+@end
+
+NS_ASSUME_NONNULL_END

```