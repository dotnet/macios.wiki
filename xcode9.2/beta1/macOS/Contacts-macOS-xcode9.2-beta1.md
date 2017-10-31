#Contacts.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactFormatter.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactFormatter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactFormatter.h	2017-08-04 23:57:26.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactFormatter.h	2017-10-26 01:44:00.000000000 -0400
@@ -39,7 +39,7 @@
  * @discussion This formatter handles international ordering and delimiting of the contact name components. This includes applying the user defaults when appropriate.
  */
 NS_CLASS_AVAILABLE(10_11, 9_0)
-@interface CNContactFormatter : NSFormatter
+@interface CNContactFormatter : NSFormatter <NSSecureCoding>
 
 /*!
  * @abstract The contact key descriptor required for the formatter.

```