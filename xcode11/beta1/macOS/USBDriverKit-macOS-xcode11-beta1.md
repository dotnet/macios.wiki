#USBDriverKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/AppleUSBDefinitions.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/AppleUSBDefinitions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/AppleUSBDefinitions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/AppleUSBDefinitions.h	2019-05-24 21:15:01.000000000 -0400
@@ -0,0 +1,1194 @@
+/*
+ * Copyright (c) 1998-2019 Apple Inc. All rights reserved.
+ *
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
+ *
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. The rights granted to you under the License
+ * may not be used to create, or enable the creation or redistribution of,
+ * unlawful or unlicensed copies of an Apple operating system, or to
+ * circumvent, violate, or enable the circumvention or violation of, any
+ * terms of an Apple operating system software license agreement.
+ *
+ * Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this file.
+ *
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ *
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
+ */
+
+#ifndef AppleUSBCommon_AppleUSBDefinitions_h
+#define AppleUSBCommon_AppleUSBDefinitions_h
+
+#include <TargetConditionals.h>
+#if TARGET_OS_DRIVERKIT
+#include <stdint.h>
+#include <stddef.h>
+#include <sys/_types/_uuid_t.h>
+#include <DriverKit/IOTypes.h>
+#include <DriverKit/IOLib.h>
+#else
+#include <IOKit/IOTypes.h>
+#include <libkern/OSByteOrder.h>
+#endif
+
+#ifndef IOUSBBit
+#define IOUSBBit(bit)                     ((uint32_t)(1) << bit)
+#endif
+
+#ifndef IOUSBBitRange
+#define IOUSBBitRange(start, end)         (~(((uint32_t)(1) << start) - 1) & (((uint32_t)(1) << end) | (((uint32_t)(1) << end) - 1)))
+#endif
+
+#ifndef IOUSBBitRange64
+#define IOUSBBitRange64(start, end)       (~(((uint64_t)(1) << start) - 1) & (((uint64_t)(1) << end) | (((uint64_t)(1) << end) - 1)))
+#endif
+
+#ifndef IOUSBBitRangePhase
+#define IOUSBBitRangePhase(start, end)    (start)
+#endif
+
+#ifndef USBToHost16
+#define USBToHost16 OSSwapLittleToHostInt16
+#endif
+
+#ifndef HostToUSB16
+#define HostToUSB16 OSSwapHostToLittleInt16
+#endif
+
+#ifndef USBToHost32
+#define USBToHost32 OSSwapLittleToHostInt32
+#endif
+
+#ifndef HostToUSB32
+#define HostToUSB32 OSSwapHostToLittleInt32
+#endif
+
+#ifndef USBToHost64
+#define USBToHost64 OSSwapLittleToHostInt64
+#endif
+
+#ifndef HostToUSB64
+#define HostToUSB64 OSSwapHostToLittleInt64
+#endif
+
+#define kIOUSB30Bitrate5Gbps  ( 5 * 1000 * 1000 * 1000ULL)
+#define kIOUSB30Bitrate10Gbps (10 * 1000 * 1000 * 1000ULL)
+
+/*!
+ * @enum       kIOUSBAppleVendorID
+ * @discussion Apple's vendor ID, assigned by the USB-IF
+ */
+enum
+{
+    kIOUSBAppleVendorID = 0x05AC
+};
+
+#pragma mark Descriptor definitions
+
+/*!
+ * @enum  tIOUSBDescriptorType
+ * @brief Descriptor types defined by USB 2.0 Table 9-5 and USB 3.0 Table 9-6
+ */
+enum tIOUSBDescriptorType
+{
+    kIOUSBDescriptorTypeDevice                                     = 1,
+    kIOUSBDescriptorTypeConfiguration                              = 2,
+    kIOUSBDescriptorTypeString                                     = 3,
+    kIOUSBDescriptorTypeInterface                                  = 4,
+    kIOUSBDescriptorTypeEndpoint                                   = 5,
+    kIOUSBDescriptorTypeDeviceQualifier                            = 6,
+    kIOUSBDescriptorTypeOtherSpeedConfiguration                    = 7,
+    kIOUSBDescriptorTypeInterfacePower                             = 8,
+    kIOUSBDescriptorTypeOTG                                        = 9,
+    kIOUSBDescriptorTypeDebug                                      = 10,
+    kIOUSBDescriptorTypeInterfaceAssociation                       = 11,
+    kIOUSBDescriptorTypeBOS                                        = 15,
+    kIOUSBDescriptorTypeDeviceCapability                           = 16,
+    kIOUSBDecriptorTypeHID                                         = 33,
+    kIOUSBDecriptorTypeReport                                      = 34,
+    kIOUSBDescriptorTypePhysical                                   = 35,
+    kIOUSBDescriptorTypeHub                                        = 41,
+    kIOUSBDescriptorTypeSuperSpeedHub                              = 42,
+    kIOUSBDescriptorTypeSuperSpeedUSBEndpointCompanion             = 48,
+    kIOUSBDescriptorTypeSuperSpeedPlusIsochronousEndpointCompanion = 49
+};
+
+typedef enum tIOUSBDescriptorType tIOUSBDescriptorType;
+
+/*!
+ * @enum        tIOUSBDescriptorSize
+ * @brief       Size in bytes for descriptor structures
+ */
+enum tIOUSBDescriptorSize
+{
+    kIOUSBDescriptorHeaderSize                                     = 2,
+    kIOUSBDescriptorSizeDevice                                     = 18,
+    kIOUSBDescriptorSizeConfiguration                              = 9,
+    kIOUSBDescriptorSizeInterface                                  = 9,
+    kIOUSBDescriptorSizeEndpoint                                   = 7,
+    kIOUSBDescriptorSizeStringMinimum                              = kIOUSBDescriptorHeaderSize,
+    kIOUSBDescriptorSizeStringMaximum                              = 255,
+    kIOUSBDescriptorSizeDeviceQualifier                            = 10,
+    kIOUSBDescriptorSizeInterfaceAssociation                       = 8,
+    kIOUSBDescriptorSizeBOS                                        = 5,
+    kIOUSBDescriptorSizeDeviceCapability                           = 3,
+    kIOUSBDescriptorSizeUSB20ExtensionCapability                   = 7,
+    kIOUSBDescriptorSizeSuperSpeedUSBDeviceCapability              = 10,
+    kIOUSBDescriptorSizeContainerIDCapability                      = 20,
+    kIOUSBDescriptorSizeHubMinimum                                 = 9,
+    kIOUSBDescriptorSizeHubMaximum                                 = 21,
+    kIOUSBDescriptorSizeSuperSpeedHub                              = 12,
+    kIOUSBDescriptorSizeSuperSpeedUSBEndpointCompanion             = 6,
+    kIOUSBDescriptorSizeSuperSpeedPlusIsochronousEndpointCompanion = 8,
+    kIOUSBDescriptorSizeBillboardDeviceMinimum                     = 44,
+    kIOUSBDescriptorSizeBillboardDeviceMaximum                     = 256,
+    kIOUSBDescriptorSizePlatformECIDCapability                     = 28,
+    kIOUSBDescriptorSizePlatformCapability                         = 20
+};
+
+typedef enum tIOUSBDescriptorSize tIOUSBDescriptorSize;
+
+/*!
+ * @struct      IOUSBDescriptorHeader
+ * @brief       Base descriptor defined by USB 2.0 9.5
+ * @discussion  IOUSBDescriptorDefinitions declares structs to represent a variety of USB standard
+ *              descriptors.
+ */
+struct IOUSBDescriptorHeader
+{
+    uint8_t bLength;
+    uint8_t bDescriptorType;
+} __attribute__((packed));
+
+typedef struct IOUSBDescriptorHeader IOUSBDescriptorHeader;
+
+/*!
+ * @brief       Base descriptor defined by USB 2.0 9.5
+ * @discussion  Used to represent generic descriptor definitions
+ */
+typedef IOUSBDescriptorHeader IOUSBDescriptor;
+
+/*!
+ * @typedef    IOUSBDeviceDescriptor
+ * @discussion Descriptor for a USB Device.
+ *             See the USB Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ */
+struct IOUSBDeviceDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint16_t bcdUSB;
+    uint8_t  bDeviceClass;
+    uint8_t  bDeviceSubClass;
+    uint8_t  bDeviceProtocol;
+    uint8_t  bMaxPacketSize0;
+    uint16_t idVendor;
+    uint16_t idProduct;
+    uint16_t bcdDevice;
+    uint8_t  iManufacturer;
+    uint8_t  iProduct;
+    uint8_t  iSerialNumber;
+    uint8_t  bNumConfigurations;
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceDescriptor IOUSBDeviceDescriptor;
+
+/*!
+ * @typedef    IOUSBDeviceQualifierDescriptor
+ * @discussion USB Device Qualifier Descriptor.
+ *             See the USB Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ *             USB 2.0 9.6.2: Device Qualifier
+ */
+struct IOUSBDeviceQualifierDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint16_t bcdUSB;
+    uint8_t  bDeviceClass;
+    uint8_t  bDeviceSubClass;
+    uint8_t  bDeviceProtocol;
+    uint8_t  bMaxPacketSize0;
+    uint8_t  bNumConfigurations;
+    uint8_t  bReserved;
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceQualifierDescriptor IOUSBDeviceQualifierDescriptor;
+
+/*!
+ * @typedef    IOUSBConfigurationDescHeader
+ * @discussion Header of a IOUSBConfigurationDescriptor.  Used to get the total length of the descriptor.
+ *             USB 2.0 9.6.3: Configuration
+ */
+struct IOUSBConfigurationDescHeader
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint16_t wTotalLength;
+} __attribute__((packed));
+
+typedef struct IOUSBConfigurationDescHeader IOUSBConfigurationDescHeader;
+
+/*!
+ * @typedef    IOUSBConfigurationDescriptor
+ * @discussion Standard USB Configuration Descriptor.  It is variable length, so this only specifies
+ *             the known fields.  We use the wTotalLength field to read the whole descriptor.
+ *             See the USB Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ *             USB 2.0 9.6.3: Configuration
+ */
+struct IOUSBConfigurationDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint16_t wTotalLength;
+    uint8_t  bNumInterfaces;
+    uint8_t  bConfigurationValue;
+    uint8_t  iConfiguration;
+    uint8_t  bmAttributes;
+    uint8_t  MaxPower;
+} __attribute__((packed));
+
+typedef struct IOUSBConfigurationDescriptor IOUSBConfigurationDescriptor;
+
+
+enum
+{
+    kIOUSBConfigurationDescriptorAttributeRemoteWakeCapable = IOUSBBit(5),
+    kIOUSBConfigurationDescriptorAttributeSelfPowered       = IOUSBBit(6)
+};
+
+
+/*!
+ * @typedef    IOUSBInterfaceDescriptor
+ * @discussion Descriptor for a USB Interface.  See the USB Specification at
+ *             <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ *             USB 2.0 9.6.5: Interface
+ */
+struct IOUSBInterfaceDescriptor
+{
+    uint8_t bLength;
+    uint8_t bDescriptorType;
+    uint8_t bInterfaceNumber;
+    uint8_t bAlternateSetting;
+    uint8_t bNumEndpoints;
+    uint8_t bInterfaceClass;
+    uint8_t bInterfaceSubClass;
+    uint8_t bInterfaceProtocol;
+    uint8_t iInterface;
+} __attribute__((packed));
+
+typedef struct IOUSBInterfaceDescriptor IOUSBInterfaceDescriptor;
+
+
+/*!
+ * @typedef    IOUSBEndpointDescriptor
+ * @discussion Descriptor for a USB Endpoint.  See the USB Specification at
+ *             <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ *             USB 2.0 9.6.6: Endpoint
+ */
+struct IOUSBEndpointDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint8_t  bEndpointAddress;
+    uint8_t  bmAttributes;
+    uint16_t wMaxPacketSize;
+    uint8_t  bInterval;
+} __attribute__((packed));
+
+typedef struct IOUSBEndpointDescriptor IOUSBEndpointDescriptor;
+
+enum
+{
+    kIOUSBEndpointDescriptorNumber                  = IOUSBBitRange(0, 3),
+    kIOUSBEndpointDescriptorEndpointAddressReserved = IOUSBBitRange(4, 6),
+    kIOUSBEndpointDescriptorDirection               = IOUSBBit(7),
+    kIOUSBEndpointDescriptorDirectionPhase          = IOUSBBitRangePhase(7, 7),
+    kIOUSBEndpointDescriptorDirectionOut            = 0,
+    kIOUSBEndpointDescriptorDirectionIn             = IOUSBBit(7),
+
+    kIOUSBEndpointDescriptorTransferType                    = IOUSBBitRange(0, 1),
+    kIOUSBEndpointDescriptorTransferTypePhase               = IOUSBBitRangePhase(0, 1),
+    kIOUSBEndpointDescriptorTransferTypeControl             = (0 << IOUSBBitRangePhase(0, 1)),
+    kIOUSBEndpointDescriptorTransferTypeIsochronous         = (1 << IOUSBBitRangePhase(0, 1)),
+    kIOUSBEndpointDescriptorTransferTypeBulk                = (2 << IOUSBBitRangePhase(0, 1)),
+    kIOUSBEndpointDescriptorTransferTypeInterrupt           = (3 << IOUSBBitRangePhase(0, 1)),
+    kIOUSBEndpointDescriptorSynchronizationType             = IOUSBBitRange(2, 3),
+    kIOUSBEndpointDescriptorSynchronizationTypePhase        = IOUSBBitRangePhase(2, 3),
+    kIOUSBEndpointDescriptorSynchronizationTypeNone         = (0 << IOUSBBitRangePhase(2, 3)),
+    kIOUSBEndpointDescriptorSynchronizationTypeAsynchronous = (1 << IOUSBBitRangePhase(2, 3)),
+    kIOUSBEndpointDescriptorSynchronizationTypeAdaptive     = (2 << IOUSBBitRangePhase(2, 3)),
+    kIOUSBEndpointDescriptorSynchronizationTypeSynchronous  = (3 << IOUSBBitRangePhase(2, 3)),
+    kIOUSBEndpointDescriptorUsageType                       = IOUSBBitRange(4, 5),
+    kIOUSBEndpointDescriptorUsageTypePhase                  = IOUSBBitRangePhase(4, 5),
+    kIOUSBEndpointDescriptorUsageTypeInterruptPeriodic      = (0 << IOUSBBitRangePhase(4, 5)),
+    kIOUSBEndpointDescriptorUsageTypeInterruptNotification  = (1 << IOUSBBitRangePhase(4, 5)),
+    kIOUSBEndpointDescriptorUsageTypeInterruptReserved1     = (2 << IOUSBBitRangePhase(4, 5)),
+    kIOUSBEndpointDescriptorUsageTypeInterruptReserved2     = (3 << IOUSBBitRangePhase(4, 5)),
+    kIOUSBEndpointDescriptorUsageTypeIsocData               = (0 << IOUSBBitRangePhase(4, 5)),
+    kIOUSBEndpointDescriptorUsageTypeIsocFeedback           = (1 << IOUSBBitRangePhase(4, 5)),
+    kIOUSBEndpointDescriptorUsageTypeIsocImplicit           = (2 << IOUSBBitRangePhase(4, 5)),
+    kIOUSBEndpointDescriptorUsageTypeIsocReserved           = (3 << IOUSBBitRangePhase(4, 5)),
+
+    kIOUSBEndpointDescriptorPacketSize          = IOUSBBitRange(0, 10),
+    kIOUSBEndpointDescriptorPacketSizePhase     = IOUSBBitRangePhase(0, 10),
+    kIOUSBEndpointDescriptorPacketSizeMult      = IOUSBBitRange(11, 12),
+    kIOUSBEndpointDescriptorPacketSizeMultPhase = IOUSBBitRangePhase(11, 12),
+    kIOUSBEndpointDescriptorReserved            = IOUSBBitRange(13, 15),
+    kIOUSBEndpointDescriptorReservedPhase       = IOUSBBitRangePhase(13, 15)
+};
+
+/*!
+ * @enum        tIOUSBEndpointDirection
+ * @brief       IO Direction of an endpoint
+ * @constant    kIOUSBEndpointDirectionOut endpoint direction is host-to-device
+ * @constant    kIOUSBEndpointDirectionIn  endpoint direction is device-to-host
+ * @constant    kIOUSBEndpointDirectionUnknown the direction is unknown
+ */
+enum tIOUSBEndpointDirection
+{
+    kIOUSBEndpointDirectionOut     = (kIOUSBEndpointDescriptorDirectionOut >> kIOUSBEndpointDescriptorDirectionPhase),
+    kIOUSBEndpointDirectionIn      = (kIOUSBEndpointDescriptorDirectionIn >> kIOUSBEndpointDescriptorDirectionPhase),
+    kIOUSBEndpointDirectionUnknown = 2
+};
+
+typedef enum tIOUSBEndpointDirection tIOUSBEndpointDirection;
+
+/*!
+ * @enum        tIOUSBEndpointType
+ * @brief       Describes the type of endpoint
+ * @constant    kIOUSBEndpointTypeControl endpoint is a control endpoint
+ * @constant    kIOUSBEndpointTypeIsochronous endpoint is an isochronous endpoint
+ * @constant    kIOUSBEndpointTypeBulk is a bulk endpoint
+ * @constant    kIOUSBEndpointTypeInterrupt is an interrupt endpoint
+ */
+enum tIOUSBEndpointType
+{
+    kIOUSBEndpointTypeControl     = (kIOUSBEndpointDescriptorTransferTypeControl >> kIOUSBEndpointDescriptorTransferTypePhase),
+    kIOUSBEndpointTypeIsochronous = (kIOUSBEndpointDescriptorTransferTypeIsochronous >> kIOUSBEndpointDescriptorTransferTypePhase),
+    kIOUSBEndpointTypeBulk        = (kIOUSBEndpointDescriptorTransferTypeBulk >> kIOUSBEndpointDescriptorTransferTypePhase),
+    kIOUSBEndpointTypeInterrupt   = (kIOUSBEndpointDescriptorTransferTypeInterrupt >> kIOUSBEndpointDescriptorTransferTypePhase)
+};
+
+typedef enum tIOUSBEndpointType tIOUSBEndpointType;
+
+
+/*!
+ * @enum  tIOUSBLanguageID
+ * @brief USB Language Identifiers 1.0
+ */
+enum tIOUSBLanguageID
+{
+    kIOUSBLanguageIDEnglishUS = 0x0409
+};
+
+typedef enum tIOUSBLanguageID tIOUSBLanguageID;
+
+/*!
+ * @typedef    IOUSBStringDescriptor
+ * @discussion Descriptor for a USB Strings.  See the USB Specification at
+ *             <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ *             USB 2.0 9.6.7: String
+ */
+struct IOUSBStringDescriptor
+{
+    uint8_t bLength;
+    uint8_t bDescriptorType;
+    uint8_t bString[1];
+} __attribute__((packed));
+
+typedef struct IOUSBStringDescriptor IOUSBStringDescriptor;
+
+enum tIOUSBDeviceCapabilityType
+{
+    // USB 3.0 Table 9-13
+    kIOUSBDeviceCapabilityTypeWireless       = 1,
+    kIOUSBDeviceCapabilityTypeUSB20Extension = 2,
+    kIOUSBDeviceCapabilityTypeSuperSpeed     = 3,
+    kIOUSBDeviceCapabilityTypeContainerID    = 4,
+
+    // USB 3.1 Table 9-14
+    kIOUSBDeviceCapabilityTypePlatform             = 5,
+    kIOUSBDeviceCapabilityTypePowerDelivery        = 6,
+    kIOUSBDeviceCapabilityTypeBatteryInfo          = 7,
+    kIOUSBDeviceCapabilityTypePdConsumerPort       = 8,
+    kIOUSBDeviceCapabilityTypePdProviderPort       = 9,
+    kIOUSBDeviceCapabilityTypeSuperSpeedPlus       = 10,
+    kIOUSBDeviceCapabilityTypePrecisionMeasurement = 11,
+    kIOUSBDeviceCapabilityTypeWirelessExt          = 12,
+    kIOUSBDeviceCapabilityTypeBillboard            = 13,
+    kIOUSBDeviceCapabilityTypeBillboardAltMode     = 15
+};
+
+typedef enum tIOUSBDeviceCapabilityType tIOUSBDeviceCapabilityType;
+
+/*!
+ * @typedef    IOUSBBOSDescriptor
+ * @discussion USB BOS descriptor. See the USB Specification at
+ *             <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ *             USB 3.0 9.6.2: Binary Device Object Store (BOS)
+ */
+struct IOUSBBOSDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint16_t wTotalLength;
+    uint8_t  bNumDeviceCaps;
+} __attribute__((packed));
+
+typedef struct IOUSBBOSDescriptor IOUSBBOSDescriptor;
+
+
+/*!
+ * @typedef    IOUSBDeviceCapabilityDescriptorHeader
+ * @discussion USB BOS descriptor.  See the USB Specification at
+ *             <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ *             USB 3.0 9.6.2: Binary Device Object Store (BOS)
+ */
+struct IOUSBDeviceCapabilityDescriptorHeader
+{
+    uint8_t bLength;
+    uint8_t bDescriptorType;
+    uint8_t bDevCapabilityType;
+    uint8_t bNumDeviceCaps;
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceCapabilityDescriptorHeader IOUSBDeviceCapabilityDescriptorHeader;
+
+/*!
+ * @typedef    IOUSBDeviceCapabilityUSB2Extension
+ * @discussion Device Capability USB 2.0 Extension.
+ *             USB 3.0 9.6.2.1: USB 2.0 Extension
+ */
+struct IOUSBDeviceCapabilityUSB2Extension
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint8_t  bDevCapabilityType;
+    uint32_t bmAttributes;
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceCapabilityUSB2Extension IOUSBDeviceCapabilityUSB2Extension;
+
+
+enum
+{
+    kIOUSBUSB20ExtensionCapabilityLPM = IOUSBBit(1),
+
+    // From USB 2.0 ECN Errata for Link Power Management.
+    kIOUSBUSB20ExtensionCapabilityBESLSupport = IOUSBBit(2),
+    kIOUSBUSB20ExtensionCapabilityBESLValid   = IOUSBBit(3),
+    kIOUSBUSB20ExtensionCapabilityBESLDValid  = IOUSBBit(4),
+    kIOUSBUSB20ExtensionCapabilityBESL        = IOUSBBitRange(8, 11),
+    kIOUSBUSB20ExtensionCapabilityBESLPhase   = IOUSBBitRangePhase(8, 11),
+    kIOUSBUSB20ExtensionCapabilityBESLD       = IOUSBBitRange(12, 15),
+    kIOUSBUSB20ExtensionCapabilityBESLDPhase  = IOUSBBitRangePhase(12, 15)
+};
+
+
+/*!
+ * @typedef    IOUSBDeviceCapabilitySuperSpeedUSB
+ * @discussion Device Capability SuperSpeed USB. USB 3.0 9.6.2.2: SuperSpeed USB Device Capability
+ */
+struct IOUSBDeviceCapabilitySuperSpeedUSB
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint8_t  bDevCapabilityType;
+    uint8_t  bmAttributes;
+    uint16_t wSpeedsSupported;
+    uint8_t  bFunctionalitySupport;
+    uint8_t  bU1DevExitLat;
+    uint16_t wU2DevExitLat;
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceCapabilitySuperSpeedUSB IOUSBDeviceCapabilitySuperSpeedUSB;
+
+
+enum
+{
+    kIOUSBSuperSpeedDeviceCapabilityLTM = IOUSBBit(1),
+
+    kIOUSBSuperSpeedDeviceCapabilityLowSpeed  = IOUSBBit(0),
+    kIOUSBSuperSpeedDeviceCapabilityFullSpeed = IOUSBBit(1),
+    kIOUSBSuperSpeedDeviceCapabilityHighSpeed = IOUSBBit(2),
+    kIOUSBSuperSpeedDeviceCapability5Gb       = IOUSBBit(3),
+
+    kIOUSBSuperSpeedDeviceCapabilitySupportLowSpeed  = 0,
+    kIOUSBSuperSpeedDeviceCapabilitySupportFullSpeed = 1,
+    kIOUSBSuperSpeedDeviceCapabilitySupportHighSpeed = 2,
+    kIOUSBSuperSpeedDeviceCapabilitySupport5Gb       = 3,
+
+    kIOUSBSuperSpeedDeviceCapabilityU1DevExitLatMax = 0xa,
+    kIOUSBSuperSpeedDeviceCapabilityU2DevExitLatMax = 0x7ff
+};
+
+
+/*!
+ * @typedef    IOUSBDeviceCapabilitySuperSpeedPlusUSB
+ * @discussion Device Capability SuperSpeedPlus USB.
+ *             USB 3.1 9.6.2.5: SuperSpeedPlus USB Device Capability
+ */
+struct IOUSBDeviceCapabilitySuperSpeedPlusUSB
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint8_t  bDevCapabilityType;
+    uint8_t  bReserved;
+    uint32_t bmAttributes;
+    uint16_t wFunctionalitySupport;
+    uint16_t wReserved;
+    uint32_t bmSublinkSpeedAttr[1];
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceCapabilitySuperSpeedPlusUSB IOUSBDeviceCapabilitySuperSpeedPlusUSB;
+
+enum
+{
+    //bmAttributes
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSpeedAttrCount      = IOUSBBitRange(0, 4),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSpeedAttrCountPhase = IOUSBBitRangePhase(0, 4),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSpeedIdCount      = IOUSBBitRange(5, 8),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSpeedIdCountPhase = IOUSBBitRangePhase(5, 8),
+
+    //wFunctionalitySupport
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkMinSpeedId      = IOUSBBitRange(0, 3),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkMinSpeedIdPhase = IOUSBBitRangePhase(0, 3),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilityReserved      = IOUSBBitRange(4, 7),
+    kIOUSBSuperSpeedPlusDeviceCapabilityReservedPhase = IOUSBBitRangePhase(4, 7),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilityMinRxLaneCount      = IOUSBBitRange(8, 11),
+    kIOUSBSuperSpeedPlusDeviceCapabilityMinRxLaneCountPhase = IOUSBBitRangePhase(8, 11),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilityMinTxLaneCount      = IOUSBBitRange(12, 15),
+    kIOUSBSuperSpeedPlusDeviceCapabilityMinTxLaneCountPhase = IOUSBBitRangePhase(12, 15),
+
+    //bmSublinkSpeedAttr
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSpeedId      = IOUSBBitRange(0, 3),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSpeedIdPhase = IOUSBBitRangePhase(0, 3),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSE      = IOUSBBitRange(4, 5),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSEPhase = IOUSBBitRangePhase(4, 5),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSEBits  = (0 << kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSEPhase),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSEKbits = (1 << kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSEPhase),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSEMbits = (2 << kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSEPhase),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSEGbits = (3 << kIOUSBSuperSpeedPlusDeviceCapabilitySublinkLSEPhase),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkType      = IOUSBBitRange(6, 7),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkTypePhase = IOUSBBitRangePhase(6, 7),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSymmetry      = IOUSBBit(6),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSymmetryPhase = IOUSBBitRangePhase(6, 6),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSymmetric     = (0 << kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSymmetryPhase),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkAsymmetric    = (1 << kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSymmetryPhase),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkDirection      = IOUSBBit(7),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkDirectionPhase = IOUSBBitRangePhase(7, 7),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkDirectionRx    = (0 << kIOUSBSuperSpeedPlusDeviceCapabilitySublinkDirectionPhase),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkDirectionTx    = (1 << kIOUSBSuperSpeedPlusDeviceCapabilitySublinkDirectionPhase),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkReserved      = IOUSBBitRange(8, 13),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkReservedPhase = IOUSBBitRangePhase(8, 13),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkProtocol      = IOUSBBitRange(14, 15),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkProtocolPhase = IOUSBBitRangePhase(14, 15),
+
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSpeedMantissa      = IOUSBBitRange(16, 31),
+    kIOUSBSuperSpeedPlusDeviceCapabilitySublinkSpeedMantissaPhase = IOUSBBitRangePhase(16, 31),
+};
+
+
+/*!
+ * @typedef    IOUSBDeviceCapabilityContainerID
+ * @discussion Device Capability Container ID.
+ *             USB 3.0 9.6.2.3: Container ID
+ */
+struct IOUSBDeviceCapabilityContainerID
+{
+    uint8_t bLength;
+    uint8_t bDescriptorType;
+    uint8_t bDevCapabilityType;
+    uint8_t bReservedID;
+    uint8_t containerID[16];
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceCapabilityContainerID IOUSBDeviceCapabilityContainerID;
+
+
+/*!
+ * @typedef    IOUSBPlatformCapabilityDescriptor
+ * @discussion Device Capability Platform Descriptor.
+ *             USB 3.1 9.6.2.4: Platform Descriptor
+ */
+struct IOUSBPlatformCapabilityDescriptor
+{
+    uint8_t bLength;
+    uint8_t bDescriptorType;
+    uint8_t bDevCapabilityType;
+    uint8_t bReserved;
+    uuid_t  PlatformCapabilityUUID;
+} __attribute__((packed));
+
+typedef struct IOUSBPlatformCapabilityDescriptor IOUSBPlatformCapabilityDescriptor;
+
+
+/*!
+ * @typedef    IOUSBDeviceCapabilityBillboardAltConfig
+ * @discussion Device Capability Billboard Alternate Setting Info.
+ *             USB Billboard 3.1.6.2: Billboard Capability Descriptor V1.2
+ */
+struct IOUSBDeviceCapabilityBillboardAltConfigCompatibility
+{
+    uint16_t wSVID;
+    uint32_t dwAlternateMode;
+    uint8_t  iAlternateModeString;
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceCapabilityBillboardAltConfigCompatibility IOUSBDeviceCapabilityBillboardAltConfigCompatibility;
+
+/*!
+ * @typedef    IOUSBDeviceCapabilityBillboardAltConfig
+ * @discussion Device Capability Billboard Alternate Setting Info.
+ *             USB Billboard 3.1.6.2: Billboard Capability Descriptor V1.1 and 1.21+
+ */
+struct IOUSBDeviceCapabilityBillboardAltConfig
+{
+    uint16_t wSVID;
+    uint8_t  bAltenateMode;
+    uint8_t  iAlternateModeString;
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceCapabilityBillboardAltConfig IOUSBDeviceCapabilityBillboardAltConfig;
+
+/*!
+ * @typedef    IOUSBDeviceCapabilityBillboard
+ * @discussion Device Capability Billboard.
+ *             USB Billboard 3.1.6.2: Billboard Capability Descriptor
+ */
+struct IOUSBDeviceCapabilityBillboard
+{
+    uint8_t                                 bLength;
+    uint8_t                                 bDescriptorType;
+    uint8_t                                 bDevCapabilityType;
+    uint8_t                                 iAdditionalInfoURL;
+    uint8_t                                 bNumberOfAlternateModes;
+    uint8_t                                 bPreferredAlternateMode;
+    uint16_t                                vCONNPower;
+    uint8_t                                 bmConfigured[32];
+    uint16_t                                bcdVersion;
+    uint8_t                                 bAdditionalFailureInfo;
+    uint8_t                                 bReserved;
+    IOUSBDeviceCapabilityBillboardAltConfig pAltConfigurations[];
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceCapabilityBillboard IOUSBDeviceCapabilityBillboard;
+
+/*!
+ * @typedef    IOUSBDeviceCapabilityBillboardAltMode
+ * @discussion Device Capability Billboard Alternate mode.
+ *             USB Billboard 3.1.6.3: Billboard Capability Descriptor V1.21
+ */
+struct IOUSBDeviceCapabilityBillboardAltMode
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint8_t  bDevCapabilityType;
+    uint8_t  bIndex;
+    uint16_t dwAlternateModeVdo;
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceCapabilityBillboardAltMode IOUSBDeviceCapabilityBillboardAltMode;
+
+/*!
+ * @typedef    IOUSBInterfaceAssociationDescriptor
+ * @discussion USB Inerface Association Descriptor.  ECN to the USB 2.0 Spec.
+ *             See the USB Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ *             USB 3.0 9.6.4: Interface Association
+ */
+struct IOUSBInterfaceAssociationDescriptor
+{
+    uint8_t bLength;
+    uint8_t bDescriptorType;
+    uint8_t bFirstInterface;
+    uint8_t bInterfaceCount;
+    uint8_t bFunctionClass;
+    uint8_t bFunctionSubClass;
+    uint8_t bFunctionProtocol;
+    uint8_t iFunction;
+} __attribute__((packed));
+
+typedef struct IOUSBInterfaceAssociationDescriptor IOUSBInterfaceAssociationDescriptor;
+
+
+/*!
+ * @typedef    IOUSBSuperSpeedEndpointCompanionDescriptor
+ * @discussion Descriptor for a SuperSpeed USB Endpoint Companion.
+ *             See the USB Specification at <a href="http://www.usb.org"TARGET="_blank">http://www.usb.org</a>.
+ *             USB 3.1 9.6.7: SuperSpeed Endpoint Companion
+ */
+struct IOUSBSuperSpeedEndpointCompanionDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint8_t  bMaxBurst;
+    uint8_t  bmAttributes;
+    uint16_t wBytesPerInterval;
+} __attribute__((packed));
+
+typedef struct IOUSBSuperSpeedEndpointCompanionDescriptor IOUSBSuperSpeedEndpointCompanionDescriptor;
+
+
+enum
+{
+    kIOUSBSuperSpeedEndpointCompanionDescriptorMaxBurst      = IOUSBBitRange(0, 4),
+    kIOUSBSuperSpeedEndpointCompanionDescriptorMaxBurstPhase = IOUSBBitRangePhase(0, 4),
+
+    kIOUSBSuperSpeedEndpointCompanionDescriptorBulkMaxStreams      = IOUSBBitRange(0, 4),
+    kIOUSBSuperSpeedEndpointCompanionDescriptorBulkMaxStreamsPhase = IOUSBBitRangePhase(0, 4),
+    kIOUSBSuperSpeedEndpointCompanionDescriptorBulkReserved        = IOUSBBitRange(5, 7),
+    kIOUSBSuperSpeedEndpointCompanionDescriptorBulkReservedPhase   = IOUSBBitRangePhase(5, 7),
+    kIOUSBSuperSpeedEndpointCompanionDescriptorIsocMult            = IOUSBBitRange(0, 1),
+    kIOUSBSuperSpeedEndpointCompanionDescriptorIsocMultPhase       = IOUSBBitRangePhase(0, 1),
+    kIOUSBSuperSpeedEndpointCompanionDescriptorIsocReserved        = IOUSBBitRange(2, 6),
+    kIOUSBSuperSpeedEndpointCompanionDescriptorIsocReservedPhase   = IOUSBBitRangePhase(2, 6),
+    kIOUSBSuperSpeedEndpointCompanionDescriptorSSPIsocCompanion    = IOUSBBit(7)
+};
+
+/*!
+ * @typedef    IOUSBSuperSpeedPlusIsochronousEndpointCompanionDescriptor
+ * @discussion Descriptor for a SuperSpeedPlus Isochronout USB Endpoint Companion.
+ *             See the USB Specification at <a href="http://www.usb.org"TARGET="_blank">http://www.usb.org</a>.
+ *             USB 3.1 9.6.8: SuperSpeedPlus Isochronous Endpoint Companion
+ */
+struct IOUSBSuperSpeedPlusIsochronousEndpointCompanionDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint16_t wReserved;
+    uint32_t dwBytesPerInterval;
+} __attribute__((packed));
+
+typedef struct IOUSBSuperSpeedPlusIsochronousEndpointCompanionDescriptor IOUSBSuperSpeedPlusIsochronousEndpointCompanionDescriptor;
+
+
+
+/*!
+ * @typedef    IOUSB20HubDescriptor
+ * @discussion Descriptor for a USB hub.
+ *             See the USB Specification at <a href="http://www.usb.org"TARGET="_blank">http://www.usb.org</a>.
+ *             USB 2.0 11.23.2.1: Hub Descriptor
+ */
+struct IOUSB20HubDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint8_t  bNumberPorts;
+    uint16_t wHubCharacteristics;
+    uint8_t  bPowerOnToPowerGood;
+    uint8_t  bHubControllerCurrent;
+    uint8_t  deviceRemovable[2];    // Technically variable size
+    uint8_t  reserved[2];           // Unused
+} __attribute__((packed));
+
+typedef struct IOUSB20HubDescriptor IOUSB20HubDescriptor;
+
+
+/*!
+ * @typedef    IOUSBSuperSpeedHubDescriptor
+ * @discussion Descriptor for a Super Speed USB hub.
+ *             See the USB Specification at <a href="http://www.usb.org"TARGET="_blank">http://www.usb.org</a>.
+ *             USB 3.0 10.13.2.1: SuperSpeed Hub Descriptor
+ */
+struct IOUSBSuperSpeedHubDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint8_t  bNumberPorts;
+    uint16_t wHubCharacteristics;
+    uint8_t  bPowerOnToPowerGood;
+    uint8_t  bHubControllerCurrent;
+    uint8_t  bHubDecodeLatency;
+    uint16_t wHubDelay;
+    uint16_t deviceRemovable;
+} __attribute__((packed));
+
+typedef struct IOUSBSuperSpeedHubDescriptor IOUSBSuperSpeedHubDescriptor;
+
+
+enum
+{
+    kIOUSBSuperSpeedHubCharacteristicsPowerSwitchingMask       = IOUSBBitRange(0, 1),
+    kIOUSBSuperSpeedHubCharacteristicsPowerSwitchingGanged     = (0 << IOUSBBitRangePhase(0, 1)),
+    kIOUSBSuperSpeedHubCharacteristicsPowerSwitchingIndividual = (1 << IOUSBBitRangePhase(0, 1)),
+    kIOUSBSuperSpeedHubCharacteristicsCompoundDevice           = IOUSBBit(2),
+    kIOUSBSuperSpeedHubCharacteristicsOverCurrentMask          = IOUSBBitRange(3, 4),
+    kIOUSBSuperSpeedHubCharacteristicsOverCurrentGlobal        = (0 << IOUSBBitRangePhase(3, 4)),
+    kIOUSBSuperSpeedHubCharacteristicsOverCurrentIndividual    = (1 << IOUSBBitRangePhase(3, 4)),
+    kIOUSBSuperSpeedHubCharacteristicsReserved                 = IOUSBBitRange(5, 15),
+
+    kIOUSBSuperSpeedHubDecodeLatencyMax = 10,
+    kIOUSBSuperSpeedHubDelayMax         = 400
+};
+
+/*!
+ * @typedef     UASPipeDescriptor
+ * @discussion  Structure used to specify the Mass Storage Specific UAS pipe usage descriptor
+ */
+struct UASPipeDescriptor
+{
+    uint8_t bLength;
+    uint8_t bDescriptorType;
+    uint8_t bPipeID;
+    uint8_t bReserved;
+} __attribute__((packed));
+
+typedef struct  UASPipeDescriptor UASPipeDescriptor;
+
+/*!
+ * @typedef    IOUSBHIDDescriptor
+ * @discussion USB HID Descriptor.  See the USB HID Specification at
+ *             <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ */
+struct IOUSBHIDDescriptor
+{
+    uint8_t  descLen;
+    uint8_t  descType;
+    uint16_t descVersNum;
+    uint8_t  hidCountryCode;
+    uint8_t  hidNumDescriptors;
+    uint8_t  hidDescriptorType;
+    uint8_t  hidDescriptorLengthLo;
+    uint8_t  hidDescriptorLengthHi;
+} __attribute__((packed));
+
+typedef struct IOUSBHIDDescriptor IOUSBHIDDescriptor;
+
+/*!
+ * @typedef    IOUSBHIDReportDesc
+ * @discussion USB HID Report Descriptor header.  See the USB HID Specification at
+ *             <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ */
+struct IOUSBHIDReportDesc
+{
+    uint8_t hidDescriptorType;
+    uint8_t hidDescriptorLengthLo;
+    uint8_t hidDescriptorLengthHi;
+} __attribute__((packed));
+
+typedef struct IOUSBHIDReportDesc IOUSBHIDReportDesc;
+
+/*!
+ * @typedef    IOUSBDFUDescriptor
+ * @discussion USB Device Firmware Update Descriptor. See the USB Device Firmware Update
+ *             Specification at <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
+ */
+struct IOUSBDFUDescriptor
+{
+    uint8_t  bLength;
+    uint8_t  bDescriptorType;
+    uint8_t  bmAttributes;
+    uint16_t wDetachTimeout;
+    uint16_t wTransferSize;
+} __attribute__((packed));
+
+typedef struct  IOUSBDFUDescriptor IOUSBDFUDescriptor;
+#pragma mark Device requests
+/*!
+ * @typedef    IOUSBDeviceRequest
+ * @discussion Standard device request.
+ *             See the USB Specification at <a href="http://www.usb.org"TARGET="_blank">http://www.usb.org</a>.
+ *             USB 2.0 9.3: USB Device Requests
+ */
+struct IOUSBDeviceRequest
+{
+    uint8_t  bmRequestType;
+    uint8_t  bRequest;
+    uint16_t wValue;
+    uint16_t wIndex;
+    uint16_t wLength;
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceRequest IOUSBDeviceRequest;
+
+/*!
+ * @typedef    IOUSBDeviceRequestSetSELData
+ * @discussion See the USB Specification at <a href="http://www.usb.org"TARGET="_blank">http://www.usb.org</a>.
+ *             USB 3.0 9.4.12: Set SEL Standard Device Request
+ */
+struct IOUSBDeviceRequestSetSELData
+{
+    uint8_t  u1Sel;                 // Time in μs for U1 System Exit Latency
+    uint8_t  u1Pel;                 // Time in μs for U1 Device to Host Exit Latency
+    uint16_t u2Sel;                 // Time in μs for U2 System Exit Latency
+    uint16_t u2Pel;                 // Time in μs for U2 Device to Host Exit Latency
+} __attribute__((packed));
+
+typedef struct IOUSBDeviceRequestSetSELData IOUSBDeviceRequestSetSELData;
+
+/*!
+ * @enum        tIOUSBDeviceRequestDirectionValue
+ * @brief       Values of 'direction' field of a device request
+ * @constant    kIOUSBDeviceRequestDirectionValueOut the device request data phase direction is host-to-device
+ * @constant    kIOUSBDeviceRequestDirectionValueIn the device request data phase direction is device-to-host
+ */
+enum tIOUSBDeviceRequestDirectionValue
+{
+    kIOUSBDeviceRequestDirectionValueOut = 0,
+    kIOUSBDeviceRequestDirectionValueIn  = 1
+};
+
+typedef enum tIOUSBDeviceRequestDirectionValue tIOUSBDeviceRequestDirectionValue;
+
+/*!
+ * @enum        tIOUSBDeviceRequestType
+ * @brief       Values of 'type' field of a device request
+ * @constant    kIOUSBDeviceRequestTypeValueStandard the device request is a standard device request
+ * @constant    kIOUSBDeviceRequestTypeValueClass the device request is a class specified device request
+ * @constant    kIOUSBDeviceRequestTypeValueVendor the device request is a vendor specified device request
+ */
+enum tIOUSBDeviceRequestTypeValue
+{
+    kIOUSBDeviceRequestTypeValueStandard = 0,
+    kIOUSBDeviceRequestTypeValueClass    = 1,
+    kIOUSBDeviceRequestTypeValueVendor   = 2
+};
+
+typedef enum tIOUSBDeviceRequestTypeValue tIOUSBDeviceRequestTypeValue;
+
+/*!
+ * @enum        tIOUSBDeviceRequestRecipientValue
+ * @brief       Values of 'recipient' field of a device request
+ * @constant    kIOUSBDeviceRequestRecipientValueDevice the device request's recipient is a device
+ * @constant    kIOUSBDeviceRequestRecipientValueInterface the device request's recipient is an interface
+ * @constant    kIOUSBDeviceRequestRecipientValueEndpoint the device request's recipient is an endpoint
+ * @constant    kIOUSBDeviceRequestRecipientValueOther the device request's recipient is an other type
+ */
+enum tIOUSBDeviceRequestRecipientValue
+{
+    kIOUSBDeviceRequestRecipientValueDevice    = 0,
+    kIOUSBDeviceRequestRecipientValueInterface = 1,
+    kIOUSBDeviceRequestRecipientValueEndpoint  = 2,
+    kIOUSBDeviceRequestRecipientValueOther     = 3
+};
+
+typedef enum tIOUSBDeviceRequestRecipientValue tIOUSBDeviceRequestRecipientValue;
+
+enum tIOUSBDeviceRequest
+{
+    kIOUSBDeviceRequestSize               = 8,
+    kIOUSBDeviceRequestDirectionMask      = IOUSBBit(7),
+    kIOUSBDeviceRequestDirectionPhase     = IOUSBBitRangePhase(7, 7),
+    kIOUSBDeviceRequestDirectionOut       = (kIOUSBDeviceRequestDirectionValueOut << kIOUSBDeviceRequestDirectionPhase),
+    kIOUSBDeviceRequestDirectionIn        = (kIOUSBDeviceRequestDirectionValueIn << kIOUSBDeviceRequestDirectionPhase),
+    kIOUSBDeviceRequestTypeMask           = IOUSBBitRange(5, 6),
+    kIOUSBDeviceRequestTypePhase          = IOUSBBitRangePhase(5, 6),
+    kIOUSBDeviceRequestTypeStandard       = (kIOUSBDeviceRequestTypeValueStandard << kIOUSBDeviceRequestTypePhase),
+    kIOUSBDeviceRequestTypeClass          = (kIOUSBDeviceRequestTypeValueClass << kIOUSBDeviceRequestTypePhase),
+    kIOUSBDeviceRequestTypeVendor         = (kIOUSBDeviceRequestTypeValueVendor << kIOUSBDeviceRequestTypePhase),
+    kIOUSBDeviceRequestRecipientMask      = IOUSBBitRange(0, 4),
+    kIOUSBDeviceRequestRecipientPhase     = IOUSBBitRangePhase(0, 4),
+    kIOUSBDeviceRequestRecipientDevice    = (kIOUSBDeviceRequestRecipientValueDevice << kIOUSBDeviceRequestRecipientPhase),
+    kIOUSBDeviceRequestRecipientInterface = (kIOUSBDeviceRequestRecipientValueInterface << kIOUSBDeviceRequestRecipientPhase),
+    kIOUSBDeviceRequestRecipientEndpoint  = (kIOUSBDeviceRequestRecipientValueEndpoint << kIOUSBDeviceRequestRecipientPhase),
+    kIOUSBDeviceRequestRecipientOther     = (kIOUSBDeviceRequestRecipientValueOther << kIOUSBDeviceRequestRecipientPhase),
+};
+
+// USB 2.0 9.4: Standard Device Requests
+// USB 3.0 9.4: Standard Device Requests
+enum
+{
+    kIOUSBDeviceRequestGetStatus           = 0,
+    kIOUSBDeviceRequestClearFeature        = 1,
+    kIOUSBDeviceRequestGetState            = 2,
+    kIOUSBDeviceRequestSetFeature          = 3,
+    kIOUSBDeviceRequestSetAddress          = 5,
+    kIOUSBDeviceRequestGetDescriptor       = 6,
+    kIOUSBDeviceRequestSetDescriptor       = 7,
+    kIOUSBDeviceRequestGetConfiguration    = 8,
+    kIOUSBDeviceRequestSetConfiguration    = 9,
+    kIOUSBDeviceRequestGetInterface        = 10,
+    kIOUSBDeviceRequestSetInterface        = 11,
+    kIOUSBDeviceRequestSynchFrame          = 12,
+    kIOUSBDeviceRequestSetSel              = 48,
+    kIOUSBDeviceRequestSetIsochronousDelay = 49
+};
+
+// USB 2.0 9.4.5: Get Status
+// USB 3.0 9.4.5: Get Status
+enum
+{
+    kIOUSBDeviceStatusSelfPowered      = IOUSBBit(0),
+    kIOUSBDeviceStatusRemoteWakeEnable = IOUSBBit(1),
+    kIOUSBDeviceStatusU1Enable         = IOUSBBit(2),
+    kIOUSBDeviceStatusU2Enable         = IOUSBBit(3),
+    kIOUSBDeviceStatusLTMEnable        = IOUSBBit(4),
+
+    kIOUSBInterfaceStatusRemoteWakeCapable = IOUSBBit(0),
+    kIOUSBInterfaceStatusRemoteWakeEnable  = IOUSBBit(1),
+
+    IOUSBEndpointStatusHalt = IOUSBBit(0)
+};
+
+// USB 2.0 Table 9-6: Standard Feature Selectors
+// USB 3.0 Table 9-7: Standard Feature Selectors
+enum
+{
+    kIOUSBDeviceFeatureSelectorRemoteWakeup = 1,
+    kIOUSBDeviceFeatureSelectorTestMode     = 2,
+    kIOUSBDeviceFeatureSelectorU1Enable     = 48,
+    kIOUSBDeviceFeatureSelectorU2Enable     = 49,
+    kIOUSBDeviceFeatureSelectorLTMEnable    = 50,
+
+    kIOUSBInterfaceFeatureSelectorSuspend = 0,
+
+    IOUSBEndpointFeatureSelectorStall = 0,
+};
+
+// USB 3.0 Table 9-8: Suspend Options
+enum
+{
+    kIOUSBInterfaceSuspendLowPower         = IOUSBBit(0),
+    kIOUSBInterfaceSuspendRemoteWakeEnable = IOUSBBit(1)
+};
+
+// USB 3.0 Table 10-16: Hub Parameters
+enum
+{
+    kIOUSBHubPort2PortExitLatencyNs = 1000,
+    kIOUSBHubDelayNs                = 400
+};
+
+// USB 3.0 Table 8-33: Timing Parameters
+enum
+{
+    kIOUSBPingResponseTimeNs = 400
+};
+
+#pragma mark Power Constants
+enum tIOUSBBusVoltage
+{
+    kIOUSBBusVoltageDefault = 5
+};
+
+enum tIOUSB20BusCurrent
+{
+    kIOUSB20BusCurrentMinimum       = 100,
+    kIOUSB20BusCurrentDefault       = 500,
+    kIOUSB20BusCurrentMaxPowerUnits = 2
+};
+
+enum tIOUSB30BusCurrent
+{
+    kIOUSB30BusCurrentMinimum       = 150,
+    kIOUSB30BusCurrentDefault       = 900,
+    kIOUSB30BusCurrentMaxPowerUnits = 8
+};
+
+#pragma mark USB 3.0 constants
+// USB 3.0 Table 6-21
+enum tIOUSB30ResetTimeout
+{
+    kIOUSB30ResetMinimumTimeout           = 80,
+    kIOUSB30ResetTypicalTimeout           = 100,
+    kIOUSB30ResetMaximumTimeout           = 120,
+    kIOUSB30ResetMaximumWithMarginTimeout = 150
+};
+
+// USB 3.0 Table 7-12
+enum tIOUSB30LinkStateTimeout
+{
+    kIOUSB30LinkStateSSInactiveQuietTimeout       = 12,
+    kIOUSB30LinkStateRxDetectQuietTimeout         = 12,
+    kIOUSB30LinkStatePollingLFPSTimeout           = 360,
+    kIOUSB30LinkStatePollingActiveTimeout         = 12,
+    kIOUSB30LinkStatePollingConfigurationTimeout  = 12,
+    kIOUSB30LinkStatePollingIdleTimeout           = 2,
+    kIOUSB30LinkStateU0RecoveryTimeout            = 1,
+    kIOUSB30LinkStateU0LTimeout                   = 0,         // 10 microseconds
+    kIOUSB30LinkStateU1NoLFPSResponseTimeout      = 2,
+    kIOUSB30LinkStateU1PingTimeout                = 300,
+    kIOUSB30LinkStateU2NoLFPSResponseTimeout      = 2,
+    kIOUSB30LinKStateU2RxDetectDelay              = 100,
+    kIOUSB30LinkStateU3NoLFPSResponseTimeout      = 10,
+    kIOUSB30LinkStateU3WakeupRetryDelay           = 100,
+    kIOUSB30LinkStateU3RxDetectDelay              = 100,
+    kIOUSB30LinkStateRecoveryActiveTimeout        = 12,
+    kIOUSB30LinkStateRecoveryConfigurationTimeout = 6,
+    kIOUSB30LinkStateRecoveryIdleTimeout          = 2,
+    kIOUSB30LinkStateLoopbackExitTimeout          = 2,
+    kIOUSB30LinkStateHotResetActiveTimeout        = 12,
+    kIOUSB30LinkStateHotResetExistTimeout         = 2,
+
+    // USB 3.0 7.5.4
+    kIOUSB30LinkStatePollingDeadline = (kIOUSB30LinkStatePollingLFPSTimeout + 1 + kIOUSB30LinkStatePollingActiveTimeout + kIOUSB30LinkStatePollingConfigurationTimeout + kIOUSB30LinkStatePollingIdleTimeout),
+
+    // USB 3.0 7.5.9 and 7.5.10
+    kIOUSB30LinkStateSSResumeDeadline = (kIOUSB30LinkStateU3NoLFPSResponseTimeout + kIOUSB30LinkStateRecoveryActiveTimeout + kIOUSB30LinkStateRecoveryConfigurationTimeout + kIOUSB30LinkStateRecoveryIdleTimeout),
+};
+
+// USB 3.1 Table 8-18
+enum tIOUSB30DeviceNotificationType
+{
+    kIOUSB30DeviceNotificationTypeFunctionWake          = 1,
+    kIOUSB30DeviceNotificationTypeLatencyTolerance      = 2,
+    kIOUSB30DeviceNotificationTypeBusIntervalAdjustment = 3,
+    kIOUSB30DeviceNotificationTypeHostRoleRequest       = 4,
+    kIOUSB30DeviceNotificationTypeSublinkSpeed          = 5
+};
+
+// USB 3.1 Table 8-36
+enum tIOUSB30TimingParameters
+{
+    kIOUSB30TimingParameterBELTDefaultNs = 1 * 1000 * 1000,
+    kIOUSB30TimingParameterBELTMinNs     =      125 * 1000
+};
+
+// USB 3.1 Table 10-12 Port Status Type Codes
+enum tIOUSB30HubPortStatusCode
+{
+    kIOUSB30HubPortStatusCodeStandard = 0,
+    kIOUSB30HubPortStatusCodePD       = 1,
+    kIOUSB30HubPortStatusCodeExt      = 2,
+    kIOUSB30HubPortStatusCodeCount    = 3
+};
+
+/*!
+ * @typedef    IOUSB30HubPortStatusExt
+ * @discussion See the USB Specification at <a href="http://www.usb.org"TARGET="_blank">http://www.usb.org</a>.
+ *             USB 3.1 10.16.2.6 Get Port Status
+ */
+struct IOUSB30HubPortStatusExt
+{
+    uint16_t wPortStatus;
+    uint16_t wPortChange;
+    uint32_t dwExtPortStatus;
+} __attribute__((packed));
+
+// USB 3.1 Table 10-11.  Note, offsets are specific to dwExtPortStatus
+enum tIOUSB30HubExtStatus
+{
+    kIOUSB30HubExtStatusRxSublinkSpeedID      = IOUSBBitRange(0, 3),
+    kIOUSB30HubExtStatusRxSublinkSpeedIDPhase = IOUSBBitRangePhase(0, 3),
+
+    kIOUSB30HubExtStatusTxSublinkSpeedID      = IOUSBBitRange(4, 7),
+    kIOUSB30HubExtStatusTxSublinkSpeedIDPhase = IOUSBBitRangePhase(4, 7),
+
+    kIOUSB30HubExtStatusRxLaneCount      = IOUSBBitRange(8, 11),
+    kIOUSB30HubExtStatusRxLaneCountPhase = IOUSBBitRangePhase(8, 11),
+
+    kIOUSB30HubExtStatusTxLaneCount      = IOUSBBitRange(12, 15),
+    kIOUSB30HubExtStatusTxLaneCountPhase = IOUSBBitRangePhase(12, 15)
+};
+
+#endif /* AppleUSBCommon_AppleUSBDefinitions_h */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/AppleUSBStandard.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/AppleUSBStandard.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/AppleUSBStandard.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/AppleUSBStandard.h	2019-05-24 21:15:01.000000000 -0400
@@ -0,0 +1,298 @@
+//
+//  AppleUSBStandard.h
+//
+//  Created by Scott Deandrea on 11/26/18.
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#ifndef AppleUSBStandard_h
+#define AppleUSBStandard_h
+
+#include <TargetConditionals.h>
+#if TARGET_OS_DRIVERKIT
+#include <USBDriverKit/AppleUSBDefinitions.h>
+#include <USBDriverKit/IOUSBHostFamilyDefinitions.h>
+#else
+#include <IOKit/usb/AppleUSBDefinitions.h>
+#include <IOKit/usb/IOUSBHostFamilyDefinitions.h>
+#endif
+
+#ifdef  __cplusplus
+extern "C" {
+#endif
+
+    /*!
+ * @brief       Get the next descriptor in a configuration descriptor
+ * @discussion  This method will advance currentDescriptor by its bLength, and validate that the new descriptor fits withing the bounds of configurationDescriptor.  Using NULL for currentDescriptor will return the first descriptor after the configuration descriptor.
+ * @param       configurationDescriptor Configuration descriptor that contains the descriptors to iterate through
+ * @param       currentDescriptor A descriptor pointer within the bounds of configurationDescriptor, or NULL
+ * @return      Descriptor pointer, or NULL if no descriptor can be returned
+ */
+const IOUSBDescriptorHeader* IOUSBGetNextDescriptor(const IOUSBConfigurationDescriptor* configurationDescriptor, const IOUSBDescriptorHeader* currentDescriptor);
+
+/*!
+ * @brief       Find the next descriptor matching a given type within a configuration descriptor
+ * @discussion  This method uses getNextDescriptor, and further validates that the returned descriptor's bDescriptorType field matches the type parameter.
+ * @param       configurationDescriptor Configuration descriptor that contains the descriptors to iterate through
+ * @param       currentDescriptor A descriptor pointer within the bounds of configurationDescriptor, or NULL
+ * @param       type tDescriptorType representing the descriptor type to find
+ * @return      Descriptor pointer, or NULL if no matching descriptor can be found
+ */
+const IOUSBDescriptorHeader* IOUSBGetNextDescriptorWithType(const IOUSBConfigurationDescriptor* configurationDescriptor, const IOUSBDescriptorHeader* currentDescriptor, const uint8_t type);
+
+/*!
+ * @brief       Get the next descriptor in a configuration descriptor that belongs to another container descriptor
+ * @discussion  This method uses getNextDescriptor, but will return NULL if another descriptor is found whose bDescriptorType field matches the value used for parentDescriptor's bDescriptorType.  Using NULL for currentDescriptor will return the first descriptor after parentDescriptor.
+ * @param       configurationDescriptor Configuration descriptor that contains the descriptors to iterate through
+ * @param       parentDescriptor A descriptor pointer within the bounds of configurationDescriptor
+ * @param       currentDescriptor A descriptor pointer within the bounds of configurationDescriptor, or NULL
+ * @return      Descriptor pointer, or NULL if no descriptor can be returned
+ */
+const IOUSBDescriptorHeader* IOUSBGetNextAssociatedDescriptor(const IOUSBConfigurationDescriptor* configurationDescriptor, const IOUSBDescriptorHeader* parentDescriptor, const IOUSBDescriptorHeader* currentDescriptor);
+
+/*!
+ * @brief       Find the next descriptor matching a given type within a configuration descriptor that belongs to another container descriptor
+ * @discussion  This method uses getNextAssociatedDescriptor, and further validates that the returned descriptor's bDescriptorType field matches the type passed parameter.
+ * @param       configurationDescriptor Configuration descriptor that contains the descriptors to iterate through
+ * @param       parentDescriptor A descriptor pointer within the bounds of configurationDescriptor
+ * @param       currentDescriptor A descriptor pointer within the bounds of configurationDescriptor, or NULL
+ * @param       type tDescriptorType representing the descriptor type to find
+ * @return      Descriptor pointer, or NULL if no matching descriptor can be found
+ */
+const IOUSBDescriptorHeader* IOUSBGetNextAssociatedDescriptorWithType(const IOUSBConfigurationDescriptor* configurationDescriptor, const IOUSBDescriptorHeader* parentDescriptor, const IOUSBDescriptorHeader* currentDescriptor, const uint8_t type);
+
+/*!
+ * @brief       Find the next interface association descriptor in a configuration descriptor
+ * @discussion  This method uses getNextDescriptorWithType to fetch the next interface association descriptor
+ * @param       configurationDescriptor Configuration descriptor that contains the descriptors to iterate through
+ * @param       currentDescriptor A descriptor pointer within the bounds of configurationDescriptor, or NULL
+ * @return      InterfaceAssociationDescriptor pointer, or NULL if no matching descriptor can be found
+ */
+const IOUSBInterfaceAssociationDescriptor* IOUSBGetNextInterfaceAssociationDescriptor(const IOUSBConfigurationDescriptor* configurationDescriptor, const IOUSBDescriptorHeader* currentDescriptor);
+
+/*!
+ * @brief       Find the next interface descriptor in a configuration descriptor
+ * @discussion  This method uses getNextDescriptorWithType to fetch the next interface descriptor
+ * @param       configurationDescriptor Configuration descriptor that contains the descriptors to iterate through
+ * @param       currentDescriptor A descriptor pointer within the bounds of configurationDescriptor, or NULL
+ * @return      InterfaceDescriptor pointer, or NULL if no matching descriptor can be found
+ */
+const IOUSBInterfaceDescriptor* IOUSBGetNextInterfaceDescriptor(const IOUSBConfigurationDescriptor* configurationDescriptor, const IOUSBDescriptorHeader* currentDescriptor);
+
+/*!
+ * @brief       Find the next endpoint descriptor associated with an interface descriptor
+ * @discussion  This method uses getNextAssociatedDescriptorWithType to fetch the next endpoint descriptor associated with a specific interface descriptor
+ * @param       configurationDescriptor Configuration descriptor that contains the descriptors to iterate through
+ * @param       interfaceDescriptor An interface descriptor within the bounds of configurationDescriptor
+ * @param       currentDescriptor A descriptor pointer within the bounds of configurationDescriptor, or NULL
+ * @return      EndpointDescriptor pointer, or NULL if no matching descriptor can be found
+ */
+const IOUSBEndpointDescriptor* IOUSBGetNextEndpointDescriptor(const IOUSBConfigurationDescriptor* configurationDescriptor, const IOUSBInterfaceDescriptor* interfaceDescriptor, const IOUSBDescriptorHeader* currentDescriptor);
+
+/*!
+ * @brief       Get the next device capability descriptor in a BOS descriptor
+ * @discussion  This method will advance currentDescriptor by its bLength, and validate that the new descriptor fits withing the bounds of bosDescriptor.  Using NULL for currentDescriptor will return the first descriptor after the BOS descriptor.
+ * @param       bosDescriptor BOS descriptor that contains the descriptors to iterate through
+ * @param       currentDescriptor A descriptor pointer within the bounds of bosDescriptor, or NULL
+ * @return      DeviceCapabilityDescriptor pointer, or NULL if no descriptor can be returned
+ */
+const IOUSBDeviceCapabilityDescriptorHeader* IOUSBGetNextCapabilityDescriptor(const IOUSBBOSDescriptor* bosDescriptor, const IOUSBDeviceCapabilityDescriptorHeader* currentDescriptor);
+
+/*!
+ * @brief       Find the next descriptor matching a given type within a BOS descriptor
+ * @discussion  This method uses getNextCapabilityDescriptor, and further validates that the returned descriptor's bDevCapabilityType field matches the type parameter.
+ * @param       bosDescriptor BOS descriptor that contains the descriptors to iterate through
+ * @param       currentDescriptor A descriptor pointer within the bounds of bosDescriptor, or NULL
+ * @param       type tDeviceCapabilityType representing the descriptor type to find
+ * @return      DeviceCapabilityDescriptor pointer, or NULL if no matching descriptor can be found
+ */
+const IOUSBDeviceCapabilityDescriptorHeader* IOUSBGetNextCapabilityDescriptorWithType(const IOUSBBOSDescriptor* bosDescriptor, const IOUSBDeviceCapabilityDescriptorHeader* currentDescriptor, const uint8_t type);
+
+/*!
+ * @brief       Find the first USB20ExtensionCapabilityDescriptor in a BOS descriptor
+ * @discussion  This method uses getNextCapabilityDescriptorWithType to fetch the first USB20ExtensionCapabilityDescriptor
+ * @param       bosDescriptor BOS descriptor that contains the descriptors to iterate through
+ * @return      USB20ExtensionCapabilityDescriptor pointer, or NULL if no matching descriptor can be found
+ */
+const IOUSBDeviceCapabilityUSB2Extension* IOUSBGetUSB20ExtensionDeviceCapabilityDescriptor(const IOUSBBOSDescriptor* bosDescriptor);
+
+/*!
+ * @brief       Find the first SuperSpeedUSBDeviceCapabilityDescriptor in a BOS descriptor
+ * @discussion  This method uses getNextCapabilityDescriptorWithType to fetch the first SuperSpeedUSBDeviceCapabilityDescriptor
+ * @param       bosDescriptor BOS descriptor that contains the descriptors to iterate through
+ * @return      SuperSpeedUSBDeviceCapabilityDescriptor pointer, or NULL if no matching descriptor can be found
+ */
+const IOUSBDeviceCapabilitySuperSpeedUSB* IOUSBGetSuperSpeedDeviceCapabilityDescriptor(const IOUSBBOSDescriptor* bosDescriptor);
+
+#if 0
+//TODO define IOUSBDeviceCapabilitySuperSpeedPlusUSB
+/*!
+ * @brief       Find the first SuperSpeedPlusUSBDeviceCapabilityDescriptor in a BOS descriptor
+ * @discussion  This method uses getNextCapabilityDescriptorWithType to fetch the first SuperSpeedPlusUSBDeviceCapabilityDescriptor
+ * @param       bosDescriptor BOS descriptor that contains the descriptors to iterate through
+ * @return      SuperSpeedPlusUSBDeviceCapabilityDescriptor pointer, or NULL if no matching descriptor can be found
+ */
+const SuperSpeedPlusUSBDeviceCapabilityDescriptor* IOUSBGetSuperSpeedPlusDeviceCapabilityDescriptor(const IOUSBBOSDescriptor* bosDescriptor);
+#endif
+
+/*!
+ * @brief       Find the first ContainerIDCapabilityDescriptor in a BOS descriptor
+ * @discussion  This method uses getNextCapabilityDescriptorWithType to fetch the first ContainerIDCapabilityDescriptor
+ * @param       bosDescriptor BOS descriptor that contains the descriptors to iterate through
+ * @return      ContainerIDCapabilityDescriptor pointer, or NULL if no matching descriptor can be found
+ */
+const IOUSBDeviceCapabilityContainerID* IOUSBGetContainerIDDescriptor(const IOUSBBOSDescriptor* bosDescriptor);
+
+#if 0
+//TODO define IOUSBPlatformCapabilityDescriptor
+/*!
+ * @brief       Find the first PlatformCapabilityDescriptor in a BOS descriptor
+ * @discussion  This method uses getNextCapabilityDescriptorWithType to fetch the first PlatformCapabilityDescriptor
+ * @param       bosDescriptor BOS descriptor that contains the descriptors to iterate through
+ * @return      PlatformCapabilityDescriptor pointer, or NULL if no matching descriptor can be found
+ */
+const PlatformCapabilityDescriptor* IOUSBGetPlatformCapabilityDescriptor(const IOUSBBOSDescriptor* bosDescriptor);
+#endif
+
+/*!
+ * @brief       Find the first BillboardCapabilityDescriptor in a BOS descriptor
+ * @discussion  This method uses getNextCapabilityDescriptorWithType to fetch the first BillboardCapabilityDescriptor
+ * @param       bosDescriptor BOS descriptor that contains the descriptors to iterate through
+ * @return      BillboardCapabilityDescriptor pointer, or NULL if no matching descriptor can be found
+ */
+const IOUSBDeviceCapabilityBillboard* IOUSBGetBillboardDescriptor(const IOUSBBOSDescriptor* bosDescriptor);
+
+
+#pragma mark Endpoint descriptor parsing
+/*!
+ * @brief       Extract the direction of an endpoint from an endpoint descriptor
+ * @discussion  This method parses an endpoint descriptor to determine its transfer direction
+ * @param       descriptor The descriptor to parse
+ * @return      tEndpointDirection indicating the direction found.  Control endpoints return tEndpointDirection.
+ */
+uint8_t IOUSBGetEndpointDirection(const IOUSBEndpointDescriptor* descriptor);
+
+/*!
+ * @brief       Extract the direction and number of an endpoint from an endpoint descriptor
+ * @discussion  This method parses an endpoint descriptor to determine its address
+ * @param       descriptor The descriptor to parse
+ * @return      uint8_t representing direction and endpoint number
+ */
+uint8_t IOUSBGetEndpointAddress(const IOUSBEndpointDescriptor* descriptor);
+
+/*!
+ * @brief       Extract the number of an endpoint from an endpoint descriptor
+ * @discussion  This method parses an endpoint descriptor to determine its number, excluding direction
+ * @param       descriptor The descriptor to parse
+ * @return      uint8_t representing endpoint number
+ */
+uint8_t IOUSBGetEndpointNumber(const IOUSBEndpointDescriptor* descriptor);
+
+/*!
+ * @brief       Extract the type of an endpoint from an endpoint descriptor
+ * @discussion  This method parses an endpoint descriptor to determine its type
+ * @param       descriptor The descriptor to parse
+ * @return      tEndpointType indicating the type found.
+ */
+uint8_t IOUSBGetEndpointType(const IOUSBEndpointDescriptor* descriptor);
+
+/*!
+ * @brief       Extract the max packet size from an endpoint descriptor
+ * @discussion  This method parses an endpoint descriptor to determine its max packet size, which does not take into account mult or burst factors.
+ * @param       usbDeviceSpeed The operational speed of the device
+ * @param       descriptor The descriptor to parse
+ * @return      uint16_t The max packet size in bytes
+ */
+uint16_t IOUSBGetEndpointMaxPacketSize(uint32_t usbDeviceSpeed, const IOUSBEndpointDescriptor* descriptor);
+
+#if 0
+/*!
+ * @brief       Extract the burst size from endpoint descriptors
+ * @discussion  This method parses endpoint descriptors to determine burst size, which includes mult and burst factors as applicable.  SuperSpeed Plus isochronous endpoints will return the dwBytesPerInterval field from the SuperSpeedPlusIsochronousEndpointCompanionDescriptor parameter.
+ * @param       usbDeviceSpeed The operational speed of the device
+ * @param       descriptor The EndpointDescriptor to parse
+ * @param       companionDescriptor The SuperSpeedEndpointCompanionDescriptor to parse, or NULL
+ * @param       sspCompanionDescriptor The SuperSpeedPlusIsochronousEndpointCompanionDescriptor to parse, or NULL
+ * @return      uint32_t The burst size in bytes
+ */
+uint32_t IOUSBGetEndpointBurstSize(uint32_t usbDeviceSpeed,
+                                   const IOUSBEndpointDescriptor* descriptor,
+                                   const IOUSBSuperSpeedEndpointCompanionDescriptor* companionDescriptor,
+                                   const SuperSpeedPlusIsochronousEndpointCompanionDescriptor* sspCompanionDescriptor);
+
+/*!
+ * @brief       Extract the mult count from endpoint descriptors
+ * @discussion  This method parses endpoint descriptors to determine mult
+ * @param       usbDeviceSpeed The operational speed of the device
+ * @param       descriptor The EndpointDescriptor to parse
+ * @param       companionDescriptor The SuperSpeedEndpointCompanionDescriptor to parse, or NULL
+ * @param       sspCompanionDescriptor The SuperSpeedPlusIsochronousEndpointCompanionDescriptor to parse, or NULL
+ * @return      uint8_t The mult count
+ */
+uint8_t IOUSBGetEndpointMult(uint32_t usbDeviceSpeed,
+                             const IOUSBEndpointDescriptor* descriptor,
+                             const IOUSBSuperSpeedEndpointCompanionDescriptor* companionDescriptor,
+                             const SuperSpeedPlusIsochronousEndpointCompanionDescriptor* sspCompanionDescriptor);
+#endif
+
+/*!
+ * @brief       Extract the interval of an endpoint descriptor
+ * @discussion  This method parses an endpoint descriptor and returns the service interval as n in (2^(n-1)) microframes
+ * @param       usbDeviceSpeed The operational speed of the device
+ * @param       descriptor The EndpointDescriptor to parse
+ * @return      uint32_t Encoded endpoint interval
+ */
+uint32_t IOUSBGetEndpointIntervalEncodedMicroframes(uint32_t usbDeviceSpeed, const IOUSBEndpointDescriptor* descriptor);
+
+/*!
+ * @brief       Extract the interval of an endpoint descriptor
+ * @discussion  This method parses an endpoint descriptor and returns the service interval in microframes
+ * @param       usbDeviceSpeed The operational speed of the device
+ * @param       descriptor The EndpointDescriptor to parse
+ * @return      uint32_t Endpoint interval in microframes
+ */
+uint32_t IOUSBGetEndpointIntervalMicroframes(uint32_t usbDeviceSpeed, const IOUSBEndpointDescriptor* descriptor);
+
+/*!
+ * @brief       Extract the interval of an endpoint descriptor
+ * @discussion  This method parses an endpoint descriptor and returns the service interval in frames
+ * @param       usbDeviceSpeed The operational speed of the device
+ * @param       descriptor The EndpointDescriptor to parse
+ * @return      uint32_t Endpoint interval in frames
+ */
+uint32_t IOUSBGetEndpointIntervalFrames(uint32_t usbDeviceSpeed, const IOUSBEndpointDescriptor* descriptor);
+
+/*!
+ * @brief       Extract the number of streams supported by an endpoint
+ * @discussion  This method parses endpoint descriptors and returns the number of streams supported as n in (2^n)
+ * @param       usbDeviceSpeed The operational speed of the device
+ * @param       descriptor The EndpointDescriptor to parse
+ * @param       companionDescriptor The SuperSpeedEndpointCompanionDescriptor to parse
+ * @return      uint32_t Encoded number of streams
+ */
+uint32_t IOUSBGetEndpointMaxStreamsEncoded(uint32_t usbDeviceSpeed, const IOUSBEndpointDescriptor* descriptor, const IOUSBSuperSpeedEndpointCompanionDescriptor* companionDescriptor);
+
+/*!
+ * @brief       Extract the number of streams supported by an endpoint
+ * @discussion  This method parses endpoint descriptors and returns the number of streams supported
+ * @param       usbDeviceSpeed The operational speed of the device
+ * @param       descriptor The EndpointDescriptor to parse
+ * @param       companionDescriptor The SuperSpeedEndpointCompanionDescriptor to parse
+ * @return      uint32_t Number of streams
+ */
+uint32_t IOUSBGetEndpointMaxStreams(uint32_t usbDeviceSpeed, const IOUSBEndpointDescriptor* descriptor, const IOUSBSuperSpeedEndpointCompanionDescriptor* companionDescriptor);
+
+/*!
+ * @brief       Extract the maximum bus current required by a configuration descriptor
+ * @discussion  This method parses a configuration descriptor and returns the number of milliamps required to power the device
+ * @param       usbDeviceSpeed The operational speed of the device
+ * @param       descriptor The ConfigurationDescriptor to parse
+ * @return      uint32_t milliamps required
+ */
+uint32_t IOUSBGetConfigurationMaxPowerMilliAmps(uint32_t usbDeviceSpeed, const IOUSBConfigurationDescriptor* descriptor);
+
+#ifdef  __cplusplus
+}
+#endif
+
+#endif /* AppleUSBStandard_h */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.h	2019-05-24 21:15:02.000000000 -0400
@@ -0,0 +1,522 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOUSBHostDevice.iig */
+
+/* IOUSBHostDevice.iig:1-19 */
+#ifndef _IOKIT_IOUSBHOSTDEVICE_H
+#define _IOKIT_IOUSBHOSTDEVICE_H
+
+#include <USBDriverKit/AppleUSBDefinitions.h>
+#include <DriverKit/OSAction.h>  /* .iig include */ 
+#include <DriverKit/IOService.h>  /* .iig include */ 
+#include <DriverKit/IOBufferMemoryDescriptor.h>  /* .iig include */ 
+
+class IOUSBHostInterface;
+
+/*!
+@iig implementation
+#if KERNEL
+#include <IOKit/usb/IOUSBHostDevice.h>
+#include <IOKit/usb/IOUSBHostInterface.h>
+#endif
+@iig end
+*/
+
+/* class IOUSBHostDevice IOUSBHostDevice.iig:20-352 */
+
+#define IOUSBHostDevice__GetDescriptor_ID            0xc769617535436f0eULL
+#define IOUSBHostDevice_Open_ID            0xe139dec6668972a6ULL
+#define IOUSBHostDevice_Close_ID            0xf5b5354a1a05c969ULL
+#define IOUSBHostDevice_CreateIOBuffer_ID            0xb5f78ffc0afa7e23ULL
+#define IOUSBHostDevice_CompleteAsyncDeviceRequest_ID            0xc489759689d7d751ULL
+#define IOUSBHostDevice_AsyncDeviceRequest_ID            0xb6ab02bb32783f83ULL
+#define IOUSBHostDevice_DeviceRequest_ID            0x862ae6f7392b79feULL
+#define IOUSBHostDevice_AbortDeviceRequests_ID            0xe0da9ed8caee6fbeULL
+#define IOUSBHostDevice_SetConfiguration_ID            0xa67a186949eaf68cULL
+#define IOUSBHostDevice_GetAddress_ID            0xb682fa0b4e80b1d3ULL
+#define IOUSBHostDevice_GetSpeed_ID            0xa2715c4284f99e61ULL
+#define IOUSBHostDevice_GetFrameNumber_ID            0xc660b158ed52fa93ULL
+#define IOUSBHostDevice_GetPortStatus_ID            0xa04ec9e19b0a96b7ULL
+#define IOUSBHostDevice_Reset_ID            0xd0fbe57a84270361ULL
+#define IOUSBHostDevice_CreateInterfaceIterator_ID            0xa7d9f292889bbb05ULL
+#define IOUSBHostDevice_DestroyInterfaceIterator_ID            0xc49102faaad2fb20ULL
+#define IOUSBHostDevice_CopyInterface_ID            0xcdb581972196795fULL
+
+#define IOUSBHostDevice__GetDescriptor_Args \
+        uint8_t type, \
+        uint8_t index, \
+        uint16_t languageID, \
+        uint8_t requestType, \
+        uint8_t requestRecipient, \
+        IOMemoryDescriptor * dataBuffer, \
+        uint16_t * bytesTransferred
+
+#define IOUSBHostDevice_Open_Args \
+        IOService * forClient, \
+        IOOptionBits options, \
+        uintptr_t arg
+
+#define IOUSBHostDevice_Close_Args \
+        IOService * forClient, \
+        IOOptionBits options
+
+#define IOUSBHostDevice_CreateIOBuffer_Args \
+        IOOptionBits options, \
+        uint64_t capacity, \
+        IOBufferMemoryDescriptor ** buffer
+
+#define IOUSBHostDevice_CompleteAsyncDeviceRequest_Args \
+        OSAction * action, \
+        IOReturn status, \
+        uint32_t bytesTransferred
+
+#define IOUSBHostDevice_AsyncDeviceRequest_Args \
+        IOService * forClient, \
+        uint8_t bmRequestType, \
+        uint8_t bRequest, \
+        uint16_t wValue, \
+        uint16_t wIndex, \
+        uint16_t wLength, \
+        IOMemoryDescriptor * dataBuffer, \
+        OSAction * completion, \
+        uint32_t completionTimeoutMs
+
+#define IOUSBHostDevice_DeviceRequest_Args \
+        IOService * forClient, \
+        uint8_t bmRequestType, \
+        uint8_t bRequest, \
+        uint16_t wValue, \
+        uint16_t wIndex, \
+        uint16_t wLength, \
+        IOMemoryDescriptor * dataBuffer, \
+        uint16_t * bytesTransferred, \
+        uint32_t completionTimeoutMs
+
+#define IOUSBHostDevice_AbortDeviceRequests_Args \
+        IOService * forClient, \
+        IOOptionBits options, \
+        IOReturn withError
+
+#define IOUSBHostDevice_SetConfiguration_Args \
+        uint8_t bConfigurationValue, \
+        bool matchInterfaces
+
+#define IOUSBHostDevice_GetAddress_Args \
+        uint8_t * address
+
+#define IOUSBHostDevice_GetSpeed_Args \
+        uint8_t * speed
+
+#define IOUSBHostDevice_GetFrameNumber_Args \
+        uint64_t * frameNumber, \
+        uint64_t * theTime
+
+#define IOUSBHostDevice_GetPortStatus_Args \
+        uint32_t * portStatus
+
+#define IOUSBHostDevice_Reset_Args \
+
+
+#define IOUSBHostDevice_CreateInterfaceIterator_Args \
+        uintptr_t * ref
+
+#define IOUSBHostDevice_DestroyInterfaceIterator_Args \
+        uintptr_t ref
+
+#define IOUSBHostDevice_CopyInterface_Args \
+        uintptr_t ref, \
+        IOUSBHostInterface ** interface
+
+#define IOUSBHostDevice_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOUSBHostDevice * self, const IORPC rpc);\
+\
+    kern_return_t\
+    _GetDescriptor(\
+        uint8_t type,\
+        uint8_t index,\
+        uint16_t languageID,\
+        uint8_t requestType,\
+        uint8_t requestRecipient,\
+        IOMemoryDescriptor * dataBuffer,\
+        uint16_t * bytesTransferred,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    Open(\
+        IOService * forClient,\
+        IOOptionBits options,\
+        uintptr_t arg,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    Close(\
+        IOService * forClient,\
+        IOOptionBits options,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    CreateIOBuffer(\
+        IOOptionBits options,\
+        uint64_t capacity,\
+        IOBufferMemoryDescriptor ** buffer,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    void\
+    CompleteAsyncDeviceRequest(\
+        OSAction * action,\
+        IOReturn status,\
+        uint32_t bytesTransferred,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    AsyncDeviceRequest(\
+        IOService * forClient,\
+        uint8_t bmRequestType,\
+        uint8_t bRequest,\
+        uint16_t wValue,\
+        uint16_t wIndex,\
+        uint16_t wLength,\
+        IOMemoryDescriptor * dataBuffer,\
+        OSAction * completion,\
+        uint32_t completionTimeoutMs,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    DeviceRequest(\
+        IOService * forClient,\
+        uint8_t bmRequestType,\
+        uint8_t bRequest,\
+        uint16_t wValue,\
+        uint16_t wIndex,\
+        uint16_t wLength,\
+        IOMemoryDescriptor * dataBuffer,\
+        uint16_t * bytesTransferred,\
+        uint32_t completionTimeoutMs,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    AbortDeviceRequests(\
+        IOService * forClient,\
+        IOOptionBits options,\
+        IOReturn withError,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetConfiguration(\
+        uint8_t bConfigurationValue,\
+        bool matchInterfaces,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    GetAddress(\
+        uint8_t * address,\
+        OSDispatchMethod supermethod = NULL) const;\
+\
+    kern_return_t\
+    GetSpeed(\
+        uint8_t * speed,\
+        OSDispatchMethod supermethod = NULL) const;\
+\
+    kern_return_t\
+    GetFrameNumber(\
+        uint64_t * frameNumber,\
+        uint64_t * theTime,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    GetPortStatus(\
+        uint32_t * portStatus,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    Reset(\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    CreateInterfaceIterator(\
+        uintptr_t * ref,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    DestroyInterfaceIterator(\
+        uintptr_t ref,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    CopyInterface(\
+        uintptr_t ref,\
+        IOUSBHostInterface ** interface,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    _GetDescriptor_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostDevice::*func)(IOUSBHostDevice__GetDescriptor_Args));\
+\
+    kern_return_t\
+    Open_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostDevice::*func)(IOUSBHostDevice_Open_Args));\
+\
+    kern_return_t\
+    Close_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostDevice::*func)(IOUSBHostDevice_Close_Args));\
+\
+    kern_return_t\
+    CreateIOBuffer_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostDevice::*func)(IOUSBHostDevice_CreateIOBuffer_Args));\
+\
+    kern_return_t\
+    CompleteAsyncDeviceRequest_Invoke(const IORPC rpc,\
+        void (IOUSBHostDevice::*func)(IOUSBHostDevice_CompleteAsyncDeviceRequest_Args));\
+\
+    kern_return_t\
+    AsyncDeviceRequest_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostDevice::*func)(IOUSBHostDevice_AsyncDeviceRequest_Args));\
+\
+    kern_return_t\
+    DeviceRequest_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostDevice::*func)(IOUSBHostDevice_DeviceRequest_Args));\
+\
+    kern_return_t\
+    AbortDeviceRequests_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostDevice::*func)(IOUSBHostDevice_AbortDeviceRequests_Args));\
+\
+    kern_return_t\
+    SetConfiguration_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostDevice::*func)(IOUSBHostDevice_SetConfiguration_Args));\
+\
+    kern_return_t\
+    GetAddress_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostDevice::*func)(IOUSBHostDevice_GetAddress_Args));\
+\
+    kern_return_t\
+    GetSpeed_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostDevice::*func)(IOUSBHostDevice_GetSpeed_Args));\
+\
+    kern_return_t\
+    GetFrameNumber_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostDevice::*func)(IOUSBHostDevice_GetFrameNumber_Args));\
+\
+    kern_return_t\
+    GetPortStatus_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostDevice::*func)(IOUSBHostDevice_GetPortStatus_Args));\
+\
+    kern_return_t\
+    Reset_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostDevice::*func)(IOUSBHostDevice_Reset_Args));\
+\
+    kern_return_t\
+    CreateInterfaceIterator_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostDevice::*func)(IOUSBHostDevice_CreateInterfaceIterator_Args));\
+\
+    kern_return_t\
+    DestroyInterfaceIterator_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostDevice::*func)(IOUSBHostDevice_DestroyInterfaceIterator_Args));\
+\
+    kern_return_t\
+    CopyInterface_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostDevice::*func)(IOUSBHostDevice_CopyInterface_Args));\
+\
+
+
+#define IOUSBHostDevice_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    _GetDescriptor_Impl(IOUSBHostDevice__GetDescriptor_Args);\
+\
+    kern_return_t\
+    Open_Impl(IOUSBHostDevice_Open_Args);\
+\
+    kern_return_t\
+    Close_Impl(IOUSBHostDevice_Close_Args);\
+\
+    kern_return_t\
+    CreateIOBuffer_Impl(IOUSBHostDevice_CreateIOBuffer_Args);\
+\
+    kern_return_t\
+    AsyncDeviceRequest_Impl(IOUSBHostDevice_AsyncDeviceRequest_Args);\
+\
+    kern_return_t\
+    DeviceRequest_Impl(IOUSBHostDevice_DeviceRequest_Args);\
+\
+    kern_return_t\
+    AbortDeviceRequests_Impl(IOUSBHostDevice_AbortDeviceRequests_Args);\
+\
+    kern_return_t\
+    SetConfiguration_Impl(IOUSBHostDevice_SetConfiguration_Args);\
+\
+    kern_return_t\
+    GetAddress_Impl(IOUSBHostDevice_GetAddress_Args);\
+\
+    kern_return_t\
+    GetSpeed_Impl(IOUSBHostDevice_GetSpeed_Args);\
+\
+    kern_return_t\
+    GetFrameNumber_Impl(IOUSBHostDevice_GetFrameNumber_Args);\
+\
+    kern_return_t\
+    GetPortStatus_Impl(IOUSBHostDevice_GetPortStatus_Args);\
+\
+    kern_return_t\
+    Reset_Impl(IOUSBHostDevice_Reset_Args);\
+\
+    kern_return_t\
+    CreateInterfaceIterator_Impl(IOUSBHostDevice_CreateInterfaceIterator_Args);\
+\
+    kern_return_t\
+    DestroyInterfaceIterator_Impl(IOUSBHostDevice_DestroyInterfaceIterator_Args);\
+\
+    kern_return_t\
+    CopyInterface_Impl(IOUSBHostDevice_CopyInterface_Args);\
+\
+
+
+#define IOUSBHostDevice_VirtualMethods \
+\
+public:\
+\
+    virtual kern_return_t\
+    CopyDescriptor(\
+        uint8_t type,\
+        uint16_t * length,\
+        uint8_t index,\
+        uint16_t languageID,\
+        uint8_t requestType,\
+        uint8_t requestRecipient,\
+        uint8_t * descriptor) APPLE_KEXT_OVERRIDE;\
+\
+    virtual const IOUSBDeviceDescriptor *\
+    CopyDeviceDescriptor(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual const IOUSBConfigurationDescriptor *\
+    CopyConfigurationDescriptor(\
+        uint8_t index) APPLE_KEXT_OVERRIDE;\
+\
+    virtual const IOUSBConfigurationDescriptor *\
+    CopyConfigurationDescriptorWithValue(\
+        uint8_t bConfigurationValue) APPLE_KEXT_OVERRIDE;\
+\
+    virtual const IOUSBConfigurationDescriptor *\
+    CopyConfigurationDescriptor(\
+        IOService * forClient) APPLE_KEXT_OVERRIDE;\
+\
+    virtual const IOUSBBOSDescriptor *\
+    CopyCapabilityDescriptors(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual const IOUSBStringDescriptor *\
+    CopyStringDescriptor(\
+        uint8_t index,\
+        uint16_t languageID) APPLE_KEXT_OVERRIDE;\
+\
+    virtual const IOUSBStringDescriptor *\
+    CopyStringDescriptor(\
+        uint8_t index) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOUSBHostDeviceMetaClass;
+extern OSClassLoadInformation IOUSBHostDevice_Class;
+
+class IOUSBHostDeviceMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+    virtual kern_return_t
+    Dispatch(const IORPC rpc) override;
+};
+
+#endif /* !KERNEL */
+
+#if !KERNEL
+
+class IOUSBHostDeviceInterface : public OSInterface
+{
+public:
+    virtual kern_return_t
+    CopyDescriptor(uint8_t type,
+        uint16_t * length,
+        uint8_t index,
+        uint16_t languageID,
+        uint8_t requestType,
+        uint8_t requestRecipient,
+        uint8_t * descriptor) = 0;
+
+    virtual const IOUSBDeviceDescriptor *
+    CopyDeviceDescriptor() = 0;
+
+    virtual const IOUSBConfigurationDescriptor *
+    CopyConfigurationDescriptor(uint8_t index) = 0;
+
+    virtual const IOUSBConfigurationDescriptor *
+    CopyConfigurationDescriptorWithValue(uint8_t bConfigurationValue) = 0;
+
+    virtual const IOUSBConfigurationDescriptor *
+    CopyConfigurationDescriptor(IOService * forClient) = 0;
+
+    virtual const IOUSBBOSDescriptor *
+    CopyCapabilityDescriptors() = 0;
+
+    virtual const IOUSBStringDescriptor *
+    CopyStringDescriptor(uint8_t index,
+        uint16_t languageID) = 0;
+
+    virtual const IOUSBStringDescriptor *
+    CopyStringDescriptor(uint8_t index) = 0;
+
+};
+
+struct IOUSBHostDevice_IVars;
+struct IOUSBHostDevice_LocalIVars;
+
+class IOUSBHostDevice : public IOService, public IOUSBHostDeviceInterface
+{
+#if !KERNEL
+    friend class IOUSBHostDeviceMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOUSBHostDevice_IVars * ivars;
+        IOUSBHostDevice_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = IOService;
+
+#if !KERNEL
+    IOUSBHostDevice_Methods
+    IOUSBHostDevice_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* IOUSBHostDevice.iig:354-355 */
+
+
+/* IOUSBHostDevice.iig:368- */
+
+#endif /* ! _IOKIT_IOUSBHOSTDEVICE_H */
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.iig	2019-05-24 21:13:06.000000000 -0400
@@ -0,0 +1,371 @@
+#ifndef _IOKIT_IOUSBHOSTDEVICE_H
+#define _IOKIT_IOUSBHOSTDEVICE_H
+
+#include <USBDriverKit/AppleUSBDefinitions.h>
+#include <DriverKit/OSAction.iig>
+#include <DriverKit/IOService.iig>
+#include <DriverKit/IOBufferMemoryDescriptor.iig>
+
+class IOUSBHostInterface;
+
+/*!
+@iig implementation
+#if KERNEL
+#include <IOKit/usb/IOUSBHostDevice.h>
+#include <IOKit/usb/IOUSBHostInterface.h>
+#endif
+@iig end
+*/
+
+class KERNEL IOUSBHostDevice: public IOService
+{
+public:
+    /*!
+     * @brief       Open a session to the IOUSBHostDevice
+     * @discussion  This method opens a session to an IOUSBHostDevice.  It will acquire the service's workloop lock.
+     *              Child IOUSBHostInterfaces may open simultaneous sessions, but only one other service may open a session.
+     * @param       forClient The IOService that is opening a session.
+     * @param       options See IOService.h
+     * @param       arg See IOService.h
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    Open (IOService   *forClient,
+          IOOptionBits options,
+          uintptr_t    arg);
+
+
+    /*!
+     * @brief       Close a session to the IOUSBHostDevice
+     * @discussion  This method closes an open session to an IOUSBHostDevice.  It will acquire the service's workloop lock,
+     *              abort any IO associated with the specified client, and may call commandSleep to allow processing of
+     *              aborted control requests before returning.
+     * @param       forClient The IOService that is closing its session.  Any IO associated with the specified client will
+     *              be aborted.
+     * @param       options See IOService.h
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    Close (IOService   *forClient,
+           IOOptionBits options);
+
+
+    /*!
+     * @brief       Retrieve a descriptor from the cache or the device
+     * @discussion  This method will search the descriptor cache for the descriptor that matches the input arguments.
+     *              If the descriptor is not in the cache, a GET_DESCRIPTOR control request (USB 2.0 9.4.3) will be issued
+     *              to retrieve the descriptor from the device.  If the device request is successful, the retrieved descriptor
+     *              will be added to the cache.
+     *              This method will acquire the service's workloop lock, and may call commandSleep to perform the GET_DESCRIPTOR
+     *              control request.
+     * @param       type <code>bDescriptorType</code> of the descriptor to find.
+     * @param       length Pointer to a uint16_t which will be updated with the length of the descriptor.  As input, used
+     *              as <code>wLength</code> when fetching variable-length configuration or BOS descriptors, or when fetching
+     *              nonstandard descriptor types.
+     * @param       index Descriptor index value.  Low byte of <code>wValue</code> of the SET_DESCRIPTOR control request (USB 2.0 9.4.8).
+     * @param       languageID Descriptor language ID.  <code>wIndex</code> of the SET_DESCRIPTOR control request (USB 2.0 9.4.8).
+     * @param       requestType tDeviceRequestType to be used for a GET_DESCRIPTOR control request.
+     * @param       requestRecipient tDeviceRequestRecipient to be used for a GET_DESCRIPTOR control request.
+     * @param       descriptor Pointer to the data to be updated with the retrieved descriptor.  Must be at least <code>length</code>
+     *              bytes.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    CopyDescriptor (uint8_t   type,
+                    uint16_t *length,
+                    uint8_t   index,
+                    uint16_t  languageID,
+                    uint8_t   requestType,
+                    uint8_t   requestRecipient,
+                    uint8_t  *descriptor) LOCALONLY;
+
+    /*!
+     * @brief       Return the device descriptor
+     * @discussion  This method uses getDescriptor to retrieve the device descriptor.
+     * @return      Pointer to the device descriptor, or NULL if the service is terminating.  It is the caller's
+     *              responsibility to free the returned descriptor.
+     */
+    virtual const IOUSBDeviceDescriptor *
+    CopyDeviceDescriptor (void) LOCALONLY;
+
+
+    /*!
+     * @brief       Return the configuration descriptor with the specified index
+     * @discussion  This method uses getDescriptor to retrieve a configuration descriptor.
+     * @param       index Descriptor index value
+     * @return      Pointer to the configuration descriptor if found. It is the caller's responsibility to free the
+     *              returned descriptor.
+     */
+    virtual const IOUSBConfigurationDescriptor *
+    CopyConfigurationDescriptor (uint8_t index) LOCALONLY;
+
+
+    /*!
+     * @brief       Return the configuration descriptor with the specified <code>bConfigurationValue</code>
+     * @discussion  This method uses getDescriptor to search for a configuration descriptor with a specific <code>bConfigurationValue</code> field.
+     * @param       bConfigurationValue Value to match
+     * @return      Pointer to the configuration descriptor if found.  It is the caller's responsibility to free the
+     *              returned descriptor.
+     */
+    virtual const IOUSBConfigurationDescriptor *
+    CopyConfigurationDescriptorWithValue (uint8_t bConfigurationValue) LOCALONLY;
+
+
+    /*!
+     * @brief       Return the currently selected configuration descriptor
+     * @discussion  This method uses getDescriptor to return the configuration descriptor currently selected after a successful setConfiguration call
+     * @return      Pointer to the configuration descriptor if found, or NULL if the device is not configured. It is the
+     *              caller's responsibility to free the returned descriptor.
+     */
+    virtual const IOUSBConfigurationDescriptor *
+    CopyConfigurationDescriptor (IOService *forClient) LOCALONLY;
+
+
+    /*!
+     * @brief       Return the capability descriptors of the device
+     * @discussion  This method uses getDescriptor to return the device's BOS descriptors
+     * @return      Pointer to the BOS descriptor if found, otherwise NULL.  It is the caller's responsibility to free the
+     *              returned descriptor.  It is the caller's responsibility to free the returned descriptor.
+     */
+    virtual const IOUSBBOSDescriptor *
+    CopyCapabilityDescriptors (void) LOCALONLY;
+
+
+    /*!
+     * @brief       Return a string descriptor from the device
+     * @discussion  This method uses getDescriptor to return a string descriptor.
+     * @param       index Descriptor index value.  Low byte of <code>wValue</code> of the SET_DESCRIPTOR control request (USB 2.0 9.4.8).
+     * @param       languageID Descriptor language ID.  <code>wIndex</code> of the SET_DESCRIPTOR control request (USB 2.0 9.4.8).     *
+     * @return      Pointer to the descriptor if found.  It is the caller's responsibility to free the returned descriptor.
+     */
+    virtual const IOUSBStringDescriptor *
+    CopyStringDescriptor (uint8_t  index,
+                          uint16_t languageID) LOCALONLY;
+
+    /*!
+     * @brief       Return a string descriptor from the device. Uses default language of US English.
+     * @discussion  This method uses getDescriptor to return a string descriptor.
+     * @param       index Descriptor index value.  Low byte of <code>wValue</code> of the SET_DESCRIPTOR control request (USB 2.0 9.4.8).
+     * @return      Pointer to the descriptor if found.  It is the caller's responsibility to free the returned descriptor.
+     */
+    virtual const IOUSBStringDescriptor *
+    CopyStringDescriptor (uint8_t  index) LOCALONLY;
+
+    
+    /*!
+     * @brief       Allocate a buffer to be used for I/O
+     * @discussion  This method will allocate an IOBufferMemoryDescriptor optimized for use by the underlying controller hardware.  A buffer allocated by this method will not be bounced to perform DMA operations.
+     * @param       options kIODirectionOut, kIODirectionIn to set the direction of the I/O transfer.
+     * @param       capacity Size of the buffer to allocate
+     * @param       Pointer to a Pointer to an IOBufferMemoryDescriptor. Passes out a valid pointer upon success.
+     * @return      KERN_SUCCESS if the completion will be called in the future, otherwise error
+     */
+    virtual kern_return_t
+    CreateIOBuffer (IOOptionBits   options,
+                    uint64_t capacity,
+                    IOBufferMemoryDescriptor ** buffer);
+
+    /*!
+     * @brief       Type definition for asynchronous completion routines.
+     * @param       action Pointer to the OSAction object of the async request
+     * @param       status Result of the operation
+     * @param       actualByteCount Byte could of the completed data phase.
+     * @return      void
+     */
+    virtual void
+    CompleteAsyncDeviceRequest (OSAction              *action TARGET,
+                                IOReturn              status,
+                                uint32_t              bytesTransferred) = 0;
+
+
+    /*!
+     * @brief       Enqueue a request on the default control endpoint
+     * @discussion  This method will enqueue an asynchronous request on the default control endpoint.  If successful,
+     *              the provided completion routine will be called to report the status of the completed IO.  See USB 2.0 9.3.
+     * @param       forClient The service with an open session issuing the request.
+     * @param       bmRequestType The characteristics of the device request.  See USBmakebmRequestType() macro for constructing.
+     * @param       bRequest The specific request
+     * @param       wValue Data specific to the request
+     * @param       wIndex Data specific to the request
+     * @param       wLength Number of bytes to transfer if there is a data stage.
+     * @param       dataBuffer An IOMemoryDescriptor* defining the memory to use for the request's data phase.
+     * @param       completion Pointer to an OSAction object defining the callback.
+     *  <code>
+     *  OSAction *callback;
+     *
+     *  ret = OSAction::Create(this,
+     *                     <YourDriver>_DeviceRequestComplete_ID,
+     *                     IOUSBHostDevice_CompleteAsyncDeviceRequest_ID,
+     *                     sizeof(<YourDriver>CallbackContext),
+     *                     &callback);
+     *  </code>
+     * @param       completionTimeoutMs Timeout of the request in milliseconds.  If 0, the request will never timeout.
+     * @return      KERN_SUCCESS if the completion will be called in the future, otherwise error
+     */
+    virtual kern_return_t
+    AsyncDeviceRequest (IOService                     *forClient,
+                        uint8_t                        bmRequestType,
+                        uint8_t                        bRequest,
+                        uint16_t                       wValue,
+                        uint16_t                       wIndex,
+                        uint16_t                       wLength,
+                        IOMemoryDescriptor            *dataBuffer,
+                        OSAction                      *completion TYPE(CompleteAsyncDeviceRequest),
+                        uint32_t                       completionTimeoutMs);
+
+
+    /*!
+     * @brief       Send a request on the default control endpoint
+     * @discussion  This method will send a synchronous request on the default control endpoint, and will not return until
+     *              the request is complete.  This method will acquire the service's workloop lock, and will call commandSleep
+     *              to send the control request.  See USB 2.0 9.3.
+     * @param       forClient The service with an open session issuing the request.
+     * @param       bmRequestType The characteristics of the device request.  See USBmakebmRequestType() macro for constructing.
+     * @param       bRequest The specific request
+     * @param       wValue Data specific to the request
+     * @param       wIndex Data specific to the request
+     * @param       wLength Number of bytes to transfer if there is a data stage.
+     * @param       dataBuffer An IOMemoryDescriptor* defining the memory to use for the request's data phase.
+     * @param       bytesTransferred A uint32_t pointer which will be updated with the byte count of the completed data phase.
+     * @param       completionTimeoutMs Timeout of the request in milliseconds.  If 0, the request will never timeout.
+     * @return      KERN_SUCCESS if the completion will be called in the future, otherwise error
+     */
+    virtual kern_return_t
+    DeviceRequest (IOService          *forClient,
+                   uint8_t             bmRequestType,
+                   uint8_t             bRequest,
+                   uint16_t            wValue,
+                   uint16_t            wIndex,
+                   uint16_t            wLength,
+                   IOMemoryDescriptor *dataBuffer,
+                   uint16_t           *bytesTransferred,
+                   uint32_t            completionTimeoutMs);
+
+
+    /*!
+     * @brief       Abort device requests made via the @link deviceRequest @/link methods by <code>forClient</code>
+     * @discussion  This method will abort any requests associated with a specific client made via the @link AsyncDeviceRequest @/link methods.
+     *              It will not abort requests made by other clients.
+     * @param       forClient Client which issued the requests
+     * @param       options IOUSBHostIOSource::tAbortOptions
+     * @param       withError IOReturn error value to return with the requests.  The default value of kIOReturnAborted should be used.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    AbortDeviceRequests (IOService   *forClient,
+                         IOOptionBits options,
+                         IOReturn     withError);
+
+
+
+    /*!
+     * @brief       Select a new configuration for the device
+     * @discussion  This method will select a new configuration for a device.  If the device was previously configured all child
+     *              interfaces will be terminated prior to setting the new configuration.  This method will send the SET_CONFIGURATION
+     *              control request (USB 2.0 9.4.7) to the device.
+     *              This method will acquire the service's workloop lock, and may call commandSleep to perform the SET_CONFIGURATION control request.
+     * @param       bConfigurationValue Configuration to select
+     * @param       matchInterfaces If true, any interfaces within the new configuration will be registered for matching.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    SetConfiguration (uint8_t bConfigurationValue,
+                      bool    matchInterfaces);
+
+
+    /*!
+     * @brief   Retrieve the device's address
+     * @param   address uint8_t pointer to be updated with the device's address.
+     * @return  KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    GetAddress (uint8_t *address) const;
+
+
+    /*!
+     * @brief       Retrieve the device's operational speed
+     * @param       speed uint8_t pointer to be updated with the device's operational speed.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    GetSpeed (uint8_t *speed) const;
+
+
+    /*!
+     * @brief       Return the current frame number of the USB controller
+     * @description This method will return the current frame number of the USB controller, omitting microframe.
+     *              This is most useful for scheduling future isochronous requests.
+     * @param       frameNumber uint64_t pointer to be updated with the current frame number
+     * @param       theTime If not NULL, this will be updated with the current system time
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    GetFrameNumber (uint64_t     *frameNumber,
+                    uint64_t *theTime);
+
+    /*!
+     * @brief       Return the current port status
+     * @discussion  Combination of IOUSBHostPortStatus values
+     * @param       uint32_t pointer to be updated with port status
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    GetPortStatus(uint32_t * portStatus);
+
+    /*!
+     * @brief       Terminate the device and attempt to reenumerate it
+     * @discussion  This function will reset and attempt to reenumerate the USB device.  The current IOUSBHostDevice
+     *              object and all of its children will be terminated.  A new IOUSBHostDevice object will be created
+     *              and registered if the reset is successful and the previous object has finished terminating.
+     *              This function may not be called from the port workloop thread.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    Reset ();
+    
+    /*!
+     * @brief       Create a child interface interator
+     * @discussion  This iterator is used to retrieve all the IOUSBHostInterface * children belonging to this device
+     * @param       pointer to an opaque representation of the iterator
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    CreateInterfaceIterator(uintptr_t * ref);
+
+    /*!
+     * @brief       Destroy a child interface interator.
+     * @discussion  Used to destroy iterator created by CreateInterfaceIterator()
+     * @param       opaque representation of the iterator
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    DestroyInterfaceIterator(uintptr_t ref);
+
+    /*!
+     * @brief       Get the next IOUSBHostIterface * child associated with this IOUSBHostDevice
+     * @discussion  Keep calling this until NULL is returned via the the interface**
+     * @param       IOUSBHostInterface ** used to return the next interface
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    CopyInterface(uintptr_t ref, IOUSBHostInterface ** interface);
+    
+};
+
+
+class
+EXTENDS (IOUSBHostDevice) IOUSBHostDevicePrivate
+{
+    virtual kern_return_t
+    _GetDescriptor (uint8_t             type,
+                    uint8_t             index,
+                    uint16_t            languageID,
+                    uint8_t             requestType,
+                    uint8_t             requestRecipient,
+                    IOMemoryDescriptor *dataBuffer,
+                    uint16_t           *bytesTransferred);
+};
+
+
+#endif /* ! _IOKIT_IOUSBHOSTDEVICE_H */
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostFamilyDefinitions.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostFamilyDefinitions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostFamilyDefinitions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostFamilyDefinitions.h	2019-05-24 21:15:01.000000000 -0400
@@ -0,0 +1,222 @@
+/*
+ * Copyright (c) 1998-2016 Apple Inc. All rights reserved.
+ *
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
+ *
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. The rights granted to you under the License
+ * may not be used to create, or enable the creation or redistribution of,
+ * unlawful or unlicensed copies of an Apple operating system, or to
+ * circumvent, violate, or enable the circumvention or violation of, any
+ * terms of an Apple operating system software license agreement.
+ *
+ * Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this file.
+ *
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ *
+ * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
+ */
+
+/*!
+   @header     IOUSBHostFamilyDefinitions.h
+   @brief      Definitions used for the IOUSBHostFamily
+   !*/
+
+#ifndef IOUSBHostFamily_IOUSBHostFamilyDefinitions_h
+#define IOUSBHostFamily_IOUSBHostFamilyDefinitions_h
+
+#define IOUSBHostFamilyBit(bit)                     ((uint32_t)(1) << bit)
+#define IOUSBHostFamilyBitRange(start, end)         (~(((uint32_t)(1) << start) - 1) & (((uint32_t)(1) << end) | (((uint32_t)(1) << end) - 1)))
+#define IOUSBHostFamilyBitRange64(start, end)       (~(((uint64_t)(1) << start) - 1) & (((uint64_t)(1) << end) | (((uint64_t)(1) << end) - 1)))
+#define IOUSBHostFamilyBitRangePhase(start, end)    (start)
+
+#define iokit_usb_codemask                          IOUSBHostFamilyBitRange(0, 11)
+#define iokit_usbhost_group                         (1 << IOUSBHostFamilyBitRangePhase(12, 13))
+#define iokit_usblegacy_group                       (0 << IOUSBHostFamilyBitRangePhase(12, 13))
+#define iokit_usbhost_err(message)                  ((IOReturn)(iokit_family_err(sub_iokit_usb, iokit_usbhost_group | (message & iokit_usb_codemask))))
+#define iokit_usbhost_msg(message)                  ((uint32_t)(iokit_family_msg(sub_iokit_usb, iokit_usbhost_group | (message & iokit_usb_codemask))))
+#define iokit_usblegacy_err_msg(message)            ((uint32_t)(sys_iokit | sub_iokit_usb | message))
+
+/*!
+   @definedblock  IOUSBHostFamily message codes
+   @discussion    Messages passed between USB services using the <code>IOService::message</code> API.
+ */
+#define kUSBHostMessageConfigurationSet             iokit_usbhost_msg(0x00) // 0xe0005000  IOUSBHostDevice -> clients upon a setConfiguration call.
+#define kUSBHostMessageRenegotiateCurrent           iokit_usbhost_msg(0x01) // 0xe0005001  Request clients to renegotiate bus current allocations
+
+#define kUSBHostReturnPipeStalled                   iokit_usbhost_err(0x0)  // 0xe0005000  Pipe has issued a STALL handshake.  Use clearStall to clear this condition.
+#define kUSBHostReturnNoPower                       iokit_usbhost_err(0x1)  // 0xe0005001  A setConfiguration call was not able to succeed because all configurations require more power than is available.
+
+/*!
+ * @enum       tIOUSBHostConnectionSpeed
+ * @brief      Connection speeds reported in kUSBHostMatchingPropertySpeed
+ * @discussion This enumeration matches the default speed ID mappings defined in XHCI 1.0 Table 147.
+ * @constant   kIOUSBHostConnectionSpeedNone No device is connected
+ * @constant   kIOUSBHostConnectionSpeedFull A full-speed (12 Mb/s) device is connected
+ * @constant   kIOUSBHostConnectionSpeedLow A low-speed (1.5 Mb/s) device is connected
+ * @constant   kIOUSBHostConnectionSpeedHigh A high-speed (480 Mb/s) device is connected)
+ * @constant   kIOUSBHostConnectionSpeedSuper A superspeed (5 Gb/s) device is connected)
+ * @constant   kIOUSBHostConnectionSpeedSuperPlus A superspeed (10 Gb/s) device is connected)
+ */
+enum tIOUSBHostConnectionSpeed
+{
+    kIOUSBHostConnectionSpeedNone      = 0,
+    kIOUSBHostConnectionSpeedFull      = 1,
+    kIOUSBHostConnectionSpeedLow       = 2,
+    kIOUSBHostConnectionSpeedHigh      = 3,
+    kIOUSBHostConnectionSpeedSuper     = 4,
+    kIOUSBHostConnectionSpeedSuperPlus = 5,
+    kIOUSBHostConnectionSpeedCount     = 6
+};
+
+#pragma mark Registry property names
+
+#define kUSBHostMatchingPropertySpeed                           "USBSpeed"
+#define kUSBHostMatchingPropertyPortType                        "USBPortType"
+
+#define kUSBHostMatchingPropertyVendorID                        "idVendor"
+#define kUSBHostMatchingPropertyProductID                       "idProduct"
+#define kUSBHostMatchingPropertyProductIDMask                   "idProductMask"
+#define kUSBHostMatchingPropertyProductIDArray                  "idProductArray"
+#define kUSBHostMatchingPropertyDeviceClass                     "bDeviceClass"
+#define kUSBHostMatchingPropertyDeviceSubClass                  "bDeviceSubClass"
+#define kUSBHostMatchingPropertyDeviceProtocol                  "bDeviceProtocol"
+#define kUSBHostMatchingPropertyDeviceReleaseNumber             "bcdDevice"
+#define kUSBHostMatchingPropertyConfigurationValue              "bConfigurationValue"
+#define kUSBHostMatchingPropertyInterfaceClass                  "bInterfaceClass"
+#define kUSBHostMatchingPropertyInterfaceSubClass               "bInterfaceSubClass"
+#define kUSBHostMatchingPropertyInterfaceProtocol               "bInterfaceProtocol"
+#define kUSBHostMatchingPropertyInterfaceNumber                 "bInterfaceNumber"
+
+#define kUSBHostPropertyLocationID                              "locationID"
+#define kUSBHostPropertyDebugOptions                            "kUSBDebugOptions"
+#define kUSBHostPropertyWakePowerSupply                         "kUSBWakePowerSupply"
+#define kUSBHostPropertySleepPowerSupply                        "kUSBSleepPowerSupply"
+#define kUSBHostPropertyWakePortCurrentLimit                    "kUSBWakePortCurrentLimit"
+#define kUSBHostPropertySleepPortCurrentLimit                   "kUSBSleepPortCurrentLimit"
+#define kUSBHostPropertyFailedRemoteWake                        "kUSBFailedRemoteWake"
+#define kUSBHostPropertyBusCurrentPoolID                        "UsbBusCurrentPoolID"
+#define kUSBHostPropertySmcBusCurrentPoolID                     "UsbSmcBusCurrentPoolID"
+#define kUSBHostPropertyUserClientEntitlementRequired           "UsbUserClientEntitlementRequired"
+#define kUSBHostPropertyUserClientEnableReset                   "kUSBLegacyForceReEnumerate"    // TODO: Rename this
+#define kUSBHostPropertyUserClientOwningTaskName                "UsbUserClientOwningTaskName"
+#define kUSBHostPropertyForcePower                              "UsbForcePower"
+
+#define kUSBHostDevicePropertyVendorString                      "kUSBVendorString"
+#define kUSBHostDevicePropertySerialNumberString                "kUSBSerialNumberString"
+#define kUSBHostDevicePropertyContainerID                       "kUSBContainerID"
+#define kUSBHostDevicePropertyFailedRequestedPower              "kUSBFailedRequestedPower"
+#define kUSBHostDevicePropertyResumeRecoveryTime                "kUSBResumeRecoveryTime"
+#define kUSBHostDevicePropertyPreferredConfiguration            "kUSBPreferredConfiguration"
+#define kUSBHostDevicePropertyPreferredRecoveryConfiguration    "kUSBPreferredRecoveryConfiguration"
+#define kUSBHostDevicePropertyCurrentConfiguration              "kUSBCurrentConfiguration"
+#define kUSBHostDevicePropertyRemoteWakeOverride                "kUSBRemoteWakeOverride"
+#define kUSBHostDevicePropertyConfigurationDescriptorOverride   "kUSBConfigurationDescriptorOverride"
+#define kUSBHostDevicePropertyDeviceDescriptorOverride          "kUSBDeviceDescriptorOverride"
+#define kUSBHostDevicePropertyConfigurationCurrentOverride      "kUSBConfigurationCurrentOverride"
+#define kUSBHostDevicePropertyResetDurationOverride             "kUSBResetDurationOverride"
+#define kUSBHostDevicePropertyDesiredChargingCurrent            "kUSBDesiredChargingCurrent"
+#define kUSBHostDevicePropertyDescriptorOverride                "kUSBDescriptorOverride"
+#define kUSBHostDescriptorOverrideVendorStringIndex             "UsbDescriptorOverrideVendorStringIndex"
+#define kUSBHostDescriptorOverrideProductStringIndex            "UsbDescriptorOverrideProductStringIndex"
+#define kUSBHostDescriptorOverrideSerialNumberStringIndex       "UsbDescriptorOverrideSerialNumberStringIndex"
+#define kUSBHostDevicePropertyDeviceECID                        "kUSBDeviceECID"
+#define kUSBHostDevicePropertyEnableLPM                         "kUSBHostDeviceEnableLPM"
+#define kUSBHostDevicePropertyDisablePortLPM                    "kUSBHostDeviceDisablePortLPM"         // Disable port initiated LPM for this device
+
+#define kUSBHostBillboardDevicePropertyNumberOfAlternateModes   "bNumberOfAlternateModes"
+#define kUSBHostBillboardDevicePropertyPreferredAlternateMode   "bPreferredAlternateMode"
+#define kUSBHostBillboardDevicePropertyVCONNPower               "VCONNPower"
+#define kUSBHostBillboardDevicePropertyConfigured               "bmConfigured"
+#define kUSBHostBillboardDevicePropertyAdditionalFailureInfo    "bAdditonalFailureInfo"
+#define kUSBHostBillboardDevicePropertyBcdVersion               "BcdVersion"
+#define kUSBHostBillboardDevicePropertySVID                     "wSVID"
+#define kUSBHostBillboardDevicePropertyAlternateMode            "bAlternateMode"
+#define kUSBHostBillboardDevicePropertyAlternateModeStringIndex "iAlternateModeString"
+#define kUSBHostBillboardDevicePropertyAlternateModeString      "AlternateModeString"
+#define kUSBHostBillboardDevicePropertyAddtionalInfoURLIndex    "iAddtionalInfoURL"
+#define kUSBHostBillboardDevicePropertyAddtionalInfoURL         "AddtionalInfoURL"
+#define kUSBHostBillboardDevicePropertydwAlternateModeVdo       "dwAlternateModeVdo"
+
+#define kUSBHostInterfacePropertyAlternateSetting               "bAlternateSetting"
+
+#define kUSBHostPortPropertyOvercurrent                         "UsbHostPortOvercurrent"
+#define kUSBHostPortPropertyPortNumber                          "port"
+#define kUSBHostPortPropertyRemovable                           "removable"
+#define kUSBHostPortPropertyTestMode                            "kUSBTestMode"
+#define kUSBHostPortPropertySimulateInterrupt                   "kUSBSimulateInterrupt"
+#define kUSBHostPortPropertyBusCurrentAllocation                "kUSBBusCurrentAllocation"
+#define kUSBHostPortPropertyBusCurrentSleepAllocation           "kUSBBusCurrentSleepAllocation"
+#define kUSBHostPortPropertyConnectable                         "UsbConnectable"
+#define kUSBHostPortPropertyConnectorType                       "UsbConnector"
+#define kUSBHostPortPropertyMux                                 "UsbMux"
+#define kUSBHostPortPropertyCompanionIndex                      "kUSBCompanionIndex"
+#define kUSBHostPortPropertyDisconnectInterval                  "kUSBDisconnectInterval"
+#define kUSBHostPortPropertyUsbCPortNumber                      "UsbCPortNumber"
+#define kUSBHostPortPropertyCompanionPortNumber                 "UsbCompanionPortNumber"                // OSData  key to set/get the port number of the companion port
+#define kUSBHostPortPropertyPowerSource                         "UsbPowerSource"
+
+#define kUSBHostHubPropertyPowerSupply                          "kUSBHubPowerSupply"                    // OSNumber mA available for downstream ports, 0 for bus-powered
+#define kUSBHostHubPropertyIdlePolicy                           "kUSBHubIdlePolicy"                     // OSNumber ms to be used as device idle policy
+#define kUSBHostHubPropertyStartupDelay                         "kUSBHubStartupDelay"                   // OSNumber ms delay before creating downstream ports
+#define kUSBHostHubPropertyPortSequenceDelay                    "kUSBHubPortSequenceDelay"              // OSNumber ms delay between port creation
+#define kUSBHostHubPropertyHubPowerSupplyType                   "kUSBHubPowerSupplyType"                // OSNumber for tPowerSupply hub is, 2 for bus-powered, 1 for self
+
+#define kUSBHostControllerPropertyIsochronousRequiresContiguous "kUSBIsochronousRequiresContiguous"
+#define kUSBHostControllerPropertySleepSupported                "kUSBSleepSupported"
+#define kUSBHostControllerPropertyRTD3Supported                 "UsbRTD3Supported"
+#define kUSBHostControllerPropertyMuxEnabled                    "kUSBMuxEnabled"
+#define kUSBHostControllerPropertyCompanion                     "kUSBCompanion"                         // OSBoolean false to disable all companion controllers
+#define kUSBHostControllerPropertyLowSpeedCompanion             "kUSBLowSpeedCompanion"                 // OSBoolean false to disable low-speed companion controller
+#define kUSBHostControllerPropertyFullSpeedCompanion            "kUSBFullSpeedCompanion"                // OSBoolean false to disable full-speed companion controller
+#define kUSBHostControllerPropertyHighSpeedCompanion            "kUSBHighSpeedCompanion"                // OSBoolean false to disable high-speed companion controller
+#define kUSBHostControllerPropertySuperSpeedCompanion           "kUSBSuperSpeedCompanion"               // OSBoolean false to disable superspeed companion controller
+#define kUSBHostControllerPropertyRevision                      "Revision"                              // OSData    Major/minor revision number of controller
+#define kUSBHostControllerPropertyCompanionControllerName       "UsbCompanionControllerName"            // OSString  key to set/get the name of the service, i.e. companion controller dictionary.
+#define kUSBHostControllerPropertyDisableUSB3LPM                "kUSBHostControllerDisableUSB3LPM"      // OSBoolean true to disable USB3 LPM on a given controller
+#define kUSBHostControllerPropertyDisableUSB2LPM                "kUSBHostControllerDisableUSB2LPM"      // OSBoolean true to disable USB2 LPM on a given controller
+#define kUSBHostControllerPropertyDisableWakeSources            "UsbHostControllerDisableWakeSources"   // OSBoolean true to disable connect/disconnect/overcurrent wake sources
+#define kUSBHostControllerPropertyPersistFullSpeedIsochronous   "UsbHostControllerPersistFullSpeedIsochronous"  // OSBoolean true to reduce commands related to full-speed isochronous endpoints
+
+#define kUSBHostPortPropertyExternalDeviceResetController       "kUSBHostPortExternalDeviceResetController"
+#define kUSBHostPortPropertyExternalDevicePowerController       "kUSBHostPortExternalDevicePowerController"
+
+#define kUSBHostPortPropertyCardReader                          "kUSBHostPortPropertyCardReader"
+#define kUSBHostPortPropertyCardReaderValidateDescriptors       "kUSBHostPortPropertyCardReaderValidateDescriptors"
+
+#define kUSBHostPortPropertyOffset                              "kUSBHostPortPropertyOffset"
+
+#define kIOUSBHostDeviceClassName                               "IOUSBHostDevice"
+#define kIOUSBHostInterfaceClassName                            "IOUSBHostInterface"
+
+// for IOUSBLib compatibility
+#define kUSBHostDevicePropertyAddress                           "kUSBAddress"
+#define kUSBHostDevicePropertyManufacturerStringIndex           "iManufacturer"
+#define kUSBHostDevicePropertySerialNumberStringIndex           "iSerialNumber"
+#define kUSBHostDevicePropertyProductStringIndex                "iProduct"
+#define kUSBHostDevicePropertyProductString                     "kUSBProductString"
+#define kUSBHostDevicePropertyNumConfigs                        "bNumConfigurations"
+#define kUSBHostDevicePropertyMaxPacketSize                     "bMaxPacketSize0"
+#define kUSBHostDevicePropertyStandardVersion                   "bcdUSB"
+
+#define kUSBHostInterfacePropertyStringIndex                    "iInterface"
+#define kUSBHostInterfacePropertyString                         "kUSBString"
+#define kUSBHostInterfacePropertyNumEndpoints                   "bNumEndpoints"
+
+// Legacy power properties
+#define kAppleMaxPortCurrent                                    "AAPL,current-available"
+#define kAppleCurrentExtra                                      "AAPL,current-extra"
+#define kAppleMaxPortCurrentInSleep                             "AAPL,max-port-current-in-sleep"
+#define kAppleCurrentExtraInSleep                               "AAPL,current-extra-in-sleep"
+#define kAppleExternalConnectorBitmap                           "AAPL,ExternalConnectorBitmap"
+
+#endif /* IOUSBHostFamily_IOUSBHostFamilyDefinitions_h */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.h	2019-05-24 21:15:02.000000000 -0400
@@ -0,0 +1,377 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOUSBHostInterface.iig */
+
+/* IOUSBHostInterface.iig:1-19 */
+#ifndef _IOKIT_IOUSBHOSTINTERFACE_H
+#define _IOKIT_IOUSBHOSTINTERFACE_H
+
+#include <USBDriverKit/AppleUSBDefinitions.h>
+#include <DriverKit/OSAction.h>  /* .iig include */ 
+#include <DriverKit/IOService.h>  /* .iig include */ 
+#include <DriverKit/IOMemoryDescriptor.h>  /* .iig include */ 
+#include <USBDriverKit/IOUSBHostPipe.h>  /* .iig include */ 
+#include <USBDriverKit/IOUSBHostDevice.h>  /* .iig include */ 
+#include <DriverKit/IOBufferMemoryDescriptor.h>  /* .iig include */ 
+
+/*!
+@iig implementation
+#if KERNEL
+#include <IOKit/usb/IOUSBHostInterface.h>
+#endif
+@iig end
+*/
+
+/* class IOUSBHostInterface IOUSBHostInterface.iig:20-236 */
+
+#define IOUSBHostInterface__GetInterfaceDescriptorHeader_ID            0x9434ede8968ad899ULL
+#define IOUSBHostInterface_Open_ID            0xe1d4ddd5e2cbe425ULL
+#define IOUSBHostInterface_Close_ID            0xcc4d8955a6ca402dULL
+#define IOUSBHostInterface_GetFrameNumber_ID            0xa54dc3018b39ad1dULL
+#define IOUSBHostInterface_CopyPipe_ID            0x86bb6756a5becea0ULL
+#define IOUSBHostInterface_SelectAlternateSetting_ID            0xbf28ca8ee6edc0d3ULL
+#define IOUSBHostInterface_GetPortStatus_ID            0xbed0143a5a239d9cULL
+#define IOUSBHostInterface_SetIdlePolicy_ID            0x832000ee4e988f9fULL
+#define IOUSBHostInterface_GetIdlePolicy_ID            0xc5f9b873ec9e7322ULL
+#define IOUSBHostInterface_CopyDevice_ID            0xba535ca623a6536cULL
+
+#define IOUSBHostInterface__GetInterfaceDescriptorHeader_Args \
+        IOUSBInterfaceDescriptor * descriptor
+
+#define IOUSBHostInterface_Open_Args \
+        IOService * forClient, \
+        IOOptionBits options, \
+        uint8_t * arg
+
+#define IOUSBHostInterface_Close_Args \
+        IOService * forClient, \
+        IOOptionBits options
+
+#define IOUSBHostInterface_GetFrameNumber_Args \
+        uint64_t * frameNumber, \
+        uint64_t * theTime
+
+#define IOUSBHostInterface_CopyPipe_Args \
+        uint8_t address, \
+        IOUSBHostPipe ** pipe
+
+#define IOUSBHostInterface_SelectAlternateSetting_Args \
+        uint8_t bAlternateSetting
+
+#define IOUSBHostInterface_GetPortStatus_Args \
+        uint32_t * portStatus
+
+#define IOUSBHostInterface_SetIdlePolicy_Args \
+        uint32_t deviceIdleTimeout
+
+#define IOUSBHostInterface_GetIdlePolicy_Args \
+        uint32_t * deviceIdleTimeout
+
+#define IOUSBHostInterface_CopyDevice_Args \
+        IOUSBHostDevice ** device
+
+#define IOUSBHostInterface_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOUSBHostInterface * self, const IORPC rpc);\
+\
+    kern_return_t\
+    _GetInterfaceDescriptorHeader(\
+        IOUSBInterfaceDescriptor * descriptor,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    Open(\
+        IOService * forClient,\
+        IOOptionBits options,\
+        uint8_t * arg,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    Close(\
+        IOService * forClient,\
+        IOOptionBits options,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    GetFrameNumber(\
+        uint64_t * frameNumber,\
+        uint64_t * theTime,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    CopyPipe(\
+        uint8_t address,\
+        IOUSBHostPipe ** pipe,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SelectAlternateSetting(\
+        uint8_t bAlternateSetting,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    GetPortStatus(\
+        uint32_t * portStatus,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetIdlePolicy(\
+        uint32_t deviceIdleTimeout,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    GetIdlePolicy(\
+        uint32_t * deviceIdleTimeout,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    CopyDevice(\
+        IOUSBHostDevice ** device,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    _GetInterfaceDescriptorHeader_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostInterface::*func)(IOUSBHostInterface__GetInterfaceDescriptorHeader_Args));\
+\
+    kern_return_t\
+    Open_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostInterface::*func)(IOUSBHostInterface_Open_Args));\
+\
+    kern_return_t\
+    Close_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostInterface::*func)(IOUSBHostInterface_Close_Args));\
+\
+    kern_return_t\
+    GetFrameNumber_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostInterface::*func)(IOUSBHostInterface_GetFrameNumber_Args));\
+\
+    kern_return_t\
+    CopyPipe_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostInterface::*func)(IOUSBHostInterface_CopyPipe_Args));\
+\
+    kern_return_t\
+    SelectAlternateSetting_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostInterface::*func)(IOUSBHostInterface_SelectAlternateSetting_Args));\
+\
+    kern_return_t\
+    GetPortStatus_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostInterface::*func)(IOUSBHostInterface_GetPortStatus_Args));\
+\
+    kern_return_t\
+    SetIdlePolicy_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostInterface::*func)(IOUSBHostInterface_SetIdlePolicy_Args));\
+\
+    kern_return_t\
+    GetIdlePolicy_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostInterface::*func)(IOUSBHostInterface_GetIdlePolicy_Args));\
+\
+    kern_return_t\
+    CopyDevice_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostInterface::*func)(IOUSBHostInterface_CopyDevice_Args));\
+\
+
+
+#define IOUSBHostInterface_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    _GetInterfaceDescriptorHeader_Impl(IOUSBHostInterface__GetInterfaceDescriptorHeader_Args);\
+\
+    kern_return_t\
+    Open_Impl(IOUSBHostInterface_Open_Args);\
+\
+    kern_return_t\
+    Close_Impl(IOUSBHostInterface_Close_Args);\
+\
+    kern_return_t\
+    GetFrameNumber_Impl(IOUSBHostInterface_GetFrameNumber_Args);\
+\
+    kern_return_t\
+    CopyPipe_Impl(IOUSBHostInterface_CopyPipe_Args);\
+\
+    kern_return_t\
+    SelectAlternateSetting_Impl(IOUSBHostInterface_SelectAlternateSetting_Args);\
+\
+    kern_return_t\
+    GetPortStatus_Impl(IOUSBHostInterface_GetPortStatus_Args);\
+\
+    kern_return_t\
+    SetIdlePolicy_Impl(IOUSBHostInterface_SetIdlePolicy_Args);\
+\
+    kern_return_t\
+    GetIdlePolicy_Impl(IOUSBHostInterface_GetIdlePolicy_Args);\
+\
+    kern_return_t\
+    CopyDevice_Impl(IOUSBHostInterface_CopyDevice_Args);\
+\
+
+
+#define IOUSBHostInterface_VirtualMethods \
+\
+public:\
+\
+    virtual const IOUSBConfigurationDescriptor *\
+    CopyConfigurationDescriptor(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual const IOUSBInterfaceDescriptor *\
+    GetInterfaceDescriptor(\
+        const IOUSBConfigurationDescriptor * configurationDescriptor) APPLE_KEXT_OVERRIDE;\
+\
+    virtual const IOUSBStringDescriptor *\
+    CopyStringDescriptor(\
+        uint8_t index,\
+        uint16_t languageID) APPLE_KEXT_OVERRIDE;\
+\
+    virtual const IOUSBStringDescriptor *\
+    CopyStringDescriptor(\
+        uint8_t index) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    CreateIOBuffer(\
+        IOOptionBits options,\
+        uint64_t capacity,\
+        IOBufferMemoryDescriptor ** buffer) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    AsyncDeviceRequest(\
+        uint8_t bmRequestType,\
+        uint8_t bRequest,\
+        uint16_t wValue,\
+        uint16_t wIndex,\
+        uint16_t wLength,\
+        IOMemoryDescriptor * dataBuffer,\
+        OSAction * completion,\
+        uint32_t completionTimeoutMs) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    DeviceRequest(\
+        uint8_t bmRequestType,\
+        uint8_t bRequest,\
+        uint16_t wValue,\
+        uint16_t wIndex,\
+        uint16_t wLength,\
+        IOMemoryDescriptor * dataBuffer,\
+        uint16_t * bytesTransferred,\
+        uint32_t completionTimeoutMs) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    AbortDeviceRequests(\
+        IOOptionBits options,\
+        IOReturn withError) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOUSBHostInterfaceMetaClass;
+extern OSClassLoadInformation IOUSBHostInterface_Class;
+
+class IOUSBHostInterfaceMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+    virtual kern_return_t
+    Dispatch(const IORPC rpc) override;
+};
+
+#endif /* !KERNEL */
+
+#if !KERNEL
+
+class IOUSBHostInterfaceInterface : public OSInterface
+{
+public:
+    virtual const IOUSBConfigurationDescriptor *
+    CopyConfigurationDescriptor() = 0;
+
+    virtual const IOUSBInterfaceDescriptor *
+    GetInterfaceDescriptor(const IOUSBConfigurationDescriptor * configurationDescriptor) = 0;
+
+    virtual const IOUSBStringDescriptor *
+    CopyStringDescriptor(uint8_t index,
+        uint16_t languageID) = 0;
+
+    virtual const IOUSBStringDescriptor *
+    CopyStringDescriptor(uint8_t index) = 0;
+
+    virtual kern_return_t
+    CreateIOBuffer(IOOptionBits options,
+        uint64_t capacity,
+        IOBufferMemoryDescriptor ** buffer) = 0;
+
+    virtual kern_return_t
+    AsyncDeviceRequest(uint8_t bmRequestType,
+        uint8_t bRequest,
+        uint16_t wValue,
+        uint16_t wIndex,
+        uint16_t wLength,
+        IOMemoryDescriptor * dataBuffer,
+        OSAction * completion,
+        uint32_t completionTimeoutMs) = 0;
+
+    virtual kern_return_t
+    DeviceRequest(uint8_t bmRequestType,
+        uint8_t bRequest,
+        uint16_t wValue,
+        uint16_t wIndex,
+        uint16_t wLength,
+        IOMemoryDescriptor * dataBuffer,
+        uint16_t * bytesTransferred,
+        uint32_t completionTimeoutMs) = 0;
+
+    virtual kern_return_t
+    AbortDeviceRequests(IOOptionBits options,
+        IOReturn withError) = 0;
+
+};
+
+struct IOUSBHostInterface_IVars;
+struct IOUSBHostInterface_LocalIVars;
+
+class IOUSBHostInterface : public IOService, public IOUSBHostInterfaceInterface
+{
+#if !KERNEL
+    friend class IOUSBHostInterfaceMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOUSBHostInterface_IVars * ivars;
+        IOUSBHostInterface_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = IOService;
+
+#if !KERNEL
+    IOUSBHostInterface_Methods
+    IOUSBHostInterface_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* IOUSBHostInterface.iig:238-239 */
+
+
+/* IOUSBHostInterface.iig:246- */
+#endif /* ! _IOKIT_IOUSBHOSTINTERFACE_H */
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.iig	2019-05-24 21:13:06.000000000 -0400
@@ -0,0 +1,248 @@
+#ifndef _IOKIT_IOUSBHOSTINTERFACE_H
+#define _IOKIT_IOUSBHOSTINTERFACE_H
+
+#include <USBDriverKit/AppleUSBDefinitions.h>
+#include <DriverKit/OSAction.iig>
+#include <DriverKit/IOService.iig>
+#include <DriverKit/IOMemoryDescriptor.iig>
+#include <USBDriverKit/IOUSBHostPipe.iig>
+#include <USBDriverKit/IOUSBHostDevice.iig>
+#include <DriverKit/IOBufferMemoryDescriptor.iig>
+
+/*!
+@iig implementation
+#if KERNEL
+#include <IOKit/usb/IOUSBHostInterface.h>
+#endif
+@iig end
+*/
+
+class KERNEL IOUSBHostInterface: public IOService
+{
+public:
+
+    /*!
+     * @brief       Open a session to the IOUSBHostInterface
+     * @discussion  This method opens a session to an IOUSBHostInterface.  It will acquire the service's workloop lock.  Only one service may open a session at a time.
+     * @param       forClient The IOService that is opening a session.
+     * @param       options See IOService.h, <code>kOpenOptionsSelectAlternateInterface</code> in the options mask will immediately select the alternate setting passed by value through the <code>arg</code> parameter
+     * @param       arg See IOService.h, or the value of the alt setting to use if <code>kOpenOptionsSelectAlternateInterface</code> is included in the options mask
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    Open (IOService   *forClient,
+          IOOptionBits options,
+          uint8_t * arg );
+
+    /*!
+     * @brief       Close a session to the IOUSBHostInterface
+     * @discussion  This method closes an open session to an IOUSBHostInterface.  It will acquire the service's workloop lock, abort any IO for the interface and its endpoints, and may call commandSleep to allow processing of aborted IO before returning.
+     * @param       forClient The IOService that is closing its session.
+     * @param       options See IOService.h
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    Close (IOService   *forClient,
+           IOOptionBits options);
+
+    /*!
+     * @brief       Return the current frame number of the USB controller
+     * @discussion  This method will return the current frame number of the USB controller, omitting microframe.
+     *              This is most useful for scheduling future isochronous requests.
+     * @param       frameNumber uint64_t pointer to be updated with the current frame number
+     * @param       theTime If not NULL, this will be updated with the current system time
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    GetFrameNumber (uint64_t     *frameNumber,
+                    uint64_t *theTime);
+
+    /*!
+     * @brief       Retrieve the configuration descriptor in which this interface is defined
+     * @return      ConfigurationDescriptor pointer. It is the caller's responsibility to free the returned descriptor.
+     */
+    virtual const IOUSBConfigurationDescriptor *
+    CopyConfigurationDescriptor() LOCALONLY;
+
+    /*!
+     * @brief       Retrieve the interface descriptor
+     * @param       pointer to IOUSBConfigurationDescriptor
+     * @return      IOUSBInterfaceDescriptor pointer relative to the passed in IOUSBConfigurationDescriptor pointer
+     */
+    virtual const IOUSBInterfaceDescriptor *
+    GetInterfaceDescriptor(const IOUSBConfigurationDescriptor * configurationDescriptor) LOCALONLY;
+
+    /*!
+     * @brief       Return a string descriptor from the device
+     * @discussion  This method uses CopyDescriptor() to return a string descriptor.
+     * @param       index Descriptor index value.  Low byte of <code>wValue</code> of the SET_DESCRIPTOR control request (USB 2.0 9.4.8).
+     * @param       languageID Descriptor language ID.  <code>wIndex</code> of the SET_DESCRIPTOR control request (USB 2.0 9.4.8).     *
+     * @return      Pointer to the descriptor if found.  It is the caller's responsibility to free the returned descriptor.
+     */
+    virtual const IOUSBStringDescriptor *
+    CopyStringDescriptor (uint8_t  index,
+                          uint16_t languageID) LOCALONLY;
+    
+    /*!
+     * @brief       Return a string descriptor from the device. Uses default language of US English.
+     * @discussion  This method uses CopyDescriptor() to return a string descriptor.
+     * @param       index Descriptor index value.  Low byte of <code>wValue</code> of the SET_DESCRIPTOR control request (USB 2.0 9.4.8).
+     * @return      Pointer to the descriptor if found.  It is the caller's responsibility to free the returned descriptor.
+     */
+    virtual const IOUSBStringDescriptor *
+    CopyStringDescriptor (uint8_t  index) LOCALONLY;
+    
+    
+    /*!
+     * @brief       Return the pipe whose <code>bEndpointAddress</code> matches <code>address</code>
+     * @discussion  This method will return the pipe whose <code>bEndpointAddress</code> matches <code>address</code>.  If the pipe doesn't exist yet, but is part of the interface, it will first be created.  The caller must release the IOUSBHostPipe when finished using it.
+     * @param       address Address of the pipe
+     * @param       returns a IOUSBHostPipe object
+     * @return      InterfaceDescriptor pointer.
+     */
+    virtual kern_return_t
+    CopyPipe(uint8_t address, IOUSBHostPipe ** pipe);
+
+
+    /*!
+     * @brief       Select an alternate setting for this interface
+     * @discussion  This method is used to select an alternate setting for the interface.  All pending IO on the interface's pipes will be aborted, and the open pipes will be closed.  The new alternate setting will be selected via SET_INTERFACE control request (USB 2.0 9.4.10).
+     * @param       bAlternateSetting Alternate interface number to activate
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    SelectAlternateSetting(uint8_t bAlternateSetting);
+
+    /*!
+     * @brief       Return the current port status
+     * @discussion  Combination of IOUSBHostPortStatus values
+     * @param       uint32_t pointer to be updated with port status
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    GetPortStatus(uint32_t * portStatus);
+
+    /*!
+     * @brief       Sets the desired idle suspend timeout for the interface
+     * @discussion  Once the interface is considered idle, it will defer electrical suspend of the device for the specified duration.  For a more complete discussion of idle policies, refer to "Idle suspend" in IOUSBHostFamily.h.
+     * @param       deviceIdleTimeout The amount of time, in milliseconds, after all pipes are idle to wait before suspending the device.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    SetIdlePolicy(uint32_t deviceIdleTimeout);
+
+    /*!
+     * @brief       Retrieve the current idle suspend timeout.  See @link setIdlePolicy @/link
+     * @param       uint32_t pointer to be updated with the amount of time, in milliseconds, after all pipes are idle to wait before suspending the device.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    GetIdlePolicy(uint32_t *deviceIdleTimeout);
+
+    /*!
+     * @brief       Return the parent/provider IOUSBHostDevice object of this interface.
+     * @param       pointer used to pass out the IOUSBHostDevice pointer.  The caller must release the IOUSBHostDevice when finished using it.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    CopyDevice(IOUSBHostDevice ** device);
+    
+   
+    /*!
+     * @brief       Allocate a buffer to be used for I/O
+     * @discussion  This method will allocate an IOBufferMemoryDescriptor optimized for use by the underlying controller hardware.  A buffer allocated by this method will not be bounced to perform DMA operations.
+     * @param       options kIODirectionOut, kIODirectionIn to set the direction of the I/O transfer.
+     * @param       capacity Size of the buffer to allocate
+     * @param       Pointer to a Pointer to an IOBufferMemoryDescriptor. Passes out a valid pointer upon success. The caller must release the buffer when the buffer when finished using it
+     * @return      KERN_SUCCESS if the completion will be called in the future, otherwise error
+     */
+    virtual kern_return_t
+    CreateIOBuffer (IOOptionBits   options,
+                    uint64_t capacity,
+                    IOBufferMemoryDescriptor ** buffer) LOCALONLY;
+    
+
+    
+    /*!
+     * @brief       Enqueue a request on the default control endpoint
+     * @discussion  This method will enqueue an asynchronous request on the default control endpoint.  If successful,
+     *              the provided completion routine will be called to report the status of the completed IO.  See USB 2.0 9.3.
+     * @param       forClient The service with an open session issuing the request.
+     * @param       bmRequestType The characteristics of the device request.  See USBmakebmRequestType() macro for constructing.
+     * @param       bRequest The specific request
+     * @param       wValue Data specific to the request
+     * @param       wIndex Data specific to the request
+     * @param       wLength Number of bytes to transfer if there is a data stage.
+     * @param       dataBuffer An IOMemoryDescriptor* defining the memory to use for the request's data phase.
+     * @param       completion Pointer to an OSAction object defining the callback.
+     *  <code>
+     *  OSAction *callback;
+     *
+     *  ret = OSAction::Create(this,
+     *                     <YourDriver>_DeviceRequestComplete_ID,
+     *                     IOUSBHostDevice_CompleteAsyncDeviceRequest_ID,
+     *                     sizeof(<YourDriver>CallbackContext),
+     *                     &callback);
+     *  </code>
+     * @param       completionTimeoutMs Timeout of the request in milliseconds.  If 0, the request will never timeout.
+     * @return      KERN_SUCCESS if the completion will be called in the future, otherwise error
+     */
+    virtual kern_return_t
+    AsyncDeviceRequest (uint8_t                        bmRequestType,
+                        uint8_t                        bRequest,
+                        uint16_t                       wValue,
+                        uint16_t                       wIndex,
+                        uint16_t                       wLength,
+                        IOMemoryDescriptor            *dataBuffer,
+                        OSAction                      *completion/*TYPE(CompleteAsyncDeviceRequest)*/,
+                        uint32_t                       completionTimeoutMs) LOCALONLY;
+    
+    /*!
+     * @brief       Send a request on the default control endpoint
+     * @discussion  This method will send a synchronous request on the default control endpoint, and will not return until
+     *              the request is complete.  This method will acquire the service's workloop lock, and will call commandSleep
+     *              to send the control request.  See USB 2.0 9.3.
+     * @param       bmRequestType The characteristics of the device request.  See USBmakebmRequestType() macro for constructing.
+     * @param       bRequest The specific request
+     * @param       wValue Data specific to the request
+     * @param       wIndex Data specific to the request
+     * @param       wLength Number of bytes to transfer if there is a data stage.
+     * @param       dataBuffer An IOMemoryDescriptor* defining the memory to use for the request's data phase.
+     * @param       bytesTransferred A uint32_t pointer which will be updated with the byte count of the completed data phase.
+     * @param       completionTimeoutMs Timeout of the request in milliseconds.  If 0, the request will never timeout.
+     * @return      KERN_SUCCESS if the completion will be called in the future, otherwise error
+     */
+    virtual kern_return_t
+    DeviceRequest (uint8_t             bmRequestType,
+                   uint8_t             bRequest,
+                   uint16_t            wValue,
+                   uint16_t            wIndex,
+                   uint16_t            wLength,
+                   IOMemoryDescriptor *dataBuffer,
+                   uint16_t           *bytesTransferred,
+                   uint32_t            completionTimeoutMs) LOCALONLY;
+    
+    
+    /*!
+     * @brief       Abort device requests made via the @link deviceRequest @/link methods by <code>forClient</code>
+     * @discussion  This method will abort any requests associated with a specific client made via the @link AsyncDeviceRequest @/link methods.
+     *              It will not abort requests made by other clients.
+     * @param       options IOUSBHostIOSource::tAbortOptions
+     * @param       withError IOReturn error value to return with the requests.  The default value of kIOReturnAborted should be used.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    AbortDeviceRequests (IOOptionBits options,
+                         IOReturn     withError) LOCALONLY;
+};
+
+
+class
+EXTENDS (IOUSBHostInterface) IOUSBHostInterfacePrivate
+{
+    virtual kern_return_t
+    _GetInterfaceDescriptorHeader(IOUSBInterfaceDescriptor * descriptor);
+};
+
+#endif /* ! _IOKIT_IOUSBHOSTINTERFACE_H */
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostPipe.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostPipe.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostPipe.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostPipe.h	2019-05-24 21:15:02.000000000 -0400
@@ -0,0 +1,503 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOUSBHostPipe.iig */
+
+/* IOUSBHostPipe.iig:1-66 */
+#ifndef _IOKIT_IOUSBHOSTPIPE_H
+#define _IOKIT_IOUSBHOSTPIPE_H
+
+#include <USBDriverKit/AppleUSBDefinitions.h>
+#include <DriverKit/OSAction.h>  /* .iig include */ 
+#include <DriverKit/IOMemoryDescriptor.h>  /* .iig include */ 
+
+/*!
+ * @struct      StandardUSBDescriptors
+ * @brief       Encapsulates descriptors for a single endpoint
+ * @discussion  The StandardUSBDescriptors struct is used to intialize and adjust pipes in the system.  The bcdUSB member
+ *              must be initialized to the USB revision supported by the device.  Acceptable values are 0x0110, 0x0200, 0x0300, 0x0310.
+ *              The descriptor member must always be initialized with a pointer to a valid endpoint descriptor.
+ *              The ssCompanionDescriptor and sspCompanionDescriptor members may be required for bcdUSB versions 0x0300 and greater,
+ *              depending on device operating speed and values set in the descriptors.  See USB 3.1 § 9.5 for more information
+ *              on when these descriptors may be required.
+ */
+struct IOUSBStandardEndpointDescriptors
+{
+    uint16_t                                                  bcdUSB;
+    IOUSBEndpointDescriptor                                   descriptor;
+    IOUSBSuperSpeedEndpointCompanionDescriptor                ssCompanionDescriptor;
+    IOUSBSuperSpeedPlusIsochronousEndpointCompanionDescriptor sspCompanionDescriptor;
+};
+
+
+/*!
+ * @brief Options for <code>GetDescriptors</code>
+ *
+ * @constant kIOUSBGetEndpointDescriptorOriginal - Original descriptor used when creating the pipe
+ * @constant kIOUSBGetEndpointDescriptorCurrentPolicy - Descriptor controlling the current endpoint policy,
+ *              including changes made via the <code>AdjustPipe</code> method.
+ */
+enum IOUSBGetEndpointDescriptorOptions
+{
+    kIOUSBGetEndpointDescriptorOriginal = 0,
+    kIOUSBGetEndpointDescriptorCurrentPolicy
+};
+
+
+/*!
+ * @struct      IOUSBIsochronousFrame
+ * @discussion  Structure representing a single frame in an isochronous transfer.
+ * @field       status Completion status for this individual frame.  IOUSBHostFamily will initialize this to kIOReturnInvalid and will update the field with a valid status code upon completion of the frame.
+ * @field       requestCount The number of bytes requested to transfer for this frame.  This field must be initialized by the caller before this structure is submitted to IOUSBHostFamily.
+ * @field       completeCount The number of bytes actually transferred for this frame.  IOUSBHostFamily will update this field upon completion of the frame.
+ * @field       timeStamp The observed AbsoluteTime for this frame's completion.  Note that interrupt latency and system load may result in more than one frame completing with the same timestamp.
+ */
+struct IOUSBIsochronousFrame
+{
+    IOReturn     status;
+    uint32_t     requestCount;
+    uint32_t     completeCount;
+    uint64_t     timeStamp;
+};
+typedef struct IOUSBIsochronousFrame IOUSBIsochronousFrame;
+
+/*!
+@iig implementation
+#if KERNEL
+#include <IOKit/usb/IOUSBHostPipe.h>
+#include <IOKit/usb/IOUSBHostIOSource.h>
+#endif
+@iig end
+*/
+
+/* class IOUSBHostPipe IOUSBHostPipe.iig:67-299 */
+
+#define IOUSBHostPipe__IsochIO_ID            0xa142355f3ade7c4fULL
+#define IOUSBHostPipe_GetSpeed_ID            0xe1fe37db83c583acULL
+#define IOUSBHostPipe_GetDeviceAddress_ID            0x87ac5eade26f9ccaULL
+#define IOUSBHostPipe_Abort_ID            0xef24b2fbd2882133ULL
+#define IOUSBHostPipe_AdjustPipe_ID            0xdcaaa80dbed30817ULL
+#define IOUSBHostPipe_GetDescriptors_ID            0xce8972691e0c689fULL
+#define IOUSBHostPipe_SetIdlePolicy_ID            0x9aeab42e58e7bf62ULL
+#define IOUSBHostPipe_GetIdlePolicy_ID            0xd980a0f13532038dULL
+#define IOUSBHostPipe_ClearStall_ID            0x9d34b4ab73444133ULL
+#define IOUSBHostPipe_CompleteAsyncIO_ID            0xc320a3eea932c04aULL
+#define IOUSBHostPipe_AsyncIO_ID            0xe566bead3d13d7e0ULL
+#define IOUSBHostPipe_IO_ID            0x825d3f5b7ac4351eULL
+#define IOUSBHostPipe_CompleteAsyncIsochIO_ID            0xd6c5e31fcec49c24ULL
+#define IOUSBHostPipe_CreateMemoryDescriptorRing_ID            0x96299f8363f330f3ULL
+#define IOUSBHostPipe_SetMemoryDescriptor_ID            0xe0ce30d41957b747ULL
+#define IOUSBHostPipe_AsyncIOBundled_ID            0xa67fb499d6f65f30ULL
+#define IOUSBHostPipe_CompleteAsyncIOBundled_ID            0xdd0623caa00a3c04ULL
+
+#define IOUSBHostPipe__IsochIO_Args \
+        IOMemoryDescriptor * dataBuffer, \
+        IOMemoryDescriptor * frameList, \
+        uint64_t firstFrameNumber, \
+        uintptr_t frameListAddress, \
+        OSAction * completion
+
+#define IOUSBHostPipe_GetSpeed_Args \
+        uint8_t * speed
+
+#define IOUSBHostPipe_GetDeviceAddress_Args \
+        uint8_t * address
+
+#define IOUSBHostPipe_Abort_Args \
+        IOOptionBits options, \
+        kern_return_t withError, \
+        IOService * forClient
+
+#define IOUSBHostPipe_AdjustPipe_Args \
+        const IOUSBStandardEndpointDescriptors * descriptors
+
+#define IOUSBHostPipe_GetDescriptors_Args \
+        IOUSBStandardEndpointDescriptors * descriptors, \
+        IOUSBGetEndpointDescriptorOptions type
+
+#define IOUSBHostPipe_SetIdlePolicy_Args \
+        uint32_t idleTimeoutMs
+
+#define IOUSBHostPipe_GetIdlePolicy_Args \
+        uint32_t * idleTimeoutMS
+
+#define IOUSBHostPipe_ClearStall_Args \
+        bool withRequest
+
+#define IOUSBHostPipe_CompleteAsyncIO_Args \
+        OSAction * action, \
+        IOReturn status, \
+        uint32_t actualByteCount, \
+        uint64_t completionTimestamp
+
+#define IOUSBHostPipe_AsyncIO_Args \
+        IOMemoryDescriptor * dataBuffer, \
+        uint32_t dataBufferLength, \
+        OSAction * completion, \
+        uint32_t completionTimeoutMs
+
+#define IOUSBHostPipe_IO_Args \
+        IOMemoryDescriptor * dataBuffer, \
+        uint32_t dataBufferLength, \
+        uint32_t * bytesTransferred, \
+        uint32_t completionTimeoutMs
+
+#define IOUSBHostPipe_CompleteAsyncIsochIO_Args \
+        OSAction * action, \
+        IOReturn status, \
+        const IOUSBIsochronousFrame * frameList
+
+#define IOUSBHostPipe_CreateMemoryDescriptorRing_Args \
+        uint32_t size
+
+#define IOUSBHostPipe_SetMemoryDescriptor_Args \
+        IOMemoryDescriptor * memoryDescriptor, \
+        uint32_t index
+
+#define IOUSBHostPipe_AsyncIOBundled_Args \
+        uint32_t ioTransferIndex, \
+        uint32_t ioTransferCount, \
+        uint32_t * ioTransferAcceptedCount, \
+        const unsigned int * dataBufferLengthArray, \
+        int dataBufferLengthArrayCount, \
+        OSAction * completion, \
+        uint32_t completionTimeoutMs
+
+#define IOUSBHostPipe_CompleteAsyncIOBundled_Args \
+        OSAction * action, \
+        uint32_t ioCompletionIndex, \
+        uint32_t ioCompletionCount, \
+        const unsigned int * actualByteCountArray, \
+        int actualByteCountArrayCount, \
+        const int * statusArray, \
+        int statusArrayCount
+
+#define IOUSBHostPipe_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOUSBHostPipe * self, const IORPC rpc);\
+\
+    kern_return_t\
+    _IsochIO(\
+        IOMemoryDescriptor * dataBuffer,\
+        IOMemoryDescriptor * frameList,\
+        uint64_t firstFrameNumber,\
+        uintptr_t frameListAddress,\
+        OSAction * completion,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    GetSpeed(\
+        uint8_t * speed,\
+        OSDispatchMethod supermethod = NULL) const;\
+\
+    kern_return_t\
+    GetDeviceAddress(\
+        uint8_t * address,\
+        OSDispatchMethod supermethod = NULL) const;\
+\
+    kern_return_t\
+    Abort(\
+        IOOptionBits options,\
+        kern_return_t withError,\
+        IOService * forClient,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    AdjustPipe(\
+        const IOUSBStandardEndpointDescriptors * descriptors,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    GetDescriptors(\
+        IOUSBStandardEndpointDescriptors * descriptors,\
+        IOUSBGetEndpointDescriptorOptions type,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetIdlePolicy(\
+        uint32_t idleTimeoutMs,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    GetIdlePolicy(\
+        uint32_t * idleTimeoutMS,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    ClearStall(\
+        bool withRequest,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    void\
+    CompleteAsyncIO(\
+        OSAction * action,\
+        IOReturn status,\
+        uint32_t actualByteCount,\
+        uint64_t completionTimestamp,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    AsyncIO(\
+        IOMemoryDescriptor * dataBuffer,\
+        uint32_t dataBufferLength,\
+        OSAction * completion,\
+        uint32_t completionTimeoutMs,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    IO(\
+        IOMemoryDescriptor * dataBuffer,\
+        uint32_t dataBufferLength,\
+        uint32_t * bytesTransferred,\
+        uint32_t completionTimeoutMs,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    void\
+    CompleteAsyncIsochIO(\
+        OSAction * action,\
+        IOReturn status,\
+        const IOUSBIsochronousFrame * frameList,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    CreateMemoryDescriptorRing(\
+        uint32_t size,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetMemoryDescriptor(\
+        IOMemoryDescriptor * memoryDescriptor,\
+        uint32_t index,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    AsyncIOBundled(\
+        uint32_t ioTransferIndex,\
+        uint32_t ioTransferCount,\
+        uint32_t * ioTransferAcceptedCount,\
+        const unsigned int * dataBufferLengthArray,\
+        int dataBufferLengthArrayCount,\
+        OSAction * completion,\
+        uint32_t completionTimeoutMs,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    void\
+    CompleteAsyncIOBundled(\
+        OSAction * action,\
+        uint32_t ioCompletionIndex,\
+        uint32_t ioCompletionCount,\
+        const unsigned int * actualByteCountArray,\
+        int actualByteCountArrayCount,\
+        const int * statusArray,\
+        int statusArrayCount,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    _IsochIO_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostPipe::*func)(IOUSBHostPipe__IsochIO_Args));\
+\
+    kern_return_t\
+    GetSpeed_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostPipe::*func)(IOUSBHostPipe_GetSpeed_Args));\
+\
+    kern_return_t\
+    GetDeviceAddress_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostPipe::*func)(IOUSBHostPipe_GetDeviceAddress_Args));\
+\
+    kern_return_t\
+    Abort_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostPipe::*func)(IOUSBHostPipe_Abort_Args));\
+\
+    kern_return_t\
+    AdjustPipe_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostPipe::*func)(IOUSBHostPipe_AdjustPipe_Args));\
+\
+    kern_return_t\
+    GetDescriptors_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostPipe::*func)(IOUSBHostPipe_GetDescriptors_Args));\
+\
+    kern_return_t\
+    SetIdlePolicy_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostPipe::*func)(IOUSBHostPipe_SetIdlePolicy_Args));\
+\
+    kern_return_t\
+    GetIdlePolicy_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostPipe::*func)(IOUSBHostPipe_GetIdlePolicy_Args));\
+\
+    kern_return_t\
+    ClearStall_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostPipe::*func)(IOUSBHostPipe_ClearStall_Args));\
+\
+    kern_return_t\
+    CompleteAsyncIO_Invoke(const IORPC rpc,\
+        void (IOUSBHostPipe::*func)(IOUSBHostPipe_CompleteAsyncIO_Args));\
+\
+    kern_return_t\
+    AsyncIO_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostPipe::*func)(IOUSBHostPipe_AsyncIO_Args));\
+\
+    kern_return_t\
+    IO_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostPipe::*func)(IOUSBHostPipe_IO_Args));\
+\
+    kern_return_t\
+    CompleteAsyncIsochIO_Invoke(const IORPC rpc,\
+        void (IOUSBHostPipe::*func)(IOUSBHostPipe_CompleteAsyncIsochIO_Args));\
+\
+    kern_return_t\
+    CreateMemoryDescriptorRing_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostPipe::*func)(IOUSBHostPipe_CreateMemoryDescriptorRing_Args));\
+\
+    kern_return_t\
+    SetMemoryDescriptor_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostPipe::*func)(IOUSBHostPipe_SetMemoryDescriptor_Args));\
+\
+    kern_return_t\
+    AsyncIOBundled_Invoke(const IORPC rpc,\
+        kern_return_t (IOUSBHostPipe::*func)(IOUSBHostPipe_AsyncIOBundled_Args));\
+\
+    kern_return_t\
+    CompleteAsyncIOBundled_Invoke(const IORPC rpc,\
+        void (IOUSBHostPipe::*func)(IOUSBHostPipe_CompleteAsyncIOBundled_Args));\
+\
+
+
+#define IOUSBHostPipe_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    _IsochIO_Impl(IOUSBHostPipe__IsochIO_Args);\
+\
+    kern_return_t\
+    GetSpeed_Impl(IOUSBHostPipe_GetSpeed_Args);\
+\
+    kern_return_t\
+    GetDeviceAddress_Impl(IOUSBHostPipe_GetDeviceAddress_Args);\
+\
+    kern_return_t\
+    Abort_Impl(IOUSBHostPipe_Abort_Args);\
+\
+    kern_return_t\
+    AdjustPipe_Impl(IOUSBHostPipe_AdjustPipe_Args);\
+\
+    kern_return_t\
+    GetDescriptors_Impl(IOUSBHostPipe_GetDescriptors_Args);\
+\
+    kern_return_t\
+    SetIdlePolicy_Impl(IOUSBHostPipe_SetIdlePolicy_Args);\
+\
+    kern_return_t\
+    GetIdlePolicy_Impl(IOUSBHostPipe_GetIdlePolicy_Args);\
+\
+    kern_return_t\
+    ClearStall_Impl(IOUSBHostPipe_ClearStall_Args);\
+\
+    kern_return_t\
+    AsyncIO_Impl(IOUSBHostPipe_AsyncIO_Args);\
+\
+    kern_return_t\
+    IO_Impl(IOUSBHostPipe_IO_Args);\
+\
+    kern_return_t\
+    CreateMemoryDescriptorRing_Impl(IOUSBHostPipe_CreateMemoryDescriptorRing_Args);\
+\
+    kern_return_t\
+    SetMemoryDescriptor_Impl(IOUSBHostPipe_SetMemoryDescriptor_Args);\
+\
+    kern_return_t\
+    AsyncIOBundled_Impl(IOUSBHostPipe_AsyncIOBundled_Args);\
+\
+
+
+#define IOUSBHostPipe_VirtualMethods \
+\
+public:\
+\
+    virtual kern_return_t\
+    IsochIO(\
+        IOMemoryDescriptor * dataBuffer,\
+        IOUSBIsochronousFrame * frameList,\
+        uint32_t frameListCount,\
+        uint64_t firstFrameNumber,\
+        OSAction * completion) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOUSBHostPipeMetaClass;
+extern OSClassLoadInformation IOUSBHostPipe_Class;
+
+class IOUSBHostPipeMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+    virtual kern_return_t
+    Dispatch(const IORPC rpc) override;
+};
+
+#endif /* !KERNEL */
+
+#if !KERNEL
+
+class IOUSBHostPipeInterface : public OSInterface
+{
+public:
+    virtual kern_return_t
+    IsochIO(IOMemoryDescriptor * dataBuffer,
+        IOUSBIsochronousFrame * frameList,
+        uint32_t frameListCount,
+        uint64_t firstFrameNumber,
+        OSAction * completion) = 0;
+
+};
+
+struct IOUSBHostPipe_IVars;
+struct IOUSBHostPipe_LocalIVars;
+
+class IOUSBHostPipe : public OSObject, public IOUSBHostPipeInterface
+{
+#if !KERNEL
+    friend class IOUSBHostPipeMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOUSBHostPipe_IVars * ivars;
+        IOUSBHostPipe_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = OSObject;
+
+#if !KERNEL
+    IOUSBHostPipe_Methods
+    IOUSBHostPipe_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* IOUSBHostPipe.iig:301-302 */
+
+
+/* IOUSBHostPipe.iig:313- */
+
+#endif /* ! _IOKIT_IOUSBHOSTPIPE_H */
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostPipe.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostPipe.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostPipe.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostPipe.iig	2019-05-24 21:13:06.000000000 -0400
@@ -0,0 +1,316 @@
+#ifndef _IOKIT_IOUSBHOSTPIPE_H
+#define _IOKIT_IOUSBHOSTPIPE_H
+
+#include <USBDriverKit/AppleUSBDefinitions.h>
+#include <DriverKit/OSAction.iig>
+#include <DriverKit/IOMemoryDescriptor.iig>
+
+/*!
+ * @struct      StandardUSBDescriptors
+ * @brief       Encapsulates descriptors for a single endpoint
+ * @discussion  The StandardUSBDescriptors struct is used to intialize and adjust pipes in the system.  The bcdUSB member
+ *              must be initialized to the USB revision supported by the device.  Acceptable values are 0x0110, 0x0200, 0x0300, 0x0310.
+ *              The descriptor member must always be initialized with a pointer to a valid endpoint descriptor.
+ *              The ssCompanionDescriptor and sspCompanionDescriptor members may be required for bcdUSB versions 0x0300 and greater,
+ *              depending on device operating speed and values set in the descriptors.  See USB 3.1 § 9.5 for more information
+ *              on when these descriptors may be required.
+ */
+struct IOUSBStandardEndpointDescriptors
+{
+    uint16_t                                                  bcdUSB;
+    IOUSBEndpointDescriptor                                   descriptor;
+    IOUSBSuperSpeedEndpointCompanionDescriptor                ssCompanionDescriptor;
+    IOUSBSuperSpeedPlusIsochronousEndpointCompanionDescriptor sspCompanionDescriptor;
+};
+
+
+/*!
+ * @brief Options for <code>GetDescriptors</code>
+ *
+ * @constant kIOUSBGetEndpointDescriptorOriginal - Original descriptor used when creating the pipe
+ * @constant kIOUSBGetEndpointDescriptorCurrentPolicy - Descriptor controlling the current endpoint policy,
+ *              including changes made via the <code>AdjustPipe</code> method.
+ */
+enum IOUSBGetEndpointDescriptorOptions
+{
+    kIOUSBGetEndpointDescriptorOriginal = 0,
+    kIOUSBGetEndpointDescriptorCurrentPolicy
+};
+
+
+/*!
+ * @struct      IOUSBIsochronousFrame
+ * @discussion  Structure representing a single frame in an isochronous transfer.
+ * @field       status Completion status for this individual frame.  IOUSBHostFamily will initialize this to kIOReturnInvalid and will update the field with a valid status code upon completion of the frame.
+ * @field       requestCount The number of bytes requested to transfer for this frame.  This field must be initialized by the caller before this structure is submitted to IOUSBHostFamily.
+ * @field       completeCount The number of bytes actually transferred for this frame.  IOUSBHostFamily will update this field upon completion of the frame.
+ * @field       timeStamp The observed AbsoluteTime for this frame's completion.  Note that interrupt latency and system load may result in more than one frame completing with the same timestamp.
+ */
+struct IOUSBIsochronousFrame
+{
+    IOReturn     status;
+    uint32_t     requestCount;
+    uint32_t     completeCount;
+    uint64_t     timeStamp;
+};
+typedef struct IOUSBIsochronousFrame IOUSBIsochronousFrame;
+
+/*!
+@iig implementation
+#if KERNEL
+#include <IOKit/usb/IOUSBHostPipe.h>
+#include <IOKit/usb/IOUSBHostIOSource.h>
+#endif
+@iig end
+*/
+
+class KERNEL IOUSBHostPipe: public OSObject
+{
+public:
+    /*!
+     * @brief   Retrieve the device's operational speed
+     * @param   speed uint8_t pointer to be updated with the device's speed.
+     * @return  KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    GetSpeed (uint8_t *speed) const;
+
+
+    /*!
+     * @brief   Retrieve the device's address
+     * @param   address uint8_t pointer to be updated with the device's address.
+     * @return  KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    GetDeviceAddress (uint8_t *address) const;
+
+    /*!
+     * @brief       Abort pending I/O requests.
+     * @discussion  This method will abort all pending I/O requests.  If <code>options</code> includes <code>kAbortSynchronous</code>, this method will block any new IO requests unless they are submitted from an aborted IO's completion routine.
+     * @param       options tAbortOptions
+     * @param       withError IOReturn error value to return with the requests.  The default value of kIOReturnAborted should be used.
+     * @param       forClient Service for which to abort requests.  If NULL, all requests will be aborted.  Only control endpoints can specify a non-NULL value.
+     * @return      IOReturn result code
+     */
+    virtual kern_return_t
+    Abort (IOOptionBits  options,
+           kern_return_t withError,
+           IOService    *forClient);
+
+
+    /*!
+     * @brief       Adjust behavior of periodic endpoints to consume a different amount of bus bandwidth
+     * @discussion  Periodic (interrupt and isochronous) endpoints reserve bus bandwidth when they are created, which takes into account
+     *              max packet size, burst size, and the endpoint service interval.  If a function driver knows the endpoint will not use
+     *              all of the allocated bandwidth, the <code>AdjustPipe</code> method may be used to reduce the bandwidth reserved for
+     *              the endpoint.  The original endpoint descriptors should be copied and modified to adjust max packet size, mult, burst,
+     *              and interval, and then passed to <code>AdjustPipe</code>.
+     * @param       descriptors Pointer to a StandardUSBDescriptors structure describing the new endpoint policy
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    AdjustPipe (const IOUSBStandardEndpointDescriptors *descriptors);
+
+
+    /*!
+     * @brief   Retrieve the descriptors associated with this object
+     * @param   descriptors StandardUSBDescriptors pointer to populate
+     * @param   type tGetEndpointDescriptorOptions indicating which descriptors to retrieve
+     * @return  KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    GetDescriptors (IOUSBStandardEndpointDescriptors *descriptors,
+                    IOUSBGetEndpointDescriptorOptions type);
+
+
+    /*!
+     * @brief       Sets the desired idle timeout for the pipe
+     * @discussion  When a bulk or interrupt pipe is actively servicing an IO request, it will be considered "busy" for idleTimeoutMs.  For a more complete discussion of idle policies, refer to "Pausing IO" in IOUSBHostFamily.h.
+     * @param       idleTimeoutMs The amount of time, in milliseconds, before an active transfer is considered idle.  If 0 the pipe will not be considered idle if there is an IO request enqueued.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    SetIdlePolicy (uint32_t idleTimeoutMs);
+
+    /*!
+     * @brief       Retrieve the current idle timeout for the pipe
+     * @param       uint32_t pointer to be updated with the current idle timeout in milliseconds.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    GetIdlePolicy (uint32_t *idleTimeoutMS);
+
+
+    /*!
+     * @brief       Clear the halt condition of the pipe.
+     * @discussion  When a bulk or interrupt USB endpoint encounters any IO error other than a timeout, it transitions to a Halted state which must be cleared to perform additional IO on the endpoint.  This method will clear the halted condition for the endpoint, including sending a CLEAR_TT_BUFFER control request  (USB 2.0 11.24.2.3) to an intermediate hub if required.  All pending IO on the endpoint will be aborted, and the data toggle for the endpoint will also be reset.  To keep the device's data toggle synchronized with the host's data toggle, it is recommended that the withRequest parameter is always set to true, which causes the <code>clearStall</code> call to send a CLEAR_FEATURE ENDPOINT_HALT (USB 2.0 9.4.1) command to the device.  clearStall is not required for control endpoints.
+     * @param       withRequest If true a CLEAR_FEATURE ENDPOINT_HALT (USB 2.0 9.4.1) will be sent to the device.
+     *
+     * @return  KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    ClearStall (bool withRequest);
+
+    
+    /*!
+     * @brief       Type definition for asynchronous completion routines.
+     * @param       action Pointer to the OSAction object of the async request
+     * @param       status Result of the operation
+     * @param       actualByteCount Byte could of the completed data phase.
+     * @param       completionTimestamp The absolute time that the transfer completed
+     * @return      void
+     */
+    virtual void
+    CompleteAsyncIO (OSAction             *action TARGET,
+                     IOReturn              status,
+                     uint32_t              actualByteCount,
+                     uint64_t              completionTimestamp ) = 0;
+
+
+    /*!
+     * @brief       Enqueue an asynchronous request on a bulk or interrupt endpoint
+     * @discussion  See IOUSBHostIOSource::io for documentation
+     * @param       completionTimeoutMs Must be 0 for interrupt endpoints.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    AsyncIO (IOMemoryDescriptor            *dataBuffer,
+             uint32_t                       dataBufferLength,
+             OSAction                      *completion TYPE(CompleteAsyncIO),
+             uint32_t                       completionTimeoutMs);
+
+
+    /*!
+     * @brief       Perform a synchronous request on a bulk or interrupt endpoint
+     * @discussion  See IOUSBHostIOSource::io for documentation
+     * @param       completionTimeoutMs Must be 0 for interrupt endpoints.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    IO (IOMemoryDescriptor *dataBuffer,
+        uint32_t            dataBufferLength,
+        uint32_t           *bytesTransferred,
+        uint32_t            completionTimeoutMs);
+
+
+    /*!
+     * @brief       Type definition for asynchronous completion routines.
+     * @param       action Pointer to the OSAction object of the async request
+     * @param       status Result of the operation
+     * @param       actualByteCount Byte could of the completed data phase.
+     * @return      void
+     */
+    virtual void
+    CompleteAsyncIsochIO (OSAction      *action           TARGET,
+                          IOReturn                        status,
+                          const IOUSBIsochronousFrame    *frameList) = 0;
+
+
+    /*!
+     * @brief       Enqueue or perform a request on an isochronous endpoint
+     * @discussion  This method is used to issue isochronous requests.  The caller allocates and initializes an array of IOUSBHostIsochronousFrame structures, which is used to describe the frames that will be transferred.
+     * See @link IOUSBHostIsochronousFrame @/link for information regarding structure initialization requirements and usage.
+     * @param       dataBuffer Pointer to a valid memory descriptor to be used as the backing store for the I/O.
+     * @param       frameList Pointer first element in an IOUSBHostIsochronousFrame array.  The array must contain at least frameListCount elements.
+     * @param       frameListCount Number of elements in <code>frameList</code>.
+     * @param       firstFrameNumber Frame number which this request should begin on.  The current frame number can be queried via <code>IOUSHostDevice::getFrameNumber()</code> or <code>IOUSBHostInterface::getFrameNumber()</code>.  If 0, the transfer will start on the next available frame (XHCI only).
+     * @param       completion To create a synchronous I/O request, this parameter must be NULL.  For an asynchronous request this paramater must be properly filled out prior to calling this method.  If not NULL, this parameter will be copied and can therefore be stack-allocated.
+     * @return      IOReturn result code
+     */
+    virtual kern_return_t
+    IsochIO (IOMemoryDescriptor       *dataBuffer,
+             IOUSBIsochronousFrame    *frameList,
+             uint32_t                  frameListCount,
+             uint64_t                  firstFrameNumber,
+             OSAction                 *completion) LOCALONLY;
+
+
+    enum{ kIOUSBHostPipeBundlingMax = 8 };
+
+    /*!
+     * @brief       Create a memory descriptor ring to use with AsyncIOBundled().
+     * @discussion  The ring size should be large enough to hold all the memory descriptors to be used with the pipe.
+     * The ring must only be created once, and will be freed by the kernel driver when the pipe is destroyed.
+     * @param       size  Size of the ring.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    
+    virtual kern_return_t
+    CreateMemoryDescriptorRing(uint32_t size);
+
+    /*!
+     * @brief       Add a memory descriptor to the ring.
+     * @discussion  Caller must fill the ring starting at index 0. The entire ring must be populated up to index size-1
+     * @param       memoryDescriptor The memory descriptor associated with the ring index. Must not be NULL.
+     * @param       index Ring index to be populated
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    virtual kern_return_t
+    SetMemoryDescriptor( IOMemoryDescriptor *memoryDescriptor,
+                         uint32_t             index );
+
+    /*!
+     * @brief       Enqueue a contiguous group of requests from the descriptor ring.
+     * @discussion  AsyncIOBundled allows the caller to enqueue contiguous groups of transfers in order to reduce
+     * messaging overhead.  Before use, a ring must be created using CreateMemoryDescriptorRing() and populated using SetMemoryDescriptor().
+     * AsyncIOBundled will automatically handle the wrap condition once the end of the ring has been reached.  Once transfers complete, CompleteAsyncIOBundled
+     * will be called. The size of the completion bundles may not match the bundle size specified in AsyncIOBundled(). This method should only be used with bulk pipes.
+     * @param       ioTransferIndex  Ring index of first transfer
+     * @param       ioTransferCount  Number of transfers to euqueue.
+     * @param       ioTransferAcceptedCount Number of transfers successfully enqueued.
+     * @param       dataBufferLengthArray Contains lengths for all individual transfers in the bundle
+     * @param       dataBufferLengthArrayCount Set this to ioTransferCount
+     * @param       completion specifies the callback function to use. Must not be NULL
+     * @param       completionTimeoutMs Must be 0 for interrupt endpoints.
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    
+    virtual kern_return_t
+    AsyncIOBundled ( uint32_t               ioTransferIndex,
+                     uint32_t               ioTransferCount,
+                     uint32_t              *ioTransferAcceptedCount,
+                     const uint32_t         dataBufferLengthArray[kIOUSBHostPipeBundlingMax],
+                     int                    dataBufferLengthArrayCount,
+                     OSAction              *completion TYPE(CompleteAsyncIOBundled),
+                     uint32_t               completionTimeoutMs);
+
+    
+    /*!
+     * @brief       Type definition for bundled asynchronous completion routines.
+     * @discussion  The callback is called when one or more transfers issued via AsyncIOBundled() have completed. ioCompletionCount specifies the number of transfers completed, starting at position ioCompletionIndex.
+     * ioCompletionCount will be at least 1, and no more than kIOUSBHostPipeBundlingMax. The actualByteCountArray and statusArray is used to return the individual length and status of the requests.
+     * @param       action  Pointer to the OSAction object of the async request
+     * @param       ioCompletionIndex  Ring index of the first completion
+     * @param       ioCompletionCount  Number of request completions in this callback
+     * @param       actualByteCountArray  Array holding the length of each transfer
+     * @param       actualByteCountArrayCount Is set to ioCompletionCount
+     * @param       statusArray Array holding the status for each transfer
+     * @param       statusArrayCount Is set to ioCompletionCount
+     * @return      void
+     */
+    virtual void
+    CompleteAsyncIOBundled (OSAction              *action TARGET,
+                            uint32_t               ioCompletionIndex,
+                            uint32_t               ioCompletionCount,
+                            const uint32_t         actualByteCountArray[kIOUSBHostPipeBundlingMax],
+                            int                    actualByteCountArrayCount,
+                            const kern_return_t    statusArray[kIOUSBHostPipeBundlingMax],
+                            int                    statusArrayCount) = 0;
+    
+};
+
+
+class
+EXTENDS (IOUSBHostPipe) IOUSBHostPipePrivate
+{
+    virtual kern_return_t
+    _IsochIO (IOMemoryDescriptor            *dataBuffer,
+              IOMemoryDescriptor            *frameList,
+              uint64_t                       firstFrameNumber,
+              uintptr_t                      frameListAddress,
+              OSAction                      *completion TYPE(CompleteAsyncIsochIO));
+};
+
+
+#endif /* ! _IOKIT_IOUSBHOSTPIPE_H */
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/USBDriverKit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/USBDriverKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/USBDriverKit.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/USBDriverKit.h	2019-05-24 21:15:01.000000000 -0400
@@ -0,0 +1,19 @@
+//
+//  USBDriverKit.h
+//  USBDriverKit
+//
+//  Created by Shawn Lennox on 12/10/18.
+//
+
+#ifndef USBDriverKit_h
+#define USBDriverKit_h
+
+#include <USBDriverKit/IOUSBHostDevice.h>
+#include <USBDriverKit/IOUSBHostInterface.h>
+#include <USBDriverKit/IOUSBHostPipe.h>
+#include <USBDriverKit/AppleUSBStandard.h>
+#include <USBDriverKit/USBDriverKitDefs.h>
+#include <USBDriverKit/AppleUSBDefinitions.h>
+#include <USBDriverKit/IOUSBHostFamilyDefinitions.h>
+
+#endif /* USBDriverKit_h */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/USBDriverKitDefs.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/USBDriverKitDefs.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/USBDriverKitDefs.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/USBDriverKitDefs.h	2019-05-24 21:15:02.000000000 -0400
@@ -0,0 +1,129 @@
+//
+//  USBDriverKitDefs.h
+//  USBDriverKit
+//
+//  Created by Shawn Lennox on 2/12/19.
+//
+
+#ifndef USBDriverKitDefs_h
+#define USBDriverKitDefs_h
+
+/*!
+ * @enum        IOUSBAbortOptions
+ * @brief       Options for <code>abort()</code>
+ * @constant    kIOUSBAbortAsynchronous abort() should return immediately without waiting for the aborted IO to complete
+ * @constant    kIOUSBAbortSynchronous abort() should not return until the aborted IO has completed
+ */
+enum IOUSBAbortOptions
+{
+    kIOUSBAbortAsynchronous = 0x0,
+    kIOUSBAbortSynchronous  = 0x1
+};
+
+/*!
+ * @brief Port types returned by IOUSBHostDevice::GetPortStatus
+ *
+ * @constant kIOUSBHostPortTypeStandard A general-purpose USB port.
+ * @constant kIOUSBHostPortTypeCaptive The attached device cannot be physically disconnected from the port.
+ * @constant kIOUSBHostPortTypeInternal The attached device cannot be physically disconnected from the host machine.
+ * @constant kIOUSBHostPortTypeAccessory The attached device may require authentication before function drivers can access it.
+ * @constant kIOUSBHostPortTypeCount The number of entries in this enum.
+ */
+enum IOUSBHostPortType
+{
+    kIOUSBHostPortTypeStandard = 0,
+    kIOUSBHostPortTypeCaptive,
+    kIOUSBHostPortTypeInternal,
+    kIOUSBHostPortTypeAccessory,
+    kIOUSBHostPortTypeExpressCard,
+    kIOUSBHostPortTypeCount
+};
+
+/*!
+ * @brief Connection speeds returned by IOUSBHostDevice::GetPortStatus
+ * @discussion This enumeration matches the default speed ID mappings defined in XHCI 1.0 Table 147.
+ *
+ * @constant kIOUSBHostPortConnectionSpeedNone No device is connected
+ * @constant kIOUSBHostPortConnectionSpeedFull A full-speed (12 Mb/s) device is connected
+ * @constant kIOUSBHostPortConnectionSpeedLow A low-speed (1.5 Mb/s) device is connected
+ * @constant kIOUSBHostPortConnectionSpeedHigh A high-speed (480 Mb/s) device is connected)
+ * @constant kIOUSBHostPortConnectionSpeedSuper A superspeed (5 Gb/s) device is connected)
+ * @constant kIOUSBHostPortConnectionSpeedSuperPlus A superspeed (10 Gb/s) device is connected)
+ */
+enum IOUSBHostConnectionSpeed
+{
+    kIOUSBHostPortConnectionSpeedNone         = 0,
+    kIOUSBHostPortConnectionSpeedFull         = 1,
+    kIOUSBHostPortConnectionSpeedLow          = 2,
+    kIOUSBHostPortConnectionSpeedHigh         = 3,
+    kIOUSBHostPortConnectionSpeedSuper        = 4,
+    kIOUSBHostPortConnectionSpeedSuperPlus    = 5,
+    kIOUSBHostPortConnectionSpeedCount        = 6
+};
+
+
+
+/*!
+ * @brief Values returned by IOUSBHostDevice::GetPortStatus
+ *
+ * @constant kIOUSBHostPortStatusPortTypeMask The mask for bits representing the port type.
+ * @constant kIOUSBHostPortStatusPortTypeStandard A general-purpose USB port.
+ * @constant kIOUSBHostPortStatusPortTypeCaptive The attached device cannot be physically disconnected from the port.
+ * @constant kIOUSBHostPortStatusPortTypeInternal The attached device cannot be physically disconnected from the host machine.
+ * @constant kIOUSBHostPortStatusPortTypeAccessory The attached device may require authentication before function drivers can access it.
+ * @constant kIOUSBHostPortStatusConnectedSpeedMask The mask for bits representing the connection state.
+ * @constant kIOUSBHostPortStatusConnectedSpeedNone The port does not have a connected device.
+ * @constant kIOUSBHostPortStatusConnectedSpeedFull The port has a full-speed device connected.
+ * @constant kIOUSBHostPortStatusConnectedSpeedLow The port has a low-speed device connected.
+ * @constant kIOUSBHostPortStatusConnectedSpeedHigh The port has a high-speed device connected.
+ * @constant kIOUSBHostPortStatusConnectedSpeedSuper The port has a superspeed device connected.
+ * @constant kIOUSBHostPortStatusResetting The port is currently resetting the link.
+ * @constant kIOUSBHostPortStatusEnabled The port is enabled and packets are permitted to reach the device.  Not valid unless kIOUSBHostPortStatusConnectedSpeedMask is nonzero.
+ * @constant kIOUSBHostPortStatusSuspended The port is suspended.  Not valid unless kUSBHostPortStatusConnectedSpeedMask is nonzero.
+ * @constant kIOUSBHostPortStatusOvercurrent The port is in the overcurrent condition.
+ * @constant kIOUSBHostPortStatusTestMode The port is in test mode.
+ */
+enum IOUSBHostPortStatus
+{
+    kIOUSBHostPortStatusPortTypeMask              = IOUSBBitRange(0, 3),
+    kIOUSBHostPortStatusPortTypePhase             = IOUSBBitRangePhase(0, 3),
+    kIOUSBHostPortStatusPortTypeStandard          = (kIOUSBHostPortTypeStandard << IOUSBBitRangePhase(0, 3)),
+    kIOUSBHostPortStatusPortTypeCaptive           = (kIOUSBHostPortTypeCaptive << IOUSBBitRangePhase(0, 3)),
+    kIOUSBHostPortStatusPortTypeInternal          = (kIOUSBHostPortTypeInternal << IOUSBBitRangePhase(0, 3)),
+    kIOUSBHostPortStatusPortTypeAccessory         = (kIOUSBHostPortTypeAccessory << IOUSBBitRangePhase(0, 3)),
+    kIOUSBHostPortStatusPortTypeReserved          = IOUSBBitRange(4, 7),
+    kIOUSBHostPortStatusConnectedSpeedMask        = IOUSBBitRange(8, 10),
+    kIOUSBHostPortStatusConnectedSpeedPhase       = IOUSBBitRangePhase(8, 10),
+    kIOUSBHostPortStatusConnectedSpeedNone        = (kIOUSBHostPortConnectionSpeedNone << IOUSBBitRangePhase(8, 10)),
+    kIOUSBHostPortStatusConnectedSpeedFull        = (kIOUSBHostPortConnectionSpeedFull << IOUSBBitRangePhase(8, 10)),
+    kIOUSBHostPortStatusConnectedSpeedLow         = (kIOUSBHostPortConnectionSpeedLow << IOUSBBitRangePhase(8, 10)),
+    kIOUSBHostPortStatusConnectedSpeedHigh        = (kIOUSBHostPortConnectionSpeedHigh << IOUSBBitRangePhase(8, 10)),
+    kIOUSBHostPortStatusConnectedSpeedSuper       = (kIOUSBHostPortConnectionSpeedSuper << IOUSBBitRangePhase(8, 10)),
+    kIOUSBHostPortStatusConnectedSpeedSuperPlus   = (kIOUSBHostPortConnectionSpeedSuperPlus << IOUSBBitRangePhase(8, 10)),
+    kIOUSBHostPortStatusResetting                 = IOUSBBit(11),
+    kIOUSBHostPortStatusEnabled                   = IOUSBBit(12),
+    kIOUSBHostPortStatusSuspended                 = IOUSBBit(13),
+    kIOUSBHostPortStatusOvercurrent               = IOUSBBit(14),
+    kIOUSBHostPortStatusTestMode                  = IOUSBBit(15)
+};
+
+
+
+
+/*!
+ * @brief       Free a descriptor returned by a copy descriptor method.
+ * @discussion  Copy descriptor methods belonging to the IOUSBHost* classes will return
+ *              newly allocated buffers containing the requested descriptor.
+ *              These buffers must be freed using IOUSBFreeDescriptors().
+ *              e.g.  Descriptors returned by the following methods all need to be freed:
+ *              CopyDescriptor(), CopyConfigurationDescriptor(), CopyDeviceDescriptor(), ...
+ * @param       descriptor to be freed.
+ */
+
+void IOUSBFreeDescriptor(const IOUSBDeviceDescriptor * descriptor);
+void IOUSBFreeDescriptor(const IOUSBConfigurationDescriptor * descriptor);
+void IOUSBFreeDescriptor(const IOUSBBOSDescriptor * descriptor);
+void IOUSBFreeDescriptor(const IOUSBStringDescriptor * descriptor);
+
+
+#endif /* USBDriverKitDefs_h */

```