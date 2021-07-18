#UniformTypeIdentifiers.framework

``` diff
diff -ruN /Applications/Xcode_13.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTType.h /Applications/Xcode_13.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTType.h
--- /Applications/Xcode_13.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTType.h	2021-06-22 17:36:46.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTType.h	2021-07-13 00:37:48.000000000 -0400
@@ -199,16 +199,14 @@
 	or claimed by an application. They are used when a file is encountered whose
 	metadata has no corresponding type known to the system.
 
-	A type cannot be both declared \em and dynamic. You cannot construct an
-	instance of \c UTType that is neither declared nor dynamic.
+	A type cannot be both declared \em and dynamic.
 */
 @property (readonly, getter=isDynamic) BOOL dynamic;
 
 /**
 	\brief Whether or not the receiver is a type known to the system.
 
-	A type cannot be both declared \em and dynamic. You cannot construct an
-	instance of \c UTType that is neither declared nor dynamic.
+	A type cannot be both declared \em and dynamic.
 */
 @property (readonly, getter=isDeclared) BOOL declared;
 

```