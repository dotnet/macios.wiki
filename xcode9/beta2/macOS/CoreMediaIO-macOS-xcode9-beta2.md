#CoreMediaIO.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h	2017-05-20 22:10:55.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h	2017-06-14 00:13:19.000000000 -0400
@@ -302,6 +302,7 @@
 					kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorIsVisible
 					kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorFrameRect
 					kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorReference
+					kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorScale
 					kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_KeyboardModifiers
 */
 extern CFStringRef kCMIOSampleBufferAttachmentKey_MouseAndKeyboardModifiers;
@@ -357,7 +358,15 @@
 				the NSCursor when the screen was captured.
 */
 extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorReference;
-
+	
+/*!
+	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorScale
+	@discussion	Used to look up a CFNumber from the CFDictionary specified by
+				kCMIOSampleBufferAttachmentKey_MouseAndKeyModifiers.  It specifies
+				the cursor scaling when the screen was captured.
+*/
+extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorScale;
+	
 /*!
 	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_KeyboardModifiers
 	@discussion	Used to look up a CFNumber from the CFDictionary specified by

```