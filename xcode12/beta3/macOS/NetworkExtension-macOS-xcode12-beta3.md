#NetworkExtension.framework
https://github.com/xamarin/xamarin-macios/pull/9585

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppPushManager.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppPushManager.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppPushManager.h	2020-06-09 03:22:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppPushManager.h	2020-07-17 15:49:15.000000000 -0400
@@ -111,16 +111,6 @@
 - (void)saveToPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
- * @method sendMessageToProvider:message:completionHandler
- * @discussion This method allows the containing app to send a message to its provider when the user needs to perform an outgoing communication. Calling this method leads to
- * calling handleMessage method of the provider.
- * @param message A dictionary containing key-value pairs, where the data type of values must be one of the data types supported by property list.
- * @param completionHandler A block that will be called after provider calls completion handler passed to handleMessageFromAppWithOptions. A nil NSError object passed to the completion
- * handler indicates a successful operation, non-nil otherwise.
-*/
-- (void)sendMessageToProvider:(NSDictionary * _Nonnull)message completionHandler:(void (^)(NSError * __nullable error))completionHandler NS_SWIFT_NAME(sendMessageToProvider(message:completionHandler:)) API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos);
-
-/*!
  * @property localizedDescription
  * @discussion A string containing a description of the app push manager.
  */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppPushProvider.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppPushProvider.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppPushProvider.h	2020-06-09 03:22:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEAppPushProvider.h	2020-07-17 06:23:35.000000000 -0400
@@ -48,15 +48,6 @@
 - (void)stopWithReason:(NEProviderStopReason)reason completionHandler:(void (^)(void))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
- * @method handleMessage:message:completionHandler:
- * @discussion This function is called by the framework when containing application wants to perform an outgoing communication.
- * @param message NSDictionary object that was passed by containing application to the framework.
- * @param completionHandler A block that must be called when the provider has completed processing this message. It takes a parameters of type NSError.
- * A non-nil error indicates a failure in processing the message.
-*/
-- (void)handleMessage:(NSDictionary * _Nonnull)message completionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, watchos, tvos);
-
-/*!
  * @method reportIncomingCallWithUserInfo:userinfo:
  * @discussion This function is called by the provider when it determines incoming call on the conection.
  * @param userInfo A dictionary of custom information associated with the incoming call. This dictionary is passed to containg app as-is.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSSettings.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSSettings.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSSettings.h	2020-06-09 03:22:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSSettings.h	2020-07-17 06:23:35.000000000 -0400
@@ -27,7 +27,7 @@
 	NEDNSProtocolTLS = 2,
 	/*! @const NEDNSProtocolHTTPS Use DNS-over-HTTPS */
 	NEDNSProtocolHTTPS = 3,
-} API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+} API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @interface NEDNSSettings
@@ -40,7 +40,7 @@
  * @property dnsProtocol
  * @discussion The DNS protocol used by the settings.
  */
-@property (readonly) NEDNSProtocol dnsProtocol API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+@property (readonly) NEDNSProtocol dnsProtocol API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method initWithServers:
@@ -80,25 +80,25 @@
 @property BOOL matchDomainsNoSearch API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(watchos, tvos);
 @end
 
-API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos)
+API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEDNSOverTLSSettings : NEDNSSettings
 
 /*!
  * @property serverName
  * @discussion The name of the server to use for TLS certificate validation.
  */
-@property (copy, nullable) NSString *serverName API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+@property (copy, nullable) NSString *serverName API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
-API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos)
+API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEDNSOverHTTPSSettings : NEDNSSettings
 
 /*!
  * @property serverURL
  * @discussion The URL to which to make DNS-over-HTTPS requests. The format should be an HTTPS URL with the path indicating the location of the DNS-over-HTTPS server, such as: "https://dnsserver.example.net/dns-query".
  */
-@property (copy, nullable) NSURL *serverURL API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+@property (copy, nullable) NSURL *serverURL API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSSettingsManager.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSSettingsManager.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSSettingsManager.h	2020-06-09 03:22:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEDNSSettingsManager.h	2020-07-17 21:40:14.000000000 -0400
@@ -40,13 +40,13 @@
 	NEDNSSettingsManagerErrorConfigurationStale = 3,
 	/*! @const NEDNSSettingsManagerErrorConfigurationCannotBeRemoved The DNS settings manager cannot be removed. */
 	NEDNSSettingsManagerErrorConfigurationCannotBeRemoved = 4,
-} API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+} API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*! @const NEDNSSettingsManagerErrorDomain The DNS settings error domain */
-NEDNSSETTINGS_EXPORT NSString * const NEDNSSettingsErrorDomain API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+NEDNSSETTINGS_EXPORT NSString * const NEDNSSettingsErrorDomain API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*! @const NEDNSSettingsConfigurationDidChangeNotification Name of the NSNotification that is posted when the DNS settings configuration changes. */
-NEDNSSETTINGS_EXPORT NSString * const NEDNSSettingsConfigurationDidChangeNotification API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+NEDNSSETTINGS_EXPORT NSString * const NEDNSSettingsConfigurationDidChangeNotification API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @interface NEDNSSettingsManager
@@ -56,59 +56,59 @@
  *
  * Instances of this class are thread safe.
  */
-API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos)
+API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos)
 @interface NEDNSSettingsManager : NSObject
 
 /*!
  * @method sharedManager
  * @return The singleton NEDNSSettingsManager object for the calling process.
  */
-+ (NEDNSSettingsManager *)sharedManager API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
++ (NEDNSSettingsManager *)sharedManager API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method loadFromPreferencesWithCompletionHandler:
  * @discussion This function loads the current DNS settings configuration from the caller's DNS settings preferences.
  * @param completionHandler A block that will be called when the load operation is completed. The NSError passed to this block will be nil if the load operation succeeded, non-nil otherwise.
  */
-- (void)loadFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+- (void)loadFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method removeFromPreferencesWithCompletionHandler:
  * @discussion This function removes the DNS settings configuration from the caller's DNS settings preferences. If the DNS settings are enabled, the DNS settings becomes disabled.
  * @param completionHandler A block that will be called when the remove operation is completed. The NSError passed to this block will be nil if the remove operation succeeded, non-nil otherwise.
  */
-- (void)removeFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+- (void)removeFromPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @method saveToPreferencesWithCompletionHandler:
  * @discussion This function saves the DNS settingsconfiguration in the caller's DNS settings preferences. If the DNS settings are enabled, they will become active.
  * @param completionHandler A block that will be called when the save operation is completed. The NSError passed to this block will be nil if the save operation succeeded, non-nil otherwise.
  */
-- (void)saveToPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+- (void)saveToPreferencesWithCompletionHandler:(void (^)(NSError * __nullable error))completionHandler API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property localizedDescription
  * @discussion A string containing a description of the DNS settings.
  */
-@property (copy, nullable) NSString *localizedDescription API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+@property (copy, nullable) NSString *localizedDescription API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property dnsSettings
  * @discussion An NEDNSSettings object containing the DNS resolver configuration to apply to the system.
  */
-@property (strong, nullable) NEDNSSettings *dnsSettings API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+@property (strong, nullable) NEDNSSettings *dnsSettings API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property onDemandRules
  * @discussion An array of NEOnDemandRule objects. If nil, the associated DNS settings will always apply. If non-nil, the array describes the networks on which the DNS configuration should take effect or not.
  */
-@property (copy, nullable) NSArray<NEOnDemandRule *> *onDemandRules API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+@property (copy, nullable) NSArray<NEOnDemandRule *> *onDemandRules API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @property enabled
  * @discussion Checks the enabled status of the DNS settings. DNS settings must be enabled by the user in Settings or System Preferences.
  */
-@property (readonly, getter=isEnabled) BOOL enabled API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+@property (readonly, getter=isEnabled) BOOL enabled API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderManager.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderManager.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderManager.h	2020-06-09 03:22:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NETunnelProviderManager.h	2020-07-17 06:23:36.000000000 -0400
@@ -94,13 +94,13 @@
  * @property An array of domain strings. Only applies to per-app VPN configurations. When the per-app VPN is enabled, connections to servers within one of these domains are excluded from the
  *   per-app VPN.
  */
-@property (copy) NSArray<NSString *> *excludedDomains API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios, watchos, tvos);
+@property (copy) NSArray<NSString *> *excludedDomains API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
  * @property associatedDomains
  * @property An array of domain strings. Only applies to per-app VPN configurations. HTTP requests to download the Apple App Site Association files for domains in this list are routed through the per-app VPN.
  */
-@property (copy) NSArray<NSString *> *associatedDomains API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios, watchos, tvos);
+@property (copy) NSArray<NSString *> *associatedDomains API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios, watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h	2020-07-01 15:12:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h	2020-07-17 15:49:16.000000000 -0400
@@ -271,7 +271,7 @@
  * @property mtu
  * @discussion Maximum Transmission Unit (MTU) size in bytes to assign to the tunnel interface.
  */
-@property NSUInteger mtu API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+@property NSUInteger mtu API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 

```