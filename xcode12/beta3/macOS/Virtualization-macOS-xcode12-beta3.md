#Virtualization.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBootLoader.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBootLoader.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBootLoader.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBootLoader.h	2020-07-17 06:23:32.000000000 -0400
@@ -0,0 +1,30 @@
+//
+//  VZBootLoader.h
+//  Virtualization
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Base class of boot loader configuration.
+ @discussion
+     VZVirtualMachineConfiguration requires a boot loader defining how to start the virtual machine.
+     VZBootLoader is the abstract base class of boot loader definitions.
+
+     Don't instantiate VZBootLoader directly, instead you should use one of its subclasses.
+
+ @see VZLinuxBootLoader.
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZBootLoader : NSObject <NSCopying>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBridgedNetworkDeviceAttachment.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBridgedNetworkDeviceAttachment.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBridgedNetworkDeviceAttachment.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBridgedNetworkDeviceAttachment.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,43 @@
+//
+//  VZBridgedNetworkDeviceAttachment.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZBridgedNetworkInterface.h>
+#import <Virtualization/VZNetworkDeviceAttachment.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Network device attachment bridging a host physical interface with a virtual network device.
+ @discussion
+    A bridged network allows the virtual machine to use the same physical interface as the host. Both host and virtual machine
+    send and receive packets on the same physical interface but have distinct network layers.
+
+    The bridge network device attachment is used with a VZNetworkDeviceConfiguration to define a virtual network device.
+
+    Using a VZBridgedNetworkDeviceAttachment requires the app to have the "com.apple.vm.networking" entitlement.
+
+ @see VZBridgedNetworkInterface
+ @see VZNetworkDeviceConfiguration
+ @see VZVirtioNetworkDeviceConfiguration
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZBridgedNetworkDeviceAttachment : VZNetworkDeviceAttachment
+
+/*!
+ @abstract Initialize a VZBridgedNetworkDeviceAttachment with a host network interface.
+ @param interface Host network interface controller.
+ */
+- (instancetype)initWithInterface:(VZBridgedNetworkInterface *)interface;
+
+/*!
+ @abstract Network interface of this device attachment.
+ */
+@property (readonly, strong) VZBridgedNetworkInterface *interface;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBridgedNetworkInterface.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBridgedNetworkInterface.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBridgedNetworkInterface.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZBridgedNetworkInterface.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,43 @@
+//
+//  VZBridgedNetworkInterface.h
+//  Virtualization
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Define a network interface that bridges a physical interface with a virtual machine.
+ @discussion
+    A bridged interface is shared between the virtual machine and the host system. Both host and virtual machine send and receive packets on the same physical interface
+    but have distinct network layers.
+
+    VZBridgedNetworkInterface cannot be instantiated directly. A list of supported network interfaces can be obtained using +[VZBridgedNetworkInterface networkInterfaces].
+
+    The VZBridgedNetworkInterface can be used with a VZBridgedNetworkDeviceAttachment to set up a network detvice VZNetworkDeviceConfiguration.
+
+    @seealso VZBridgedNetworkDeviceAttachment
+    @seealso VZNATNetworkDeviceAttachment
+    @seealso VZNetworkDeviceConfiguration
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZBridgedNetworkInterface : NSObject
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*! @abstract Return the list of network interfaces available for bridging. */
+@property (class, readonly, copy) NSArray<VZBridgedNetworkInterface *> *networkInterfaces;
+
+/*! @abstract Return the unique identifier for this interface. The identifier is the BSD name associated with the interface (e.g. "en0"). */
+@property (readonly) NSString *identifier;
+
+/*! @abstract Return a display name if available (e.g. "Ethernet"). */
+@property (readonly, nullable) NSString *localizedDisplayName;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZDefines.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZDefines.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZDefines.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZDefines.h	2020-07-17 02:24:47.000000000 -0400
@@ -0,0 +1,16 @@
+//
+//  VZDefines.h
+//  Virtualization
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Availability.h>
+#import <Foundation/Foundation.h>
+#import <TargetConditionals.h>
+
+#ifdef __cplusplus
+#define VZ_EXPORT extern "C" __attribute__((visibility ("default")))
+#else
+#define VZ_EXPORT extern __attribute__((visibility ("default")))
+#endif
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZDiskImageStorageDeviceAttachment.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZDiskImageStorageDeviceAttachment.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZDiskImageStorageDeviceAttachment.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZDiskImageStorageDeviceAttachment.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,35 @@
+//
+//  VZDiskImageStorageDeviceAttachment.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+#import <Virtualization/VZStorageDeviceAttachment.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Storage device attachment using a disk image to implement the storage.
+ @discussion
+    This storage device attachment uses a disk image on the host file system as the drive of the storage device.
+
+    The disk image must be a file in RAW format.
+ @see VZVirtioBlockDeviceConfiguration
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZDiskImageStorageDeviceAttachment : VZStorageDeviceAttachment
+
+/*!
+ @abstract Initialize the attachment from a local file url.
+ @param url Local file URL to the disk image in RAW format.
+ @param readOnly If YES, the device attachment is read only, otherwise the device can write data to the disk image.
+ @param error If not nil, assigned with the error if the initialization failed.
+ @return A VZDiskImageStorageDeviceAttachment on success. Nil otherwise and the error parameter is populated if set.
+ */
+- (nullable instancetype)initWithURL:(NSURL *)url readOnly:(BOOL)readOnly error:(NSError * _Nullable *)error;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZEntropyDeviceConfiguration.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZEntropyDeviceConfiguration.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZEntropyDeviceConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZEntropyDeviceConfiguration.h	2020-07-17 06:23:34.000000000 -0400
@@ -0,0 +1,28 @@
+//
+//  VZEntropyDeviceConfiguration.h
+//  Virtualization
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Base class for an entropy device configuration.
+ @discussion
+    VZEntropyDeviceConfiguration should not be instantiated directly.
+    The subclass VZVirtioEntropyDeviceConfiguration should be used instead.
+
+ @see VZVirtioEntropyDeviceConfiguration
+*/
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZEntropyDeviceConfiguration : NSObject <NSCopying>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZError.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZError.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZError.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZError.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,34 @@
+//
+//  VZError.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+
+VZ_EXPORT NSErrorDomain const VZErrorDomain API_AVAILABLE(macos(11.0));
+
+/*!
+ @enum VZErrorCode
+ @abstract
+    Error type returned by the Virtualization framework.
+    The NSError domain is VZErrorDomain, the code is one of the VZErrorCode constants.
+
+    When the error contains a debug description, it is set on the NSDebugDescriptionErrorKey of the userInfo dictionary.
+
+    The virtualization framework can also reports errors from other domains when the error originates from a lower level component.
+
+ @constant VZErrorInternal							Internal error such as the virtual machine unexpectely stopping.
+ @constant VZErrorInvalidVirtualMachineConfiguration		Invalid machine configuration.
+ @constant VZErrorInvalidVirtualMachineState				API used with a machine in the wrong state (e.g. interacting with a machine before it is running).
+ @constant VZErrorInvalidVirtualMachineStateTransition		Invalid change of state (e.g. pausing a virtual machine that is not started).
+ @constant VZErrorInvalidDiskImage					Unrecognized disk image format or invalid disk image.
+*/
+typedef NS_ERROR_ENUM(VZErrorDomain, VZErrorCode) {
+    VZErrorInternal = 1,
+    VZErrorInvalidVirtualMachineConfiguration = 2,
+    VZErrorInvalidVirtualMachineState = 3,
+    VZErrorInvalidVirtualMachineStateTransition = 4,
+    VZErrorInvalidDiskImage = 5,
+};
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileHandleNetworkDeviceAttachment.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileHandleNetworkDeviceAttachment.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileHandleNetworkDeviceAttachment.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileHandleNetworkDeviceAttachment.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,39 @@
+//
+//  VZFileHandleNetworkDeviceAttachment.h
+//  Virtualization
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZNetworkDeviceAttachment.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Network device attachment sending raw network packets over a file handle.
+ @discussion
+    The file handle attachment transmits the raw packets/frames between the virtual network interface and a file handle.
+    The data transmitted through this attachment is at the level of the data link layer.
+
+    The file handle must hold a socket of type datagram.
+
+ @see VZNetworkDeviceConfiguration
+ @see VZVirtioNetworkDeviceConfiguration
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZFileHandleNetworkDeviceAttachment : VZNetworkDeviceAttachment
+
+/*!
+ @abstract Initialize the attachment with a file handle.
+ @param fileHandle File handle to a valid datagram socket descriptor.
+ */
+- (instancetype)initWithFileHandle:(NSFileHandle *)fileHandle;
+
+/*!
+ @abstract The file handle associated with this attachment.
+ */
+@property (readonly, strong) NSFileHandle *fileHandle;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileHandleSerialPortAttachment.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileHandleSerialPortAttachment.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileHandleSerialPortAttachment.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileHandleSerialPortAttachment.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,46 @@
+//
+//  VZFileHandleSerialPortAttachment.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZSerialPortAttachment.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract File handle serial port attachment.
+ @discussion
+    VZFileHandleSerialPortAttachment defines a serial port attachment from a file handle.
+    The Attachment is only valid if both read and write file handles are set.
+    Data written to fileHandleForReading goes to the guest. Data sent from the guest appears on fileHandleForWriting.
+*/
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZFileHandleSerialPortAttachment : VZSerialPortAttachment
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ @abstract Intialize the VZFileHandleSerialPortAttachment from file handles.
+ @param fileHandleForReading File handle for reading from the file.
+ @param fileHandleForWriting File handle for writing to the file.
+*/
+- (instancetype)initWithFileHandleForReading:(nullable NSFileHandle *)fileHandleForReading fileHandleForWriting:(nullable NSFileHandle *)fileHandleForWriting;
+
+/*!
+ @abstract File handle for reading from the file.
+ @discussion Data written to fileHandleForReading goes to the guest.
+ */
+@property (readonly, nullable, strong) NSFileHandle *fileHandleForReading;
+
+/*!
+ @abstract File handle for writing to the file.
+ @discussion Data sent from the guest appears on fileHandleForWriting.
+*/
+@property (readonly, nullable, strong) NSFileHandle *fileHandleForWriting;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileSerialPortAttachment.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileSerialPortAttachment.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileSerialPortAttachment.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZFileSerialPortAttachment.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,47 @@
+//
+//  VZFileSerialPortAttachment.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/Virtualization.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract File serial port attachment.
+ @discussion
+    VZFileSerialPortAttachment defines a serial port attachment from a file.
+    Any data sent by the guest on the serial interface is written to the file.
+    No data is sent to the guest over serial with this attachment.
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZFileSerialPortAttachment : VZSerialPortAttachment
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ @abstract Initialize the VZFileSerialPortAttachment from a URL of a file.
+ @param url The URL of the file for the attachment on the local file system.
+ @param shouldAppend True if the file should be opened in append mode, false otherwise.
+        When a file is opened in append mode, writing to that file will append to the end of it.
+ @param error If not nil, used to report errors if intialization fails.
+ @return A VZFileSerialPortAttachment on success. Nil otherwise and the error parameter is populated if set.
+ */
+- (nullable instancetype)initWithURL:(NSURL *)url append:(BOOL)shouldAppend error:(NSError * _Nullable *)error;
+
+/*!
+ @abstract The URL of the file for the attachment on the local file system.
+ */
+@property (readonly, copy) NSURL *URL;
+
+/*!
+ @abstract True if the file should be opened in append mode, false otherwise.
+ */
+@property (readonly) BOOL append;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZLinuxBootLoader.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZLinuxBootLoader.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZLinuxBootLoader.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZLinuxBootLoader.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,42 @@
+//
+//  VZLinuxBootLoader.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZBootLoader.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Boot loader configuration for a Linux kernel.
+*/
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZLinuxBootLoader : VZBootLoader
+
+/*!
+ @abstract Create a VZLinuxBootLoader with the Linux kernel passed as URL.
+ @param kernelURL The URL of Linux kernel on the local file system.
+*/
+- (instancetype)initWithKernelURL:(NSURL *)kernelURL;
+
+/*!
+ @abstract URL of the Linux kernel.
+*/
+@property (copy) NSURL *kernelURL;
+
+/*!
+ @abstract Define the command-line parameters passed to the kernel on boot.
+ @link https://www.kernel.org/doc/html/latest/admin-guide/kernel-parameters.html
+*/
+@property (copy) NSString *commandLine;
+
+/*!
+ @abstract Set the optional initial RAM disk. The RAM disk is mapped into memory before booting the kernel.
+*/
+@property (nullable, copy) NSURL *initialRamdiskURL;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZMACAddress.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZMACAddress.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZMACAddress.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZMACAddress.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,91 @@
+//
+//  VZMACAddress.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+#import <net/ethernet.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract VZMACAddress represents a media access control address (MAC address), the 48-bit ethernet address.
+ @discussion
+    The easiest way to obtain a MAC address is with +[VZMACAddress randomLocallyAdministeredAddress]. The method
+    returns a valid local MAC address typically used with network interfaces.
+ @see VZNetworkDeviceConfiguration
+*/
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZMACAddress : NSObject<NSCopying>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ @abstract Initialize the VZMACAddress from a 48-bit ethernet address.
+ @param ethernetAddress A 48-bit ethernet address.
+ */
+- (instancetype)initWithEthernetAddress:(ether_addr_t)ethernetAddress;
+
+/*!
+ @abstract Initialize the VZMACAddress from a string representation of a MAC address.
+ @param string
+    The string should be formatted respresenting the 6 bytes in hexadecimal separated by a colon character.
+        e.g. "01:23:45:ab:cd::ef"
+
+    The alphabetical characters can appear lowercase or uppercase.
+ @return A VZMACAddress or nil if the string is not formatted correctly.
+ */
+- (nullable instancetype)initWithString:(NSString *)string;
+
+/*!
+ @abstract Create a valid, random, unicast, locally administered address.
+ @discussion The generated address is not guaranteed to be unique.
+ */
++ (instancetype)randomLocallyAdministeredAddress;
+
+/*!
+ @abstract The address represented as an ether_addr_t.
+ */
+@property (readonly) ether_addr_t ethernetAddress;
+
+/*!
+ @abstract The address represented as a string.
+ @discussion
+    The 6 bytes are represented in hexadecimal form, separated by a colon character.
+    Alphabetical characters are lowercase.
+
+    The address is compatible with the paramater of -[VZMACAddress initWithString:].
+ */
+@property (readonly, copy) NSString *string;
+
+/*!
+ @abstract True if the address is the broadcast address, false otherwise.
+ */
+@property (readonly, getter=isBroadcastAddress) BOOL isBroadcastAddress;
+
+/*!
+ @abstract True if the address is a multicast address, false otherwise.
+*/
+@property (readonly, getter=isMulticastAddress) BOOL isMulticastAddress;
+
+/*!
+ @abstract True if the address is a unicast address, false otherwise.
+*/
+@property (readonly, getter=isUnicastAddress) BOOL isUnicastAddress;
+
+/*!
+ @abstract True if the address is a locally administered addresses (LAA), false otherwise.
+*/
+@property (readonly, getter=isLocallyAdministeredAddress) BOOL isLocallyAdministeredAddress;
+
+/*!
+ @abstract True if the address is a universally administered addresses (UAA), false otherwise.
+*/
+@property (readonly, getter=isUniversallyAdministeredAddress) BOOL isUniversallyAdministeredAddress;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZMemoryBalloonDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZMemoryBalloonDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZMemoryBalloonDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZMemoryBalloonDevice.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,33 @@
+//
+//  VZMemoryBalloonDevice.h
+//  Virtualization
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Base class representing a memory balloon device in a virtual machine.
+ @discussion
+    VZMemoryBalloonDevice should not be instantiated directly.
+
+    Memory balloon devices are first configured on the VZVirtualMachineConfiguration through a subclass of VZMemoryBalloonDeviceConfiguration.
+    When a VZVirtualMachine is created from the configuration, the memory balloon devices are available through the VZVirtualMachine.memoryBalloonDevices property.
+
+    The real type of VZMemoryBalloonDevice corresponds to the type used by the configuration.
+    For example, a VZVirtioTraditionalMemoryBalloonDeviceConfiguration leads to a device of type VZVirtioTraditionalMemoryBalloonDevice.
+ @see VZVirtioTraditionalMemoryBalloonDevice
+ @see VZVirtioTraditionalMemoryBalloonDeviceConfiguration
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZMemoryBalloonDevice : NSObject
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZMemoryBalloonDeviceConfiguration.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZMemoryBalloonDeviceConfiguration.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZMemoryBalloonDeviceConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZMemoryBalloonDeviceConfiguration.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,28 @@
+//
+//  VZMemoryBalloonDeviceConfiguration.h
+//  Virtualization
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Base class for a memory balloon device configuration.
+ @discussion
+    VZMemoryBalloonDeviceConfiguration should not be instantiated directly.
+    One of its subclasses like VZVirtioTraditionalMemoryBalloonDeviceConfiguration should be used instead.
+
+ @see VZVirtioTraditionalMemoryBalloonDeviceConfiguration
+*/
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZMemoryBalloonDeviceConfiguration : NSObject <NSCopying>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZNATNetworkDeviceAttachment.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZNATNetworkDeviceAttachment.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZNATNetworkDeviceAttachment.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZNATNetworkDeviceAttachment.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,27 @@
+//
+//  VZNATNetworkDeviceAttachment.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZNetworkDeviceAttachment.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Network device attachment using network address translation (NAT) with outside networks.
+ @discussion
+    Using the NAT attachment type, the host serves as router and performs network address translation for accesses to outside networks.
+
+ @see VZNetworkDeviceConfiguration
+ @see VZVirtioNetworkDeviceConfiguration
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZNATNetworkDeviceAttachment : VZNetworkDeviceAttachment
+
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZNetworkDeviceAttachment.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZNetworkDeviceAttachment.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZNetworkDeviceAttachment.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZNetworkDeviceAttachment.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,35 @@
+//
+//  VZNetworkDeviceAttachment.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Base class for a network device attachment.
+ @discussion
+    A network device attachment defines how a virtual network device interfaces with the host system.
+
+    VZNetworkDeviceAttachment should not be instantiated directly. One of its subclasses should be used instead.
+
+    Common attachment types include:
+    - VZNATNetworkDeviceAttachment
+    - VZFileHandleNetworkDeviceAttachment
+
+ @see VZBridgedNetworkDeviceAttachment
+ @see VZFileHandleNetworkDeviceAttachment
+ @see VZNATNetworkDeviceAttachment
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZNetworkDeviceAttachment : NSObject
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZNetworkDeviceConfiguration.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZNetworkDeviceConfiguration.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZNetworkDeviceConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZNetworkDeviceConfiguration.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,43 @@
+//
+//  VZNetworkDeviceConfiguration.h
+//  Virtualization
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+#import <Virtualization/VZMACAddress.h>
+#import <Virtualization/VZNetworkDeviceAttachment.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Base class for a network adapter configuration.
+ @discussion
+    VZNetworkDeviceConfiguration should not be instantiated directly.
+    One of its subclasses like VZVirtioNetworkDeviceConfiguration should be used instead.
+
+ @see VZVirtioNetworkDeviceConfiguration
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZNetworkDeviceConfiguration : NSObject <NSCopying>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ @abstract The media access control address of the device. The default is a random, locally administered, unicast address.
+ */
+@property (readwrite, copy) VZMACAddress *MACAddress;
+
+/*!
+ @abstract Network device attachment. Defines how the virtual device interfaces with the host system. The default is nil.
+ @see VZBridgedNetworkDeviceAttachment
+ @see VZFileHandleNetworkDeviceAttachment
+ @see VZNATNetworkDeviceAttachment
+ */
+@property (readwrite, nullable, strong) VZNetworkDeviceAttachment *attachment;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSerialPortAttachment.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSerialPortAttachment.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSerialPortAttachment.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSerialPortAttachment.h	2020-07-17 06:23:34.000000000 -0400
@@ -0,0 +1,30 @@
+//
+//  VZSerialPortAttachment.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Base class for a serial port attachment.
+ @discussion
+    A serial port attachment defines how the virtual machine's serial port interfaces with the host system.
+    VZSerialPortAttachment should not be instantiated directly.
+    One of its subclasses like VZFileHandleSerialPortAttachment should be used instead.
+
+ @see VZFileHandleSerialPortAttachment
+ @see VZFileSerialPortAttachment
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZSerialPortAttachment : NSObject
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSerialPortConfiguration.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSerialPortConfiguration.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSerialPortConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSerialPortConfiguration.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,36 @@
+//
+//  VZSerialPortConfiguration.h
+//  Virtualization
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+#import <Virtualization/VZSerialPortAttachment.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Base class for a serial port configuration.
+ @discussion
+    VZSerialPortConfiguration should not be instantiated directly.
+    One of its subclasses like VZVirtioConsoleDeviceConfiguration should be used instead.
+
+ @see VZVirtioConsoleDeviceConfiguration
+*/
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZSerialPortConfiguration : NSObject <NSCopying>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ @abstract Serial port attachment. Defines how the virtual machine's serial port interfaces with the host system. Default is nil.
+ @see VZFileHandleSerialPortAttachment
+ @see VZFileSerialPortAttachment
+ */
+@property (readwrite, nullable, strong) VZSerialPortAttachment *attachment;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSocketDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSocketDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSocketDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSocketDevice.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,33 @@
+//
+//  VZSocketDevice.h
+//  Virtualization
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Base class representing a socket device in a virtual machine.
+ @discussion
+    VZSocketDevice should not be instantiated directly.
+
+    Socket devices are first configured on the VZVirtualMachineConfiguration through a subclass of VZSocketDeviceConfiguration.
+    When a VZVirtualMachine is created from the configuration, the socket devices are available through the VZVirtualMachine.socketDevices property.
+
+    The real type of VZSocketDevice corresponds to the type used by the configuration.
+    For example, a VZVirtioSocketDeviceConfiguration leads to a device of type VZVirtioSocketDevice.
+ @see VZVirtioSocketDevice
+ @see VZVirtioSocketDeviceConfiguration
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZSocketDevice : NSObject
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSocketDeviceConfiguration.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSocketDeviceConfiguration.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSocketDeviceConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZSocketDeviceConfiguration.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,28 @@
+//
+//  VZSocketDeviceConfiguration.h
+//  Virtualization
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Base class for a socket device configuration.
+ @discussion
+    VZNetworkDeviceConfiguration should not be instantiated directly.
+    One of its subclasses like VZVirtioSocketDeviceConfiguration should be used instead.
+
+ @see VZVirtioSocketDeviceConfiguration
+*/
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZSocketDeviceConfiguration : NSObject <NSCopying>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZStorageDeviceAttachment.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZStorageDeviceAttachment.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZStorageDeviceAttachment.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZStorageDeviceAttachment.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,30 @@
+//
+//  VZStorageDeviceAttachment.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Base class for a storage device attachment.
+ @discussion
+    A storage device attachment defines how a virtual machine storage device interfaces with the host system.
+
+    VZStorageDeviceAttachment should not be instantiated directly.
+    One of its subclasses like VZDiskImageStorageDeviceAttachment should be used instead.
+
+ @see VZDiskImageStorageDeviceAttachment
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZStorageDeviceAttachment : NSObject
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZStorageDeviceConfiguration.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZStorageDeviceConfiguration.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZStorageDeviceConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZStorageDeviceConfiguration.h	2020-07-17 06:23:32.000000000 -0400
@@ -0,0 +1,35 @@
+//
+//  VZStorageDeviceConfiguration.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+#import <Virtualization/VZStorageDeviceAttachment.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Base class for a storage device configuration.
+ @discussion
+    VZStorageDeviceConfiguration should not be instantiated directly.
+    One of its subclasses like VZVirtioBlockDeviceConfiguration should be used instead.
+
+ @see VZVirtioBlockDeviceConfiguration
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZStorageDeviceConfiguration : NSObject <NSCopying>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ @abstract Storage device attachment. Defines what local resource is exposed to the virtual machine as a disk.
+ @see VZDiskImageStorageDeviceAttachment
+ */
+@property (readonly, retain) VZStorageDeviceAttachment *attachment;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioBlockDeviceConfiguration.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioBlockDeviceConfiguration.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioBlockDeviceConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioBlockDeviceConfiguration.h	2020-07-17 06:23:34.000000000 -0400
@@ -0,0 +1,36 @@
+//
+//  VZVirtioBlockDeviceConfiguration.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZStorageDeviceConfiguration.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Configuration of a paravirtualized storage device of type Virtio Block Device.
+ @discussion
+    This device configuration creates a storage device using paravirtualization.
+    The emulated device follows the Virtio Block Device specification.
+
+    The host implementation of the device is done through an attachment subclassing VZStorageDeviceAttachment
+    like VZDiskImageStorageDeviceAttachment.
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZVirtioBlockDeviceConfiguration : VZStorageDeviceConfiguration
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ @abstract Initialize a VZVirtioBlockDeviceConfiguration with a device attachment.
+ @param attachment The storage device attachment. This defines how the virtualized device operates on the host side.
+ @see VZDiskImageStorageDeviceAttachment
+ */
+- (instancetype)initWithAttachment:(VZStorageDeviceAttachment *)attachment NS_DESIGNATED_INITIALIZER;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioConsoleDeviceConfiguration.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioConsoleDeviceConfiguration.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioConsoleDeviceConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioConsoleDeviceConfiguration.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,24 @@
+//
+//  VZVirtioConsoleDeviceConfiguration.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZSerialPortConfiguration.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Virtio Console Device
+ @discussion
+    The device creates a console which enables communication between the host and the guest through the Virtio interface.
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZVirtioConsoleDeviceConfiguration : VZSerialPortConfiguration
+
+- (instancetype)init;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioEntropyDeviceConfiguration.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioEntropyDeviceConfiguration.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioEntropyDeviceConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioEntropyDeviceConfiguration.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,23 @@
+//
+//  VZVirtioEntropyDeviceConfiguration.h
+//  Virtualization
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZEntropyDeviceConfiguration.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Virtio Entropy Device
+ @discussion The device exposes a source of entropy for the guest's random number generator.
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZVirtioEntropyDeviceConfiguration : VZEntropyDeviceConfiguration
+
+- (instancetype)init;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioNetworkDeviceConfiguration.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioNetworkDeviceConfiguration.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioNetworkDeviceConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioNetworkDeviceConfiguration.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,28 @@
+//
+//  VZVirtioNetworkDeviceConfiguration.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZNetworkDeviceConfiguration.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Configuration of a paravirtualized network device of type Virtio Network Device.
+ @discussion
+    The communication channel used on the host is defined through the attachment. It is set with the VZNetworkDeviceConfiguration.attachment property.
+
+    The configuration is only valid with valid MACAddress and attachment.
+
+ @see VZVirtualMachineConfiguration.networkDevices
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZVirtioNetworkDeviceConfiguration : VZNetworkDeviceConfiguration
+
+- (instancetype)init;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketConnection.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketConnection.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketConnection.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketConnection.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,49 @@
+//
+//  VZVirtioSocketConnection.h
+//  Virtualization
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract The VZVirtioSocketConnection object represents a Virtio socket device's connection.
+ @discussion The connection encompasses a source port, destination port, and an associated file descriptor.
+ @see VZVirtioSocketDevice
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZVirtioSocketConnection : NSObject
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ @abstract The destination port number of the connection.
+ */
+@property (readonly) uint32_t destinationPort;
+
+/*!
+ @abstract The source port number of the connection.
+ */
+@property (readonly) uint32_t sourcePort;
+
+/*!
+ @abstract The file descriptor associated with the socket.
+ @discussion
+    Data is sent by writing to the file descriptor.
+    Data is received by reading from the file descriptor.
+    A file descriptor of -1 indicates a closed connection.
+ */
+@property (readonly) int fileDescriptor;
+
+/*!
+ @abstract Close the file descriptor that's associated with the socket.
+ */
+- (void)close;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketDevice.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,57 @@
+//
+//  VZVirtioSocketDevice.h
+//  Virtualization
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZSocketDevice.h>
+#import <Virtualization/VZVirtioSocketListener.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Virtio Socket Device
+ @discussion
+    This is a paravirtualized socket device which facilitates data transfer between the guest and the host without using Ethernet or IP protocols.
+    This device is created through instantiating a VZVirtioSocketDeviceConfiguration in a VZVirtualMachineConfiguration and is available in the VZVirtualMachine.socketDevices property.
+ @see VZVirtioSocketDeviceConfiguration
+ @see VZVirtioSocketDeviceConnection
+ @see VZVirtioSocketDeviceListener
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZVirtioSocketDevice : VZSocketDevice
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ @abstract Sets a listener at a specified port.
+ @discussion
+    There is only one listener per port, any existing listener will be removed, and the specified listener here will be set instead.
+    The same listener can be registered on multiple ports.
+    The listener's delegate will be called whenever the guest connects to that port.
+ @param listener The VZVirtioSocketListener object to be set.
+ @param port The port number to set the listener at.
+ */
+- (void)setSocketListener:(VZVirtioSocketListener *)listener forPort:(uint32_t)port;
+
+/*!
+ @abstract Removes the listener at a specfied port.
+ @discussion Does nothing if the port had no listener.
+ @param port The port number at which the listener is to be removed.
+ */
+- (void)removeSocketListenerForPort:(uint32_t)port;
+
+/*!
+ @abstract Connects to a specified port.
+ @discussion Does nothing if the guest does not listen on that port.
+ @param port The port number to connect to.
+ @param completionHandler Block called after the connection has been successfully established or on error.
+    The error parameter passed to the block is nil if the connection was successful.
+ */
+- (void)connectToPort:(uint32_t)port completionHandler:(void (^)(VZVirtioSocketConnection * _Nullable connection, NSError * _Nullable error))completionHandler NS_REFINED_FOR_SWIFT;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketDeviceConfiguration.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketDeviceConfiguration.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketDeviceConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketDeviceConfiguration.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,27 @@
+//
+//  VZVirtioSocketDeviceConfiguration.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZSocketDeviceConfiguration.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Configuration of the Virtio socket device
+ @discussion
+    This configuration creates a Virtio socket device for the guest which communicates with the host through the Virtio interface.
+
+    Only one Virtio socket device can be used per virtual machine.
+ @see VZVirtioSocketDevice
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZVirtioSocketDeviceConfiguration : VZSocketDeviceConfiguration
+
+- (instancetype)init;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketListener.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketListener.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketListener.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioSocketListener.h	2020-07-17 06:23:32.000000000 -0400
@@ -0,0 +1,56 @@
+//
+//  VZVirtioSocketListener.h
+//  Virtualization
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class VZVirtioSocketConnection, VZVirtioSocketDevice;
+@protocol VZVirtioSocketListenerDelegate;
+
+/*!
+ @abstract The VZVirtioSocketListener object represents a listener for the Virtio socket device.
+ @discussion
+    The listener encompasses a VZVirtioSocketListenerDelegate object.
+    VZVirtioSocketListener is used with VZVirtioSocketDevice to listen to a particular port.
+    The delegate is used when a guest connects to a port associated with the listener.
+ @see VZVirtioSocketDevice
+ @see VZVirtioSocketListenerDelegate
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZVirtioSocketListener : NSObject
+
+/*!
+ @abstract Pointer to a delagate object for the listener.
+ */
+@property (readwrite, weak) id <VZVirtioSocketListenerDelegate> delegate;
+
+@end
+
+/*!
+ @abstract Delegate object for VZVirtioSocketListener.
+ @discussion
+    A class conforming to VZVirtioSocketListenerDelegate protocol can provide a method establish a new connection to the socket.
+ @see VZVirtioSocketDevice
+ @see VZVirtioSocketListener
+ @see VZVirtioSocketConnection
+ */
+@protocol VZVirtioSocketListenerDelegate <NSObject>
+@optional
+
+/*!
+ @abstract Invoked when the Virtio socket device is accepting a new connection.
+ @param listener The listener invoking the delegate method.
+ @param connection The new connection to be established.
+ @param socketDevice The Virtio socket device with which the new connection is to be established.
+ @return YES if the connection should be established, NO otherwise.
+ */
+- (BOOL)listener:(VZVirtioSocketListener *)listener shouldAcceptNewConnection:(VZVirtioSocketConnection *)connection fromSocketDevice:(VZVirtioSocketDevice *)socketDevice;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioTraditionalMemoryBalloonDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioTraditionalMemoryBalloonDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioTraditionalMemoryBalloonDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioTraditionalMemoryBalloonDevice.h	2020-07-17 06:23:34.000000000 -0400
@@ -0,0 +1,60 @@
+//
+//  VZVirtioTraditionalMemoryBalloonDevice.h
+//  Virtualization
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZMemoryBalloonDevice.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Virtio Traditional Memory Balloon Device
+ @discussion
+    This is a primitive device for managing guest memory.
+    This device enables memory transfer between the host and the guest as specified by the Virtio specification, which allows the guest to adapt changes
+    in allowance of underlying physical memory.
+
+    To request a memory balloon device operation for the memory transfer, write the targeted memory size for the virtual machine to the targetVirtualMachineMemorySize property.
+    When the value written to targetVirtualMachineMemorySize is less than the current value, memory will be taken away from the guest and given to the host by the amount
+    determined by the difference between those two values. Similarly, when the value written to targetVirtualMachineMemorySize is greater than the current value, memory will be
+    given back to the guest by the amount determined by the difference between those two values.
+
+    Note that any changes to targetVirtualMachineMemorySize is a request to trigger a memory balloon operation. The actual changes in memory only happen after the guest operating
+    system handles the request, if at all.
+
+    The targetVirtualMachineMemorySize property is initialized to VZVirtualMachineConfiguration.memorySize. The acceptable values for the targetVirtualMachineMemorySize
+    property range from VZVirtualMachineConfiguration.minimumAllowedMemorySize to VZVirtualMachineConfiguration.memorySize, and must be a multiple of 1 megabyte
+    (1024 * 1024 bytes). If those constraints aren't satisfied, targetVirtualMachineMemorySize will be rounded down to the nearest multiple of megabyte, clamped to
+    VZVirtualMachineConfiguration.minimumAllowedMemorySize and VZVirtualMachineConfiguration.memorySize respectively.
+
+    For optimal performance, it is strongly recommended to perform a memory compaction operation in the guest (e.g. echo 1 > /proc/sys/vm/compact_memory) before invoking the device.
+    This helps to minimize memory fragmentation in order for the memory allocation/deallocation process to be more effective.
+
+    This device is created through instantiating a VZVirtioTraditionalMemoryBalloonDeviceConfiguration in a VZVirtualMachineConfiguration and is available in the
+    VZVirtualMachine.memoryBalloonDevices property.
+ @see VZVirtioTraditionalMemoryBalloonDeviceConfiguration
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZVirtioTraditionalMemoryBalloonDevice : VZMemoryBalloonDevice
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ @abstract Target memory size for the virtual machine in bytes.
+ @discussion
+    The targetVirtualMachineMemorySize must be a multiple of a 1 megabyte (1024 * 1024 bytes) between VZVirtualMachineConfiguration.minimumAllowedMemorySize
+    and VZVirtualMachineConfiguration.memorySize. If those constraints aren't satisfied, targetVirtualMachineMemorySize will be rounded down to the nearest multiple of
+    megabyte, clamped to VZVirtualMachineConfiguration.minimumAllowedMemorySize and VZVirtualMachineConfiguration.memorySize respectively.
+
+    The targetVMMemorySize represents the amount of physical memory to be made available to the guest.
+ @see VZVirtualMachineConfiguration.minimumAllowedMemorySize
+ @see VZVirtualMachineConfiguration.memorySize
+ */
+@property (readwrite) unsigned long long targetVirtualMachineMemorySize;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioTraditionalMemoryBalloonDeviceConfiguration.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioTraditionalMemoryBalloonDeviceConfiguration.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioTraditionalMemoryBalloonDeviceConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtioTraditionalMemoryBalloonDeviceConfiguration.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,26 @@
+//
+//  VZVirtioTraditionalMemoryBalloonDeviceConfiguration.h
+//  Virtualization
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZMemoryBalloonDeviceConfiguration.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Configuration of the Virtio traditional memory balloon device.
+ @discussion
+    This configuration creates a Virtio traditional memory balloon device which allows for managing guest memory.
+    Only one Virtio traditional memory balloon device can be used per virtual machine.
+ @see VZVirtioTraditionalMemoryBalloonDevice
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZVirtioTraditionalMemoryBalloonDeviceConfiguration : VZMemoryBalloonDeviceConfiguration
+
+- (instancetype)init;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachine.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachine.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachine.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachine.h	2020-07-17 06:23:33.000000000 -0400
@@ -0,0 +1,176 @@
+//
+//  VZVirtualMachine.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+#import <Virtualization/VZMemoryBalloonDevice.h>
+#import <Virtualization/VZVirtualMachineConfiguration.h>
+#import <Virtualization/VZSocketDevice.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol VZVirtualMachineDelegate;
+
+/*!
+ @abstract Execution state of the virtual machine.
+*/
+typedef NS_ENUM(NSInteger, VZVirtualMachineState) {
+    /*! Initial state before the virtual machine is started. */
+    VZVirtualMachineStateStopped,
+
+    /*! Running virtual machine. */
+    VZVirtualMachineStateRunning,
+
+    /*! A started virtual machine is paused. This state can only be transitioned from VZVirtualMachineStatePausing. */
+    VZVirtualMachineStatePaused,
+
+    /*! The virtual machine has encountered an internal error. */
+    VZVirtualMachineStateError,
+
+    /*! The virtual machine is configuring the hardware and starting. */
+    VZVirtualMachineStateStarting,
+
+    /*! The virtual machine is being paused. This is the intermediate state between VZVirtualMachineStateRunning and VZVirtualMachineStatePaused. */
+    VZVirtualMachineStatePausing,
+
+    /*! The virtual machine is being resumed. This is the intermediate state between VZVirtualMachineStatePaused and VZVirtualMachineStateRunning. */
+    VZVirtualMachineStateResuming,
+} NS_SWIFT_NAME(VZVirtualMachine.State) API_AVAILABLE(macos(11.0));
+
+/*!
+ @abstract VZVirtualMachine represents the entire state of a single virtual machine.
+ @discussion
+    A Virtual Machine is the emulation of a complete hardware machine of the same architecture as the real hardware machine.
+    When executing the Virtual Machine, the Virtualization framework uses certain hardware resources and emulates others to provide isolation
+    and great performance.
+
+    The definition of a virtual machine starts with its configuration. This is done by setting up a VZVirtualMachineConfiguration object.
+    Once configured, the virtual machine can be started with [VZVirtualMachine startWithCompletionHandler:].
+
+    Creating a virtual machine using the Virtualization framework requires the app to have the "com.security.virtualization" entitlement.
+ @seealso VZVirtualMachineConfiguration
+*/
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZVirtualMachine : NSObject
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ @abstract Initialize the virtual machine.
+ @discussion
+    This initializer uses the main queue to operate the virtual machine. Every call must be done on the main queue and the callbacks are invoked
+    on the main queue.
+ @param configuration The configuration of the virtual machine.
+    The configuration must be valid. Validation can be performed at runtime with [VZVirtualMachineConfiguration validateWithError:].
+    The configuration is copied by the initializer.
+ */
+- (instancetype)initWithConfiguration:(VZVirtualMachineConfiguration *)configuration;
+
+/*!
+ @abstract Initialize the virtual machine.
+ @param configuration The configuration of the virtual machine.
+    The configuration must be valid. Validation can be performed at runtime with [VZVirtualMachineConfiguration validateWithError:].
+    The configuration is copied by the initializer.
+ @param queue The serial queue on which the virtual machine operates.
+    Every operation on the virtual machine must be done on that queue. The callbacks and delegate methods are invoked on that queue.
+    If the queue is not serial, the behavior is undefined.
+ */
+- (instancetype)initWithConfiguration:(VZVirtualMachineConfiguration *)configuration queue:(dispatch_queue_t)queue NS_DESIGNATED_INITIALIZER;
+
+/*!
+ @abstract Indicate whether or not virtualization is available.
+ @discussion
+    If virtualization is unavailable, no VZVirtualMachineConfiguration will validate.
+    The validation error of the VZVirtualMachineConfiguration provides more information about why virtualization is unavailable.
+ */
+@property (class, readonly, getter=isSupported) BOOL supported;
+
+/*! @abstract Execution state of the virtual machine. */
+@property (readonly) VZVirtualMachineState state;
+
+/*! @abstract The virtual machine delegate. */
+@property (nullable, weak) id <VZVirtualMachineDelegate> delegate;
+
+/*!
+ @abstract Return true if the machine is in a state that can be started.
+ @see -[VZVirtualMachine startWithCompletionHandler:].
+ @see -[VZVirtualMachine state]
+ */
+@property (readonly) BOOL canStart;
+
+/*!
+ @abstract Return true if the machine is in a state that can be paused.
+ @see -[VZVirtualMachine pauseWithCompletionHandler:]
+ @see -[VZVirtualMachine state]
+ */
+@property (readonly) BOOL canPause;
+
+/*!
+ @abstract Return true if the machine is in a state that can be resumed.
+ @see -[VZVirtualMachine resumeWithCompletionHandler:]
+ @see -[VZVirtualMachine state]
+ */
+@property (readonly) BOOL canResume;
+
+/*!
+ @abstract Returns whether the machine is in a state where the guest can be asked to stop.
+ @see -[VZVirtualMachine requestStopWithError:]
+ @see -[VZVirtualMachine state]
+ */
+@property (readonly) BOOL canRequestStop;
+
+/*!
+ @abstract Return the list of memory balloon devices configured on this virtual machine. Return an empty array if no memory balloon device is configured.
+ @see VZVirtioTraditionalMemoryBalloonDeviceConfiguration
+ @see VZVirtualMachineConfiguration
+ */
+@property (readonly, copy) NSArray<VZMemoryBalloonDevice *> *memoryBalloonDevices;
+
+/*!
+ @abstract Return the list of socket devices configured on this virtual machine. Return an empty array if no socket device is configured.
+ @see VZVirtioSocketDeviceConfiguration
+ @see VZVirtualMachineConfiguration
+ */
+@property (readonly, copy) NSArray<VZSocketDevice *> *socketDevices;
+
+/*!
+ @abstract Start a virtual machine.
+ @discussion
+    Start a virtual machine that is in either Stopped or Error state.
+ @param completionHandler Block called after the virtual machine has been successfully started or on error.
+    The error parameter passed to the block is null if the start was successful.
+ */
+- (void)startWithCompletionHandler:(void (^)(NSError * _Nullable errorOrNil))completionHandler NS_REFINED_FOR_SWIFT;
+
+/*!
+ @abstract Pause a virtual machine.
+ @discussion
+    Pause a virtual machine that is in Running state.
+ @param completionHandler Block called after the virtual machine has been successfully paused or on error.
+    The error parameter passed to the block is null if the start was successful.
+ */
+- (void)pauseWithCompletionHandler:(void (^)(NSError * _Nullable errorOrNil))completionHandler NS_REFINED_FOR_SWIFT;
+
+/*!
+ @abstract Resume a virtual machine.
+ @discussion
+    Resume a virtual machine that is in the Paused state.
+ @param completionHandler Block called after the virtual machine has been successfully resumed or on error.
+    The error parameter passed to the block is null if the resumption was successful.
+ */
+- (void)resumeWithCompletionHandler:(void (^)(NSError * _Nullable errorOrNil))completionHandler NS_REFINED_FOR_SWIFT;
+
+/*!
+ @abstract Request that the guest turns itself off.
+ @param error If not nil, assigned with the error if the request failed.
+ @return YES if the request was made successfully.
+ */
+- (BOOL)requestStopWithError:(NSError * _Nullable *)error;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineConfiguration.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineConfiguration.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineConfiguration.h	2020-07-17 06:23:32.000000000 -0400
@@ -0,0 +1,154 @@
+//
+//  VZVirtualMachineConfiguration.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZDefines.h>
+#import <Virtualization/VZBootLoader.h>
+#import <Virtualization/VZEntropyDeviceConfiguration.h>
+#import <Virtualization/VZMemoryBalloonDeviceConfiguration.h>
+#import <Virtualization/VZNetworkDeviceConfiguration.h>
+#import <Virtualization/VZSerialPortConfiguration.h>
+#import <Virtualization/VZSocketDeviceConfiguration.h>
+#import <Virtualization/VZStorageDeviceConfiguration.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @abstract Virtual machine configuration.
+ @discussion
+    VZVirtualMachineConfiguration defines the configuration of a VZVirtualMachine.
+
+    The following properties must be configured before creating a virtual machine:
+    - guestType
+    - bootLoader
+
+    The configuration of devices is often done in two parts:
+    - Device configuration
+    - Device attachment
+
+    The device configuration defines the characteristics of the emulated hardware device.
+    For example, for a network device, the device configuration defines the type of network adapter present
+    in the virtual machine and its MAC address.
+
+    The device attachment defines the host machine's resources that are exposed by the virtual device.
+    For example, for a network device, the device attachment can be virtual network interface with a NAT
+    to the real network.
+
+    Creating a virtual machine using the Virtualization framework requires the app to have the "com.security.virtualization" entitlement.
+    A VZVirtualMachineConfiguration is considered invalid if the application does not have the entitlement.
+
+ @see VZVirtualMachine
+ */
+VZ_EXPORT API_AVAILABLE(macos(11.0))
+@interface VZVirtualMachineConfiguration : NSObject <NSCopying>
+
+/*!
+ @abstract Boot loader used when the virtual machine starts.
+ @see VZLinuxBootLoader
+ */
+@property (nullable, strong) VZBootLoader *bootLoader;
+
+/*!
+ @abstract Virtual machine memory size in bytes.
+ @discussion
+    The memory size must be a multiple of a 1 megabyte (1024 * 1024 bytes) between VZVirtualMachineConfiguration.minimumAllowedMemorySize
+    and VZVirtualMachineConfiguration.maximumAllowedMemorySize.
+
+    The memorySize represents the total physical memory seen by a guest OS running in the virtual machine.
+    Not all memory is allocated on start, the virtual machine allocates memory on demand.
+ @see VZVirtualMachineConfiguration.minimumAllowedMemorySize
+ @see VZVirtualMachineConfiguration.maximumAllowedMemorySize
+ */
+@property (readwrite) unsigned long long memorySize;
+
+/*!
+ @abstract Number of CPUs.
+ @discussion
+    The number of CPUs must be a value between VZVirtualMachineConfiguration.minimumAllowedCPUCount
+    and VZVirtualMachineConfiguration.maximumAllowedCPUCount.
+
+ @see VZVirtualMachineConfiguration.minimumAllowedCPUCount
+ @see VZVirtualMachineConfiguration.maximumAllowedCPUCount
+ */
+@property (readwrite) NSUInteger CPUCount;
+
+/*!
+ @abstract List of entropy devices. Empty by default.
+ @see VZVirtioEntropyDeviceConfiguration
+*/
+@property (readwrite, copy) NSArray<VZEntropyDeviceConfiguration *> *entropyDevices;
+
+/*!
+ @abstract List of memory balloon devices. Empty by default.
+ @see VZVirtioTraditionalMemoryBalloonDeviceConfiguration
+*/
+@property (readwrite, copy) NSArray<VZMemoryBalloonDeviceConfiguration *> *memoryBalloonDevices;
+
+/*!
+ @abstract List of network adapters. Empty by default.
+ @see VZVirtioNetworkDeviceConfiguration
+ */
+@property (readwrite, copy) NSArray<VZNetworkDeviceConfiguration *> *networkDevices;
+
+/*!
+ @abstract List of serial ports. Empty by default.
+ @see VZVirtioConsoleDeviceConfiguration
+ */
+@property (readwrite, copy) NSArray<VZSerialPortConfiguration *> *serialPorts;
+
+/*!
+ @abstract List of socket devices. Empty by default.
+ @see VZVirtioSocketDeviceConfiguration
+ */
+@property (readwrite, copy) NSArray<VZSocketDeviceConfiguration *> *socketDevices;
+
+/*!
+ @abstract List of disk devices. Empty by default.
+ @see VZVirtioBlockDeviceConfiguration
+ */
+@property (readwrite, copy) NSArray<VZStorageDeviceConfiguration *> *storageDevices;
+
+@end
+
+/*!
+ @abstract Virtual machine configuration runtime validation.
+ */
+@interface VZVirtualMachineConfiguration (VZVirtualMachineConfigurationValidation)
+
+/*!
+ @abstract Validate the configuration.
+ @param error If not nil, assigned with the validation error if the validation failed.
+ @return YES if the configuration is valid.
+ */
+- (BOOL)validateWithError:(NSError * _Nullable *)error;
+
+/*!
+ @abstract: Minimum amount of memory required by virtual machines.
+ @see VZVirtualMachineConfiguration.memorySize
+ */
+@property (class, readonly) unsigned long long minimumAllowedMemorySize;
+
+/*!
+ @abstract: Maximum amount of memory allowed for a virtual machine.
+ @see VZVirtualMachineConfiguration.memorySize
+ */
+@property (class, readonly) unsigned long long maximumAllowedMemorySize;
+
+/*!
+ @abstract: Minimum number of CPUs for a virtual machine.
+ @see VZVirtualMachineConfiguration.CPUCount
+ */
+@property (class, readonly) NSUInteger minimumAllowedCPUCount;
+
+/*!
+ @abstract: Maximum number of CPUs for a virtual machine.
+ @see VZVirtualMachineConfiguration.CPUCount
+ */
+@property (class, readonly) NSUInteger maximumAllowedCPUCount;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineDelegate.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineDelegate.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineDelegate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/VZVirtualMachineDelegate.h	2020-07-17 02:24:47.000000000 -0400
@@ -0,0 +1,34 @@
+//
+//  VZVirtualMachineDelegate.h
+//  Virtualization
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZVirtualMachine.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @abstract A class conforming to the VZVirtualMachineDelegate protocol can provide
+ methods for tracking the virtual machine state.
+ */
+@protocol VZVirtualMachineDelegate <NSObject>
+
+@optional
+
+/*!
+ @abstract Invoked when a guest has stopped the virtual machine.
+ @param virtualMachine The virtual machine invoking the delegate method.
+ */
+- (void)guestDidStopVirtualMachine:(VZVirtualMachine *)virtualMachine;
+
+/*!
+ @abstract Invoked when a virtual machine is stopped due to an error.
+ @param virtualMachine The virtual machine invoking the delegate method.
+ @param error The error.
+ */
+- (void)virtualMachine:(VZVirtualMachine *)virtualMachine didStopWithError:(NSError *)error;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Headers/Virtualization.h	2020-07-17 02:24:47.000000000 -0400
@@ -0,0 +1,41 @@
+//
+//  Virtualization.h
+//  Virtualization
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Virtualization/VZBridgedNetworkDeviceAttachment.h>
+#import <Virtualization/VZBridgedNetworkInterface.h>
+#import <Virtualization/VZDefines.h>
+#import <Virtualization/VZDiskImageStorageDeviceAttachment.h>
+#import <Virtualization/VZEntropyDeviceConfiguration.h>
+#import <Virtualization/VZError.h>
+#import <Virtualization/VZFileHandleNetworkDeviceAttachment.h>
+#import <Virtualization/VZFileHandleSerialPortAttachment.h>
+#import <Virtualization/VZFileSerialPortAttachment.h>
+#import <Virtualization/VZLinuxBootLoader.h>
+#import <Virtualization/VZMACAddress.h>
+#import <Virtualization/VZMemoryBalloonDevice.h>
+#import <Virtualization/VZMemoryBalloonDeviceConfiguration.h>
+#import <Virtualization/VZNATNetworkDeviceAttachment.h>
+#import <Virtualization/VZNetworkDeviceAttachment.h>
+#import <Virtualization/VZNetworkDeviceConfiguration.h>
+#import <Virtualization/VZSerialPortConfiguration.h>
+#import <Virtualization/VZSocketDevice.h>
+#import <Virtualization/VZSocketDeviceConfiguration.h>
+#import <Virtualization/VZStorageDeviceAttachment.h>
+#import <Virtualization/VZStorageDeviceConfiguration.h>
+#import <Virtualization/VZVirtioBlockDeviceConfiguration.h>
+#import <Virtualization/VZVirtioConsoleDeviceConfiguration.h>
+#import <Virtualization/VZVirtioEntropyDeviceConfiguration.h>
+#import <Virtualization/VZVirtioNetworkDeviceConfiguration.h>
+#import <Virtualization/VZVirtioSocketConnection.h>
+#import <Virtualization/VZVirtioSocketDevice.h>
+#import <Virtualization/VZVirtioSocketDeviceConfiguration.h>
+#import <Virtualization/VZVirtioSocketListener.h>
+#import <Virtualization/VZVirtioTraditionalMemoryBalloonDevice.h>
+#import <Virtualization/VZVirtioTraditionalMemoryBalloonDeviceConfiguration.h>
+#import <Virtualization/VZVirtualMachine.h>
+#import <Virtualization/VZVirtualMachineConfiguration.h>
+#import <Virtualization/VZVirtualMachineDelegate.h>

```