#IOKit.framework

``` diff
diff -ruN /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSICmds_INQUIRY_Definitions.h /Applications/Xcode91-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSICmds_INQUIRY_Definitions.h
--- /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSICmds_INQUIRY_Definitions.h	2017-08-25 01:04:07.000000000 -0400
+++ /Applications/Xcode91-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOKit.framework/Headers/scsi/SCSICmds_INQUIRY_Definitions.h	2017-10-01 04:10:43.000000000 -0400
@@ -1171,9 +1171,11 @@
 	UInt32							fMaxReadSize;
 	UInt32							fMaxWriteSize;
 	UInt32							fNativeBlockSize;
-    UInt8                           Reserved3[4];
+    UInt32                          fPreferredIOSize;
 	UInt64							fFeatures;
 	UInt64							fWorkArounds;
+    UInt16                          fEncryptionType;
+    UInt8                           fReserved3[2];
 
 } SCSICmd_INQUIRY_PageC0_Data;
 

```