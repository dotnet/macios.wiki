#DiscRecording.framework

``` diff
diff -ruN /tmp/59329-18111/DiscRecording.framework/Headers/DRContentFile.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentFile.h
--- /tmp/59329-18111/DiscRecording.framework/Headers/DRContentFile.h	2019-06-05 16:01:56.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentFile.h	2019-05-19 22:23:44.000000000 -0700
@@ -303,7 +303,7 @@
 extern DRFileRef
 DRFileCreateReal(
 	const FSRef *		fsRef)
-AVAILABLE_MAC_OS_X_VERSION_10_2_AND_LATER;
+    __OSX_DEPRECATED(10.2, 10.14, "Please use DRFileCreateRealWithURL(const CFURLRef urlRef) instead");
 
 
 /*!
diff -ruN /tmp/59329-18111/DiscRecording.framework/Headers/DRContentFolder.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentFolder.h
--- /tmp/59329-18111/DiscRecording.framework/Headers/DRContentFolder.h	2019-06-05 16:01:56.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentFolder.h	2019-05-19 22:23:44.000000000 -0700
@@ -68,7 +68,7 @@
 extern DRFolderRef
 DRFolderCreateReal(
 	const FSRef *				fsRef)
-AVAILABLE_MAC_OS_X_VERSION_10_2_AND_LATER;
+__OSX_DEPRECATED(10.2, 10.14, "Please use DRFolderCreateRealWithURL(const CFURLRef urlRef) instead");
 
 
 /*!
diff -ruN /tmp/59329-18111/DiscRecording.framework/Headers/DRContentObject.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentObject.h
--- /tmp/59329-18111/DiscRecording.framework/Headers/DRContentObject.h	2019-06-05 16:01:56.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentObject.h	2019-05-19 22:23:45.000000000 -0700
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
diff -ruN /tmp/59329-18111/DiscRecording.framework/Headers/DRContentTrack.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentTrack.h
--- /tmp/59329-18111/DiscRecording.framework/Headers/DRContentTrack.h	2019-06-05 16:01:56.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRContentTrack.h	2019-05-19 22:23:44.000000000 -0700
@@ -125,7 +125,7 @@
 extern DRAudioTrackRef
 DRAudioTrackCreate(
 	const FSRef*		audioFile)
-AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+    __OSX_DEPRECATED(10.2, 10.14, "Please use DRAudioTrackCreateWithURL(CFURLRef audioFileURL) instead");
 
 /*!
 	@function	DRAudioTrackCreateWithURL
diff -ruN /tmp/59329-18111/DiscRecording.framework/Headers/DRMSF.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRMSF.h
--- /tmp/59329-18111/DiscRecording.framework/Headers/DRMSF.h	2019-06-05 16:01:56.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRMSF.h	2019-05-19 22:23:45.000000000 -0700
@@ -39,7 +39,8 @@
 */
 @interface DRMSF : NSNumber
 {
-	UInt32	 _value;
+@private
+    NSInteger _value;
 }
 
 /*!
diff -ruN /tmp/59329-18111/DiscRecording.framework/Headers/DRMSFFormatter.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRMSFFormatter.h
--- /tmp/59329-18111/DiscRecording.framework/Headers/DRMSFFormatter.h	2019-06-05 16:01:56.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecording.framework/Headers/DRMSFFormatter.h	2019-05-19 22:23:44.000000000 -0700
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