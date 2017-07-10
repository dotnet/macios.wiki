#CoreMediaIO.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h	2017-06-14 00:13:19.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h	2017-06-30 00:54:12.000000000 -0400
@@ -350,7 +350,7 @@
 				the frame CGRect as dictionary of the mouse cursor when the screen was captured.
  */
 extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorFrameRect;
-	
+
 /*!
 	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorReference
 	@discussion	Used to look up a NSCursor reference from the CFDictionary specified by
@@ -358,7 +358,17 @@
 				the NSCursor when the screen was captured.
 */
 extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorReference;
-	
+
+/*!
+	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorSeed
+	@discussion	Used to look up the cursor seed value from the CFDictionary specified by
+				kCMIOSampleBufferAttachmentKey_MouseAndKeyModifiers.  It specifies
+				the CFNumber of the seed value for the cursor referenced by
+				kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorReference;
+				changes in this number reflect that the cursor has changed.
+*/
+extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorSeed;
+
 /*!
 	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorScale
 	@discussion	Used to look up a CFNumber from the CFDictionary specified by
@@ -366,7 +376,7 @@
 				the cursor scaling when the screen was captured.
 */
 extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorScale;
-	
+
 /*!
 	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_KeyboardModifiers
 	@discussion	Used to look up a CFNumber from the CFDictionary specified by

```