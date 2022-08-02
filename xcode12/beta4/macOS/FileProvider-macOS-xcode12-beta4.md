# FileProvider.framework
https://github.com/xamarin/xamarin-macios/pull/9581

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-07-17 06:24:18.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-07-30 08:15:38.000000000 -0400
@@ -72,11 +72,14 @@
                        metadataVersion:(NSData *)metadataVersion;
 
 /**
- Version data for the content of the file.  The system will typically ask for a
- new download of the file if this field changes and the file was already
- downloaded.
-
- This property is used to invalidate the thumbnail cache maintained by the system.
+ Version data for the content of the file.
+ 
+ This property is used by the system for two purposes: if the contentVersion changes,
+ - the system assumes that the contents have changed and will trigger a redownload if
+   necessary. The exception to this is the case where the extension accepts a content
+   sent by the system when replying to a createItemBasedOnTemplate or modifyItem call
+   with shouldFetchContent set to NO.
+ - the thumbnail cache is invalidated
 
  Note that the resource fork of the file is considered content, so this version
  data should change when either the data fork or the resource fork changes.
@@ -85,8 +88,13 @@
 
 /**
  Version data for the metadata of the item, i.e everything but the data fork and
- the resource fork.  The system will typically update a dataless representation
- of the file if this changes; but it will not ask for a new download.
+ the resource fork.
+ 
+ The system will store this version, but otherwise ignore it:
+ - metadata changes on an item will be applied even if the metadataVersion remains unchanged
+ - if the metadata version changes without any corresponding observable changes in the metadata returned
+   to the system, the system will simply store the updated metadata version (to return it as the base version
+   of a possible future change request).
  */
 @property (nonatomic, readonly) NSData *metadataVersion;
 

```