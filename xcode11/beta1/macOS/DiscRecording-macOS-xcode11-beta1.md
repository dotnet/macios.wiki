#DiscRecording.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentFile.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentFile.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentFile.h	2018-08-26 18:18:54.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentFile.h	2019-05-20 01:23:44.000000000 -0400
@@ -303,7 +303,7 @@
 extern DRFileRef
 DRFileCreateReal(
 	const FSRef *		fsRef)
-AVAILABLE_MAC_OS_X_VERSION_10_2_AND_LATER;
+    __OSX_DEPRECATED(10.2, 10.14, "Please use DRFileCreateRealWithURL(const CFURLRef urlRef) instead");
 
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentFolder.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentFolder.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentFolder.h	2018-08-26 18:18:54.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentFolder.h	2019-05-20 01:23:44.000000000 -0400
@@ -68,7 +68,7 @@
 extern DRFolderRef
 DRFolderCreateReal(
 	const FSRef *				fsRef)
-AVAILABLE_MAC_OS_X_VERSION_10_2_AND_LATER;
+__OSX_DEPRECATED(10.2, 10.14, "Please use DRFolderCreateRealWithURL(const CFURLRef urlRef) instead");
 
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentObject.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentObject.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentObject.h	2018-08-26 18:18:54.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentObject.h	2019-05-20 01:23:45.000000000 -0400
@@ -124,11 +124,12 @@
 	@param		object	The file or folder object to query.
 	@param		fsRef	On success, contains a valid FSRef object.
 */
+
 extern void
 DRFSObjectGetRealFSRef(
 	const DRFSObjectRef			object,
 	FSRef *						fsRef)
-AVAILABLE_MAC_OS_X_VERSION_10_2_AND_LATER;
+    __OSX_DEPRECATED(10.2, 10.14, "Please use DRFSObjectCopyRealURL( const DRFSObjectRef object) instead");
 
 
 /*!	@function	DRFSObjectCopyRealURL
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentTrack.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentTrack.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentTrack.h	2018-08-26 18:18:54.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentTrack.h	2019-05-20 01:23:44.000000000 -0400
@@ -125,7 +125,7 @@
 extern DRAudioTrackRef
 DRAudioTrackCreate(
 	const FSRef*		audioFile)
-AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+    __OSX_DEPRECATED(10.2, 10.14, "Please use DRAudioTrackCreateWithURL(CFURLRef audioFileURL) instead");
 
 /*!
 	@function	DRAudioTrackCreateWithURL
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRMSF.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRMSF.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRMSF.h	2018-08-26 18:18:54.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRMSF.h	2019-05-20 01:23:45.000000000 -0400
@@ -39,7 +39,8 @@
 */
 @interface DRMSF : NSNumber
 {
-	UInt32	 _value;
+@private
+    NSInteger _value;
 }
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRMSFFormatter.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRMSFFormatter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRMSFFormatter.h	2018-08-26 18:18:54.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRMSFFormatter.h	2019-05-20 01:23:44.000000000 -0400
@@ -34,7 +34,8 @@
 @interface DRMSFFormatter : NSFormatter
 {
     /*All instance variables are private*/
-	NSString*	_format;
+@private
+    NSString*    _format;
 }
 
 /*!

```