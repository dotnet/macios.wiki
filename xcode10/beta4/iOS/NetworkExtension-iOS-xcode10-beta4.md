#NetworkExtension.framework

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyFlow.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyFlow.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyFlow.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyFlow.h	2018-07-12 11:49:22.000000000 +0200
@@ -45,13 +45,13 @@
 	/*! @const NEAppProxyFlowErrorInternal An internal error occurred. */
 	NEAppProxyFlowErrorInternal = 8,
 	/*! @const NEAppProxyFlowErrorDatagramTooLarge An attempt was made to write a datagram that is larger than the socket's receive window */
-	NEAppProxyFlowErrorDatagramTooLarge API_AVAILABLE(macos(10.11), ios(9.3)) API_PROHIBITED(watchos, tvos) = 9,
+	NEAppProxyFlowErrorDatagramTooLarge API_AVAILABLE(macos(10.11), ios(9.3)) API_UNAVAILABLE(watchos, tvos) = 9,
 	/*! @const NEAppProxyFlowErrorReadAlreadyPending A read operation on the flow is already pending */
-	NEAppProxyFlowErrorReadAlreadyPending API_AVAILABLE(macos(10.11), ios(9.3)) API_PROHIBITED(watchos, tvos) = 10,
+	NEAppProxyFlowErrorReadAlreadyPending API_AVAILABLE(macos(10.11), ios(9.3)) API_UNAVAILABLE(watchos, tvos) = 10,
 } API_AVAILABLE(macos(10.11), ios(9.0));
 
 /*! @const NEAppProxyErrorDomain The NEAppProxyFlow error domain */
-NEAPPPROXYFLOW_EXPORT NSString * const NEAppProxyErrorDomain API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+NEAPPPROXYFLOW_EXPORT NSString * const NEAppProxyErrorDomain API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @interface NEAppProxyFlow
@@ -61,7 +61,7 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEAppProxyFlow : NSObject
 
 /*!
@@ -70,27 +70,27 @@
  * @param localEndpoint The address and port that should be used as the local endpoint of the socket associated with this flow. If the source application already specifed a local endpoint by binding the socket then this parameter is ignored.
  * @param completionHandler A block that is called when the process of opening flow is complete. A nil value passed to this block indicates that the flow was opened successfully. A non-nil NSError value indicates that the flow failed to open successfully.
  */
-- (void)openWithLocalEndpoint:(nullable NWHostEndpoint *)localEndpoint completionHandler:(void (^)(NSError *__nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)openWithLocalEndpoint:(nullable NWHostEndpoint *)localEndpoint completionHandler:(void (^)(NSError *__nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method closeReadWithError:
  * @discussion This function is used by an NEProvider implementation to indicate that it does not want to receive any more data from the flow.
  * @param error An error in NEAppProxyErrorDomain that should be passed to the flow's source application.
  */
-- (void)closeReadWithError:(nullable NSError *)error API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)closeReadWithError:(nullable NSError *)error API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method closeWriteWithError:
  * @discussion This functions is used by an NEProvider implementation to indicate that it does not have any more data to write to the flow.
  * @param error An error in NEAppProxyErrorDomain that should be passed to the flow's source application.
  */
-- (void)closeWriteWithError:(nullable NSError *)error API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)closeWriteWithError:(nullable NSError *)error API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property metaData
  * @discussion An NEFlowMetaData object containing meta data for the flow.
  */
-@property (readonly) NEFlowMetaData *metaData API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NEFlowMetaData *metaData API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyProvider.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyProvider.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyProvider.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyProvider.h	2018-07-12 11:48:47.000000000 +0200
@@ -24,7 +24,7 @@
  *
  * NEAppProxyProvider is part of NetworkExtension.framework
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEAppProxyProvider : NETunnelProvider
 
 /*!
@@ -33,7 +33,7 @@
  * @param options A dictionary containing keys and values passed by the provider's containing app. If the containing app did not start the proxy then this parameter will be nil.
  * @param completionHandler A block that must be called when the process of starting the proxy is complete. If the proxy cannot be started then the subclass' implementation of this method must pass a non-nil NSError object to this block. A value of nil passed to the completion handler indicates that the proxy was successfully started.
  */
-- (void)startProxyWithOptions:(nullable NSDictionary<NSString *,id> *)options completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)startProxyWithOptions:(nullable NSDictionary<NSString *,id> *)options completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method stopProxyWithReason:completionHandler:
@@ -41,14 +41,14 @@
  * @param reason An NEProviderStopReason indicating why the proxy is being stopped.
  * @param completionHandler A block that must be called when the proxy is completely stopped.
  */
-- (void)stopProxyWithReason:(NEProviderStopReason)reason completionHandler:(void (^)(void))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)stopProxyWithReason:(NEProviderStopReason)reason completionHandler:(void (^)(void))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method cancelProxyWithError:
  * @discussion This function is called by proxy provider implementations to stop the proxy when a network error is encountered that renders the proxy no longer viable. Subclasses should not override this method.
  * @param error An NSError object containing details about the error that the proxy provider implementation encountered.
  */
-- (void)cancelProxyWithError:(nullable NSError *)error API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)cancelProxyWithError:(nullable NSError *)error API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method handleNewFlow:
@@ -56,7 +56,7 @@
  * @param flow The new flow
  * @return YES if the proxy implementation has retained the flow and intends to handle the flow data. NO if the proxy implementation has not retained the flow and will not handle the flow data. In this case the flow is terminated.
  */
-- (BOOL)handleNewFlow:(NEAppProxyFlow *)flow API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (BOOL)handleNewFlow:(NEAppProxyFlow *)flow API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyProviderManager.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyProviderManager.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyProviderManager.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyProviderManager.h	2018-07-12 11:48:47.000000000 +0200
@@ -24,7 +24,7 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEAppProxyProviderManager : NETunnelProviderManager
 
 /*!
@@ -32,7 +32,7 @@
  * @discussion This function asynchronously reads all of the NEAppProxy configurations associated with the calling app that have previously been saved to disk and returns them as NEAppProxyProviderManager objects.
  * @param completionHandler A block that takes an array NEAppProxyProviderManager objects. The array passed to the block may be empty if no NETunnelProvider configurations were successfully read from the disk.  The NSError passed to this block will be nil if the load operation succeeded, non-nil otherwise.
  */
-+ (void)loadAllFromPreferencesWithCompletionHandler:(void (^)(NSArray<NEAppProxyProviderManager *> * __nullable managers, NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
++ (void)loadAllFromPreferencesWithCompletionHandler:(void (^)(NSArray<NEAppProxyProviderManager *> * __nullable managers, NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyTCPFlow.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyTCPFlow.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyTCPFlow.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyTCPFlow.h	2018-07-12 11:48:47.000000000 +0200
@@ -26,7 +26,7 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEAppProxyTCPFlow : NEAppProxyFlow
 
 /*!
@@ -34,7 +34,7 @@
  * @discussion Read data from the flow.
  * @param completionHandler A block that will be executed when some data is read from the flow. The block is passed either the data that was read or a non-nil error if an error occurred. If data has a length of 0 then no data can be subsequently read from the flow. The completion handler is only called for the single read operation that was initiated by calling this method. If the caller wants to read more data then it should call this method again to schedule another read operation and another execution of the completion handler block.
  */
-- (void)readDataWithCompletionHandler:(void (^)(NSData * __nullable data, NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)readDataWithCompletionHandler:(void (^)(NSData * __nullable data, NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method writeData:completionHandler
@@ -42,13 +42,13 @@
  * @param data The data to write.
  * @param completionHandler A block that will be executed when the data is written into the associated socket's receive buffer. The caller should use this callback as an indication that it is possible to write more data to the flow without using up excessive buffer memory. If an error occurs while writing the data then a non-nil NSError object is passed to the block.
  */
-- (void)writeData:(NSData *)data withCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)writeData:(NSData *)data withCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property remoteEndpoint
  * @discussion An NWEndpoint object containing information about the intended remote endpoint of the flow.
  */
-@property (readonly) NWEndpoint *remoteEndpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NWEndpoint *remoteEndpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyUDPFlow.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyUDPFlow.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyUDPFlow.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppProxyUDPFlow.h	2018-07-12 11:48:47.000000000 +0200
@@ -26,7 +26,7 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEAppProxyUDPFlow : NEAppProxyFlow
 
 /*!
@@ -34,7 +34,7 @@
  * @discussion Read a datagram from the flow.
  * @param completionHandler A block that will be executed when datagrams have been read from the flow. The block takes the datagrams that were read, the destination endpoints of the datagrams, and an NSError. If an error occurred while reading then the error parameter will be non-nil. If the datagrams and remoteEndpoints arrays are non-nill but 
  */
-- (void)readDatagramsWithCompletionHandler:(void (^)(NSArray<NSData *> * __nullable datagrams, NSArray<NWEndpoint *> * __nullable remoteEndpoints,  NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)readDatagramsWithCompletionHandler:(void (^)(NSArray<NSData *> * __nullable datagrams, NSArray<NWEndpoint *> * __nullable remoteEndpoints,  NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method writeDatagram:sentByEndpoint:completionHandler:
@@ -43,13 +43,13 @@
  * @param remoteEndpoints The source endpoints of the datagrams.
  * @param completionHandler A block that will be executed when the datagrams have been written to the corresponding socket's receive buffer.
  */
-- (void)writeDatagrams:(NSArray<NSData *> *)datagrams sentByEndpoints:(NSArray<NWEndpoint *> *)remoteEndpoints completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)writeDatagrams:(NSArray<NSData *> *)datagrams sentByEndpoints:(NSArray<NWEndpoint *> *)remoteEndpoints completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property localEndpoint
  * @discussion An NWEndpoint object containing the local endpoint of the flow's corresponding socket.
  */
-@property (readonly, nullable) NWEndpoint *localEndpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly, nullable) NWEndpoint *localEndpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppRule.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppRule.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppRule.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppRule.h	2018-07-12 11:48:47.000000000 +0200
@@ -24,7 +24,7 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEAppRule : NSObject <NSSecureCoding,NSCopying>
 
 /*!
@@ -32,7 +32,7 @@
  * @discussion Initializes a newly-allocated NEAppRule object.
  * @param signingIdentifier The signing identifier of the executable that matches the rule.
  */
-- (instancetype)initWithSigningIdentifier:(NSString *)signingIdentifier API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+- (instancetype)initWithSigningIdentifier:(NSString *)signingIdentifier API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method initWithSigningIdentifier:designatedRequirement:
@@ -46,7 +46,7 @@
  * @property matchSigningIdentifier
  * @discussion A string containing a signing identifier. If the code signature of the executable being evaluated has a signing identifier equal to this string and all other conditions of the rule match, then the rule matches.
  */
-@property (readonly) NSString *matchSigningIdentifier API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSString *matchSigningIdentifier API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property matchDesignatedRequirement
@@ -58,13 +58,13 @@
  * @property matchPath
  * @discussion A string containing a file system path. If the file system path of the executable being evaluated is equal to this string and all other conditions of the rule match, then the rule matches. This property is optional.
  */
-@property (copy, nullable) NSString *matchPath API_AVAILABLE(macos(10.11), ios(9.3)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *matchPath API_AVAILABLE(macos(10.11), ios(9.3)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property matchDomains
  * @discussion An array of strings. If the destination host of the network traffic being evaluated has a suffix equal to one of the strings in this array and all other conditions of the rule match, then the rule matches. This property is optional.
  */
-@property (copy, nullable) NSArray *matchDomains API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSArray *matchDomains API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyManager.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyManager.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyManager.h	2018-06-23 06:57:30.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyManager.h	2018-07-12 11:48:47.000000000 +0200
@@ -39,13 +39,13 @@
 	NEDNSProxyManagerErrorConfigurationStale = 3,
 	/*! @const NEDNSProxyManagerErrorConfigurationCannotBeRemoved The DNS proxy configuration cannot be removed. */
 	NEDNSProxyManagerErrorConfigurationCannotBeRemoved = 4,
-} API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*! @const NEDNSProxyManagerErrorDomain The DNS proxy error domain */
-NEDNSPROXY_EXPORT NSString * const NEDNSProxyErrorDomain API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+NEDNSPROXY_EXPORT NSString * const NEDNSProxyErrorDomain API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*! @const NEDNSProxyConfigurationDidChangeNotification Name of the NSNotification that is posted when the DNS proxy configuration changes. */
-NEDNSPROXY_EXPORT NSString * const NEDNSProxyConfigurationDidChangeNotification API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+NEDNSPROXY_EXPORT NSString * const NEDNSProxyConfigurationDidChangeNotification API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @interface NEDNSProxyManager
@@ -55,53 +55,53 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEDNSProxyManager : NSObject
 
 /*!
  * @method sharedManager
  * @return The singleton NEDNSProxyManager object for the calling process.
  */
-+ (NEDNSProxyManager *)sharedManager API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
++ (NEDNSProxyManager *)sharedManager API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method loadFromPreferencesWithCompletionHandler:
  * @discussion This function loads the current DNS proxy configuration from the caller's DNS proxy preferences.
  * @param completionHandler A block that will be called when the load operation is completed. The NSError passed to this block will be nil if the load operation succeeded, non-nil otherwise.
  */
-- (void)loadFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+- (void)loadFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method removeFromPreferencesWithCompletionHandler:
  * @discussion This function removes the DNS proxy configuration from the caller's DNS proxy preferences. If the DNS proxy is enabled, the DNS proxy becomes disabled.
  * @param completionHandler A block that will be called when the remove operation is completed. The NSError passed to this block will be nil if the remove operation succeeded, non-nil otherwise.
  */
-- (void)removeFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+- (void)removeFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method saveToPreferencesWithCompletionHandler:
  * @discussion This function saves the DNS proxy configuration in the caller's DNS proxy preferences. If the DNS proxy is enabled, it will become active.
  * @param completionHandler A block that will be called when the save operation is completed. The NSError passed to this block will be nil if the save operation succeeded, non-nil otherwise.
  */
-- (void)saveToPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+- (void)saveToPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property localizedDescription
  * @discussion A string containing a description of the DNS proxy.
  */
-@property (copy, nullable) NSString *localizedDescription API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (copy, nullable) NSString *localizedDescription API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property providerProtocol
  * @discussion An NEDNSProxyProviderProtocol object containing the provider-specific portion of the DNS proxy configuration.
  */
-@property (strong, nullable) NEDNSProxyProviderProtocol *providerProtocol API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (strong, nullable) NEDNSProxyProviderProtocol *providerProtocol API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property enabled
  * @discussion Toggles the enabled status of the DNS proxy. Setting this property will disable DNS proxy configurations of other apps. This property will be set to NO when other DNS proxy configurations are enabled.
  */
-@property (getter=isEnabled) BOOL enabled API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (getter=isEnabled) BOOL enabled API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyProvider.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyProvider.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyProvider.h	2018-06-23 06:57:30.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyProvider.h	2018-07-08 23:07:24.000000000 +0200
@@ -25,7 +25,7 @@
  *
  * NEDNSProxyProvider is part of NetworkExtension.framework
  */
-API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEDNSProxyProvider : NEProvider
 
 /*!
@@ -34,7 +34,7 @@
  * @param options A dictionary containing keys and values passed by the provider's containing app. If the containing app did not start the proxy then this parameter will be nil.
  * @param completionHandler A block that must be called when the process of starting the proxy is complete. If the proxy cannot be started then the subclass' implementation of this method must pass a non-nil NSError object to this block. A value of nil passed to the completion handler indicates that the proxy was successfully started.
  */
-- (void)startProxyWithOptions:(nullable NSDictionary<NSString *,id> *)options completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+- (void)startProxyWithOptions:(nullable NSDictionary<NSString *,id> *)options completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method stopProxyWithReason:completionHandler:
@@ -42,14 +42,14 @@
  * @param reason An NEProviderStopReason indicating why the proxy is being stopped.
  * @param completionHandler A block that must be called when the proxy is completely stopped.
  */
-- (void)stopProxyWithReason:(NEProviderStopReason)reason completionHandler:(void (^)(void))completionHandler API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+- (void)stopProxyWithReason:(NEProviderStopReason)reason completionHandler:(void (^)(void))completionHandler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method cancelProxyWithError:
  * @discussion This function is called by proxy provider implementations to stop the proxy when a network error is encountered that renders the proxy no longer viable. Subclasses should not override this method.
  * @param error An NSError object containing details about the error that the proxy provider implementation encountered.
  */
-- (void)cancelProxyWithError:(nullable NSError *)error API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+- (void)cancelProxyWithError:(nullable NSError *)error API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method handleNewFlow:
@@ -57,13 +57,13 @@
  * @param flow The new flow
  * @return YES if the proxy implementation has retained the flow and intends to handle the flow data. NO if the proxy implementation has not retained the flow and will not handle the flow data. In this case the flow is terminated.
  */
-- (BOOL)handleNewFlow:(NEAppProxyFlow *)flow API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+- (BOOL)handleNewFlow:(NEAppProxyFlow *)flow API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property systemDNSSettings
  * @discussion The current system DNS settings. Use KVO to watch for changes.
  */
-@property (readonly, nullable) NSArray<NEDNSSettings *> *systemDNSSettings API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (readonly, nullable) NSArray<NEDNSSettings *> *systemDNSSettings API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyProviderProtocol.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyProviderProtocol.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyProviderProtocol.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSProxyProviderProtocol.h	2018-07-12 11:48:47.000000000 +0200
@@ -24,20 +24,20 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.13), ios(11.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.13), ios(11.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEDNSProxyProviderProtocol : NEVPNProtocol
 
 /*!
  * @property providerConfiguration
  * @discussion A dictionary containing NEDNSProxyProvider vendor-specific configuration parameters. This dictionary is passed as-is to NEDNSProxyProviders when a DNS proxy is started.
  */
-@property (copy, nullable) NSDictionary<NSString *,id> *providerConfiguration API_AVAILABLE(macos(10.13), ios(11.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSDictionary<NSString *,id> *providerConfiguration API_AVAILABLE(macos(10.13), ios(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property providerBundleIdentifier
  * @discussion A string containing the bundle identifier of the NEDNSProxyProvider to be used by this configuration.
  */
-@property (copy, nullable) NSString *providerBundleIdentifier API_AVAILABLE(macos(10.13), ios(11.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *providerBundleIdentifier API_AVAILABLE(macos(10.13), ios(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSSettings.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSSettings.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSSettings.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSSettings.h	2018-07-12 11:48:47.000000000 +0200
@@ -20,7 +20,7 @@
  * @interface NEDNSSettings
  * @discussion The NEDNSSettings class declares the programmatic interface for an object that contains DNS settings.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEDNSSettings : NSObject <NSSecureCoding,NSCopying>
 
 /*!
@@ -28,37 +28,37 @@
  * @discussion Initialize a newly-allocated NEDNSSettings object.
  * @param servers An array of DNS server IP address strings.
  */
-- (instancetype)initWithServers:(NSArray<NSString *> *)servers API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (instancetype)initWithServers:(NSArray<NSString *> *)servers API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property servers
  * @discussion An array of DNS server address strings.
  */
-@property (readonly) NSArray<NSString *> *servers API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSArray<NSString *> *servers API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*! 
  * @property searchDomains
  * @discussion An array of DNS server search domain strings.
  */
-@property (copy, nullable) NSArray<NSString *> *searchDomains API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSArray<NSString *> *searchDomains API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property domainName
  * @discussion A string containing the DNS domain.
  */
-@property (copy, nullable) NSString *domainName API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *domainName API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property matchDomains
  * @discussion An array of strings containing domain strings. If this property is non-nil, the DNS settings will only be used to resolve host names within the specified domains.
  */
-@property (copy, nullable) NSArray<NSString *> *matchDomains API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSArray<NSString *> *matchDomains API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property matchDomainsNoSearch
  * @discussion A boolean indicating if the match domains should be appended to the search domain list.  Default is NO (match domains will be appended to the search domain list).
  */
-@property BOOL matchDomainsNoSearch API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property BOOL matchDomainsNoSearch API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterControlProvider.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterControlProvider.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterControlProvider.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterControlProvider.h	2018-07-08 23:07:24.000000000 +0200
@@ -22,7 +22,7 @@
  * @interface NEFilterControlProvider
  * @discussion The NEFilterControlProvider class declares the programmatic interface for an object that is responsible for installing filtering rules on the device.
  */
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEFilterControlProvider : NEFilterProvider
 
 /*!
@@ -43,13 +43,13 @@
 					  };
 
  */
-@property (copy, nullable) NSDictionary<NSString *, NSDictionary<NSString *, NSObject *> *> *remediationMap API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (copy, nullable) NSDictionary<NSString *, NSDictionary<NSString *, NSObject *> *> *remediationMap API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property URLAppendStringMap
  * @discussion A dictionary containing strings to be appended to URLs.
  */
-@property (copy, nullable) NSDictionary<NSString *, NSString *> *URLAppendStringMap API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (copy, nullable) NSDictionary<NSString *, NSString *> *URLAppendStringMap API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method handleRemediationForFlow:completionHandler:
@@ -57,7 +57,7 @@
  * @param flow An NEFilterFlow object containing details about the flow that requires remediation.
  * @param completionHandler A block that must be called when the NEFilterControlProvider is ready for the NEFilterDataProvider to re-process the new flow. NEFilterControlVerdict stores the verdict through which the control provider determines if a flow needs to be dropped or allowed. The verdict also indicates if the control plugin wants the data plugin to update its rules and handle the verdict.
  */
-- (void)handleRemediationForFlow:(NEFilterFlow *)flow completionHandler:(void (^)(NEFilterControlVerdict *))completionHandler API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+- (void)handleRemediationForFlow:(NEFilterFlow *)flow completionHandler:(void (^)(NEFilterControlVerdict *))completionHandler API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 
 /*!
@@ -66,20 +66,20 @@
  * @param flow An NEFilterFlow object containing details about the flow that requires a rules update.
  * @param completionHandler A block that must be called when the NEFilterControlProvider is ready for the NEFilterDataProvider to re-process the new flow. NEFilterControlVerdict stores the verdict through which the control provider determines if a flow needs to be dropped or allowed. The verdict also indicates if the control plugin wants the data plugin to update its rules and handle the verdict.
  */
-- (void)handleNewFlow:(NEFilterFlow *)flow completionHandler:(void (^)(NEFilterControlVerdict *))completionHandler API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+- (void)handleNewFlow:(NEFilterFlow *)flow completionHandler:(void (^)(NEFilterControlVerdict *))completionHandler API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method notifyRulesChanged
  * @discussion This function is called by filter control implementations to notify the data provider "out of band" that the rules changed.
  */
-- (void)notifyRulesChanged API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+- (void)notifyRulesChanged API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method handleReport:
  * @discussion This function is called by the framework when the data provider extension returns a verdict with the report property set to True. Subclass implementations may override this method to handle the flow report.
  * @param report The report being delivered
  */
-- (void)handleReport:(NEFilterReport *)report API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+- (void)handleReport:(NEFilterReport *)report API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterDataProvider.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterDataProvider.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterDataProvider.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterDataProvider.h	2018-07-08 23:07:24.000000000 +0200
@@ -30,7 +30,7 @@
  * @interface NEFilterDataProvider
  * @discussion The NEFilterDataProvider class declares the programmatic interface for an object that evaluates network data flows based on a set of locally-available rules and makes decisions about whether to block or allow the flows.
  */
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEFilterDataProvider : NEFilterProvider
 
 /*!
@@ -39,7 +39,7 @@
  * @param flow An NEFilterFlow object containing details about the new flow.
  * @return An NEFilterNewFlowVerdict object containing the veridct for the new flow.
  */
-- (NEFilterNewFlowVerdict *)handleNewFlow:(NEFilterFlow *)flow API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+- (NEFilterNewFlowVerdict *)handleNewFlow:(NEFilterFlow *)flow API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method handleInboundDataFromFlow:readBytesStartOffset:readBytes:
@@ -49,7 +49,7 @@
  * @param readBytes The data that was read.
  * @return An NEFilterFlowDataVerdict containing the verdict for the flow.
  */
-- (NEFilterDataVerdict *)handleInboundDataFromFlow:(NEFilterFlow *)flow readBytesStartOffset:(NSUInteger)offset readBytes:(NSData *)readBytes API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+- (NEFilterDataVerdict *)handleInboundDataFromFlow:(NEFilterFlow *)flow readBytesStartOffset:(NSUInteger)offset readBytes:(NSData *)readBytes API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method handleOutboundDataFromFlow:readBytesStartOffset:readBytes:
@@ -59,7 +59,7 @@
  * @param readBytes The data that was read.
  * @return An NEFilterFlowDataVerdict containing the verdict for the flow.
  */
-- (NEFilterDataVerdict *)handleOutboundDataFromFlow:(NEFilterFlow *)flow readBytesStartOffset:(NSUInteger)offset readBytes:(NSData *)readBytes API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+- (NEFilterDataVerdict *)handleOutboundDataFromFlow:(NEFilterFlow *)flow readBytesStartOffset:(NSUInteger)offset readBytes:(NSData *)readBytes API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method handleInboundDataCompleteForFlow:
@@ -67,7 +67,7 @@
  * @param flow The flow
  * @return The final NEFilterFlowDataVerdict verdict for the flow.
  */
-- (NEFilterDataVerdict *)handleInboundDataCompleteForFlow:(NEFilterFlow *)flow API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+- (NEFilterDataVerdict *)handleInboundDataCompleteForFlow:(NEFilterFlow *)flow API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method handleOutboundDataCompleteForFlow:
@@ -75,7 +75,7 @@
  * @param flow The flow
  * @return The final NEFilterFlowDataVerdict verdict for the flow.
  */
-- (NEFilterDataVerdict *)handleOutboundDataCompleteForFlow:(NEFilterFlow *)flow API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+- (NEFilterDataVerdict *)handleOutboundDataCompleteForFlow:(NEFilterFlow *)flow API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method handleRemediationForFlow:
@@ -83,13 +83,13 @@
  * @param flow The flow
  * @return The final NEFilterRemediationVerdict verdict for the flow.
  */
-- (NEFilterRemediationVerdict *)handleRemediationForFlow:(NEFilterFlow *)flow API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+- (NEFilterRemediationVerdict *)handleRemediationForFlow:(NEFilterFlow *)flow API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method handleRulesChanged
  * @discussion This function is called by the framework when -[NEFilterControlProvider notifyRulesChanged] is called. Subclasses should override this method to reload new rules from disk.
  */
-- (void)handleRulesChanged API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+- (void)handleRulesChanged API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @end
 
@@ -99,7 +99,7 @@
  *
  * NEFilterDataVerdict is part of NetworkExtension.framework
  */
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEFilterDataVerdict : NEFilterVerdict <NSSecureCoding,NSCopying>
 
 /*!
@@ -107,14 +107,14 @@
  * @discussion This class method returns a verdict indicating that the flow should be allowed.
  * @return The NEFilterDataVerdict object.
  */
-+ (NEFilterDataVerdict *) allowVerdict API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
++ (NEFilterDataVerdict *) allowVerdict API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method dropVerdict
  * @discussion This class method returns a verdict indicating that the flow should be dropped.
  * @return The NEFilterDataVerdict object.
  */
-+ (NEFilterDataVerdict *) dropVerdict API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
++ (NEFilterDataVerdict *) dropVerdict API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method remediateVerdictWithRemediationURLMapKey:remediationButtonTextMapKey:
@@ -123,7 +123,7 @@
  * @param remediationButtonTextMapKey Remediation button map key used by the data plugin to get the remediation button text. Passing nil will set the button text to "Request Access"
  * @return The NEFilterDataVerdict object.
  */
-+ (NEFilterDataVerdict *)remediateVerdictWithRemediationURLMapKey:(nullable NSString *)remediationURLMapKey remediationButtonTextMapKey:(nullable NSString *)remediationButtonTextMapKey API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
++ (NEFilterDataVerdict *)remediateVerdictWithRemediationURLMapKey:(nullable NSString *)remediationURLMapKey remediationButtonTextMapKey:(nullable NSString *)remediationButtonTextMapKey API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method dataVerdictWithPassBytes:peekBytes:
@@ -132,14 +132,14 @@
  * @param peekBytes The number of bytes after the end of the bytes passed that the filter wants to see in the next call to -[NEFilterDataProvider handleOutboundDataFromFlow:readBytesStartOffset:readBytes:] or -[NEFilterDataProvider handleInboundDataFromFlow:readBytesStartOffset:readBytes:].
  * @return The data flow verdict.
  */
-+ (NEFilterDataVerdict *)dataVerdictWithPassBytes:(NSUInteger)passBytes peekBytes:(NSUInteger)peekBytes API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
++ (NEFilterDataVerdict *)dataVerdictWithPassBytes:(NSUInteger)passBytes peekBytes:(NSUInteger)peekBytes API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method needRulesVerdict
  * @discussion This class method returns a verdict indicating that control provider needs to be asked how to handle the data flow. The control provider can either drop or allow the flow, or update the rules and ask the data provider to decide on the data flow again.
  * @return The NEFilterDataVerdict object.
  */
-+ (NEFilterDataVerdict *)needRulesVerdict API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
++ (NEFilterDataVerdict *)needRulesVerdict API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 @end
 
 /*!
@@ -148,7 +148,7 @@
  *
  * NEFilterRemediationVerdict is part of NetworkExtension.framework
  */
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEFilterRemediationVerdict : NEFilterVerdict <NSSecureCoding,NSCopying>
 
 /*!
@@ -156,21 +156,21 @@
  * @discussion This class method returns a verdict indicating that the flow should be allowed.
  * @return The NEFilterRemediationVerdict object.
  */
-+ (NEFilterRemediationVerdict *) allowVerdict API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
++ (NEFilterRemediationVerdict *) allowVerdict API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method dropVerdict
  * @discussion This class method returns a verdict indicating that the flow should be dropped.
  * @return The NEFilterRemediationVerdict object.
  */
-+ (NEFilterRemediationVerdict *) dropVerdict API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
++ (NEFilterRemediationVerdict *) dropVerdict API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method needRulesVerdict
  * @discussion This class method returns a verdict indicating that control provider needs to be asked how to handle the remediation. The control provider can either drop or allow the flow, or update the rules and ask the data provider to decide on the data flow again.
  * @return The NEFilterRemediationVerdict object.
  */
-+ (NEFilterRemediationVerdict *) needRulesVerdict API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
++ (NEFilterRemediationVerdict *) needRulesVerdict API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterFlow.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterFlow.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterFlow.h	2018-06-23 06:57:30.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterFlow.h	2018-07-08 23:07:24.000000000 +0200
@@ -29,31 +29,31 @@
  *
  * NEFilterFlow is part of NetworkExtension.framework
  */
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEFilterFlow : NSObject <NSSecureCoding,NSCopying>
 /*!
  * @property URL
  * @discussion The flow's HTTP request URL. Will be nil if the flow did not originate from WebKit.
  */
-@property (readonly, nullable) NSURL *URL API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (readonly, nullable) NSURL *URL API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property sourceAppUniqueIdentifier
  * @discussion A byte string that uniquely identifies the binary for each build of the source application of the flow.
  */
-@property (readonly, nullable) NSData *sourceAppUniqueIdentifier API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (readonly, nullable) NSData *sourceAppUniqueIdentifier API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property sourceAppIdentifier
  * @discussion A string containing the identifier of the source application of the flow. This identifier stays the same for all versions and builds of the application. This identifier is unique among all applications.
  */
-@property (readonly, nullable) NSString *sourceAppIdentifier API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (readonly, nullable) NSString *sourceAppIdentifier API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property sourceAppVersion
  * @discussion The short version string of the source application. Will be nil if the app info is unavailable.
  */
-@property (readonly, nullable) NSString *sourceAppVersion API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (readonly, nullable) NSString *sourceAppVersion API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @end
 
@@ -63,24 +63,24 @@
  *
  * NEFilterBrowserFlow is part of NetworkExtension.framework
  */
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEFilterBrowserFlow :  NEFilterFlow <NSSecureCoding,NSCopying>
 /*!
  *	@property request
  *	@discussion The NSURLRequest of the flow. This property is always nil for the control providers.
  */
-@property (readonly, nullable) NSURLRequest *request API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly, nullable) NSURLRequest *request API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  *	@property response
  *	@discussion The NSURLResponse of the flow. This will be nil until the request is sent to the server and the response headers are received. And this property is always nil for the control providers.
  */
-@property (readonly, nullable) NSURLResponse *response API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly, nullable) NSURLResponse *response API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 /*!
  *	@property parentURL
  *	@discussion The parent URL for the current flow which is created to load the sub frames because the flow with the parent URL was allowed. Will be nil if the parent flow does not exist.
  */
-@property (readonly, nullable) NSURL *parentURL API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (readonly, nullable) NSURL *parentURL API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 @end
 
 /*!
@@ -89,39 +89,39 @@
  *
  * NEFilterSocketFlow is part of NetworkExtension.framework
  */
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEFilterSocketFlow : NEFilterFlow <NSSecureCoding,NSCopying>
 /*!
  * @property remoteEndpoint
  * @discussion The flow's remote endpoint. This endpoint object may be nil when [NEFilterDataProvider handleNewFlow:] is invoked and if so will be populated upon receiving network data.
 		In such a case, filtering on the flow may still be performed based on its socket type, socket family or socket protocol.
  */
-@property (readonly, nullable) NWEndpoint *remoteEndpoint API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (readonly, nullable) NWEndpoint *remoteEndpoint API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property localEndpoint
  * @discussion The flow's local endpoint. This endpoint object may be nil when [NEFilterDataProvider handleNewFlow:] is invoked and if so will be populated upon receiving network data.
 		In such a case, filtering on the flow may still be performed based on its socket type, socket family or socket protocol.
  */
-@property (readonly, nullable) NWEndpoint *localEndpoint API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (readonly, nullable) NWEndpoint *localEndpoint API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  *	@property socketFamily
  *	@discussion Socket family of the socket flow, such as PF_INET.
  */
-@property int socketFamily API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+@property int socketFamily API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  *	@property socketType
  *	@discussion Socket type of the socket flow, such as SOCK_STREAM.
  */
-@property int socketType API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+@property int socketType API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  *	@property socketProtocol
  *	@discussion Socket protocol of the socket flow, such as IPPROTO_TCP.
  */
-@property int socketProtocol API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+@property int socketProtocol API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterManager.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterManager.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterManager.h	2018-06-29 16:31:28.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterManager.h	2018-07-12 11:49:22.000000000 +0200
@@ -39,13 +39,13 @@
 	NEFilterManagerErrorConfigurationStale = 3,
 	/*! @const NEFilterManagerErrorConfigurationCannotBeRemoved The filter configuration cannot be removed. */
 	NEFilterManagerErrorConfigurationCannotBeRemoved = 4,
-} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*! @const NEFilterErrorDomain The filter error domain */
-NEFILTER_EXPORT NSString * const NEFilterErrorDomain API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+NEFILTER_EXPORT NSString * const NEFilterErrorDomain API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*! @const NEFilterConfigurationDidChangeNotification Name of the NSNotification that is posted when the filter configuration changes. */
-NEFILTER_EXPORT NSString * const NEFilterConfigurationDidChangeNotification API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+NEFILTER_EXPORT NSString * const NEFilterConfigurationDidChangeNotification API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @interface NEFilterManager
@@ -55,53 +55,53 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEFilterManager : NSObject
 
 /*!
  * @method sharedManager
  * @return The singleton NEFilterManager object for the calling process.
  */
-+ (NEFilterManager *)sharedManager API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
++ (NEFilterManager *)sharedManager API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method loadFromPreferencesWithCompletionHandler:
  * @discussion This function loads the current filter configuration from the caller's filter preferences.
  * @param completionHandler A block that will be called when the load operation is completed. The NSError passed to this block will be nil if the load operation succeeded, non-nil otherwise.
  */
-- (void)loadFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+- (void)loadFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method removeFromPreferencesWithCompletionHandler:
  * @discussion This function removes the filter configuration from the caller's filter preferences. If the filter is enabled, the filter becomes disabled.
  * @param completionHandler A block that will be called when the remove operation is completed. The NSError passed to this block will be nil if the remove operation succeeded, non-nil otherwise.
  */
-- (void)removeFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+- (void)removeFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method saveToPreferencesWithCompletionHandler:
  * @discussion This function saves the filter configuration in the caller's filter preferences. If the filter is enabled, it will become active.
  * @param completionHandler A block that will be called when the save operation is completed. The NSError passed to this block will be nil if the save operation succeeded, non-nil otherwise.
  */
-- (void)saveToPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+- (void)saveToPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property localizedDescription
  * @discussion A string containing a description of the filter.
  */
-@property (copy, nullable) NSString *localizedDescription API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *localizedDescription API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property providerConfiguration
  * @discussion An NEFilterProviderConfiguration object containing the provider-specific portion of the filter configuration.
  */
-@property (strong, nullable) NEFilterProviderConfiguration *providerConfiguration API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (strong, nullable) NEFilterProviderConfiguration *providerConfiguration API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property enabled
  * @discussion Toggles the enabled status of the filter. Setting this property will disable filter configurations of other apps. This property will be set to NO when other filter configurations are enabled.
  */
-@property (getter=isEnabled) BOOL enabled API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (getter=isEnabled) BOOL enabled API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProvider.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProvider.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProvider.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProvider.h	2018-07-12 11:48:47.000000000 +0200
@@ -25,8 +25,8 @@
  *	This key is used to indicate the Remediation URL. The URL should follow the scheme
  *	http or https to be used by the content filter.
  */
-NEFILTER_EXPORT NSString const *NEFilterProviderRemediationMapRemediationURLs API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);			// Key for RemediationURL
-NEFILTER_EXPORT NSString const *NEFilterProviderRemediationMapRemediationButtonTexts API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);	// Key for Remediation button text
+NEFILTER_EXPORT NSString const *NEFilterProviderRemediationMapRemediationURLs API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);			// Key for RemediationURL
+NEFILTER_EXPORT NSString const *NEFilterProviderRemediationMapRemediationButtonTexts API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);	// Key for Remediation button text
 
 /*!
  *	Strings which can be appended or inserted into the remediation URL
@@ -49,7 +49,7 @@
  *
  * NEFilterProvider is part of NetworkExtension.framework
  */
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEFilterProvider : NEProvider
 
 /*!
@@ -60,7 +60,7 @@
  * filter was started successfully, subclass implementations must pass the nil value to this block. If an error occurred
  * while starting the filter, sublcass implementations must pass a non-nil NSError containing more details about the error.
  */
-- (void)startFilterWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+- (void)startFilterWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method stopFilterWithReason:completionHandler:
@@ -70,7 +70,7 @@
  * @param completionHandler A block that must be called when the process of stopping the filter is complete.
  */
 - (void)stopFilterWithReason:(NEProviderStopReason)reason
-		   completionHandler:(void (^)(void))completionHandler API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+		   completionHandler:(void (^)(void))completionHandler API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property filterConfiguration
@@ -78,7 +78,7 @@
  * property can change during the lifetime of a filter. Filter implementations can use KVO to be notified when the
  * configuration changes.
  */
-@property (readonly) NEFilterProviderConfiguration *filterConfiguration API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (readonly) NEFilterProviderConfiguration *filterConfiguration API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @end
 
@@ -89,7 +89,7 @@
  *
  * NEFilterVerdict is part of NetworkExtension.framework
  */
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEFilterVerdict : NSObject <NSSecureCoding,NSCopying>
 
 /*!
@@ -101,7 +101,7 @@
  * effect. This property applies when the action taken upon a flow is allow, deny, remediate, or filterData (filterData
  * for new flows only).
  */
-@property BOOL shouldReport API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property BOOL shouldReport API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @end
 
@@ -112,7 +112,7 @@
  *
  * NEFilterNewFlowVerdict is part of NetworkExtension.framework
  */
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEFilterNewFlowVerdict : NEFilterVerdict <NSSecureCoding,NSCopying>
 
 /*!
@@ -122,21 +122,21 @@
  * to decide on the new flow again.
  * @return The NEFilterNewFlowVerdict object.
  */
-+ (NEFilterNewFlowVerdict *) needRulesVerdict API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
++ (NEFilterNewFlowVerdict *) needRulesVerdict API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method allowVerdict
  * @discussion This class method returns a verdict indicating that the flow should be allowed.
  * @return The NEFilterNewFlowVerdict object.
  */
-+ (NEFilterNewFlowVerdict *) allowVerdict API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
++ (NEFilterNewFlowVerdict *) allowVerdict API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method dropVerdict
  * @discussion This class method returns a verdict indicating that the flow should be dropped.
  * @return The NEFilterNewFlowVerdict object.
  */
-+ (NEFilterNewFlowVerdict *) dropVerdict API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
++ (NEFilterNewFlowVerdict *) dropVerdict API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 /*!
  * @method remediateVerdictWithRemediationURLMapKey:remediationButtonTextMapKey:
  * @discussion This class method returns a verdict indicating that a "content blocked" page should be displayed to
@@ -145,7 +145,7 @@
  * @return The NEFilterNewFlowVerdict object.
  */
 + (NEFilterNewFlowVerdict *)remediateVerdictWithRemediationURLMapKey:(NSString *)remediationURLMapKey
-										 remediationButtonTextMapKey:(NSString *)remediationButtonTextMapKey API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+										 remediationButtonTextMapKey:(NSString *)remediationButtonTextMapKey API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method URLAppendStringVerdictWithMapKey
@@ -153,7 +153,7 @@
  * @param urlAppendMapKey URL Append map key to be used by the data plugin to notify what the url should be appended with
  * @return The NEFilterNewFlowVerdict object.
  */
-+ (NEFilterNewFlowVerdict *)URLAppendStringVerdictWithMapKey:(NSString *)urlAppendMapKey API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
++ (NEFilterNewFlowVerdict *)URLAppendStringVerdictWithMapKey:(NSString *)urlAppendMapKey API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method filterDataVerdictWithFilterInbound:peekInboundBytes:filterOutbound:peekOutboundBytes:
@@ -170,7 +170,7 @@
 + (NEFilterNewFlowVerdict *)filterDataVerdictWithFilterInbound:(BOOL)filterInbound
 											  peekInboundBytes:(NSUInteger)peekInboundBytes
 												filterOutbound:(BOOL)filterOutbound
-											 peekOutboundBytes:(NSUInteger)peekOutboundBytes API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+											 peekOutboundBytes:(NSUInteger)peekOutboundBytes API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @end
 
@@ -181,7 +181,7 @@
  *
  * NEFilterControlVerdict is part of NetworkExtension.framework
  */
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEFilterControlVerdict : NEFilterNewFlowVerdict <NSSecureCoding,NSCopying>
 
 /*!
@@ -191,7 +191,7 @@
  * @param updateRules YES if the control provider has updated the rules and wants to communicate that to the data provider
  * @return The NEFilterControlVerdict object.
  */
-+ (NEFilterControlVerdict *)allowVerdictWithUpdateRules:(BOOL)updateRules API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
++ (NEFilterControlVerdict *)allowVerdictWithUpdateRules:(BOOL)updateRules API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method dropVerdictWithUpdateRules:
@@ -200,7 +200,7 @@
  * @param updateRules YES if the control provider has updated the rules and wants to communicate that to the data provider
  * @return The NEFilterControlVerdict object.
  */
-+ (NEFilterControlVerdict *)dropVerdictWithUpdateRules:(BOOL)updateRules API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
++ (NEFilterControlVerdict *)dropVerdictWithUpdateRules:(BOOL)updateRules API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method updateRules
@@ -208,7 +208,7 @@
  * and the rules needed by the data provider have been set.
  * @return The NEFilterControlVerdict object.
  */
-+ (NEFilterControlVerdict *)updateRules API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
++ (NEFilterControlVerdict *)updateRules API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @end
 
@@ -229,7 +229,7 @@
 	NEFilterActionRemediate = 3,
 	/*! @const NEFilterActionFilterData Filtering data on the flow */
 	NEFilterActionFilterData = 4,
-} API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @interface NEFilterReport
@@ -238,7 +238,7 @@
  *
  * NEFilterReport is part of NetworkExtension.framework
  */
-API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEFilterReport : NSObject <NSSecureCoding,NSCopying>
 
 /*!
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProviderConfiguration.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProviderConfiguration.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProviderConfiguration.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFilterProviderConfiguration.h	2018-07-12 11:48:47.000000000 +0200
@@ -13,56 +13,56 @@
  * @interface NEFilterProviderConfiguration
  * @discussion The NEFilterProviderConfiguration class declares the programmatic interface of an object that configures a plugin-based content filter.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEFilterProviderConfiguration : NSObject <NSSecureCoding,NSCopying>
 
 /*!
  * @property filterBrowsers
  * @discussion If YES, the filter plugin will be allowed to filter browser traffic. If NO, the filter plugin will not see any browser flows. Defaults to NO. At least one of filterBrowsers and filterSockets should be set to YES to make the filter take effect.
  */
-@property BOOL filterBrowsers API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property BOOL filterBrowsers API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property filterSockets
  * @discussion If YES, the filter plugin will be allowed to filter socket traffic. If NO, the filter plugin will not see any socket flows. Defaults to NO. At least one of filterBrowsers and filterSockets should be set to YES to make the filter take effect.
  */
-@property BOOL filterSockets API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property BOOL filterSockets API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property vendorConfiguration
  * @discussion An optional dictionary of plugin-specific keys to be passed to the plugin.
  */
-@property (copy, nullable) NSDictionary<NSString *,id> *vendorConfiguration API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSDictionary<NSString *,id> *vendorConfiguration API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property serverAddress
  * @discussion The optional address of the server used to support the filter.
  */
-@property (copy, nullable) NSString *serverAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *serverAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property username
  * @discussion The optional username associated with the filter.
  */
-@property (copy, nullable) NSString *username API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *username API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property organization
  * @discussion The optional organization associated with the filter.
  */
-@property (copy, nullable) NSString *organization API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *organization API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property passwordReference
  * @discussion The optional password keychain reference associated with the filter.
  */
-@property (copy, nullable) NSData *passwordReference API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSData *passwordReference API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property identityReference
  * @discussion The optional certificate identity keychain reference associated with the filter.
  */
-@property (copy, nullable) NSData *identityReference API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSData *identityReference API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFlowMetaData.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFlowMetaData.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFlowMetaData.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEFlowMetaData.h	2018-07-12 11:48:47.000000000 +0200
@@ -13,20 +13,20 @@
  * @interface NEFlowMetaData
  * @discussion The NEFlowMetaData class declares the programmatic interface for an object that contains extra information about a flow.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEFlowMetaData : NSObject <NSCopying,NSSecureCoding>
 
 /*!
  * @property sourceAppUniqueIdentifier
  * @discussion A byte string that uniquely identifies the binary for each build of the source application of the flow. The data object may be empty in cases where the flow originates from a system process.
  */
-@property (readonly) NSData *sourceAppUniqueIdentifier API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSData *sourceAppUniqueIdentifier API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property sourceAppSigningIdentifier
  * @discussion A string containing the signing identifier (almost always equivalent to the bundle identifier) of the source app of the flow. The string may be empty in cases where the flow originates from a system process.
  */
-@property (readonly) NSString *sourceAppSigningIdentifier API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSString *sourceAppSigningIdentifier API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEHotspotConfigurationManager.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEHotspotConfigurationManager.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEHotspotConfigurationManager.h	2018-06-29 16:31:28.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEHotspotConfigurationManager.h	2018-07-08 23:07:24.000000000 +0200
@@ -37,7 +37,7 @@
 	NEHotspotConfigurationEAPTypeEAPTTLS = 21,
 	NEHotspotConfigurationEAPTypeEAPPEAP = 25,
 	NEHotspotConfigurationEAPTypeEAPFAST = 43
-} API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos) NS_SWIFT_NAME(NEHotspotEAPSettings.EAPType);
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos) NS_SWIFT_NAME(NEHotspotEAPSettings.EAPType);
 
 /*!
  * @typedef NEHotspotConfigurationEAPTTLSInnerAuthenticationType
@@ -54,7 +54,7 @@
 	NEHotspotConfigurationEAPTTLSInnerAuthenticationMSCHAP = 2,
 	NEHotspotConfigurationEAPTTLSInnerAuthenticationMSCHAPv2 = 3,
 	NEHotspotConfigurationEAPTTLSInnerAuthenticationEAP = 4
-} API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos) NS_SWIFT_NAME(NEHotspotEAPSettings.TTLSInnerAuthenticationType);
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos) NS_SWIFT_NAME(NEHotspotEAPSettings.TTLSInnerAuthenticationType);
 
 /*!
  * @typedef NEHotspotConfigurationEAPTLSVersion
@@ -67,7 +67,7 @@
 	NEHotspotConfigurationEAPTLSVersion_1_0 = 0,
 	NEHotspotConfigurationEAPTLSVersion_1_1 = 1,
 	NEHotspotConfigurationEAPTLSVersion_1_2 = 2,
-} API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos) NS_SWIFT_NAME(NEHotspotEAPSettings.TLSVersion);
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos) NS_SWIFT_NAME(NEHotspotEAPSettings.TLSVersion);
 
 /*!
  * @interface NEHotspotHS20Settings
@@ -75,7 +75,7 @@
  *   NEHotspotHS20Settings class provides a set of properties that are required
  *   to discover and negotiate Hotspot 2.0 Wi-Fi networks.
  */
-API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEHotspotHS20Settings : NSObject <NSCopying,NSSecureCoding>
 
 /*!
@@ -83,28 +83,28 @@
  * @discussion Domain Name of Legacy Hotspot or Hotspot 2.0 Wi-Fi Network.
  *   This Domain Name is used for Wi-Fi Hotspot 2.0 negotiation.
  */
-@property (nonnull, readonly) NSString *domainName API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (nonnull, readonly) NSString *domainName API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property roamingEnabled
  * @discussion If set to YES, allows connection to networks of roaming service
  *   providers. Defaults to NO.
  */
-@property (getter=isRoamingEnabled) BOOL roamingEnabled API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (getter=isRoamingEnabled) BOOL roamingEnabled API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property roamingConsortiumOIs
  * @discussion Array of Roaming Consortium Organization Identifiers used
  *   for Wi-Fi Hotspot 2.0 negotiation.
  */
-@property (copy) NSArray<NSString *> *roamingConsortiumOIs API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (copy) NSArray<NSString *> *roamingConsortiumOIs API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property naiRealmNames
  * @discussion Array of Network Access Identifier Realm names used for
  *   Wi-Fi Hotspot 2.0 negotiation.
  */
-@property (copy) NSArray<NSString *> *naiRealmNames API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (copy) NSArray<NSString *> *naiRealmNames API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property MCCAndMNCs
@@ -112,7 +112,7 @@
  *   pairs used for Wi-Fi Hotspot 2.0 negotiation. Each string must contain
  *   exactly six digits.
  */
-@property (copy) NSArray<NSString *> *MCCAndMNCs API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (copy) NSArray<NSString *> *MCCAndMNCs API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method initWithDomainName:roamingEnabled
@@ -124,7 +124,7 @@
  * @param roamingEnabled If YES, allows connections to networks of roaming service providers.
  */
 - (instancetype)initWithDomainName:(NSString *)domainName
-						   roamingEnabled:(BOOL)roamingEnabled API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+						   roamingEnabled:(BOOL)roamingEnabled API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @end
 
@@ -134,7 +134,7 @@
  *   NEHotspotEAPSettings class provides a set of properties that are required
  *   to configure a WPA/WPA2 Enterprise or Hotspot 2.0 Wi-Fi networks.
  */
-API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEHotspotEAPSettings : NSObject <NSCopying,NSSecureCoding>
 
 /*!
@@ -142,35 +142,35 @@
  * @discussion Array of supported EAP Types. Refer to NEHotspotConfigurationEAPType
  *   for valid values.
  */
-@property (copy) NSArray<NSNumber *> *supportedEAPTypes API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (copy) NSArray<NSNumber *> *supportedEAPTypes API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property username
  * @discussion A UTF-8 encoded string containing username component of the user authentication
  *   credentials. Length of this property must be between 1 and 253 characters.
  */
-@property (copy) NSString *username API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (copy) NSString *username API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property outerIdentity
  * @discussion Identity string to be used in EAP-Response/Identity of the outer phase. This key is only
  *   relevant to TTLS, PEAP, and EAP-FAST.
  */
-@property (copy) NSString *outerIdentity API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (copy) NSString *outerIdentity API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property ttlsInnerAuthentication
  * @discussion Specifies the inner authentication used by the TTLS module.
  *   Possible values are PAP, CHAP, MSCHAP, MSCHAPv2, and EAP. Defaults to EAP.
  */
-@property NEHotspotConfigurationTTLSInnerAuthenticationType ttlsInnerAuthenticationType API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property NEHotspotConfigurationTTLSInnerAuthenticationType ttlsInnerAuthenticationType API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property password
  * @discussion The password component of the 802.1X authentication credential.
  *   Length of this property must be between 1 and 64 characters.
  */
-@property (copy) NSString *password API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (copy) NSString *password API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property trustedServerNames
@@ -178,7 +178,7 @@
  *   The string could have wildcards to specify the name, such as "*.mycompany.net". If a server presents
  *   a certificate with DNSName or Common Name that isn't in this list, it won't be trusted.
  */
-@property (copy) NSArray<NSString *> *trustedServerNames API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (copy) NSArray<NSString *> *trustedServerNames API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property isTLSClientCertificateRequired
@@ -186,14 +186,14 @@
  *   If NO, allows for zero-factor authentication for EAP-TLS. The default is YES for EAP-TLS,
  *   and NO for other EAP types.
  */
-@property (getter=isTLSClientCertificateRequired) BOOL tlsClientCertificateRequired API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (getter=isTLSClientCertificateRequired) BOOL tlsClientCertificateRequired API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property preferredTLSVersion
  * @discussion TLS version to use during the TLS handshake.
  *   Default value is NEHotspotConfigurationEAPTLSVersion_1_2.
  */
-@property NEHotspotConfigurationEAPTLSVersion preferredTLSVersion API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property NEHotspotConfigurationEAPTLSVersion preferredTLSVersion API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method setIdentity
@@ -209,7 +209,7 @@
  * is not found in the application's keychain else returns YES.
  *
  */
-- (BOOL) setIdentity:(SecIdentityRef) identity API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+- (BOOL) setIdentity:(SecIdentityRef) identity API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method setTrustedServerCertificates
@@ -225,7 +225,7 @@
  * @result returns NO if any element in the array is not an object of type SecCertificateRef or if API
  * fails to find persistent reference for each element from the application's keychain else return YES.
  */
-- (BOOL) setTrustedServerCertificates:(NSArray *) certificates API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+- (BOOL) setTrustedServerCertificates:(NSArray *) certificates API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @end
 
@@ -235,20 +235,20 @@
  *   The NEHotspotConfiguration class represents set of properties that are required
  *   to configure a Wi-Fi Network.
  */
-API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEHotspotConfiguration : NSObject <NSCopying,NSSecureCoding>
 
 /*!
  * @property SSID
  * @discussion SSID of the Wi-Fi Network.
  */
-@property (readonly) NSString * SSID API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (readonly) NSString * SSID API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property joinOnce
  * @discussion if set to YES the configuration will not be persisted. Default is NO.
  */
-@property BOOL joinOnce API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property BOOL joinOnce API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property lifeTimeInDays
@@ -257,7 +257,7 @@
  *   A configuration does not get deleted automatically if this property is not set or set to an invalid value.
  *   This property does not apply to Enterprise and HS2.0 networks.
  */
-@property (copy) NSNumber * lifeTimeInDays API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+@property (copy) NSNumber * lifeTimeInDays API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method initWithSSID:
@@ -268,7 +268,7 @@
  * @param SSID The SSID of the Open Wi-Fi Network.
  *   Length of SSID must be between 1 and 32 characters.
  */
-- (instancetype)initWithSSID:(NSString *)SSID API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+- (instancetype)initWithSSID:(NSString *)SSID API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method initWithSSID:passphrase:isWEP
@@ -284,7 +284,7 @@
  * @param isWEP YES specifies WEP Wi-Fi Network else WPA/WPA2 Personal Wi-Fi Network
  */
 - (instancetype)initWithSSID:(NSString *)SSID
-					  passphrase:(NSString *)passphrase isWEP:(BOOL)isWEP API_PROHIBITED(macos, watchos, tvos) API_AVAILABLE(ios(11.0));
+					  passphrase:(NSString *)passphrase isWEP:(BOOL)isWEP API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method initWithSSID:eapSettings
@@ -296,7 +296,7 @@
  * @param eapSettings EAP configuration
  */
 - (instancetype)initWithSSID:(NSString *)SSID
-					  eapSettings:(NEHotspotEAPSettings *)eapSettings API_PROHIBITED(macos, watchos, tvos) API_AVAILABLE(ios(11.0));
+					  eapSettings:(NEHotspotEAPSettings *)eapSettings API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method initWithHS20Settings:eapSettings
@@ -308,7 +308,7 @@
  * @param eapSettings EAP configuration
  */
 - (instancetype)initWithHS20Settings:(NEHotspotHS20Settings *)hs20Settings
-						eapSettings:(NEHotspotEAPSettings *)eapSettings API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+						eapSettings:(NEHotspotEAPSettings *)eapSettings API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 
 @end
@@ -348,7 +348,7 @@
 	NEHotspotConfigurationErrorJoinOnceNotSupported 		= 12,
 	NEHotspotConfigurationErrorAlreadyAssociated 			= 13,
 	NEHotspotConfigurationErrorApplicationIsNotInForeground 	= 14
-} API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @interface NEHotspotConfigurationManager
@@ -356,7 +356,7 @@
  *   The NEHotspotConfigurationManager class allows an application to
  *   Add/Update/Remove Wi-Fi Network Configuraton.
  */
-API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEHotspotConfigurationManager : NSObject
 
 @property (class, readonly, strong) NEHotspotConfigurationManager *sharedManager;
@@ -374,7 +374,7 @@
  *
  */
 - (void)applyConfiguration:(NEHotspotConfiguration *)configuration
-						completionHandler:(void (^ __nullable)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+						completionHandler:(void (^ __nullable)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method removeConfigurationForSSID:
@@ -383,14 +383,14 @@
  *   after the configuration is removed.
  * @param SSID Wi-Fi SSID for which the configuration is to be deleted.
  */
-- (void)removeConfigurationForSSID:(NSString *)SSID API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+- (void)removeConfigurationForSSID:(NSString *)SSID API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method removeConfigurationForNetworkName:
  * @discussion This function removes Wi-Fi configuration.
  * @param domainName HS2.0 domainName for which the configuration is to be deleted.
  */
-- (void)removeConfigurationForHS20DomainName:(NSString *)domainName API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+- (void)removeConfigurationForHS20DomainName:(NSString *)domainName API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 
 /*!
@@ -398,7 +398,7 @@
  * @discussion This function returns array of SSIDs and HS2.0 Domain Names that the calling application has configured.
  *   It returns nil if there are no networks configurred by the calling application.
  */
-- (void)getConfiguredSSIDsWithCompletionHandler:(void (^)(NSArray<NSString *> *))completionHandler API_AVAILABLE(ios(11.0)) API_PROHIBITED(macos, watchos, tvos);
+- (void)getConfiguredSSIDsWithCompletionHandler:(void (^)(NSArray<NSString *> *))completionHandler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEHotspotHelper.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEHotspotHelper.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEHotspotHelper.h	2018-06-29 16:31:28.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEHotspotHelper.h	2018-07-12 11:48:47.000000000 +0200
@@ -92,7 +92,7 @@
 	kNEHotspotHelperCommandTypePresentUI		= 4,
 	kNEHotspotHelperCommandTypeMaintain			= 5,
 	kNEHotspotHelperCommandTypeLogoff			= 6,
-} API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+} API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @typedef NEHotspotHelperResult
@@ -129,7 +129,7 @@
 	kNEHotspotHelperResultAuthenticationRequired= 4,
 	kNEHotspotHelperResultUnsupportedNetwork	= 5,
 	kNEHotspotHelperResultTemporaryFailure		= 6,
-} API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+} API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @typedef NEHotspotHelperConfidence
@@ -149,7 +149,7 @@
 	kNEHotspotHelperConfidenceNone		= 0,
 	kNEHotspotHelperConfidenceLow		= 1,
 	kNEHotspotHelperConfidenceHigh		= 2,
-} API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+} API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @interface NEHotspotNetwork
@@ -159,7 +159,7 @@
  *   to evaluate the current network or filter the Wi-Fi scan list, it
  *   annotates the NEHotspotNetwork via the setConfidence method.
  */
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEHotspotNetwork : NSObject
 
 /*!
@@ -167,14 +167,14 @@
  * @discussion The SSID for the Wi-Fi network.
  */
 @property (readonly) NSString * SSID
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property BSSID
  * @discussion The BSSID for the Wi-Fi network.
  */
 @property (readonly) NSString * BSSID
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property signalStrength
@@ -183,14 +183,14 @@
  *   the range 0.0 (weak/no signal) to 1.0 (strong signal).
  */
 @property (readonly) double signalStrength
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property secure
  * @discussion Indicates whether the network is secure
  */
 @property (readonly, getter=isSecure) BOOL secure
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property autoJoined
@@ -199,7 +199,7 @@
  *   (YES) or joined by the user (NO).
  */
 @property (readonly, getter=didAutoJoin) BOOL autoJoined
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property justJoined
@@ -209,7 +209,7 @@
  *   is for the initial join, or the subsequent periodic callback.
  */
 @property (readonly, getter=didJustJoin) BOOL justJoined
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property chosenHelper
@@ -221,7 +221,7 @@
  *   and restarted.
  */
 @property (readonly, getter=isChosenHelper) BOOL chosenHelper
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method setConfidence
@@ -234,7 +234,7 @@
  *   kNEHotspotHelperCommandTypeFilterScanList commands.
  */
 - (void)setConfidence:(NEHotspotHelperConfidence)confidence
-	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+	API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method setPassword
@@ -249,7 +249,7 @@
  *   command.
  */
 - (void)setPassword:(NSString *)password
-	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+	API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @end
 
@@ -267,7 +267,7 @@
  *   network or networkList (Evaluate/FilterScanList only),
  *   then delivers it.
  */
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEHotspotHelperCommand : NSObject
 
 /*!
@@ -276,7 +276,7 @@
  *   The type of the command.
  */
 @property (readonly) NEHotspotHelperCommandType commandType
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property network
@@ -284,7 +284,7 @@
  *   The network associated with the command. May be nil.
  */
 @property (readonly, nullable) NEHotspotNetwork * network
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @property networkList
@@ -294,7 +294,7 @@
  *   This property returns an NSArray of NEHotspotNetwork.
  */
 @property (readonly, nullable) NSArray<NEHotspotNetwork *> * networkList
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method createResponse:
@@ -306,7 +306,7 @@
  *   NEHotspotHelperResponse with the specified result.
  */
 - (NEHotspotHelperResponse *)createResponse:(NEHotspotHelperResult)result
-	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+	API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method createTCPConnection
@@ -319,7 +319,7 @@
  *   non-nil NWTCPConnection object if successful, nil otherwise
  */
 - (NWTCPConnection *)createTCPConnection:(NWEndpoint *)endpoint
-	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+	API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method createUDPSession
@@ -332,7 +332,7 @@
  *   non-nil NWUDPSession object if successful, nil otherwise
  */
 - (NWUDPSession *)createUDPSession:(NWEndpoint *)endpoint
-	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+	API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @end
 
@@ -342,7 +342,7 @@
  *   The HotspotHelper creates an NEHotspotHelperResponse object to provide
  *   the results of running the corresponding NEHotspotHelperCommand.
  */
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEHotspotHelperResponse : NSObject
 
 /*!
@@ -356,7 +356,7 @@
  *   the current network.
  */
 - (void)setNetwork:(NEHotspotNetwork *)network
-	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+	API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method setNetworkList
@@ -370,7 +370,7 @@
  *   confidence in handling should not be specified.
  */
 - (void)setNetworkList:(NSArray<NEHotspotNetwork *> *)networkList
-	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+	API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method deliver
@@ -380,7 +380,7 @@
  *   Deliver the NEHotspotHelperResponse to the HotspotHelper infrastructure.
  */
 - (void)deliver
-	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+	API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 @end
 
 /*!
@@ -393,7 +393,7 @@
  *   The block is invoked every time there is a command to be processed.
  */
 typedef void (^NEHotspotHelperHandler)(NEHotspotHelperCommand * cmd)
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 NEHS_EXPORT
 /*!
@@ -410,7 +410,7 @@
  *   name if the helper indicated that it was able to handle the network.
  */
 const NSString * kNEHotspotHelperOptionDisplayName
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @interface NEHotspotHelper
@@ -418,7 +418,7 @@
  *   The NEHotspotHelper class allows an application to register itself as a
  *   HotspotHelper.
  */
-API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos)
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NEHotspotHelper : NSObject
 
 /*!
@@ -456,7 +456,7 @@
 + (BOOL)registerWithOptions:(nullable NSDictionary<NSString *,NSObject *> *)options
 					  queue:(dispatch_queue_t)queue
 					handler:(NEHotspotHelperHandler)handler
-	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+	API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method logoff:
@@ -482,7 +482,7 @@
  *   kNEHotspotHelperResultSuccess, the Wi-Fi network is disassociated.
  */
 + (BOOL)logoff:(NEHotspotNetwork *)network
-	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+	API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  * @method supportedNetworkInterfaces
@@ -504,7 +504,7 @@
  *   non-nil NSArray of NEHotspotNetwork objects otherwise.
  */
 + (NSArray *_Nullable)supportedNetworkInterfaces /* of NEHotspotNetwork */
-	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+	API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @end
 
@@ -523,7 +523,7 @@
  *   the NEHotspotHelperCommand object.
  */
 - (void)bindToHotspotHelperCommand:(NEHotspotHelperCommand *)command
-	API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, watchos, tvos);
+	API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, watchos, tvos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEIPv4Settings.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEIPv4Settings.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEIPv4Settings.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEIPv4Settings.h	2018-07-12 11:49:22.000000000 +0200
@@ -24,7 +24,7 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEIPv4Settings : NSObject <NSSecureCoding,NSCopying>
 
 /*!
@@ -34,31 +34,31 @@
  * @param subnetMasks An array of IPv4 subnet masks represented as dotted decimal strings.
  * @return The initialized object.
  */
-- (instancetype)initWithAddresses:(NSArray<NSString *> *)addresses subnetMasks:(NSArray<NSString *> *)subnetMasks API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (instancetype)initWithAddresses:(NSArray<NSString *> *)addresses subnetMasks:(NSArray<NSString *> *)subnetMasks API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property addresses
  * @discussion An array of IPv4 addresses represented as dotted decimal strings. These addresses will be set on the virtual interface used by the VPN tunnel.
  */
-@property (readonly) NSArray<NSString *> *addresses API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSArray<NSString *> *addresses API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property subnetMasks
  * @discussion An array of IPv4 subnet masks represented as dotted decimal strings. These subnet masks will be set along with their corresponding addresses from the addresses array on the virtual interface used by the VPN tunnel.
  */
-@property (readonly) NSArray<NSString *> *subnetMasks API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSArray<NSString *> *subnetMasks API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property includedRoutes
  * @discussion An array of NEIPv4Route objects. Traffic matching these routes will be routed through the virtual interface used by the VPN tunnel.
  */
-@property (copy, nullable) NSArray<NEIPv4Route *> *includedRoutes API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSArray<NEIPv4Route *> *includedRoutes API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property excludedRoutes
  * @discussion An array of NEIPv4Route objects. Traffic matching these routes will be routed through the current primary physical interface of the device.
  */
-@property (copy, nullable) NSArray<NEIPv4Route *> *excludedRoutes API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSArray<NEIPv4Route *> *excludedRoutes API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
@@ -68,7 +68,7 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEIPv4Route : NSObject <NSSecureCoding,NSCopying>
 
 /*!
@@ -78,31 +78,31 @@
  * @param subnetMask The subnet mask of the destination network.
  * @return The initialized NEIPv4Route.
  */
-- (instancetype)initWithDestinationAddress:(NSString *)address subnetMask:(NSString *)subnetMask API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (instancetype)initWithDestinationAddress:(NSString *)address subnetMask:(NSString *)subnetMask API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property destinationAddress
  * @discussion An IPv4 address represented as a dotted decimal string. 
  */
-@property (readonly) NSString *destinationAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSString *destinationAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property destinationSubnetMask
  * @discussion An IPv4 subnet mask represented as a dotted decimal string. This mask in combination with the destinationAddress property is used to determine the destination network of the route.
  */
-@property (readonly) NSString *destinationSubnetMask API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSString *destinationSubnetMask API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property gatewayAddress
  * @discussion The IPv4 address of the route's gateway. If this property is nil then the route's gateway will be set to the tunnel's virtual interface.
  */
-@property (copy, nullable) NSString *gatewayAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *gatewayAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method defaultRoute
  * @return A route object that represents the IPv4 default route.
  */
-+ (NEIPv4Route * const)defaultRoute API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
++ (NEIPv4Route * const)defaultRoute API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEIPv6Settings.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEIPv6Settings.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEIPv6Settings.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEIPv6Settings.h	2018-07-08 23:07:24.000000000 +0200
@@ -24,7 +24,7 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEIPv6Settings : NSObject <NSSecureCoding,NSCopying>
 
 /*!
@@ -34,31 +34,31 @@
  * @param networkPrefixLengths An array of NSNumber objects each containing the length in bits of the network prefix of the corresponding address in the addresses parameter.
  * @return The initialized object.
  */
-- (instancetype)initWithAddresses:(NSArray<NSString *> *)addresses networkPrefixLengths:(NSArray<NSNumber *> *)networkPrefixLengths API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (instancetype)initWithAddresses:(NSArray<NSString *> *)addresses networkPrefixLengths:(NSArray<NSNumber *> *)networkPrefixLengths API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property addresses
  * @discussion An array of IPv6 addresses represented strings. These addresses will be set on the virtual interface used by the VPN tunnel.
  */
-@property (readonly) NSArray<NSString *> *addresses API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSArray<NSString *> *addresses API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property networkPrefixLengths
  * @discussion An array of NSNumber objects each representing the length in bits of the network prefix of the corresponding address in the addresses property.
  */
-@property (readonly) NSArray<NSNumber *> *networkPrefixLengths API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSArray<NSNumber *> *networkPrefixLengths API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property includedRoutes
  * @discussion An array of NEIPv6Route objects. Traffic matching these routes will be routed through the virtual interface used by the VPN tunnel.
  */
-@property (copy, nullable) NSArray<NEIPv6Route *> *includedRoutes API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSArray<NEIPv6Route *> *includedRoutes API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property excludedRoutes
  * @discussion An array of NEIPv6Route objects. Traffic matching these routes will be routed through the current primary physical interface of the device.
  */
-@property (copy, nullable) NSArray<NEIPv6Route *> *excludedRoutes API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSArray<NEIPv6Route *> *excludedRoutes API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
@@ -78,31 +78,31 @@
  * @param networkPrefixLength A number containing the length in bits of the network prefix of the destination network.
  * @return The initialized NEIPv6Route.
  */
-- (instancetype)initWithDestinationAddress:(NSString *)address networkPrefixLength:(NSNumber *)networkPrefixLength API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (instancetype)initWithDestinationAddress:(NSString *)address networkPrefixLength:(NSNumber *)networkPrefixLength API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property destinationAddress
  * @discussion An IPv6 address represented as a string.
  */
-@property (readonly) NSString *destinationAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSString *destinationAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property destinationNetworkPrefixLength
  * @discussion A number containing the length in bits of the network prefix of the destination network. This prefix in combination with the destinationAddress property is used to determine the destination network of the route.
  */
-@property (readonly) NSNumber *destinationNetworkPrefixLength API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSNumber *destinationNetworkPrefixLength API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property gatewayAddress
  * @discussion The IPv6 address of the route's gateway. If this property is nil then the route's gateway will be set to the tunnel's virtual interface.
  */
-@property (copy, nullable) NSString *gatewayAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *gatewayAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method defaultRoute
  * @return A route object that represents the IPv6 default route.
  */
-+ (NEIPv6Route * const)defaultRoute API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
++ (NEIPv6Route * const)defaultRoute API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEOnDemandRule.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEOnDemandRule.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEOnDemandRule.h	2018-06-29 16:31:28.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEOnDemandRule.h	2018-07-12 11:49:22.000000000 +0200
@@ -33,7 +33,7 @@
 	NEOnDemandRuleActionEvaluateConnection = 3,
 	/*! @const NEOnDemandRuleActionIgnore Do not start the VPN connection, and leave the VPN connection in its current state */
 	NEOnDemandRuleActionIgnore = 4,
-} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @typedef NEOnDemandRuleInterfaceType
@@ -41,14 +41,14 @@
  */
 typedef NS_ENUM(NSInteger, NEOnDemandRuleInterfaceType) {
 	/*! @const NEOnDemandRuleInterfaceTypeAny */
-	NEOnDemandRuleInterfaceTypeAny API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos) = 0,
+	NEOnDemandRuleInterfaceTypeAny API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos) = 0,
 	/*! @const NEOnDemandRuleInterfaceTypeEthernet Wired Ethernet */
-	NEOnDemandRuleInterfaceTypeEthernet API_AVAILABLE(macos(10.11)) API_PROHIBITED(ios, watchos, tvos) = 1,
+	NEOnDemandRuleInterfaceTypeEthernet API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios, watchos, tvos) = 1,
 	/*! @const NEOnDemandRuleInterfaceTypeWiFi WiFi */
-	NEOnDemandRuleInterfaceTypeWiFi API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos) = 2,
+	NEOnDemandRuleInterfaceTypeWiFi API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos) = 2,
 	/*! @const NEOnDemandRuleInterfaceTypeCellular Cellular */
-	NEOnDemandRuleInterfaceTypeCellular API_AVAILABLE(ios(8.0)) API_PROHIBITED(macos, watchos, tvos) = 3,
-} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+	NEOnDemandRuleInterfaceTypeCellular API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, watchos, tvos) = 3,
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @interface NEOnDemandRule
@@ -58,44 +58,44 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEOnDemandRule : NSObject <NSSecureCoding,NSCopying>
 
 /*!
  * @property action
  * @discussion The rule's action
  */
-@property (readonly) NEOnDemandRuleAction action API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NEOnDemandRuleAction action API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property DNSSearchDomainMatch
  * @discussion An array of NSString objects. If the current default search domain is equal to one of the strings in this array and all of the other conditions in the rule match, then the rule matches. If this property is nil (the default), then the current default search domain does not factor into the rule match.
  */
-@property (copy, nullable) NSArray<NSString *> *DNSSearchDomainMatch API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSArray<NSString *> *DNSSearchDomainMatch API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property DNSServerAddressMatch
  * @discussion An array of DNS server IP addresses represented as NSString objects. If each of the current default DNS servers is equal to one of the strings in this array and all of the other conditions in the rule match, then the rule matches. If this property is nil (the default), then the default DNS servers do not factor into the rule match.
  */
-@property (copy, nullable) NSArray<NSString *> *DNSServerAddressMatch API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSArray<NSString *> *DNSServerAddressMatch API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property interfaceTypeMatch
  * @discussion The type of interface that this rule matches. If the current primary network interface is of this type and all of the other conditions in the rule match, then the rule matches. If this property is 0 (the default), then the current primary interface type does not factor into the rule match.
  */
-@property NEOnDemandRuleInterfaceType interfaceTypeMatch API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property NEOnDemandRuleInterfaceType interfaceTypeMatch API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property SSIDMatch
  * @discussion An array of NSString objects. If the Service Set Identifier (SSID) of the current primary connected network matches one of the strings in this array and all of the other conditions in the rule match, then the rule matches. If this property is nil (the default), then the current primary connected network SSID does not factor into the rule match.
  */
-@property (copy, nullable) NSArray<NSString *> *SSIDMatch API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSArray<NSString *> *SSIDMatch API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property probeURL
  * @discussion An HTTP or HTTPS URL. If a request sent to this URL results in a HTTP 200 OK response and all of the other conditions in the rule match, then then rule matches. If this property is nil (the default), then an HTTP request does not factor into the rule match.
  */
-@property (copy, nullable) NSURL *probeURL API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSURL *probeURL API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
@@ -107,7 +107,7 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEOnDemandRuleConnect : NEOnDemandRule
 @end
 
@@ -119,7 +119,7 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEOnDemandRuleDisconnect : NEOnDemandRule
 @end
 
@@ -131,7 +131,7 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEOnDemandRuleIgnore : NEOnDemandRule
 @end
 
@@ -143,14 +143,14 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEOnDemandRuleEvaluateConnection : NEOnDemandRule
 
 /*!
  * @property connectionRules
  * @discussion An array of NEEvaluateConnectionRule objects. Each NEEvaluateConnectionRule object is evaluated in order against the properties of the network connection being established.
  */
-@property (copy, nullable) NSArray<NEEvaluateConnectionRule *> *connectionRules API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSArray<NEEvaluateConnectionRule *> *connectionRules API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
@@ -163,7 +163,7 @@
 	NEEvaluateConnectionRuleActionConnectIfNeeded = 1,
 	/*! @const NEEvaluateConnectionRuleActionNeverConnect Do not start the VPN connection */
 	NEEvaluateConnectionRuleActionNeverConnect = 2,
-} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @interface NEEvaluateConnectionRule
@@ -171,38 +171,38 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEEvaluateConnectionRule : NSObject <NSSecureCoding,NSCopying>
 
 /*!
  * @method initWithMatchDomains:andAction
  * @discussion Initialize an NEEvaluateConnectionRule instance with a list of destination host domains and an action
  */
-- (instancetype)initWithMatchDomains:(NSArray<NSString *> *)domains andAction:(NEEvaluateConnectionRuleAction)action API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+- (instancetype)initWithMatchDomains:(NSArray<NSString *> *)domains andAction:(NEEvaluateConnectionRuleAction)action API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property action
  * @discussion The action to take if the properties of the network connection being established match the rule.
  */
-@property (readonly) NEEvaluateConnectionRuleAction action API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NEEvaluateConnectionRuleAction action API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property matchDomains
  * @discussion An array of NSString objects. If the host name of the destination of the network connection being established shares a suffix with one of the strings in this array, then the rule matches.
  */
-@property (readonly) NSArray<NSString *> *matchDomains API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSArray<NSString *> *matchDomains API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property useDNSServers
  * @discussion An array of NSString objects. If the rule matches the connection being established and the action is NEEvaluateConnectionRuleActionConnectIfNeeded, the DNS servers specified in this array are used to resolve the host name of the destination while evaluating connectivity to the destination. If the resolution fails for any reason, the VPN is started.
  */
-@property (copy, nullable) NSArray<NSString *> *useDNSServers API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSArray<NSString *> *useDNSServers API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property probeURL
  * @discussion An HTTP or HTTPS URL. If the rule matches the connection being established and the action is NEEvaluateConnectionRuleActionConnectIfNeeded and a request sent to this URL results in a response with an HTTP response code other than 200, then the VPN is started.
  */
-@property (copy, nullable) NSURL *probeURL API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSURL *probeURL API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelFlow.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelFlow.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelFlow.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelFlow.h	2018-07-12 11:48:47.000000000 +0200
@@ -24,7 +24,7 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEPacketTunnelFlow : NSObject
 
 /*!
@@ -32,7 +32,7 @@
  * @discussion Read available IP packets from the flow.
  * @param completionHandler A block that will be executed to handle the packets. This block takes an array of NSData objects and an array of NSNumber objects. The NSData and NSNumber in corresponding indicies in the array represent one packet. If after handling the packets the caller wants to read more packets then the caller must call this method again.
  */
-- (void)readPacketsWithCompletionHandler:(void (^)(NSArray<NSData *> *packets, NSArray<NSNumber *> *protocols))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)readPacketsWithCompletionHandler:(void (^)(NSArray<NSData *> *packets, NSArray<NSNumber *> *protocols))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method writePackets:completionHandler:
@@ -40,21 +40,21 @@
  * @param packets An array of NSData objects, each containing packet data to be written.
  * @param protocols An array of NSNumber objects. Each number contains the protocol of the packet in the corresponding index in the packets array.
  */
-- (BOOL)writePackets:(NSArray<NSData *> *)packets withProtocols:(NSArray<NSNumber *> *)protocols API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (BOOL)writePackets:(NSArray<NSData *> *)packets withProtocols:(NSArray<NSNumber *> *)protocols API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method readPacketObjectsWithCompletionHandler:
  * @discussion Read available IP packets from the flow.
  * @param completionHandler A block that will be executed to handle the packets. This block takes an array of NEPacket objects. If after handling the packets the caller wants to read more packets then the caller must call this method again.
  */
-- (void)readPacketObjectsWithCompletionHandler:(void (^)(NSArray<NEPacket *> *packets))completionHandler API_AVAILABLE(macos(10.12), ios(10.0)) API_PROHIBITED(watchos, tvos);
+- (void)readPacketObjectsWithCompletionHandler:(void (^)(NSArray<NEPacket *> *packets))completionHandler API_AVAILABLE(macos(10.12), ios(10.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method writePacketObjects:
  * @discussion Write multiple IP packets to the flow.
  * @param packets An array of NEPacket objects, each containing packet data and protocol family to be written.
  */
-- (BOOL)writePacketObjects:(NSArray<NEPacket *> *)packets API_AVAILABLE(macos(10.12), ios(10.0)) API_PROHIBITED(watchos, tvos);
+- (BOOL)writePacketObjects:(NSArray<NEPacket *> *)packets API_AVAILABLE(macos(10.12), ios(10.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelNetworkSettings.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelNetworkSettings.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelNetworkSettings.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelNetworkSettings.h	2018-07-12 11:48:47.000000000 +0200
@@ -29,32 +29,32 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEPacketTunnelNetworkSettings : NETunnelNetworkSettings
 
 /*!
  * @property IPv4Settings
  * @discussion An NEIPv4Settings object that contains the desired tunnel IPv4 settings.
  */
-@property (copy, nullable) NEIPv4Settings *IPv4Settings API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NEIPv4Settings *IPv4Settings API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property IPv6Settings
  * @discussion An NEIPv6Settings object that contains the desired tunnel IPv6 settings.
  */
-@property (copy, nullable) NEIPv6Settings *IPv6Settings API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NEIPv6Settings *IPv6Settings API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property tunnelOverheadBytes
  * @discussion An NSNumber object containing the number of bytes of overhead appended to each outbound packet through the tunnel. The MTU for the TUN interface is computed by subtracting this value from the MTU of the primary physical interface.
  */
-@property (copy, nullable) NSNumber *tunnelOverheadBytes API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSNumber *tunnelOverheadBytes API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property MTU
  * @discussion An NSNumber object containing the Maximum Transmission Unit (MTU) size in bytes to assign to the TUN interface. If this property is set, the tunnelOverheadBytes property is ignored.
  */
-@property (copy, nullable) NSNumber *MTU API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSNumber *MTU API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelProvider.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelProvider.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelProvider.h	2018-06-29 16:31:28.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEPacketTunnelProvider.h	2018-07-08 23:07:24.000000000 +0200
@@ -31,7 +31,7 @@
  *
  * NEPacketTunnelProvider is part of NetworkExtension.framework.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEPacketTunnelProvider : NETunnelProvider
 
 /*!
@@ -40,7 +40,7 @@
  * @param options A dictionary containing keys and values passed by the provider's containing app. If the containing app did not start the tunnel then this parameter will be nil.
  * @param completionHandler A block that must be called when the process of startingt the tunnel is complete. If the tunnel cannot be established then the subclass' implementation of this method must pass a non-nil NSError object to this block. A value of nil passed to the completion handler indicates that the tunnel was successfully established.
  */
-- (void)startTunnelWithOptions:(nullable NSDictionary<NSString *,NSObject *> *)options completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)startTunnelWithOptions:(nullable NSDictionary<NSString *,NSObject *> *)options completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method stopTunnelWithReason:completionHandler:
@@ -48,20 +48,20 @@
  * @param reason An NEProviderStopReason indicating why the tunnel is being stopped.
  * @param completionHandler A block that must be called when the tunnel is completely torn down.
  */
-- (void)stopTunnelWithReason:(NEProviderStopReason)reason completionHandler:(void (^)(void))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)stopTunnelWithReason:(NEProviderStopReason)reason completionHandler:(void (^)(void))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method cancelTunnelWithError:
  * @discussion This function is called by tunnel provider implementations to initiate tunnel destruction when a network error is encountered that renders the tunnel no longer viable. Subclasses should not override this method.
  * @param error An NSError object containing details about the error that the tunnel provider implementation encountered.
  */
-- (void)cancelTunnelWithError:(nullable NSError *)error API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)cancelTunnelWithError:(nullable NSError *)error API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property packetFlow
  * @discussion An NEPacketFlow object that the tunnel provider implementation should use to receive packets from the network stack and inject packets into the network stack. Every time the tunnel is started the packet flow object is in an initialized state and must be explicitly opened before any packets can be received or injected.
  */
-@property (readonly) NEPacketTunnelFlow *packetFlow API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NEPacketTunnelFlow *packetFlow API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method createTCPConnectionThroughTunnelToEndpoint:enableTLS:TLSParameters:delegate:
@@ -72,7 +72,7 @@
  * @param delegate An object to use as the connection delegate. This object should conform to the NWTCPConnectionAuthenticationDelegate protocol.
  * @return An NWTCPConnection object.
  */
-- (NWTCPConnection *)createTCPConnectionThroughTunnelToEndpoint:(NWEndpoint *)remoteEndpoint enableTLS:(BOOL)enableTLS TLSParameters:(nullable NWTLSParameters *)TLSParameters delegate:(nullable id)delegate API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (NWTCPConnection *)createTCPConnectionThroughTunnelToEndpoint:(NWEndpoint *)remoteEndpoint enableTLS:(BOOL)enableTLS TLSParameters:(nullable NWTLSParameters *)TLSParameters delegate:(nullable id)delegate API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method createUDPSessionThroughTunnelToEndpoint:fromEndpoint:
@@ -81,7 +81,7 @@
  * @param localEndpoint An NWHostEndpoint object that specifies the local IP address endpoint to use as the source endpoint of the UDP session.
  * @return An NWUDPSession object.
  */
-- (NWUDPSession *)createUDPSessionThroughTunnelToEndpoint:(NWEndpoint *)remoteEndpoint fromEndpoint:(nullable NWHostEndpoint *)localEndpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (NWUDPSession *)createUDPSessionThroughTunnelToEndpoint:(NWEndpoint *)remoteEndpoint fromEndpoint:(nullable NWHostEndpoint *)localEndpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProvider.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProvider.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProvider.h	2018-06-23 06:57:30.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProvider.h	2018-07-12 11:49:23.000000000 +0200
@@ -53,7 +53,7 @@
 	NEProviderStopReasonUserSwitch = 13,
 	/*! @const NEProviderStopReasonConnectionFailed Failed to establish connection. */
 	NEProviderStopReasonConnectionFailed = 14,
-} API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+} API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @file NEProvider.h
@@ -70,7 +70,7 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEProvider : NSObject
 
 /*!
@@ -78,13 +78,13 @@
  * @discussion This function is called by the framework when the system is about to go to sleep. Subclass developers can override this method to implement custom behavior such as closing connections or pausing some network activity.
  * @param completionHandler When the method is finished handling the sleep event it must execute this completion handler.
  */
-- (void)sleepWithCompletionHandler:(void (^)(void))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)sleepWithCompletionHandler:(void (^)(void))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method wake
  * @discussion This function is called by the framework immediately after the system wakes up from sleep. Subclass developers can override this method to implement custom behavior such as re-establishing connections or resuming some network activity.
  */
-- (void)wake API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)wake API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method createTCPConnectionToEndpoint:enableTLS:TLSParameters:delegate:
@@ -95,7 +95,7 @@
  * @param delegate An object to use as the connections delegate. This object should conform to the NWTCPConnectionAuthenticationDelegate protocol.
  * @return An NWTCPConnection object.
  */
-- (NWTCPConnection *)createTCPConnectionToEndpoint:(NWEndpoint *)remoteEndpoint enableTLS:(BOOL)enableTLS TLSParameters:(nullable NWTLSParameters *)TLSParameters delegate:(nullable id)delegate API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (NWTCPConnection *)createTCPConnectionToEndpoint:(NWEndpoint *)remoteEndpoint enableTLS:(BOOL)enableTLS TLSParameters:(nullable NWTLSParameters *)TLSParameters delegate:(nullable id)delegate API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method createUDPSessionToEndpoint:fromEndpoint:
@@ -104,7 +104,7 @@
  * @param localEndpoint An NWHostEndpoint object that specifies the local IP address endpoint to use as the source endpoint of the UDP session.
  * @return An NWUDPSession object.
  */
-- (NWUDPSession *)createUDPSessionToEndpoint:(NWEndpoint *)remoteEndpoint fromEndpoint:(nullable NWHostEndpoint *)localEndpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (NWUDPSession *)createUDPSessionToEndpoint:(NWEndpoint *)remoteEndpoint fromEndpoint:(nullable NWHostEndpoint *)localEndpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method displayMessage:completionHandler:
@@ -112,13 +112,13 @@
  * @param message The message to be displayed.
  * @param completionHandler A block that is executed when the user acknowledges the message. If this method is called on a NEFilterDataProvider instance or the message cannot be displayed, then the completion handler block will be executed immediately with success parameter set to NO. If the message was successfully displayed to the user, then the completion handler block is executed with the success parameter set to YES when the user dismisses the message.
  */
-- (void)displayMessage:(NSString *)message completionHandler:(void (^)(BOOL success))completionHandler API_DEPRECATED_WITH_REPLACEMENT("UILocalNotification", macos(10.12, 10.14), ios(10.0, 12.0)) API_PROHIBITED(watchos, tvos);
+- (void)displayMessage:(NSString *)message completionHandler:(void (^)(BOOL success))completionHandler API_DEPRECATED_WITH_REPLACEMENT("UILocalNotification", macos(10.12, 10.14), ios(10.0, 12.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property defaultPath
  * @discussion The current default path for connections created by the provider. Use KVO to watch for network changes.
  */
-@property (readonly, nullable) NWPath *defaultPath API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly, nullable) NWPath *defaultPath API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProxySettings.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProxySettings.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProxySettings.h	2018-06-29 16:31:28.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProxySettings.h	2018-07-12 11:48:47.000000000 +0200
@@ -22,7 +22,7 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEProxyServer : NSObject <NSSecureCoding,NSCopying>
 
 /*!
@@ -31,37 +31,37 @@
  * @param address The string representation of the proxy server IP address.
  * @param port The TCP port of the proxy server.
  */
-- (instancetype)initWithAddress:(NSString *)address port:(NSInteger)port API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (instancetype)initWithAddress:(NSString *)address port:(NSInteger)port API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property address
  * @discussion The string representation of the proxy server IP address.
  */
-@property (readonly) NSString *address API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSString *address API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property port
  * @discussion The TCP port of the proxy server.
  */
-@property (readonly) NSInteger port API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSInteger port API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property authenticationRequired
  * @discussion A flag indicating if the server requires authentication credentials.
  */
-@property BOOL authenticationRequired API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property BOOL authenticationRequired API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property username
  * @discussion The username portion of the authentication credential to use when communicating with the proxy server.
  */
-@property (copy, nullable) NSString *username API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *username API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property password
  * @discussion The password portion of the authentication credential to use when communicating with the proxy server. This property is only saved persistently if the username property is non-nil and non-empty and if the authenticationRequired flag is set.
  */
-@property (copy, nullable) NSString *password API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *password API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
@@ -71,68 +71,68 @@
  *
  * NEProxySettings is used in the context of a Network Extension configuration to specify the proxy that should be used for network traffic when the Network Extension is active.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEProxySettings : NSObject <NSSecureCoding,NSCopying>
 
 /*!
  * @property autoProxyConfigurationEnabled
  * @discussion A boolean indicating if proxy auto-configuration is enabled.
  */
-@property BOOL autoProxyConfigurationEnabled API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property BOOL autoProxyConfigurationEnabled API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property proxyAutoConfigurationURL
  * @discussion A URL specifying where the PAC script is located.
  */
-@property (copy, nullable) NSURL *proxyAutoConfigurationURL API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSURL *proxyAutoConfigurationURL API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property proxyAutoConfigurationJavaScript
  * @discussion A string containing the PAC JavaScript source code.
  */
-@property (copy, nullable) NSString *proxyAutoConfigurationJavaScript API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *proxyAutoConfigurationJavaScript API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property HTTPEnabled
  * @discussion A boolean indicating if the static HTTP proxy is enabled.
  */
-@property BOOL HTTPEnabled API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property BOOL HTTPEnabled API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property HTTPServer
  * @discussion A NEProxyServer object containing the HTTP proxy server settings.
  */
-@property (copy, nullable) NEProxyServer *HTTPServer API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NEProxyServer *HTTPServer API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property HTTPSEnabled
  * @discussion A boolean indicating if the static HTTPS proxy is enabled.
  */
-@property BOOL HTTPSEnabled API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property BOOL HTTPSEnabled API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property HTTPSServer
  * @discussion A NEProxyServer object containing the HTTPS proxy server settings.
  */
-@property (copy, nullable) NEProxyServer *HTTPSServer API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NEProxyServer *HTTPSServer API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property excludeSimpleHostnames
  * @discussion A flag indicating if the proxy settings should not be used for network destinations specified using single-label host names.
  */
-@property BOOL excludeSimpleHostnames API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property BOOL excludeSimpleHostnames API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property exceptionList
  * @discussion An array of domain strings. If the destination host name of a connection shares a suffix with one of these strings then the proxy settings will not be used for the connection.
  */
-@property (copy, nullable) NSArray<NSString *> *exceptionList API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSArray<NSString *> *exceptionList API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property matchDomains
  * @discussion An array of domain strings. If the destination host name of a connection shares a suffix with one of these strings then the proxy settings will be used for the connection. Otherwise the proxy settings will not be used. If this property is nil then all connections to which the Network Extension applies will use the proxy settings.
  */
-@property (copy, nullable) NSArray<NSString *> *matchDomains API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSArray<NSString *> *matchDomains API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelNetworkSettings.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelNetworkSettings.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelNetworkSettings.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelNetworkSettings.h	2018-07-12 11:48:47.000000000 +0200
@@ -23,7 +23,7 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NETunnelNetworkSettings : NSObject <NSSecureCoding,NSCopying>
 
 /*!
@@ -31,25 +31,25 @@
  * @discussion This function initializes a newly-allocated NETunnelNetworkSettings object with a given tunnel remote address.
  * @param address The address of the remote endpoint that is providing the tunnel service.
  */
-- (instancetype)initWithTunnelRemoteAddress:(NSString *)address API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (instancetype)initWithTunnelRemoteAddress:(NSString *)address API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property tunnelRemoteAddress
  * @discussion A string containing the IP address of the remote endpoint that is providing the tunnel service.
  */
-@property (readonly) NSString *tunnelRemoteAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSString *tunnelRemoteAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property DNSSettings
  * @discussion An NEDNSSettings object that contains the desired tunnel DNS settings.
  */
-@property (copy, nullable) NEDNSSettings *DNSSettings API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NEDNSSettings *DNSSettings API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property proxySettings
  * @discussion An NEProxySettings object that contains the desired tunnel proxy settings.
  */
-@property (copy, nullable) NEProxySettings *proxySettings API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NEProxySettings *proxySettings API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProvider.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProvider.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProvider.h	2018-06-23 06:57:30.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProvider.h	2018-07-12 11:48:47.000000000 +0200
@@ -39,7 +39,7 @@
 	NETunnelProviderErrorNetworkSettingsCanceled = 2,
 	/*! @const NETunnelProviderErrorNetworkSettingsFailed The request to set/clear the tunnel network settings failed. */
 	NETunnelProviderErrorNetworkSettingsFailed = 3,
-} API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+} API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @typedef NETunnelProviderRoutingMethod
@@ -50,11 +50,11 @@
 	NETunnelProviderRoutingMethodDestinationIP = 1,
 	/*! @const NETunnelProviderRoutingMethodSourceApplication Route network traffic to the tunnel based on source application */
 	NETunnelProviderRoutingMethodSourceApplication = 2,
-} API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+} API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 
 /*! @const NETunnelProviderErrorDomain The tunnel provider error domain */
-NETUNNELPROVIDER_EXPORT NSString * const NETunnelProviderErrorDomain API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+NETUNNELPROVIDER_EXPORT NSString * const NETunnelProviderErrorDomain API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @interface NETunnelProvider
@@ -62,7 +62,7 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NETunnelProvider : NEProvider
 
 /*!
@@ -71,7 +71,7 @@
  * @param messageData An NSData object containing the message sent by the container app.
  * @param completionHandler A block that the method can execute to send a response to the container app. If this parameter is non-nil then the method implementation should always execute the block. If this parameter is nil then the method implementation should treat this as an indication that the container app is not expecting a response.
  */
-- (void)handleAppMessage:(NSData *)messageData completionHandler:(nullable void (^)(NSData * __nullable responseData))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)handleAppMessage:(NSData *)messageData completionHandler:(nullable void (^)(NSData * __nullable responseData))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method setTunnelNetworkSettings:completionHandler:
@@ -79,31 +79,31 @@
  * @param tunnelNetworkSettings An NETunnelNetworkSettings object containing all of the desired network settings for the tunnel. Pass nil to clear out the current network settings.
  * @param completionHandler A block that will be called by the framework when the process of setting or clearing the network settings is complete. If an error occurred during the process of setting or clearing the IP network settings then a non-nill NSError object will be passed to this block containing error details.
  */
-- (void)setTunnelNetworkSettings:(nullable NETunnelNetworkSettings *)tunnelNetworkSettings completionHandler:(nullable void (^)( NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)setTunnelNetworkSettings:(nullable NETunnelNetworkSettings *)tunnelNetworkSettings completionHandler:(nullable void (^)( NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property protocolConfiguration
  * @discussion An NEVPNProtocol object containing the provider's current configuration. The value of this property may change during the lifetime of the tunnel provided by this NETunnelProvider, KVO can be used to detect when changes occur.  For different protocol types, this property will contain the corresponding subclass.   For NEVPNProtocolTypePlugin protocol type, this property will contain the NETunnelProviderProtocol subclass.  For NEVPNProtocolTypeIKEv2 protocol type, this property will contain the NEVPNProtocolIKEv2 subclass.
  */
-@property (readonly) NEVPNProtocol *protocolConfiguration API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NEVPNProtocol *protocolConfiguration API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property appRules
  * @discussion An array of NEAppRule objects specifying which applications are currently being routed through the tunnel provided by this NETunnelProvider. If application-based routing is not enabled for the tunnel, then this property is set to nil. 
  */
-@property (readonly, nullable) NSArray<NEAppRule *> *appRules API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly, nullable) NSArray<NEAppRule *> *appRules API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property routingMethod
  * @discussion The method by which network traffic is routed to the tunnel. The default is NETunnelProviderRoutingMethodDestinationIP.
  */
-@property (readonly) NETunnelProviderRoutingMethod routingMethod API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NETunnelProviderRoutingMethod routingMethod API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property reasserting
  * @discussion A flag that indicates to the framework if this NETunnelProvider is currently re-establishing the tunnel. Setting this flag will cause the session status visible to the user to change to "Reasserting". Clearing this flag will change the user-visible status of the session back to "Connected". Setting and clearing this flag only has an effect if the session is in the "Connected" state.
  */
-@property BOOL reasserting API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property BOOL reasserting API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderManager.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderManager.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderManager.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderManager.h	2018-07-12 11:48:47.000000000 +0200
@@ -27,7 +27,7 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NETunnelProviderManager : NEVPNManager
 
 /*!
@@ -35,19 +35,19 @@
  * @discussion This function asynchronously reads all of the NETunnelProvider configurations created by the calling app that have previously been saved to disk and returns them as NETunnelProviderManager objects.
  * @param completionHandler A block that takes an array NETunnelProviderManager objects. The array passed to the block may be empty if no NETunnelProvider configurations were successfully read from the disk.  The NSError passed to this block will be nil if the load operation succeeded, non-nil otherwise.
  */
-+ (void)loadAllFromPreferencesWithCompletionHandler:(void (^)(NSArray<NETunnelProviderManager *> * __nullable managers, NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
++ (void)loadAllFromPreferencesWithCompletionHandler:(void (^)(NSArray<NETunnelProviderManager *> * __nullable managers, NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method copyAppRules
  * @discussion This function returns an array of NEAppRule objects.
  */
-- (nullable NSArray<NEAppRule *> *)copyAppRules API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (nullable NSArray<NEAppRule *> *)copyAppRules API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property routingMethod
  * @discussion The method by which network traffic is routed to the tunnel. The default is NETunnelProviderRoutingMethodDestinationIP.
  */
-@property (readonly) NETunnelProviderRoutingMethod routingMethod API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NETunnelProviderRoutingMethod routingMethod API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderProtocol.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderProtocol.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderProtocol.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderProtocol.h	2018-07-12 11:48:47.000000000 +0200
@@ -24,20 +24,20 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NETunnelProviderProtocol : NEVPNProtocol
 
 /*!
  * @property providerConfiguration
  * @discussion A dictionary containing NETunnelProvider vendor-specific configuration parameters. This dictionary is passed as-is to NETunnelProviders when a tunnel is started.
  */
-@property (copy, nullable) NSDictionary<NSString *,id> *providerConfiguration API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSDictionary<NSString *,id> *providerConfiguration API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property providerBundleIdentifier
  * @discussion A string containing the bundle identifier of the NETunnelProvider to be used by this configuration.
  */
-@property (copy, nullable) NSString *providerBundleIdentifier API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *providerBundleIdentifier API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderSession.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderSession.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderSession.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderSession.h	2018-07-12 11:48:47.000000000 +0200
@@ -18,7 +18,7 @@
  * This API is part of NetworkExtension.framework.
  */
 
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NETunnelProviderSession : NEVPNConnection
 
 /*!
@@ -30,13 +30,13 @@
  *    2. NEVPNErrorConfigurationDisabled
  * @return YES if the tunnel was started successfully, NO if an error occurred.
  */
-- (BOOL)startTunnelWithOptions:(nullable NSDictionary<NSString *,id> *)options andReturnError:(NSError **)error API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (BOOL)startTunnelWithOptions:(nullable NSDictionary<NSString *,id> *)options andReturnError:(NSError **)error API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method stopTunnel
  * @discussion This function is used to stop the tunnel. The tunnel disconnect process is started and this function returns immediately.
  */
-- (void)stopTunnel API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)stopTunnel API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method sendProviderMessage:responseHandler:
@@ -48,7 +48,7 @@
  * @param responseHandler A block that handles the response. Can be set to nil if no response is expected.
  * @return YES if the message was sent successfully, NO if an error occurred.
  */
-- (BOOL)sendProviderMessage:(NSData *)messageData returnError:(NSError **)error responseHandler:(nullable void (^)( NSData * __nullable responseData))responseHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (BOOL)sendProviderMessage:(NSData *)messageData returnError:(NSError **)error responseHandler:(nullable void (^)( NSData * __nullable responseData))responseHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNConnection.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNConnection.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNConnection.h	2018-06-29 16:31:28.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNConnection.h	2018-07-12 11:49:23.000000000 +0200
@@ -32,16 +32,16 @@
     NEVPNStatusReasserting = 4,
     /*! @const NEVPNStatusDisconnecting The VPN is disconnecting. */
     NEVPNStatusDisconnecting = 5,
-} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*! @const NEVPNStatusDidChangeNotification Name of the NSNotification that is posted when the VPN status changes. */
-NEVPN_EXPORT NSString * const NEVPNStatusDidChangeNotification API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+NEVPN_EXPORT NSString * const NEVPNStatusDidChangeNotification API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*! @const NEVPNConnectionStartOptionUsername Specify this key in the options dictionary passed to startVPNTunnelWithOptions:returningError: to override the username saved in the configuration. The value is a string */
-NEVPN_EXPORT NSString * const NEVPNConnectionStartOptionUsername API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+NEVPN_EXPORT NSString * const NEVPNConnectionStartOptionUsername API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*! @const NEVPNConnectionStartOptionPassword Specify this key in the options dictionary passed to startVPNTunnelWithOptions:returningError: to override the password saved in the configuration. The value is a string */
-NEVPN_EXPORT NSString * const NEVPNConnectionStartOptionPassword API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+NEVPN_EXPORT NSString * const NEVPNConnectionStartOptionPassword API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @interface NEVPNConnection
@@ -49,7 +49,7 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEVPNConnection : NSObject
 
 /*!
@@ -60,7 +60,7 @@
  *    2. NEVPNErrorConfigurationDisabled
  * @return YES if the VPN tunnel was started successfully, NO if an error occurred.
  */
-- (BOOL)startVPNTunnelAndReturnError:(NSError **)error API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+- (BOOL)startVPNTunnelAndReturnError:(NSError **)error API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method startVPNTunnelWithOptions:andReturnError:
@@ -74,31 +74,31 @@
  *    2. NEVPNErrorConfigurationDisabled
  * @return YES if the VPN tunnel was started successfully, NO if an error occurred.
  */
-- (BOOL)startVPNTunnelWithOptions:(nullable NSDictionary<NSString *,NSObject *> *)options andReturnError:(NSError **)error API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (BOOL)startVPNTunnelWithOptions:(nullable NSDictionary<NSString *,NSObject *> *)options andReturnError:(NSError **)error API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method stopVPNTunnel:
  * @discussion This function is used to stop the VPN tunnel. The VPN tunnel disconnect process is started and this function returns immediately.
  */
-- (void)stopVPNTunnel API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+- (void)stopVPNTunnel API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property status
  * @discussion The current status of the VPN.
  */
-@property (readonly) NEVPNStatus status API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NEVPNStatus status API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property connectedDate
  * @discussion The date and time when the connection status changed to NEVPNStatusConnected. This property is nil if the connection is not fully established.
  */
-@property (readonly, nullable) NSDate *connectedDate API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly, nullable) NSDate *connectedDate API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property manager
  * @discussion The NEVPNManager associated with this NEVPNConnection.
  */
-@property (readonly) NEVPNManager *manager API_AVAILABLE(macos(10.12), ios(10.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NEVPNManager *manager API_AVAILABLE(macos(10.12), ios(10.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNManager.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNManager.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNManager.h	2018-06-23 06:57:30.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNManager.h	2018-07-08 23:07:25.000000000 +0200
@@ -49,13 +49,13 @@
     NEVPNErrorConfigurationReadWriteFailed = 5,
     /*! @const NEVPNErrorConfigurationUnknown An unknown configuration error occurred. */
     NEVPNErrorConfigurationUnknown = 6,
-} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*! @const NEVPNErrorDomain The VPN error domain */
-NEVPN_EXPORT NSString * const NEVPNErrorDomain API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+NEVPN_EXPORT NSString * const NEVPNErrorDomain API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*! @const NEVPNConfigurationChangeNotification Name of the NSNotification that is posted when the VPN configuration changes. */
-NEVPN_EXPORT NSString * const NEVPNConfigurationChangeNotification API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+NEVPN_EXPORT NSString * const NEVPNConfigurationChangeNotification API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @interface NEVPNManager
@@ -65,28 +65,28 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEVPNManager : NSObject
 
 /*!
  * @method sharedManager
  * @return The singleton NEVPNManager object for the calling process.
  */
-+ (NEVPNManager *)sharedManager API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
++ (NEVPNManager *)sharedManager API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method loadFromPreferencesWithCompletionHandler:
  * @discussion This function loads the current VPN configuration from the caller's VPN preferences.
  * @param completionHandler A block that will be called on the main thread when the load operation is completed. The NSError passed to this block will be nil if the load operation succeeded, non-nil otherwise.
  */
-- (void)loadFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+- (void)loadFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method removeFromPreferencesWithCompletionHandler:
  * @discussion This function removes the VPN configuration from the caller's VPN preferences. If the VPN is enabled, has VPN On Demand enabled, and has VPN On Demand rules, the VPN is disabled and the VPN On Demand rules are de-activated.
  * @param completionHandler A block that will be called on the main thread when the remove operation is completed. The NSError passed to this block will be nil if the remove operation succeeded, non-nil otherwise.
  */
-- (void)removeFromPreferencesWithCompletionHandler:(nullable void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+- (void)removeFromPreferencesWithCompletionHandler:(nullable void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method saveToPreferencesWithCompletionHandler:
@@ -94,7 +94,7 @@
  *
  * @param completionHandler A block that will be called on the main thread when the save operation is completed. The NSError passed to this block will be nil if the save operation succeeded, non-nil otherwise.
  */
-- (void)saveToPreferencesWithCompletionHandler:(nullable void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+- (void)saveToPreferencesWithCompletionHandler:(nullable void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 #if TARGET_OS_OSX
 /*!
@@ -109,43 +109,43 @@
  * @property onDemandRules
  * @discussion An array of NEOnDemandRule objects.
  */
-@property (copy, nullable) NSArray<NEOnDemandRule *> *onDemandRules API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSArray<NEOnDemandRule *> *onDemandRules API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property onDemandEnabled
  * @discussion Toggles VPN On Demand.
  */
-@property (getter=isOnDemandEnabled) BOOL onDemandEnabled API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (getter=isOnDemandEnabled) BOOL onDemandEnabled API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property localizedDescription
  * @discussion A string containing a description of the VPN.
  */
-@property (copy, nullable) NSString *localizedDescription API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *localizedDescription API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property protocol
  * @discussion An NEVPNProtocol object containing the protocol-specific portion of the VPN configuration.
  */
-@property (strong, nullable) NEVPNProtocol *protocol API_DEPRECATED_WITH_REPLACEMENT("Use protocolConfiguration instead", macos(10.11, 10.11), ios(8.0, 9.0)) API_PROHIBITED(watchos, tvos);
+@property (strong, nullable) NEVPNProtocol *protocol API_DEPRECATED_WITH_REPLACEMENT("Use protocolConfiguration instead", macos(10.11, 10.11), ios(8.0, 9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property protocolConfiguration
  * @discussion An NEVPNProtocol object containing the protocol-specific portion of the VPN configuration.
  */
-@property (strong, nullable) NEVPNProtocol *protocolConfiguration API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (strong, nullable) NEVPNProtocol *protocolConfiguration API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property connection
  * @discussion The NEVPNConnection object used for controlling the VPN tunnel.
  */
-@property (readonly) NEVPNConnection *connection API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NEVPNConnection *connection API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property enabled
  * @discussion Toggles the enabled status of the VPN. Setting this property will disable VPN configurations of other apps. This property will be set to NO  when other VPN configurations are enabled.
  */
-@property (getter=isEnabled) BOOL enabled API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (getter=isEnabled) BOOL enabled API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocol.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocol.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocol.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocol.h	2018-07-12 11:48:47.000000000 +0200
@@ -21,56 +21,56 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEVPNProtocol : NSObject <NSCopying,NSSecureCoding>
 
 /*!
  * @property serverAddress
  * @discussion The VPN server. Depending on the protocol, may be an IP address, host name, or URL.
  */
-@property (copy, nullable) NSString *serverAddress API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *serverAddress API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property username
  * @discussion The username component of the VPN authentication credential.
  */
-@property (copy, nullable) NSString *username API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *username API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property passwordReference
  * @discussion The password component of the VPN authentication credential. The value is a persistent reference to a keychain item with the kSecClassGenericPassword class.
  */
-@property (copy, nullable) NSData *passwordReference API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSData *passwordReference API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property identityReference
  * @discussion The certificate and private key component of the VPN authentication credential. The value is a persistent reference to a keychain item with the kSecClassIdentity class.
  */
-@property (copy, nullable) NSData *identityReference API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSData *identityReference API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property identityData
  * @discussion The PKCS12 data for the VPN authentication identity. The value is a NSData in PKCS12 format.
  */
-@property (copy, nullable) NSData *identityData API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSData *identityData API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property identityDataPassword 
  * @discussion The password to be used to decrypt the PKCS12 identity data.
  */
-@property (copy, nullable) NSString *identityDataPassword API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *identityDataPassword API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property disconnectOnSleep
  * @discussion If YES, the VPN connection will be disconnected when the device goes to sleep. The default is NO.
  */
-@property BOOL disconnectOnSleep API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property BOOL disconnectOnSleep API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property proxySettings
  * @discussion An NEProxySettings object containing the proxy settings to use for connections routed through the tunnel.
  */
-@property (copy, nullable) NEProxySettings *proxySettings API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NEProxySettings *proxySettings API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h	2018-06-23 06:57:30.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h	2018-07-12 11:49:23.000000000 +0200
@@ -25,10 +25,10 @@
 	/*! @const NEVPNIKEv2EncryptionAlgorithmAES256 Advanced Encryption Standard 256 bit (AES256) */
 	NEVPNIKEv2EncryptionAlgorithmAES256 = 4,
 	/*! @const NEVPNIKEv2EncryptionAlgorithmAES128GCM Advanced Encryption Standard 128 bit (AES128GCM) */
-	NEVPNIKEv2EncryptionAlgorithmAES128GCM API_AVAILABLE(macos(10.11), ios(8.3)) API_PROHIBITED(watchos, tvos) = 5,
+	NEVPNIKEv2EncryptionAlgorithmAES128GCM API_AVAILABLE(macos(10.11), ios(8.3)) API_UNAVAILABLE(watchos, tvos) = 5,
 	/*! @const NEVPNIKEv2EncryptionAlgorithmAES256GCM Advanced Encryption Standard 256 bit (AES256GCM) */
-	NEVPNIKEv2EncryptionAlgorithmAES256GCM API_AVAILABLE(macos(10.11), ios(8.3)) API_PROHIBITED(watchos, tvos) = 6,
-} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+	NEVPNIKEv2EncryptionAlgorithmAES256GCM API_AVAILABLE(macos(10.11), ios(8.3)) API_UNAVAILABLE(watchos, tvos) = 6,
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @typedef NEVPNIKEv2IntegrityAlgorithm
@@ -45,7 +45,7 @@
 	NEVPNIKEv2IntegrityAlgorithmSHA384 = 4,
 	/*! @const NEVPNIKEv2IntegrityAlgorithmSHA512 SHA-2 512 bit */
 	NEVPNIKEv2IntegrityAlgorithmSHA512 = 5,
-} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @typedef NEVPNIKEv2DeadPeerDetectionRate
@@ -60,7 +60,7 @@
 	NEVPNIKEv2DeadPeerDetectionRateMedium = 2,
 	/*! @const NEVPNIKEv2DeadPeerDetectionRateHigh Run dead peer detection once every 1 minute. If the peer does not respond, retry 5 times at 1 second intervals before declaring the peer dead */
 	NEVPNIKEv2DeadPeerDetectionRateHigh = 3,
-} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @typedef NEVPNIKEv2DiffieHellmanGroup
@@ -91,7 +91,7 @@
 	NEVPNIKEv2DiffieHellmanGroup20 = 20,
 	/*! @const NEVPNIKEv2DiffieHellmanGroup21 Diffie Hellman group 21 (521-bit random ECP) */
 	NEVPNIKEv2DiffieHellmanGroup21 = 21,
-} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @typedef NEVPNIKEv2CertificateType
@@ -106,7 +106,7 @@
     NEVPNIKEv2CertificateTypeECDSA384 = 3,
     /*! @const NEVPNIKEv2CertificateTypeECDSA521 ECDSA with p-521 curve */
     NEVPNIKEv2CertificateTypeECDSA521 = 4,
-} API_AVAILABLE(macos(10.11), ios(8.3)) API_PROHIBITED(watchos, tvos);
+} API_AVAILABLE(macos(10.11), ios(8.3)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @typedef NEVPNIKEv2TLSVersion
@@ -121,7 +121,7 @@
 	NEVPNIKEv2TLSVersion1_1 = 2,
 	/*! @const NEVPNIKEv2TLSVersion1_0 TLS 1.2 */
 	NEVPNIKEv2TLSVersion1_2 = 3,
-} API_AVAILABLE(macos(10.13), ios(11.0)) API_PROHIBITED(watchos, tvos);
+} API_AVAILABLE(macos(10.13), ios(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @class NEVPNIKEv2SecurityAssociationParameters
@@ -129,32 +129,32 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEVPNIKEv2SecurityAssociationParameters : NSObject <NSSecureCoding,NSCopying>
 
 /*!
  * @property encryptionAlgorithm
  * @discussion The algorithm used by the Security Association to encrypt and decrypt data. Default is NEVPNIKEv2EncryptionAlgorithm3DES.
  */
-@property NEVPNIKEv2EncryptionAlgorithm encryptionAlgorithm API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property NEVPNIKEv2EncryptionAlgorithm encryptionAlgorithm API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property integrityAlgorithm
  * @discussion The algorithm used by the Security Association to verify the integrity of data. Default is NEVPNIKEv2IntegrityAlgorithmSHA96. The IKE psedo-random function algorithm will be inferred based on the integrity algorithm.
  */
-@property NEVPNIKEv2IntegrityAlgorithm integrityAlgorithm API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property NEVPNIKEv2IntegrityAlgorithm integrityAlgorithm API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property diffieHellmanGroup
  * @discussion The Diffie Hellman group used by the Security Association. Default is NEVPNIKEv2DiffieHellmanGroup2.
  */
-@property NEVPNIKEv2DiffieHellmanGroup diffieHellmanGroup API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property NEVPNIKEv2DiffieHellmanGroup diffieHellmanGroup API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property lifetimeMinutes
  * @discussion The life time of the Security Association, in minutes. Default is 60 for IKE Security Associations, and 30 for Child Security Associations. Before the lifetime is reached, IKEv2 will attempt to rekey the Security Association to maintain the connection.
  */
-@property int32_t lifetimeMinutes API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property int32_t lifetimeMinutes API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
@@ -165,92 +165,92 @@
  * Instances of this class use IKE version 2 for key negotiation.
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEVPNProtocolIKEv2 : NEVPNProtocolIPSec
 
 /*!
  * @property deadPeerDetectionRate
  * @discussion How frequently the IKEv2 client will run the dead peer detection algorithm.  Default is NEVPNIKEv2DeadPeerDetectionRateMedium.
  */
-@property NEVPNIKEv2DeadPeerDetectionRate deadPeerDetectionRate API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property NEVPNIKEv2DeadPeerDetectionRate deadPeerDetectionRate API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property serverCertificateIssuerCommonName
  * @discussion A string containing the Subject Common Name field of the Certificate Authority certificate that issued the IKEv2 server's certificate.
  */
-@property (copy, nullable) NSString *serverCertificateIssuerCommonName API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *serverCertificateIssuerCommonName API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property serverCertificateCommonName
  * @discussion A string containing the value to verify in the IKEv2 server certificate's Subject Common Name field.
  */
-@property (copy, nullable) NSString *serverCertificateCommonName API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *serverCertificateCommonName API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property certificateType
  * @discussion contains the type of certificate if an certificate is configured.  Default is RSA.
  */
-@property NEVPNIKEv2CertificateType certificateType API_AVAILABLE(macos(10.11), ios(8.3)) API_PROHIBITED(watchos, tvos);
+@property NEVPNIKEv2CertificateType certificateType API_AVAILABLE(macos(10.11), ios(8.3)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property useConfigurationAttributeInternalIPSubnet
  * @discussion Boolean indicating if client should use INTERNAL_IP4_SUBNET / INTERNAL_IP6_SUBNET attributes.  Default is False.
  */
-@property BOOL useConfigurationAttributeInternalIPSubnet API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property BOOL useConfigurationAttributeInternalIPSubnet API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property IKESecurityAssociationParameters
  * @discussion Parameters for the IKE SA
  */
-@property (readonly) NEVPNIKEv2SecurityAssociationParameters *IKESecurityAssociationParameters API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NEVPNIKEv2SecurityAssociationParameters *IKESecurityAssociationParameters API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property childSecurityAssociationParameters
  * @discussion Parameters for the child SA
  */
-@property (readonly) NEVPNIKEv2SecurityAssociationParameters *childSecurityAssociationParameters API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NEVPNIKEv2SecurityAssociationParameters *childSecurityAssociationParameters API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property disableMOBIKE
  * @discussion Disable MOBIKE negotiation. Default is NO.
  */
-@property BOOL disableMOBIKE API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property BOOL disableMOBIKE API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property disableRedirect
  * @discussion Disable Server Redirect. Default is NO.
  */
-@property BOOL disableRedirect API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property BOOL disableRedirect API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property enablePFS
  * @discussion Enable Perfect Forward Secrecy. Default is NO.
  */
-@property BOOL enablePFS API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property BOOL enablePFS API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property enableRevocationCheck
  * @discussion Enable certificate revocation check. Default is NO.
  */
-@property BOOL enableRevocationCheck API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property BOOL enableRevocationCheck API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property strictRevocationCheck
  * @discussion Require positive certificate revocation check response for peer certificate validation to pass. Default is NO.
  */
-@property BOOL strictRevocationCheck API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property BOOL strictRevocationCheck API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property minimumTLSVersion
  * @discussion Sets a minimum TLS version to allow for EAP-TLS authentication. Default is NEVPNIKEv2TLSVersionDefault.
  */
-@property NEVPNIKEv2TLSVersion minimumTLSVersion API_AVAILABLE(macos(10.13), ios(11.0)) API_PROHIBITED(watchos, tvos);
+@property NEVPNIKEv2TLSVersion minimumTLSVersion API_AVAILABLE(macos(10.13), ios(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property maximumTLSVersion
  * @discussion Sets a maximum TLS version to allow for EAP-TLS authentication. Default is NEVPNIKEv2TLSVersionDefault.
  */
-@property NEVPNIKEv2TLSVersion maximumTLSVersion API_AVAILABLE(macos(10.13), ios(11.0)) API_PROHIBITED(watchos, tvos);
+@property NEVPNIKEv2TLSVersion maximumTLSVersion API_AVAILABLE(macos(10.13), ios(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIPSec.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIPSec.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIPSec.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIPSec.h	2018-07-12 11:48:47.000000000 +0200
@@ -22,7 +22,7 @@
 	NEVPNIKEAuthenticationMethodCertificate = 1,
 	/*! @const NEVPNIKEAuthenticationMethodSharedSecret Use a shared secret as the authentication credential */
 	NEVPNIKEAuthenticationMethodSharedSecret = 2,
-} API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+} API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @interface NEVPNProtocolIPSec
@@ -30,14 +30,14 @@
  *
  * Instances of this class use IKE version 1 for key negotiation.
  */
-API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEVPNProtocolIPSec : NEVPNProtocol
 
 /*!
  * @property authenticationMethod
  * @discussion The method used to authenticate with the IPSec server. Note that if this property is set to NEVPNIKEAuthenticationMethodNone, extended authentication will still be negotiated if useExtendedAuthentication is set to YES.
  */
-@property NEVPNIKEAuthenticationMethod authenticationMethod API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property NEVPNIKEAuthenticationMethod authenticationMethod API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property useExtendedAuthentication
@@ -45,25 +45,25 @@
  *   For IKE version 1, when this flag is set X-Auth authentication will be negotiated as part of the IKE session, using the username and password properties as the credential.
  *   For IKE version 2, when this flag is set EAP authentication will be negotiated as part of the IKE session, using the username, password, and/or identity properties as the credential depending on which EAP method the server requires.
  */
-@property BOOL useExtendedAuthentication API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property BOOL useExtendedAuthentication API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property sharedSecretReference
  * @discussion A persistent reference to a keychain item of class kSecClassGenericPassword containing the IKE shared secret.
  */
-@property (copy, nullable) NSData *sharedSecretReference API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSData *sharedSecretReference API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property localIdentifier
  * @discussion A string identifying the local IPSec endpoint for authentication purposes.
  */
-@property (copy, nullable) NSString *localIdentifier API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *localIdentifier API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property remoteIdentifier
  * @discussion A string identifying the remote IPSec endpoint for authentication purposes.
  */
-@property (copy, nullable) NSString *remoteIdentifier API_AVAILABLE(macos(10.11), ios(8.0)) API_PROHIBITED(watchos, tvos);
+@property (copy, nullable) NSString *remoteIdentifier API_AVAILABLE(macos(10.11), ios(8.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWBonjourServiceEndpoint.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWBonjourServiceEndpoint.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWBonjourServiceEndpoint.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWBonjourServiceEndpoint.h	2018-07-12 11:48:48.000000000 +0200
@@ -24,7 +24,7 @@
  *		Bonjour service MyMusicStudio._music._tcp.local. has the name "MyMusicStudio",
  *		the type "_music._tcp", and the domain "local".
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NWBonjourServiceEndpoint : NWEndpoint
 
 /*!
@@ -36,25 +36,25 @@
  */
 + (instancetype)endpointWithName:(NSString *)name
 							type:(NSString *)type
-						  domain:(NSString *)domain API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+						  domain:(NSString *)domain API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property name
  * @discussion The endpoint's Bonjour service name.
  */
-@property (readonly) NSString *name API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSString *name API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property type
  * @discussion The endpoint's Bonjour service type.
  */
-@property (readonly) NSString *type API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSString *type API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property domain
  * @discussion The endpoint's Bonjour service domain.
  */
-@property (readonly) NSString *domain API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSString *domain API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWEndpoint.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWEndpoint.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWEndpoint.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWEndpoint.h	2018-07-12 11:48:48.000000000 +0200
@@ -21,7 +21,7 @@
  * @interface NWEndpoint
  * @discussion NWEndpoint is a generic class to represent network endpoints, such as a port on a remote server.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NWEndpoint : NSObject <NSSecureCoding, NSCopying>
 
 @end
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWHostEndpoint.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWHostEndpoint.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWHostEndpoint.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWHostEndpoint.h	2018-07-12 11:48:48.000000000 +0200
@@ -22,7 +22,7 @@
  * @discussion NWHostEndpoint is a subclass of NWEndpoint. It represents an endpoint backed by a
  *		hostname and port. Note that a hostname string may be an IP or IPv6 address.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NWHostEndpoint : NWEndpoint
 
 /*!
@@ -32,19 +32,19 @@
  * @return An initialized NWHostEndpoint object.
  */
 + (instancetype)endpointWithHostname:(NSString *)hostname
-								port:(NSString *)port API_AVAILABLE(macos(10.11), ios(9_0)) API_PROHIBITED(watchos, tvos);
+								port:(NSString *)port API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property hostname
  * @discussion The endpoint's hostname.
  */
-@property (readonly) NSString *hostname API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSString *hostname API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property port
  * @discussion The endpoint's port.
  */
-@property (readonly) NSString *port API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSString *port API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWPath.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWPath.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWPath.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWPath.h	2018-07-12 11:48:48.000000000 +0200
@@ -31,7 +31,7 @@
 	/*! @const NWPathStatusSatisfiable The path may become satisfied upon
 	 *		a connection attempt. */
 	NWPathStatusSatisfiable = 3,
-} API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+} API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @interface NWPath
@@ -39,27 +39,27 @@
  *		properties of the path that a networking connection will take on the device. For example,
  *		if the path status is NWPathStatusSatisfied, then a connection could use that path.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NWPath : NSObject
 
 /*!
  * @property status
  * @discussion The evaluated NWPathStatus of the NWPath.
  */
-@property (readonly) NWPathStatus status API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NWPathStatus status API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property expensive
  * @discussion Returns YES is the path is considered expensive, as when using a cellular data plan.
  */
-@property (readonly, getter=isExpensive) BOOL expensive API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly, getter=isExpensive) BOOL expensive API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method isEqualToPath:
  * @param path An NWPath object to compare.
  * @return YES if the two path objects have the same content, NO otherwise.
  */
-- (BOOL)isEqualToPath:(NWPath *)path API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (BOOL)isEqualToPath:(NWPath *)path API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWTCPConnection.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWTCPConnection.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWTCPConnection.h	2018-06-29 16:31:28.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWTCPConnection.h	2018-07-08 23:07:25.000000000 +0200
@@ -51,13 +51,13 @@
 	 *		the cancellation method.
 	 */
 	NWTCPConnectionStateCancelled		= 5,
-} API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+} API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @interface NWTCPConnection
  * @discussion Establish TCP connections to an endpoint, and send and receive data on the TCP connection.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NWTCPConnection : NSObject
 
 /*!
@@ -81,19 +81,19 @@
  * @param connection The original connection from which the caller will upgrade
  * @return An initialized NWTCPConnection
  */
-- (instancetype)initWithUpgradeForConnection:(NWTCPConnection *)connection API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (instancetype)initWithUpgradeForConnection:(NWTCPConnection *)connection API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property state
  * @discussion The status of the connection. Use KVO to watch this property to get updates.
  */
-@property (readonly) NWTCPConnectionState state API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NWTCPConnectionState state API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property viable
  * @discussion YES if the connection can read and write data, NO otherwise. Use KVO to watch this property.
  */
-@property (readonly, getter=isViable) BOOL viable API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly, getter=isViable) BOOL viable API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property hasBetterPath
@@ -102,13 +102,13 @@
  *		be done using the convenience upgrade initializer method.
  *		Use KVO to watch this property to get updates.
  */
-@property (readonly) BOOL hasBetterPath API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) BOOL hasBetterPath API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property endpoint
  * @discussion The destination endpoint with which this connection was created.
  */
-@property (readonly) NWEndpoint *endpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NWEndpoint *endpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property connectedPath
@@ -119,19 +119,19 @@
  * 		for this connection only. As a result, some underlying properties might change in time and
  * 		might not reflect the path for other connections that might be established at different times.
  */
-@property (readonly, nullable) NWPath *connectedPath API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly, nullable) NWPath *connectedPath API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property localAddress
  * @discussion The IP address endpoint from which the connection was connected.
  */
-@property (readonly, nullable) NWEndpoint *localAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly, nullable) NWEndpoint *localAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property remoteAddress
  * @discussion The IP address endpoint to which the connection was connected.
  */
-@property (readonly, nullable) NWEndpoint *remoteAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly, nullable) NWEndpoint *remoteAddress API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property txtRecord
@@ -139,21 +139,21 @@
  * 		with the Bonjour service is available via this property. Beware that the value comes from
  * 		the network. Care must be taken when parsing this potentially malicious value.
  */
-@property (readonly, nullable) NSData *txtRecord API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly, nullable) NSData *txtRecord API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property error
  * @discussion The connection-wide error property indicates any fatal error that occurred while
  * 		processing the connection or performing data reading or writing.
  */
-@property (readonly, nullable) NSError *error API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly, nullable) NSError *error API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method cancel:
  * @discussion Cancel the connection. This will clean up the resources associated with this object
  * 		and transition this object to NWTCPConnectionStateCancelled state.
  */
-- (void)cancel API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)cancel API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method readLength:completionHandler:
@@ -162,7 +162,7 @@
  * @param length The exact number of bytes the application wants to read
  * @param completion The completion handler to be invoked when there is data to read or an error occurred
  */
-- (void)readLength:(NSUInteger)length completionHandler:(void (^)(NSData * __nullable data, NSError * __nullable error))completion API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)readLength:(NSUInteger)length completionHandler:(void (^)(NSData * __nullable data, NSError * __nullable error))completion API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method readMinimumLength:maximumLength:completionHandler:
@@ -189,7 +189,7 @@
  * @param maximum The maximum number of bytes the caller wants to read
  * @param completion The completion handler to be invoked when there is data to read or an error occurred
  */
-- (void)readMinimumLength:(NSUInteger)minimum maximumLength:(NSUInteger)maximum completionHandler:(void (^)(NSData * __nullable data, NSError * __nullable error))completion API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)readMinimumLength:(NSUInteger)minimum maximumLength:(NSUInteger)maximum completionHandler:(void (^)(NSData * __nullable data, NSError * __nullable error))completion API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method write:completionHandler:
@@ -199,7 +199,7 @@
  * @param completion The completion handler to be invoked when the data content has been written or an error has occurred.
  * 		If the error is nil, the write succeeded and the caller can write more data.
  */
-- (void)write:(NSData *)data completionHandler:(void (^)(NSError * __nullable error))completion API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)write:(NSData *)data completionHandler:(void (^)(NSError * __nullable error))completion API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method writeClose:
@@ -208,7 +208,7 @@
  * 		When the connection's read side and write side are closed, the connection is considered
  * 		disconnected and will transition to the appropriate state.
  */
-- (void)writeClose API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)writeClose API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWTLSParameters.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWTLSParameters.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWTLSParameters.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWTLSParameters.h	2018-07-12 11:48:48.000000000 +0200
@@ -22,21 +22,21 @@
  * @discussion The session ID for the associated connection, used for TLS session resumption.
  *		This property is optional when using TLS.
  */
-@property (nullable, copy) NSData *TLSSessionID API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (nullable, copy) NSData *TLSSessionID API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property SSLCipherSuites
  * @discussion The set of allowed cipher suites, as defined in <Security/CipherSuite.h>.
  *		If set to nil, the default cipher suites will be used.
  */
-@property (nullable, copy) NSSet<NSNumber *> *SSLCipherSuites API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (nullable, copy) NSSet<NSNumber *> *SSLCipherSuites API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property minimumSSLProtocolVersion
  * @discussion The minimum allowed SSLProtocol value. as defined in <Security/SecureTransport.h>.
  *		If set, the SSL handshake will not accept any protocol version older than the minimum.
  */
-@property (assign) NSUInteger minimumSSLProtocolVersion API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (assign) NSUInteger minimumSSLProtocolVersion API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property maximumSSLProtocolVersion
@@ -45,7 +45,7 @@
  *		This property should be used with caution, since it may limit the use of preferred
  *		SSL protocols.
  */
-@property (assign) NSUInteger maximumSSLProtocolVersion API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (assign) NSUInteger maximumSSLProtocolVersion API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWUDPSession.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWUDPSession.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWUDPSession.h	2018-06-29 16:30:51.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NWUDPSession.h	2018-07-12 11:48:48.000000000 +0200
@@ -40,13 +40,13 @@
 	NWUDPSessionStateFailed = 4,
 	/*! @constant NWUDPSessionStateCancelled The session has been cancelled by the client */
 	NWUDPSessionStateCancelled = 5,
-} API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+} API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @interface NWUDPSession
  * @discussion Open UDP datagram sessions to an endpoint, and send and receive datagrams.
  */
-API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos)
+API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NWUDPSession : NSObject
 
 /*!
@@ -65,7 +65,7 @@
  * @param session The original session from which the application will upgrade
  * @return An initialized NWUDPSession object.
  */
-- (instancetype)initWithUpgradeForSession:(NWUDPSession *)session API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (instancetype)initWithUpgradeForSession:(NWUDPSession *)session API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property state
@@ -74,39 +74,39 @@
  *		NWUDPSessionStateFailed if the endpoint could not be resolved, or all endpoints have been
  *		rejected. Use KVO to watch for changes.
  */
-@property (readonly) NWUDPSessionState state API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NWUDPSessionState state API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property endpoint
  * @discussion The provided endpoint.
  */
-@property (readonly) NWEndpoint *endpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NWEndpoint *endpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property resolvedEndpoint
  * @discussion The currently targeted remote endpoint. Use KVO to watch for changes.
  */
-@property (readonly, nullable) NWEndpoint *resolvedEndpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly, nullable) NWEndpoint *resolvedEndpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property viable
  * @discussion YES if the connection can read and write data, NO otherwise.
  *		Use KVO to watch this property.
  */
-@property (readonly, getter=isViable) BOOL viable API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly, getter=isViable) BOOL viable API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property hasBetterPath
  * @discussion YES if there is another path available that is preferred over the currentPath.
  *		To take advantage of this path, create a new UDPSession. Use KVO to watch for changes.
  */
-@property (readonly) BOOL hasBetterPath API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) BOOL hasBetterPath API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property currentPath
  * @discussion The current evaluated path for the resolvedEndpoint. Use KVO to watch for changes.
  */
-@property (readonly, nullable) NWPath *currentPath API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly, nullable) NWPath *currentPath API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method tryNextResolvedEndpoint
@@ -115,7 +115,7 @@
  *		with the current resolvedEndpoint, and the caller has determined that it is unusable. If
  *		there are no other resolved endpoints, the session will move to the failed state.
  */
-- (void)tryNextResolvedEndpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)tryNextResolvedEndpoint API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property maximumDatagramLength
@@ -124,7 +124,7 @@
  *		value is not guaranteed to be the maximum datagram length for end-to-end communication
  *		across the network. Use KVO to watch for changes.
  */
-@property (readonly) NSUInteger maximumDatagramLength API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+@property (readonly) NSUInteger maximumDatagramLength API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method setReadHandler:maxDatagrams
@@ -134,7 +134,7 @@
  * @param maxDatagrams The maximum number of datagrams to send to the handler.
  */
 - (void)setReadHandler:(void (^)(NSArray<NSData *> * __nullable datagrams, NSError * __nullable error))handler
-		  maxDatagrams:(NSUInteger)maxDatagrams API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+		  maxDatagrams:(NSUInteger)maxDatagrams API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method writeMultipleDatagrams:completionHandler
@@ -144,7 +144,7 @@
  * @param completionHandler A handler called when the write request has either succeeded or failed.
  */
 - (void)writeMultipleDatagrams:(NSArray<NSData *> *)datagramArray
-			 completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+			 completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method writeDatagram:completionHandler
@@ -154,14 +154,14 @@
  * @param completionHandler A handler called when the write request has either succeeded or failed.
  */
 - (void)writeDatagram:(NSData *)datagram
-	completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+	completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method cancel
  * @discussion Move into the NWUDPSessionStateCancelled state. The connection will be terminated,
  *		and all handlers will be cancelled.
  */
-- (void)cancel API_AVAILABLE(macos(10.11), ios(9.0)) API_PROHIBITED(watchos, tvos);
+- (void)cancel API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 

```