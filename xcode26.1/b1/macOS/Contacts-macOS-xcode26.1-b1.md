#Contacts.framework

``` diff
diff -ruN /Applications/Xcode_26.0.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddress.h /Applications/Xcode_26.1.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddress.h
--- /Applications/Xcode_26.0.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddress.h	2025-08-26 00:32:22
+++ /Applications/Xcode_26.1.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddress.h	2025-09-17 02:57:11
@@ -17,6 +17,7 @@
  * @discussion CNPostalAddress is thread safe.
  */
 NS_CLASS_AVAILABLE(10_11, 9_0)
+NS_SWIFT_SENDABLE
 @interface CNPostalAddress : NSObject <NSCopying, NSMutableCopying, NSSecureCoding>
 
 /*! multi-street address is delimited with carriage returns “\n” */

```