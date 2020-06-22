#CFOpenDirectory.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenDirectory.framework/Frameworks/CFOpenDirectory.framework/Headers/CFODNode.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenDirectory.framework/Frameworks/CFOpenDirectory.framework/Headers/CFODNode.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenDirectory.framework/Frameworks/CFOpenDirectory.framework/Headers/CFODNode.h	2020-02-29 01:44:55.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenDirectory.framework/Frameworks/CFOpenDirectory.framework/Headers/CFODNode.h	2020-06-06 05:35:19.000000000 -0400
@@ -213,8 +213,6 @@
                 CFDataRef or CFStringRef.  If additional kODAttributeTypeRecordName are to be set, they can be passed in the 
                 inAttributes list.  This parameter is optional and can be NULL.  If any of the attributes passed
                 fail to be set, the record will be deleted and outError will be set with the appropriate error.
-                If a password is not supplied with a user account, then a random password will be set automatically.  If
-                an empty password is expected, then the kODAttributeTypePassword should be set to an empty CFArray.
     @param      error an optional CFErrorRef reference for error details
     @result     returns a valid ODRecordRef.  If the add fails, outError can be checked for details.
 */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenDirectory.framework/Frameworks/CFOpenDirectory.framework/Headers/CFOpenDirectoryConstants.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenDirectory.framework/Frameworks/CFOpenDirectory.framework/Headers/CFOpenDirectoryConstants.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenDirectory.framework/Frameworks/CFOpenDirectory.framework/Headers/CFOpenDirectoryConstants.h	2020-02-29 01:51:59.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenDirectory.framework/Frameworks/CFOpenDirectory.framework/Headers/CFOpenDirectoryConstants.h	2020-06-06 05:35:19.000000000 -0400
@@ -247,6 +247,16 @@
 typedef CFStringRef ODErrorUserInfoKeyType;
 #endif
 
+/*!
+   @typedef    ODOptionKeyType
+   @abstract   Type for any  keys passed in an options dictionary
+*/
+#ifdef __OBJC__
+typedef NSString *ODOptionKeyType;
+#else
+typedef CFStringRef ODOptionKeyType;
+#endif
+
 // Compatibility
 typedef ODRecordType _ODRecordType;
 typedef ODAttributeType _ODAttributeType;

```