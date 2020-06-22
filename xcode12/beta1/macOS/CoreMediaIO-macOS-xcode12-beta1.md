#CoreMediaIO.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h	2020-03-05 01:26:13.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h	2020-06-13 20:53:09.000000000 -0400
@@ -241,7 +241,7 @@
 	@const		kCMIOSampleBufferAttachmentKey_HostTime
 	@discussion	A CFNumber of kCFNumberSInt64Type. Attached to buffers that are
 				associated with a realtime source or destination that is related
-				to the CPU's hosttime in some way.
+				to the CPU's hosttime in nanoseconds.
 */
 extern CFStringRef kCMIOSampleBufferAttachmentKey_HostTime API_AVAILABLE(macos(10.7));
 

```