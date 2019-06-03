#IOUSBHost.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/AppleUSBStandard.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/AppleUSBStandard.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/AppleUSBStandard.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/AppleUSBStandard.h	2019-05-24 21:15:01.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHost.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHost.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHost.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHost.h	2019-05-24 21:15:01.000000000 -0400
@@ -0,0 +1,19 @@
+//
+//  IOUSBHost.h
+//  IOUSBHost
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+extern double              IOUSBHostVersionNumber;
+extern const unsigned char IOUSBHostVersionString[];
+
+#import <Foundation/Foundation.h>
+#import <IOUSBHost/AppleUSBStandard.h>
+#import <IOUSBHost/IOUSBHostDefinitions.h>
+#import <IOUSBHost/IOUSBHostObject.h>
+#import <IOUSBHost/IOUSBHostDevice.h>
+#import <IOUSBHost/IOUSBHostInterface.h>
+#import <IOUSBHost/IOUSBHostIOSource.h>
+#import <IOUSBHost/IOUSBHostPipe.h>
+#import <IOUSBHost/IOUSBHostStream.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostDefinitions.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostDefinitions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostDefinitions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostDefinitions.h	2019-05-24 21:15:01.000000000 -0400
@@ -0,0 +1,144 @@
+//
+//  IOUSBHostDefinitions.h
+//  IOUSBHost
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <IOKit/IOKitLib.h>
+#import <IOKit/IOMessage.h>
+#import <IOKit/usb/AppleUSBDefinitions.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+#pragma mark Completion Handlers
+
+typedef void (^ IOUSBHostCompletionHandler)(IOReturn status, NSUInteger bytesTransferred);
+
+/*!
+ * @brief AbsoluteTime represented as a uint64_t.
+ */
+typedef uint64_t IOUSBHostTime;
+
+/*!
+ * @struct      IOUSBHostIsochronousFrame
+ * @discussion  Structure representing a single frame in an isochronous transfer.
+ * @field       status Completion status for this individual frame. IOUSBHostFamily will initialize
+ *              this to kIOReturnInvalid and will update the field with a valid status code upon
+ *              completion of the frame.
+ * @field       requestCount The number of bytes requested to transfer for this frame.
+ *              This field must be initialized by the caller before the structure is submitted.
+ * @field       completeCount The number of bytes actually transferred for this frame.
+ *              IOUSBHostFamily will update this field upon completion of the frame.
+ * @field       timeStamp The observed IOUSBHostTime for this frame's completion.  Note that
+ *              interrupt latency and system load may result in more than one frame completing with
+ *              the same timestamp.
+ */
+typedef struct
+{
+    IOReturn      status;
+    uint32_t      requestCount;
+    uint32_t      completeCount;
+    IOUSBHostTime timeStamp;
+} IOUSBHostIsochronousFrame;
+
+/*!
+ * @brief      Isochronous IO completion handler.
+ * @param      status IOReturn result code for isochronous transfer.
+ * @param      frameList Frame list for isochronous transfer.
+ */
+typedef void (^ IOUSBHostIsochronousCompletionHandler)(IOReturn                  status,
+                                                       IOUSBHostIsochronousFrame frameList[_Nonnull]);
+#pragma mark General enumerations
+
+/*!
+ * @brief       NSErrorDomain for IOUSBHostFamily. Error codes are IOKit IOReturn codes.
+ * @constant    IOUSBHostErrorDomain domain for IOUSBHostFamily errors
+ */
+extern NSErrorDomain const IOUSBHostErrorDomain;
+
+/*!
+ * @enum        IOUSBHostAbortOption
+ * @brief       Options for <code>abort</code>
+ * @constant    IOUSBHostAbortOptionAsynchronous abort should return immediately without
+ *              waiting for the aborted IO to complete
+ * @constant    IOUSBHostAbortOptionSynchronous abort should not return until the aborted
+ *              IO has completed
+ * @discussion  To be used with @link abortDeviceRequestsWithOption:error: @/link
+ *              @link abortWithOption:error: @/link
+ */
+typedef NS_ENUM (NSUInteger, IOUSBHostAbortOption)
+{
+    IOUSBHostAbortOptionAsynchronous = 0,
+    IOUSBHostAbortOptionSynchronous
+};
+
+/*!
+ * @enum        IOUSBHostObjectInitOptions
+ * @brief       Options for <code>initWithIOService:options:queue:error:interestHandler</code>
+ * @constant    IOUSBHostObjectInitOptionsDeviceCapture Callers must have the "com.apple.vm.device-access" entitlement
+ *              and the IOUSBHostDevice IOService object needs to have successfully been authorized by IOServiceAuthorize().
+ *              If the caller has root privelages the entitlement and authorization is not needed. Using this option
+ *              will terminate all clients and drivers of the IOUSBHostDevice and associated IOUSBHostInterface clients
+ *              besides the caller.
+ *              Upon <code>destroy</code> of the IOUSBHostDevice, the device will be reset and drivers will be re-registered
+ *              for matching. This option is only valid for macOS
+ */
+typedef NS_OPTIONS (NSUInteger, IOUSBHostObjectInitOptions)
+{
+    IOUSBHostObjectInitOptionsNone          = 0,
+    IOUSBHostObjectInitOptionsDeviceCapture = (1 << 0)
+};
+
+/*!
+ * @brief Helper method for creating the <code>bmRequestType</code> field of a device request.
+ * @param direction The direction of the request.
+ * @param type the type of device request.
+ * @param recipient the recipient of the device request.
+ * @return uint8_t bmRequestType
+ */
+NS_INLINE uint8_t IOUSBHostDeviceRequestType(tIOUSBDeviceRequestDirectionValue direction,
+                                             tIOUSBDeviceRequestTypeValue      type,
+                                             tIOUSBDeviceRequestRecipientValue recipient)
+{
+    return ((direction << kIOUSBDeviceRequestDirectionPhase) & kIOUSBDeviceRequestDirectionMask)
+           | ((type << kIOUSBDeviceRequestTypePhase) & kIOUSBDeviceRequestTypeMask)
+           | ((recipient << kIOUSBDeviceRequestRecipientPhase) & kIOUSBDeviceRequestRecipientMask);
+}
+
+#pragma mark Registry property names
+
+typedef NSString* IOUSBHostMatchingPropertyKey NS_STRING_ENUM;
+extern IOUSBHostMatchingPropertyKey IOUSBHostMatchingPropertyKeyVendorID;
+extern IOUSBHostMatchingPropertyKey IOUSBHostMatchingPropertyKeyProductID;
+extern IOUSBHostMatchingPropertyKey IOUSBHostMatchingPropertyKeyProductIDMask;
+extern IOUSBHostMatchingPropertyKey IOUSBHostMatchingPropertyKeyProductIDArray;
+extern IOUSBHostMatchingPropertyKey IOUSBHostMatchingPropertyKeyInterfaceNumber;
+extern IOUSBHostMatchingPropertyKey IOUSBHostMatchingPropertyKeyConfigurationValue;
+extern IOUSBHostMatchingPropertyKey IOUSBHostMatchingPropertyKeyDeviceReleaseNumber;
+extern IOUSBHostMatchingPropertyKey IOUSBHostMatchingPropertyKeyInterfaceClass;
+extern IOUSBHostMatchingPropertyKey IOUSBHostMatchingPropertyKeyInterfaceSubClass;
+extern IOUSBHostMatchingPropertyKey IOUSBHostMatchingPropertyKeyInterfaceProtocol;
+extern IOUSBHostMatchingPropertyKey IOUSBHostMatchingPropertyKeyProductIDMask;
+extern IOUSBHostMatchingPropertyKey IOUSBHostMatchingPropertyKeyDeviceClass;
+extern IOUSBHostMatchingPropertyKey IOUSBHostMatchingPropertyKeyDeviceSubClass;
+extern IOUSBHostMatchingPropertyKey IOUSBHostMatchingPropertyKeyDeviceProtocol;
+extern IOUSBHostMatchingPropertyKey IOUSBHostMatchingPropertyKeySpeed;
+
+typedef NSString* IOUSBHostPropertyKey;
+extern IOUSBHostPropertyKey IOUSBHostPropertyKeyLocationID;
+
+typedef NSString* IOUSBHostDevicePropertyKey NS_STRING_ENUM;
+extern IOUSBHostDevicePropertyKey IOUSBHostDevicePropertyKeyVendorString;
+extern IOUSBHostDevicePropertyKey IOUSBHostDevicePropertyKeySerialNumberString;
+extern IOUSBHostDevicePropertyKey IOUSBHostDevicePropertyKeyContainerID;
+extern IOUSBHostDevicePropertyKey IOUSBHostDevicePropertyKeyCurrentConfiguration;
+
+typedef NSString* IOUSBHostInterfacePropertyKey NS_STRING_ENUM;
+extern IOUSBHostInterfacePropertyKey IOUSBHostInterfacePropertyKeyAlternateSetting;
+
+#pragma mark Miscellaneous
+
+extern NSTimeInterval const IOUSBHostDefaultControlCompletionTimeout;
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostDevice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostDevice.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostDevice.h	2019-05-24 21:15:01.000000000 -0400
@@ -0,0 +1,137 @@
+//
+//  IOUSBHostDevice.h
+//  IOUSBHost
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <IOUSBHost/IOUSBHostObject.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ * @class       IOUSBHostDevice
+ * @brief       The IOUSBHostObject representing a USB device
+ * @discussion  This class provides functionality to send control requests to the default control endpoint
+ */
+@interface IOUSBHostDevice : IOUSBHostObject
+
+#pragma mark Device Dictionary helpers
+/*!
+ * @brief       Creates a matching dictionary for an IOUSBHostDevice to be passed into
+ *              IOServiceGetMatchingService
+ * @param       vendorID NSNumber representation of device vendorID
+ * @param       productID NSNumber representation of device productID
+ * @param       bcdDevice NSNumber representation of device release number
+ * @param       deviceClass NSNumber representation of device class
+ * @param       deviceSubclass NSNumber representation of device subclass
+ * @param       deviceProtocol NSNumber representation of device protocol
+ * @param       speed NSNumber representation of device speed
+ * @param       productIDArray NSArray of NSNumbers representing all productIDs interested in.
+ *              If used do not specify the NSNumber productID field
+ * @return      CFMutableDictionaryRef to be used with IOService matching methods. To be released by
+ *              caller.
+ */
++ (CFMutableDictionaryRef)createMatchingDictionaryWithVendorID:(nullable NSNumber*)vendorID
+                                                     productID:(nullable NSNumber*)productID
+                                                     bcdDevice:(nullable NSNumber*)bcdDevice
+                                                   deviceClass:(nullable NSNumber*)deviceClass
+                                                deviceSubclass:(nullable NSNumber*)deviceSubclass
+                                                deviceProtocol:(nullable NSNumber*)deviceProtocol
+                                                         speed:(nullable NSNumber*)speed
+                                                productIDArray:(nullable NSArray*)productIDArray NS_REFINED_FOR_SWIFT;
+
+#pragma mark Requests
+/*!
+ * @brief       Select a new configuration for the device
+ * @discussion  This method will select a new configuration for a device. If the device was
+ *              previously configured all child interfaces will be terminated prior to setting
+ *              the new configuration.  This method will send the SET_CONFIGURATION control request
+ *              (USB 2.0 9.4.7) to the device. The interfaces will be registered for matching by
+ *              default. After the completion of this call, the interfaces are not guaranteed
+ *              to be immediately available.
+ * @param       value Configuration value to select
+ * @param       matchInterfaces If YES, any interfaces within the new configuration will be
+ *              registered for matching. By default this is set to YES.
+ * @return      YES on success, an IOReturn error code will be reported on failure.
+ */
+- (BOOL)configureWithValue:(NSUInteger)value
+           matchInterfaces:(BOOL)matchInterfaces
+                     error:(NSError* _Nullable*)error NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @brief       Select a new configuration for the device
+ * @discussion  This method will select a new configuration for a device.  If the device was
+ *              previously configured all child interfaces will be terminated prior to setting
+ *              the new configuration.  This method will send the SET_CONFIGURATION control request
+ *              (USB 2.0 9.4.7) to the device. The interfaces will be registered for matching by
+ *              default. After the completion of this call, the interfaces are not guaranteed
+ *              to be immediately available.
+ * @param       value Configuration value to select
+ * @return      YES on success, an IOReturn error code will be reported on failure.
+ */
+- (BOOL)configureWithValue:(NSUInteger)value
+                     error:(NSError* _Nullable*)error NS_SWIFT_UNAVAILABLE("Please use the refined for Swift API");
+
+#pragma mark Descriptors
+
+/*!
+ * @brief       Return the device descriptor
+ * @discussion  This method uses descriptorWithType to retrieve the device descriptor.
+ * @return      Pointer to the device descriptor, or nil if the service is terminating.
+ */
+@property(readonly, nullable) const IOUSBDeviceDescriptor* deviceDescriptor;
+
+/*!
+ * @brief       Return the capability descriptors of the device
+ * @discussion  This method uses descriptorWithType to return the device's BOS descriptors
+ * @return      Pointer to the BOS descriptor if found, otherwise nil.
+ */
+@property(readonly, nullable) const IOUSBBOSDescriptor* capabilityDescriptors;
+
+/*!
+ * @brief       Return the configuration descriptor at a specified index
+ * @discussion  This method uses descriptorWithType to retrieve the configuration descriptor.
+ * @param       index Descriptor index value
+ * @return      Pointer of the configuration descriptor if found, otherwise nil. An IOReturn error
+ *              code will be reported on failure.
+ */
+-(nullable const IOUSBConfigurationDescriptor*)configurationDescriptorWithIndex:(NSUInteger)index
+                                                                          error:(NSError* _Nullable*)error;
+
+/*!
+ * @brief       Return the configuration descriptor with a specified value
+ * @discussion  This method uses descriptorWithType to search for a configuration descriptor with a
+ *              specific <code>bConfigurationValue</code> field.
+ * @param       configurationValue Value to match
+ * @return      Pointer of the configuration descriptor if found, otherwise nil. An IOReturn error
+ *              code will be reported on failure.
+ */
+-(nullable const IOUSBConfigurationDescriptor*)configurationDescriptorWithConfigurationValue:(NSUInteger)configurationValue
+                                                                                       error:(NSError* _Nullable*)error;
+
+/*!
+ * @brief       Return the currently selected configuration descriptor
+ * @discussion  This method uses descriptorWithType to return the configuration descriptor currently
+ *              selected after a successful setConfiguration call
+ * @return      Pointer to the configuration descriptor if found, or nil if the device is not
+ *              configured
+ */
+@property(readonly, nullable) const IOUSBConfigurationDescriptor* configurationDescriptor;
+
+#pragma mark Miscellaneous
+/*!
+ * @brief       Terminate the device and attempt to reenumerate it
+ * @discussion  This function will reset and attempt to reenumerate the USB device.
+ *              The current IOUSBHostDevice object and all of its children will be terminated.
+ *              A new IOUSBHostDevice IOService object will be created and registered if the reset
+ *              is successful and the previous object has finished terminating. The framework IOUSBHostDevice
+ *              will no longer have a valid connection with IOService userclient after the call returns
+ *              successfully. A new framework client will need to be created to use the re-enumerated device.
+ * @return      YES on success, an IOReturn error code will be reported on failure.
+ */
+- (BOOL)resetWithError:(NSError* _Nullable*)error;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostIOSource.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostIOSource.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostIOSource.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostIOSource.h	2019-05-24 21:15:01.000000000 -0400
@@ -0,0 +1,62 @@
+//
+//  IOUSBHostIOSource.h
+//  IOUSBHost
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <IOUSBHost/IOUSBHostDefinitions.h>
+#import <IOUSBHost/IOUSBHostInterface.h>
+
+NS_ASSUME_NONNULL_BEGIN
+/*!
+ * @class   IOUSBHostIOSource
+ * @brief   The abstract class IOUSBHostPipe and IOUSBHostStream derive from.
+ * @details Defines common methods that are shared between IOUSBHostPipe and IOUSBHostStream.
+ */
+@interface IOUSBHostIOSource : NSObject
+
+- (instancetype)init __attribute__((unavailable("Please use copyPipe or copyStream")));
+
+/*!
+ * @brief   Retrieve the source's IOUSBHostInterface
+ * @return  IOUSBHostInterface pointer that the IOSource was created from.
+ */
+@property(readonly) IOUSBHostInterface* hostInterface;
+
+/*!
+ * @brief   Retrieve the device's address
+ * @return  Current address of the device
+ */
+@property(readonly) NSUInteger deviceAddress;
+
+/*!
+ * @brief   Retrieve the IOSource's endpoint address
+ * @return  Current address of the endpoint
+ */
+@property(readonly) NSUInteger endpointAddress;
+
+/*!
+ * @struct      IOUSBHostIOSourceDescriptors
+ * @brief       Encapsulates descriptors for a single endpoint
+ * @discussion  The IOUSBHostIOSourceDescriptors struct is used to initialize and adjust
+ *              pipes in the system. The bcdUSB member must be initialized to the USB revision
+ *              supported by the device. Acceptable values are 0x0110, 0x0200, 0x0300, 0x0310. The
+ *              descriptor member must always be initialized with a valid endpoint descriptor. The
+ *              ssCompanionDescriptor and sspCompanionDescriptor members may be
+ *              required for bcdUSB versions 0x0300 and greater, depending on device operating
+ *              speed and values set in the descriptors.  See USB 3.1 § 9.5 for more information on
+ *              when these descriptors may be required.
+ */
+typedef struct
+{
+    uint16_t                                                  bcdUSB;
+    IOUSBEndpointDescriptor                                   descriptor;
+    IOUSBSuperSpeedEndpointCompanionDescriptor                ssCompanionDescriptor;
+    IOUSBSuperSpeedPlusIsochronousEndpointCompanionDescriptor sspCompanionDescriptor;
+} IOUSBHostIOSourceDescriptors;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostInterface.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostInterface.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostInterface.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostInterface.h	2019-05-24 21:15:01.000000000 -0400
@@ -0,0 +1,113 @@
+//
+//  IOUSBHostInterface.h
+//  IOUSBHost
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <IOUSBHost/IOUSBHostObject.h>
+
+@class IOUSBHostPipe;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ * @class       IOUSBHostInterface
+ * @brief       The IOUSBHostObject representing a USB interface
+ * @discussion  This class provides functionality to send control requests to the default control endpoint, as well as
+ *              create IOUSBHostPipe objects to transfer data.
+ */
+@interface IOUSBHostInterface : IOUSBHostObject
+
+#pragma mark Interface Dictionary helpers
+/*!
+ * @brief       Creates a matching dictionary for an IOUSBHostInterface to be passed into
+ *              IOServiceGetMatchingService
+ * @param       vendorID NSNumber representation of device vendorID
+ * @param       productID NSNumber representation of device productID
+ * @param       bcdDevice NSNumber representation of device release number
+ * @param       interfaceNumber NSNumber representation of interface number
+ * @param       configurationValue NSNumber representation of the device's configurationValue
+ * @param       interfaceClass NSNumber representation of interface class
+ * @param       interfaceSubclass NSNumber representation of interface subclass
+ * @param       interfaceProtocol NSNumber representation of interface protocol
+ * @param       speed NSNumber representation of device speed
+ * @param       productIDArray NSArray of NSNumbers representing all productIDs interested in.
+ *              If used do not specify the NSNumber productID field
+ * @return      CFMutableDictionaryRef to be used with IOService matching methods. To be released
+ *              by caller.
+ */
++ (CFMutableDictionaryRef)createMatchingDictionaryWithVendorID:(nullable NSNumber*)vendorID
+                                                     productID:(nullable NSNumber*)productID
+                                                     bcdDevice:(nullable NSNumber*)bcdDevice
+                                               interfaceNumber:(nullable NSNumber*)interfaceNumber
+                                            configurationValue:(nullable NSNumber*)configurationValue
+                                                interfaceClass:(nullable NSNumber*)interfaceClass
+                                             interfaceSubclass:(nullable NSNumber*)interfaceSubclass
+                                             interfaceProtocol:(nullable NSNumber*)interfaceProtocol
+                                                         speed:(nullable NSNumber*)speed
+                                                productIDArray:(nullable NSArray*)productIDArray NS_REFINED_FOR_SWIFT;
+#pragma mark Power management
+
+/*!
+ * @brief       Retrieve the current idle suspend timeout.
+ *              See @link setIdleTimeout @/link
+ * @return      The amount of time after all pipes are idle to wait before
+ *              suspending the device,
+ */
+@property(readonly) NSTimeInterval idleTimeout;
+
+/*!
+ * @brief       Sets the desired idle suspend timeout for the interface
+ * @discussion  Once the interface is considered idle, it will defer electrical suspend of the
+ *              device for the specified duration.
+ * @param       idleTimeout The amount of time after all pipes are idle to
+ *              wait before suspending the device.
+ * @return      YES on success. An IOReturn error code will be reported on failure.
+ */
+- (BOOL)setIdleTimeout:(NSTimeInterval)idleTimeout
+                 error:(NSError* _Nullable*)error;
+
+#pragma mark Descriptors
+
+/*!
+ * @brief       Retrieve the configuration descriptor associated with this interface
+ * @return      IOUSBConfigurationDescriptor pointer
+ */
+@property(readonly) const IOUSBConfigurationDescriptor* configurationDescriptor;
+
+/*!
+ * @brief       Retrieve the interface descriptor associated with this interface.
+ * @return      IOUSBInterfaceDescriptor pointer
+ */
+@property(readonly) const IOUSBInterfaceDescriptor* interfaceDescriptor;
+
+#pragma mark Alternate setting and pipe management
+
+/*!
+ * @brief       Select an alternate setting for this interface
+ * @discussion  This method is used to select an alternate setting for the interface. All pending IO
+ *              on the interface's pipes will be aborted, and the open pipes will be closed. The
+ *              IOUSBHostPipe objects already created will no longer be valid. The new alternate
+ *              setting will be selected via SET_INTERFACE control request (USB 2.0 9.4.10).
+ * @param       alternateSetting Alternate interface number to activate
+ * @return      YES on success, an IOReturn error code will be reported on failure.
+ */
+- (BOOL)selectAlternateSetting:(NSUInteger)alternateSetting
+                         error:(NSError* _Nullable*)error;
+
+/*!
+ * @brief       Return the pipe whose <code>bEndpointAddress</code> matches <code>address</code>
+ * @discussion  This method will return the pipe whose <code>bEndpointAddress</code>
+ *              matches <code>address</code>. If the pipe is returned successfully, it will maintain
+ *              a reference to the IOUSBHostInterface.
+ * @param       address Endpoint address of the pipe
+ * @return      Pointer to an IOUSBHostPipe object or nil. The IOUSBHostPipe is to be released by the caller.
+ *              An IOReturn error code will be reported on failure.
+ */
+- (nullable IOUSBHostPipe*)copyPipeWithAddress:(NSUInteger)address
+                                         error:(NSError* _Nullable*)error;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostObject.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostObject.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostObject.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostObject.h	2019-05-24 21:15:01.000000000 -0400
@@ -0,0 +1,337 @@
+//
+//  IOUSBHostObject.h
+//  IOUSBHost
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <IOUSBHost/IOUSBHostDefinitions.h>
+
+NS_ASSUME_NONNULL_BEGIN
+/*!
+ * @class   IOUSBHostObject
+ * @brief   The Abstract class IOUSBHostDevice and IOUSBHostInterface derive from.
+ * @details Defines common methods that are shared between IOUSBHostDevice and IOUSBHostInterface including instance
+ *          management.
+ */
+@interface IOUSBHostObject : NSObject
+
+    typedef void (^ IOUSBHostInterestHandler)(IOUSBHostObject* hostObject, uint32_t messageType, void* _Nullable messageArgument);
+
+#pragma mark session management and creation
+
+- (instancetype)init __attribute__((unavailable("Please use initWithIOService:queue:error:interestHandler.")));
+
+/*!
+ * @brief      Initializes IOUSBHostObject object along with user client
+ * @discussion If the io_service_t is not found nil will be returned. If an IOUSBHostDevice or
+ *             IOUSBHostInterface user client is already created, nil will be returned.
+ *             Upon creation, exclusive ownership of the IOService will be established. When done
+ *             using the object destroy must be called on the object.
+ * @param      ioService io_service_t of the IOUSBHostDevice or IOUSBHostInterface
+ *             the user client is for. The IOUSBHostObject will keep a reference to the io_service_t
+ *             and release it after the IOUSBHostObject has been released.
+ * @param      options IOUSBHostObjectInitOptions. Default value is IOUSBHostObjectInitOptionsNone
+ * @param      queue A serial queue that all asynchronous io will be serviced. By
+ *             default a serial queue will be created on behalf of the client. Setting
+ *             a queue will create a dispatch source event handler for the target queue to service
+ *             all underlying io and notifications.
+ * @param      interestHandler IOUSBHostInterestHandler a generalInterest IOService handler. This is
+ *             to handle underlying service state changes such as termination. See
+ *             IOServiceAddInterestNotification in IOKitLib for more details. All notifications will be serviced
+ *             on an internal serial queue separate from the IO queue.
+ * @return     An IOUSBHostDevice or IOUSBHostInterface. The object is to be released by the caller.
+ *             An IOReturn error code will be reported on failure.
+ */
+- (nullable instancetype)initWithIOService:(io_service_t)ioService
+                                   options:(IOUSBHostObjectInitOptions)options
+                                     queue:(nullable dispatch_queue_t)queue
+                                     error:(NSError* _Nullable*)error
+                           interestHandler:(nullable IOUSBHostInterestHandler)interestHandler NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @brief      Initializes IOUSBHostObject object along with user client
+ * @discussion This method should be called from either IOUSBHostDevice or IOUSBHostInterface.
+ *             If the io_service_t is not found nil will be returned. If an IOUSBHostDevice or
+ *             IOUSBHostInterface user client is already created, nil will be returned.
+ *             Upon creation, exclusive ownership of the IOService will be established. When done
+ *             using the object destroy must be called on the object.
+ * @param      ioService io_service_t of the IOUSBHostDevice or IOUSBHostInterface
+ *             the user client is for. The IOUSBHostObject will keep a reference to the io_service_t
+ *             and release it after the IOUSBHostObject has been released.
+ * @param      queue A serial queue that all asynchronous io will be serviced. By
+ *             default a serial queue will be created on behalf of the client. Setting
+ *             a queue will create a dispatch source event handler for the target queue to service
+ *             all underlying io and notifications.
+ * @param      interestHandler IOUSBHostInterestHandler a generalInterest IOService handler. This is
+ *             to handle underlying service state changes such as termination. See
+ *             IOServiceAddInterestNotification in IOKitLib for more details. All notifications will be serviced
+ *             on an internal serial queue separate from the IO queue.
+ * @return     An IOUSBHostDevice or IOUSBHostInterface. The object is to be released by the caller.
+ *             An IOReturn error code will be reported on failure.
+ */
+- (nullable instancetype)initWithIOService:(io_service_t)ioService
+                                     queue:(nullable dispatch_queue_t)queue
+                                     error:(NSError* _Nullable*)error
+                           interestHandler:(nullable IOUSBHostInterestHandler)interestHandler NS_SWIFT_UNAVAILABLE("Please use the refined for Swift API");
+/*!
+ * @brief      Removes underlying allocations of the IOUSBHostObject object along with user client
+ * @discussion When the IOUSBHostObject is no longer needed, destroy must be called. This will destroy
+ *             the connection with the user client and de-register interest on the service. If the object
+ *             is free'd destroy will be called automatically. Calling destroy multiple times has no effect.
+ */
+- (void)destroy;
+
+/*!
+ * @brief   Retrieve the IOUSBHostObject's io_service_t.
+ */
+@property(readonly) io_service_t ioService;
+
+/*!
+ * @brief      The dispatch queue that all asynchronous io will be serviced.
+ */
+@property(readonly) dispatch_queue_t queue;
+
+#pragma mark Device Requests
+
+/*!
+ * @brief      Send a request on the default control endpoint
+ * @discussion This method will send a synchronous request on the default control endpoint, and
+ *             will not return until the request is complete.
+ * @param      request IOUSBDeviceRequest structure.
+ * @param      data An NSMutableData* defining the memory to use for the request's data phase.
+ * @param      bytesTransferred Optional NSUInteger reference which will be updated with the byte
+ *             count of the completed data phase.
+ * @param      completionTimeout Timeout of the request. If 0, the request will never timeout. By
+ *             default this value is IOUSBHostDefaultControlCompletionTimeout.
+ * @return     YES on success, an IOReturn error code will be reported on failure.
+ */
+- (BOOL)sendDeviceRequest:(IOUSBDeviceRequest)request
+                     data:(nullable NSMutableData*)data
+         bytesTransferred:(nullable NSUInteger*)bytesTransferred
+        completionTimeout:(NSTimeInterval)completionTimeout
+                    error:(NSError* _Nullable*)error NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @brief      Send a request on the default control endpoint
+ * @discussion This method will send a synchronous request on the default control endpoint, and
+ *             will not return until the request is complete.
+ * @param      request IOUSBDeviceRequest structure.
+ * @param      data An NSMutableData* defining the memory to use for the request's data phase.
+ * @param      bytesTransferred Optional NSUInteger reference which will be updated with the byte
+ *             count of the completed data phase.
+ * @return     YES on success, an IOReturn error code will be reported on failure.
+ */
+- (BOOL)sendDeviceRequest:(IOUSBDeviceRequest)request
+                     data:(nullable NSMutableData*)data
+         bytesTransferred:(nullable NSUInteger*)bytesTransferred
+                    error:(NSError* _Nullable*)error  NS_SWIFT_UNAVAILABLE("Please use the refined for Swift API");
+
+/*!
+ * @brief      Send a request on the default control endpoint
+ * @discussion This method will send a synchronous request on the default control endpoint, and
+ *             will not return until the request is complete.
+ * @param      request IOUSBDeviceRequest structure.
+ * @return     YES on success, an IOReturn error code will be reported on failure.
+ */
+- (BOOL)sendDeviceRequest:(IOUSBDeviceRequest)request
+                    error:(NSError* _Nullable*)error  NS_SWIFT_UNAVAILABLE("Please use the refined for Swift API");
+
+/*!
+ * @brief      Enqueue a request on the default control endpoint
+ * @discussion This method will enqueue an asynchronous request on the default control endpoint.
+ *             If successful, the provided completionHandler will be called to report the status
+ *             of the completed IO.
+ * @param      data An NSMutableData* defining the memory to use for the request's data phase.
+ * @param      completionTimeout Timeout of the request. If 0, the request will never timeout. By
+ *             default this value is IOUSBHostDefaultControlCompletionTimeout
+ * @param      completionHandler an IOUSBHostCompletionHandler
+ * @return     YES on success, an IOReturn error code will be reported on failure
+ */
+- (BOOL)enqueueDeviceRequest:(IOUSBDeviceRequest)request
+                        data:(nullable NSMutableData*)data
+           completionTimeout:(NSTimeInterval)completionTimeout
+                       error:(NSError* _Nullable*)error
+           completionHandler:(nullable IOUSBHostCompletionHandler)completionHandler NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @brief      Enqueue a request on the default control endpoint
+ * @discussion This method will enqueue an asynchronous request on the default control endpoint.
+ *             If successful, the provided completionHandler will be called to report the status
+ *             of the completed IO.
+ * @param      data An NSMutableData* defining the memory to use for the request's data phase.
+ * @param      completionHandler an IOUSBHostCompletionHandler
+ * @return     YES on success, an IOReturn error code will be reported on failure
+ */
+- (BOOL)enqueueDeviceRequest:(IOUSBDeviceRequest)request
+                        data:(nullable NSMutableData*)data
+                       error:(NSError* _Nullable*)error
+           completionHandler:(nullable IOUSBHostCompletionHandler)completionHandler  NS_SWIFT_UNAVAILABLE("Please use the refined for Swift API");
+
+/*!
+ * @brief      Enqueue a request on the default control endpoint
+ * @discussion This method will enqueue an asynchronous request on the default control endpoint.
+ *             If successful, the provided completionHandler will be called to report the status
+ *             of the completed IO.
+ *             default this value is IOUSBHostDefaultControlCompletionTimeout
+ * @param      completionHandler an IOUSBHostCompletionHandler
+ * @return     YES on success, an IOReturn error code will be reported on failure
+ */
+- (BOOL)enqueueDeviceRequest:(IOUSBDeviceRequest)request
+                       error:(NSError* _Nullable*)error
+           completionHandler:(nullable IOUSBHostCompletionHandler)completionHandler  NS_SWIFT_UNAVAILABLE("Please use the refined for Swift API");
+
+/*!
+ * @brief      Abort device requests
+ * @discussion This method will abort any requests made via the @link sendDeviceRequest @/link and
+ *             @link enqueueDeviceRequest @/link methods.
+ * @param      option IOUSBHostAbortOption by default IOUSBHostAbortOptionSynchronous is used
+ * @return     YES on success, an IOReturn error code will be reported on failure
+ */
+- (BOOL)abortDeviceRequestsWithOption:(IOUSBHostAbortOption)option
+                                error:(NSError* _Nullable*)error NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @brief      Abort device requests
+ * @discussion This method will abort any requests made via the @link sendDeviceRequest @/link and
+ *             @link enqueueDeviceRequest @/link methods.
+ * @return     YES on success, an IOReturn error code will be reported on failure
+ */
+- (BOOL)abortDeviceRequestsWithError:(NSError* _Nullable*)error  NS_SWIFT_UNAVAILABLE("Please use the refined for Swift API");
+
+#pragma mark Descriptors
+/*!
+ * @brief       Retrieve a descriptor from the cache or the device
+ * @discussion  This method will search the descriptor cache for the descriptor that matches the
+ *              input arguments.  If the descriptor is not in the cache, a GET_DESCRIPTOR control
+ *              request (USB 2.0 9.4.3) will be issued to retrieve the descriptor from the device.
+ *              If the device request is successful, the retrieved descriptor will be added to the
+ *              cache.
+ * @param       type <code>bDescriptorType</code> of the descriptor to find.
+ * @param       length Reference to a NSUInteger which will be updated with the length of the
+ *              descriptor. As input, used as <code>wLength</code> when fetching variable-length
+ *              configuration or BOS descriptors, or when fetching nonstandard descriptor types.
+ * @param       index Descriptor index value.  Low byte of <code>wValue</code> of the SET_DESCRIPTOR
+ *              control request (USB 2.0 9.4.8). By default the value is 0
+ * @param       languageID Descriptor language ID.  <code>wIndex</code> of the SET_DESCRIPTOR
+ *              control request (USB 2.0 9.4.8).  By default the value is 0
+ * @param       requestType tDeviceRequestType to be used for a GET_DESCRIPTOR control request.
+ *              By default the value is IOUSBRequestTypeStandard
+ * @param       requestRecipient tDeviceRequestRecipient to be used for a GET_DESCRIPTOR control
+ *              request. By default the value is IOUSBRequestRecipientDevice
+ * @return      Pointer to the cached descriptor if found, otherwise nil. An IOReturn error code
+ *              will be reported on failure.
+ */
+- (nullable const IOUSBDescriptor*)descriptorWithType:(tIOUSBDescriptorType)type
+                                               length:(NSUInteger*)length
+                                                index:(NSUInteger)index
+                                           languageID:(NSUInteger)languageID
+                                          requestType:(tIOUSBDeviceRequestTypeValue)requestType
+                                     requestRecipient:(tIOUSBDeviceRequestRecipientValue)requestRecipient
+                                                error:(NSError* _Nullable*)error NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @brief       Retrieve a descriptor from the cache or the device
+ * @discussion  This method will search the descriptor cache for the descriptor that matches the
+ *              input arguments.  If the descriptor is not in the cache, a GET_DESCRIPTOR control
+ *              request (USB 2.0 9.4.3) will be issued to retrieve the descriptor from the device.
+ *              If the device request is successful, the retrieved descriptor will be added to the
+ *              cache.
+ * @param       type <code>bDescriptorType</code> of the descriptor to find.
+ * @param       length Reference to a NSUInteger which will be updated with the length of the
+ *              descriptor. As input, used as <code>wLength</code> when fetching variable-length
+ *              configuration or BOS descriptors, or when fetching nonstandard descriptor types.
+ * @param       index Descriptor index value.  Low byte of <code>wValue</code> of the SET_DESCRIPTOR
+ *              control request (USB 2.0 9.4.8). By default the value is 0
+ * @param       languageID Descriptor language ID.  <code>wIndex</code> of the SET_DESCRIPTOR
+ *              control request (USB 2.0 9.4.8).  By default the value is 0
+ * @return      Pointer to the cached descriptor if found, otherwise nil. An IOReturn error code
+ *              will be reported on failure.
+ */
+- (nullable const IOUSBDescriptor*)descriptorWithType:(tIOUSBDescriptorType)type
+                                               length:(NSUInteger*)length
+                                                index:(NSUInteger)index
+                                           languageID:(NSUInteger)languageID
+                                                error:(NSError* _Nullable*)error  NS_SWIFT_UNAVAILABLE("Please use the refined for Swift API");
+
+/*!
+ * @brief       Retrieve a descriptor from the cache or the device
+ * @discussion  This method will search the descriptor cache for the descriptor that matches the
+ *              input arguments.  If the descriptor is not in the cache, a GET_DESCRIPTOR control
+ *              request (USB 2.0 9.4.3) will be issued to retrieve the descriptor from the device.
+ *              If the device request is successful, the retrieved descriptor will be added to the
+ *              cache.
+ * @param       type <code>bDescriptorType</code> of the descriptor to find.
+ * @param       length Reference to a NSUInteger which will be updated with the length of the
+ *              descriptor. As input, used as <code>wLength</code> when fetching variable-length
+ *              configuration or BOS descriptors, or when fetching nonstandard descriptor types.
+ *              By default the value is 0
+ * @return      Pointer to the cached descriptor if found, otherwise nil. An IOReturn error code
+ *              will be reported on failure.
+ */
+- (nullable const IOUSBDescriptor*)descriptorWithType:(tIOUSBDescriptorType)type
+                                               length:(NSUInteger*)length
+                                                error:(NSError* _Nullable*)error  NS_SWIFT_UNAVAILABLE("Please use the refined for Swift API");
+
+/*!
+ * @brief       Returns the string from a string descriptor
+ * @discussion  This method uses descriptorWithType to retrieve the string descriptor.
+ * @param       index Descriptor index value.  Low byte of <code>wValue</code> of the
+ *              SET_DESCRIPTOR control request (USB 2.0 9.4.8).
+ * @param       languageID Descriptor language ID.  <code>wIndex</code> of the SET_DESCRIPTOR
+ *              control request (USB 2.0 9.4.8). By default this value is kLanguageIDEnglishUS
+ * @return      NSString reference to string from descriptor, an IOReturn error code will be reported on
+ *              failure.
+ */
+- (nullable const NSString*)stringWithIndex:(NSUInteger)index
+                                 languageID:(NSUInteger)languageID
+                                      error:(NSError* _Nullable*)error NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @brief       Returns the string from a string descriptor
+ * @discussion  This method uses descriptorWithType to retrieve the string descriptor.
+ * @param       index Descriptor index value.  Low byte of <code>wValue</code> of the
+ *              SET_DESCRIPTOR control request (USB 2.0 9.4.8).
+ * @return      NSString reference to string from descriptor, an IOReturn error code will be reported on
+ *              failure.
+ */
+- (nullable const NSString*)stringWithIndex:(NSUInteger)index
+                                      error:(NSError* _Nullable*)error  NS_SWIFT_UNAVAILABLE("Please use the refined for Swift API");
+
+#pragma mark Miscellaneous
+
+/*!
+ * @brief   Retrieve the current address of the device.
+ */
+@property(readonly) NSUInteger deviceAddress;
+
+/*!
+ * @brief       Return the current frame number of the USB controller
+ * @discussion  This method will return the current frame number of the USB controller,
+ *              omitting micro frame.  This is most useful for scheduling future isochronous
+ *              requests.
+ * @param       time If not nil, this will be updated with the current system time
+ * @return      The current frame number
+ */
+- (uint64_t)frameNumberWithTime:(nullable IOUSBHostTime*)time NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @brief       Allocate a buffer to be used for I/O
+ * @discussion  This method will allocate and map an IOBufferMemoryDescriptor optimized for use
+ *              by the underlying controller hardware. A buffer allocated by this method will not
+ *              be bounced to perform DMA operations.
+ *              Because the NSMutableData is backed by kernel memory, the length and capacity are
+ *              not mutable. Any changes to the length or capacity will cause an exception to be
+ *              thrown.
+ * @param       capacity Size of the buffer to allocate
+ * @return      NSMutableData of memory mapped to user space of an IOBufferMemoryDescriptor if successful,
+ *              otherwise nil. An IOReturn error code will be reported on failure. The result is
+ *              to be released by the caller
+ */
+- (nullable NSMutableData*)ioDataWithCapacity:(NSUInteger)capacity
+                                        error:(NSError* _Nullable*)error;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostPipe.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostPipe.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostPipe.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostPipe.h	2019-05-24 21:15:01.000000000 -0400
@@ -0,0 +1,318 @@
+//
+//  IOUSBHostPipe.h
+//  IOUSBHost
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <IOUSBHost/IOUSBHostIOSource.h>
+
+@class IOUSBHostStream;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ * @class       IOUSBHostPipe
+ * @brief       The IOUSBHostIOSource representing a USB endpoint
+ * @discussion  This class provides functionality to transfer data across USB.
+ */
+@interface IOUSBHostPipe : IOUSBHostIOSource
+
+#pragma mark Descriptors
+
+/*!
+ * @brief       Retrieve the Original descriptor used when creating the pipe.
+ * @return      IOUSBHostIOSourceDescriptors pointer
+ */
+@property(readonly) const IOUSBHostIOSourceDescriptors* originalDescriptors;
+
+/*!
+ * @brief       Retrieve the current descriptor controlling the endpoint.
+ * @return      IOUSBHostIOSourceDescriptors pointer
+ */
+@property(readonly) const IOUSBHostIOSourceDescriptors* descriptors;
+
+#pragma mark Bus Policies
+/*!
+ * @brief       Adjust behavior of periodic endpoints to consume a different amount of bus bandwidth
+ * @discussion  Periodic (interrupt and isochronous) endpoints reserve bus bandwidth when they are
+ *              created, which takes into account max packet size, burst size, and the endpoint
+ *              service interval.  If a function driver knows the endpoint will not use all of the
+ *              allocated bandwidth, the <code>adjustPolicy</code> method may be used to reduce the
+ *              bandwidth reserved for the endpoint.  The original endpoint descriptors should be
+ *              copied and modified to adjust max packet size, mult, burst, and interval, and then
+ *              passed to <code>adjustPolicy</code>.  The altered descriptors must pass
+ *              <code>validateEndpointDescriptor(...)</code> from the kernel for policy changes to be
+ *              processed.
+ * @param       descriptors Reference to an IOUSBHostIOSourceDescriptors describing the
+ *              new endpoint policy
+ * @return      YES on success, an IOReturn error code will be reported on failure
+ */
+-(BOOL)adjustPipeWithDescriptors:(const IOUSBHostIOSourceDescriptors*)descriptors
+                           error:(NSError* _Nullable*)error;
+
+/*!
+ * @brief       Retrieve the current idle suspend timeout.
+ *              See @link setIdleTimeout @/link
+ * @return      The amount of time after all pipes are idle to wait before
+ *              suspending the device,
+ */
+@property(readonly) NSTimeInterval idleTimeout;
+
+/*!
+ * @brief       Sets the desired idle suspend timeout for the interface
+ * @discussion  Once the interface is considered idle, it will defer electrical suspend of the
+ *              device for the specified duration.
+ * @param       idleTimeout The amount of time after all pipes are idle to
+ *              wait before suspending the device.
+ * @return      YES on success. An IOReturn error code will be reported on failure.
+ */
+- (BOOL)setIdleTimeout:(NSTimeInterval)idleTimeout
+                 error:(NSError* _Nullable*)error;
+
+/*!
+ * @brief       Clear the halt condition of the pipe.
+ * @discussion  When a bulk or interrupt USB endpoint encounters any IO error other than a timeout,
+ *              it transitions to a Halted state which must be cleared to perform additional IO on
+ *              the endpoint.  This method will clear the halted condition for the endpoint,
+ *              including sending a CLEAR_TT_BUFFER control request  (USB 2.0 11.24.2.3) to an
+ *              intermediate hub if required.  All pending IO on the endpoint will be aborted, and
+ *              the data toggle for the endpoint will also be reset. ClearStall is not required for
+ *              control endpoints.
+ * @return      YES on success, an IOReturn error code will be reported on failure
+ */
+-(BOOL)clearStallWithError:(NSError* _Nullable*)error;
+
+#pragma mark Control requests
+
+/*!
+ * @brief       Send a request on a control endpoint
+ * @discussion  This method will send a synchronous request on a control endpoint, and will not
+ *              return until the request is complete.
+ * @param       request IOUSBDeviceRequest structure.
+ * @param       data An NSMutableData* defining the memory to use for the request's data phase.
+ * @param       bytesTransferred An NSUInteger reference which will be updated with the byte count
+ *              of the completed data phase.
+ * @param       completionTimeout Timeout of the request.  If 0, the request will never timeout.
+ *              The default value is IOUSBHostDefaultControlCompletionTimeout.
+ * @return      YES on success, an IOReturn error code will be reported on failure
+ */
+- (BOOL)sendControlRequest:(IOUSBDeviceRequest)request
+                      data:(nullable NSMutableData*)data
+          bytesTransferred:(nullable NSUInteger*)bytesTransferred
+         completionTimeout:(NSTimeInterval)completionTimeout
+                     error:(NSError* _Nullable*)error NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @brief       Send a request on a control endpoint
+ * @discussion  This method will send a synchronous request on a control endpoint, and will not
+ *              return until the request is complete.
+ * @param       request IOUSBDeviceRequest structure.
+ * @param       data An NSMutableData* defining the memory to use for the request's data phase.
+ * @param       bytesTransferred An NSUInteger reference which will be updated with the byte count
+ *              of the completed data phase.
+ * @return      YES on success, an IOReturn error code will be reported on failure
+ */
+- (BOOL)sendControlRequest:(IOUSBDeviceRequest)request
+                      data:(nullable NSMutableData*)data
+          bytesTransferred:(nullable NSUInteger*)bytesTransferred
+                     error:(NSError* _Nullable*)error NS_SWIFT_UNAVAILABLE("Please use the refined for Swift API");
+
+/*!
+ * @brief       Send a request on a control endpoint
+ * @discussion  This method will send a synchronous request on a control endpoint, and will not
+ *              return until the request is complete.
+ * @param       request IOUSBDeviceRequest structure.
+ * @return      YES on success, an IOReturn error code will be reported on failure
+ */
+- (BOOL)sendControlRequest:(IOUSBDeviceRequest)request
+                     error:(NSError* _Nullable*)error NS_SWIFT_UNAVAILABLE("Please use the refined for Swift API");
+
+/*!
+ * @brief       Enqueue a request on a control endpoint
+ * @discussion  This method will enqueue an asynchronous request on a control endpoint.
+ *              If successful, the provided completion routine will be called to report the status
+ *              of the completed IO. Completions will be serviced in the
+ *              IOUSBHostCompletionHandler on the IOUSBHostInterface's dispatch queue.
+ * @param       request Reference IOUSBDeviceRequest structure.
+ * @param       data An NSMutableData* defining the memory to use for the request's data phase.
+ * @param       completionTimeout Timeout of the request.  If 0, the request will
+ *              never timeout. The default value is IOUSBHostDefaultControlCompletionTimeout.
+ * @param       completionHandler an IOUSBHostCompletionHandler
+ * @return      YES on success, an IOReturn error code will be reported on failure
+ */
+- (BOOL)enqueueControlRequest:(IOUSBDeviceRequest)request
+                         data:(nullable NSMutableData*)data
+            completionTimeout:(NSTimeInterval)completionTimeout
+                        error:(NSError* _Nullable*)error
+            completionHandler:(nullable IOUSBHostCompletionHandler)completionHandler NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @brief       Enqueue a request on a control endpoint
+ * @discussion  This method will enqueue an asynchronous request on a control endpoint.
+ *              If successful, the provided completion routine will be called to report the status
+ *              of the completed IO. Completions will be serviced in the
+ *              IOUSBHostCompletionHandler on the IOUSBHostInterface's dispatch queue.
+ * @param       request Reference IOUSBDeviceRequest structure.
+ * @param       data An NSMutableData* defining the memory to use for the request's data phase.
+ * @param       completionHandler an IOUSBHostCompletionHandler
+ * @return      YES on success, an IOReturn error code will be reported on failure
+ */
+- (BOOL)enqueueControlRequest:(IOUSBDeviceRequest)request
+                         data:(nullable NSMutableData*)data
+                        error:(NSError* _Nullable*)error
+            completionHandler:(nullable IOUSBHostCompletionHandler)completionHandler NS_SWIFT_UNAVAILABLE("Please use the refined for Swift API");
+
+/*!
+ * @brief       Enqueue a request on a control endpoint
+ * @discussion  This method will enqueue an asynchronous request on a control endpoint.
+ *              If successful, the provided completion routine will be called to report the status
+ *              of the completed IO. Completions will be serviced in the
+ *              IOUSBHostCompletionHandler on the IOUSBHostInterface's dispatch queue.
+ * @param       request Reference IOUSBDeviceRequest structure.
+ * @param       completionHandler an IOUSBHostCompletionHandler
+ * @return      YES on success, an IOReturn error code will be reported on failure
+ */
+- (BOOL)enqueueControlRequest:(IOUSBDeviceRequest)request
+                        error:(NSError* _Nullable*)error
+            completionHandler:(nullable IOUSBHostCompletionHandler)completionHandler NS_SWIFT_UNAVAILABLE("Please use the refined for Swift API");
+
+#pragma mark IO
+/*!
+ * @brief       Abort pending I/O requests.
+ * @discussion  This method will abort all pending I/O requests.  If <code>option</code> includes
+ *              <code>IOUSBHostAbortOptionSynchronous</code>, this method will block any new IO
+ *              requests unless they are submitted from an aborted IO's completion routine.
+ * @param       option IOUSBHostAbortOption by default IOUSBHostAbortOptionSynchronous is used
+ * @return      YES on success, an IOReturn error code will be reported on failure
+ */
+-(BOOL)abortWithOption:(IOUSBHostAbortOption)option
+                 error:(NSError* _Nullable*)error NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @brief       Abort pending I/O requests.
+ * @discussion  This method will abort all pending I/O requests.  If <code>option</code> includes
+ *              <code>IOUSBHostAbortOptionSynchronous</code>, this method will block any new IO
+ *              requests unless they are submitted from an aborted IO's completion routine.
+ * @return      YES on success, an IOReturn error code will be reported on failure
+ */
+-(BOOL)abortWithError:(NSError* _Nullable*)error NS_SWIFT_UNAVAILABLE("Please use the refined for Swift API");
+
+/*!
+ * @brief       Send an IO request on the source
+ * @discussion  This method will send a synchronous request on the IO source, and will not return
+ *              until the request is complete.
+ * @param       data An NSMutableData* containing the buffer to use for the transfer. nil will send a zero length packet.
+ * @param       bytesTransferred NSUInteger pointer which will be updated with the bytes transferred
+ *              during the request
+ * @param       completionTimeout Timeout of the request.  If 0, the request will never timeout.
+ *              Must be 0 for interrupt pipes and streams.
+ * @return      YES on success, an IOReturn error code will be reported on failure
+ */
+- (BOOL)sendIORequestWithData:(nullable NSMutableData*)data
+             bytesTransferred:(nullable NSUInteger*)bytesTransferred
+            completionTimeout:(NSTimeInterval)completionTimeout
+                        error:(NSError* _Nullable*)error NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @brief       Enqueue an IO request on the source
+ * @discussion  This method is used to issue an asynchronous I/O request on a bulk or interrupt
+ *              pipe.
+ * @param       data An NSMutableData* containing the buffer to use for the transfer. nil will send a zero length packet.
+ * @param       completionTimeout Timeout of the request.  If 0, the request will never timeout.
+ *              Must be 0 for interrupt pipes and streams.
+ * @param       completionHandler an IOUSBHostCompletionHandler
+ * @return      YES on success, an IOReturn error code will be reported on failure
+ */
+- (BOOL)enqueueIORequestWithData:(nullable NSMutableData*)data
+               completionTimeout:(NSTimeInterval)completionTimeout
+                           error:(NSError* _Nullable*)error
+               completionHandler:(nullable IOUSBHostCompletionHandler)completionHandler;
+
+/*!
+ * @brief       Send a request on an isochronous endpoint
+ * @discussion  This method is used to issue isochronous requests.  The caller allocates and
+ *              initializes  an array of IOUSBHostIsochronousFrame structures, which is used to
+ *              describe the frames that will be transferred.  See
+ *              @link IOUSBHostIsochronousFrame @/link for information regarding structure
+ *              initialization requirements and usage.
+ * @param       data An NSMutableData* to be used as the backing store for the I/O. nil will send a zero length packet.
+ * @param       frameList Pointer first element in an IOUSBHostIsochronousFrame array.  The array
+ *              must contain at least frameListCount elements.
+ * @param       frameListCount Number of elements in <code>frameList</code>.
+ * @param       firstFrameNumber Frame number which this request should begin on.  The current frame
+ *              number can be queried via <code>[IOUSBHostObject getFrameNumber]</code>
+ *              If 0, the transfer will start on the next available frame (XHCI only).
+ * @return      YES on success, an IOReturn error code will be reported on failure
+ */
+- (BOOL)sendIORequestWithData:(NSMutableData*)data
+                    frameList:(IOUSBHostIsochronousFrame*)frameList
+               frameListCount:(NSUInteger)frameListCount
+             firstFrameNumber:(uint64_t)firstFrameNumber
+                        error:(NSError* _Nullable*)error;
+
+/*!
+ * @brief       Send a request on an isochronous endpoint
+ * @discussion  This method is used to issue isochronous requests.  The caller allocates and
+ *              initializes an array of IOUSBHostIsochronousFrame structures, which is used to
+ *              describe the frames that will be transferred.  See
+ *              @link IOUSBHostIsochronousFrame @/link for information regarding structure
+ *              initialization requirements and usage.
+ * @param       data An NSMutableData* to be used as the backing store for the I/O. nil will send a zero length packet.
+ * @param       frameList Pointer first element in an IOUSBHostIsochronousFrame array.  The array
+ *              must contain at least frameListCount elements.
+ * @param       frameListCount Number of elements in <code>frameList</code>.
+ * @param       firstFrameNumber Frame number which this request should begin on.  The current frame
+ *              number can be queried via <code>[IOUSBHostObject frameNumberWithTime]</code>
+ *              If 0, the transfer will start on the next available frame (XHCI only).
+ * @param       completionHandler an IOUSBHostIsochronousCompletionHandler
+ * @return      YES on success, an IOReturn error code will be reported on failure
+ */
+- (BOOL)enqueueIORequestWithData:(NSMutableData*)data
+                       frameList:(IOUSBHostIsochronousFrame*)frameList
+                  frameListCount:(NSUInteger)frameListCount
+                firstFrameNumber:(uint64_t)firstFrameNumber
+                           error:(NSError* _Nullable*)error
+               completionHandler:(nullable IOUSBHostIsochronousCompletionHandler)completionHandler;
+
+#pragma mark Streams
+/*!
+ * @brief       Enable streams for the IOUSBHostPipe
+ * @discussion  This method changes the operational mode of the IOUSBHostPipe to allow streaming
+ *              endpoint transfers, and must be called before copyStream will return any
+ *              IOUSBHostStream objects.
+ * @return      YES on success, an An IOReturn error will be returned if the pipe, device, or
+ *              underlying host controller does not support streams.
+ */
+- (BOOL)enableStreamsWithError:(NSError* _Nullable*)error;
+
+/*!
+ * @brief       Disable streams for the IOUSBHostPipe
+ * @discussion  This method changes the operational mode of the IOUSBHostPipe to disable streaming
+ *              endpoint transfers.  Calling this method will synchronously abort any outstanding
+ *              calls on existing IOUSBHostStream objects, and therefore all stream contexts should
+ *              first be set as non-active on the device via an out-of-band (class-defined)
+ *              mechanism (USB 3.1 8.12.1.4).
+ * @return      YES on success,  An IOReturn error will be returned if streams were not enabled for
+ *              this IOUSBHostPipe.
+ */
+- (BOOL)disableStreamsWithError:(NSError* _Nullable*)error;
+
+/*!
+ * @brief       Return the stream associated with <code>streamID</code>
+ * @discussion  This method will return the stream associated with <code>streamID</code>.
+ *              The caller must release the IOUSBHostStream when finished using it.
+ *              <code>[IOUSBHostPipe enableStreams]</code> must be called before this
+ *              method will return a stream object.
+ * @param       streamID Stream ID in the range of 1 to <code>max</code>, where <code>max</code>
+ *              can be retrieved by calling <code>getEndpointMaxStreams</code> with
+ *              the endpoint descriptors.
+ * @return      Pointer to an IOUSBHostStream object or nil. nil may be returned if either the
+ *              device or the underlying host controller do not support that stream ID.
+ */
+- (nullable IOUSBHostStream*)copyStreamWithStreamID:(NSUInteger)streamID
+                                              error:(NSError* _Nullable*)error;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostStream.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostStream.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostStream.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostStream.h	2019-05-24 21:15:01.000000000 -0400
@@ -0,0 +1,78 @@
+//
+//  IOUSBHostStream.h
+//  IOUSBHost
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <IOUSBHost/IOUSBHostIOSource.h>
+
+@class IOUSBHostPipe;
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface IOUSBHostStream : IOUSBHostIOSource
+
+/*!
+ * @brief   Returns the IOUSBHostPipe this stream was created from
+ * @return  IOUSBHostPipe pointer
+ */
+@property(readonly) IOUSBHostPipe* hostPipe;
+
+/*!
+ * @brief   Returns streamID associated with this IOUSBHostStream.
+ * @return  streamID
+ */
+@property(readonly) NSUInteger streamID;
+
+/*!
+ * @brief       Abort pending I/O requests.
+ * @discussion  A stream context must be set as non-active on the device via an out-of-band
+ *              (class-defined) mechanism before this method is called (USB 3.1 8.12.1.4).
+ *              A non-active stream will not be selected by the device to become the current
+ *              stream on the endpoint.
+ * @param       option IOUSBHostAbortOption by default IOUSBHostAbortOptionSynchronous is used
+ * @return      YES on success, an IOReturn error code will be reported on failure
+ */
+-(BOOL)abortWithOption:(IOUSBHostAbortOption)option
+                 error:(NSError* _Nullable*)error;
+
+/*!
+ * @brief       Abort pending I/O requests.
+ * @discussion  A stream context must be set as non-active on the device via an out-of-band
+ *              (class-defined) mechanism before this method is called (USB 3.1 8.12.1.4).
+ *              A non-active stream will not be selected by the device to become the current
+ *              stream on the endpoint.
+ * @return      YES on success, an IOReturn error code will be reported on failure
+ */
+-(BOOL)abortWithError:(NSError* _Nullable*)error;
+
+#pragma mark IO
+
+/*!
+ * @brief       Send an IO request on the source
+ * @discussion  This method will send a synchronous request on the IO source, and will not return
+ *              until the request is complete. CompletionTimeouts are not applicable to streams.
+ * @param       data NSData* pointer containing the buffer to use for the transfer
+ * @param       bytesTransferred NSUInteger reference which will be updated with the bytes
+ *              transferred during the request
+ * @return      YES on success, an IOReturn error code will be reported on failure
+ */
+- (BOOL)sendIORequestWithData:(nullable NSMutableData*)data
+             bytesTransferred:(nullable NSUInteger*)bytesTransferred
+                        error:(NSError* _Nullable*)error NS_REFINED_FOR_SWIFT;
+
+/*!
+ * @brief       Enqueue an IO request on the source
+ * @discussion  This method is used to issue an asynchronous I/O request on the IO source.
+ *              CompletionTimeouts are not applicable to streams.
+ * @param       data pointer containing the buffer to use for the transfer
+ * @return      YES on success, an IOReturn error code will be reported on failure
+ */
+- (BOOL)enqueueIORequestWithData:(nullable NSMutableData*)data
+                           error:(NSError* _Nullable*)error
+               completionHandler:(nullable IOUSBHostCompletionHandler)completionHandler;
+
+@end
+
+NS_ASSUME_NONNULL_END

```