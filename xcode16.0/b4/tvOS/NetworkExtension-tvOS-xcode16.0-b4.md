#NetworkExtension.framework

``` diff
diff -ruN /Applications/Xcode_16.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h /Applications/Xcode_16.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h
--- /Applications/Xcode_16.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h	2024-07-02 00:54:07
+++ /Applications/Xcode_16.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h	2024-07-12 00:47:49
@@ -183,7 +183,7 @@
 /*!
  * @method initWithIdentifier:keychainReference:
  * @discussion Initialize a newly-allocated NEVPNIKEv2PPKConfiguration object.
- * @param identifier The identifer for the PPK.
+ * @param identifier The identifier for the PPK.
  * @param keychainReference A persistent reference to a keychain item of class kSecClassGenericPassword containing the PPK.
  */
 - (instancetype)initWithIdentifier:(NSString *)identifier keychainReference:(NSData *)keychainReference;

```