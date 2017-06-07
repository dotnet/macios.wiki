#IMServicePlugIn.framework
## not bound
``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInChatRoomSupport.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInChatRoomSupport.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInChatRoomSupport.h	2016-08-23 23:20:18.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInChatRoomSupport.h	2017-05-22 02:05:27.000000000 -0400
@@ -49,7 +49,7 @@
                 
     @param      roomName  The name of the room which the user wishes to join.
 */
-- (oneway void) joinChatRoom:(NSString *)roomName;
+- (oneway void) joinChatRoom:(NSString *)roomName NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -63,7 +63,7 @@
 
     @param      roomName  The name of the room which the user wishes to leave.
 */
-- (oneway void) leaveChatRoom:(NSString *)roomName;
+- (oneway void) leaveChatRoom:(NSString *)roomName NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -76,7 +76,7 @@
     @param      roomName  The name of the room which the user wishes to leave
     @param      message   The invitation message
 */
-- (oneway void) inviteHandles:(NSArray *)handles toChatRoom:(NSString *)roomName withMessage:(IMServicePlugInMessage *)message;
+- (oneway void) inviteHandles:(NSArray *)handles toChatRoom:(NSString *)roomName withMessage:(IMServicePlugInMessage *)message NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -98,7 +98,7 @@
     @param      message  The message to send.
     @param      roomName The recipient chat room.
 */
-- (oneway void) sendMessage:(IMServicePlugInMessage *)message toChatRoom:(NSString *)roomName;
+- (oneway void) sendMessage:(IMServicePlugInMessage *)message toChatRoom:(NSString *)roomName NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -112,7 +112,7 @@
 
     @param      roomName  The name of the room which the user has declined.
 */
-- (oneway void) declineChatRoomInvitation:(NSString *)roomName;
+- (oneway void) declineChatRoomInvitation:(NSString *)roomName NS_DEPRECATED_MAC(10_7, 10_13);
 
 @end
 
@@ -136,7 +136,7 @@
     @param      roomName   The name of the chat room.
     @param      handle     The handle of the inviter.
 */
-- (oneway void) plugInDidReceiveInvitation:(IMServicePlugInMessage *)invitation forChatRoom:(NSString *)roomName fromHandle:(NSString *)handle;
+- (oneway void) plugInDidReceiveInvitation:(IMServicePlugInMessage *)invitation forChatRoom:(NSString *)roomName fromHandle:(NSString *)handle NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -152,7 +152,7 @@
     @param      roomName   The name of the chat room.
     @param      handle     The sender of the message.
 */
-- (oneway void) plugInDidReceiveMessage:(IMServicePlugInMessage *)message forChatRoom:(NSString *)roomName fromHandle:(NSString *)handle;
+- (oneway void) plugInDidReceiveMessage:(IMServicePlugInMessage *)message forChatRoom:(NSString *)roomName fromHandle:(NSString *)handle NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -168,7 +168,7 @@
     @param      notice    An informational message to be displayed.
     @param      roomName  The name of the chat room.
 */
-- (oneway void) plugInDidReceiveNotice:(NSString *)notice forChatRoom:(NSString *)roomName;
+- (oneway void) plugInDidReceiveNotice:(NSString *)notice forChatRoom:(NSString *)roomName NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -184,7 +184,7 @@
     @param      roomName   The name of the chat room.
     @param      error      An error, if one occurred during message delivery.
 */
-- (oneway void) plugInDidSendMessage:(IMServicePlugInMessage *)message toChatRoom:(NSString *)roomName error:(NSError *)error;
+- (oneway void) plugInDidSendMessage:(IMServicePlugInMessage *)message toChatRoom:(NSString *)roomName error:(NSError *)error NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -198,7 +198,7 @@
 
     @param      roomName   The name of the chat room
 */
-- (oneway void) plugInDidJoinChatRoom:(NSString *)roomName;
+- (oneway void) plugInDidJoinChatRoom:(NSString *)roomName NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -215,7 +215,7 @@
     @param      error      An error, if any, which caused the user to be removed from the chat room,
                            or prevented the user from joining the chat room.
 */
-- (oneway void) plugInDidLeaveChatRoom:(NSString *)roomName error:(NSError *)error;
+- (oneway void) plugInDidLeaveChatRoom:(NSString *)roomName error:(NSError *)error NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -230,7 +230,7 @@
     @param      handles   An NSArray of NSString objects, corresponding to the handles which joined the room.
     @param      roomName  The name of the chat room.
 */
-- (oneway void) handles:(NSArray *)handles didJoinChatRoom:(NSString *)roomName;
+- (oneway void) handles:(NSArray *)handles didJoinChatRoom:(NSString *)roomName NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -242,7 +242,7 @@
     @param      handles   An NSArray of NSString objects, corresponding to the handles which left the room.
     @param      roomName  The name of the chat room.
 */
-- (oneway void) handles:(NSArray *)handles didLeaveChatRoom:(NSString *)roomName;
+- (oneway void) handles:(NSArray *)handles didLeaveChatRoom:(NSString *)roomName NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInFileTransfer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInFileTransfer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInFileTransfer.h	2016-08-23 23:20:18.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInFileTransfer.h	2017-05-22 02:05:27.000000000 -0400
@@ -11,43 +11,46 @@
 
 typedef struct _IMServicePlugInFileTransferInternal IMServicePlugInFileTransferInternal;
 
+NS_CLASS_DEPRECATED_MAC(10_7, 10_13)
 @interface IMServicePlugInFileTransfer : NSObject {
     IMServicePlugInFileTransferInternal *_internal;
 }
 
 + (id) fileTransferWithPath: (NSString *) path
                        type: (NSString *) type 
-                 totalBytes: (uint64_t) totalBytes;
+                 totalBytes: (uint64_t) totalBytes NS_DEPRECATED_MAC(10_7, 10_13);
  
 - (id) initWithPath: (NSString *) path
                type: (NSString *) type
-         totalBytes: (uint64_t) totalBytes;
+         totalBytes: (uint64_t) totalBytes NS_DEPRECATED_MAC(10_7, 10_13);
 
-@property (readonly) NSString *guid;
+@property (readonly) NSString *guid NS_DEPRECATED_MAC(10_7, 10_13);
 
-@property (readonly) NSString *path;
-@property (readonly) NSString *type;
-@property (readonly) uint64_t transferredBytes;
-@property (readonly) uint64_t totalBytes;
+@property (readonly) NSString *path NS_DEPRECATED_MAC(10_7, 10_13);
+@property (readonly) NSString *type NS_DEPRECATED_MAC(10_7, 10_13);
+@property (readonly) uint64_t transferredBytes NS_DEPRECATED_MAC(10_7, 10_13);
+@property (readonly) uint64_t totalBytes NS_DEPRECATED_MAC(10_7, 10_13);
 
-@property (readonly) IMServicePlugInFileTransferSession *session;
+@property (readonly) IMServicePlugInFileTransferSession *session NS_DEPRECATED_MAC(10_7, 10_13);
 
 @end
 
 
+NS_CLASS_DEPRECATED_MAC(10_7, 10_13)
 @interface IMServicePlugInOutgoingFileTransfer : IMServicePlugInFileTransfer
 
-- (void) resetInputStream;
+- (void) resetInputStream NS_DEPRECATED_MAC(10_7, 10_13);
 
-@property (readonly) NSInputStream *inputStream;
+@property (readonly) NSInputStream *inputStream NS_DEPRECATED_MAC(10_7, 10_13);
 
 @end
 
 
+NS_CLASS_DEPRECATED_MAC(10_7, 10_13)
 @interface IMServicePlugInIncomingFileTransfer : IMServicePlugInFileTransfer
 
-- (void) resetOutputStream;
+- (void) resetOutputStream NS_DEPRECATED_MAC(10_7, 10_13);
 
-@property (readonly) NSOutputStream *outputStream;
+@property (readonly) NSOutputStream *outputStream NS_DEPRECATED_MAC(10_7, 10_13);
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInFileTransferSession.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInFileTransferSession.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInFileTransferSession.h	2016-08-23 23:20:18.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInFileTransferSession.h	2017-05-22 02:05:27.000000000 -0400
@@ -13,30 +13,33 @@
 
 typedef struct _IMServicePlugInFileTransferSessionInternal IMServicePlugInFileTransferSessionInternal;
 
+NS_CLASS_DEPRECATED_MAC(10_7, 10_13)
 @interface IMServicePlugInFileTransferSession : NSObject {
     IMServicePlugInFileTransferSessionInternal *_internal;
 }
 
-@property (readonly) NSString *guid;
-@property (readonly) NSString *containerName;
+@property (readonly) NSString *guid NS_DEPRECATED_MAC(10_7, 10_13);
+@property (readonly) NSString *containerName NS_DEPRECATED_MAC(10_7, 10_13);;
 
 @end
 
 
+NS_CLASS_DEPRECATED_MAC(10_7, 10_13)
 @interface IMServicePlugInOutgoingFileTransferSession : IMServicePlugInFileTransferSession
 
-@property (readonly) NSArray *outgoingFileTransfers;
-- (IMServicePlugInOutgoingFileTransfer *) outgoingFileTransferForPath:(NSString *)path;
+@property (readonly) NSArray *outgoingFileTransfers NS_DEPRECATED_MAC(10_7, 10_13);;
+- (IMServicePlugInOutgoingFileTransfer *) outgoingFileTransferForPath:(NSString *)path NS_DEPRECATED_MAC(10_7, 10_13);;
 
 @end
 
 
+NS_CLASS_DEPRECATED_MAC(10_7, 10_13)
 @interface IMServicePlugInIncomingFileTransferSession : IMServicePlugInFileTransferSession
 
-- (void) setContainerName:(NSString *)containerName;
-- (void) addIncomingFileTransfer:(IMServicePlugInIncomingFileTransfer *)fileTransfer;
+- (void) setContainerName:(NSString *)containerName NS_DEPRECATED_MAC(10_7, 10_13);;
+- (void) addIncomingFileTransfer:(IMServicePlugInIncomingFileTransfer *)fileTransfer NS_DEPRECATED_MAC(10_7, 10_13);;
 
-- (NSArray *) incomingFileTransfers;
-- (IMServicePlugInIncomingFileTransfer *) incomingFileTransferForPath:(NSString *)path;
+- (NSArray *) incomingFileTransfers NS_DEPRECATED_MAC(10_7, 10_13);;
+- (IMServicePlugInIncomingFileTransfer *) incomingFileTransferForPath:(NSString *)path NS_DEPRECATED_MAC(10_7, 10_13);;
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInFileTransferSessionSupport.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInFileTransferSessionSupport.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInFileTransferSessionSupport.h	2016-08-23 23:20:18.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInFileTransferSessionSupport.h	2017-05-22 02:05:27.000000000 -0400
@@ -66,10 +66,10 @@
 */
 @protocol IMServicePlugInFileTransferSessionSupport
 
-- (oneway void) startOutgoingFileTransferSession:(IMServicePlugInOutgoingFileTransferSession *)session toHandle:(NSString *)handle;
+- (oneway void) startOutgoingFileTransferSession:(IMServicePlugInOutgoingFileTransferSession *)session toHandle:(NSString *)handle NS_DEPRECATED_MAC(10_7, 10_13);;
 
-- (oneway void) acceptIncomingFileTransferSession:(IMServicePlugInIncomingFileTransferSession *)session;
-- (oneway void) cancelFileTransferSession:(IMServicePlugInFileTransferSession *)session;
+- (oneway void) acceptIncomingFileTransferSession:(IMServicePlugInIncomingFileTransferSession *)session NS_DEPRECATED_MAC(10_7, 10_13);;
+- (oneway void) cancelFileTransferSession:(IMServicePlugInFileTransferSession *)session NS_DEPRECATED_MAC(10_7, 10_13);;
 
 @end
 
@@ -79,11 +79,11 @@
 #pragma mark -
 
 @protocol IMServiceApplicationFileTransferSessionSupport <IMServiceApplication>
-- (oneway void) plugInDidReceiveIncomingFileTransferSession:(IMServicePlugInIncomingFileTransferSession *)session fromHandle:(NSString *)handle;
+- (oneway void) plugInDidReceiveIncomingFileTransferSession:(IMServicePlugInIncomingFileTransferSession *)session fromHandle:(NSString *)handle NS_DEPRECATED_MAC(10_7, 10_13);;
 
-- (oneway void) plugInDidAcceptOutgoingFileTransferSession:(IMServicePlugInOutgoingFileTransferSession *)session;
+- (oneway void) plugInDidAcceptOutgoingFileTransferSession:(IMServicePlugInOutgoingFileTransferSession *)session NS_DEPRECATED_MAC(10_7, 10_13);;
 
-- (oneway void) plugInDidFinishFileTransferSession:(IMServicePlugInFileTransferSession *)session error:(NSError *)error;
+- (oneway void) plugInDidFinishFileTransferSession:(IMServicePlugInFileTransferSession *)session error:(NSError *)error NS_DEPRECATED_MAC(10_7, 10_13);;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInGroupListSupport.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInGroupListSupport.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInGroupListSupport.h	2016-05-03 18:21:23.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInGroupListSupport.h	2017-05-22 02:05:27.000000000 -0400
@@ -42,7 +42,7 @@
                 are still pending, -plugInDidUpdateGroupList:error: should not be
                 called until they finish.
 */
-- (oneway void) requestGroupList;
+- (oneway void) requestGroupList NS_DEPRECATED_MAC(10_7, 10_13);
 
 @end
 
@@ -72,7 +72,7 @@
     @param      groupNames  An array of NSString objects, corresponding to the
                             names of the added groups
 */
-- (oneway void) addGroups:(NSArray *)groupNames;
+- (oneway void) addGroups:(NSArray *)groupNames NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -84,7 +84,7 @@
     @param      groupNames  An array of NSString objects, corresponding to the
                             names of the removed groups
 */
-- (oneway void) removeGroups:(NSArray *)groupNames;
+- (oneway void) removeGroups:(NSArray *)groupNames NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -95,7 +95,7 @@
     @param      oldGroupName  The former name of the group
     @param      newGroupName  The new name of the group
 */
-- (oneway void) renameGroup:(NSString *)oldGroupName toGroup:(NSString *)newGroupName;
+- (oneway void) renameGroup:(NSString *)oldGroupName toGroup:(NSString *)newGroupName NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -111,7 +111,7 @@
     @param      handles    The added handles
     @param      groupName  The name of the group
 */
-- (oneway void) addHandles:(NSArray *)handles toGroup:(NSString *)groupName;
+- (oneway void) addHandles:(NSArray *)handles toGroup:(NSString *)groupName NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -127,7 +127,7 @@
     @param      handles    The removed handles
     @param      groupName  The name of the group
 */
-- (oneway void) removeHandles:(NSArray *)handles fromGroup:(NSString *)groupName;
+- (oneway void) removeHandles:(NSArray *)handles fromGroup:(NSString *)groupName NS_DEPRECATED_MAC(10_7, 10_13);
 
 @end
 
@@ -166,7 +166,7 @@
     @param      handles    An NSArray of NSStrings, corresponding to handles in the new order
     @param      groupName  The containing group
 */
-- (oneway void) reorderHandles:(NSArray *)handles inGroup:(NSString *)groupName;
+- (oneway void) reorderHandles:(NSArray *)handles inGroup:(NSString *)groupName NS_DEPRECATED_MAC(10_7, 10_13);
 
 @end
 
@@ -199,7 +199,7 @@
 
     @param      handle     The handle from which to request authorization
 */
-- (oneway void) sendAuthorizationRequestToHandle:(NSString *)handle;
+- (oneway void) sendAuthorizationRequestToHandle:(NSString *)handle NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -210,7 +210,7 @@
 
     @param      handle     The handle to authorize
 */
-- (oneway void) acceptAuthorizationRequestFromHandle:(NSString *)handle;
+- (oneway void) acceptAuthorizationRequestFromHandle:(NSString *)handle NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -221,7 +221,7 @@
 
     @param      handle     The handle to not authorize
 */
-- (oneway void) declineAuthorizationRequestFromHandle:(NSString *)handle;
+- (oneway void) declineAuthorizationRequestFromHandle:(NSString *)handle NS_DEPRECATED_MAC(10_7, 10_13);
 
 @end
 
@@ -269,7 +269,7 @@
     @param      handle      The handle to fetch
     @param      identifier  A unqiue handle picture identifier
 */
-- (oneway void) requestPictureForHandle:(NSString *)handle withIdentifier:(NSString *)identifier;
+- (oneway void) requestPictureForHandle:(NSString *)handle withIdentifier:(NSString *)identifier NS_DEPRECATED_MAC(10_7, 10_13);
 
 @end
 
@@ -316,7 +316,7 @@
                 
     @param      error   An error for any requested group list modification operation, if one occurred
 */
-- (oneway void) plugInDidUpdateGroupList:(NSArray *)groups error:(NSError *)error;
+- (oneway void) plugInDidUpdateGroupList:(NSArray *)groups error:(NSError *)error NS_DEPRECATED_MAC(10_7, 10_13);
 
 @end
 
@@ -349,7 +349,7 @@
 
 	@param      handle   The handle requesting authorization
 */
-- (oneway void) plugInDidReceiveAuthorizationRequestFromHandle:(NSString *)handle;
+- (oneway void) plugInDidReceiveAuthorizationRequestFromHandle:(NSString *)handle NS_DEPRECATED_MAC(10_7, 10_13);
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInInstantMessageSupport.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInInstantMessageSupport.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInInstantMessageSupport.h	2016-05-03 18:21:23.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInInstantMessageSupport.h	2017-05-22 02:05:27.000000000 -0400
@@ -42,7 +42,7 @@
 
     @param      handle  The handle to which the user has started typing.
 */
-- (oneway void) userDidStartTypingToHandle:(NSString *)handle;
+- (oneway void) userDidStartTypingToHandle:(NSString *)handle NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -53,7 +53,7 @@
 
     @param      handle  The handle to which the user started typing, but then cleared the input line.
 */
-- (oneway void) userDidStopTypingToHandle:(NSString *)handle;
+- (oneway void) userDidStopTypingToHandle:(NSString *)handle NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -72,7 +72,7 @@
     @param      message  The message to send
     @param      handle   The receipient of the message
 */
-- (oneway void) sendMessage:(IMServicePlugInMessage *)message toHandle:(NSString *)handle;
+- (oneway void) sendMessage:(IMServicePlugInMessage *)message toHandle:(NSString *)handle NS_DEPRECATED_MAC(10_7, 10_13);
 
 @end
 
@@ -107,7 +107,7 @@
 
     @param      handle   The handle that started typing
 */
-- (oneway void) handleDidStartTyping:(NSString *)handle;
+- (oneway void) handleDidStartTyping:(NSString *)handle NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -118,7 +118,7 @@
 
     @param      handle   The handle that stopped typing
 */
-- (oneway void) handleDidStopTyping:(NSString *)handle;
+- (oneway void) handleDidStopTyping:(NSString *)handle NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -132,7 +132,7 @@
     @param      message  The incoming message
     @param      handle   The sender of the message
 */
-- (oneway void) plugInDidReceiveMessage:(IMServicePlugInMessage *)message fromHandle:(NSString *)handle;
+- (oneway void) plugInDidReceiveMessage:(IMServicePlugInMessage *)message fromHandle:(NSString *)handle NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -151,6 +151,6 @@
     @param      handle   The sender of the message
     @param      error    An error that occurred during message delivery
 */
-- (oneway void) plugInDidSendMessage:(IMServicePlugInMessage *)message toHandle:(NSString *)handle error:(NSError *)error;
+- (oneway void) plugInDidSendMessage:(IMServicePlugInMessage *)message toHandle:(NSString *)handle error:(NSError *)error NS_DEPRECATED_MAC(10_7, 10_13);
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInMessage.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInMessage.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInMessage.h	2016-08-23 23:20:18.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInMessage.h	2017-05-22 02:05:27.000000000 -0400
@@ -10,18 +10,19 @@
 
 typedef struct _IMServicePlugInMessageInternal IMServicePlugInMessageInternal;
 
+NS_CLASS_DEPRECATED_MAC(10_7, 10_13)
 @interface IMServicePlugInMessage : NSObject <NSCoding, NSCopying> {
     IMServicePlugInMessageInternal *_internal;
 }
 
-+ (id) servicePlugInMessageWithContent:(NSAttributedString*)content;
-- (id) initWithContent:(NSAttributedString*)content;
++ (id) servicePlugInMessageWithContent:(NSAttributedString*)content NS_DEPRECATED_MAC(10_7, 10_13);
+- (id) initWithContent:(NSAttributedString*)content NS_DEPRECATED_MAC(10_7, 10_13);
 
-+ (id) servicePlugInMessageWithContent:(NSAttributedString*)content date:(NSDate *)date;
-- (id) initWithContent:(NSAttributedString*)content date:(NSDate *)date;
++ (id) servicePlugInMessageWithContent:(NSAttributedString*)content date:(NSDate *)date NS_DEPRECATED_MAC(10_7, 10_13);
+- (id) initWithContent:(NSAttributedString*)content date:(NSDate *)date NS_DEPRECATED_MAC(10_7, 10_13);
 
-@property (readonly) NSString *guid;
-@property (nonatomic, copy) NSAttributedString *content;
-@property (nonatomic, copy) NSDate *date;
+@property (readonly) NSString *guid NS_DEPRECATED_MAC(10_7, 10_13);
+@property (nonatomic, copy) NSAttributedString *content NS_DEPRECATED_MAC(10_7, 10_13);
+@property (nonatomic, copy) NSDate *date NS_DEPRECATED_MAC(10_7, 10_13);
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInPresenceSupport.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInPresenceSupport.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInPresenceSupport.h	2016-08-23 23:20:18.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInPresenceSupport.h	2017-05-22 02:05:27.000000000 -0400
@@ -44,6 +44,6 @@
                 IMSessionPropertyIdleDate       - the time of the last user activity
                 IMSessionPropertyIsInvisible    - If YES, the user wishes to appear offline to other users
 */
-- (oneway void) updateSessionProperties:(NSDictionary *)properties;
+- (oneway void) updateSessionProperties:(NSDictionary *)properties NS_DEPRECATED_MAC(10_7, 10_13);
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInProtocols.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInProtocols.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInProtocols.h	2016-05-03 18:21:23.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInProtocols.h	2017-05-22 02:05:27.000000000 -0400
@@ -36,7 +36,7 @@
     @param      serviceApplication  Your service application interface, used
                 to communicate upwards to Messages.
 */
-- (id) initWithServiceApplication:(id<IMServiceApplication>)serviceApplication;
+- (id) initWithServiceApplication:(id<IMServiceApplication>)serviceApplication NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -54,7 +54,7 @@
                 IMPasswordAccountSetting       NSString - the password
                 IMUsesSSLAccountSetting        NSNumber - (YES = use SSL, NO = do not use SSL)
 */
-- (oneway void) updateAccountSettings:(NSDictionary *)accountSettings;
+- (oneway void) updateAccountSettings:(NSDictionary *)accountSettings NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -66,7 +66,7 @@
                 Messages will show your service in the "Connecting" state until
                 -plugInDidLogIn is called on the service application.
 */
-- (oneway void) login;
+- (oneway void) login NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -78,7 +78,7 @@
                 Messages will show your service in the "Disconnecting" state until
                 -plugInDidLogOutWithError: is called on the service application.
 */
-- (oneway void) logout;
+- (oneway void) logout NS_DEPRECATED_MAC(10_7, 10_13);
 
 @end
 
@@ -104,7 +104,7 @@
     @discussion When the IMServicePlugIn instance calls this method on the service application, Messages
                 changes the connection state from "Connecting" to "Connected"
 */
-- (oneway void) plugInDidLogIn;
+- (oneway void) plugInDidLogIn NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -119,7 +119,7 @@
                            IMAccountSettingServerHost associated with the account becomes reachable.
                            reconnect should only be set to YES when a network error causes a log out.
 */
-- (oneway void) plugInDidLogOutWithError:(NSError *)error reconnect:(BOOL)reconnect;
+- (oneway void) plugInDidLogOutWithError:(NSError *)error reconnect:(BOOL)reconnect NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -129,7 +129,7 @@
                  the login process, Messages will re-request the user name and password. It will then call
                  updateAccountSettings: with the new settings or logout if the user cancels.
 */
-- (oneway void) plugInDidFailToAuthenticate;
+- (oneway void) plugInDidFailToAuthenticate NS_DEPRECATED_MAC(10_7, 10_13);
 
 
 /*!
@@ -162,7 +162,7 @@
                         IMHandlePropertyPictureIdentifier - A unique identifier for the handle's picture
                         IMHandlePropertyCapabilities      - The capabilities of the handle                
 */
-- (oneway void) plugInDidUpdateProperties:(NSDictionary *)changes ofHandle:(NSString *)handle;
+- (oneway void) plugInDidUpdateProperties:(NSDictionary *)changes ofHandle:(NSString *)handle NS_DEPRECATED_MAC(10_7, 10_13);
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInTypes.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInTypes.h	2016-08-23 23:20:18.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IMServicePlugIn.framework/Headers/IMServicePlugInTypes.h	2017-05-22 02:05:27.000000000 -0400
@@ -26,11 +26,11 @@
     Used by:
         -[id<IMServicePlugIn> updateAccountSettings:]
 */
-IMSERVICEPLUGIN_EXTERN NSString * const IMAccountSettingServerHost;     // NSString - the server hostname
-IMSERVICEPLUGIN_EXTERN NSString * const IMAccountSettingServerPort;     // NSNumber - the server port number
-IMSERVICEPLUGIN_EXTERN NSString * const IMAccountSettingLoginHandle;    // NSString - the login handle to use
-IMSERVICEPLUGIN_EXTERN NSString * const IMAccountSettingPassword;       // NSString - the password
-IMSERVICEPLUGIN_EXTERN NSString * const IMAccountSettingUsesSSL;        // NSNumber - (YES = use SSL, NO = do not use SSL)
+IMSERVICEPLUGIN_EXTERN NSString * const IMAccountSettingServerHost NS_DEPRECATED_MAC(10_7, 10_13);  // NSString - the server hostname
+IMSERVICEPLUGIN_EXTERN NSString * const IMAccountSettingServerPort NS_DEPRECATED_MAC(10_7, 10_13);  // NSNumber - the server port number
+IMSERVICEPLUGIN_EXTERN NSString * const IMAccountSettingLoginHandle NS_DEPRECATED_MAC(10_7, 10_13); // NSString - the login handle to use
+IMSERVICEPLUGIN_EXTERN NSString * const IMAccountSettingPassword NS_DEPRECATED_MAC(10_7, 10_13);    // NSString - the password
+IMSERVICEPLUGIN_EXTERN NSString * const IMAccountSettingUsesSSL NS_DEPRECATED_MAC(10_7, 10_13);     // NSNumber - (YES = use SSL, NO = do not use SSL)
 
 
 #pragma mark -
@@ -43,13 +43,13 @@
 typedef NS_ENUM(NSInteger, IMSessionAvailability) {
     IMSessionAvailabilityAway,
     IMSessionAvailabilityAvailable
-};
+} NS_ENUM_DEPRECATED_MAC(10_7, 10_13);
 
-IMSERVICEPLUGIN_EXTERN NSString * const IMSessionPropertyAvailability;      // NSNumber of IMSessionAvailabilityStatus
-IMSERVICEPLUGIN_EXTERN NSString * const IMSessionPropertyStatusMessage;     // NSString  - Current status message as plaintext NSString
-IMSERVICEPLUGIN_EXTERN NSString * const IMSessionPropertyPictureData;       // NSData    - Image that should be used for the users icon. 
-IMSERVICEPLUGIN_EXTERN NSString * const IMSessionPropertyIdleDate;          // NSDate    - the time of the last user activity
-IMSERVICEPLUGIN_EXTERN NSString * const IMSessionPropertyIsInvisible;       // NSNumber  - If YES, the user wishes to appear offline to other users.
+IMSERVICEPLUGIN_EXTERN NSString * const IMSessionPropertyAvailability NS_DEPRECATED_MAC(10_7, 10_13);   // NSNumber of IMSessionAvailabilityStatus
+IMSERVICEPLUGIN_EXTERN NSString * const IMSessionPropertyStatusMessage NS_DEPRECATED_MAC(10_7, 10_13);  // NSString  - Current status message as plaintext NSString
+IMSERVICEPLUGIN_EXTERN NSString * const IMSessionPropertyPictureData NS_DEPRECATED_MAC(10_7, 10_13);    // NSData    - Image that should be used for the users icon.
+IMSERVICEPLUGIN_EXTERN NSString * const IMSessionPropertyIdleDate NS_DEPRECATED_MAC(10_7, 10_13);       // NSDate    - the time of the last user activity
+IMSERVICEPLUGIN_EXTERN NSString * const IMSessionPropertyIsInvisible NS_DEPRECATED_MAC(10_7, 10_13);    // NSNumber  - If YES, the user wishes to appear offline to other users.
 
 #pragma mark -
 #pragma mark Group List Types
@@ -60,14 +60,14 @@
     IMGroupListCanAddNewMembers  = (1 << 2),
     IMGroupListCanRemoveMembers  = (1 << 3),
     IMGroupListCanReorderMembers = (1 << 4)
-};
+} NS_ENUM_DEPRECATED_MAC(10_7, 10_13);
 
 /* Use IMGroupListDefaultGroup for IMGroupListNameKey for ungrouped handles */
-IMSERVICEPLUGIN_EXTERN NSString * const IMGroupListDefaultGroup;
+IMSERVICEPLUGIN_EXTERN NSString * const IMGroupListDefaultGroup NS_DEPRECATED_MAC(10_7, 10_13);
 
-IMSERVICEPLUGIN_EXTERN NSString * const IMGroupListNameKey;                 // NSString - the name of the group
-IMSERVICEPLUGIN_EXTERN NSString * const IMGroupListPermissionsKey;          // NSNumber - the permissions for the group
-IMSERVICEPLUGIN_EXTERN NSString * const IMGroupListHandlesKey;              // NSArray of NSStrings - the members in the group
+IMSERVICEPLUGIN_EXTERN NSString * const IMGroupListNameKey NS_DEPRECATED_MAC(10_7, 10_13);          // NSString - the name of the group
+IMSERVICEPLUGIN_EXTERN NSString * const IMGroupListPermissionsKey NS_DEPRECATED_MAC(10_7, 10_13);   // NSNumber - the permissions for the group
+IMSERVICEPLUGIN_EXTERN NSString * const IMGroupListHandlesKey NS_DEPRECATED_MAC(10_7, 10_13);       // NSArray of NSStrings - the members in the group
 
 
 #pragma mark -
@@ -81,32 +81,32 @@
     IMHandleAvailabilityOffline   = -1,
     IMHandleAvailabilityAway      =  0,
     IMHandleAvailabilityAvailable =  1
-};
+} NS_ENUM_DEPRECATED_MAC(10_7, 10_13);
 
 typedef NS_ENUM(NSInteger, IMHandleAuthorizationStatus) {
     IMHandleAuthorizationStatusAccepted = 0,  // An outgoing authorization request was accepted.  You are now able to see the handle's online status
     IMHandleAuthorizationStatusPending  = 1,  // An outgoing authorization request has been sent to the handle.  "Waiting for authorization"
     IMHandleAuthorizationStatusDeclined = 2   // An outgoing authorization request was declined.                 "Not Authorized"
-};
+} NS_ENUM_DEPRECATED_MAC(10_7, 10_13);
 
 
-IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyAvailability;          // NSNumber of IMHandleAvailability
-IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyStatusMessage;         // NSString  - Current status message as plaintext NSString
-IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyAuthorizationStatus;   // NSNumber of IMHandleAuthorizationStatus
-IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyIdleDate;              // NSDate    - If the user is idle, the time of the last user activity.  Use [NSDate distantPast] if the exact time is not known
-IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyAlias;                 // NSString  - A "prettier" version of the handle, if available
-IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyFirstName;             // NSString  - The first name (given name) of a handle
-IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyLastName;              // NSString  - The last name (family name) of a handle
-IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyEmailAddress;          // NSString  - The e-mail address for a handle
-IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyPictureIdentifier;     // NSString  - A unique identifier for the handle's picture 
-IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyPictureData;           // NSData    - The handle's picture data. Include only in response to a -requestPictureForHandle:withIdentifier: request
-
-IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyCapabilities;                // NSArray of the following NSStrings:
-IMSERVICEPLUGIN_EXTERN NSString * const     IMHandleCapabilityMessaging;             //      If present, the handle can send and receive instant messages
-IMSERVICEPLUGIN_EXTERN NSString * const     IMHandleCapabilityOfflineMessaging;      //      If present, the handle can receive instant messages when offline
-IMSERVICEPLUGIN_EXTERN NSString * const     IMHandleCapabilityChatRoom;              //      If present, the handle can join chat rooms
-IMSERVICEPLUGIN_EXTERN NSString * const     IMHandleCapabilityHandlePicture;         //      If present, the handle can have a handle picture
-IMSERVICEPLUGIN_EXTERN NSString * const     IMHandleCapabilityFileTransfer;          //      If present, the handle can send and receive files
+IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyAvailability NS_DEPRECATED_MAC(10_7, 10_13);        // NSNumber of IMHandleAvailability
+IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyStatusMessage NS_DEPRECATED_MAC(10_7, 10_13);       // NSString  - Current status message as plaintext NSString
+IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyAuthorizationStatus NS_DEPRECATED_MAC(10_7, 10_13); // NSNumber of IMHandleAuthorizationStatus
+IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyIdleDate NS_DEPRECATED_MAC(10_7, 10_13);            // NSDate    - If the user is idle, the time of the last user activity.  Use [NSDate distantPast] if the exact time is not known
+IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyAlias NS_DEPRECATED_MAC(10_7, 10_13);               // NSString  - A "prettier" version of the handle, if available
+IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyFirstName NS_DEPRECATED_MAC(10_7, 10_13);           // NSString  - The first name (given name) of a handle
+IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyLastName NS_DEPRECATED_MAC(10_7, 10_13);            // NSString  - The last name (family name) of a handle
+IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyEmailAddress NS_DEPRECATED_MAC(10_7, 10_13);        // NSString  - The e-mail address for a handle
+IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyPictureIdentifier NS_DEPRECATED_MAC(10_7, 10_13);   // NSString  - A unique identifier for the handle's picture
+IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyPictureData NS_DEPRECATED_MAC(10_7, 10_13);         // NSData    - The handle's picture data. Include only in response to a -requestPictureForHandle:withIdentifier: request
+
+IMSERVICEPLUGIN_EXTERN NSString * const IMHandlePropertyCapabilities NS_DEPRECATED_MAC(10_7, 10_13);            // NSArray of the following NSStrings:
+IMSERVICEPLUGIN_EXTERN NSString * const     IMHandleCapabilityMessaging NS_DEPRECATED_MAC(10_7, 10_13);         //      If present, the handle can send and receive instant messages
+IMSERVICEPLUGIN_EXTERN NSString * const     IMHandleCapabilityOfflineMessaging NS_DEPRECATED_MAC(10_7, 10_13);  //      If present, the handle can receive instant messages when offline
+IMSERVICEPLUGIN_EXTERN NSString * const     IMHandleCapabilityChatRoom NS_DEPRECATED_MAC(10_7, 10_13);          //      If present, the handle can join chat rooms
+IMSERVICEPLUGIN_EXTERN NSString * const     IMHandleCapabilityHandlePicture NS_DEPRECATED_MAC(10_7, 10_13);     //      If present, the handle can have a handle picture
+IMSERVICEPLUGIN_EXTERN NSString * const     IMHandleCapabilityFileTransfer NS_DEPRECATED_MAC(10_7, 10_13);      //      If present, the handle can send and receive files
 
 
 #pragma mark -
@@ -115,18 +115,18 @@
 //  Used by:
 //    -[IMServicePlugInMessage content]
 
-IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeFontFamily;                 // NSString
-IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeFontSize;                   // NSNumber
-IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeItalic;                     // NSNumber  (YES = italic,    NO = normal)
-IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeBold;                       // NSNumber  (YES = bold,      NO = normal)
-IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeUnderline;                  // NSNumber  (YES = underline, NO = normal)
-IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeStrikethrough;              // NSNumber  (YES = strikethrough, NO = normal)
-IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeLink;                       // NSURL
-IMSERVICEPLUGIN_EXTERN NSString * const IMAttributePreformatted;               // NSNumber  (YES = preformatted, Messages should not add smileys, URLs, or data detection)
-IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeBaseWritingDirection;       // NSNumber  (-1 = natural, 0 = left-to-right, 1 = right-to-left)
+IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeFontFamily NS_DEPRECATED_MAC(10_7, 10_13);           // NSString
+IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeFontSize NS_DEPRECATED_MAC(10_7, 10_13);             // NSNumber
+IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeItalic NS_DEPRECATED_MAC(10_7, 10_13);               // NSNumber  (YES = italic,    NO = normal)
+IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeBold NS_DEPRECATED_MAC(10_7, 10_13);                 // NSNumber  (YES = bold,      NO = normal)
+IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeUnderline NS_DEPRECATED_MAC(10_7, 10_13);            // NSNumber  (YES = underline, NO = normal)
+IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeStrikethrough NS_DEPRECATED_MAC(10_7, 10_13);        // NSNumber  (YES = strikethrough, NO = normal)
+IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeLink NS_DEPRECATED_MAC(10_7, 10_13);                 // NSURL
+IMSERVICEPLUGIN_EXTERN NSString * const IMAttributePreformatted NS_DEPRECATED_MAC(10_7, 10_13);         // NSNumber  (YES = preformatted, Messages should not add smileys, URLs, or data detection)
+IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeBaseWritingDirection NS_DEPRECATED_MAC(10_7, 10_13); // NSNumber  (-1 = natural, 0 = left-to-right, 1 = right-to-left)
 
 // All colors specified as NSStrings in hex format (@"#ff0000", @"#fff", @"333", @"12abcd")
-IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeForegroundColor;            // The foreground color of text
-IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeBackgroundColor;            // The background color behind text
-IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeMessageBackgroundColor;     // The color of the background message bubble/box
+IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeForegroundColor NS_DEPRECATED_MAC(10_7, 10_13);          // The foreground color of text
+IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeBackgroundColor NS_DEPRECATED_MAC(10_7, 10_13);          // The background color behind text
+IMSERVICEPLUGIN_EXTERN NSString * const IMAttributeMessageBackgroundColor NS_DEPRECATED_MAC(10_7, 10_13);   // The color of the background message bubble/box
 

```