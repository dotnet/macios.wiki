#Kernel.framework

``` diff
diff -ruN /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidevent/IOHIDEventService.h /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidevent/IOHIDEventService.h
--- /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidevent/IOHIDEventService.h	2016-10-24 00:28:50.000000000 +0200
+++ /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidevent/IOHIDEventService.h	2016-11-10 05:12:48.000000000 +0100
@@ -34,7 +34,9 @@
 #include <IOKit/hid/IOHIDInterface.h>
 #include <IOKit/hid/IOHIDElement.h>
 #include <IOKit/hid/IOHIDKeys.h>
+#if TARGET_OS_EMBEDDED
 #include <IOKit/hid/IOHIDEvent.h>
+#endif
 #include "IOHIDUtility.h"
 
 enum 
@@ -76,7 +78,12 @@
 class   IOHIDKeyboard;
 class   IOHIDConsumer;
 struct  TransducerData;
+class   IOHIDEvent;
 
+#ifndef _IOKIT_HID_IOHIDEVENTTYPES_H
+typedef uint32_t IOHIDEventType;
+typedef uint32_t IOHIDBiometricEventType;
+#endif
 
 struct KeyValueMask {
     Key key;
diff -ruN /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidevent/IOHIDUtility.h /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidevent/IOHIDUtility.h
--- /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidevent/IOHIDUtility.h	2016-10-24 00:28:50.000000000 +0200
+++ /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidevent/IOHIDUtility.h	2016-11-10 05:12:48.000000000 +0100
@@ -25,8 +25,8 @@
 #ifndef IOHIDUtility_h
 #define IOHIDUtility_h
 
+#include <IOKit/IOTypes.h>
 #include <IOKit/hid/IOHIDUsageTables.h>
-#include <IOKit/hid/AppleHIDUsageTables.h>
 
 enum {
     kKeyMaskCtrl             = 0x0001,
@@ -57,24 +57,20 @@
     uint32_t usage () const {return ((uint32_t*)&_value)[0];}
     uint32_t usagePage () const {return((uint32_t*)&_value)[1];}
     bool isValid () const {return _value != 0;}
-    bool isModifier () const {
-      bool result = false;
-      if ((usagePage() == kHIDPage_KeyboardOrKeypad) &&
-          (((usage() >= kHIDUsage_KeyboardLeftControl) && (usage() <= kHIDUsage_KeyboardRightGUI)) || (usage() == kHIDUsage_KeyboardCapsLock))) {
-          result = true;
-      } else if ((usagePage() == kHIDPage_AppleVendorTopCase) && (usage() == kHIDUsage_AV_TopCase_KeyboardFn)) {
-          result = true;
-      }
-      return result;
-    }
+    bool isModifier () const;
     bool isTopRow () const {
         bool result = false;
         if ((usagePage() == kHIDPage_KeyboardOrKeypad) &&
-            (((usage() >= kHIDUsage_Keyboard1) && (usage() <= kHIDUsage_Keyboard0)) || (usage() == kHIDUsage_KeyboardHyphen) || (usage() == kHIDUsage_KeyboardDeleteOrBackspace))) {
+            (((usage() >= kHIDUsage_Keyboard1) && (usage() <= kHIDUsage_Keyboard0)) ||
+              (usage() == kHIDUsage_KeyboardHyphen) ||
+              (usage() == kHIDUsage_KeyboardEqualSign) ||
+              (usage() == kHIDUsage_KeyboardGraveAccentAndTilde) ||
+              (usage() == kHIDUsage_KeyboardDeleteOrBackspace))) {
             result = true;
         }
         return result;
     }
+
 };
 
 struct KeyAttribute {
diff -ruN /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/scsi/SCSICmds_INQUIRY_Definitions.h /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/scsi/SCSICmds_INQUIRY_Definitions.h
--- /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/scsi/SCSICmds_INQUIRY_Definitions.h	2016-10-24 00:50:50.000000000 +0200
+++ /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/scsi/SCSICmds_INQUIRY_Definitions.h	2016-11-10 05:45:19.000000000 +0100
@@ -1171,6 +1171,7 @@
 	UInt32							fMaxReadSize;
 	UInt32							fMaxWriteSize;
 	UInt32							fNativeBlockSize;
+    UInt8                           Reserved3[4];
 	UInt64							fFeatures;
 	UInt64							fWorkArounds;
 
diff -ruN /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/disk.h /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/disk.h
--- /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/disk.h	2016-10-23 23:49:16.000000000 +0200
+++ /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/disk.h	2016-11-10 04:52:07.000000000 +0100
@@ -73,6 +73,8 @@
  *
  * DKIOCGETPROVISIONSTATUS               get device's block provision status
  * DKIOCGETIOMINSATURATIONBYTECOUNT      get minimum byte count to saturate storage bandwidth
+ *
+ * DKIOCGETERRORDESCRIPTION              get description of any drive error
  */
 
 #define DK_FEATURE_BARRIER                    0x00000002
@@ -171,6 +173,15 @@
 	dk_provision_extent_t *	extents;        /* output:       provision extents */
 } dk_provision_status_t;
 
+typedef struct
+{
+	uint64_t               options;        /*               reserved, clear to zero */
+	uint64_t               reserved;       /*               reserved, clear to zero */
+	uint64_t               description_size;
+	char *                 description;
+} dk_error_description_t;
+
+
 
 #define DKIOCEJECT                            _IO('d', 21)
 #define DKIOCSYNCHRONIZE                      _IOW('d', 22, dk_synchronize_t)
@@ -208,6 +219,8 @@
 
 #define DKIOCGETPROVISIONSTATUS               _IOWR('d', 79, dk_provision_status_t)
 
+#define DKIOCGETERRORDESCRIPTION              _IOR('d', 80, dk_error_description_t)
+
 #define DKIOCSYNCHRONIZECACHE                 _IO('d', 22)
 
 #define DK_FEATURE_FORCE_UNIT_ACCESS          0x00000001
diff -ruN /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h
--- /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h	2016-10-23 23:49:21.000000000 +0200
+++ /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h	2016-11-10 04:52:12.000000000 +0100
@@ -29,7 +29,7 @@
  * System call switch table.
  *
  * DO NOT EDIT-- this file is automatically generated.
- * created from /Library/Caches/com.apple.xbs/Sources/xnu/xnu-3789.30.76/bsd/kern/syscalls.master
+ * created from /Library/Caches/com.apple.xbs/Sources/xnu/xnu-3789.31.1/bsd/kern/syscalls.master
  */
 
 #ifndef _SYS_SYSCALL_H_
diff -ruN /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h
--- /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h	2016-10-23 23:49:21.000000000 +0200
+++ /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h	2016-11-10 04:52:12.000000000 +0100
@@ -29,7 +29,7 @@
  * System call switch table.
  *
  * DO NOT EDIT-- this file is automatically generated.
- * created from /Library/Caches/com.apple.xbs/Sources/xnu/xnu-3789.30.76/bsd/kern/syscalls.master
+ * created from /Library/Caches/com.apple.xbs/Sources/xnu/xnu-3789.31.1/bsd/kern/syscalls.master
  */
 
 #ifndef _SYS_SYSPROTO_H_

```