#IOUSBHost.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHost.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHost.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHost.h	2020-03-05 01:26:24.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHost.h	2020-06-13 20:57:06.000000000 -0400
@@ -17,3 +17,9 @@
 #import <IOUSBHost/IOUSBHostIOSource.h>
 #import <IOUSBHost/IOUSBHostPipe.h>
 #import <IOUSBHost/IOUSBHostStream.h>
+#import <IOUSBHost/IOUSBHostControllerInterface.h>
+#import <IOUSBHost/IOUSBHostCIControllerStateMachine.h>
+#import <IOUSBHost/IOUSBHostCIPortStateMachine.h>
+#import <IOUSBHost/IOUSBHostCIDeviceStateMachine.h>
+#import <IOUSBHost/IOUSBHostCIEndpointStateMachine.h>
+#import <IOUSBHost/IOUSBHostCIMessageHelpers.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIControllerStateMachine.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIControllerStateMachine.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIControllerStateMachine.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIControllerStateMachine.h	2020-06-13 20:57:06.000000000 -0400
@@ -0,0 +1,98 @@
+//
+//  IOUSBHostCIControllerStateMachine.h
+//  IOUSBHostFramework
+//
+//  Created by Dan Wilson on 4/23/20.
+//
+
+#import <Foundation/Foundation.h>
+#import <IOUSBHost/IOUSBHostControllerInterfaceDefinitions.h>
+
+@class IOUSBHostControllerInterface;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ * @class   IOUSBHostCIControllerStateMachine
+ * @brief   The object representing the state of a user-mode USB host controller
+ * @details This class assists with tracking internal state transitions of a user-mode USB host controller, and parses IOUSBHostCIMessage command
+ *          structures to update state and generate properly formatted command responses.
+ */
+@interface IOUSBHostCIControllerStateMachine : NSObject
+
+- (instancetype)init __attribute__((unavailable("Please use initWithInterface")));
+
+/*!
+ * @brief       Initializes an IOUSBHostCIControllerStateMachine object
+ * @discussion  The IOUSBHostCIControllerStateMachine defaults to the IOUSBHostCIControllerStateOff state.
+ * @param       interface IOUSBHostControllerInterface which will be used to send command responses.
+ * @return      IOUSBHostCIControllerStateMachine instance, to be released by the caller.
+ */
+-(nullable instancetype)initWithInterface:(IOUSBHostControllerInterface*)interface
+                                    error:(NSError**)error NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @brief       Inspect an IOUSBHostCIMessage command
+ * @discussion  The IOUSBHostCIMessage command is inspected to determine if it is handled by the state machine, and
+ *              is appropriate for the current state.
+ * @param       command IOUSBHostCIMessage command structure received from the kernel driver.
+ * @return      BOOL YES if the command is targeting a controller, and can be handled in the current state
+ *              BOOL NO if the command does not target a controller, or cannot be handled in the current state
+*/
+-(BOOL)inspectCommand:(const IOUSBHostCIMessage*)command
+                error:(NSError**)error;
+
+/*!
+ * @brief       Advance the state machine and respond to an IOUSBHostCIMessage command
+ * @discussion  If the command passes inspectCommand and the client indicates the command was processed successfully, the state machine is
+ *              advanced, and a properly formatted command response message is sent to the kernel driver.  If the client indicates the command was
+ *              not processed successfully, the state machine is not advanced but a properly formatted command response message is sent to the kernel
+ *              driver.
+ * @param       command IOUSBHostCIMessage command structure received from the kernel driver.
+ * @param       status IOUSBHostCIMessageStatus reported by the user-mode USB host controller implementation for the command response.
+ * @return      BOOL YES if the command response was sent to the kernel driver
+ *              BOOL NO if the command response was not sent to the kernel driver
+*/
+-(BOOL)respondToCommand:(const IOUSBHostCIMessage*)command
+                 status:(const IOUSBHostCIMessageStatus)status
+                  error:(NSError**)error;
+
+/*!
+ * @brief       Advance the state machine and respond to an IOUSBHostCIMessageTypeControllerFrameNumber command
+ * @discussion  If the command passes inspectCommand and the client indicates the command was processed successfully, the state machine is
+ *              advanced, and a properly formatted command response message is sent to the kernel driver.  If the client indicates the command was
+ *              not processed successfully, the state machine is not advanced but a properly formatted command response message is sent to the kernel
+ *              driver.
+ * @param       command IOUSBHostCIMessage command structure received from the kernel driver.  The Type field must be IOUSBHostCIMessageTypeControllerFrameNumber
+ * @param       status IOUSBHostCIMessageStatus reported by the user-mode USB host controller implementation for the command response.
+ * @param       frame uint64_t containing the number of 1ms frames that have elapsed since the controller began counting frames
+ * @param       timestamp uint64_t containing the mach_absolute_time() correlated to the beginning of the frameNumber
+ * @return      BOOL YES if the command response was sent to the kernel driver
+ *              BOOL NO if the command response was not sent to the kernel driver
+*/
+-(BOOL)respondToCommand:(const IOUSBHostCIMessage*)command
+                 status:(const IOUSBHostCIMessageStatus)status
+                  frame:(uint64_t)frame
+              timestamp:(uint64_t)timestamp
+                  error:(NSError**)error;
+
+/*!
+ * @brief       Enqueue frame and timestamp messages for delivery to the kernel driver
+ * @discussion  If the controller interface is in the IOUSBHostCIControllerStateActive state, messages with the type IOUSBHostCIMessageTypeFrameNumberUpdate and
+ *              IOUSBHostCIMessageTypeFrameTimestampUpdate will be generated using the provided inputs, and enqueued for delivery to the kernel driver.
+ * @param       frame uint64_t containing the number of 1ms frames that have elapsed since the controller began counting frames
+ * @param       timestamp uint64_t containing the mach_absolute_time() correlated to the beginning of the frameNumber
+ * @return      BOOL YES if the messages were enqueued for delivery to the kernel.
+ *              BOOL NO if the messages were not enqueued for delivery to the kernel.
+*/
+-(BOOL)enqueueUpdatedFrame:(uint64_t)frame
+                 timestamp:(uint64_t)timestamp
+                     error:(NSError**)error;
+
+@property(nonatomic, readonly)  IOUSBHostCIControllerState      controllerState;
+
+@property(nonatomic, readonly)  IOUSBHostControllerInterface*   controllerInterface;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIDeviceStateMachine.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIDeviceStateMachine.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIDeviceStateMachine.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIDeviceStateMachine.h	2020-06-13 20:57:06.000000000 -0400
@@ -0,0 +1,90 @@
+//
+//  IOUSBHostCIDeviceStateMachine.h
+//  IOUSBHostFramework
+//
+//  Created by Dan Wilson on 4/28/20.
+//
+
+#import <Foundation/Foundation.h>
+#import <IOUSBHost/IOUSBHostControllerInterfaceDefinitions.h>
+
+@class IOUSBHostControllerInterface;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ * @class   IOUSBHostCIDeviceStateMachine
+ * @brief   The object representing the state of a user-mode USB host controller device
+ * @details This class assists with tracking internal state transitions of a user-mode USB host controller device, and parses IOUSBHostCIMessage command
+ *          structures to update state and generate properly formatted command responses.
+ */
+@interface IOUSBHostCIDeviceStateMachine : NSObject
+
+- (instancetype)init __attribute__((unavailable("Please use initWithInterface:command")));
+
+/*!
+ * @brief       Initializes an IOUSBHostCIDeviceStateMachine object
+ * @discussion  The IOUSBHostCIDeviceStateMachine defaults to the IOUSBHostCIDeviceStateActive state.
+ * @param       interface IOUSBHostControllerInterface which will be used to send command responses.
+ * @param       command IOUSBHostCIMessage with type IOUSBHostCIMessageTypeDeviceCreate
+ * @return      IOUSBHostCIDeviceStateMachine instance, to be released by the caller.
+ */
+-(nullable instancetype)initWithInterface:(IOUSBHostControllerInterface*)interface
+                                  command:(const IOUSBHostCIMessage*)command
+                                    error:(NSError**)error NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @brief       Inspect an IOUSBHostCIMessage command
+ * @discussion  The IOUSBHostCIMessage command is inspected to determine if it is handled by the state machine, and
+ *              is appropriate for the current state.
+ * @param       command IOUSBHostCIMessage command structure received from the kernel driver.
+ * @return      BOOL YES if the command is targeting a controller, and can be handled in the current state
+ *              BOOL NO if the command does not target a controller, or cannot be handled in the current state
+*/
+-(BOOL)inspectCommand:(const IOUSBHostCIMessage*)command
+                error:(NSError**)error;
+
+/*!
+ * @brief       Advance the state machine and respond to an IOUSBHostCIMessage command
+ * @discussion  If the command passes inspectCommand and the client indicates the command was processed successfully, the state machine is
+ *              advanced, and a properly formatted command response message is sent to the kernel driver.  If the client indicates the command was
+ *              not processed successfully, the state machine is not advanced but a properly formatted command response message is sent to the kernel
+ *              driver.
+ * @param       command IOUSBHostCIMessage command structure received from the kernel driver.
+ * @param       status IOUSBHostCIMessageStatus reported by the user-mode USB host controller implementation for the command response.
+ * @return      BOOL YES if the command response was sent to the kernel driver
+ *              BOOL NO if the command response was not sent to the kernel driver
+*/
+-(BOOL)respondToCommand:(const IOUSBHostCIMessage*)command
+                 status:(const IOUSBHostCIMessageStatus)status
+                  error:(NSError**)error;
+
+/*!
+ * @brief       Advance the state machine and respond to an IOUSBHostCIMessageTypeDeviceCreate command
+ * @discussion  If the command passes inspectCommand and the client indicates the command was processed successfully, the state machine is
+ *              advanced, and a properly formatted command response message is sent to the kernel driver.  If the client indicates the command was
+ *              not processed successfully, the state machine is not advanced but a properly formatted command response message is sent to the kernel
+ *              driver.
+ * @param       command IOUSBHostCIMessage command structure received from the kernel driver.  The Type field must be IOUSBHostCIMessageTypeDeviceCreate
+ * @param       status IOUSBHostCIMessageStatus reported by the user-mode USB host controller implementation for the command response.
+ * @param       deviceAddress NSUInteger used only when responding to the initial IOUSBHostCIMessageTypeDeviceCreate command, containing
+ *              a valid USB device address successfully assigned to the device.
+ * @return      BOOL YES if the command response was sent to the kernel driver
+ *              BOOL NO if the command response was not sent to the kernel driver
+*/-(BOOL)respondToCommand:(const IOUSBHostCIMessage*)command
+                 status:(const IOUSBHostCIMessageStatus)status
+          deviceAddress:(NSUInteger)deviceAddress
+                  error:(NSError**)error;
+
+
+@property(nonatomic, readonly)  IOUSBHostCIDeviceState          deviceState;
+
+@property(nonatomic, readonly)  NSUInteger                      completeRoute;
+
+@property(nonatomic, readonly)  NSUInteger                      deviceAddress;
+
+@property(nonatomic, readonly)  IOUSBHostControllerInterface*   controllerInterface;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIEndpointStateMachine.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIEndpointStateMachine.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIEndpointStateMachine.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIEndpointStateMachine.h	2020-06-13 20:57:06.000000000 -0400
@@ -0,0 +1,82 @@
+//
+//  IOUSBHostCIEndpointStateMachine.h
+//  IOUSBHostFramework
+//
+//  Created by Dan Wilson on 4/28/20.
+//
+
+#import <Foundation/Foundation.h>
+#import <IOUSBHost/IOUSBHostControllerInterfaceDefinitions.h>
+
+@class IOUSBHostControllerInterface;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ * @class   IOUSBHostCIEndpointStateMachine
+ * @brief   The object representing the state of a user-mode USB host controller device
+ * @details This class assists with tracking internal state transitions of a user-mode USB host controller device, and parses IOUSBHostCIMessage command
+ *          structures to update state and generate properly formatted command responses.
+ */
+@interface IOUSBHostCIEndpointStateMachine : NSObject
+
+- (instancetype)init __attribute__((unavailable("Please use initWithInterface:command")));
+
+/*!
+ * @brief       Initializes an IOUSBHostCIEndpointStateMachine object
+ * @discussion  The IOUSBHostCIEndpointStateMachine defaults to the IOUSBHostCIEndpointStatePaused state.
+ * @param       interface IOUSBHostControllerInterface which will be used to send command responses.
+ * @param       command IOUSBHostCIMessage with type IOUSBHostCIMessageTypeDeviceCreate
+ * @return      IOUSBHostCIEndpointStateMachine instance, to be released by the caller.
+ */
+-(nullable instancetype)initWithInterface:(IOUSBHostControllerInterface*)interface
+                                  command:(const IOUSBHostCIMessage*)command
+                                    error:(NSError**)error NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @brief       Inspect an IOUSBHostCIMessage command
+ * @discussion  The IOUSBHostCIMessage command is inspected to determine if it is handled by the state machine, and
+ *              is appropriate for the current state.
+ * @param       command IOUSBHostCIMessage command structure received from the kernel driver.
+ * @return      BOOL YES if the command is targeting a controller, and can be handled in the current state
+ *              BOOL NO if the command does not target a controller, or cannot be handled in the current state
+*/
+-(BOOL)inspectCommand:(const IOUSBHostCIMessage*)command
+                error:(NSError**)error;
+
+/*!
+ * @brief       Advance the state machine and respond to an IOUSBHostCIMessage command
+ * @discussion  If the command passes inspectCommand and the client indicates the command was processed successfully, the state machine is
+ *              advanced, and a properly formatted command response message is sent to the kernel driver.  If the client indicates the command was
+ *              not processed successfully, the state machine is not advanced but a properly formatted command response message is sent to the kernel
+ *              driver.
+ * @param       command IOUSBHostCIMessage command structure received from the kernel driver.
+ * @param       status IOUSBHostCIMessageStatus reported by the user-mode USB host controller implementation for the command response.
+ * @return      BOOL YES if the command response was sent to the kernel driver
+ *              BOOL NO if the command response was not sent to the kernel driver
+*/
+-(BOOL)respondToCommand:(const IOUSBHostCIMessage*)command
+                 status:(const IOUSBHostCIMessageStatus)status
+                  error:(NSError**)error;
+
+-(BOOL)processDoorbell:(const IOUSBHostCIDoorbell)doorbell
+                 error:(NSError**)error;
+
+-(BOOL)enqueueTransferCompletionForMessage:(const IOUSBHostCIMessage*)message
+                                    status:(IOUSBHostCIMessageStatus)status
+                            transferLength:(NSUInteger)transferLength
+                                     error:(NSError**)error;
+
+@property(nonatomic, readonly)  IOUSBHostCIEndpointState        endpointState;
+
+@property(nonatomic, readonly)  NSUInteger                      deviceAddress;
+
+@property(nonatomic, readonly)  NSUInteger                      endpointAddress;
+
+@property(nonatomic, readonly)  const IOUSBHostCIMessage*       currentTransferMessage;
+
+@property(nonatomic, readonly)  IOUSBHostControllerInterface*   controllerInterface;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIMessageHelpers.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIMessageHelpers.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIMessageHelpers.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIMessageHelpers.h	2020-06-13 20:57:06.000000000 -0400
@@ -0,0 +1,38 @@
+//
+//  IOUSBHostCIMessageHelpers.h
+//  IOUSBHostFamily
+//
+//  Created by Dan Wilson on 4/23/20.
+//
+
+#ifndef IOUSBHostCIMessageHelpers_h
+#define IOUSBHostCIMessageHelpers_h
+
+#if KERNEL
+#include <IOKit/usb/IOUSBHostControllerInterfaceDefinitions.h>
+#include <IOKit/usb/IOUSBHostFamily.h>
+#else
+#include <IOUSBHost/IOUSBHostControllerInterfaceDefinitions.h>
+#include <IOKit/usb/IOUSBHostFamilyDefinitions.h>
+#endif
+
+#define IOUSBHostCIMessageTypeFromMessage(message) ((IOUSBHostCIMessageType)(((message)->control & IOUSBHostCIMessageControlType) >> IOUSBHostCIMessageControlTypePhase))
+
+#define IOUSBHostCIMessageStatusFromMessage(message) ((IOUSBHostCIMessageStatus)(((message)->control & IOUSBHostCIMessageControlStatus) >> IOUSBHostCIMessageControlStatusPhase))
+
+#ifdef  __cplusplus
+extern "C"
+{
+#endif
+
+IOReturn IOUSBHostCIMessageStatusToIOReturn(IOUSBHostCIMessageStatus status);
+
+IOUSBHostCIMessageStatus IOUSBHostCIMessageStatusFromIOReturn(IOReturn status);
+
+bool IOUSBHostCILinkStateEnabled(const IOUSBHostCILinkState linkState);
+
+#ifdef  __cplusplus
+}   // extern "C"
+#endif
+
+#endif /* IOUSBHostCIMessageHelpers_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIPortStateMachine.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIPortStateMachine.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIPortStateMachine.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostCIPortStateMachine.h	2020-06-13 20:57:06.000000000 -0400
@@ -0,0 +1,87 @@
+//
+//  IOUSBHostCIPortStateMachine.h
+//  IOUSBHostFramework
+//
+//  Created by Dan Wilson on 4/27/20.
+//
+
+#import <Foundation/Foundation.h>
+#import <IOUSBHost/IOUSBHostControllerInterfaceDefinitions.h>
+
+@class IOUSBHostControllerInterface;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ * @class   IOUSBHostCIPortStateMachine
+ * @brief   The object representing the state of a user-mode USB host controller root port
+ * @details This class assists with tracking internal state transitions of a user-mode USB host controller root port, and parses IOUSBHostCIMessage command
+ *          structures to update state and generate properly formatted command responses.
+ */
+@interface IOUSBHostCIPortStateMachine : NSObject
+
+- (instancetype)init __attribute__((unavailable("Please use initWithInterface")));
+
+/*!
+ * @brief       Initializes an IOUSBHostCIPortStateMachine object
+ * @discussion  The IOUSBHostCIPortStateMachine defaults to the IOUSBHostCIPortStateOff state.
+ * @param       interface IOUSBHostControllerInterface which will be used to send command responses.
+ * @param       portNumber NSUInteger for the root port number tracked by this instance
+ * @return      IOUSBHostCIPortStateMachine instance, to be released by the caller.
+ */
+-(nullable instancetype)initWithInterface:(IOUSBHostControllerInterface*)interface
+                               portNumber:(NSUInteger)portNumber
+                                    error:(NSError**)error NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @brief       Inspect an IOUSBHostCIMessage command
+ * @discussion  The IOUSBHostCIMessage command is inspected to determine if it is handled by the state machine, and
+ *              is appropriate for the current state.
+ * @param       command IOUSBHostCIMessage command structure received from the kernel driver.
+ * @return      BOOL YES if the command is targeting a controller, and can be handled in the current state
+ *              BOOL NO if the command does not target a controller, or cannot be handled in the current state
+*/
+-(BOOL)inspectCommand:(const IOUSBHostCIMessage*)command
+                error:(NSError**)error;
+
+/*!
+ * @brief       Advance the state machine and respond to an IOUSBHostCIMessage command
+ * @discussion  If the command passes inspectCommand and the client indicates the command was processed successfully, the state machine is
+ *              advanced, and a properly formatted command response message is sent to the kernel driver.  If the client indicates the command was
+ *              not processed successfully, the state machine is not advanced but a properly formatted command response message is sent to the kernel
+ *              driver.
+ * @param       command IOUSBHostCIMessage command structure received from the kernel driver.
+ * @param       status IOUSBHostCIMessageStatus reported by the user-mode USB host controller implementation for the command response.
+ * @return      BOOL YES if the command response was sent to the kernel driver
+ *              BOOL NO if the command response was not sent to the kernel driver
+*/
+-(BOOL)respondToCommand:(const IOUSBHostCIMessage*)command
+                 status:(const IOUSBHostCIMessageStatus)status
+                  error:(NSError**)error;
+
+@property(nonatomic, readonly)  NSUInteger                      portNumber;
+
+@property(nonatomic, readonly)  IOUSBHostCIPortState            portState;
+
+@property(nonatomic, readonly)  IOUSBHostCIPortStatus           portStatus;
+
+@property(nonatomic, readonly)  IOUSBHostControllerInterface*   controllerInterface;
+
+@property(nonatomic, readwrite) BOOL                            powered;
+
+@property(nonatomic, readwrite) BOOL                            connected;
+
+@property(nonatomic, readwrite) BOOL                            overcurrent;
+
+-(BOOL)updateLinkState:(const IOUSBHostCILinkState)linkState
+                 speed:(const IOUSBHostCIDeviceSpeed)speed
+inhibitLinkStateChange:(const BOOL)inhibitLinkStateChange
+                 error:(NSError**)error;
+
+@property(nonatomic, readonly)  IOUSBHostCILinkState            linkState;
+
+@property(nonatomic, readonly)  IOUSBHostCIDeviceSpeed          speed;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostControllerInterface.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostControllerInterface.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostControllerInterface.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostControllerInterface.h	2020-06-13 20:57:06.000000000 -0400
@@ -0,0 +1,146 @@
+//
+//  IOUSBHostControllerInterface.h
+//  IOUSBHostControllerInterface
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <IOKit/IOKitLib.h>
+#import <IOUSBHost/IOUSBHostControllerInterfaceDefinitions.h>
+#import <IOUSBHost/IOUSBHostCIControllerStateMachine.h>
+#import <IOUSBHost/IOUSBHostCIPortStateMachine.h>
+
+NS_ASSUME_NONNULL_BEGIN
+/*!
+ * @class   IOUSBHostControllerInterface
+ * @brief   The object representing a user-mode USB host controller
+ * @details This class provides functionality to interact with the kernel USB host controller interfaces
+ */
+@interface IOUSBHostControllerInterface : NSObject
+
+typedef void (^ IOUSBHostControllerInterfaceCommandHandler)(IOUSBHostControllerInterface* controller, IOUSBHostCIMessage command);
+
+typedef void (^ IOUSBHostControllerInterfaceDoorbellHandler)(IOUSBHostControllerInterface* controller, IOUSBHostCIDoorbell* doorbellArray, uint32_t doorbellCount);
+
+#pragma mark session management and creation
+
+- (instancetype)init __attribute__((unavailable("Please use initWithCapabilities:queue:interruptRateHz:error:commandHandler:doorbellHandler:interestHandler.")));
+
+/*!
+ * @brief       Initializes IOUSBHostControllerInterface object along with a user client
+ * @discussion  If the user client cannot be created, nil will be returned.
+ *              When done using the object, destroy must be called on the object.
+ * @param       capabilities NSData containing IOUSBHostCIMessage structures describing capabilities of this IOUSBHostControllerInterface instance
+ * @param       queue A serial queue to service asynchronous operations. If nil, a serial queue will be created on behalf of the client.
+ * @param       interruptRateHz NSUInteger representing the rate in Hz at which interrupts will be delivered to the kernel driver.
+ *              A value ot 0 will send all interrupts to the kernel immediately.
+ * @param       commandHandler IOUSBHostControllerInterfaceCommandHandler used to process IOUSBHostCIMessage messages sent by the kernel driver.
+ * @param       doorbellHandler IOUSBHostControllerInterfaceDoorbellHandler used to process IOUSBHostCIDoorbell values sent by the kernel driver.
+ * @param       interestHandler IOServiceInterestCallback used to process service state changes such as termination. See IOServiceAddInterestNotification
+ *              in IOKitLib for more details. All notifications will be serviced on an internal serial queue separate from command and doorbell handlers.
+ * @return      An IOUSBHostControllerInterface. The object is to be released by the caller.
+ */
+-(nullable instancetype)initWithCapabilities:(NSData*)capabilities
+                                        queue:(nullable dispatch_queue_t)queue
+                              interruptRateHz:(NSUInteger)interruptRateHz
+                                        error:(NSError**)error
+                               commandHandler:(IOUSBHostControllerInterfaceCommandHandler)commandHandler
+                              doorbellHandler:(IOUSBHostControllerInterfaceDoorbellHandler)doorbellHandler
+                              interestHandler:(nullable IOServiceInterestCallback)interestHandler NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @brief       Removes underlying allocations of the IOUSBHostControllerInterface object along with user client
+ * @discussion  When the IOUSBHostControllerInterface is no longer needed, destroy must be called. This will destroy
+ *              the connection with the user client and de-register interest on the service. If the object
+ *              is freed, destroy will be called automatically. Calling destroy multiple times has no effect.
+ */
+-(void)destroy;
+
+/*!
+ * @brief       The dispatch queue for asynchronous operations.
+ */
+@property(readonly) dispatch_queue_t queue;
+
+#pragma mark interrupts to kernel driver
+
+/*!
+ * @brief       Enqueue an interrupt for delivery to the kernel service
+ * @discussion  This method enqueues one interrupt message for delivery to the kernel service.  interruptRateHz is used to determine when the interrupt message is
+ *              delivered to the kernel service.
+ * @param       interrupt An IOUSBHostCIMessage structure representing an interrupt message
+ */
+-(BOOL)enqueueInterrupt:(const IOUSBHostCIMessage*)interrupt
+                  error:(NSError**)error;
+
+/*!
+ * @brief       Enqueue an interrupt for delivery to the kernel service
+ * @discussion  This method enqueues one interrupt message for delivery to the kernel service.
+ * @param       interrupt An IOUSBHostCIMessage structure representing an interrupt message
+ * @param       expedite Bool NO to use interruptRateHz to determine when the interrupt message is delivered to the kernel service. Bool YES if interruptRateHz
+ *              should be ignored, sending the message to the kernel driver at the next opportunity while maintaining in-order delivery of all interrupt messages.
+ */
+-(BOOL)enqueueInterrupt:(const IOUSBHostCIMessage*)interrupt
+               expedite:(BOOL)expedite
+                  error:(NSError**)error;
+
+/*!
+ * @brief       Enqueue interrupts for delivery to the kernel service
+ * @discussion  This method enqueues one or more interrupt messages for delivery to the kernel service.   interruptRateHz is used to determine when the interrupt message is
+ *              delivered to the kernel service.
+ * @param       interrupts An IOUSBHostCIMessage structure representing one or more interrupt messages
+ * @param       count The number of interrupt messages represented by the interrupts parameter
+*/
+-(BOOL)enqueueInterrupts:(const IOUSBHostCIMessage*)interrupts
+                   count:(NSUInteger)count
+                   error:(NSError**)error;
+
+/*!
+ * @brief       Enqueue interrupts for delivery to the kernel service
+ * @discussion  This method enqueues one or more interrupt messages for delivery to the kernel service.   interruptRateHz is used to determine when the interrupt message is
+ *              delivered to the kernel service.
+ * @param       interrupts An IOUSBHostCIMessage structure representing one or more interrupt messages
+ * @param       count The number of interrupt messages represented by the interrupts parameter
+ * @param       expedite Bool NO to use interruptRateHz to determine when the interrupt message is delivered to the kernel service. Bool YES if interruptRateHz
+ *              should be ignored, sending the message to the kernel driver at the next opportunity while maintaining in-order delivery of all interrupt messages.
+*/
+-(BOOL)enqueueInterrupts:(const IOUSBHostCIMessage*)interrupts
+                   count:(NSUInteger)count
+                expedite:(BOOL)expedite
+                   error:(NSError**)error;
+
+/*!
+ * @brief       The interrupt moderation rate for sending interrupt messages to the kernel driver
+ * @discussion  interruptRateHz will cause submitted interrupt messages to be batched together and submitted to the kernel
+ *              at the specified rate.  A value ot 0 will deliver all interrupts to the kernel driver as soon as possible.
+ */
+@property(nonatomic) NSUInteger interruptRateHz;
+
+#pragma mark command state machines
+
+@property(nonatomic, readonly) IOUSBHostCIControllerStateMachine* controllerStateMachine;
+
+-(IOUSBHostCIPortStateMachine*) getPortStateMachineForCommand:(const IOUSBHostCIMessage*)command
+                                                        error:(NSError**)error;
+
+#pragma mark static properties
+
+/*!
+ * @brief       The capabilities structure passed in during initialization
+ * @discussion  The capabilities passed into the initializer can be retrieved for reference.
+ * */
+@property(nonatomic, readonly) const IOUSBHostCIMessage* capabilities;
+
+/*!
+ * @brief       Retrieve a port capabilities structure passed in during initialization
+ */
+-(const IOUSBHostCIMessage*)capabilitiesForPort:(NSUInteger)port;
+
+/*!
+ * @brief       A UUID used to identify the host controller interface in this process and the kernel
+ */
+@property(nonatomic, readonly) NSUUID* uuid;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostControllerInterfaceDefinitions.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostControllerInterfaceDefinitions.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostControllerInterfaceDefinitions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostControllerInterfaceDefinitions.h	2020-06-13 20:47:00.000000000 -0400
@@ -0,0 +1,360 @@
+//
+//  IOUSBHostControllerInterfaceDefinitions.h
+//  IOUSBHostFamily
+//
+//  Created by Dan Wilson on 3/5/20.
+//
+
+#ifndef IOUSBHostControllerInterfaceDefinitions_h
+#define IOUSBHostControllerInterfaceDefinitions_h
+
+#include <IOKit/usb/AppleUSBDefinitions.h>
+#include <IOKit/usb/IOUSBHostFamilyDefinitions.h>
+
+#pragma pack(push, 1)
+
+typedef enum
+{
+    IOUSBHostCIUserClientVersion100 = 0
+} IOUSBHostCIUserClientVersion;
+
+typedef enum
+{
+    IOUSBHostCIExceptionTypeUnknown = 0,
+    IOUSBHostCIExceptionTypeCapabilitiesInvalid,
+    IOUSBHostCIExceptionTypeTerminated,
+    IOUSBHostCIExceptionTypeCommandReadCollision,
+    IOUSBHostCIExceptionTypeCommandWriteFailed,
+    IOUSBHostCIExceptionTypeCommandTimeout,
+    IOUSBHostCIExceptionTypeCommandFailure,
+    IOUSBHostCIExceptionTypeInterruptInvalid,
+    IOUSBHostCIExceptionTypeInterruptOverflow,
+    IOUSBHostCIExceptionTypeDoorbellReadCollision,
+    IOUSBHostCIExceptionTypeDoorbellOverflow,
+    IOUSBHostCIExceptionTypeProtocolError,
+    IOUSBHostCIExceptionTypeFrameUpdateError,
+} IOUSBHostCIExceptionType;
+
+typedef struct IOUSBHostCIMessage
+{
+    uint32_t control;
+    uint32_t data0;
+    uint64_t data1;
+} IOUSBHostCIMessage;
+
+// Common fields for messages
+enum
+{
+    IOUSBHostCIMessageControlType                  = IOUSBBitRange(0, 5),
+    IOUSBHostCIMessageControlTypePhase             = IOUSBBitRangePhase(0, 5),
+    IOUSBHostCIMessageControlStatus                = IOUSBBitRange(8, 11),
+    IOUSBHostCIMessageControlStatusPhase           = IOUSBBitRangePhase(8, 11),
+    IOUSBHostCIMessageControlNoResponse            = IOUSBBit(14),
+    IOUSBHostCIMessageControlValid                 = IOUSBBit(15),
+};
+
+// PortEvent
+enum
+{
+    IOUSBHostCIPortEventMessageData0PortNumber         = IOUSBBitRange(0, 3),
+    IOUSBHostCIPortEventMessageData0PortNumberPhase    = IOUSBBitRangePhase(0, 3)
+};
+
+// Capabilities
+enum
+{
+    IOUSBHostCICapabilitiesMessageControlPortCount                     = IOUSBBitRange(16, 19),
+    IOUSBHostCICapabilitiesMessageControlPortCountPhase                = IOUSBBitRangePhase(16, 19),
+    
+    IOUSBHostCICapabilitiesMessageData0CommandTimeoutThreshold         = IOUSBBitRange(0, 2),
+    IOUSBHostCICapabilitiesMessageData0CommandTimeoutThresholdPhase    = IOUSBBitRangePhase(0, 2),
+    IOUSBHostCICapabilitiesMessageData0ConnectionLatency               = IOUSBBitRange(4, 7),
+    IOUSBHostCICapabilitiesMessageData0ConnectionLatencyPhase          = IOUSBBitRangePhase(4, 7)
+};
+
+// PortCapabilities
+enum
+{
+    IOUSBHostCIPortCapabilitiesMessageControlPortNumber                 = IOUSBBitRange(16, 19),
+    IOUSBHostCIPortCapabilitiesMessageControlPortNumberPhase            = IOUSBBitRangePhase(16, 19),
+    IOUSBHostCIPortCapabilitiesMessageControlInternalConnector          = IOUSBBit(23),
+    IOUSBHostCIPortCapabilitiesMessageControlConnectorType              = IOUSBBitRange(24, 31),
+    IOUSBHostCIPortCapabilitiesMessageControlConnectorTypePhase         = IOUSBBitRangePhase(24, 31),
+
+    IOUSBHostCIPortCapabilitiesMessageData0MaxPower                     = IOUSBBitRange(0, 7),
+    IOUSBHostCIPortCapabilitiesMessageData0MaxPowerPhase                = IOUSBBitRangePhase(0, 7),
+};
+
+// Common fields for command messages
+enum
+{
+    IOUSBHostCICommandMessageControlStatus             = IOUSBHostCIMessageControlStatus,
+    IOUSBHostCICommandMessageControlStatusPhase        = IOUSBHostCIMessageControlStatusPhase,
+    
+    IOUSBHostCICommandMessageData0RootPort             = IOUSBBitRange(0, 3),
+    IOUSBHostCICommandMessageData0RootPortPhase        = IOUSBBitRangePhase(0, 3),
+    
+    IOUSBHostCICommandMessageData0DeviceAddress        = IOUSBBitRange(0, 7),
+    IOUSBHostCICommandMessageData0DeviceAddressPhase   = IOUSBBitRangePhase(0, 7),
+    IOUSBHostCICommandMessageData0EndpointAddress      = IOUSBBitRange(8, 15),
+    IOUSBHostCICommandMessageData0EndpointAddressPhase = IOUSBBitRangePhase(8, 15),
+    IOUSBHostCICommandMessageData0StreamID             = IOUSBBitRange(16, 31),
+    IOUSBHostCICommandMessageData0StreamIDPhase        = IOUSBBitRangePhase(16, 31)
+};
+
+// PortStatus
+enum
+{
+    IOUSBHostCIPortStatusCommandData1Powered                               = IOUSBBit(0),
+    IOUSBHostCIPortStatusCommandData1Overcurrent                           = IOUSBBit(1),
+    IOUSBHostCIPortStatusCommandData1Connected                             = IOUSBBit(2),
+    IOUSBHostCIPortStatusCommandData1LinkState                             = IOUSBBitRange64(4, 7),
+    IOUSBHostCIPortStatusCommandData1LinkStatePhase                        = IOUSBBitRangePhase(4, 7),
+    IOUSBHostCIPortStatusCommandData1Speed                                 = IOUSBBitRange64(8, 10),
+    IOUSBHostCIPortStatusCommandData1SpeedPhase                            = IOUSBBitRangePhase(8, 10),
+    IOUSBHostCIPortStatusCommandData1OvercurrentChange                     = IOUSBBit(17),
+    IOUSBHostCIPortStatusCommandData1ConnectChange                         = IOUSBBit(18),
+    IOUSBHostCIPortStatusCommandData1LinkStateChange                       = IOUSBBit(20),
+    
+    IOUSBHostCIPortStatusCommandData1ChangeMask = IOUSBHostCIPortStatusCommandData1LinkStateChange | IOUSBHostCIPortStatusCommandData1ConnectChange | IOUSBHostCIPortStatusCommandData1OvercurrentChange,
+};
+
+// DeviceCreate
+enum
+{
+    IOUSBHostCIDeviceCreateCommandData0RootPort                            = IOUSBBitRange(0, 3),
+    IOUSBHostCIDeviceCreateCommandData0RootPortPhase                       = IOUSBBitRangePhase(0, 3),
+    IOUSBHostCIDeviceCreateCommandData0Route                               = IOUSBBitRange(4, 23),
+    IOUSBHostCIDeviceCreateCommandData0RoutePhase                          = IOUSBBitRangePhase(4, 23),
+    IOUSBHostCIDeviceCreateCommandData1DeviceAddress                       = IOUSBBitRange64(0, 7),
+    IOUSBHostCIDeviceCreateCommandData1DeviceAddressPhase                  = IOUSBBitRangePhase(0, 7)
+};
+
+// EndpointCreate
+enum
+{
+    IOUSBHostCIEndpointCreateCommandData1Descriptor                        = IOUSBBitRange64(0, 63),
+    IOUSBHostCIEndpointCreateCommandData1DescriptorPhase                   = IOUSBBitRangePhase(0, 63)
+};
+
+// EndpointReset
+enum
+{
+    IOUSBHostCIEndpointResetCommandData1ClearState                         = IOUSBBit(0)
+};
+
+// EndpointSetNextTransfer
+enum
+{
+    IOUSBHostCIEndpointSetNextTransferCommandData1Address                  = IOUSBBitRange64(0, 63),
+    IOUSBHostCIEndpointSetNextTransferCommandData1AddressPhase             = IOUSBBitRangePhase(0, 63)
+};
+
+// SetupTransfer
+enum
+{
+    IOUSBHostCISetupTransferData1bmRequestType                              = IOUSBBitRange64(0, 7),
+    IOUSBHostCISetupTransferData1bmRequestTypePhase                         = IOUSBBitRangePhase(0, 7),
+    IOUSBHostCISetupTransferData1bRequest                                   = IOUSBBitRange64(8, 15),
+    IOUSBHostCISetupTransferData1bRequestPhase                              = IOUSBBitRangePhase(8, 15),
+    IOUSBHostCISetupTransferData1wValue                                     = IOUSBBitRange64(16, 31),
+    IOUSBHostCISetupTransferData1wValuePhase                                = IOUSBBitRangePhase(16, 31),
+    IOUSBHostCISetupTransferData1wIndex                                     = IOUSBBitRange64(32, 47),
+    IOUSBHostCISetupTransferData1wIndexPhase                                = IOUSBBitRangePhase(32, 47),
+    IOUSBHostCISetupTransferData1wLength                                    = IOUSBBitRange64(48, 63),
+    IOUSBHostCISetupTransferData1wLengthPhase                               = IOUSBBitRangePhase(48, 63)
+};
+
+// NormalTransfer
+enum
+{
+    IOUSBHostCINormalTransferData0Length                                    = IOUSBBitRange(0, 27),
+    IOUSBHostCINormalTransferData0LengthPhase                               = IOUSBBitRangePhase(0, 27),
+};
+
+// IsochronousTransfer
+enum
+{
+    IOUSBHostCIIsochronousTransferControlFrameNumber                        = IOUSBBitRange(16, 23),
+    IOUSBHostCIIsochronousTransferControlFrameNumberPhase                   = IOUSBBitRangePhase(16, 23),
+    IOUSBHostCIIsochronousTransferControlASAP                               = IOUSBBit(24),
+    IOUSBHostCIIsochronousTransferData0Length                               = IOUSBHostCINormalTransferData0Length,
+    IOUSBHostCIIsochronousTransferData0LengthPhase                          = IOUSBHostCINormalTransferData0LengthPhase,
+};
+
+// TransferCompletion
+enum
+{
+    IOUSBHostCITransferCompletionMessageControlStatus                      = IOUSBHostCIMessageControlStatus,
+    IOUSBHostCITransferCompletionMessageControlStatusPhase                 = IOUSBHostCIMessageControlStatusPhase,
+    IOUSBHostCITransferCompletionMessageControlDeviceAddress               = IOUSBBitRange(16, 23),
+    IOUSBHostCITransferCompletionMessageControlDeviceAddressPhase          = IOUSBBitRangePhase(16, 23),
+    IOUSBHostCITransferCompletionMessageControlEndpointAddress             = IOUSBBitRange(24, 31),
+    IOUSBHostCITransferCompletionMessageControlEndpointAddressPhase        = IOUSBBitRangePhase(24, 31),
+    
+    IOUSBHostCITransferCompletionMessageData0TransferLength                = IOUSBBitRange(0, 27),
+    IOUSBHostCITransferCompletionMessageData0TransferLengthPhase           = IOUSBBitRangePhase(0, 27),
+    
+    IOUSBHostCITransferCompletionMessageData1TransferStructure             = IOUSBBitRange64(0, 63),
+    IOUSBHostCITransferCompletionMessageData1TransferStructurePhase        = IOUSBBitRangePhase(0, 63)
+};
+
+typedef enum
+{
+    IOUSBHostCIMessageTypeControllerCapabilities    = 0x0,
+    IOUSBHostCIMessageTypePortCapabilities,
+    
+    IOUSBHostCIMessageTypePortEvent                 = 0x8,
+    IOUSBHostCIMessageTypeFrameNumberUpdate,
+    IOUSBHostCIMessageTypeFrameTimestampUpdate,
+
+    IOUSBHostCIMessageTypeCommandMin                = 0x10,
+    
+    IOUSBHostCIMessageTypeControllerPowerOn         = 0x10,
+    IOUSBHostCIMessageTypeControllerPowerOff,
+    IOUSBHostCIMessageTypeControllerStart,
+    IOUSBHostCIMessageTypeControllerPause,
+    IOUSBHostCIMessageTypeControllerFrameNumber,
+    
+    IOUSBHostCIMessageTypePortPowerOn               = 0x18,
+    IOUSBHostCIMessageTypePortPowerOff,
+    IOUSBHostCIMessageTypePortResume,
+    IOUSBHostCIMessageTypePortSuspend,
+    IOUSBHostCIMessageTypePortReset,
+    IOUSBHostCIMessageTypePortDisable,
+    IOUSBHostCIMessageTypePortStatus,
+    
+    IOUSBHostCIMessageTypeDeviceCreate              = 0x20,
+    IOUSBHostCIMessageTypeDeviceDestroy,
+    IOUSBHostCIMessageTypeDeviceStart,
+    IOUSBHostCIMessageTypeDevicePause,
+    IOUSBHostCIMessageTypeDeviceUpdate,
+    
+    IOUSBHostCIMessageTypeEndpointCreate            = 0x28,
+    IOUSBHostCIMessageTypeEndpointDestroy,
+    IOUSBHostCIMessageTypeEndpoint_reserved_,
+    IOUSBHostCIMessageTypeEndpointPause,
+    IOUSBHostCIMessageTypeEndpointUpdate,
+    IOUSBHostCIMessageTypeEndpointReset,
+    IOUSBHostCIMessageTypeEndpointSetNextTransfer,
+
+    IOUSBHostCIMessageTypeCommandMax                = 0x37,
+    
+    IOUSBHostCIMessageTypeSetupTransfer             = 0x38,
+    IOUSBHostCIMessageTypeNormalTransfer,
+    IOUSBHostCIMessageTypeStatusTransfer,
+    IOUSBHostCIMessageTypeIsochronousTransfer,
+    IOUSBHostCIMessageTypeLink,
+    IOUSBHostCIMessageTypeTransferComplete,
+} IOUSBHostCIMessageType;
+
+typedef enum
+{
+    IOUSBHostCIMessageStatusReserved               = 0, // Reserved, do not use this value
+    IOUSBHostCIMessageStatusSuccess,                    // The operation was successful
+    IOUSBHostCIMessageStatusOffline,                    // The request cannot be completed because the controller is unreachable
+    IOUSBHostCIMessageStatusNotPermitted,               // The request cannot be performed in the current state
+    IOUSBHostCIMessageStatusBadArgument,                // The request did not pass validation checks
+    IOUSBHostCIMessageStatusTimeout,                    // The request did not complete in the time expected
+    IOUSBHostCIMessageStatusNoResources,                // The request cannot be completed due to resource limitations
+    IOUSBHostCIMessageStatusEndpointStopped,            // The transfer generated an event due to an EndpointStop command, not due to a completed transfer
+    IOUSBHostCIMessageStatusProtocolError,              // The transfer completed due to a protocol error
+    IOUSBHostCIMessageStatusTransactionError,           // The transfer completed due to a USB transaction error
+    IOUSBHostCIMessageStatusOverrunError,               // The transfer completed due to a USB babble (overrun) error
+    IOUSBHostCIMessageStatusStallError,                 // The transfer completed due to a STALL handshake from the device
+    IOUSBHostCIMessageStatusMissedServiceError,         // The isochronous transfer was not able to be serviced in the specified frame number
+    IOUSBHostCIMessageStatusError                       // Unspecified error
+} IOUSBHostCIMessageStatus;
+
+typedef enum
+{
+     IOUSBHostCIDeviceSpeedNone         = kIOUSBHostConnectionSpeedNone,
+     IOUSBHostCIDeviceSpeedFull         = kIOUSBHostConnectionSpeedFull,
+     IOUSBHostCIDeviceSpeedLow          = kIOUSBHostConnectionSpeedLow,
+     IOUSBHostCIDeviceSpeedHigh         = kIOUSBHostConnectionSpeedHigh,
+     IOUSBHostCIDeviceSpeedSuper        = kIOUSBHostConnectionSpeedSuper,
+     IOUSBHostCIDeviceSpeedSuperPlus    = kIOUSBHostConnectionSpeedSuperPlus,
+     IOUSBHostCIDeviceSpeedSuperPlusBy2 = kIOUSBHostConnectionSpeedSuperPlusBy2
+} IOUSBHostCIDeviceSpeed;
+
+typedef enum
+{
+    IOUSBHostCIControllerStateOff       = 0,
+    IOUSBHostCIControllerStatePaused,
+    IOUSBHostCIControllerStateActive
+} IOUSBHostCIControllerState;
+
+typedef enum
+{
+    IOUSBHostCIPortStateOff             = 0,
+    IOUSBHostCIPortStatePowered,
+    IOUSBHostCIPortStateSuspended,
+    IOUSBHostCIPortStateActive
+} IOUSBHostCIPortState;
+
+typedef enum
+{
+    IOUSBHostCILinkStateU0              = 0,
+    IOUSBHostCILinkStateU1              = 1,
+    IOUSBHostCILinkStateU2              = 2,
+    IOUSBHostCILinkStateU3              = 3,
+    IOUSBHostCILinkStateDisabled        = 4,
+    IOUSBHostCILinkStateRxDetect        = 5,
+    IOUSBHostCILinkStateInactive        = 6,
+    IOUSBHostCILinkStatePolling         = 7,
+    IOUSBHostCILinkStateRecovery        = 8,
+    IOUSBHostCILinkStateReset           = 9,
+    IOUSBHostCILinkStateCompliance      = 10,
+    IOUSBHostCILinkStateTest            = 11,
+    IOUSBHostCILinkStateResume          = 15,
+    
+} IOUSBHostCILinkState;
+
+typedef enum
+{
+    IOUSBHostCIDeviceStateDestroyed = 0,
+    IOUSBHostCIDeviceStatePaused,
+    IOUSBHostCIDeviceStateActive
+} IOUSBHostCIDeviceState;
+
+typedef enum
+{
+    IOUSBHostCIEndpointStateDestroyed = 0,
+    IOUSBHostCIEndpointStateHalted,
+    IOUSBHostCIEndpointStatePaused,
+    IOUSBHostCIEndpointStateActive,
+} IOUSBHostCIEndpointState;
+
+typedef uint32_t IOUSBHostCIDoorbell;
+
+enum
+{
+    IOUSBHostCIDoorbellDeviceAddress               = IOUSBBitRange(0, 7),
+    IOUSBHostCIDoorbellDeviceAddressPhase          = IOUSBBitRangePhase(0, 7),
+    IOUSBHostCIDoorbellEndpointAddress             = IOUSBBitRange(8, 15),
+    IOUSBHostCIDoorbellEndpointAddressPhase        = IOUSBBitRangePhase(8, 15),
+    IOUSBHostCIDoorbellStreamID                    = IOUSBBitRange(16, 31),
+    IOUSBHostCIDoorbellStreamIDPhase               = IOUSBBitRangePhase(16, 31)
+};
+
+typedef uint32_t IOUSBHostCIPortStatus;
+
+enum
+{
+    IOUSBHostCIPortStatusPowered                    = IOUSBBit(0),
+    IOUSBHostCIPortStatusOvercurrent                = IOUSBBit(1),
+    IOUSBHostCIPortStatusConnected                  = IOUSBBit(2),
+    IOUSBHostCIPortStatusLinkState                  = IOUSBBitRange64(4, 7),
+    IOUSBHostCIPortStatusLinkStatePhase             = IOUSBBitRangePhase(4, 7),
+    IOUSBHostCIPortStatusSpeed                      = IOUSBBitRange64(8, 10),
+    IOUSBHostCIPortStatusSpeedPhase                 = IOUSBBitRangePhase(8, 10),
+    IOUSBHostCIPortStatusOvercurrentChange          = IOUSBBit(17),
+    IOUSBHostCIPortStatusConnectChange              = IOUSBBit(18),
+    IOUSBHostCIPortStatusLinkStateChange            = IOUSBBit(20),
+    
+    IOUSBHostCIPortStatusChangeMask = IOUSBHostCIPortStatusLinkStateChange | IOUSBHostCIPortStatusConnectChange | IOUSBHostCIPortStatusOvercurrentChange,
+};
+
+#pragma pack(pop)
+
+#endif /* IOUSBHostControllerInterfaceDefinitions_h */

```