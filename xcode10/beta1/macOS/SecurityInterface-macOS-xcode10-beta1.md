#SecurityInterface.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/SecurityInterface.framework/Headers/SFCertificateView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/SecurityInterface.framework/Headers/SFCertificateView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/SecurityInterface.framework/Headers/SFCertificateView.h	2018-03-14 17:06:23.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/SecurityInterface.framework/Headers/SFCertificateView.h	2018-05-22 22:44:00.000000000 -0700
@@ -16,7 +16,7 @@
     @abstract SFCertificateView is a NSView that displays the contents of a certificate.
 */
 
-@interface SFCertificateView : NSView
+@interface SFCertificateView : NSVisualEffectView
 {
 @private
     id	_reserved_SFCertificateView;

```