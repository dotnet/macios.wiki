#NetworkExtension.framework
##mandel-macaque

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyFlow.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyFlow.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyFlow.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyFlow.h	2018-05-19 01:44:13.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2015, 2017 Apple Inc.
+ * Copyright (c) 2015, 2017-2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -45,13 +45,13 @@
 	/*! @const NEAppProxyFlowErrorInternal An internal error occurred. */
 	NEAppProxyFlowErrorInternal = 8,
 	/*! @const NEAppProxyFlowErrorDatagramTooLarge An attempt was made to write a datagram that is larger than the socket's receive window */
-	NEAppProxyFlowErrorDatagramTooLarge NS_AVAILABLE(10_11, 9_3) = 9,
+	NEAppProxyFlowErrorDatagramTooLarge API_AVAILABLE(macos(10.11), ios(9.3)) API_PROHIBITED(watchos, tvos) = 9,
 	/*! @const NEAppProxyFlowErrorReadAlreadyPending A read operation on the flow is already pending */
-	NEAppProxyFlowErrorReadAlreadyPending NS_AVAILABLE(10_11, 9_3) = 10,
-} NS_ENUM_AVAILABLE(10_11, 9_0);
+	NEAppProxyFlowErrorReadAlreadyPending API_AVAILABLE(macos(10.11), ios(9.3)) API_PROHIBITED(watchos, tvos) = 10,
+} API_AVAILABLE(macos(10.11), ios(9.0));
 
 /*! @const NEAppProxyErrorDomain The NEAppProxyFlow error domain */
-NEAPPPROXYFLOW_EXPORT NSString * const NEAppProxyErrorDomain NS_AVAILABLE(10_11, 9_0);
+NEAPPPROXYFLOW_EXPORT NSString * const NEAppProxyErrorDomain API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @interface NEAppProxyFlow
@@ -61,7 +61,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NEAppProxyFlow : NSObject
 
 /*!
@@ -70,27 +70,27 @@
  * @param localEndpoint The address and port that should be used as the local endpoint of the socket associated with this flow. If the source application already specifed a local endpoint by binding the socket then this parameter is ignored.
  * @param completionHandler A block that is called when the process of opening flow is complete. A nil value passed to this block indicates that the flow was opened successfully. A non-nil NSError value indicates that the flow failed to open successfully.
  */
-- (void)openWithLocalEndpoint:(nullable NWHostEndpoint *)localEndpoint completionHandler:(void (^)(NSError *__nullable error))completionHandler NS_AVAILABLE(10_11, 9_0);
+- (void)openWithLocalEndpoint:(nullable NWHostEndpoint *)localEndpoint completionHandler:(void (^)(NSError *__nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method closeReadWithError:
  * @discussion This function is used by an NEProvider implementation to indicate that it does not want to receive any more data from the flow.
  * @param error An error in NEAppProxyErrorDomain that should be passed to the flow's source application.
  */
-- (void)closeReadWithError:(nullable NSError *)error NS_AVAILABLE(10_11, 9_0);
+- (void)closeReadWithError:(nullable NSError *)error API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method closeWriteWithError:
  * @discussion This functions is used by an NEProvider implementation to indicate that it does not have any more data to write to the flow.
  * @param error An error in NEAppProxyErrorDomain that should be passed to the flow's source application.
  */
-- (void)closeWriteWithError:(nullable NSError *)error NS_AVAILABLE(10_11, 9_0);
+- (void)closeWriteWithError:(nullable NSError *)error API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property metaData
  * @discussion An NEFlowMetaData object containing meta data for the flow.
  */
-@property (readonly) NEFlowMetaData *metaData NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NEFlowMetaData *metaData API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyProvider.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyProvider.h	2018-05-19 01:44:13.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2015, 2017 Apple Inc.
+ * Copyright (c) 2015, 2017, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -24,7 +24,7 @@
  *
  * NEAppProxyProvider is part of NetworkExtension.framework
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NEAppProxyProvider : NETunnelProvider
 
 /*!
@@ -33,7 +33,7 @@
  * @param options A dictionary containing keys and values passed by the provider's containing app. If the containing app did not start the proxy then this parameter will be nil.
  * @param completionHandler A block that must be called when the process of starting the proxy is complete. If the proxy cannot be started then the subclass' implementation of this method must pass a non-nil NSError object to this block. A value of nil passed to the completion handler indicates that the proxy was successfully started.
  */
-- (void)startProxyWithOptions:(nullable NSDictionary<NSString *,id> *)options completionHandler:(void (^)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 9_0);
+- (void)startProxyWithOptions:(nullable NSDictionary<NSString *,id> *)options completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method stopProxyWithReason:completionHandler:
@@ -41,14 +41,14 @@
  * @param reason An NEProviderStopReason indicating why the proxy is being stopped.
  * @param completionHandler A block that must be called when the proxy is completely stopped.
  */
-- (void)stopProxyWithReason:(NEProviderStopReason)reason completionHandler:(void (^)(void))completionHandler NS_AVAILABLE(10_11, 9_0);
+- (void)stopProxyWithReason:(NEProviderStopReason)reason completionHandler:(void (^)(void))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method cancelProxyWithError:
  * @discussion This function is called by proxy provider implementations to stop the proxy when a network error is encountered that renders the proxy no longer viable. Subclasses should not override this method.
  * @param error An NSError object containing details about the error that the proxy provider implementation encountered.
  */
-- (void)cancelProxyWithError:(nullable NSError *)error NS_AVAILABLE(10_11, 9_0);
+- (void)cancelProxyWithError:(nullable NSError *)error API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method handleNewFlow:
@@ -56,7 +56,7 @@
  * @param flow The new flow
  * @return YES if the proxy implementation has retained the flow and intends to handle the flow data. NO if the proxy implementation has not retained the flow and will not handle the flow data. In this case the flow is terminated.
  */
-- (BOOL)handleNewFlow:(NEAppProxyFlow *)flow NS_AVAILABLE(10_11, 9_0);
+- (BOOL)handleNewFlow:(NEAppProxyFlow *)flow API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyProviderManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyProviderManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyProviderManager.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyProviderManager.h	2018-05-19 01:44:13.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2015 Apple Inc.
+ * Copyright (c) 2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -24,7 +24,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NEAppProxyProviderManager : NETunnelProviderManager
 
 /*!
@@ -32,7 +32,7 @@
  * @discussion This function asynchronously reads all of the NEAppProxy configurations associated with the calling app that have previously been saved to disk and returns them as NEAppProxyProviderManager objects.
  * @param completionHandler A block that takes an array NEAppProxyProviderManager objects. The array passed to the block may be empty if no NETunnelProvider configurations were successfully read from the disk.  The NSError passed to this block will be nil if the load operation succeeded, non-nil otherwise.
  */
-+ (void)loadAllFromPreferencesWithCompletionHandler:(void (^)(NSArray<NEAppProxyProviderManager *> * __nullable managers, NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 9_0);
++ (void)loadAllFromPreferencesWithCompletionHandler:(void (^)(NSArray<NEAppProxyProviderManager *> * __nullable managers, NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyTCPFlow.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyTCPFlow.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyTCPFlow.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyTCPFlow.h	2018-05-19 01:44:13.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2015 Apple Inc.
+ * Copyright (c) 2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -26,7 +26,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NEAppProxyTCPFlow : NEAppProxyFlow
 
 /*!
@@ -34,7 +34,7 @@
  * @discussion Read data from the flow.
  * @param completionHandler A block that will be executed when some data is read from the flow. The block is passed either the data that was read or a non-nil error if an error occurred. If data has a length of 0 then no data can be subsequently read from the flow. The completion handler is only called for the single read operation that was initiated by calling this method. If the caller wants to read more data then it should call this method again to schedule another read operation and another execution of the completion handler block.
  */
-- (void)readDataWithCompletionHandler:(void (^)(NSData * __nullable data, NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 9_0);
+- (void)readDataWithCompletionHandler:(void (^)(NSData * __nullable data, NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method writeData:completionHandler
@@ -42,13 +42,13 @@
  * @param data The data to write.
  * @param completionHandler A block that will be executed when the data is written into the associated socket's receive buffer. The caller should use this callback as an indication that it is possible to write more data to the flow without using up excessive buffer memory. If an error occurs while writing the data then a non-nil NSError object is passed to the block.
  */
-- (void)writeData:(NSData *)data withCompletionHandler:(void (^)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 9_0);
+- (void)writeData:(NSData *)data withCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property remoteEndpoint
  * @discussion An NWEndpoint object containing information about the intended remote endpoint of the flow.
  */
-@property (readonly) NWEndpoint *remoteEndpoint NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NWEndpoint *remoteEndpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyUDPFlow.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyUDPFlow.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyUDPFlow.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyUDPFlow.h	2018-05-19 01:44:13.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2015 Apple Inc.
+ * Copyright (c) 2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -26,7 +26,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NEAppProxyUDPFlow : NEAppProxyFlow
 
 /*!
@@ -34,7 +34,7 @@
  * @discussion Read a datagram from the flow.
  * @param completionHandler A block that will be executed when datagrams have been read from the flow. The block takes the datagrams that were read, the destination endpoints of the datagrams, and an NSError. If an error occurred while reading then the error parameter will be non-nil. If the datagrams and remoteEndpoints arrays are non-nill but 
  */
-- (void)readDatagramsWithCompletionHandler:(void (^)(NSArray<NSData *> * __nullable datagrams, NSArray<NWEndpoint *> * __nullable remoteEndpoints,  NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 9_0);
+- (void)readDatagramsWithCompletionHandler:(void (^)(NSArray<NSData *> * __nullable datagrams, NSArray<NWEndpoint *> * __nullable remoteEndpoints,  NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method writeDatagram:sentByEndpoint:completionHandler:
@@ -43,13 +43,13 @@
  * @param remoteEndpoints The source endpoints of the datagrams.
  * @param completionHandler A block that will be executed when the datagrams have been written to the corresponding socket's receive buffer.
  */
-- (void)writeDatagrams:(NSArray<NSData *> *)datagrams sentByEndpoints:(NSArray<NWEndpoint *> *)remoteEndpoints completionHandler:(void (^)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 9_0);
+- (void)writeDatagrams:(NSArray<NSData *> *)datagrams sentByEndpoints:(NSArray<NWEndpoint *> *)remoteEndpoints completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property localEndpoint
  * @discussion An NWEndpoint object containing the local endpoint of the flow's corresponding socket.
  */
-@property (readonly, nullable) NWEndpoint *localEndpoint NS_AVAILABLE(10_11, 9_0);
+@property (readonly, nullable) NWEndpoint *localEndpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppRule.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppRule.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppRule.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppRule.h	2018-05-19 01:44:13.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2013-2015 Apple Inc.
+ * Copyright (c) 2013-2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -24,7 +24,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NEAppRule : NSObject <NSSecureCoding,NSCopying>
 
 /*!
@@ -32,7 +32,7 @@
  * @discussion Initializes a newly-allocated NEAppRule object.
  * @param signingIdentifier The signing identifier of the executable that matches the rule.
  */
-- (instancetype)initWithSigningIdentifier:(NSString *)signingIdentifier NS_AVAILABLE(NA, 9_0);
+- (instancetype)initWithSigningIdentifier:(NSString *)signingIdentifier API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method initWithSigningIdentifier:designatedRequirement:
@@ -40,31 +40,31 @@
  * @param signingIdentifier The signing identifier of the executable that matches the rule.
  * @param designatedRequirement The designated requirement of the executable that matches the rule.
  */
-- (instancetype)initWithSigningIdentifier:(NSString *)signingIdentifier designatedRequirement:(NSString *)designatedRequirement NS_AVAILABLE(10_11, NA);
+- (instancetype)initWithSigningIdentifier:(NSString *)signingIdentifier designatedRequirement:(NSString *)designatedRequirement API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
  * @property matchSigningIdentifier
  * @discussion A string containing a signing identifier. If the code signature of the executable being evaluated has a signing identifier equal to this string and all other conditions of the rule match, then the rule matches.
  */
-@property (readonly) NSString *matchSigningIdentifier NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSString *matchSigningIdentifier API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property matchDesignatedRequirement
  * @discussion A string containing a designated requirement. If the code signature of the exectuable being evaluated has a designated requirement equal to this string and all other conditions of the rule match, then the rule matches. This property is required on Mac OS X.
  */
-@property (readonly) NSString *matchDesignatedRequirement NS_AVAILABLE(10_11, NA);
+@property (readonly) NSString *matchDesignatedRequirement API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
  * @property matchPath
  * @discussion A string containing a file system path. If the file system path of the executable being evaluated is equal to this string and all other conditions of the rule match, then the rule matches. This property is optional.
  */
-@property (copy, nullable) NSString *matchPath NS_AVAILABLE(10_11, 9_3);
+@property (copy, nullable) NSString *matchPath API_AVAILABLE(macos(10.11), ios(9.3)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property matchDomains
  * @discussion An array of strings. If the destination host of the network traffic being evaluated has a suffix equal to one of the strings in this array and all other conditions of the rule match, then the rule matches. This property is optional.
  */
-@property (copy, nullable) NSArray *matchDomains NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSArray *matchDomains API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyManager.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyManager.h	2018-05-31 01:40:38.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2017 Apple Inc.
+ * Copyright (c) 2017-2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -39,13 +39,13 @@
 	NEDNSProxyManagerErrorConfigurationStale = 3,
 	/*! @const NEDNSProxyManagerErrorConfigurationCannotBeRemoved The DNS proxy configuration cannot be removed. */
 	NEDNSProxyManagerErrorConfigurationCannotBeRemoved = 4,
-} NS_ENUM_AVAILABLE(NA, 11_0);
+} API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*! @const NEDNSProxyManagerErrorDomain The DNS proxy error domain */
-NEDNSPROXY_EXPORT NSString * const NEDNSProxyErrorDomain NS_AVAILABLE(NA, 11_0);
+NEDNSPROXY_EXPORT NSString * const NEDNSProxyErrorDomain API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*! @const NEDNSProxyConfigurationDidChangeNotification Name of the NSNotification that is posted when the DNS proxy configuration changes. */
-NEDNSPROXY_EXPORT NSString * const NEDNSProxyConfigurationDidChangeNotification NS_AVAILABLE(NA, 11_0);
+NEDNSPROXY_EXPORT NSString * const NEDNSProxyConfigurationDidChangeNotification API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @interface NEDNSProxyManager
@@ -55,53 +55,53 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(NA, 11_0)
+API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos)
 @interface NEDNSProxyManager : NSObject
 
 /*!
  * @method sharedManager
  * @return The singleton NEDNSProxyManager object for the calling process.
  */
-+ (NEDNSProxyManager *)sharedManager NS_AVAILABLE(NA, 11_0);
++ (NEDNSProxyManager *)sharedManager API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method loadFromPreferencesWithCompletionHandler:
  * @discussion This function loads the current DNS proxy configuration from the caller's DNS proxy preferences.
  * @param completionHandler A block that will be called when the load operation is completed. The NSError passed to this block will be nil if the load operation succeeded, non-nil otherwise.
  */
-- (void)loadFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler NS_AVAILABLE(NA, 11_0);
+- (void)loadFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method removeFromPreferencesWithCompletionHandler:
  * @discussion This function removes the DNS proxy configuration from the caller's DNS proxy preferences. If the DNS proxy is enabled, the DNS proxy becomes disabled.
  * @param completionHandler A block that will be called when the remove operation is completed. The NSError passed to this block will be nil if the remove operation succeeded, non-nil otherwise.
  */
-- (void)removeFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler NS_AVAILABLE(NA, 11_0);
+- (void)removeFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method saveToPreferencesWithCompletionHandler:
  * @discussion This function saves the DNS proxy configuration in the caller's DNS proxy preferences. If the DNS proxy is enabled, it will become active.
  * @param completionHandler A block that will be called when the save operation is completed. The NSError passed to this block will be nil if the save operation succeeded, non-nil otherwise.
  */
-- (void)saveToPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler NS_AVAILABLE(NA, 11_0);
+- (void)saveToPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @property localizedDescription
  * @discussion A string containing a description of the DNS proxy.
  */
-@property (copy, nullable) NSString *localizedDescription NS_AVAILABLE(NA, 11_0);
+@property (copy, nullable) NSString *localizedDescription API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @property providerProtocol
  * @discussion An NEDNSProxyProviderProtocol object containing the provider-specific portion of the DNS proxy configuration.
  */
-@property (strong, nullable) NEDNSProxyProviderProtocol *providerProtocol NS_AVAILABLE(NA, 11_0);
+@property (strong, nullable) NEDNSProxyProviderProtocol *providerProtocol API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @property enabled
  * @discussion Toggles the enabled status of the DNS proxy. Setting this property will disable DNS proxy configurations of other apps. This property will be set to NO when other DNS proxy configurations are enabled.
  */
-@property (getter=isEnabled) BOOL enabled NS_AVAILABLE(NA, 11_0);
+@property (getter=isEnabled) BOOL enabled API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyProvider.h	2018-04-27 19:15:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyProvider.h	2018-05-31 01:41:14.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2017 Apple Inc.
+ * Copyright (c) 2017-2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -25,7 +25,7 @@
  *
  * NEDNSProxyProvider is part of NetworkExtension.framework
  */
-NS_CLASS_AVAILABLE(NA, 11_0)
+API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos)
 @interface NEDNSProxyProvider : NEProvider
 
 /*!
@@ -34,7 +34,7 @@
  * @param options A dictionary containing keys and values passed by the provider's containing app. If the containing app did not start the proxy then this parameter will be nil.
  * @param completionHandler A block that must be called when the process of starting the proxy is complete. If the proxy cannot be started then the subclass' implementation of this method must pass a non-nil NSError object to this block. A value of nil passed to the completion handler indicates that the proxy was successfully started.
  */
-- (void)startProxyWithOptions:(nullable NSDictionary<NSString *,id> *)options completionHandler:(void (^)(NSError * __nullable error))completionHandler NS_AVAILABLE(NA, 11_0);
+- (void)startProxyWithOptions:(nullable NSDictionary<NSString *,id> *)options completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method stopProxyWithReason:completionHandler:
@@ -42,14 +42,14 @@
  * @param reason An NEProviderStopReason indicating why the proxy is being stopped.
  * @param completionHandler A block that must be called when the proxy is completely stopped.
  */
-- (void)stopProxyWithReason:(NEProviderStopReason)reason completionHandler:(void (^)(void))completionHandler NS_AVAILABLE(NA, 11_0);
+- (void)stopProxyWithReason:(NEProviderStopReason)reason completionHandler:(void (^)(void))completionHandler API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method cancelProxyWithError:
  * @discussion This function is called by proxy provider implementations to stop the proxy when a network error is encountered that renders the proxy no longer viable. Subclasses should not override this method.
  * @param error An NSError object containing details about the error that the proxy provider implementation encountered.
  */
-- (void)cancelProxyWithError:(nullable NSError *)error NS_AVAILABLE(NA, 11_0);
+- (void)cancelProxyWithError:(nullable NSError *)error API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method handleNewFlow:
@@ -57,13 +57,13 @@
  * @param flow The new flow
  * @return YES if the proxy implementation has retained the flow and intends to handle the flow data. NO if the proxy implementation has not retained the flow and will not handle the flow data. In this case the flow is terminated.
  */
-- (BOOL)handleNewFlow:(NEAppProxyFlow *)flow NS_AVAILABLE(NA, 11_0);
+- (BOOL)handleNewFlow:(NEAppProxyFlow *)flow API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @property systemDNSSettings
  * @discussion The current system DNS settings. Use KVO to watch for changes.
  */
-@property (readonly, nullable) NSArray<NEDNSSettings *> *systemDNSSettings NS_AVAILABLE(NA, 11_0);
+@property (readonly, nullable) NSArray<NEDNSSettings *> *systemDNSSettings API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyProviderProtocol.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyProviderProtocol.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyProviderProtocol.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyProviderProtocol.h	2018-05-19 01:44:13.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2017 Apple Inc.
+ * Copyright (c) 2017-2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -24,20 +24,20 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_13, 11_0)
+API_AVAILABLE(macos(10.13), ios(11.0)) API_PROHIBITED(watchos, tvos)
 @interface NEDNSProxyProviderProtocol : NEVPNProtocol
 
 /*!
  * @property providerConfiguration
  * @discussion A dictionary containing NEDNSProxyProvider vendor-specific configuration parameters. This dictionary is passed as-is to NEDNSProxyProviders when a DNS proxy is started.
  */
-@property (copy, nullable) NSDictionary<NSString *,id> *providerConfiguration NS_AVAILABLE(10_13, 11_0);
+@property (copy, nullable) NSDictionary<NSString *,id> *providerConfiguration API_AVAILABLE(macos(10.13), ios(11.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property providerBundleIdentifier
  * @discussion A string containing the bundle identifier of the NEDNSProxyProvider to be used by this configuration.
  */
-@property (copy, nullable) NSString *providerBundleIdentifier NS_AVAILABLE(10_13, 11_0);
+@property (copy, nullable) NSString *providerBundleIdentifier API_AVAILABLE(macos(10.13), ios(11.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSSettings.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSSettings.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSSettings.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSSettings.h	2018-05-19 01:44:13.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2013-2015 Apple Inc.
+ * Copyright (c) 2013-2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -20,7 +20,7 @@
  * @interface NEDNSSettings
  * @discussion The NEDNSSettings class declares the programmatic interface for an object that contains DNS settings.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NEDNSSettings : NSObject <NSSecureCoding,NSCopying>
 
 /*!
@@ -28,37 +28,37 @@
  * @discussion Initialize a newly-allocated NEDNSSettings object.
  * @param servers An array of DNS server IP address strings.
  */
-- (instancetype)initWithServers:(NSArray<NSString *> *)servers NS_AVAILABLE(10_11, 9_0);
+- (instancetype)initWithServers:(NSArray<NSString *> *)servers API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property servers
  * @discussion An array of DNS server address strings.
  */
-@property (readonly) NSArray<NSString *> *servers NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSArray<NSString *> *servers API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*! 
  * @property searchDomains
  * @discussion An array of DNS server search domain strings.
  */
-@property (copy, nullable) NSArray<NSString *> *searchDomains NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSArray<NSString *> *searchDomains API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property domainName
  * @discussion A string containing the DNS domain.
  */
-@property (copy, nullable) NSString *domainName NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSString *domainName API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property matchDomains
  * @discussion An array of strings containing domain strings. If this property is non-nil, the DNS settings will only be used to resolve host names within the specified domains.
  */
-@property (copy, nullable) NSArray<NSString *> *matchDomains NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSArray<NSString *> *matchDomains API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property matchDomainsNoSearch
  * @discussion A boolean indicating if the match domains should be appended to the search domain list.  Default is NO (match domains will be appended to the search domain list).
  */
-@property BOOL matchDomainsNoSearch NS_AVAILABLE(10_11, 9_0);
+@property BOOL matchDomainsNoSearch API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterControlProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterControlProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterControlProvider.h	2018-04-27 19:15:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterControlProvider.h	2018-05-31 01:41:14.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2015-2017 Apple Inc.
+ * Copyright (c) 2015-2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -22,7 +22,7 @@
  * @interface NEFilterControlProvider
  * @discussion The NEFilterControlProvider class declares the programmatic interface for an object that is responsible for installing filtering rules on the device.
  */
-NS_CLASS_AVAILABLE(NA, 9_0)
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
 @interface NEFilterControlProvider : NEFilterProvider
 
 /*!
@@ -43,13 +43,13 @@
 					  };
 
  */
-@property (copy, nullable) NSDictionary<NSString *, NSDictionary<NSString *, NSObject *> *> *remediationMap NS_AVAILABLE(NA, 9_0);
+@property (copy, nullable) NSDictionary<NSString *, NSDictionary<NSString *, NSObject *> *> *remediationMap API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @property URLAppendStringMap
  * @discussion A dictionary containing strings to be appended to URLs.
  */
-@property (copy, nullable) NSDictionary<NSString *, NSString *> *URLAppendStringMap NS_AVAILABLE(NA, 9_0);
+@property (copy, nullable) NSDictionary<NSString *, NSString *> *URLAppendStringMap API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method handleRemediationForFlow:completionHandler:
@@ -57,7 +57,7 @@
  * @param flow An NEFilterFlow object containing details about the flow that requires remediation.
  * @param completionHandler A block that must be called when the NEFilterControlProvider is ready for the NEFilterDataProvider to re-process the new flow. NEFilterControlVerdict stores the verdict through which the control provider determines if a flow needs to be dropped or allowed. The verdict also indicates if the control plugin wants the data plugin to update its rules and handle the verdict.
  */
-- (void)handleRemediationForFlow:(NEFilterFlow *)flow completionHandler:(void (^)(NEFilterControlVerdict *))completionHandler NS_AVAILABLE(NA, 9_0);
+- (void)handleRemediationForFlow:(NEFilterFlow *)flow completionHandler:(void (^)(NEFilterControlVerdict *))completionHandler API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 
 /*!
@@ -66,20 +66,20 @@
  * @param flow An NEFilterFlow object containing details about the flow that requires a rules update.
  * @param completionHandler A block that must be called when the NEFilterControlProvider is ready for the NEFilterDataProvider to re-process the new flow. NEFilterControlVerdict stores the verdict through which the control provider determines if a flow needs to be dropped or allowed. The verdict also indicates if the control plugin wants the data plugin to update its rules and handle the verdict.
  */
-- (void)handleNewFlow:(NEFilterFlow *)flow completionHandler:(void (^)(NEFilterControlVerdict *))completionHandler NS_AVAILABLE(NA, 9_0);
+- (void)handleNewFlow:(NEFilterFlow *)flow completionHandler:(void (^)(NEFilterControlVerdict *))completionHandler API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method notifyRulesChanged
  * @discussion This function is called by filter control implementations to notify the data provider "out of band" that the rules changed.
  */
-- (void)notifyRulesChanged NS_AVAILABLE(NA, 9_0);
+- (void)notifyRulesChanged API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method handleReport:
  * @discussion This function is called by the framework when the data provider extension returns a verdict with the report property set to True. Subclass implementations may override this method to handle the flow report.
  * @param report The report being delivered
  */
-- (void)handleReport:(NEFilterReport *)report NS_AVAILABLE(NA, 11_0);
+- (void)handleReport:(NEFilterReport *)report API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterDataProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterDataProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterDataProvider.h	2018-04-27 19:15:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterDataProvider.h	2018-05-31 01:40:38.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2015-2017 Apple Inc.
+ * Copyright (c) 2015-2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -30,7 +30,7 @@
  * @interface NEFilterDataProvider
  * @discussion The NEFilterDataProvider class declares the programmatic interface for an object that evaluates network data flows based on a set of locally-available rules and makes decisions about whether to block or allow the flows.
  */
-NS_CLASS_AVAILABLE(NA, 9_0)
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
 @interface NEFilterDataProvider : NEFilterProvider
 
 /*!
@@ -39,7 +39,7 @@
  * @param flow An NEFilterFlow object containing details about the new flow.
  * @return An NEFilterNewFlowVerdict object containing the veridct for the new flow.
  */
-- (NEFilterNewFlowVerdict *)handleNewFlow:(NEFilterFlow *)flow NS_AVAILABLE(NA, 9_0);
+- (NEFilterNewFlowVerdict *)handleNewFlow:(NEFilterFlow *)flow API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method handleInboundDataFromFlow:readBytesStartOffset:readBytes:
@@ -49,7 +49,7 @@
  * @param readBytes The data that was read.
  * @return An NEFilterFlowDataVerdict containing the verdict for the flow.
  */
-- (NEFilterDataVerdict *)handleInboundDataFromFlow:(NEFilterFlow *)flow readBytesStartOffset:(NSUInteger)offset readBytes:(NSData *)readBytes NS_AVAILABLE(NA, 9_0);
+- (NEFilterDataVerdict *)handleInboundDataFromFlow:(NEFilterFlow *)flow readBytesStartOffset:(NSUInteger)offset readBytes:(NSData *)readBytes API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method handleOutboundDataFromFlow:readBytesStartOffset:readBytes:
@@ -59,7 +59,7 @@
  * @param readBytes The data that was read.
  * @return An NEFilterFlowDataVerdict containing the verdict for the flow.
  */
-- (NEFilterDataVerdict *)handleOutboundDataFromFlow:(NEFilterFlow *)flow readBytesStartOffset:(NSUInteger)offset readBytes:(NSData *)readBytes NS_AVAILABLE(NA, 9_0);
+- (NEFilterDataVerdict *)handleOutboundDataFromFlow:(NEFilterFlow *)flow readBytesStartOffset:(NSUInteger)offset readBytes:(NSData *)readBytes API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method handleInboundDataCompleteForFlow:
@@ -67,7 +67,7 @@
  * @param flow The flow
  * @return The final NEFilterFlowDataVerdict verdict for the flow.
  */
-- (NEFilterDataVerdict *)handleInboundDataCompleteForFlow:(NEFilterFlow *)flow NS_AVAILABLE(NA, 9_0);
+- (NEFilterDataVerdict *)handleInboundDataCompleteForFlow:(NEFilterFlow *)flow API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method handleOutboundDataCompleteForFlow:
@@ -75,7 +75,7 @@
  * @param flow The flow
  * @return The final NEFilterFlowDataVerdict verdict for the flow.
  */
-- (NEFilterDataVerdict *)handleOutboundDataCompleteForFlow:(NEFilterFlow *)flow NS_AVAILABLE(NA, 9_0);
+- (NEFilterDataVerdict *)handleOutboundDataCompleteForFlow:(NEFilterFlow *)flow API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method handleRemediationForFlow:
@@ -83,13 +83,13 @@
  * @param flow The flow
  * @return The final NEFilterRemediationVerdict verdict for the flow.
  */
-- (NEFilterRemediationVerdict *)handleRemediationForFlow:(NEFilterFlow *)flow NS_AVAILABLE(NA, 9_0);
+- (NEFilterRemediationVerdict *)handleRemediationForFlow:(NEFilterFlow *)flow API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method handleRulesChanged
  * @discussion This function is called by the framework when -[NEFilterControlProvider notifyRulesChanged] is called. Subclasses should override this method to reload new rules from disk.
  */
-- (void)handleRulesChanged NS_AVAILABLE(NA, 9_0);
+- (void)handleRulesChanged API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 @end
 
@@ -99,7 +99,7 @@
  *
  * NEFilterDataVerdict is part of NetworkExtension.framework
  */
-NS_CLASS_AVAILABLE(NA, 9_0)
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
 @interface NEFilterDataVerdict : NEFilterVerdict <NSSecureCoding,NSCopying>
 
 /*!
@@ -107,14 +107,14 @@
  * @discussion This class method returns a verdict indicating that the flow should be allowed.
  * @return The NEFilterDataVerdict object.
  */
-+ (NEFilterDataVerdict *) allowVerdict NS_AVAILABLE(NA, 9_0);
++ (NEFilterDataVerdict *) allowVerdict API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method dropVerdict
  * @discussion This class method returns a verdict indicating that the flow should be dropped.
  * @return The NEFilterDataVerdict object.
  */
-+ (NEFilterDataVerdict *) dropVerdict NS_AVAILABLE(NA, 9_0);
++ (NEFilterDataVerdict *) dropVerdict API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method remediateVerdictWithRemediationURLMapKey:remediationButtonTextMapKey:
@@ -123,7 +123,7 @@
  * @param remediationButtonTextMapKey Remediation button map key used by the data plugin to get the remediation button text. Passing nil will set the button text to "Request Access"
  * @return The NEFilterDataVerdict object.
  */
-+ (NEFilterDataVerdict *)remediateVerdictWithRemediationURLMapKey:(nullable NSString *)remediationURLMapKey remediationButtonTextMapKey:(nullable NSString *)remediationButtonTextMapKey NS_AVAILABLE(NA, 9_0);
++ (NEFilterDataVerdict *)remediateVerdictWithRemediationURLMapKey:(nullable NSString *)remediationURLMapKey remediationButtonTextMapKey:(nullable NSString *)remediationButtonTextMapKey API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method dataVerdictWithPassBytes:peekBytes:
@@ -132,14 +132,14 @@
  * @param peekBytes The number of bytes after the end of the bytes passed that the filter wants to see in the next call to -[NEFilterDataProvider handleOutboundDataFromFlow:readBytesStartOffset:readBytes:] or -[NEFilterDataProvider handleInboundDataFromFlow:readBytesStartOffset:readBytes:].
  * @return The data flow verdict.
  */
-+ (NEFilterDataVerdict *)dataVerdictWithPassBytes:(NSUInteger)passBytes peekBytes:(NSUInteger)peekBytes NS_AVAILABLE(NA, 9_0);
++ (NEFilterDataVerdict *)dataVerdictWithPassBytes:(NSUInteger)passBytes peekBytes:(NSUInteger)peekBytes API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method needRulesVerdict
  * @discussion This class method returns a verdict indicating that control provider needs to be asked how to handle the data flow. The control provider can either drop or allow the flow, or update the rules and ask the data provider to decide on the data flow again.
  * @return The NEFilterDataVerdict object.
  */
-+ (NEFilterDataVerdict *)needRulesVerdict NS_AVAILABLE(NA, 9_0);
++ (NEFilterDataVerdict *)needRulesVerdict API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 @end
 
 /*!
@@ -148,7 +148,7 @@
  *
  * NEFilterRemediationVerdict is part of NetworkExtension.framework
  */
-NS_CLASS_AVAILABLE(NA, 9_0)
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
 @interface NEFilterRemediationVerdict : NEFilterVerdict <NSSecureCoding,NSCopying>
 
 /*!
@@ -156,21 +156,21 @@
  * @discussion This class method returns a verdict indicating that the flow should be allowed.
  * @return The NEFilterRemediationVerdict object.
  */
-+ (NEFilterRemediationVerdict *) allowVerdict NS_AVAILABLE(NA, 9_0);
++ (NEFilterRemediationVerdict *) allowVerdict API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method dropVerdict
  * @discussion This class method returns a verdict indicating that the flow should be dropped.
  * @return The NEFilterRemediationVerdict object.
  */
-+ (NEFilterRemediationVerdict *) dropVerdict NS_AVAILABLE(NA, 9_0);
++ (NEFilterRemediationVerdict *) dropVerdict API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method needRulesVerdict
  * @discussion This class method returns a verdict indicating that control provider needs to be asked how to handle the remediation. The control provider can either drop or allow the flow, or update the rules and ask the data provider to decide on the data flow again.
  * @return The NEFilterRemediationVerdict object.
  */
-+ (NEFilterRemediationVerdict *) needRulesVerdict NS_AVAILABLE(NA, 9_0);
++ (NEFilterRemediationVerdict *) needRulesVerdict API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterFlow.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterFlow.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterFlow.h	2018-04-27 19:05:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterFlow.h	2018-05-31 01:40:38.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2015, 2016 Apple Inc.
+ * Copyright (c) 2015, 2016, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -29,31 +29,31 @@
  *
  * NEFilterFlow is part of NetworkExtension.framework
  */
-NS_CLASS_AVAILABLE(NA, 9_0)
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
 @interface NEFilterFlow : NSObject <NSSecureCoding,NSCopying>
 /*!
  * @property URL
  * @discussion The flow's HTTP request URL. Will be nil if the flow did not originate from WebKit.
  */
-@property (readonly, nullable) NSURL *URL NS_AVAILABLE(NA, 9_0);
+@property (readonly, nullable) NSURL *URL API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @property sourceAppUniqueIdentifier
  * @discussion A byte string that uniquely identifies the binary for each build of the source application of the flow.
  */
-@property (readonly, nullable) NSData *sourceAppUniqueIdentifier NS_AVAILABLE(NA, 11_0);
+@property (readonly, nullable) NSData *sourceAppUniqueIdentifier API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @property sourceAppIdentifier
  * @discussion A string containing the identifier of the source application of the flow. This identifier stays the same for all versions and builds of the application. This identifier is unique among all applications.
  */
-@property (readonly, nullable) NSString *sourceAppIdentifier NS_AVAILABLE(NA, 11_0);
+@property (readonly, nullable) NSString *sourceAppIdentifier API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @property sourceAppVersion
  * @discussion The short version string of the source application. Will be nil if the app info is unavailable.
  */
-@property (readonly, nullable) NSString *sourceAppVersion NS_AVAILABLE(NA, 11_0);
+@property (readonly, nullable) NSString *sourceAppVersion API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 @end
 
@@ -63,24 +63,24 @@
  *
  * NEFilterBrowserFlow is part of NetworkExtension.framework
  */
-NS_CLASS_AVAILABLE(NA, 9_0)
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
 @interface NEFilterBrowserFlow :  NEFilterFlow <NSSecureCoding,NSCopying>
 /*!
  *	@property request
  *	@discussion The NSURLRequest of the flow. This property is always nil for the control providers.
  */
-@property (readonly, nullable) NSURLRequest *request NS_AVAILABLE(10_11, 9_0);
+@property (readonly, nullable) NSURLRequest *request API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  *	@property response
  *	@discussion The NSURLResponse of the flow. This will be nil until the request is sent to the server and the response headers are received. And this property is always nil for the control providers.
  */
-@property (readonly, nullable) NSURLResponse *response NS_AVAILABLE(10_11, 9_0);
+@property (readonly, nullable) NSURLResponse *response API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 /*!
  *	@property parentURL
  *	@discussion The parent URL for the current flow which is created to load the sub frames because the flow with the parent URL was allowed. Will be nil if the parent flow does not exist.
  */
-@property (readonly, nullable) NSURL *parentURL NS_AVAILABLE(NA, 9_0);
+@property (readonly, nullable) NSURL *parentURL API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 @end
 
 /*!
@@ -89,39 +89,39 @@
  *
  * NEFilterSocketFlow is part of NetworkExtension.framework
  */
-NS_CLASS_AVAILABLE(NA, 9_0)
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
 @interface NEFilterSocketFlow : NEFilterFlow <NSSecureCoding,NSCopying>
 /*!
  * @property remoteEndpoint
  * @discussion The flow's remote endpoint. This endpoint object may be nil when [NEFilterDataProvider handleNewFlow:] is invoked and if so will be populated upon receiving network data.
 		In such a case, filtering on the flow may still be performed based on its socket type, socket family or socket protocol.
  */
-@property (readonly, nullable) NWEndpoint *remoteEndpoint NS_AVAILABLE(NA, 9_0);
+@property (readonly, nullable) NWEndpoint *remoteEndpoint API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @property localEndpoint
  * @discussion The flow's local endpoint. This endpoint object may be nil when [NEFilterDataProvider handleNewFlow:] is invoked and if so will be populated upon receiving network data.
 		In such a case, filtering on the flow may still be performed based on its socket type, socket family or socket protocol.
  */
-@property (readonly, nullable) NWEndpoint *localEndpoint NS_AVAILABLE(NA, 9_0);
+@property (readonly, nullable) NWEndpoint *localEndpoint API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  *	@property socketFamily
  *	@discussion Socket family of the socket flow, such as PF_INET.
  */
-@property int socketFamily NS_AVAILABLE(NA, 9_0);
+@property int socketFamily API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  *	@property socketType
  *	@discussion Socket type of the socket flow, such as SOCK_STREAM.
  */
-@property int socketType NS_AVAILABLE(NA, 9_0);
+@property int socketType API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  *	@property socketProtocol
  *	@discussion Socket protocol of the socket flow, such as IPPROTO_TCP.
  */
-@property int socketProtocol NS_AVAILABLE(NA, 9_0);
+@property int socketProtocol API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterManager.h	2018-04-27 19:05:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterManager.h	2018-05-19 01:44:13.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2013-2015 Apple Inc.
+ * Copyright (c) 2013-2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -39,13 +39,13 @@
 	NEFilterManagerErrorConfigurationStale = 3,
 	/*! @const NEFilterManagerErrorConfigurationCannotBeRemoved The filter configuration cannot be removed. */
 	NEFilterManagerErrorConfigurationCannotBeRemoved = 4,
-} NS_ENUM_AVAILABLE(10_11, 8_0);
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*! @const NEFilterErrorDomain The filter error domain */
-NEFILTER_EXPORT NSString * const NEFilterErrorDomain NS_AVAILABLE(10_11, 8_0);
+NEFILTER_EXPORT NSString * const NEFilterErrorDomain API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*! @const NEFilterConfigurationDidChangeNotification Name of the NSNotification that is posted when the filter configuration changes. */
-NEFILTER_EXPORT NSString * const NEFilterConfigurationDidChangeNotification NS_AVAILABLE(10_11, 8_0);
+NEFILTER_EXPORT NSString * const NEFilterConfigurationDidChangeNotification API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @interface NEFilterManager
@@ -55,53 +55,53 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 8_0)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
 @interface NEFilterManager : NSObject
 
 /*!
  * @method sharedManager
  * @return The singleton NEFilterManager object for the calling process.
  */
-+ (NEFilterManager *)sharedManager NS_AVAILABLE(10_11, 8_0);
++ (NEFilterManager *)sharedManager API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method loadFromPreferencesWithCompletionHandler:
  * @discussion This function loads the current filter configuration from the caller's filter preferences.
  * @param completionHandler A block that will be called when the load operation is completed. The NSError passed to this block will be nil if the load operation succeeded, non-nil otherwise.
  */
-- (void)loadFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 8_0);
+- (void)loadFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method removeFromPreferencesWithCompletionHandler:
  * @discussion This function removes the filter configuration from the caller's filter preferences. If the filter is enabled, the filter becomes disabled.
  * @param completionHandler A block that will be called when the remove operation is completed. The NSError passed to this block will be nil if the remove operation succeeded, non-nil otherwise.
  */
-- (void)removeFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 8_0);
+- (void)removeFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method saveToPreferencesWithCompletionHandler:
  * @discussion This function saves the filter configuration in the caller's filter preferences. If the filter is enabled, it will become active.
  * @param completionHandler A block that will be called when the save operation is completed. The NSError passed to this block will be nil if the save operation succeeded, non-nil otherwise.
  */
-- (void)saveToPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 8_0);
+- (void)saveToPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property localizedDescription
  * @discussion A string containing a description of the filter.
  */
-@property (copy, nullable) NSString *localizedDescription NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSString *localizedDescription API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property providerConfiguration
  * @discussion An NEFilterProviderConfiguration object containing the provider-specific portion of the filter configuration.
  */
-@property (strong, nullable) NEFilterProviderConfiguration *providerConfiguration NS_AVAILABLE(10_11, 9_0);
+@property (strong, nullable) NEFilterProviderConfiguration *providerConfiguration API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property enabled
  * @discussion Toggles the enabled status of the filter. Setting this property will disable filter configurations of other apps. This property will be set to NO when other filter configurations are enabled.
  */
-@property (getter=isEnabled) BOOL enabled NS_AVAILABLE(10_11, 8_0);
+@property (getter=isEnabled) BOOL enabled API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProvider.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProvider.h	2018-05-19 01:44:13.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2015-2017 Apple Inc.
+ * Copyright (c) 2015-2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -25,8 +25,8 @@
  *	This key is used to indicate the Remediation URL. The URL should follow the scheme
  *	http or https to be used by the content filter.
  */
-NEFILTER_EXPORT NSString const *NEFilterProviderRemediationMapRemediationURLs NS_AVAILABLE(NA, 9_0);			// Key for RemediationURL
-NEFILTER_EXPORT NSString const *NEFilterProviderRemediationMapRemediationButtonTexts NS_AVAILABLE(NA, 9_0);	// Key for Remediation button text
+NEFILTER_EXPORT NSString const *NEFilterProviderRemediationMapRemediationURLs API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);			// Key for RemediationURL
+NEFILTER_EXPORT NSString const *NEFilterProviderRemediationMapRemediationButtonTexts API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);	// Key for Remediation button text
 
 /*!
  *	Strings which can be appended or inserted into the remediation URL
@@ -49,7 +49,7 @@
  *
  * NEFilterProvider is part of NetworkExtension.framework
  */
-NS_CLASS_AVAILABLE(NA, 9_0)
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
 @interface NEFilterProvider : NEProvider
 
 /*!
@@ -60,7 +60,7 @@
  * filter was started successfully, subclass implementations must pass the nil value to this block. If an error occurred
  * while starting the filter, sublcass implementations must pass a non-nil NSError containing more details about the error.
  */
-- (void)startFilterWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler NS_AVAILABLE(NA, 9_0);
+- (void)startFilterWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method stopFilterWithReason:completionHandler:
@@ -70,7 +70,7 @@
  * @param completionHandler A block that must be called when the process of stopping the filter is complete.
  */
 - (void)stopFilterWithReason:(NEProviderStopReason)reason
-		   completionHandler:(void (^)(void))completionHandler NS_AVAILABLE(NA, 9_0);
+		   completionHandler:(void (^)(void))completionHandler API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @property filterConfiguration
@@ -78,7 +78,7 @@
  * property can change during the lifetime of a filter. Filter implementations can use KVO to be notified when the
  * configuration changes.
  */
-@property (readonly) NEFilterProviderConfiguration *filterConfiguration NS_AVAILABLE(NA, 9_0);
+@property (readonly) NEFilterProviderConfiguration *filterConfiguration API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 @end
 
@@ -89,7 +89,7 @@
  *
  * NEFilterVerdict is part of NetworkExtension.framework
  */
-NS_CLASS_AVAILABLE(NA, 9_0)
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
 @interface NEFilterVerdict : NSObject <NSSecureCoding,NSCopying>
 
 /*!
@@ -101,7 +101,7 @@
  * effect. This property applies when the action taken upon a flow is allow, deny, remediate, or filterData (filterData
  * for new flows only).
  */
-@property BOOL shouldReport NS_AVAILABLE(NA, 11_0);
+@property BOOL shouldReport API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 @end
 
@@ -112,7 +112,7 @@
  *
  * NEFilterNewFlowVerdict is part of NetworkExtension.framework
  */
-NS_CLASS_AVAILABLE(NA, 9_0)
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
 @interface NEFilterNewFlowVerdict : NEFilterVerdict <NSSecureCoding,NSCopying>
 
 /*!
@@ -122,21 +122,21 @@
  * to decide on the new flow again.
  * @return The NEFilterNewFlowVerdict object.
  */
-+ (NEFilterNewFlowVerdict *) needRulesVerdict NS_AVAILABLE(NA, 9_0);
++ (NEFilterNewFlowVerdict *) needRulesVerdict API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method allowVerdict
  * @discussion This class method returns a verdict indicating that the flow should be allowed.
  * @return The NEFilterNewFlowVerdict object.
  */
-+ (NEFilterNewFlowVerdict *) allowVerdict NS_AVAILABLE(NA, 9_0);
++ (NEFilterNewFlowVerdict *) allowVerdict API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method dropVerdict
  * @discussion This class method returns a verdict indicating that the flow should be dropped.
  * @return The NEFilterNewFlowVerdict object.
  */
-+ (NEFilterNewFlowVerdict *) dropVerdict NS_AVAILABLE(NA, 9_0);
++ (NEFilterNewFlowVerdict *) dropVerdict API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 /*!
  * @method remediateVerdictWithRemediationURLMapKey:remediationButtonTextMapKey:
  * @discussion This class method returns a verdict indicating that a "content blocked" page should be displayed to
@@ -145,7 +145,7 @@
  * @return The NEFilterNewFlowVerdict object.
  */
 + (NEFilterNewFlowVerdict *)remediateVerdictWithRemediationURLMapKey:(NSString *)remediationURLMapKey
-										 remediationButtonTextMapKey:(NSString *)remediationButtonTextMapKey NS_AVAILABLE(NA, 9_0);
+										 remediationButtonTextMapKey:(NSString *)remediationButtonTextMapKey API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method URLAppendStringVerdictWithMapKey
@@ -153,7 +153,7 @@
  * @param urlAppendMapKey URL Append map key to be used by the data plugin to notify what the url should be appended with
  * @return The NEFilterNewFlowVerdict object.
  */
-+ (NEFilterNewFlowVerdict *)URLAppendStringVerdictWithMapKey:(NSString *)urlAppendMapKey NS_AVAILABLE(NA, 9_0);
++ (NEFilterNewFlowVerdict *)URLAppendStringVerdictWithMapKey:(NSString *)urlAppendMapKey API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method filterDataVerdictWithFilterInbound:peekInboundBytes:filterOutbound:peekOutboundBytes:
@@ -170,7 +170,7 @@
 + (NEFilterNewFlowVerdict *)filterDataVerdictWithFilterInbound:(BOOL)filterInbound
 											  peekInboundBytes:(NSUInteger)peekInboundBytes
 												filterOutbound:(BOOL)filterOutbound
-											 peekOutboundBytes:(NSUInteger)peekOutboundBytes NS_AVAILABLE(NA, 9_0);
+											 peekOutboundBytes:(NSUInteger)peekOutboundBytes API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 @end
 
@@ -181,7 +181,7 @@
  *
  * NEFilterControlVerdict is part of NetworkExtension.framework
  */
-NS_CLASS_AVAILABLE(NA, 9_0)
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
 @interface NEFilterControlVerdict : NEFilterNewFlowVerdict <NSSecureCoding,NSCopying>
 
 /*!
@@ -191,7 +191,7 @@
  * @param updateRules YES if the control provider has updated the rules and wants to communicate that to the data provider
  * @return The NEFilterControlVerdict object.
  */
-+ (NEFilterControlVerdict *)allowVerdictWithUpdateRules:(BOOL)updateRules NS_AVAILABLE(NA, 9_0);
++ (NEFilterControlVerdict *)allowVerdictWithUpdateRules:(BOOL)updateRules API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method dropVerdictWithUpdateRules:
@@ -200,7 +200,7 @@
  * @param updateRules YES if the control provider has updated the rules and wants to communicate that to the data provider
  * @return The NEFilterControlVerdict object.
  */
-+ (NEFilterControlVerdict *)dropVerdictWithUpdateRules:(BOOL)updateRules NS_AVAILABLE(NA, 9_0);
++ (NEFilterControlVerdict *)dropVerdictWithUpdateRules:(BOOL)updateRules API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @method updateRules
@@ -208,7 +208,7 @@
  * and the rules needed by the data provider have been set.
  * @return The NEFilterControlVerdict object.
  */
-+ (NEFilterControlVerdict *)updateRules NS_AVAILABLE(NA, 9_0);
++ (NEFilterControlVerdict *)updateRules API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
 
 @end
 
@@ -229,7 +229,7 @@
 	NEFilterActionRemediate = 3,
 	/*! @const NEFilterActionFilterData Filtering data on the flow */
 	NEFilterActionFilterData = 4,
-} NS_AVAILABLE(NA, 11_0);
+} API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
 
 /*!
  * @interface NEFilterReport
@@ -238,7 +238,7 @@
  *
  * NEFilterReport is part of NetworkExtension.framework
  */
-NS_CLASS_AVAILABLE(NA, 11_0)
+API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos)
 @interface NEFilterReport : NSObject <NSSecureCoding,NSCopying>
 
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProviderConfiguration.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProviderConfiguration.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProviderConfiguration.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProviderConfiguration.h	2018-05-19 01:44:13.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2013-2015 Apple Inc.
+ * Copyright (c) 2013-2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -13,56 +13,56 @@
  * @interface NEFilterProviderConfiguration
  * @discussion The NEFilterProviderConfiguration class declares the programmatic interface of an object that configures a plugin-based content filter.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NEFilterProviderConfiguration : NSObject <NSSecureCoding,NSCopying>
 
 /*!
  * @property filterBrowsers
  * @discussion If YES, the filter plugin will be allowed to filter browser traffic. If NO, the filter plugin will not see any browser flows. Defaults to NO. At least one of filterBrowsers and filterSockets should be set to YES to make the filter take effect.
  */
-@property BOOL filterBrowsers NS_AVAILABLE(10_11, 9_0);
+@property BOOL filterBrowsers API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property filterSockets
  * @discussion If YES, the filter plugin will be allowed to filter socket traffic. If NO, the filter plugin will not see any socket flows. Defaults to NO. At least one of filterBrowsers and filterSockets should be set to YES to make the filter take effect.
  */
-@property BOOL filterSockets NS_AVAILABLE(10_11, 9_0);
+@property BOOL filterSockets API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property vendorConfiguration
  * @discussion An optional dictionary of plugin-specific keys to be passed to the plugin.
  */
-@property (copy, nullable) NSDictionary<NSString *,id> *vendorConfiguration NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSDictionary<NSString *,id> *vendorConfiguration API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property serverAddress
  * @discussion The optional address of the server used to support the filter.
  */
-@property (copy, nullable) NSString *serverAddress NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSString *serverAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property username
  * @discussion The optional username associated with the filter.
  */
-@property (copy, nullable) NSString *username NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSString *username API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property organization
  * @discussion The optional organization associated with the filter.
  */
-@property (copy, nullable) NSString *organization NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSString *organization API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property passwordReference
  * @discussion The optional password keychain reference associated with the filter.
  */
-@property (copy, nullable) NSData *passwordReference NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSData *passwordReference API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property identityReference
  * @discussion The optional certificate identity keychain reference associated with the filter.
  */
-@property (copy, nullable) NSData *identityReference NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSData *identityReference API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFlowMetaData.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFlowMetaData.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFlowMetaData.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFlowMetaData.h	2018-05-19 01:44:13.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2016-2017 Apple Inc.
+ * Copyright (c) 2016-2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -13,20 +13,20 @@
  * @interface NEFlowMetaData
  * @discussion The NEFlowMetaData class declares the programmatic interface for an object that contains extra information about a flow.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NEFlowMetaData : NSObject <NSCopying,NSSecureCoding>
 
 /*!
  * @property sourceAppUniqueIdentifier
  * @discussion A byte string that uniquely identifies the binary for each build of the source application of the flow. The data object may be empty in cases where the flow originates from a system process.
  */
-@property (readonly) NSData *sourceAppUniqueIdentifier NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSData *sourceAppUniqueIdentifier API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property sourceAppSigningIdentifier
  * @discussion A string containing the signing identifier (almost always equivalent to the bundle identifier) of the source app of the flow. The string may be empty in cases where the flow originates from a system process.
  */
-@property (readonly) NSString *sourceAppSigningIdentifier NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSString *sourceAppSigningIdentifier API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEHotspotConfigurationManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEHotspotConfigurationManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEHotspotConfigurationManager.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEHotspotConfigurationManager.h	2018-05-31 01:41:14.000000000 -0700
@@ -0,0 +1,405 @@
+/*
+ * Copyright © 2017-2018 Apple Inc.
+ * All rights reserved.
+ */
+
+/*!
+ * @file NEHotspotConfigurationManager.h
+ *
+ * @discussion
+ *   The NEHotspotConfigurationManager interface allows an application to
+ *   configure Wi-Fi networks.
+ *   An application can use NEHotspotConfiguration API to configure
+ *   Open, WEP, WPA/WPA2 Personal, WPA/WPA2 Enterprise and Hotspot 2.0 Wi-Fi networks.
+ *
+ *   An application that needs access to the NEHotspotConfiguration API must have
+ *   the “com.apple.developer.networking.HotspotConfiguration” entitlement.
+ *
+ *
+ * @ignorefuncmacro NS_OPTIONS
+ * @ignorefuncmacro NS_ENUM
+ */
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ * @typedef NEHotspotConfigurationEAPType
+ * @abstract EAP Type.
+ * @const NEHotspotConfigurationEAPTypeTLS EAP-TLS.
+ * @const NEHotspotConfigurationEAPTypeTTLS TTLS.
+ * @const NEHotspotConfigurationEAPTypePEAP PEAP.
+ * @const NEHotspotConfigurationEAPTypeFAST EAP-FAST.
+ */
+typedef NS_ENUM(NSInteger, NEHotspotConfigurationEAPType) {
+	NEHotspotConfigurationEAPTypeEAPTLS = 13,
+	NEHotspotConfigurationEAPTypeEAPTTLS = 21,
+	NEHotspotConfigurationEAPTypeEAPPEAP = 25,
+	NEHotspotConfigurationEAPTypeEAPFAST = 43
+} API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos) NS_SWIFT_NAME(NEHotspotEAPSettings.EAPType);
+
+/*!
+ * @typedef NEHotspotConfigurationEAPTTLSInnerAuthenticationType
+ * @abstract TTLS Inner Authentication Type.
+ * @const NEHotspotConfigurationEAPTTLSInnerAuthenticationPAP PAP.
+ * @const NEHotspotConfigurationEAPTTLSInnerAuthenticationCHAP CHAP.
+ * @const NEHotspotConfigurationEAPTTLSInnerAuthenticationMSCHAP MSCHAP.
+ * @const NEHotspotConfigurationEAPTTLSInnerAuthenticationMSCHAPv2 MSCHAPv2.
+ * @const NEHotspotConfigurationEAPTTLSInnerAuthenticationEAP EAP (Default).
+ */
+typedef NS_ENUM(NSInteger, NEHotspotConfigurationTTLSInnerAuthenticationType) {
+	NEHotspotConfigurationEAPTTLSInnerAuthenticationPAP = 0,
+	NEHotspotConfigurationEAPTTLSInnerAuthenticationCHAP = 1,
+	NEHotspotConfigurationEAPTTLSInnerAuthenticationMSCHAP = 2,
+	NEHotspotConfigurationEAPTTLSInnerAuthenticationMSCHAPv2 = 3,
+	NEHotspotConfigurationEAPTTLSInnerAuthenticationEAP = 4
+} API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos) NS_SWIFT_NAME(NEHotspotEAPSettings.TTLSInnerAuthenticationType);
+
+/*!
+ * @typedef NEHotspotConfigurationEAPTLSVersion
+ * @abstract TLS version to use during TLS handshke.
+ * @const NEHotspotConfigurationEAPTLSVersion_1_0 TLS version 1.0.
+ * @const NEHotspotConfigurationEAPTLSVersion_1_1 TLS version 1.1.
+ * @const NEHotspotConfigurationEAPTLSVersion_1_1 TLS version 1.2 (Default).
+ */
+typedef NS_ENUM(NSInteger, NEHotspotConfigurationEAPTLSVersion) {
+	NEHotspotConfigurationEAPTLSVersion_1_0 = 0,
+	NEHotspotConfigurationEAPTLSVersion_1_1 = 1,
+	NEHotspotConfigurationEAPTLSVersion_1_2 = 2,
+} API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos) NS_SWIFT_NAME(NEHotspotEAPSettings.TLSVersion);
+
+/*!
+ * @interface NEHotspotHS20Settings
+ * @discussion
+ *   NEHotspotHS20Settings class provides a set of properties that are required
+ *   to discover and negotiate Hotspot 2.0 Wi-Fi networks.
+ */
+API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos)
+@interface NEHotspotHS20Settings : NSObject <NSCopying,NSSecureCoding>
+
+/*!
+ * @property domainName
+ * @discussion Domain Name of Legacy Hotspot or Hotspot 2.0 Wi-Fi Network.
+ *   This Domain Name is used for Wi-Fi Hotspot 2.0 negotiation.
+ */
+@property (nonnull, readonly) NSString *domainName API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property roamingEnabled
+ * @discussion If set to YES, allows connection to networks of roaming service
+ *   providers. Defaults to NO.
+ */
+@property (getter=isRoamingEnabled) BOOL roamingEnabled API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property roamingConsortiumOIs
+ * @discussion Array of Roaming Consortium Organization Identifiers used
+ *   for Wi-Fi Hotspot 2.0 negotiation.
+ */
+@property (copy) NSArray<NSString *> *roamingConsortiumOIs API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property naiRealmNames
+ * @discussion Array of Network Access Identifier Realm names used for
+ *   Wi-Fi Hotspot 2.0 negotiation.
+ */
+@property (copy) NSArray<NSString *> *naiRealmNames API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property MCCAndMNCs
+ * @discussion Array of Mobile Country Code (MCC)/Mobile Network Code (MNC)
+ *   pairs used for Wi-Fi Hotspot 2.0 negotiation. Each string must contain
+ *   exactly six digits.
+ */
+@property (copy) NSArray<NSString *> *MCCAndMNCs API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @method initWithDomainName:roamingEnabled
+ * @discussion
+ *   A designated initializer to instantiate a new NEHotspotHSSettings object.
+ *   This initializer is used to configure Legacy Hotspot or HS2.0 Wi-Fi Networks.
+ *
+ * @param domainName The domain name of HS2.0 Wi-Fi Network
+ * @param roamingEnabled If YES, allows connections to networks of roaming service providers.
+ */
+- (instancetype)initWithDomainName:(NSString *)domainName
+						   roamingEnabled:(BOOL)roamingEnabled API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+@end
+
+/*!
+ * @interface NEHotspotEAPSettings
+ * @discussion
+ *   NEHotspotEAPSettings class provides a set of properties that are required
+ *   to configure a WPA/WPA2 Enterprise or Hotspot 2.0 Wi-Fi networks.
+ */
+API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos)
+@interface NEHotspotEAPSettings : NSObject <NSCopying,NSSecureCoding>
+
+/*!
+ * @property supportedEAPTypes
+ * @discussion Array of supported EAP Types. Refer to NEHotspotConfigurationEAPType
+ *   for valid values.
+ */
+@property (copy) NSArray<NSNumber *> *supportedEAPTypes API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property username
+ * @discussion A UTF-8 encoded string containing username component of the user authentication
+ *   credentials. Length of this property must be between 1 and 253 characters.
+ */
+@property (copy) NSString *username API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property outerIdentity
+ * @discussion Identity string to be used in EAP-Response/Identity of the outer phase. This key is only
+ *   relevant to TTLS, PEAP, and EAP-FAST.
+ */
+@property (copy) NSString *outerIdentity API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property ttlsInnerAuthentication
+ * @discussion Specifies the inner authentication used by the TTLS module.
+ *   Possible values are PAP, CHAP, MSCHAP, MSCHAPv2, and EAP. Defaults to EAP.
+ */
+@property NEHotspotConfigurationTTLSInnerAuthenticationType ttlsInnerAuthenticationType API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property password
+ * @discussion The password component of the 802.1X authentication credential.
+ *   Length of this property must be between 1 and 64 characters.
+ */
+@property (copy) NSString *password API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property trustedServerNames
+ * @discussion Array of server certificate common names that will be used to verify server's certificate.
+ *   The string could have wildcards to specify the name, such as "*.mycompany.net". If a server presents
+ *   a certificate with DNSName or Common Name that isn't in this list, it won't be trusted.
+ */
+@property (copy) NSArray<NSString *> *trustedServerNames API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property isTLSClientCertificateRequired
+ * @discussion If YES, supports two-factor authentication for EAP-TTLS, PEAP, or EAP-FAST.
+ *   If NO, allows for zero-factor authentication for EAP-TLS. The default is YES for EAP-TLS,
+ *   and NO for other EAP types.
+ */
+@property (getter=isTLSClientCertificateRequired) BOOL tlsClientCertificateRequired API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property preferredTLSVersion
+ * @discussion TLS version to use during the TLS handshake.
+ *   Default value is NEHotspotConfigurationEAPTLSVersion_1_2.
+ */
+@property NEHotspotConfigurationEAPTLSVersion preferredTLSVersion API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @method setIdentity
+ * @discussion Setter to configure the EAP peer identity. The application needs to store
+ * this identity in keychain access group "$(TeamIdentifierPrefix)com.apple.networkextensionsharing".
+ * The API uses SecItemCopyMatching to obtain persistent reference for this identity from application's
+ * keychain and uses that at the time of EAP authentication.
+ * This property is mandatory when EAP-TLS is desired or tlsClientCertificateRequired is set to YES.
+ *
+ * @param identity The identity of the EAP Peer. This is a SecIdentityRef object that contains
+ * a SecKeyRef object and an associated SecCertificateRef object.
+ * @result returns NO if the parameter is not an object of SecIdentityRef type or if the persistent reference
+ * is not found in the application's keychain else returns YES.
+ *
+ */
+- (BOOL) setIdentity:(SecIdentityRef) identity API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @method setTrustedServerCertificates
+ * @discussion Setter to configure an array of trusted server certificates used for trust evaluation of
+ * the server certificate.
+ *
+ * @param certificates Each value in the array is a SecCertificateRef object. Application needs to store
+ * the certificates in keychain access group "$(TeamIdentifierPrefix)com.apple.networkextensionsharing".
+ * The API uses SecItemCopyMatching to obtain persistent reference for each certificate from application's
+ * keychain and uses that at the time os EAP authentication.
+ * Number of elements in the array cannot be more than 10.
+ *
+ * @result returns NO if any element in the array is not an object of type SecCertificateRef or if API
+ * fails to find persistent reference for each element from the application's keychain else return YES.
+ */
+- (BOOL) setTrustedServerCertificates:(NSArray *) certificates API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+@end
+
+/*!
+ * @interface NEHotspotConfiguration
+ * @discussion
+ *   The NEHotspotConfiguration class represents set of properties that are required
+ *   to configure a Wi-Fi Network.
+ */
+API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos)
+@interface NEHotspotConfiguration : NSObject <NSCopying,NSSecureCoding>
+
+/*!
+ * @property SSID
+ * @discussion SSID of the Wi-Fi Network.
+ */
+@property (readonly) NSString * SSID API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property joinOnce
+ * @discussion if set to YES the configuration will not be persisted. Default is NO.
+ */
+@property BOOL joinOnce API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property lifeTimeInDays
+ * @discussion The lifetime of the configuration in days. The configuration is stored for the
+ *   number of days specified by this property. The minimum value is 1 day and maximum value is 365 days.
+ *   A configuration does not get deleted automatically if this property is not set or set to an invalid value.
+ *   This property does not apply to Enterprise and HS2.0 networks.
+ */
+@property (copy) NSNumber * lifeTimeInDays API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @method initWithSSID:
+ * @discussion
+ *   A designated initializer to instantiate a new NEHotspotConfiguration object.
+ *   This initializer is used to configure open Wi-Fi Networks.
+ *
+ * @param SSID The SSID of the Open Wi-Fi Network.
+ *   Length of SSID must be between 1 and 32 characters.
+ */
+- (instancetype)initWithSSID:(NSString *)SSID API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @method initWithSSID:passphrase:isWEP
+ * @discussion
+ *   A designated initializer to instantiate a new NEHotspotConfiguration object.
+ *   This initializer is used configure either WEP or WPA/WPA2 Personal Wi-Fi Networks.
+ *
+ * @param SSID The SSID of the WEP or WPA/WPA2 Personal Wi-Fi Network
+ * @param passphrase The passphrase credential.
+ *   For WPA/WPA2 Personal networks: between 8 and 63 characters.
+ *   For Static WEP(64bit)  : 10 Hex Digits
+ *   For Static WEP(128bit) : 26 Hex Digits
+ * @param isWEP YES specifies WEP Wi-Fi Network else WPA/WPA2 Personal Wi-Fi Network
+ */
+- (instancetype)initWithSSID:(NSString *)SSID
+					  passphrase:(NSString *)passphrase isWEP:(BOOL)isWEP API_PROHIBITED(macos, watchos, tvos) API_AVAILABLE(ios(11.0));
+
+/*!
+ * @method initWithSSID:eapSettings
+ * @discussion
+ *   A designated initializer to instantiate a new NEHotspotConfiguration object.
+ *   This initializer is used configure WPA/WPA2 Enterprise Wi-Fi Networks.
+ *
+ * @param SSID The SSID of WPA/WPA2 Enterprise Wi-Fi Network
+ * @param eapSettings EAP configuration
+ */
+- (instancetype)initWithSSID:(NSString *)SSID
+					  eapSettings:(NEHotspotEAPSettings *)eapSettings API_PROHIBITED(macos, watchos, tvos) API_AVAILABLE(ios(11.0));
+
+/*!
+ * @method initWithHS20Settings:eapSettings
+ * @discussion
+ *   A designated initializer to instantiate a new NEHotspotConfiguration object.
+ *   This initializer is used configure HS2.0 Wi-Fi Networks.
+ *
+ * @param hs20Settings Hotspot 2.0 configuration
+ * @param eapSettings EAP configuration
+ */
+- (instancetype)initWithHS20Settings:(NEHotspotHS20Settings *)hs20Settings
+						eapSettings:(NEHotspotEAPSettings *)eapSettings API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+
+@end
+
+/*!
+ * @typedef NEHotspotConfigurationError
+ * @abstract Hotspot Configuration error codes
+ * @const NEHotspotConfigurationErrorInvalid The Wi-Fi configuration is invalid
+ * @const NEHotspotConfigurationErrorInvalidSSID The given SSID string is invalid.
+ * @const NEHotspotConfigurationErrorInvalidWPAPassphrase The given WPA/WPA2 Personal passphrase is invalid.
+ * @const NEHotspotConfigurationErrorInvalidWEPPassphrase The given WEP passphrase is invalid.
+ * @const NEHotspotConfigurationErrorInvalidEAPSettings  Invalid EAP Settings.
+ * @const NEHotspotConfigurationErrorInvalidHS20Settings Invalid Hotspot 2.0 Settings.
+ * @const NEHotspotConfigurationErrorInvalidHS20DomainName The given Hotspot 2.0 domain name is invalid.
+ * @const NEHotspotConfigurationErrorUserDenied Failed to get the user's approval to add a new configuration.
+ * @const NEHotspotConfigurationErrorInternal An internal error was encountered.
+ * @const NEHotspotConfigurationErrorPending Previous request by the calling application is pending.
+ * @const NEHotspotConfigurationErrorSystemConfiguration The calling application cannot modify the System(MDM/Carrier) configuration.
+ * @const NEHotspotConfigurationErrorUnknown An unknown configuration error occurred.
+ * @const NEHotspotConfigurationErrorJoinOnceNotSupported JoinOnce option is not support for EAP configuration.
+ * @const NEHotspotConfigurationErrorAlreadyAssociated Wi-Fi is already associated.
+ * @const NEHotspotConfigurationErrorApplicationIsNotInForeground The application is not in the foreground.
+ */
+typedef NS_ENUM(NSInteger, NEHotspotConfigurationError) {
+	NEHotspotConfigurationErrorInvalid 				= 0,
+	NEHotspotConfigurationErrorInvalidSSID 				= 1,
+	NEHotspotConfigurationErrorInvalidWPAPassphrase 		= 2,
+	NEHotspotConfigurationErrorInvalidWEPPassphrase 		= 3,
+	NEHotspotConfigurationErrorInvalidEAPSettings 			= 4,
+	NEHotspotConfigurationErrorInvalidHS20Settings 			= 5,
+	NEHotspotConfigurationErrorInvalidHS20DomainName 		= 6,
+	NEHotspotConfigurationErrorUserDenied 				= 7,
+	NEHotspotConfigurationErrorInternal 				= 8,
+	NEHotspotConfigurationErrorPending 				= 9,
+	NEHotspotConfigurationErrorSystemConfiguration 			= 10,
+	NEHotspotConfigurationErrorUnknown 				= 11,
+	NEHotspotConfigurationErrorJoinOnceNotSupported 		= 12,
+	NEHotspotConfigurationErrorAlreadyAssociated 			= 13,
+	NEHotspotConfigurationErrorApplicationIsNotInForeground 	= 14
+} API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @interface NEHotspotConfigurationManager
+ * @discussion
+ *   The NEHotspotConfigurationManager class allows an application to
+ *   Add/Update/Remove Wi-Fi Network Configuraton.
+ */
+API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos)
+@interface NEHotspotConfigurationManager : NSObject
+
+@property (class, readonly, strong) NEHotspotConfigurationManager *sharedManager;
+
+/*!
+ * @method applyConfiguration:
+ * @discussion This function adds or updates a Wi-Fi network configuration.
+ * @param configuration NEHotspotConfiguration object containing the Wi-Fi network configuration.
+ * @param completionHandler A block that will be called when add/update operation is completed.
+ *   This could be nil if application does not intend to receive the result.
+ *   The NSError passed to this block will be nil if the configuration is successfully stored, non-nil otherwise.
+ *   If the configuration is found invalid or API encounters some other error then completionHandler is called
+ *   with instance of NSError containing appropriate error code. This API attempts to join the Wi-Fi network
+ *   if the configuration is successfully added or updated and the network is found nearby.
+ *
+ */
+- (void)applyConfiguration:(NEHotspotConfiguration *)configuration
+						completionHandler:(void (^ __nullable)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @method removeConfigurationForSSID:
+ * @discussion This function removes Wi-Fi configuration.
+ *   If the joinOnce property was set to YES, invoking this method will disassociate from the Wi-Fi network
+ *   after the configuration is removed.
+ * @param SSID Wi-Fi SSID for which the configuration is to be deleted.
+ */
+- (void)removeConfigurationForSSID:(NSString *)SSID API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @method removeConfigurationForNetworkName:
+ * @discussion This function removes Wi-Fi configuration.
+ * @param domainName HS2.0 domainName for which the configuration is to be deleted.
+ */
+- (void)removeConfigurationForHS20DomainName:(NSString *)domainName API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+
+/*!
+ * @method getConfiguredSSIDsWithCompletionHandler:
+ * @discussion This function returns array of SSIDs and HS2.0 Domain Names that the calling application has configured.
+ *   It returns nil if there are no networks configurred by the calling application.
+ */
+- (void)getConfiguredSSIDsWithCompletionHandler:(void (^)(NSArray<NSString *> *))completionHandler API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEHotspotHelper.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEHotspotHelper.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEHotspotHelper.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEHotspotHelper.h	2018-05-31 01:41:14.000000000 -0700
@@ -0,0 +1,529 @@
+/*
+ * Copyright (c) 2015, 2018 Apple Inc.
+ * All rights reserved.
+ */
+
+/*!
+ * @file NEHotspotHelper.h
+ *
+ * @discussion
+ *   The NEHotspotHelper interface allows an application to
+ *   participate in the process of joining Wi-Fi/hotspot networks. Such an
+ *   application is referred to as a HotspotHelper. A HotspotHelper receives
+ *   commands to be processed in the background that allow it to participate
+ *   in the Hotspot Network state machine.
+ *
+ *   When a network is joined initially, the state machine enters
+ *   the Evaluating state. In that state, each HotspotHelper receives a
+ *   command of type Evaluate. If one or more helpers indicates that it
+ *   is able to handle the network, the one with the highest confidence
+ *   level is chosen before entering the Authenticating state. As an
+ *   optimization, the first helper to assert a high confidence wins and
+ *   the state machine ignores the other helpers.
+ *
+ *   If no helpers claim the network, the state machine enters the
+ *   Authenticated state.
+ *
+ *   In the Authenticating state, the chosen helper is given a command of type
+ *   Authenticate. The helper is expected to perform whatever network
+ *   processing is required to make the network available for general
+ *   network traffic. If the authentication is successful, the helper
+ *   indicates that with a Success result. The state machine enters the
+ *   Authenticated state.
+ *
+ *   On a network that has been authenticated by a helper, the state machine
+ *   enters the Maintaining state when the network is joined again, and also
+ *   periodically while the system remains associated with the network. In the
+ *   Maintaining state, the helper is expected to perform whatever network
+ *   operations are required to determine if the network is still able to
+ *   carry general network traffic. If that is the case, the helper returns
+ *   Success. If not, and authentication is again required, it returns
+ *   AuthenticationRequired to cause the state machine to re-enter the
+ *   Authenticating state.
+ *
+ *   In the Authenticating state, if the helper determines that it requires
+ *   user interaction to proceed, the helper first arranges to alert
+ *   the user via a UserLocalNotification, then returns a result of
+ *   UIRequired. The state machine enters the PresentingUI state.
+ *
+ *   In the PresentingUI state, the helper is given a command of type
+ *   PresentUI. The application is not kept running in the background
+ *   in this state: PresentingUI relies on the user bringing the application
+ *   to the foreground manually or via the UILocalNotification. Once the
+ *   application has the required information, it returns Success to
+ *   enter the Authenticated state.
+ *
+ *   The HotspotHelper may also receive a FilterScanList command at any time,
+ *   in addition to a state machine command as described above. In its response,
+ *   the helper indicates which of the networks in the scan list it can
+ *   confidently handle.
+ *
+ * @ignorefuncmacro NS_OPTIONS
+ * @ignorefuncmacro NS_ENUM
+ */
+
+#import <Foundation/Foundation.h>
+#import <os/availability.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+#if defined(__cplusplus)
+#define NEHS_EXPORT extern "C"
+#else
+#define NEHS_EXPORT extern
+#endif
+
+/*!
+ * @typedef NEHotspotHelperCommandType
+ * @abstract The type of the NEHotspotHelperCommand object.
+ * @const kNEHotspotHelperCommandTypeNone Placeholder for the null command.
+ * @const kNEHotspotHelperCommandTypeFilterScanList Filter the Wi-Fi scan list.
+ * @const kNEHotspotHelperCommandTypeEvaluate Evaluate the network.
+ * @const kNEHotspotHelperCommandTypeAuthenticate Authenticate to the network.
+ * @const kNEHotspotHelperCommandTypePresentUI Present user interface.
+ * @const kNEHotspotHelperCommandTypeMaintain Maintain the network.
+ * @const kNEHotspotHelperCommandTypeLogoff Logoff the network.
+ */
+typedef NS_ENUM(NSInteger, NEHotspotHelperCommandType) {
+	kNEHotspotHelperCommandTypeNone				= 0,
+	kNEHotspotHelperCommandTypeFilterScanList	= 1,
+	kNEHotspotHelperCommandTypeEvaluate			= 2,
+	kNEHotspotHelperCommandTypeAuthenticate		= 3,
+	kNEHotspotHelperCommandTypePresentUI		= 4,
+	kNEHotspotHelperCommandTypeMaintain			= 5,
+	kNEHotspotHelperCommandTypeLogoff			= 6,
+} API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @typedef NEHotspotHelperResult
+ * @abstract The result of processing the NEHotspotHelperCommand.
+ * @discussion The HotspotHelper provides the result of
+ *   processing the NEHotspotHelperCommand when it instantiates
+ *   its NEHotspotHelperResponse.
+ * @const kNEHotspotHelperResultSuccess The operation was successful.
+ * @const kNEHotspotHelperResultFailure The operation failed.
+ * @const kNEHotspotHelperResultUIRequired The operation requires user
+ *   interaction. This result is only valid in response to a command with type
+ *   kNEHotspotHelperCommandTypeAuthenticate.
+ * @const kNEHotspotHelperResultCommandNotRecognized The helper did not
+ *   recognize the command type.
+ * @const kNEHotspotHelperResultAuthenticationRequired The network requires
+ *   authentication again. This result is only valid in response to a
+ *   command with type kNEHotspotHelperCommandTypeMaintain.
+ * @const kNEHotspotHelperResultUnsupportedNetwork After attempting to
+ *   authenticate, the helper determined that it can't perform the
+ *   authentication. This result is only valid in response to commands of type
+ *   kNEHotspotHelperCommandTypeAuthenticate and
+ *   kNEHotspotHelperCommandTypePresentUI.
+ * @const kNEHotspotHelperResultTemporaryFailure The helper determined that
+ *   it is temporarily unable to perform the authentication.
+ *   This result is only valid in response to commands of type
+ *   kNEHotspotHelperCommandTypeAuthenticate and
+ *   kNEHotspotHelperCommandTypePresentUI.
+ */
+typedef NS_ENUM(NSInteger, NEHotspotHelperResult) {
+	kNEHotspotHelperResultSuccess				= 0,
+	kNEHotspotHelperResultFailure				= 1,
+	kNEHotspotHelperResultUIRequired			= 2,
+	kNEHotspotHelperResultCommandNotRecognized	= 3,
+	kNEHotspotHelperResultAuthenticationRequired= 4,
+	kNEHotspotHelperResultUnsupportedNetwork	= 5,
+	kNEHotspotHelperResultTemporaryFailure		= 6,
+} API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @typedef NEHotspotHelperConfidence
+ * @abstract
+ *   The HotspotHelper's confidence in its ability to handle the network.
+ * @discussion
+ *   The HotspotHelper indicates its confidence in being able to handle the
+ *   given hotspot network.
+ * @const kNEHotspotHelperConfidenceNone The helper is unable to handle
+ *   the network.
+ * @const kNEHotspotHelperConfidenceLow The helper has some confidence
+ *   in being able to handle the network.
+ * @const kNEHotspotHelperConfidenceHigh The helper has high confidence
+ *   in being able to handle the network.
+ */
+typedef NS_ENUM(NSInteger, NEHotspotHelperConfidence) {
+	kNEHotspotHelperConfidenceNone		= 0,
+	kNEHotspotHelperConfidenceLow		= 1,
+	kNEHotspotHelperConfidenceHigh		= 2,
+} API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @interface NEHotspotNetwork
+ * @discussion
+ *   The NEHotspotNetwork class conveys information about the
+ *   network to the HotspotHelper. When the HotspotHelper is asked
+ *   to evaluate the current network or filter the Wi-Fi scan list, it
+ *   annotates the NEHotspotNetwork via the setConfidence method.
+ */
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+@interface NEHotspotNetwork : NSObject
+
+/*!
+ * @property SSID
+ * @discussion The SSID for the Wi-Fi network.
+ */
+@property (readonly) NSString * SSID
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property BSSID
+ * @discussion The BSSID for the Wi-Fi network.
+ */
+@property (readonly) NSString * BSSID
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property signalStrength
+ * @discussion
+ *   The signal strength for the Wi-Fi network. The value lies within
+ *   the range 0.0 (weak/no signal) to 1.0 (strong signal).
+ */
+@property (readonly) double signalStrength
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property secure
+ * @discussion Indicates whether the network is secure
+ */
+@property (readonly, getter=isSecure) BOOL secure
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property autoJoined
+ * @discussion
+ *   Indicates whether the network was joined automatically
+ *   (YES) or joined by the user (NO).
+ */
+@property (readonly, getter=didAutoJoin) BOOL autoJoined
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property justJoined
+ * @discussion
+ *   Indicates whether the network was just joined. Useful in the
+ *   Maintaining state to differentiate whether the Maintain command
+ *   is for the initial join, or the subsequent periodic callback.
+ */
+@property (readonly, getter=didJustJoin) BOOL justJoined
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property chosenHelper
+ * @discussion
+ *   Indicates whether the HotspotHelper is the chosen helper for
+ *   the network. The NEHotspotNetwork must have been instantiated via a
+ *   call to the +[NEHotspotHelper supportedNetworkInterfaces] method. This
+ *   is useful to restore state after the HotspotHelper application is quit
+ *   and restarted.
+ */
+@property (readonly, getter=isChosenHelper) BOOL chosenHelper
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @method setConfidence
+ * @abstract
+ *   Indicate the confidence in being able to handle the network.
+ * @discussion
+ *   Use this method to indicate the confidence in being able to
+ *   successfully authenticate to the given network. Used in the response
+ *   to the kNEHotspotHelperCommandTypeEvaluate and
+ *   kNEHotspotHelperCommandTypeFilterScanList commands.
+ */
+- (void)setConfidence:(NEHotspotHelperConfidence)confidence
+	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @method setPassword
+ * @abstract
+ *   Provide the password for a secure network
+ * @discussion
+ *   The HotspotHelper may set a password for a secure network. The format
+ *   password string must adhere to IEEE 802.11 guidelines appropriate for
+ *   the particular security scheme.
+ *
+ *   Used only in the response to the kNEHotspotHelperCommandTypeFilterScanList
+ *   command.
+ */
+- (void)setPassword:(NSString *)password
+	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+@end
+
+@class NEHotspotHelperResponse;
+@class NWTCPConnection;
+@class NWUDPSession;
+@class NWEndpoint;
+
+/*!
+ * @interface NEHotspotHelperCommand
+ * @discussion
+ *   An NEHotspotHelperCommand object is provided to the helper's
+ *   command handler block. The HotspotHelper processes the command
+ *   instantiates an NEHotspotHelperResponse object, sets the annotated
+ *   network or networkList (Evaluate/FilterScanList only),
+ *   then delivers it.
+ */
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+@interface NEHotspotHelperCommand : NSObject
+
+/*!
+ * @property commandType
+ * @discussion
+ *   The type of the command.
+ */
+@property (readonly) NEHotspotHelperCommandType commandType
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property network
+ * @discussion
+ *   The network associated with the command. May be nil.
+ */
+@property (readonly, nullable) NEHotspotNetwork * network
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @property networkList
+ * @discussion
+ *   The list of networks associated with a command. Will be nil unless
+ *   the command type is kNEHotspotHelperCommandTypeFilterScanList.
+ *   This property returns an NSArray of NEHotspotNetwork.
+ */
+@property (readonly, nullable) NSArray<NEHotspotNetwork *> * networkList
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @method createResponse:
+ * @abstract
+ *   Create a response to the command.
+ * @discussion
+ *   Instantiate an NEHotspotHelperResponse for the command.
+ * @return
+ *   NEHotspotHelperResponse with the specified result.
+ */
+- (NEHotspotHelperResponse *)createResponse:(NEHotspotHelperResult)result
+	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @method createTCPConnection
+ * @abstract
+ *   Create a new TCP connection over the interface associated with the command.
+ * @discussion
+ *   Instantiate an NWTCPConnection to the specified endpoint
+ *   bound to the network interface associated with the command.
+ * @return
+ *   non-nil NWTCPConnection object if successful, nil otherwise
+ */
+- (NWTCPConnection *)createTCPConnection:(NWEndpoint *)endpoint
+	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @method createUDPSession
+ * @abstract
+ *   Create a new UDP session over the interface associated with the command.
+ * @discussion
+ *   Instantiate an NWUDPSession to the specified endpoint
+ *   bound to the network interface associated with the command.
+ * @return
+ *   non-nil NWUDPSession object if successful, nil otherwise
+ */
+- (NWUDPSession *)createUDPSession:(NWEndpoint *)endpoint
+	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+@end
+
+/*!
+ * @interface NEHotspotHelperResponse
+ * @discussion
+ *   The HotspotHelper creates an NEHotspotHelperResponse object to provide
+ *   the results of running the corresponding NEHotspotHelperCommand.
+ */
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+@interface NEHotspotHelperResponse : NSObject
+
+/*!
+ * @method setNetwork
+ * @abstract
+ *   Set the network that conveys the confidence level.
+ * @discussion
+ *   Provide the annotated NEHotspotNetwork object in the response to the
+ *   kNEHotspotHelperCommandTypeEvaluate command. The helper sets the
+ *   confidence in the network object to indicate its ability to handle
+ *   the current network.
+ */
+- (void)setNetwork:(NEHotspotNetwork *)network
+	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @method setNetworkList
+ * @abstract
+ *   Set the list of handled networks.
+ * @discussion
+ *   Provide an NSArray of annotated NEHotspotNetwork objects in response
+ *   to the kNEHotspotHelperCommandTypeFilterScanList command.
+ *   The helper provides the list of network objects that it is capable of
+ *   handling with at least low confidence. Networks that it has no
+ *   confidence in handling should not be specified.
+ */
+- (void)setNetworkList:(NSArray<NEHotspotNetwork *> *)networkList
+	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @method deliver
+ * @abstract
+ *   Delivers the response to the command.
+ * @discussion
+ *   Deliver the NEHotspotHelperResponse to the HotspotHelper infrastructure.
+ */
+- (void)deliver
+	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+@end
+
+/*!
+ * @typedef NEHotspotHelperHandler
+ * @abstract
+ *   The type definition for the HotspotHelper's command handler block.
+ * @discussion
+ *   The application provides a block of this type when it
+ *   invokes the +[NEHotspotHelper registerWithOptions:queue:handler] method.
+ *   The block is invoked every time there is a command to be processed.
+ */
+typedef void (^NEHotspotHelperHandler)(NEHotspotHelperCommand * cmd)
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+NEHS_EXPORT
+/*!
+ * @const kNEHotspotHelperOptionDisplayName
+ * @abstract
+ *   The string displayed in Wi-Fi Settings for a network handled by
+ *   the application.
+ * @discussion
+ *   This key specifies the display name for the application, if an alternate
+ *   name is desired.  If this property is not specified, the application's
+ *   name is used.
+ *
+ *   This name appears in Settings -> Wi-Fi underneath the Wi-Fi network
+ *   name if the helper indicated that it was able to handle the network.
+ */
+const NSString * kNEHotspotHelperOptionDisplayName
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @interface NEHotspotHelper
+ * @discussion
+ *   The NEHotspotHelper class allows an application to register itself as a
+ *   HotspotHelper.
+ */
+API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+@interface NEHotspotHelper : NSObject
+
+/*!
+ * @method registerWithOptions:queue:handler
+ * @abstract
+ *   Register the application as a HotspotHelper.
+ * @discussion
+ *   Once this API is invoked successfully, the application becomes
+ *   eligible to be launched in the background and participate in
+ *   various hotspot related functions.
+ *
+ *   This function should be called once when the application starts up.
+ *   Invoking it again will have no effect and result in FALSE being returned.
+ *
+ *   The 'options' dictionary may be nil, or contain the single property
+ *   kNEHotspotHelperOptionDisplayName.
+ *
+ * @param options If not nil, 'options' is an NSDictionary containing
+ *   kNEHotspotHelperOption* keys (currently just
+ *   kNEHotspotHelperOptionDisplayName).
+ * @param queue The dispatch_queue_t to invoke the handle block on.
+ * @param handler The NEHotspotHelperHandler block to execute to process
+ *   helper commands.
+ * @return
+ *   YES if the registration was successful, NO otherwise.
+ * @note Notes
+ * @note 1
+ *   The application's Info.plist MUST include a UIBackgroundModes array
+ *   containing 'network-authentication'.
+ * @note 2
+ *   The application MUST set 'com.apple.developer.networking.HotspotHelper'
+ *   as one of its entitlements. The value of the entitlement is a boolean
+ *   value true.
+ */
++ (BOOL)registerWithOptions:(nullable NSDictionary<NSString *,NSObject *> *)options
+					  queue:(dispatch_queue_t)queue
+					handler:(NEHotspotHelperHandler)handler
+	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @method logoff:
+ * @abstract
+ *   Terminate the authentication session.
+ * @discussion
+ *   The application invokes this method when it wants to logoff from the
+ *   current network. Invoking this method causes an NEHotspotHelperCommand
+ *   of type kNEHotspotHelperCommandTypeLogoff to be issued to the application's
+ *   'handler' block (see +[NEHotspotHelper registerWithOptions:queue:handler]).
+ *
+ *   'network' must correspond to the currently associated Wi-Fi network
+ *   i.e. it must have come from the NEHotspotHelperCommand's 'network' property
+ *   or from the +[NEHotspotHelper supportedInterfaces] method.
+ * @return
+ *   YES if the logoff command was successfully queued, NO otherwise.
+ * @note Notes
+ * @note 1
+ *   The application MUST NOT actually logoff from the network until it
+ *   receives the command to logoff.
+ * @note 2
+ *   After the application invokes -[NEHotspotHelperResponse deliver] indicating
+ *   kNEHotspotHelperResultSuccess, the Wi-Fi network is disassociated.
+ */
++ (BOOL)logoff:(NEHotspotNetwork *)network
+	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+/*!
+ * @method supportedNetworkInterfaces
+ * @abstract
+ *   Return the list of network interfaces managed by the
+ *   HotspotHelper infrastructure.
+ * @discussion
+ *   Each network interface is represented by an NEHotspotNetwork object.
+ *   Currently, the returned array contains exactly one NEHotspotNetwork
+ *   object representing the Wi-Fi interface.
+ *
+ *   The main purpose of this method is to allow a HotspotHelper to provide
+ *   accurate status in its UI at times when it has not been given a command
+ *   to process. This method coupled with -[NEHotspotNetwork isChosenHelper]
+ *   allows the application to know whether it is the one that is handling
+ *   the current network.
+ * @return
+ *   nil if no network interfaces are being managed,
+ *   non-nil NSArray of NEHotspotNetwork objects otherwise.
+ */
++ (NSArray *_Nullable)supportedNetworkInterfaces /* of NEHotspotNetwork */
+	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+
+@end
+
+/*!
+ * @category NSMutableURLRequest(NEHotspotHelper)
+ * @discussion
+ *   Extend NSMutableURLRequest to include a method to bind the
+ *   request to the network interface associated with the specified
+ *   NEHotspotHelperCommand object.
+ */
+@interface NSMutableURLRequest (NEHotspotHelper)
+/*!
+ * @method bindToHotspotHelperCommand:
+ * @discussion
+ *   Binds the NSMutableURLRequest to the network interface associated with
+ *   the NEHotspotHelperCommand object.
+ */
+- (void)bindToHotspotHelperCommand:(NEHotspotHelperCommand *)command
+	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEIPv4Settings.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEIPv4Settings.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEIPv4Settings.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEIPv4Settings.h	2018-05-31 01:40:38.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2013-2015 Apple Inc.
+ * Copyright (c) 2013-2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -24,7 +24,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NEIPv4Settings : NSObject <NSSecureCoding,NSCopying>
 
 /*!
@@ -34,31 +34,31 @@
  * @param subnetMasks An array of IPv4 subnet masks represented as dotted decimal strings.
  * @return The initialized object.
  */
-- (instancetype)initWithAddresses:(NSArray<NSString *> *)addresses subnetMasks:(NSArray<NSString *> *)subnetMasks NS_AVAILABLE(10_11, 9_0);
+- (instancetype)initWithAddresses:(NSArray<NSString *> *)addresses subnetMasks:(NSArray<NSString *> *)subnetMasks API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property addresses
  * @discussion An array of IPv4 addresses represented as dotted decimal strings. These addresses will be set on the virtual interface used by the VPN tunnel.
  */
-@property (readonly) NSArray<NSString *> *addresses NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSArray<NSString *> *addresses API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property subnetMasks
  * @discussion An array of IPv4 subnet masks represented as dotted decimal strings. These subnet masks will be set along with their corresponding addresses from the addresses array on the virtual interface used by the VPN tunnel.
  */
-@property (readonly) NSArray<NSString *> *subnetMasks NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSArray<NSString *> *subnetMasks API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property includedRoutes
  * @discussion An array of NEIPv4Route objects. Traffic matching these routes will be routed through the virtual interface used by the VPN tunnel.
  */
-@property (copy, nullable) NSArray<NEIPv4Route *> *includedRoutes NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSArray<NEIPv4Route *> *includedRoutes API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property excludedRoutes
  * @discussion An array of NEIPv4Route objects. Traffic matching these routes will be routed through the current primary physical interface of the device.
  */
-@property (copy, nullable) NSArray<NEIPv4Route *> *excludedRoutes NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSArray<NEIPv4Route *> *excludedRoutes API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
@@ -68,7 +68,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NEIPv4Route : NSObject <NSSecureCoding,NSCopying>
 
 /*!
@@ -78,31 +78,31 @@
  * @param subnetMask The subnet mask of the destination network.
  * @return The initialized NEIPv4Route.
  */
-- (instancetype)initWithDestinationAddress:(NSString *)address subnetMask:(NSString *)subnetMask NS_AVAILABLE(10_11, 9_0);
+- (instancetype)initWithDestinationAddress:(NSString *)address subnetMask:(NSString *)subnetMask API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property destinationAddress
  * @discussion An IPv4 address represented as a dotted decimal string. 
  */
-@property (readonly) NSString *destinationAddress NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSString *destinationAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property destinationSubnetMask
  * @discussion An IPv4 subnet mask represented as a dotted decimal string. This mask in combination with the destinationAddress property is used to determine the destination network of the route.
  */
-@property (readonly) NSString *destinationSubnetMask NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSString *destinationSubnetMask API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property gatewayAddress
  * @discussion The IPv4 address of the route's gateway. If this property is nil then the route's gateway will be set to the tunnel's virtual interface.
  */
-@property (copy, nullable) NSString *gatewayAddress NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSString *gatewayAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method defaultRoute
  * @return A route object that represents the IPv4 default route.
  */
-+ (NEIPv4Route * const)defaultRoute NS_AVAILABLE(10_11, 9_0);
++ (NEIPv4Route * const)defaultRoute API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEIPv6Settings.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEIPv6Settings.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEIPv6Settings.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEIPv6Settings.h	2018-05-19 01:44:14.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2013-2015 Apple Inc.
+ * Copyright (c) 2013-2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -24,7 +24,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NEIPv6Settings : NSObject <NSSecureCoding,NSCopying>
 
 /*!
@@ -34,31 +34,31 @@
  * @param networkPrefixLengths An array of NSNumber objects each containing the length in bits of the network prefix of the corresponding address in the addresses parameter.
  * @return The initialized object.
  */
-- (instancetype)initWithAddresses:(NSArray<NSString *> *)addresses networkPrefixLengths:(NSArray<NSNumber *> *)networkPrefixLengths NS_AVAILABLE(10_11, 9_0);
+- (instancetype)initWithAddresses:(NSArray<NSString *> *)addresses networkPrefixLengths:(NSArray<NSNumber *> *)networkPrefixLengths API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property addresses
  * @discussion An array of IPv6 addresses represented strings. These addresses will be set on the virtual interface used by the VPN tunnel.
  */
-@property (readonly) NSArray<NSString *> *addresses NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSArray<NSString *> *addresses API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property networkPrefixLengths
  * @discussion An array of NSNumber objects each representing the length in bits of the network prefix of the corresponding address in the addresses property.
  */
-@property (readonly) NSArray<NSNumber *> *networkPrefixLengths NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSArray<NSNumber *> *networkPrefixLengths API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property includedRoutes
  * @discussion An array of NEIPv6Route objects. Traffic matching these routes will be routed through the virtual interface used by the VPN tunnel.
  */
-@property (copy, nullable) NSArray<NEIPv6Route *> *includedRoutes NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSArray<NEIPv6Route *> *includedRoutes API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property excludedRoutes
  * @discussion An array of NEIPv6Route objects. Traffic matching these routes will be routed through the current primary physical interface of the device.
  */
-@property (copy, nullable) NSArray<NEIPv6Route *> *excludedRoutes NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSArray<NEIPv6Route *> *excludedRoutes API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
@@ -68,7 +68,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0))
 @interface NEIPv6Route : NSObject <NSSecureCoding,NSCopying>
 
 /*!
@@ -78,31 +78,31 @@
  * @param networkPrefixLength A number containing the length in bits of the network prefix of the destination network.
  * @return The initialized NEIPv6Route.
  */
-- (instancetype)initWithDestinationAddress:(NSString *)address networkPrefixLength:(NSNumber *)networkPrefixLength NS_AVAILABLE(10_11, 9_0);
+- (instancetype)initWithDestinationAddress:(NSString *)address networkPrefixLength:(NSNumber *)networkPrefixLength API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property destinationAddress
  * @discussion An IPv6 address represented as a string.
  */
-@property (readonly) NSString *destinationAddress NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSString *destinationAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property destinationNetworkPrefixLength
  * @discussion A number containing the length in bits of the network prefix of the destination network. This prefix in combination with the destinationAddress property is used to determine the destination network of the route.
  */
-@property (readonly) NSNumber *destinationNetworkPrefixLength NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSNumber *destinationNetworkPrefixLength API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property gatewayAddress
  * @discussion The IPv6 address of the route's gateway. If this property is nil then the route's gateway will be set to the tunnel's virtual interface.
  */
-@property (copy, nullable) NSString *gatewayAddress NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSString *gatewayAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method defaultRoute
  * @return A route object that represents the IPv6 default route.
  */
-+ (NEIPv6Route * const)defaultRoute NS_AVAILABLE(10_11, 9_0);
++ (NEIPv6Route * const)defaultRoute API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEOnDemandRule.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEOnDemandRule.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEOnDemandRule.h	2018-04-27 19:15:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEOnDemandRule.h	2018-05-31 01:40:38.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2013-2015 Apple Inc.
+ * Copyright (c) 2013-2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -33,7 +33,7 @@
 	NEOnDemandRuleActionEvaluateConnection = 3,
 	/*! @const NEOnDemandRuleActionIgnore Do not start the VPN connection, and leave the VPN connection in its current state */
 	NEOnDemandRuleActionIgnore = 4,
-} NS_ENUM_AVAILABLE(10_11, 8_0);
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @typedef NEOnDemandRuleInterfaceType
@@ -41,14 +41,14 @@
  */
 typedef NS_ENUM(NSInteger, NEOnDemandRuleInterfaceType) {
 	/*! @const NEOnDemandRuleInterfaceTypeAny */
-	NEOnDemandRuleInterfaceTypeAny NS_ENUM_AVAILABLE(10_11, 9_0) = 0,
+	NEOnDemandRuleInterfaceTypeAny API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos) = 0,
 	/*! @const NEOnDemandRuleInterfaceTypeEthernet Wired Ethernet */
-	NEOnDemandRuleInterfaceTypeEthernet NS_ENUM_AVAILABLE(10_11, NA) = 1,
+	NEOnDemandRuleInterfaceTypeEthernet API_AVAILABLE(macos(10.11)) API_PROHIBITED(ios, watchos, tvos) = 1,
 	/*! @const NEOnDemandRuleInterfaceTypeWiFi WiFi */
-	NEOnDemandRuleInterfaceTypeWiFi NS_ENUM_AVAILABLE(10_11, 8_0) = 2,
+	NEOnDemandRuleInterfaceTypeWiFi API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos) = 2,
 	/*! @const NEOnDemandRuleInterfaceTypeCellular Cellular */
-	NEOnDemandRuleInterfaceTypeCellular NS_ENUM_AVAILABLE(NA, 8_0) = 3,
-} NS_ENUM_AVAILABLE(10_11, 8_0);
+	NEOnDemandRuleInterfaceTypeCellular API_AVAILABLE(ios(8.0)) API_PROHIBITED(macos, watchos, tvos) = 3,
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @interface NEOnDemandRule
@@ -58,44 +58,44 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 8_0)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
 @interface NEOnDemandRule : NSObject <NSSecureCoding,NSCopying>
 
 /*!
  * @property action
  * @discussion The rule's action
  */
-@property (readonly) NEOnDemandRuleAction action NS_AVAILABLE(10_11, 8_0);
+@property (readonly) NEOnDemandRuleAction action API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property DNSSearchDomainMatch
  * @discussion An array of NSString objects. If the current default search domain is equal to one of the strings in this array and all of the other conditions in the rule match, then the rule matches. If this property is nil (the default), then the current default search domain does not factor into the rule match.
  */
-@property (copy, nullable) NSArray<NSString *> *DNSSearchDomainMatch NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSArray<NSString *> *DNSSearchDomainMatch API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property DNSServerAddressMatch
  * @discussion An array of DNS server IP addresses represented as NSString objects. If each of the current default DNS servers is equal to one of the strings in this array and all of the other conditions in the rule match, then the rule matches. If this property is nil (the default), then the default DNS servers do not factor into the rule match.
  */
-@property (copy, nullable) NSArray<NSString *> *DNSServerAddressMatch NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSArray<NSString *> *DNSServerAddressMatch API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property interfaceTypeMatch
  * @discussion The type of interface that this rule matches. If the current primary network interface is of this type and all of the other conditions in the rule match, then the rule matches. If this property is 0 (the default), then the current primary interface type does not factor into the rule match.
  */
-@property NEOnDemandRuleInterfaceType interfaceTypeMatch NS_AVAILABLE(10_11, 8_0);
+@property NEOnDemandRuleInterfaceType interfaceTypeMatch API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property SSIDMatch
  * @discussion An array of NSString objects. If the Service Set Identifier (SSID) of the current primary connected network matches one of the strings in this array and all of the other conditions in the rule match, then the rule matches. If this property is nil (the default), then the current primary connected network SSID does not factor into the rule match.
  */
-@property (copy, nullable) NSArray<NSString *> *SSIDMatch NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSArray<NSString *> *SSIDMatch API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property probeURL
  * @discussion An HTTP or HTTPS URL. If a request sent to this URL results in a HTTP 200 OK response and all of the other conditions in the rule match, then then rule matches. If this property is nil (the default), then an HTTP request does not factor into the rule match.
  */
-@property (copy, nullable) NSURL *probeURL NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSURL *probeURL API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
@@ -107,7 +107,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 8_0)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
 @interface NEOnDemandRuleConnect : NEOnDemandRule
 @end
 
@@ -119,7 +119,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 8_0)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
 @interface NEOnDemandRuleDisconnect : NEOnDemandRule
 @end
 
@@ -131,7 +131,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 8_0)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
 @interface NEOnDemandRuleIgnore : NEOnDemandRule
 @end
 
@@ -143,14 +143,14 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 8_0)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
 @interface NEOnDemandRuleEvaluateConnection : NEOnDemandRule
 
 /*!
  * @property connectionRules
  * @discussion An array of NEEvaluateConnectionRule objects. Each NEEvaluateConnectionRule object is evaluated in order against the properties of the network connection being established.
  */
-@property (copy, nullable) NSArray<NEEvaluateConnectionRule *> *connectionRules NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSArray<NEEvaluateConnectionRule *> *connectionRules API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
@@ -163,7 +163,7 @@
 	NEEvaluateConnectionRuleActionConnectIfNeeded = 1,
 	/*! @const NEEvaluateConnectionRuleActionNeverConnect Do not start the VPN connection */
 	NEEvaluateConnectionRuleActionNeverConnect = 2,
-} NS_ENUM_AVAILABLE(10_11, 8_0);
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @interface NEEvaluateConnectionRule
@@ -171,38 +171,38 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 8_0)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
 @interface NEEvaluateConnectionRule : NSObject <NSSecureCoding,NSCopying>
 
 /*!
  * @method initWithMatchDomains:andAction
  * @discussion Initialize an NEEvaluateConnectionRule instance with a list of destination host domains and an action
  */
-- (instancetype)initWithMatchDomains:(NSArray<NSString *> *)domains andAction:(NEEvaluateConnectionRuleAction)action NS_AVAILABLE(10_11, 8_0);
+- (instancetype)initWithMatchDomains:(NSArray<NSString *> *)domains andAction:(NEEvaluateConnectionRuleAction)action API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property action
  * @discussion The action to take if the properties of the network connection being established match the rule.
  */
-@property (readonly) NEEvaluateConnectionRuleAction action NS_AVAILABLE(10_11, 8_0);
+@property (readonly) NEEvaluateConnectionRuleAction action API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property matchDomains
  * @discussion An array of NSString objects. If the host name of the destination of the network connection being established shares a suffix with one of the strings in this array, then the rule matches.
  */
-@property (readonly) NSArray<NSString *> *matchDomains NS_AVAILABLE(10_11, 8_0);
+@property (readonly) NSArray<NSString *> *matchDomains API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property useDNSServers
  * @discussion An array of NSString objects. If the rule matches the connection being established and the action is NEEvaluateConnectionRuleActionConnectIfNeeded, the DNS servers specified in this array are used to resolve the host name of the destination while evaluating connectivity to the destination. If the resolution fails for any reason, the VPN is started.
  */
-@property (copy, nullable) NSArray<NSString *> *useDNSServers NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSArray<NSString *> *useDNSServers API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property probeURL
  * @discussion An HTTP or HTTPS URL. If the rule matches the connection being established and the action is NEEvaluateConnectionRuleActionConnectIfNeeded and a request sent to this URL results in a response with an HTTP response code other than 200, then the VPN is started.
  */
-@property (copy, nullable) NSURL *probeURL NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSURL *probeURL API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelFlow.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelFlow.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelFlow.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelFlow.h	2018-05-19 01:44:14.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2015 Apple Inc.
+ * Copyright (c) 2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -24,7 +24,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NEPacketTunnelFlow : NSObject
 
 /*!
@@ -32,7 +32,7 @@
  * @discussion Read available IP packets from the flow.
  * @param completionHandler A block that will be executed to handle the packets. This block takes an array of NSData objects and an array of NSNumber objects. The NSData and NSNumber in corresponding indicies in the array represent one packet. If after handling the packets the caller wants to read more packets then the caller must call this method again.
  */
-- (void)readPacketsWithCompletionHandler:(void (^)(NSArray<NSData *> *packets, NSArray<NSNumber *> *protocols))completionHandler NS_AVAILABLE(10_11, 9_0);
+- (void)readPacketsWithCompletionHandler:(void (^)(NSArray<NSData *> *packets, NSArray<NSNumber *> *protocols))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method writePackets:completionHandler:
@@ -40,21 +40,21 @@
  * @param packets An array of NSData objects, each containing packet data to be written.
  * @param protocols An array of NSNumber objects. Each number contains the protocol of the packet in the corresponding index in the packets array.
  */
-- (BOOL)writePackets:(NSArray<NSData *> *)packets withProtocols:(NSArray<NSNumber *> *)protocols NS_AVAILABLE(10_11, 9_0);
+- (BOOL)writePackets:(NSArray<NSData *> *)packets withProtocols:(NSArray<NSNumber *> *)protocols API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method readPacketObjectsWithCompletionHandler:
  * @discussion Read available IP packets from the flow.
  * @param completionHandler A block that will be executed to handle the packets. This block takes an array of NEPacket objects. If after handling the packets the caller wants to read more packets then the caller must call this method again.
  */
-- (void)readPacketObjectsWithCompletionHandler:(void (^)(NSArray<NEPacket *> *packets))completionHandler NS_AVAILABLE(10_12, 10_0);
+- (void)readPacketObjectsWithCompletionHandler:(void (^)(NSArray<NEPacket *> *packets))completionHandler API_AVAILABLE(macos(10.12), ios(10.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method writePacketObjects:
  * @discussion Write multiple IP packets to the flow.
  * @param packets An array of NEPacket objects, each containing packet data and protocol family to be written.
  */
-- (BOOL)writePacketObjects:(NSArray<NEPacket *> *)packets NS_AVAILABLE(10_12, 10_0);
+- (BOOL)writePacketObjects:(NSArray<NEPacket *> *)packets API_AVAILABLE(macos(10.12), ios(10.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelNetworkSettings.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelNetworkSettings.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelNetworkSettings.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelNetworkSettings.h	2018-05-19 01:44:14.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2015 Apple Inc.
+ * Copyright (c) 2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -29,32 +29,32 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NEPacketTunnelNetworkSettings : NETunnelNetworkSettings
 
 /*!
  * @property IPv4Settings
  * @discussion An NEIPv4Settings object that contains the desired tunnel IPv4 settings.
  */
-@property (copy, nullable) NEIPv4Settings *IPv4Settings NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NEIPv4Settings *IPv4Settings API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property IPv6Settings
  * @discussion An NEIPv6Settings object that contains the desired tunnel IPv6 settings.
  */
-@property (copy, nullable) NEIPv6Settings *IPv6Settings NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NEIPv6Settings *IPv6Settings API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property tunnelOverheadBytes
  * @discussion An NSNumber object containing the number of bytes of overhead appended to each outbound packet through the tunnel. The MTU for the TUN interface is computed by subtracting this value from the MTU of the primary physical interface.
  */
-@property (copy, nullable) NSNumber *tunnelOverheadBytes NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSNumber *tunnelOverheadBytes API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property MTU
  * @discussion An NSNumber object containing the Maximum Transmission Unit (MTU) size in bytes to assign to the TUN interface. If this property is set, the tunnelOverheadBytes property is ignored.
  */
-@property (copy, nullable) NSNumber *MTU NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSNumber *MTU API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelProvider.h	2018-04-27 19:15:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelProvider.h	2018-05-19 01:44:14.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2015 Apple Inc.
+ * Copyright (c) 2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -31,7 +31,7 @@
  *
  * NEPacketTunnelProvider is part of NetworkExtension.framework.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NEPacketTunnelProvider : NETunnelProvider
 
 /*!
@@ -40,7 +40,7 @@
  * @param options A dictionary containing keys and values passed by the provider's containing app. If the containing app did not start the tunnel then this parameter will be nil.
  * @param completionHandler A block that must be called when the process of startingt the tunnel is complete. If the tunnel cannot be established then the subclass' implementation of this method must pass a non-nil NSError object to this block. A value of nil passed to the completion handler indicates that the tunnel was successfully established.
  */
-- (void)startTunnelWithOptions:(nullable NSDictionary<NSString *,NSObject *> *)options completionHandler:(void (^)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 9_0);
+- (void)startTunnelWithOptions:(nullable NSDictionary<NSString *,NSObject *> *)options completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method stopTunnelWithReason:completionHandler:
@@ -48,20 +48,20 @@
  * @param reason An NEProviderStopReason indicating why the tunnel is being stopped.
  * @param completionHandler A block that must be called when the tunnel is completely torn down.
  */
-- (void)stopTunnelWithReason:(NEProviderStopReason)reason completionHandler:(void (^)(void))completionHandler NS_AVAILABLE(10_11, 9_0);
+- (void)stopTunnelWithReason:(NEProviderStopReason)reason completionHandler:(void (^)(void))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method cancelTunnelWithError:
  * @discussion This function is called by tunnel provider implementations to initiate tunnel destruction when a network error is encountered that renders the tunnel no longer viable. Subclasses should not override this method.
  * @param error An NSError object containing details about the error that the tunnel provider implementation encountered.
  */
-- (void)cancelTunnelWithError:(nullable NSError *)error NS_AVAILABLE(10_11, 9_0);
+- (void)cancelTunnelWithError:(nullable NSError *)error API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property packetFlow
  * @discussion An NEPacketFlow object that the tunnel provider implementation should use to receive packets from the network stack and inject packets into the network stack. Every time the tunnel is started the packet flow object is in an initialized state and must be explicitly opened before any packets can be received or injected.
  */
-@property (readonly) NEPacketTunnelFlow *packetFlow NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NEPacketTunnelFlow *packetFlow API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method createTCPConnectionThroughTunnelToEndpoint:enableTLS:TLSParameters:delegate:
@@ -73,7 +73,7 @@
  * @param delegate An object to use as the connection delegate. This object should conform to the NWTCPConnectionAuthenticationDelegate protocol.
  * @return An NWTCPConnection object.
  */
-- (NWTCPConnection *)createTCPConnectionThroughTunnelToEndpoint:(NWEndpoint *)remoteEndpoint enableTLS:(BOOL)enableTLS TLSParameters:(nullable NWTLSParameters *)TLSParameters delegate:(nullable id)delegate NS_AVAILABLE(10_11, 9_0);
+- (NWTCPConnection *)createTCPConnectionThroughTunnelToEndpoint:(NWEndpoint *)remoteEndpoint enableTLS:(BOOL)enableTLS TLSParameters:(nullable NWTLSParameters *)TLSParameters delegate:(nullable id)delegate API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method createUDPSessionThroughTunnelToEndpoint:fromEndpoint:
@@ -82,7 +82,7 @@
  * @param localEndpoint An NWHostEndpoint object that specifies the local IP address endpoint to use as the source endpoint of the UDP session.
  * @return An NWUDPSession object.
  */
-- (NWUDPSession *)createUDPSessionThroughTunnelToEndpoint:(NWEndpoint *)remoteEndpoint fromEndpoint:(nullable NWHostEndpoint *)localEndpoint NS_AVAILABLE(10_11, 9_0);
+- (NWUDPSession *)createUDPSessionThroughTunnelToEndpoint:(NWEndpoint *)remoteEndpoint fromEndpoint:(nullable NWHostEndpoint *)localEndpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProvider.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProvider.h	2018-05-19 01:44:14.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2015 Apple Inc.
+ * Copyright (c) 2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -53,7 +53,7 @@
 	NEProviderStopReasonUserSwitch = 13,
 	/*! @const NEProviderStopReasonConnectionFailed Failed to establish connection. */
 	NEProviderStopReasonConnectionFailed = 14,
-} NS_AVAILABLE(10_11, 9_0);
+} API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @file NEProvider.h
@@ -70,7 +70,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NEProvider : NSObject
 
 /*!
@@ -78,13 +78,13 @@
  * @discussion This function is called by the framework when the system is about to go to sleep. Subclass developers can override this method to implement custom behavior such as closing connections or pausing some network activity.
  * @param completionHandler When the method is finished handling the sleep event it must execute this completion handler.
  */
-- (void)sleepWithCompletionHandler:(void (^)(void))completionHandler NS_AVAILABLE(10_11, 9_0);
+- (void)sleepWithCompletionHandler:(void (^)(void))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method wake
  * @discussion This function is called by the framework immediately after the system wakes up from sleep. Subclass developers can override this method to implement custom behavior such as re-establishing connections or resuming some network activity.
  */
-- (void)wake NS_AVAILABLE(10_11, 9_0);
+- (void)wake API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method createTCPConnectionToEndpoint:enableTLS:TLSParameters:delegate:
@@ -95,7 +95,7 @@
  * @param delegate An object to use as the connections delegate. This object should conform to the NWTCPConnectionAuthenticationDelegate protocol.
  * @return An NWTCPConnection object.
  */
-- (NWTCPConnection *)createTCPConnectionToEndpoint:(NWEndpoint *)remoteEndpoint enableTLS:(BOOL)enableTLS TLSParameters:(nullable NWTLSParameters *)TLSParameters delegate:(nullable id)delegate NS_AVAILABLE(10_11, 9_0);
+- (NWTCPConnection *)createTCPConnectionToEndpoint:(NWEndpoint *)remoteEndpoint enableTLS:(BOOL)enableTLS TLSParameters:(nullable NWTLSParameters *)TLSParameters delegate:(nullable id)delegate API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method createUDPSessionToEndpoint:fromEndpoint:
@@ -104,7 +104,7 @@
  * @param localEndpoint An NWHostEndpoint object that specifies the local IP address endpoint to use as the source endpoint of the UDP session.
  * @return An NWUDPSession object.
  */
-- (NWUDPSession *)createUDPSessionToEndpoint:(NWEndpoint *)remoteEndpoint fromEndpoint:(nullable NWHostEndpoint *)localEndpoint NS_AVAILABLE(10_11, 9_0);
+- (NWUDPSession *)createUDPSessionToEndpoint:(NWEndpoint *)remoteEndpoint fromEndpoint:(nullable NWHostEndpoint *)localEndpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method displayMessage:completionHandler:
@@ -112,13 +112,13 @@
  * @param message The message to be displayed.
  * @param completionHandler A block that is executed when the user acknowledges the message. If this method is called on a NEFilterDataProvider instance or the message cannot be displayed, then the completion handler block will be executed immediately with success parameter set to NO. If the message was successfully displayed to the user, then the completion handler block is executed with the success parameter set to YES when the user dismisses the message.
  */
-- (void)displayMessage:(NSString *)message completionHandler:(void (^)(BOOL success))completionHandler NS_AVAILABLE(10_12, 10_0);
+- (void)displayMessage:(NSString *)message completionHandler:(void (^)(BOOL success))completionHandler API_DEPRECATED_WITH_REPLACEMENT("UILocalNotification", macos(10.12, 10.14), ios(10.0, 12.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property defaultPath
  * @discussion The current default path for connections created by the provider. Use KVO to watch for network changes.
  */
-@property (readonly, nullable) NWPath *defaultPath NS_AVAILABLE(10_11, 9_0);
+@property (readonly, nullable) NWPath *defaultPath API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProxySettings.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProxySettings.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProxySettings.h	2018-04-27 19:05:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProxySettings.h	2018-05-31 01:40:38.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2013-2015 Apple Inc.
+ * Copyright (c) 2013-2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -22,7 +22,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NEProxyServer : NSObject <NSSecureCoding,NSCopying>
 
 /*!
@@ -31,37 +31,37 @@
  * @param address The string representation of the proxy server IP address.
  * @param port The TCP port of the proxy server.
  */
-- (instancetype)initWithAddress:(NSString *)address port:(NSInteger)port NS_AVAILABLE(10_11, 9_0);
+- (instancetype)initWithAddress:(NSString *)address port:(NSInteger)port API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property address
  * @discussion The string representation of the proxy server IP address.
  */
-@property (readonly) NSString *address NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSString *address API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property port
  * @discussion The TCP port of the proxy server.
  */
-@property (readonly) NSInteger port NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSInteger port API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property authenticationRequired
  * @discussion A flag indicating if the server requires authentication credentials.
  */
-@property BOOL authenticationRequired NS_AVAILABLE(10_11, 9_0);
+@property BOOL authenticationRequired API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property username
  * @discussion The username portion of the authentication credential to use when communicating with the proxy server.
  */
-@property (copy, nullable) NSString *username NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSString *username API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property password
  * @discussion The password portion of the authentication credential to use when communicating with the proxy server. This property is only saved persistently if the username property is non-nil and non-empty and if the authenticationRequired flag is set.
  */
-@property (copy, nullable) NSString *password NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSString *password API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
@@ -71,68 +71,68 @@
  *
  * NEProxySettings is used in the context of a Network Extension configuration to specify the proxy that should be used for network traffic when the Network Extension is active.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NEProxySettings : NSObject <NSSecureCoding,NSCopying>
 
 /*!
  * @property autoProxyConfigurationEnabled
  * @discussion A boolean indicating if proxy auto-configuration is enabled.
  */
-@property BOOL autoProxyConfigurationEnabled NS_AVAILABLE(10_11, 9_0);
+@property BOOL autoProxyConfigurationEnabled API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property proxyAutoConfigurationURL
  * @discussion A URL specifying where the PAC script is located.
  */
-@property (copy, nullable) NSURL *proxyAutoConfigurationURL NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSURL *proxyAutoConfigurationURL API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property proxyAutoConfigurationJavaScript
  * @discussion A string containing the PAC JavaScript source code.
  */
-@property (copy, nullable) NSString *proxyAutoConfigurationJavaScript NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSString *proxyAutoConfigurationJavaScript API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property HTTPEnabled
  * @discussion A boolean indicating if the static HTTP proxy is enabled.
  */
-@property BOOL HTTPEnabled NS_AVAILABLE(10_11, 9_0);
+@property BOOL HTTPEnabled API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property HTTPServer
  * @discussion A NEProxyServer object containing the HTTP proxy server settings.
  */
-@property (copy, nullable) NEProxyServer *HTTPServer NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NEProxyServer *HTTPServer API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property HTTPSEnabled
  * @discussion A boolean indicating if the static HTTPS proxy is enabled.
  */
-@property BOOL HTTPSEnabled NS_AVAILABLE(10_11, 9_0);
+@property BOOL HTTPSEnabled API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property HTTPSServer
  * @discussion A NEProxyServer object containing the HTTPS proxy server settings.
  */
-@property (copy, nullable) NEProxyServer *HTTPSServer NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NEProxyServer *HTTPSServer API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property excludeSimpleHostnames
  * @discussion A flag indicating if the proxy settings should not be used for network destinations specified using single-label host names.
  */
-@property BOOL excludeSimpleHostnames NS_AVAILABLE(10_11, 9_0);
+@property BOOL excludeSimpleHostnames API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property exceptionList
  * @discussion An array of domain strings. If the destination host name of a connection shares a suffix with one of these strings then the proxy settings will not be used for the connection.
  */
-@property (copy, nullable) NSArray<NSString *> *exceptionList NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSArray<NSString *> *exceptionList API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property matchDomains
  * @discussion An array of domain strings. If the destination host name of a connection shares a suffix with one of these strings then the proxy settings will be used for the connection. Otherwise the proxy settings will not be used. If this property is nil then all connections to which the Network Extension applies will use the proxy settings.
  */
-@property (copy, nullable) NSArray<NSString *> *matchDomains NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSArray<NSString *> *matchDomains API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelNetworkSettings.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelNetworkSettings.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelNetworkSettings.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelNetworkSettings.h	2018-05-19 01:44:14.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2015 Apple Inc.
+ * Copyright (c) 2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -23,7 +23,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NETunnelNetworkSettings : NSObject <NSSecureCoding,NSCopying>
 
 /*!
@@ -31,25 +31,25 @@
  * @discussion This function initializes a newly-allocated NETunnelNetworkSettings object with a given tunnel remote address.
  * @param address The address of the remote endpoint that is providing the tunnel service.
  */
-- (instancetype)initWithTunnelRemoteAddress:(NSString *)address NS_AVAILABLE(10_11, 9_0);
+- (instancetype)initWithTunnelRemoteAddress:(NSString *)address API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property tunnelRemoteAddress
  * @discussion A string containing the IP address of the remote endpoint that is providing the tunnel service.
  */
-@property (readonly) NSString *tunnelRemoteAddress NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSString *tunnelRemoteAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property DNSSettings
  * @discussion An NEDNSSettings object that contains the desired tunnel DNS settings.
  */
-@property (copy, nullable) NEDNSSettings *DNSSettings NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NEDNSSettings *DNSSettings API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property proxySettings
  * @discussion An NEProxySettings object that contains the desired tunnel proxy settings.
  */
-@property (copy, nullable) NEProxySettings *proxySettings NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NEProxySettings *proxySettings API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProvider.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProvider.h	2018-05-31 01:41:15.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2015 Apple Inc.
+ * Copyright (c) 2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -39,7 +39,7 @@
 	NETunnelProviderErrorNetworkSettingsCanceled = 2,
 	/*! @const NETunnelProviderErrorNetworkSettingsFailed The request to set/clear the tunnel network settings failed. */
 	NETunnelProviderErrorNetworkSettingsFailed = 3,
-} NS_ENUM_AVAILABLE(10_11, 9_0);
+} API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @typedef NETunnelProviderRoutingMethod
@@ -50,11 +50,11 @@
 	NETunnelProviderRoutingMethodDestinationIP = 1,
 	/*! @const NETunnelProviderRoutingMethodSourceApplication Route network traffic to the tunnel based on source application */
 	NETunnelProviderRoutingMethodSourceApplication = 2,
-} NS_ENUM_AVAILABLE(10_11, 9_0);
+} API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 
 /*! @const NETunnelProviderErrorDomain The tunnel provider error domain */
-NETUNNELPROVIDER_EXPORT NSString * const NETunnelProviderErrorDomain NS_AVAILABLE(10_11, 9_0);
+NETUNNELPROVIDER_EXPORT NSString * const NETunnelProviderErrorDomain API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @interface NETunnelProvider
@@ -62,7 +62,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NETunnelProvider : NEProvider
 
 /*!
@@ -71,7 +71,7 @@
  * @param messageData An NSData object containing the message sent by the container app.
  * @param completionHandler A block that the method can execute to send a response to the container app. If this parameter is non-nil then the method implementation should always execute the block. If this parameter is nil then the method implementation should treat this as an indication that the container app is not expecting a response.
  */
-- (void)handleAppMessage:(NSData *)messageData completionHandler:(nullable void (^)(NSData * __nullable responseData))completionHandler NS_AVAILABLE(10_11, 9_0);
+- (void)handleAppMessage:(NSData *)messageData completionHandler:(nullable void (^)(NSData * __nullable responseData))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method setTunnelNetworkSettings:completionHandler:
@@ -79,31 +79,31 @@
  * @param tunnelNetworkSettings An NETunnelNetworkSettings object containing all of the desired network settings for the tunnel. Pass nil to clear out the current network settings.
  * @param completionHandler A block that will be called by the framework when the process of setting or clearing the network settings is complete. If an error occurred during the process of setting or clearing the IP network settings then a non-nill NSError object will be passed to this block containing error details.
  */
-- (void)setTunnelNetworkSettings:(nullable NETunnelNetworkSettings *)tunnelNetworkSettings completionHandler:(nullable void (^)( NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 9_0);
+- (void)setTunnelNetworkSettings:(nullable NETunnelNetworkSettings *)tunnelNetworkSettings completionHandler:(nullable void (^)( NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property protocolConfiguration
  * @discussion An NEVPNProtocol object containing the provider's current configuration. The value of this property may change during the lifetime of the tunnel provided by this NETunnelProvider, KVO can be used to detect when changes occur.  For different protocol types, this property will contain the corresponding subclass.   For NEVPNProtocolTypePlugin protocol type, this property will contain the NETunnelProviderProtocol subclass.  For NEVPNProtocolTypeIKEv2 protocol type, this property will contain the NEVPNProtocolIKEv2 subclass.
  */
-@property (readonly) NEVPNProtocol *protocolConfiguration NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NEVPNProtocol *protocolConfiguration API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property appRules
  * @discussion An array of NEAppRule objects specifying which applications are currently being routed through the tunnel provided by this NETunnelProvider. If application-based routing is not enabled for the tunnel, then this property is set to nil. 
  */
-@property (readonly, nullable) NSArray<NEAppRule *> *appRules NS_AVAILABLE(10_11, 9_0);
+@property (readonly, nullable) NSArray<NEAppRule *> *appRules API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property routingMethod
  * @discussion The method by which network traffic is routed to the tunnel. The default is NETunnelProviderRoutingMethodDestinationIP.
  */
-@property (readonly) NETunnelProviderRoutingMethod routingMethod NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NETunnelProviderRoutingMethod routingMethod API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property reasserting
  * @discussion A flag that indicates to the framework if this NETunnelProvider is currently re-establishing the tunnel. Setting this flag will cause the session status visible to the user to change to "Reasserting". Clearing this flag will change the user-visible status of the session back to "Connected". Setting and clearing this flag only has an effect if the session is in the "Connected" state.
  */
-@property BOOL reasserting NS_AVAILABLE(10_11, 9_0);
+@property BOOL reasserting API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderManager.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderManager.h	2018-05-19 01:44:14.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2015 Apple Inc.
+ * Copyright (c) 2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -27,7 +27,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NETunnelProviderManager : NEVPNManager
 
 /*!
@@ -35,19 +35,19 @@
  * @discussion This function asynchronously reads all of the NETunnelProvider configurations created by the calling app that have previously been saved to disk and returns them as NETunnelProviderManager objects.
  * @param completionHandler A block that takes an array NETunnelProviderManager objects. The array passed to the block may be empty if no NETunnelProvider configurations were successfully read from the disk.  The NSError passed to this block will be nil if the load operation succeeded, non-nil otherwise.
  */
-+ (void)loadAllFromPreferencesWithCompletionHandler:(void (^)(NSArray<NETunnelProviderManager *> * __nullable managers, NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 9_0);
++ (void)loadAllFromPreferencesWithCompletionHandler:(void (^)(NSArray<NETunnelProviderManager *> * __nullable managers, NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method copyAppRules
  * @discussion This function returns an array of NEAppRule objects.
  */
-- (nullable NSArray<NEAppRule *> *)copyAppRules NS_AVAILABLE(10_11, 9_0);
+- (nullable NSArray<NEAppRule *> *)copyAppRules API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property routingMethod
  * @discussion The method by which network traffic is routed to the tunnel. The default is NETunnelProviderRoutingMethodDestinationIP.
  */
-@property (readonly) NETunnelProviderRoutingMethod routingMethod NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NETunnelProviderRoutingMethod routingMethod API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderProtocol.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderProtocol.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderProtocol.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderProtocol.h	2018-05-19 01:44:14.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2015 Apple Inc.
+ * Copyright (c) 2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -24,20 +24,20 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NETunnelProviderProtocol : NEVPNProtocol
 
 /*!
  * @property providerConfiguration
  * @discussion A dictionary containing NETunnelProvider vendor-specific configuration parameters. This dictionary is passed as-is to NETunnelProviders when a tunnel is started.
  */
-@property (copy, nullable) NSDictionary<NSString *,id> *providerConfiguration NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSDictionary<NSString *,id> *providerConfiguration API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property providerBundleIdentifier
  * @discussion A string containing the bundle identifier of the NETunnelProvider to be used by this configuration.
  */
-@property (copy, nullable) NSString *providerBundleIdentifier NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSString *providerBundleIdentifier API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderSession.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderSession.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderSession.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderSession.h	2018-05-19 01:44:14.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2015 Apple Inc.
+ * Copyright (c) 2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -18,7 +18,7 @@
  * This API is part of NetworkExtension.framework.
  */
 
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NETunnelProviderSession : NEVPNConnection
 
 /*!
@@ -30,13 +30,13 @@
  *    2. NEVPNErrorConfigurationDisabled
  * @return YES if the tunnel was started successfully, NO if an error occurred.
  */
-- (BOOL)startTunnelWithOptions:(nullable NSDictionary<NSString *,id> *)options andReturnError:(NSError **)error NS_AVAILABLE(10_11, 9_0);
+- (BOOL)startTunnelWithOptions:(nullable NSDictionary<NSString *,id> *)options andReturnError:(NSError **)error API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method stopTunnel
  * @discussion This function is used to stop the tunnel. The tunnel disconnect process is started and this function returns immediately.
  */
-- (void)stopTunnel NS_AVAILABLE(10_11, 9_0);
+- (void)stopTunnel API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method sendProviderMessage:responseHandler:
@@ -48,8 +48,8 @@
  * @param responseHandler A block that handles the response. Can be set to nil if no response is expected.
  * @return YES if the message was sent successfully, NO if an error occurred.
  */
-- (BOOL)sendProviderMessage:(NSData *)messageData returnError:(NSError **)error responseHandler:(nullable void (^)( NSData * __nullable responseData))responseHandler NS_AVAILABLE(10_11, 9_0);
+- (BOOL)sendProviderMessage:(NSData *)messageData returnError:(NSError **)error responseHandler:(nullable void (^)( NSData * __nullable responseData))responseHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
-NS_ASSUME_NONNULL_END
\ No newline at end of file
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNConnection.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNConnection.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNConnection.h	2018-04-27 19:15:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNConnection.h	2018-05-31 01:40:38.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2013-2015 Apple Inc.
+ * Copyright (c) 2013-2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -32,16 +32,16 @@
     NEVPNStatusReasserting = 4,
     /*! @const NEVPNStatusDisconnecting The VPN is disconnecting. */
     NEVPNStatusDisconnecting = 5,
-} NS_ENUM_AVAILABLE(10_11, 8_0);
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*! @const NEVPNStatusDidChangeNotification Name of the NSNotification that is posted when the VPN status changes. */
-NEVPN_EXPORT NSString * const NEVPNStatusDidChangeNotification NS_AVAILABLE(10_11, 8_0);
+NEVPN_EXPORT NSString * const NEVPNStatusDidChangeNotification API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*! @const NEVPNConnectionStartOptionUsername Specify this key in the options dictionary passed to startVPNTunnelWithOptions:returningError: to override the username saved in the configuration. The value is a string */
-NEVPN_EXPORT NSString * const NEVPNConnectionStartOptionUsername NS_AVAILABLE(10_11, 9_0);
+NEVPN_EXPORT NSString * const NEVPNConnectionStartOptionUsername API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*! @const NEVPNConnectionStartOptionPassword Specify this key in the options dictionary passed to startVPNTunnelWithOptions:returningError: to override the password saved in the configuration. The value is a string */
-NEVPN_EXPORT NSString * const NEVPNConnectionStartOptionPassword NS_AVAILABLE(10_11, 9_0);
+NEVPN_EXPORT NSString * const NEVPNConnectionStartOptionPassword API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @interface NEVPNConnection
@@ -49,7 +49,7 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 8_0)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
 @interface NEVPNConnection : NSObject
 
 /*!
@@ -60,7 +60,7 @@
  *    2. NEVPNErrorConfigurationDisabled
  * @return YES if the VPN tunnel was started successfully, NO if an error occurred.
  */
-- (BOOL)startVPNTunnelAndReturnError:(NSError **)error NS_AVAILABLE(10_11, 8_0);
+- (BOOL)startVPNTunnelAndReturnError:(NSError **)error API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method startVPNTunnelWithOptions:andReturnError:
@@ -74,31 +74,31 @@
  *    2. NEVPNErrorConfigurationDisabled
  * @return YES if the VPN tunnel was started successfully, NO if an error occurred.
  */
-- (BOOL)startVPNTunnelWithOptions:(nullable NSDictionary<NSString *,NSObject *> *)options andReturnError:(NSError **)error NS_AVAILABLE(10_11, 9_0);
+- (BOOL)startVPNTunnelWithOptions:(nullable NSDictionary<NSString *,NSObject *> *)options andReturnError:(NSError **)error API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method stopVPNTunnel:
  * @discussion This function is used to stop the VPN tunnel. The VPN tunnel disconnect process is started and this function returns immediately.
  */
-- (void)stopVPNTunnel NS_AVAILABLE(10_11, 8_0);
+- (void)stopVPNTunnel API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property status
  * @discussion The current status of the VPN.
  */
-@property (readonly) NEVPNStatus status NS_AVAILABLE(10_11, 8_0);
+@property (readonly) NEVPNStatus status API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property connectedDate
  * @discussion The date and time when the connection status changed to NEVPNStatusConnected. This property is nil if the connection is not fully established.
  */
-@property (readonly, nullable) NSDate *connectedDate NS_AVAILABLE(10_11, 9_0);
+@property (readonly, nullable) NSDate *connectedDate API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property manager
  * @discussion The NEVPNManager associated with this NEVPNConnection.
  */
-@property (readonly) NEVPNManager *manager NS_AVAILABLE(10_12, 10_0);
+@property (readonly) NEVPNManager *manager API_AVAILABLE(macos(10.12), ios(10.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNManager.h	2018-04-27 19:15:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNManager.h	2018-05-31 01:41:15.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2013-2015 Apple Inc.
+ * Copyright (c) 2013-2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -16,7 +16,7 @@
  * This API is used to create VPN configurations. The VPN tunnel can be started manually, or On Demand rules can be created that will start the VPN tunnel automatically when specific network events occur.
  */
 
-#if !TARGET_OS_IPHONE && !TARGET_IPHONE_SIMULATOR
+#if TARGET_OS_OSX
 #import <Security/Security.h>
 #endif
 
@@ -49,13 +49,13 @@
     NEVPNErrorConfigurationReadWriteFailed = 5,
     /*! @const NEVPNErrorConfigurationUnknown An unknown configuration error occurred. */
     NEVPNErrorConfigurationUnknown = 6,
-} NS_ENUM_AVAILABLE(10_11, 8_0);
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*! @const NEVPNErrorDomain The VPN error domain */
-NEVPN_EXPORT NSString * const NEVPNErrorDomain NS_AVAILABLE(10_11, 8_0);
+NEVPN_EXPORT NSString * const NEVPNErrorDomain API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*! @const NEVPNConfigurationChangeNotification Name of the NSNotification that is posted when the VPN configuration changes. */
-NEVPN_EXPORT NSString * const NEVPNConfigurationChangeNotification NS_AVAILABLE(10_11, 8_0);
+NEVPN_EXPORT NSString * const NEVPNConfigurationChangeNotification API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @interface NEVPNManager
@@ -65,28 +65,28 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 8_0)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
 @interface NEVPNManager : NSObject
 
 /*!
  * @method sharedManager
  * @return The singleton NEVPNManager object for the calling process.
  */
-+ (NEVPNManager *)sharedManager NS_AVAILABLE(10_11, 8_0);
++ (NEVPNManager *)sharedManager API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method loadFromPreferencesWithCompletionHandler:
  * @discussion This function loads the current VPN configuration from the caller's VPN preferences.
  * @param completionHandler A block that will be called on the main thread when the load operation is completed. The NSError passed to this block will be nil if the load operation succeeded, non-nil otherwise.
  */
-- (void)loadFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 8_0);
+- (void)loadFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method removeFromPreferencesWithCompletionHandler:
  * @discussion This function removes the VPN configuration from the caller's VPN preferences. If the VPN is enabled, has VPN On Demand enabled, and has VPN On Demand rules, the VPN is disabled and the VPN On Demand rules are de-activated.
  * @param completionHandler A block that will be called on the main thread when the remove operation is completed. The NSError passed to this block will be nil if the remove operation succeeded, non-nil otherwise.
  */
-- (void)removeFromPreferencesWithCompletionHandler:(nullable void (^)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 8_0);
+- (void)removeFromPreferencesWithCompletionHandler:(nullable void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method saveToPreferencesWithCompletionHandler:
@@ -94,58 +94,58 @@
  *
  * @param completionHandler A block that will be called on the main thread when the save operation is completed. The NSError passed to this block will be nil if the save operation succeeded, non-nil otherwise.
  */
-- (void)saveToPreferencesWithCompletionHandler:(nullable void (^)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 8_0);
+- (void)saveToPreferencesWithCompletionHandler:(nullable void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
-#if !TARGET_OS_IPHONE && !TARGET_IPHONE_SIMULATOR
+#if TARGET_OS_OSX
 /*!
  * @method setAuthorization:
  * @discussion This function sets an authorization object that can be used to obtain the authorization rights necessary to modify the system VPN configuration.
  * @param authorization The AuthorizationRef to use to obtain rights.
  */
-- (void)setAuthorization:(AuthorizationRef)authorization NS_AVAILABLE(10_11, NA);
+- (void)setAuthorization:(AuthorizationRef)authorization API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 
 /*!
  * @property onDemandRules
  * @discussion An array of NEOnDemandRule objects.
  */
-@property (copy, nullable) NSArray<NEOnDemandRule *> *onDemandRules NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSArray<NEOnDemandRule *> *onDemandRules API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property onDemandEnabled
  * @discussion Toggles VPN On Demand.
  */
-@property (getter=isOnDemandEnabled) BOOL onDemandEnabled NS_AVAILABLE(10_11, 8_0);
+@property (getter=isOnDemandEnabled) BOOL onDemandEnabled API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property localizedDescription
  * @discussion A string containing a description of the VPN.
  */
-@property (copy, nullable) NSString *localizedDescription NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSString *localizedDescription API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property protocol
  * @discussion An NEVPNProtocol object containing the protocol-specific portion of the VPN configuration.
  */
-@property (strong, nullable) NEVPNProtocol *protocol NS_DEPRECATED(10_11, 10_11, 8_0, 9_0, "Use protocolConfiguration instead");
+@property (strong, nullable) NEVPNProtocol *protocol API_DEPRECATED_WITH_REPLACEMENT("Use protocolConfiguration instead", macos(10.11, 10.11), ios(8.0, 9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property protocolConfiguration
  * @discussion An NEVPNProtocol object containing the protocol-specific portion of the VPN configuration.
  */
-@property (strong, nullable) NEVPNProtocol *protocolConfiguration NS_AVAILABLE(10_11, 9_0);
+@property (strong, nullable) NEVPNProtocol *protocolConfiguration API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property connection
  * @discussion The NEVPNConnection object used for controlling the VPN tunnel.
  */
-@property (readonly) NEVPNConnection *connection NS_AVAILABLE(10_11, 8_0);
+@property (readonly) NEVPNConnection *connection API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property enabled
  * @discussion Toggles the enabled status of the VPN. Setting this property will disable VPN configurations of other apps. This property will be set to NO  when other VPN configurations are enabled.
  */
-@property (getter=isEnabled) BOOL enabled NS_AVAILABLE(10_11, 8_0);
+@property (getter=isEnabled) BOOL enabled API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocol.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocol.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocol.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocol.h	2018-05-19 01:44:14.000000000 -0700
@@ -1,7 +1,7 @@
 /*
  * NEVPNProtocol.h
  *
- * Copyright (c) 2013-2015 Apple Inc.
+ * Copyright (c) 2013-2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -21,56 +21,56 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 8_0)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
 @interface NEVPNProtocol : NSObject <NSCopying,NSSecureCoding>
 
 /*!
  * @property serverAddress
  * @discussion The VPN server. Depending on the protocol, may be an IP address, host name, or URL.
  */
-@property (copy, nullable) NSString *serverAddress NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSString *serverAddress API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property username
  * @discussion The username component of the VPN authentication credential.
  */
-@property (copy, nullable) NSString *username NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSString *username API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property passwordReference
  * @discussion The password component of the VPN authentication credential. The value is a persistent reference to a keychain item with the kSecClassGenericPassword class.
  */
-@property (copy, nullable) NSData *passwordReference NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSData *passwordReference API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property identityReference
  * @discussion The certificate and private key component of the VPN authentication credential. The value is a persistent reference to a keychain item with the kSecClassIdentity class.
  */
-@property (copy, nullable) NSData *identityReference NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NSData *identityReference API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property identityData
  * @discussion The PKCS12 data for the VPN authentication identity. The value is a NSData in PKCS12 format.
  */
-@property (copy, nullable) NSData *identityData NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSData *identityData API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property identityDataPassword 
  * @discussion The password to be used to decrypt the PKCS12 identity data.
  */
-@property (copy, nullable) NSString *identityDataPassword NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSString *identityDataPassword API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property disconnectOnSleep
  * @discussion If YES, the VPN connection will be disconnected when the device goes to sleep. The default is NO.
  */
-@property BOOL disconnectOnSleep NS_AVAILABLE(10_11, 8_0);
+@property BOOL disconnectOnSleep API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property proxySettings
  * @discussion An NEProxySettings object containing the proxy settings to use for connections routed through the tunnel.
  */
-@property (copy, nullable) NEProxySettings *proxySettings NS_AVAILABLE(10_11, 9_0);
+@property (copy, nullable) NEProxySettings *proxySettings API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h	2018-05-19 01:44:14.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2014-2015 Apple Inc.
+ * Copyright (c) 2014-2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -25,10 +25,10 @@
 	/*! @const NEVPNIKEv2EncryptionAlgorithmAES256 Advanced Encryption Standard 256 bit (AES256) */
 	NEVPNIKEv2EncryptionAlgorithmAES256 = 4,
 	/*! @const NEVPNIKEv2EncryptionAlgorithmAES128GCM Advanced Encryption Standard 128 bit (AES128GCM) */
-	NEVPNIKEv2EncryptionAlgorithmAES128GCM NS_ENUM_AVAILABLE(10_11, 8_3) = 5,
+	NEVPNIKEv2EncryptionAlgorithmAES128GCM API_AVAILABLE(macos(10.11), ios(8.3)) API_PROHIBITED(watchos, tvos) = 5,
 	/*! @const NEVPNIKEv2EncryptionAlgorithmAES256GCM Advanced Encryption Standard 256 bit (AES256GCM) */
-	NEVPNIKEv2EncryptionAlgorithmAES256GCM NS_ENUM_AVAILABLE(10_11, 8_3) = 6,
-} NS_ENUM_AVAILABLE(10_11, 8_0);
+	NEVPNIKEv2EncryptionAlgorithmAES256GCM API_AVAILABLE(macos(10.11), ios(8.3)) API_PROHIBITED(watchos, tvos) = 6,
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @typedef NEVPNIKEv2IntegrityAlgorithm
@@ -45,7 +45,7 @@
 	NEVPNIKEv2IntegrityAlgorithmSHA384 = 4,
 	/*! @const NEVPNIKEv2IntegrityAlgorithmSHA512 SHA-2 512 bit */
 	NEVPNIKEv2IntegrityAlgorithmSHA512 = 5,
-} NS_ENUM_AVAILABLE(10_11, 8_0);
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @typedef NEVPNIKEv2DeadPeerDetectionRate
@@ -60,7 +60,7 @@
 	NEVPNIKEv2DeadPeerDetectionRateMedium = 2,
 	/*! @const NEVPNIKEv2DeadPeerDetectionRateHigh Run dead peer detection once every 1 minute. If the peer does not respond, retry 5 times at 1 second intervals before declaring the peer dead */
 	NEVPNIKEv2DeadPeerDetectionRateHigh = 3,
-} NS_ENUM_AVAILABLE(10_11, 8_0);
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @typedef NEVPNIKEv2DiffieHellmanGroup
@@ -91,7 +91,7 @@
 	NEVPNIKEv2DiffieHellmanGroup20 = 20,
 	/*! @const NEVPNIKEv2DiffieHellmanGroup21 Diffie Hellman group 21 (521-bit random ECP) */
 	NEVPNIKEv2DiffieHellmanGroup21 = 21,
-} NS_ENUM_AVAILABLE(10_11, 8_0);
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @typedef NEVPNIKEv2CertificateType
@@ -106,7 +106,7 @@
     NEVPNIKEv2CertificateTypeECDSA384 = 3,
     /*! @const NEVPNIKEv2CertificateTypeECDSA521 ECDSA with p-521 curve */
     NEVPNIKEv2CertificateTypeECDSA521 = 4,
-} NS_ENUM_AVAILABLE(10_11, 8_3);
+} API_AVAILABLE(macos(10.11), ios(8.3)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @typedef NEVPNIKEv2TLSVersion
@@ -121,7 +121,7 @@
 	NEVPNIKEv2TLSVersion1_1 = 2,
 	/*! @const NEVPNIKEv2TLSVersion1_0 TLS 1.2 */
 	NEVPNIKEv2TLSVersion1_2 = 3,
-} NS_ENUM_AVAILABLE(10_13, 11_0);
+} API_AVAILABLE(macos(10.13), ios(11.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @class NEVPNIKEv2SecurityAssociationParameters
@@ -129,32 +129,32 @@
  *
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 8_0)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
 @interface NEVPNIKEv2SecurityAssociationParameters : NSObject <NSSecureCoding,NSCopying>
 
 /*!
  * @property encryptionAlgorithm
  * @discussion The algorithm used by the Security Association to encrypt and decrypt data. Default is NEVPNIKEv2EncryptionAlgorithm3DES.
  */
-@property NEVPNIKEv2EncryptionAlgorithm encryptionAlgorithm NS_AVAILABLE(10_11, 8_0);
+@property NEVPNIKEv2EncryptionAlgorithm encryptionAlgorithm API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property integrityAlgorithm
  * @discussion The algorithm used by the Security Association to verify the integrity of data. Default is NEVPNIKEv2IntegrityAlgorithmSHA96. The IKE psedo-random function algorithm will be inferred based on the integrity algorithm.
  */
-@property NEVPNIKEv2IntegrityAlgorithm integrityAlgorithm NS_AVAILABLE(10_11, 8_0);
+@property NEVPNIKEv2IntegrityAlgorithm integrityAlgorithm API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property diffieHellmanGroup
  * @discussion The Diffie Hellman group used by the Security Association. Default is NEVPNIKEv2DiffieHellmanGroup2.
  */
-@property NEVPNIKEv2DiffieHellmanGroup diffieHellmanGroup NS_AVAILABLE(10_11, 8_0);
+@property NEVPNIKEv2DiffieHellmanGroup diffieHellmanGroup API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property lifetimeMinutes
  * @discussion The life time of the Security Association, in minutes. Default is 60 for IKE Security Associations, and 30 for Child Security Associations. Before the lifetime is reached, IKEv2 will attempt to rekey the Security Association to maintain the connection.
  */
-@property int32_t lifetimeMinutes NS_AVAILABLE(10_11, 8_0);
+@property int32_t lifetimeMinutes API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
@@ -165,92 +165,92 @@
  * Instances of this class use IKE version 2 for key negotiation.
  * Instances of this class are thread safe.
  */
-NS_CLASS_AVAILABLE(10_11, 8_0)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
 @interface NEVPNProtocolIKEv2 : NEVPNProtocolIPSec
 
 /*!
  * @property deadPeerDetectionRate
  * @discussion How frequently the IKEv2 client will run the dead peer detection algorithm.  Default is NEVPNIKEv2DeadPeerDetectionRateMedium.
  */
-@property NEVPNIKEv2DeadPeerDetectionRate deadPeerDetectionRate NS_AVAILABLE(10_11, 8_0);
+@property NEVPNIKEv2DeadPeerDetectionRate deadPeerDetectionRate API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property serverCertificateIssuerCommonName
  * @discussion A string containing the Subject Common Name field of the Certificate Authority certificate that issued the IKEv2 server's certificate.
  */
-@property (copy, nullable) NSString *serverCertificateIssuerCommonName NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSString *serverCertificateIssuerCommonName API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property serverCertificateCommonName
  * @discussion A string containing the value to verify in the IKEv2 server certificate's Subject Common Name field.
  */
-@property (copy, nullable) NSString *serverCertificateCommonName NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSString *serverCertificateCommonName API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property certificateType
  * @discussion contains the type of certificate if an certificate is configured.  Default is RSA.
  */
-@property NEVPNIKEv2CertificateType certificateType NS_AVAILABLE(10_11, 8_3);
+@property NEVPNIKEv2CertificateType certificateType API_AVAILABLE(macos(10.11), ios(8.3)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property useConfigurationAttributeInternalIPSubnet
  * @discussion Boolean indicating if client should use INTERNAL_IP4_SUBNET / INTERNAL_IP6_SUBNET attributes.  Default is False.
  */
-@property BOOL useConfigurationAttributeInternalIPSubnet NS_AVAILABLE(10_11, 9_0);
+@property BOOL useConfigurationAttributeInternalIPSubnet API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property IKESecurityAssociationParameters
  * @discussion Parameters for the IKE SA
  */
-@property (readonly) NEVPNIKEv2SecurityAssociationParameters *IKESecurityAssociationParameters NS_AVAILABLE(10_11, 8_0);
+@property (readonly) NEVPNIKEv2SecurityAssociationParameters *IKESecurityAssociationParameters API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property childSecurityAssociationParameters
  * @discussion Parameters for the child SA
  */
-@property (readonly) NEVPNIKEv2SecurityAssociationParameters *childSecurityAssociationParameters NS_AVAILABLE(10_11, 8_0);
+@property (readonly) NEVPNIKEv2SecurityAssociationParameters *childSecurityAssociationParameters API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property disableMOBIKE
  * @discussion Disable MOBIKE negotiation. Default is NO.
  */
-@property BOOL disableMOBIKE NS_AVAILABLE(10_11, 9_0);
+@property BOOL disableMOBIKE API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property disableRedirect
  * @discussion Disable Server Redirect. Default is NO.
  */
-@property BOOL disableRedirect NS_AVAILABLE(10_11, 9_0);
+@property BOOL disableRedirect API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property enablePFS
  * @discussion Enable Perfect Forward Secrecy. Default is NO.
  */
-@property BOOL enablePFS NS_AVAILABLE(10_11, 9_0);
+@property BOOL enablePFS API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property enableRevocationCheck
  * @discussion Enable certificate revocation check. Default is NO.
  */
-@property BOOL enableRevocationCheck NS_AVAILABLE(10_11, 9_0);
+@property BOOL enableRevocationCheck API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property strictRevocationCheck
  * @discussion Require positive certificate revocation check response for peer certificate validation to pass. Default is NO.
  */
-@property BOOL strictRevocationCheck NS_AVAILABLE(10_11, 9_0);
+@property BOOL strictRevocationCheck API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property minimumTLSVersion
  * @discussion Sets a minimum TLS version to allow for EAP-TLS authentication. Default is NEVPNIKEv2TLSVersionDefault.
  */
-@property NEVPNIKEv2TLSVersion minimumTLSVersion NS_AVAILABLE(10_13, 11_0);
+@property NEVPNIKEv2TLSVersion minimumTLSVersion API_AVAILABLE(macos(10.13), ios(11.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property maximumTLSVersion
  * @discussion Sets a maximum TLS version to allow for EAP-TLS authentication. Default is NEVPNIKEv2TLSVersionDefault.
  */
-@property NEVPNIKEv2TLSVersion maximumTLSVersion NS_AVAILABLE(10_13, 11_0);
+@property NEVPNIKEv2TLSVersion maximumTLSVersion API_AVAILABLE(macos(10.13), ios(11.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIPSec.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIPSec.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIPSec.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIPSec.h	2018-05-19 01:44:14.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2013-2015 Apple Inc.
+ * Copyright (c) 2013-2015, 2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -22,7 +22,7 @@
 	NEVPNIKEAuthenticationMethodCertificate = 1,
 	/*! @const NEVPNIKEAuthenticationMethodSharedSecret Use a shared secret as the authentication credential */
 	NEVPNIKEAuthenticationMethodSharedSecret = 2,
-} NS_ENUM_AVAILABLE(10_11, 8_0);
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @interface NEVPNProtocolIPSec
@@ -30,14 +30,14 @@
  *
  * Instances of this class use IKE version 1 for key negotiation.
  */
-NS_CLASS_AVAILABLE(10_11, 8_0)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
 @interface NEVPNProtocolIPSec : NEVPNProtocol
 
 /*!
  * @property authenticationMethod
  * @discussion The method used to authenticate with the IPSec server. Note that if this property is set to NEVPNIKEAuthenticationMethodNone, extended authentication will still be negotiated if useExtendedAuthentication is set to YES.
  */
-@property NEVPNIKEAuthenticationMethod authenticationMethod NS_AVAILABLE(10_11, 8_0);
+@property NEVPNIKEAuthenticationMethod authenticationMethod API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property useExtendedAuthentication
@@ -45,25 +45,25 @@
  *   For IKE version 1, when this flag is set X-Auth authentication will be negotiated as part of the IKE session, using the username and password properties as the credential.
  *   For IKE version 2, when this flag is set EAP authentication will be negotiated as part of the IKE session, using the username, password, and/or identity properties as the credential depending on which EAP method the server requires.
  */
-@property BOOL useExtendedAuthentication NS_AVAILABLE(10_11, 8_0);
+@property BOOL useExtendedAuthentication API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property sharedSecretReference
  * @discussion A persistent reference to a keychain item of class kSecClassGenericPassword containing the IKE shared secret.
  */
-@property (copy, nullable) NSData *sharedSecretReference NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSData *sharedSecretReference API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property localIdentifier
  * @discussion A string identifying the local IPSec endpoint for authentication purposes.
  */
-@property (copy, nullable) NSString *localIdentifier NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSString *localIdentifier API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property remoteIdentifier
  * @discussion A string identifying the remote IPSec endpoint for authentication purposes.
  */
-@property (copy, nullable) NSString *remoteIdentifier NS_AVAILABLE(10_11, 8_0);
+@property (copy, nullable) NSString *remoteIdentifier API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWBonjourServiceEndpoint.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWBonjourServiceEndpoint.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWBonjourServiceEndpoint.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWBonjourServiceEndpoint.h	2018-05-19 01:44:14.000000000 -0700
@@ -2,9 +2,11 @@
 //  NWBonjourServiceEndpoint.h
 //  Network
 //
-//  Copyright (c) 2014-2016 Apple Inc. All rights reserved.
+//  Copyright (c) 2014-2016, 2018 Apple Inc. All rights reserved.
 //
 
+#ifndef __NE_TAPI__
+
 #ifndef __NE_INDIRECT__
 #error "Please import the NetworkExtension module instead of this file directly."
 #endif // __NE_INDIRECT__
@@ -22,7 +24,7 @@
  *		Bonjour service MyMusicStudio._music._tcp.local. has the name "MyMusicStudio",
  *		the type "_music._tcp", and the domain "local".
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NWBonjourServiceEndpoint : NWEndpoint
 
 /*!
@@ -34,28 +36,30 @@
  */
 + (instancetype)endpointWithName:(NSString *)name
 							type:(NSString *)type
-						  domain:(NSString *)domain NS_AVAILABLE(10_11, 9_0);
+						  domain:(NSString *)domain API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property name
  * @discussion The endpoint's Bonjour service name.
  */
-@property (readonly) NSString *name NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSString *name API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property type
  * @discussion The endpoint's Bonjour service type.
  */
-@property (readonly) NSString *type NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSString *type API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property domain
  * @discussion The endpoint's Bonjour service domain.
  */
-@property (readonly) NSString *domain NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSString *domain API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
 NS_ASSUME_NONNULL_END
 
 #endif // __NWBonjourServiceEndpoint_h_
+
+#endif // __NE_TAPI__
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWEndpoint.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWEndpoint.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWEndpoint.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWEndpoint.h	2018-05-19 01:44:14.000000000 -0700
@@ -2,9 +2,11 @@
 //  NWEndpoint
 //  Network
 //
-//  Copyright (c) 2014-2016 Apple Inc. All rights reserved.
+//  Copyright (c) 2014-2016, 2018 Apple Inc. All rights reserved.
 //
 
+#ifndef __NE_TAPI__
+
 #ifndef __NE_INDIRECT__
 #error "Please import the NetworkExtension module instead of this file directly."
 #endif // __NE_INDIRECT__
@@ -19,7 +21,7 @@
  * @interface NWEndpoint
  * @discussion NWEndpoint is a generic class to represent network endpoints, such as a port on a remote server.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NWEndpoint : NSObject <NSSecureCoding, NSCopying>
 
 @end
@@ -27,3 +29,5 @@
 NS_ASSUME_NONNULL_END
 
 #endif // __NWEndpoint_h_
+
+#endif // __NE_TAPI__
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWHostEndpoint.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWHostEndpoint.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWHostEndpoint.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWHostEndpoint.h	2018-05-19 01:44:14.000000000 -0700
@@ -2,9 +2,11 @@
 //  NWHostEndpoint.h
 //  Network
 //
-//  Copyright (c) 2014-2016 Apple Inc. All rights reserved.
+//  Copyright (c) 2014-2016, 2018 Apple Inc. All rights reserved.
 //
 
+#ifndef __NE_TAPI__
+
 #ifndef __NE_INDIRECT__
 #error "Please import the NetworkExtension module instead of this file directly."
 #endif // __NE_INDIRECT__
@@ -20,7 +22,7 @@
  * @discussion NWHostEndpoint is a subclass of NWEndpoint. It represents an endpoint backed by a
  *		hostname and port. Note that a hostname string may be an IP or IPv6 address.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NWHostEndpoint : NWEndpoint
 
 /*!
@@ -30,22 +32,24 @@
  * @return An initialized NWHostEndpoint object.
  */
 + (instancetype)endpointWithHostname:(NSString *)hostname
-								port:(NSString *)port NS_AVAILABLE(10_11, 9_0);
+								port:(NSString *)port API_AVAILABLE(macos(10.11), ios(9_0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property hostname
  * @discussion The endpoint's hostname.
  */
-@property (readonly) NSString *hostname NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSString *hostname API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property port
  * @discussion The endpoint's port.
  */
-@property (readonly) NSString *port NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSString *port API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
 NS_ASSUME_NONNULL_END
 
 #endif // __NWHostEndpoint_h_
+
+#endif // __NE_TAPI__
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWPath.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWPath.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWPath.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWPath.h	2018-05-19 01:44:14.000000000 -0700
@@ -2,9 +2,11 @@
 //  NWPath.h
 //  Network
 //
-//  Copyright (c) 2014-2016 Apple Inc. All rights reserved.
+//  Copyright (c) 2014-2016, 2018 Apple Inc. All rights reserved.
 //
 
+#ifndef __NE_TAPI__
+
 #ifndef __NE_INDIRECT__
 #error "Please import the NetworkExtension module instead of this file directly."
 #endif // __NE_INDIRECT__
@@ -29,7 +31,7 @@
 	/*! @const NWPathStatusSatisfiable The path may become satisfied upon
 	 *		a connection attempt. */
 	NWPathStatusSatisfiable = 3,
-} NS_AVAILABLE(10_11, 9_0);
+} API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @interface NWPath
@@ -37,30 +39,32 @@
  *		properties of the path that a networking connection will take on the device. For example,
  *		if the path status is NWPathStatusSatisfied, then a connection could use that path.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NWPath : NSObject
 
 /*!
  * @property status
  * @discussion The evaluated NWPathStatus of the NWPath.
  */
-@property (readonly) NWPathStatus status NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NWPathStatus status API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property expensive
  * @discussion Returns YES is the path is considered expensive, as when using a cellular data plan.
  */
-@property (readonly, getter=isExpensive) BOOL expensive NS_AVAILABLE(10_11, 9_0);
+@property (readonly, getter=isExpensive) BOOL expensive API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method isEqualToPath:
  * @param path An NWPath object to compare.
  * @return YES if the two path objects have the same content, NO otherwise.
  */
-- (BOOL)isEqualToPath:(NWPath *)path NS_AVAILABLE(10_11, 9_0);
+- (BOOL)isEqualToPath:(NWPath *)path API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
 NS_ASSUME_NONNULL_END
 
 #endif // __NWPath_h_
+
+#endif // __NE_TAPI__
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWTCPConnection.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWTCPConnection.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWTCPConnection.h	2018-04-27 19:15:22.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWTCPConnection.h	2018-05-19 01:44:14.000000000 -0700
@@ -2,9 +2,11 @@
 //  NWTCPConnection.h
 //  Network
 //
-//  Copyright (c) 2014-2016 Apple Inc. All rights reserved.
+//  Copyright (c) 2014-2016, 2018 Apple Inc. All rights reserved.
 //
 
+#ifndef __NE_TAPI__
+
 #ifndef __NE_INDIRECT__
 #error "Please import the NetworkExtension module instead of this file directly."
 #endif // __NE_INDIRECT__
@@ -49,13 +51,13 @@
 	 *		the cancellation method.
 	 */
 	NWTCPConnectionStateCancelled		= 5,
-} NS_AVAILABLE(10_11, 9_0);
+} API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @interface NWTCPConnection
  * @discussion Establish TCP connections to an endpoint, and send and receive data on the TCP connection.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NWTCPConnection : NSObject
 
 /*!
@@ -79,19 +81,19 @@
  * @param connection The original connection from which the caller will upgrade
  * @return An initialized NWTCPConnection
  */
-- (instancetype)initWithUpgradeForConnection:(NWTCPConnection *)connection NS_AVAILABLE(10_11, 9_0);
+- (instancetype)initWithUpgradeForConnection:(NWTCPConnection *)connection API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property state
  * @discussion The status of the connection. Use KVO to watch this property to get updates.
  */
-@property (readonly) NWTCPConnectionState state NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NWTCPConnectionState state API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property viable
  * @discussion YES if the connection can read and write data, NO otherwise. Use KVO to watch this property.
  */
-@property (readonly, getter=isViable) BOOL viable NS_AVAILABLE(10_11, 9_0);
+@property (readonly, getter=isViable) BOOL viable API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property hasBetterPath
@@ -100,13 +102,13 @@
  *		be done using the convenience upgrade initializer method.
  *		Use KVO to watch this property to get updates.
  */
-@property (readonly) BOOL hasBetterPath NS_AVAILABLE(10_11, 9_0);
+@property (readonly) BOOL hasBetterPath API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property endpoint
  * @discussion The destination endpoint with which this connection was created.
  */
-@property (readonly) NWEndpoint *endpoint NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NWEndpoint *endpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property connectedPath
@@ -117,19 +119,19 @@
  * 		for this connection only. As a result, some underlying properties might change in time and
  * 		might not reflect the path for other connections that might be established at different times.
  */
-@property (readonly, nullable) NWPath *connectedPath NS_AVAILABLE(10_11, 9_0);
+@property (readonly, nullable) NWPath *connectedPath API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property localAddress
  * @discussion The IP address endpoint from which the connection was connected.
  */
-@property (readonly, nullable) NWEndpoint *localAddress NS_AVAILABLE(10_11, 9_0);
+@property (readonly, nullable) NWEndpoint *localAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property remoteAddress
  * @discussion The IP address endpoint to which the connection was connected.
  */
-@property (readonly, nullable) NWEndpoint *remoteAddress NS_AVAILABLE(10_11, 9_0);
+@property (readonly, nullable) NWEndpoint *remoteAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property txtRecord
@@ -137,21 +139,21 @@
  * 		with the Bonjour service is available via this property. Beware that the value comes from
  * 		the network. Care must be taken when parsing this potentially malicious value.
  */
-@property (readonly, nullable) NSData *txtRecord NS_AVAILABLE(10_11, 9_0);
+@property (readonly, nullable) NSData *txtRecord API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property error
  * @discussion The connection-wide error property indicates any fatal error that occurred while
  * 		processing the connection or performing data reading or writing.
  */
-@property (readonly, nullable) NSError *error NS_AVAILABLE(10_11, 9_0);
+@property (readonly, nullable) NSError *error API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method cancel:
  * @discussion Cancel the connection. This will clean up the resources associated with this object
  * 		and transition this object to NWTCPConnectionStateCancelled state.
  */
-- (void)cancel NS_AVAILABLE(10_11, 9_0);
+- (void)cancel API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method readLength:completionHandler:
@@ -162,7 +164,7 @@
  * @param length The exact number of bytes the caller wants to read
  * @param completion The completion handler to be invoked when there is data to read or an error occurred
  */
-- (void)readLength:(NSUInteger)length completionHandler:(void (^)(NSData * __nullable data, NSError * __nullable error))completion NS_AVAILABLE(10_11, 9_0);
+- (void)readLength:(NSUInteger)length completionHandler:(void (^)(NSData * __nullable data, NSError * __nullable error))completion API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method readMinimumLength:maximumLength:completionHandler:
@@ -189,7 +191,7 @@
  * @param maximum The maximum number of bytes the caller wants to read
  * @param completion The completion handler to be invoked when there is data to read or an error occurred
  */
-- (void)readMinimumLength:(NSUInteger)minimum maximumLength:(NSUInteger)maximum completionHandler:(void (^)(NSData * __nullable data, NSError * __nullable error))completion NS_AVAILABLE(10_11, 9_0);
+- (void)readMinimumLength:(NSUInteger)minimum maximumLength:(NSUInteger)maximum completionHandler:(void (^)(NSData * __nullable data, NSError * __nullable error))completion API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method write:completionHandler:
@@ -199,7 +201,7 @@
  * @param completion The completion handler to be invoked when the data content has been written or an error has occurred.
  * 		If the error is nil, the write succeeded and the caller can write more data.
  */
-- (void)write:(NSData *)data completionHandler:(void (^)(NSError * __nullable error))completion NS_AVAILABLE(10_11, 9_0);
+- (void)write:(NSData *)data completionHandler:(void (^)(NSError * __nullable error))completion API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method writeClose:
@@ -208,7 +210,7 @@
  * 		When the connection's read side and write side are closed, the connection is considered
  * 		disconnected and will transition to the appropriate state.
  */
-- (void)writeClose NS_AVAILABLE(10_11, 9_0);
+- (void)writeClose API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
@@ -282,3 +284,5 @@
 NS_ASSUME_NONNULL_END
 
 #endif // __NWTCPConnection_h_
+
+#endif // __NE_TAPI__
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWTLSParameters.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWTLSParameters.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWTLSParameters.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWTLSParameters.h	2018-05-19 01:44:14.000000000 -0700
@@ -2,7 +2,7 @@
 //  NWTLSParameters.h
 //  NetworkExtension
 //
-//  Copyright (c) 2015-2016 Apple. All rights reserved.
+//  Copyright (c) 2015-2016, 2018 Apple. All rights reserved.
 //
 
 #ifndef __NE_INDIRECT__
@@ -22,21 +22,21 @@
  * @discussion The session ID for the associated connection, used for TLS session resumption.
  *		This property is optional when using TLS.
  */
-@property (nullable, copy) NSData *TLSSessionID NS_AVAILABLE(10_11, 9_0);
+@property (nullable, copy) NSData *TLSSessionID API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property SSLCipherSuites
  * @discussion The set of allowed cipher suites, as defined in <Security/CipherSuite.h>.
  *		If set to nil, the default cipher suites will be used.
  */
-@property (nullable, copy) NSSet<NSNumber *> *SSLCipherSuites NS_AVAILABLE(10_11, 9_0);
+@property (nullable, copy) NSSet<NSNumber *> *SSLCipherSuites API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property minimumSSLProtocolVersion
  * @discussion The minimum allowed SSLProtocol value. as defined in <Security/SecureTransport.h>.
  *		If set, the SSL handshake will not accept any protocol version older than the minimum.
  */
-@property (assign) NSUInteger minimumSSLProtocolVersion NS_AVAILABLE(10_11, 9_0);
+@property (assign) NSUInteger minimumSSLProtocolVersion API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property maximumSSLProtocolVersion
@@ -45,7 +45,7 @@
  *		This property should be used with caution, since it may limit the use of preferred
  *		SSL protocols.
  */
-@property (assign) NSUInteger maximumSSLProtocolVersion NS_AVAILABLE(10_11, 9_0);
+@property (assign) NSUInteger maximumSSLProtocolVersion API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWUDPSession.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWUDPSession.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWUDPSession.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWUDPSession.h	2018-05-19 01:44:14.000000000 -0700
@@ -2,9 +2,11 @@
 //  NWUDPSession.h
 //  Network
 //
-//  Copyright (c) 2014-2016 Apple Inc. All rights reserved.
+//  Copyright (c) 2014-2016, 2018 Apple Inc. All rights reserved.
 //
 
+#ifndef __NE_TAPI__
+
 #ifndef __NE_INDIRECT__
 #error "Please import the NetworkExtension module instead of this file directly."
 #endif // __NE_INDIRECT__
@@ -38,13 +40,13 @@
 	NWUDPSessionStateFailed = 4,
 	/*! @constant NWUDPSessionStateCancelled The session has been cancelled by the client */
 	NWUDPSessionStateCancelled = 5,
-} NS_AVAILABLE(10_11, 9_0);
+} API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @interface NWUDPSession
  * @discussion Open UDP datagram sessions to an endpoint, and send and receive datagrams.
  */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
 @interface NWUDPSession : NSObject
 
 /*!
@@ -63,7 +65,7 @@
  * @param session The original session from which the application will upgrade
  * @return An initialized NWUDPSession object.
  */
-- (instancetype)initWithUpgradeForSession:(NWUDPSession *)session NS_AVAILABLE(10_11, 9_0);
+- (instancetype)initWithUpgradeForSession:(NWUDPSession *)session API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property state
@@ -72,39 +74,39 @@
  *		NWUDPSessionStateFailed if the endpoint could not be resolved, or all endpoints have been
  *		rejected. Use KVO to watch for changes.
  */
-@property (readonly) NWUDPSessionState state NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NWUDPSessionState state API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property endpoint
  * @discussion The provided endpoint.
  */
-@property (readonly) NWEndpoint *endpoint NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NWEndpoint *endpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property resolvedEndpoint
  * @discussion The currently targeted remote endpoint. Use KVO to watch for changes.
  */
-@property (readonly, nullable) NWEndpoint *resolvedEndpoint NS_AVAILABLE(10_11, 9_0);
+@property (readonly, nullable) NWEndpoint *resolvedEndpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property viable
  * @discussion YES if the connection can read and write data, NO otherwise.
  *		Use KVO to watch this property.
  */
-@property (readonly, getter=isViable) BOOL viable NS_AVAILABLE(10_11, 9_0);
+@property (readonly, getter=isViable) BOOL viable API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property hasBetterPath
  * @discussion YES if there is another path available that is preferred over the currentPath.
  *		To take advantage of this path, create a new UDPSession. Use KVO to watch for changes.
  */
-@property (readonly) BOOL hasBetterPath NS_AVAILABLE(10_11, 9_0);
+@property (readonly) BOOL hasBetterPath API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property currentPath
  * @discussion The current evaluated path for the resolvedEndpoint. Use KVO to watch for changes.
  */
-@property (readonly, nullable) NWPath *currentPath NS_AVAILABLE(10_11, 9_0);
+@property (readonly, nullable) NWPath *currentPath API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method tryNextResolvedEndpoint
@@ -113,7 +115,7 @@
  *		with the current resolvedEndpoint, and the caller has determined that it is unusable. If
  *		there are no other resolved endpoints, the session will move to the failed state.
  */
-- (void)tryNextResolvedEndpoint NS_AVAILABLE(10_11, 9_0);
+- (void)tryNextResolvedEndpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @property maximumDatagramLength
@@ -122,7 +124,7 @@
  *		value is not guaranteed to be the maximum datagram length for end-to-end communication
  *		across the network. Use KVO to watch for changes.
  */
-@property (readonly) NSUInteger maximumDatagramLength NS_AVAILABLE(10_11, 9_0);
+@property (readonly) NSUInteger maximumDatagramLength API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method setReadHandler:maxDatagrams
@@ -132,7 +134,7 @@
  * @param minDatagrams The maximum number of datagrams to send to the handler.
  */
 - (void)setReadHandler:(void (^)(NSArray<NSData *> * __nullable datagrams, NSError * __nullable error))handler
-		  maxDatagrams:(NSUInteger)maxDatagrams NS_AVAILABLE(10_11, 9_0);
+		  maxDatagrams:(NSUInteger)maxDatagrams API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method writeMultipleDatagrams:completionHandler
@@ -142,7 +144,7 @@
  * @param completionHandler A handler called when the write request has either succeeded or failed.
  */
 - (void)writeMultipleDatagrams:(NSArray<NSData *> *)datagramArray
-			 completionHandler:(void (^)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 9_0);
+			 completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method writeDatagram:completionHandler
@@ -152,17 +154,19 @@
  * @param completionHandler A handler called when the write request has either succeeded or failed.
  */
 - (void)writeDatagram:(NSData *)datagram
-	completionHandler:(void (^)(NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 9_0);
+	completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @method cancel
  * @discussion Move into the NWUDPSessionStateCancelled state. The connection will be terminated,
  *		and all handlers will be cancelled.
  */
-- (void)cancel NS_AVAILABLE(10_11, 9_0);
+- (void)cancel API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
 NS_ASSUME_NONNULL_END
 
 #endif // __NWUDPSession_h_
+
+#endif // __NE_TAPI__
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NetworkExtension.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NetworkExtension.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NetworkExtension.h	2018-03-01 16:05:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NetworkExtension.h	2018-05-19 01:44:14.000000000 -0700
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2014-2015, 2017 Apple Inc.
+ * Copyright (c) 2014-2015, 2017-2018 Apple Inc.
  * All rights reserved.
  */
 
@@ -26,10 +26,8 @@
 #import <NetworkExtension/NEFilterProvider.h>
 #import <NetworkExtension/NEFilterProviderConfiguration.h>
 #import <NetworkExtension/NEFlowMetaData.h>
-#if TARGET_OS_IPHONE
 #import <NetworkExtension/NEHotspotHelper.h>
 #import <NetworkExtension/NEHotspotConfigurationManager.h>
-#endif
 #import <NetworkExtension/NEIPv4Settings.h>
 #import <NetworkExtension/NEIPv6Settings.h>
 #import <NetworkExtension/NEOnDemandRule.h>

```