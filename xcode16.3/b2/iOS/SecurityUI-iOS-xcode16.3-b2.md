#SecurityUI.framework

``` diff
diff -ruN /Applications/Xcode_16.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SecurityUI.framework/Headers/SFCertificatePresentation.h /Applications/Xcode_16.3.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SecurityUI.framework/Headers/SFCertificatePresentation.h
--- /Applications/Xcode_16.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SecurityUI.framework/Headers/SFCertificatePresentation.h	2025-02-08 11:49:11
+++ /Applications/Xcode_16.3.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SecurityUI.framework/Headers/SFCertificatePresentation.h	2025-02-22 16:12:09
@@ -22,7 +22,7 @@
 /// Initialize the certificate presentation with a certificate trust reference.
 - (instancetype)initWithTrust:(SecTrustRef)trust NS_DESIGNATED_INITIALIZER;
 
-/// Clients should use use designated initializers.
+/// Clients should use designated initializers.
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
 

```