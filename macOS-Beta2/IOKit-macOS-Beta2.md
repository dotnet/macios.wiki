#IOKit.framework

``` diff
diff -ruN /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSICmds_INQUIRY_Definitions.h /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSICmds_INQUIRY_Definitions.h
--- /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSICmds_INQUIRY_Definitions.h	2016-10-24 00:50:50.000000000 +0200
+++ /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSICmds_INQUIRY_Definitions.h	2016-11-10 05:45:19.000000000 +0100
@@ -1171,6 +1171,7 @@
 	UInt32							fMaxReadSize;
 	UInt32							fMaxWriteSize;
 	UInt32							fNativeBlockSize;
+    UInt8                           Reserved3[4];
 	UInt64							fFeatures;
 	UInt64							fWorkArounds;
 

```