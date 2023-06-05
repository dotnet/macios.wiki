#MediaToolbox.framework

``` diff
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTAudioProcessingTap.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTAudioProcessingTap.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTAudioProcessingTap.h	2023-03-09 23:53:35
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTAudioProcessingTap.h	2023-05-31 03:58:55
@@ -3,7 +3,7 @@
 
 	Framework:	MediaToolbox
 
-	Copyright 2011-2015 Apple Inc. All rights reserved.
+	Copyright 2011-2023 Apple Inc. All rights reserved.
 */
 
 #ifndef MTAUDIOPROCESSINGTAP_H
@@ -21,7 +21,7 @@
 
 #pragma pack(push, 4)
 
-typedef const struct CM_BRIDGED_TYPE(id) opaqueMTAudioProcessingTap *MTAudioProcessingTapRef; // CFType, retain/release please
+typedef const struct CM_BRIDGED_TYPE(id) opaqueMTAudioProcessingTap *MTAudioProcessingTapRef CM_SWIFT_NONSENDABLE; // CFType, retain/release please
 
 MT_EXPORT CFTypeID MTAudioProcessingTapGetTypeID(void) __OSX_AVAILABLE_STARTING(__MAC_10_9,__IPHONE_6_0);
 
@@ -262,7 +262,10 @@
 
 /*!
 	@typedef	MTAudioProcessingTapCallbacks
-
+	@discussion
+		Note that for 64-bit architectures, this struct contains misaligned function pointers.
+		To avoid link-time issues, it is recommended that clients fill MTAudioProcessingTapCallbacks' function pointer fields
+		by using assignment statements, rather than declaring them as global or static structs.
 	@field		version
 				The version number of the structure passed in as a parameter to MTAudioProcessingTapCreate().
 				Must be kMTAudioProcessingTapCallbacksVersion_0.
@@ -290,7 +293,7 @@
 	MTAudioProcessingTapPrepareCallback CM_NULLABLE prepare;
 	MTAudioProcessingTapUnprepareCallback CM_NULLABLE unprepare;
 	MTAudioProcessingTapProcessCallback CM_NONNULL process;
-} MTAudioProcessingTapCallbacks;
+} MTAudioProcessingTapCallbacks CM_SWIFT_NONSENDABLE;
 
 /*!
 	@function	MTAudioProcessingTapCreate
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTProfessionalVideoWorkflow.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTProfessionalVideoWorkflow.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTProfessionalVideoWorkflow.h	1969-12-31 19:00:00
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MTProfessionalVideoWorkflow.h	2023-05-31 03:58:55
@@ -0,0 +1,40 @@
+/*
+	File:  MTProfessionalVideoWorkflow.h
+ 
+	Framework:  MediaToolbox
+ 
+	Copyright © 2014 Apple Inc. All rights reserved.
+
+	To report bugs, go to:  http://developer.apple.com/bugreporter/
+*/
+
+
+#ifndef MTPROFESSIONALVIDEOWORKFLOW_H
+#define MTPROFESSIONALVIDEOWORKFLOW_H
+
+#include <CoreMedia/CMBase.h>
+#if !TARGET_OS_IPHONE
+
+#if defined(__cplusplus)
+extern "C"
+{
+#endif
+
+#pragma pack(push, 4)
+
+/*!
+	@function	MTRegisterProfessionalVideoWorkflowFormatReaders
+	@abstract	Allows the client to use file format readers appropriate for professional video workflows.
+	@discussion	By convention, format readers registered using this function should conform to the abstract UTType of "com.apple.mediaextension-content" which in turn conforms to the abstract type "public.movie". Applications calling this function can use the type "com.apple.mediaextension-content" to do type filtering (e.g. in Open... dialogs).
+*/
+MT_EXPORT void MTRegisterProfessionalVideoWorkflowFormatReaders( void )  __OSX_AVAILABLE_STARTING(__MAC_10_10,__IPHONE_NA);
+
+#pragma pack(pop)
+
+#if defined(__cplusplus)
+}
+#endif
+
+#endif // !TARGET_OS_IPHONE
+
+#endif // MTPROFESSIONALVIDEOWORKFLOW_H
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MediaToolbox.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MediaToolbox.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MediaToolbox.h	2023-03-08 00:04:09
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaToolbox.framework/Headers/MediaToolbox.h	2023-05-31 03:58:55
@@ -9,7 +9,5 @@
 */
 
 #include <MediaToolbox/MTAudioProcessingTap.h>
-#if !TARGET_OS_IPHONE
 #include <MediaToolbox/MTProfessionalVideoWorkflow.h>
-#endif // !TARGET_OS_IPHONE
 #include <MediaToolbox/MTFormatNames.h>

```