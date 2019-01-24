#DiskArbitration.framework

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiskArbitration.framework/Headers/DADisk.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiskArbitration.framework/Headers/DADisk.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiskArbitration.framework/Headers/DADisk.h	2018-08-20 21:18:09.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiskArbitration.framework/Headers/DADisk.h	2019-01-11 20:57:12.000000000 -0500
@@ -62,6 +62,8 @@
 extern const CFStringRef kDADiskDescriptionMediaUUIDKey;       /* ( CFUUID       ) */
 extern const CFStringRef kDADiskDescriptionMediaWholeKey;      /* ( CFBoolean    ) */
 extern const CFStringRef kDADiskDescriptionMediaWritableKey;   /* ( CFBoolean    ) */
+extern const CFStringRef kDADiskDescriptionMediaEncryptedKey;  /* ( CFBoolean    ) */
+extern const CFStringRef kDADiskDescriptionMediaEncryptionDetailKey; /* ( CFNumber ) */
 
 extern const CFStringRef kDADiskDescriptionDeviceGUIDKey;      /* ( CFData       ) */
 extern const CFStringRef kDADiskDescriptionDeviceInternalKey;  /* ( CFBoolean    ) */
@@ -71,6 +73,7 @@
 extern const CFStringRef kDADiskDescriptionDeviceRevisionKey;  /* ( CFString     ) */
 extern const CFStringRef kDADiskDescriptionDeviceUnitKey;      /* ( CFNumber     ) */
 extern const CFStringRef kDADiskDescriptionDeviceVendorKey;    /* ( CFString     ) */
+extern const CFStringRef kDADiskDescriptionDeviceTDMLockedKey; /* ( CFBoolean    ) */
 
 extern const CFStringRef kDADiskDescriptionBusNameKey;         /* ( CFString     ) */
 extern const CFStringRef kDADiskDescriptionBusPathKey;         /* ( CFString     ) */

```