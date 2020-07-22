#CryptoTokenKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKToken.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKToken.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKToken.h	2020-07-01 15:08:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKToken.h	2020-07-17 21:42:41.000000000 -0400
@@ -42,14 +42,14 @@
 /// InstanceID is Typically implemented by some kind of serial number of the target hardware, for example SmartCard serial number.
 typedef NSString *TKTokenInstanceID
 NS_SWIFT_NAME(TKToken.InstanceID) NS_SWIFT_BRIDGED_TYPEDEF
-API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
+API_AVAILABLE(macos(10.15), ios(14.0), tvos(14.0), watchos(7.0));
 
 /// TKTokenDriverClassID ClassID of the token driver.
 ///
 /// Identical with @p com.apple.ctk.class-id token extension attribute. Typically in the RDN form (com.company.id).
 typedef NSString *TKTokenDriverClassID
 NS_SWIFT_NAME(TKTokenDriver.ClassID) NS_SWIFT_BRIDGED_TYPEDEF
-API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
+API_AVAILABLE(macos(10.15), ios(14.0), tvos(14.0), watchos(7.0));
 
 /*!
  @enum TKTokenOperation enumerates operations which can be performed with objects (keys and certificates) on the token.
@@ -224,7 +224,7 @@
  Token configuration associated with this token instance.
  */
 @property (readonly) TKTokenConfiguration *configuration
-API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
+API_AVAILABLE(macos(10.15), ios(14.0), tvos(14.0), watchos(7.0));
 
 /*!
  @discussion Keychain contents (certificate and key items) representing this token.
@@ -283,7 +283,7 @@
  @discussion Creates new token for specified configuration. SmartCard token drivers should not implement this method.
  */
 - (nullable TKToken *)tokenDriver:(TKTokenDriver *)driver tokenForConfiguration:(TKTokenConfiguration *)configuration error:(NSError **)error
-API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
+API_AVAILABLE(macos(10.15), ios(14.0), tvos(14.0), watchos(7.0));
 
 /*!
  @discussion Terminates previously created token, should release all resources associated with it.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTokenConfiguration.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTokenConfiguration.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTokenConfiguration.h	2020-07-01 15:08:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CryptoTokenKit.framework/Headers/TKTokenConfiguration.h	2020-07-16 19:34:45.000000000 -0400
@@ -14,7 +14,7 @@
 @class TKTokenConfiguration;
 
 /// Holds configuration of one class of tokens
-API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0))
+API_AVAILABLE(macos(10.15), ios(14.0), tvos(14.0), watchos(7.0))
 NS_SWIFT_NAME(TKTokenDriver.Configuration)
 @interface TKTokenDriverConfiguration : NSObject
 
@@ -43,7 +43,7 @@
 @end
 
 /// Holds configuration of one token identified by unique token's instanceID
-API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0))
+API_AVAILABLE(macos(10.15), ios(14.0), tvos(14.0), watchos(7.0))
 NS_SWIFT_NAME(TKToken.Configuration)
 @interface TKTokenConfiguration : NSObject
 

```