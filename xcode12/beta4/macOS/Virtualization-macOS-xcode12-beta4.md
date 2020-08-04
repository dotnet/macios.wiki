#Virtualization.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBootLoader.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBootLoader.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBootLoader.h	2020-07-17 06:23:32.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBootLoader.h	2020-07-30 08:14:52.000000000 -0400
@@ -2,7 +2,7 @@
 //  VZBootLoader.h
 //  Virtualization
 //
-//  Copyright © 2019 Apple Inc. All rights reserved.
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
 //
 
 #import <Virtualization/VZDefines.h>
@@ -15,7 +15,7 @@
      VZVirtualMachineConfiguration requires a boot loader defining how to start the virtual machine.
      VZBootLoader is the abstract base class of boot loader definitions.
 
-     Don't instantiate VZBootLoader directly, instead you should use one of its subclasses.
+     Don't instantiate VZBootLoader directly, instead use its subclass VZLinuxBootloader.
 
  @see VZLinuxBootLoader.
  */
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBridgedNetworkDeviceAttachment.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBridgedNetworkDeviceAttachment.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBridgedNetworkDeviceAttachment.h	2020-07-17 06:23:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBridgedNetworkDeviceAttachment.h	2020-07-30 08:14:53.000000000 -0400
@@ -5,11 +5,12 @@
 //  Copyright © 2019-2020 Apple Inc. All rights reserved.
 //
 
-#import <Virtualization/VZBridgedNetworkInterface.h>
 #import <Virtualization/VZNetworkDeviceAttachment.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class VZBridgedNetworkInterface;
+
 /*!
  @abstract Network device attachment bridging a host physical interface with a virtual network device.
  @discussion
@@ -31,7 +32,7 @@
  @abstract Initialize a VZBridgedNetworkDeviceAttachment with a host network interface.
  @param interface Host network interface controller.
  */
-- (instancetype)initWithInterface:(VZBridgedNetworkInterface *)interface;
+- (instancetype)initWithInterface:(VZBridgedNetworkInterface *)interface NS_DESIGNATED_INITIALIZER;
 
 /*!
  @abstract Network interface of this device attachment.
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBridgedNetworkInterface.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBridgedNetworkInterface.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBridgedNetworkInterface.h	2020-07-17 06:23:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBridgedNetworkInterface.h	2020-07-30 08:14:53.000000000 -0400
@@ -17,7 +17,7 @@
 
     VZBridgedNetworkInterface cannot be instantiated directly. A list of supported network interfaces can be obtained using +[VZBridgedNetworkInterface networkInterfaces].
 
-    The VZBridgedNetworkInterface can be used with a VZBridgedNetworkDeviceAttachment to set up a network detvice VZNetworkDeviceConfiguration.
+    The VZBridgedNetworkInterface can be used with a VZBridgedNetworkDeviceAttachment to set up a network device VZNetworkDeviceConfiguration.
 
     @seealso VZBridgedNetworkDeviceAttachment
     @seealso VZNATNetworkDeviceAttachment
@@ -33,10 +33,10 @@
 @property (class, readonly, copy) NSArray<VZBridgedNetworkInterface *> *networkInterfaces;
 
 /*! @abstract Return the unique identifier for this interface. The identifier is the BSD name associated with the interface (e.g. "en0"). */
-@property (readonly) NSString *identifier;
+@property (readonly, copy) NSString *identifier;
 
 /*! @abstract Return a display name if available (e.g. "Ethernet"). */
-@property (readonly, nullable) NSString *localizedDisplayName;
+@property (readonly, copy, nullable) NSString *localizedDisplayName;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZDiskImageStorageDeviceAttachment.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZDiskImageStorageDeviceAttachment.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZDiskImageStorageDeviceAttachment.h	2020-07-17 06:23:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZDiskImageStorageDeviceAttachment.h	2020-07-30 08:14:53.000000000 -0400
@@ -5,7 +5,6 @@
 //  Copyright © 2019-2020 Apple Inc. All rights reserved.
 //
 
-#import <Virtualization/VZDefines.h>
 #import <Virtualization/VZStorageDeviceAttachment.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -15,7 +14,7 @@
  @discussion
     This storage device attachment uses a disk image on the host file system as the drive of the storage device.
 
-    The disk image must be a file in RAW format.
+    Only raw data disk images are supported.
  @see VZVirtioBlockDeviceConfiguration
  */
 VZ_EXPORT API_AVAILABLE(macos(11.0))
@@ -24,11 +23,21 @@
 /*!
  @abstract Initialize the attachment from a local file url.
  @param url Local file URL to the disk image in RAW format.
- @param readOnly If YES, the device attachment is read only, otherwise the device can write data to the disk image.
+ @param readOnly If YES, the device attachment is read-only, otherwise the device can write data to the disk image.
  @param error If not nil, assigned with the error if the initialization failed.
  @return A VZDiskImageStorageDeviceAttachment on success. Nil otherwise and the error parameter is populated if set.
  */
-- (nullable instancetype)initWithURL:(NSURL *)url readOnly:(BOOL)readOnly error:(NSError * _Nullable *)error;
+- (nullable instancetype)initWithURL:(NSURL *)url readOnly:(BOOL)readOnly error:(NSError * _Nullable *)error NS_DESIGNATED_INITIALIZER;
+
+/*!
+ @abstract URL of the underlying disk image.
+*/
+@property (readonly, copy) NSURL *URL;
+
+/*!
+ @abstract Whether the underlying disk image is read-only.
+*/
+@property (readonly, getter=isReadOnly) BOOL readOnly;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileHandleNetworkDeviceAttachment.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileHandleNetworkDeviceAttachment.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileHandleNetworkDeviceAttachment.h	2020-07-17 06:23:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileHandleNetworkDeviceAttachment.h	2020-07-30 08:14:53.000000000 -0400
@@ -27,7 +27,7 @@
  @abstract Initialize the attachment with a file handle.
  @param fileHandle File handle to a valid datagram socket descriptor.
  */
-- (instancetype)initWithFileHandle:(NSFileHandle *)fileHandle;
+- (instancetype)initWithFileHandle:(NSFileHandle *)fileHandle NS_DESIGNATED_INITIALIZER;
 
 /*!
  @abstract The file handle associated with this attachment.
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileHandleSerialPortAttachment.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileHandleSerialPortAttachment.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileHandleSerialPortAttachment.h	2020-07-17 06:23:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileHandleSerialPortAttachment.h	2020-07-30 08:14:52.000000000 -0400
@@ -27,7 +27,7 @@
  @param fileHandleForReading File handle for reading from the file.
  @param fileHandleForWriting File handle for writing to the file.
 */
-- (instancetype)initWithFileHandleForReading:(nullable NSFileHandle *)fileHandleForReading fileHandleForWriting:(nullable NSFileHandle *)fileHandleForWriting;
+- (instancetype)initWithFileHandleForReading:(nullable NSFileHandle *)fileHandleForReading fileHandleForWriting:(nullable NSFileHandle *)fileHandleForWriting NS_DESIGNATED_INITIALIZER;
 
 /*!
  @abstract File handle for reading from the file.
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileSerialPortAttachment.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileSerialPortAttachment.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileSerialPortAttachment.h	2020-07-17 06:23:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileSerialPortAttachment.h	2020-07-30 08:14:53.000000000 -0400
@@ -5,7 +5,7 @@
 //  Copyright © 2019-2020 Apple Inc. All rights reserved.
 //
 
-#import <Virtualization/Virtualization.h>
+#import <Virtualization/VZSerialPortAttachment.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -30,7 +30,7 @@
  @param error If not nil, used to report errors if intialization fails.
  @return A VZFileSerialPortAttachment on success. Nil otherwise and the error parameter is populated if set.
  */
-- (nullable instancetype)initWithURL:(NSURL *)url append:(BOOL)shouldAppend error:(NSError * _Nullable *)error;
+- (nullable instancetype)initWithURL:(NSURL *)url append:(BOOL)shouldAppend error:(NSError * _Nullable *)error NS_DESIGNATED_INITIALIZER;
 
 /*!
  @abstract The URL of the file for the attachment on the local file system.
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZLinuxBootLoader.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZLinuxBootLoader.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZLinuxBootLoader.h	2020-07-17 06:23:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZLinuxBootLoader.h	2020-07-30 08:14:53.000000000 -0400
@@ -19,7 +19,7 @@
  @abstract Create a VZLinuxBootLoader with the Linux kernel passed as URL.
  @param kernelURL The URL of Linux kernel on the local file system.
 */
-- (instancetype)initWithKernelURL:(NSURL *)kernelURL;
+- (instancetype)initWithKernelURL:(NSURL *)kernelURL NS_DESIGNATED_INITIALIZER;
 
 /*!
  @abstract URL of the Linux kernel.
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZMACAddress.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZMACAddress.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZMACAddress.h	2020-07-17 06:23:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZMACAddress.h	2020-07-30 08:14:53.000000000 -0400
@@ -27,7 +27,7 @@
  @abstract Initialize the VZMACAddress from a 48-bit ethernet address.
  @param ethernetAddress A 48-bit ethernet address.
  */
-- (instancetype)initWithEthernetAddress:(ether_addr_t)ethernetAddress;
+- (instancetype)initWithEthernetAddress:(ether_addr_t)ethernetAddress NS_DESIGNATED_INITIALIZER;
 
 /*!
  @abstract Initialize the VZMACAddress from a string representation of a MAC address.
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZNetworkDeviceConfiguration.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZNetworkDeviceConfiguration.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZNetworkDeviceConfiguration.h	2020-07-17 06:23:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZNetworkDeviceConfiguration.h	2020-07-30 08:14:53.000000000 -0400
@@ -2,15 +2,16 @@
 //  VZNetworkDeviceConfiguration.h
 //  Virtualization
 //
-//  Copyright © 2019 Apple Inc. All rights reserved.
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
 //
 
 #import <Virtualization/VZDefines.h>
-#import <Virtualization/VZMACAddress.h>
-#import <Virtualization/VZNetworkDeviceAttachment.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class VZMACAddress;
+@class VZNetworkDeviceAttachment;
+
 /*!
  @abstract Base class for a network adapter configuration.
  @discussion
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSerialPortConfiguration.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSerialPortConfiguration.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSerialPortConfiguration.h	2020-07-17 06:23:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSerialPortConfiguration.h	2020-07-30 08:14:53.000000000 -0400
@@ -2,14 +2,15 @@
 //  VZSerialPortConfiguration.h
 //  Virtualization
 //
-//  Copyright © 2019 Apple Inc. All rights reserved.
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
 //
 
 #import <Virtualization/VZDefines.h>
-#import <Virtualization/VZSerialPortAttachment.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class VZSerialPortAttachment;
+
 /*!
  @abstract Base class for a serial port configuration.
  @discussion
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZStorageDeviceConfiguration.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZStorageDeviceConfiguration.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZStorageDeviceConfiguration.h	2020-07-17 06:23:32.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZStorageDeviceConfiguration.h	2020-07-30 08:14:52.000000000 -0400
@@ -6,10 +6,11 @@
 //
 
 #import <Virtualization/VZDefines.h>
-#import <Virtualization/VZStorageDeviceAttachment.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class VZStorageDeviceAttachment;
+
 /*!
  @abstract Base class for a storage device configuration.
  @discussion
@@ -28,7 +29,7 @@
  @abstract Storage device attachment. Defines what local resource is exposed to the virtual machine as a disk.
  @see VZDiskImageStorageDeviceAttachment
  */
-@property (readonly, retain) VZStorageDeviceAttachment *attachment;
+@property (readonly, strong) VZStorageDeviceAttachment *attachment;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioConsoleDeviceConfiguration.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioConsoleDeviceConfiguration.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioConsoleDeviceConfiguration.h	2020-07-17 06:23:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioConsoleDeviceConfiguration.h	2020-07-30 08:14:53.000000000 -0400
@@ -17,7 +17,7 @@
 VZ_EXPORT API_AVAILABLE(macos(11.0))
 @interface VZVirtioConsoleDeviceConfiguration : VZSerialPortConfiguration
 
-- (instancetype)init;
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioEntropyDeviceConfiguration.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioEntropyDeviceConfiguration.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioEntropyDeviceConfiguration.h	2020-07-17 06:23:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioEntropyDeviceConfiguration.h	2020-07-30 08:14:53.000000000 -0400
@@ -16,7 +16,7 @@
 VZ_EXPORT API_AVAILABLE(macos(11.0))
 @interface VZVirtioEntropyDeviceConfiguration : VZEntropyDeviceConfiguration
 
-- (instancetype)init;
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioNetworkDeviceConfiguration.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioNetworkDeviceConfiguration.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioNetworkDeviceConfiguration.h	2020-07-17 06:23:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioNetworkDeviceConfiguration.h	2020-07-30 08:14:53.000000000 -0400
@@ -21,7 +21,7 @@
 VZ_EXPORT API_AVAILABLE(macos(11.0))
 @interface VZVirtioNetworkDeviceConfiguration : VZNetworkDeviceConfiguration
 
-- (instancetype)init;
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketDevice.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketDevice.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketDevice.h	2020-07-17 06:23:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketDevice.h	2020-07-30 08:14:53.000000000 -0400
@@ -6,10 +6,12 @@
 //
 
 #import <Virtualization/VZSocketDevice.h>
-#import <Virtualization/VZVirtioSocketListener.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class VZVirtioSocketConnection;
+@class VZVirtioSocketListener;
+
 /*!
  @abstract Virtio Socket Device
  @discussion
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketDeviceConfiguration.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketDeviceConfiguration.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketDeviceConfiguration.h	2020-07-17 06:23:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketDeviceConfiguration.h	2020-07-30 08:14:53.000000000 -0400
@@ -20,7 +20,7 @@
 VZ_EXPORT API_AVAILABLE(macos(11.0))
 @interface VZVirtioSocketDeviceConfiguration : VZSocketDeviceConfiguration
 
-- (instancetype)init;
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioTraditionalMemoryBalloonDeviceConfiguration.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioTraditionalMemoryBalloonDeviceConfiguration.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioTraditionalMemoryBalloonDeviceConfiguration.h	2020-07-17 06:23:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioTraditionalMemoryBalloonDeviceConfiguration.h	2020-07-30 08:14:53.000000000 -0400
@@ -19,7 +19,7 @@
 VZ_EXPORT API_AVAILABLE(macos(11.0))
 @interface VZVirtioTraditionalMemoryBalloonDeviceConfiguration : VZMemoryBalloonDeviceConfiguration
 
-- (instancetype)init;
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachine.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachine.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachine.h	2020-07-17 06:23:33.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachine.h	2020-07-30 08:14:53.000000000 -0400
@@ -6,12 +6,12 @@
 //
 
 #import <Virtualization/VZDefines.h>
-#import <Virtualization/VZMemoryBalloonDevice.h>
-#import <Virtualization/VZVirtualMachineConfiguration.h>
-#import <Virtualization/VZSocketDevice.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class VZMemoryBalloonDevice;
+@class VZSocketDevice;
+@class VZVirtualMachineConfiguration;
 @protocol VZVirtualMachineDelegate;
 
 /*!
@@ -50,7 +50,7 @@
     The definition of a virtual machine starts with its configuration. This is done by setting up a VZVirtualMachineConfiguration object.
     Once configured, the virtual machine can be started with [VZVirtualMachine startWithCompletionHandler:].
 
-    Creating a virtual machine using the Virtualization framework requires the app to have the "com.security.virtualization" entitlement.
+    Creating a virtual machine using the Virtualization framework requires the app to have the "com.apple.security.virtualization" entitlement.
  @seealso VZVirtualMachineConfiguration
 */
 VZ_EXPORT API_AVAILABLE(macos(11.0))
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineConfiguration.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineConfiguration.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineConfiguration.h	2020-07-17 06:23:32.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineConfiguration.h	2020-07-30 08:14:52.000000000 -0400
@@ -6,23 +6,23 @@
 //
 
 #import <Virtualization/VZDefines.h>
-#import <Virtualization/VZBootLoader.h>
-#import <Virtualization/VZEntropyDeviceConfiguration.h>
-#import <Virtualization/VZMemoryBalloonDeviceConfiguration.h>
-#import <Virtualization/VZNetworkDeviceConfiguration.h>
-#import <Virtualization/VZSerialPortConfiguration.h>
-#import <Virtualization/VZSocketDeviceConfiguration.h>
-#import <Virtualization/VZStorageDeviceConfiguration.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class VZBootLoader;
+@class VZEntropyDeviceConfiguration;
+@class VZMemoryBalloonDeviceConfiguration;
+@class VZNetworkDeviceConfiguration;
+@class VZSerialPortConfiguration;
+@class VZSocketDeviceConfiguration;
+@class VZStorageDeviceConfiguration;
+
 /*!
  @abstract Virtual machine configuration.
  @discussion
     VZVirtualMachineConfiguration defines the configuration of a VZVirtualMachine.
 
     The following properties must be configured before creating a virtual machine:
-    - guestType
     - bootLoader
 
     The configuration of devices is often done in two parts:
@@ -37,7 +37,7 @@
     For example, for a network device, the device attachment can be virtual network interface with a NAT
     to the real network.
 
-    Creating a virtual machine using the Virtualization framework requires the app to have the "com.security.virtualization" entitlement.
+    Creating a virtual machine using the Virtualization framework requires the app to have the "com.apple.security.virtualization" entitlement.
     A VZVirtualMachineConfiguration is considered invalid if the application does not have the entitlement.
 
  @see VZVirtualMachine
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineDelegate.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineDelegate.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineDelegate.h	2020-07-17 02:24:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineDelegate.h	2020-07-30 04:40:49.000000000 -0400
@@ -5,10 +5,12 @@
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //
 
-#import <Virtualization/VZVirtualMachine.h>
+#import <Virtualization/VZDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class VZVirtualMachine;
+
 /*! @abstract A class conforming to the VZVirtualMachineDelegate protocol can provide
  methods for tracking the virtual machine state.
  */

```