#NetworkingDriverKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.h	2019-05-24 21:04:24.000000000 -0400
@@ -0,0 +1,366 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOUserNetworkEthernet.iig */
+
+/* IOUserNetworkEthernet.iig:1-24 */
+#ifndef _IOUSERNETWORKETHERNET_IIG
+#define _IOUSERNETWORKETHERNET_IIG
+
+#include <DriverKit/IOService.h>  /* .iig include */ 
+#include <DriverKit/OSAction.h>  /* .iig include */ 
+#include <DriverKit/IODispatchQueue.h>  /* .iig include */ 
+#include <DriverKit/IODataQueueDispatchSource.h>  /* .iig include */ 
+
+#include <NetworkingDriverKit/IOUserNetworkTypes.h>
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue.h>  /* .iig include */ 
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool.h>  /* .iig include */ 
+
+struct _IOUserNetworkEthernetInterfaceDescriptor;
+
+/*!
+@iig implementation
+#if KERNEL
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkEthernet_kext.h>
+#endif
+@iig end
+*/
+
+/* class IOUserNetworkEthernet IOUserNetworkEthernet.iig:25-84 */
+
+#define IOUserNetworkEthernet__DataAvailable_ID            0xf1fe93bc0f089f02ULL
+#define IOUserNetworkEthernet__ReportAvailableMediaTypes_ID            0xb48b4ba3f53fbc2aULL
+#define IOUserNetworkEthernet__SetMulticastAddresses_ID            0xfce8a9ef10e7e262ULL
+#define IOUserNetworkEthernet__RegisterEthernetInterface_ID            0xd3a4f5774bc98335ULL
+#define IOUserNetworkEthernet_ReportLinkStatus_ID            0xbfd68fa3f5c86c4dULL
+#define IOUserNetworkEthernet_ReportLinkQuality_ID            0xb0a7fe8ebb582f72ULL
+#define IOUserNetworkEthernet_SetInterfaceEnable_ID            0xf421a9d80f9a1fdaULL
+#define IOUserNetworkEthernet_SetPromiscuousModeEnable_ID            0xe072fcc26cf639acULL
+#define IOUserNetworkEthernet_SetMulticastAddresses_ID            0xa1b551fe3b8a09c1ULL
+#define IOUserNetworkEthernet_SetAllMulticastModeEnable_ID            0xe042a87972611225ULL
+#define IOUserNetworkEthernet_SelectMediaType_ID            0xc3e63ac546ebd1feULL
+#define IOUserNetworkEthernet_SetWakeOnMagicPacketEnable_ID            0xb23ee0228705fb95ULL
+
+#define IOUserNetworkEthernet__DataAvailable_Args \
+        OSAction * action
+
+#define IOUserNetworkEthernet__ReportAvailableMediaTypes_Args \
+        const unsigned int * mediaTypes, \
+        uint32_t mediaTypesCount
+
+#define IOUserNetworkEthernet__SetMulticastAddresses_Args \
+        IOMemoryDescriptor * md
+
+#define IOUserNetworkEthernet__RegisterEthernetInterface_Args \
+        _IOUserNetworkEthernetInterfaceDescriptor descriptor, \
+        IOUserNetworkPacketBufferPool * pool, \
+        IOUserNetworkPacketQueue * queue1, \
+        IOUserNetworkPacketQueue * queue2, \
+        IOUserNetworkPacketQueue * queue3, \
+        IOUserNetworkPacketQueue * queue4
+
+#define IOUserNetworkEthernet_ReportLinkStatus_Args \
+        IOUserNetworkLinkStatus linkStatus, \
+        IOUserNetworkMediaType activeMediaType
+
+#define IOUserNetworkEthernet_ReportLinkQuality_Args \
+        IOUserNetworkLinkQuality linkQuality
+
+#define IOUserNetworkEthernet_SetInterfaceEnable_Args \
+        bool isEnable
+
+#define IOUserNetworkEthernet_SetPromiscuousModeEnable_Args \
+        bool enable
+
+#define IOUserNetworkEthernet_SetMulticastAddresses_Args \
+        const IOUserNetworkMACAddress * addresses, \
+        uint32_t count
+
+#define IOUserNetworkEthernet_SetAllMulticastModeEnable_Args \
+        bool enable
+
+#define IOUserNetworkEthernet_SelectMediaType_Args \
+        IOUserNetworkMediaType mediaType
+
+#define IOUserNetworkEthernet_SetWakeOnMagicPacketEnable_Args \
+        bool enable
+
+#define IOUserNetworkEthernet_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOUserNetworkEthernet * self, const IORPC rpc);\
+\
+    void\
+    _DataAvailable(\
+        OSAction * action,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    _ReportAvailableMediaTypes(\
+        const unsigned int * mediaTypes,\
+        uint32_t mediaTypesCount,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    _SetMulticastAddresses(\
+        IOMemoryDescriptor * md,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    _RegisterEthernetInterface(\
+        _IOUserNetworkEthernetInterfaceDescriptor descriptor,\
+        IOUserNetworkPacketBufferPool * pool,\
+        IOUserNetworkPacketQueue * queue1,\
+        IOUserNetworkPacketQueue * queue2,\
+        IOUserNetworkPacketQueue * queue3,\
+        IOUserNetworkPacketQueue * queue4,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetInterfaceSubFamily(\
+        uint32_t subFamily);\
+\
+    kern_return_t\
+    SetTxPacketHeadroom(\
+        uint16_t numBytes);\
+\
+    kern_return_t\
+    SetTxPacketTailroom(\
+        uint16_t numBytes);\
+\
+    kern_return_t\
+    SetWakeOnMagicPacketSupport(\
+        bool isSupported);\
+\
+    kern_return_t\
+    ReportLinkStatus(\
+        IOUserNetworkLinkStatus linkStatus,\
+        IOUserNetworkMediaType activeMediaType,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    ReportLinkQuality(\
+        IOUserNetworkLinkQuality linkQuality,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetInterfaceEnable(\
+        bool isEnable,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetPromiscuousModeEnable(\
+        bool enable,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetMulticastAddresses(\
+        const IOUserNetworkMACAddress * addresses,\
+        uint32_t count,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetAllMulticastModeEnable(\
+        bool enable,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SelectMediaType(\
+        IOUserNetworkMediaType mediaType,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetWakeOnMagicPacketEnable(\
+        bool enable,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    _SetMulticastAddresses_Impl(IOUserNetworkEthernet__SetMulticastAddresses_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    _DataAvailable_Invoke(const IORPC rpc,\
+        void (IOUserNetworkEthernet::*func)(IOUserNetworkEthernet__DataAvailable_Args));\
+\
+    kern_return_t\
+    _ReportAvailableMediaTypes_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserNetworkEthernet::*func)(IOUserNetworkEthernet__ReportAvailableMediaTypes_Args));\
+\
+    kern_return_t\
+    _SetMulticastAddresses_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserNetworkEthernet::*func)(IOUserNetworkEthernet__SetMulticastAddresses_Args));\
+\
+    kern_return_t\
+    _RegisterEthernetInterface_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserNetworkEthernet::*func)(IOUserNetworkEthernet__RegisterEthernetInterface_Args));\
+\
+    kern_return_t\
+    ReportLinkStatus_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserNetworkEthernet::*func)(IOUserNetworkEthernet_ReportLinkStatus_Args));\
+\
+    kern_return_t\
+    ReportLinkQuality_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserNetworkEthernet::*func)(IOUserNetworkEthernet_ReportLinkQuality_Args));\
+\
+    kern_return_t\
+    SetInterfaceEnable_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserNetworkEthernet::*func)(IOUserNetworkEthernet_SetInterfaceEnable_Args));\
+\
+    kern_return_t\
+    SetPromiscuousModeEnable_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserNetworkEthernet::*func)(IOUserNetworkEthernet_SetPromiscuousModeEnable_Args));\
+\
+    kern_return_t\
+    SetMulticastAddresses_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserNetworkEthernet::*func)(IOUserNetworkEthernet_SetMulticastAddresses_Args));\
+\
+    kern_return_t\
+    SetAllMulticastModeEnable_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserNetworkEthernet::*func)(IOUserNetworkEthernet_SetAllMulticastModeEnable_Args));\
+\
+    kern_return_t\
+    SelectMediaType_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserNetworkEthernet::*func)(IOUserNetworkEthernet_SelectMediaType_Args));\
+\
+    kern_return_t\
+    SetWakeOnMagicPacketEnable_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserNetworkEthernet::*func)(IOUserNetworkEthernet_SetWakeOnMagicPacketEnable_Args));\
+\
+
+
+#define IOUserNetworkEthernet_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    void\
+    _DataAvailable_Impl(IOUserNetworkEthernet__DataAvailable_Args);\
+\
+    kern_return_t\
+    _ReportAvailableMediaTypes_Impl(IOUserNetworkEthernet__ReportAvailableMediaTypes_Args);\
+\
+    kern_return_t\
+    _RegisterEthernetInterface_Impl(IOUserNetworkEthernet__RegisterEthernetInterface_Args);\
+\
+    kern_return_t\
+    ReportLinkStatus_Impl(IOUserNetworkEthernet_ReportLinkStatus_Args);\
+\
+    kern_return_t\
+    ReportLinkQuality_Impl(IOUserNetworkEthernet_ReportLinkQuality_Args);\
+\
+
+
+#define IOUserNetworkEthernet_VirtualMethods \
+\
+public:\
+\
+    virtual bool\
+    init(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    free(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    RegisterEthernetInterface(\
+        IOUserNetworkMACAddress macAddress,\
+        IOUserNetworkPacketBufferPool * pool,\
+        IOUserNetworkPacketQueue ** queues,\
+        uint32_t queueCount) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    ReportAvailableMediaTypes(\
+        const IOUserNetworkMediaType * mediaTypes,\
+        uint32_t count) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOUserNetworkEthernetMetaClass;
+extern OSClassLoadInformation IOUserNetworkEthernet_Class;
+
+class IOUserNetworkEthernetMetaClass : public OSMetaClass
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
+class IOUserNetworkEthernetInterface : public OSInterface
+{
+public:
+    virtual kern_return_t
+    RegisterEthernetInterface(IOUserNetworkMACAddress macAddress,
+        IOUserNetworkPacketBufferPool * pool,
+        IOUserNetworkPacketQueue ** queues,
+        uint32_t queueCount) = 0;
+
+    virtual kern_return_t
+    ReportAvailableMediaTypes(const IOUserNetworkMediaType * mediaTypes,
+        uint32_t count) = 0;
+
+};
+
+struct IOUserNetworkEthernet_IVars;
+struct IOUserNetworkEthernet_LocalIVars;
+
+class IOUserNetworkEthernet : public IOService, public IOUserNetworkEthernetInterface
+{
+#if !KERNEL
+    friend class IOUserNetworkEthernetMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOUserNetworkEthernet_IVars * ivars;
+        IOUserNetworkEthernet_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = IOService;
+
+#if !KERNEL
+    IOUserNetworkEthernet_Methods
+    IOUserNetworkEthernet_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+
+/* IOUserNetworkEthernet.iig:109- */
+enum {
+    kIOUserNetworkFeatureFlagWOMP = 0x01
+};
+
+struct _IOUserNetworkEthernetInterfaceDescriptor {
+    IOUserNetworkMACAddress     macAddress;
+    uint8_t                 featureFlags;
+    uint8_t                 _reserved;
+    uint32_t                interfaceSubFamily;
+    uint16_t                txPacketHeadroomBytes;
+    uint16_t                txPacketTailroomBytes;
+} __attribute__((packed));
+
+#endif /* ! _IOUSERNETWORKETHERNET_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.iig	2019-05-24 21:03:37.000000000 -0400
@@ -0,0 +1,123 @@
+#ifndef _IOUSERNETWORKETHERNET_IIG
+#define _IOUSERNETWORKETHERNET_IIG
+
+#include <DriverKit/IOService.iig>
+#include <DriverKit/OSAction.iig>
+#include <DriverKit/IODispatchQueue.iig>
+#include <DriverKit/IODataQueueDispatchSource.iig>
+
+#include <NetworkingDriverKit/IOUserNetworkTypes.h>
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue.iig>
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool.iig>
+
+struct _IOUserNetworkEthernetInterfaceDescriptor;
+
+/*!
+@iig implementation
+#if KERNEL
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkEthernet_kext.h>
+#endif
+@iig end
+*/
+
+class KERNEL IOUserNetworkEthernet : public IOService
+{
+public:
+    virtual bool
+    init() override;
+
+    virtual void
+    free() override;
+
+    kern_return_t
+    SetInterfaceSubFamily(uint32_t subFamily) LOCALONLY;
+
+    kern_return_t
+    SetTxPacketHeadroom(uint16_t numBytes) LOCALONLY;
+
+    kern_return_t
+    SetTxPacketTailroom(uint16_t numBytes) LOCALONLY;
+
+    kern_return_t
+    SetWakeOnMagicPacketSupport(bool isSupported) LOCALONLY;
+
+    virtual kern_return_t
+    RegisterEthernetInterface(
+        IOUserNetworkMACAddress macAddress,
+        IOUserNetworkPacketBufferPool * pool,
+        IOUserNetworkPacketQueue ** queues,
+        uint32_t queueCount) LOCALONLY;
+
+    virtual kern_return_t
+    ReportLinkStatus(
+        IOUserNetworkLinkStatus linkStatus,
+        IOUserNetworkMediaType  activeMediaType);
+
+    virtual kern_return_t
+    ReportLinkQuality(IOUserNetworkLinkQuality linkQuality);
+
+    virtual kern_return_t
+    SetInterfaceEnable(bool isEnable) = 0;
+
+    virtual kern_return_t
+    SetPromiscuousModeEnable(bool enable) = 0;
+
+    virtual kern_return_t
+    SetMulticastAddresses(
+        const IOUserNetworkMACAddress * addresses,
+        uint32_t count) = 0;
+
+    virtual kern_return_t
+    SetAllMulticastModeEnable(bool enable) = 0;
+
+    virtual kern_return_t
+    ReportAvailableMediaTypes(
+        const IOUserNetworkMediaType * mediaTypes,
+        uint32_t count) LOCALONLY;
+
+    virtual kern_return_t
+    SelectMediaType(IOUserNetworkMediaType mediaType) = 0;
+
+    virtual kern_return_t
+    SetWakeOnMagicPacketEnable(bool enable) = 0;
+};
+
+class EXTENDS (IOUserNetworkEthernet) IOUserNetworkEthernetPrivate
+{
+    virtual kern_return_t
+    _RegisterEthernetInterface(
+        _IOUserNetworkEthernetInterfaceDescriptor descriptor,
+        IOUserNetworkPacketBufferPool * pool,
+        IOUserNetworkPacketQueue * queue1,
+        IOUserNetworkPacketQueue * queue2,
+        IOUserNetworkPacketQueue * queue3,
+        IOUserNetworkPacketQueue * queue4);
+
+    virtual kern_return_t
+    _SetMulticastAddresses(IOMemoryDescriptor * md) LOCAL;
+
+    virtual kern_return_t
+    _ReportAvailableMediaTypes(
+        const uint32_t mediaTypes[256], uint32_t mediaTypesCount);
+
+    virtual void
+    _DataAvailable(
+        OSAction * action) TYPE(IODataQueueDispatchSource::DataAvailable);
+};
+
+enum {
+    kIOUserNetworkFeatureFlagWOMP = 0x01
+};
+
+struct _IOUserNetworkEthernetInterfaceDescriptor {
+    IOUserNetworkMACAddress     macAddress;
+    uint8_t                 featureFlags;
+    uint8_t                 _reserved;
+    uint32_t                interfaceSubFamily;
+    uint16_t                txPacketHeadroomBytes;
+    uint16_t                txPacketTailroomBytes;
+} __attribute__((packed));
+
+#endif /* ! _IOUSERNETWORKETHERNET_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.h	2019-05-24 21:04:24.000000000 -0400
@@ -0,0 +1,256 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOUserNetworkPacket.iig */
+
+/* IOUserNetworkPacket.iig:1-35 */
+#ifndef _IOUSERNETWORKPACKET_IIG
+#define _IOUSERNETWORKPACKET_IIG
+
+#include <DriverKit/OSObject.h>  /* .iig include */ 
+
+class IOUserNetworkPacketQueue;
+class IOUserNetworkPacketBufferPool;
+
+typedef uint32_t IOUserNetworkPacketDirection;
+enum {
+    kIOUserNetworkPacketDirectionNone = 0x00000000,
+    kIOUserNetworkPacketDirectionTx   = 0x00000001,
+    kIOUserNetworkPacketDirectionRx   = 0x00000002
+};
+
+struct IOUserNetworkPacketState {
+    uint32_t packetIndex;
+    uint8_t  direction;
+    uint8_t  __reserved[3];
+    uint64_t memoryOffset;
+    uint32_t dataLength;
+    uint16_t dataOffset;
+    uint8_t  headroom;
+    uint8_t  linkHeaderLength;
+} __attribute__((packed));
+
+/*!
+@iig implementation
+#if KERNEL
+#include <IOSkywalkFamily/IOSkywalkNetworkPacket.h>
+#include <NetworkingDriverKit/IOUserNetworkPacket_kext.h>
+#endif
+@iig end
+*/
+
+/* class IOUserNetworkPacket IOUserNetworkPacket.iig:36-86 */
+
+
+#define IOUserNetworkPacket_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOUserNetworkPacket * self, const IORPC rpc);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+
+
+#define IOUserNetworkPacket_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define IOUserNetworkPacket_VirtualMethods \
+\
+public:\
+\
+    virtual kern_return_t\
+    _Print(\
+        uint64_t mappedPoolAddress) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    _GetPacketIndex(\
+        uint32_t * index) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    _SetPacketIndex(\
+        uint32_t index) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    _SetPacketBufferPool(\
+        IOUserNetworkPacketBufferPool * pool) APPLE_KEXT_OVERRIDE;\
+\
+    virtual bool\
+    init(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    free(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    SetDataLength(\
+        uint32_t length) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    GetDataLength(\
+        uint32_t * length) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    SetDataOffset(\
+        uint16_t offset) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    GetDataOffset(\
+        uint16_t * offset) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    SetHeadroom(\
+        uint8_t headroom) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    GetHeadroom(\
+        uint8_t * headroom) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    SetLinkHeaderLength(\
+        uint8_t length) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    GetLinkHeaderLength(\
+        uint8_t * length) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    GetMemorySegmentOffset(\
+        uint64_t * offset) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    GetPacketBufferPool(\
+        IOUserNetworkPacketBufferPool ** pool) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    PrepareWithQueue(\
+        IOUserNetworkPacketQueue * queue,\
+        IOUserNetworkPacketDirection direction,\
+        const IOUserNetworkPacketState * state) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    CompleteWithQueue(\
+        IOUserNetworkPacketQueue * queue,\
+        IOUserNetworkPacketDirection direction,\
+        IOUserNetworkPacketState * state) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOUserNetworkPacketMetaClass;
+extern OSClassLoadInformation IOUserNetworkPacket_Class;
+
+class IOUserNetworkPacketMetaClass : public OSMetaClass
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
+class IOUserNetworkPacketInterface : public OSInterface
+{
+public:
+    virtual kern_return_t
+    _Print(uint64_t mappedPoolAddress) const = 0;
+
+    virtual kern_return_t
+    _GetPacketIndex(uint32_t * index) const = 0;
+
+    virtual kern_return_t
+    _SetPacketIndex(uint32_t index) = 0;
+
+    virtual kern_return_t
+    _SetPacketBufferPool(IOUserNetworkPacketBufferPool * pool) = 0;
+
+    virtual kern_return_t
+    SetDataLength(uint32_t length) = 0;
+
+    virtual kern_return_t
+    GetDataLength(uint32_t * length) const = 0;
+
+    virtual kern_return_t
+    SetDataOffset(uint16_t offset) = 0;
+
+    virtual kern_return_t
+    GetDataOffset(uint16_t * offset) const = 0;
+
+    virtual kern_return_t
+    SetHeadroom(uint8_t headroom) = 0;
+
+    virtual kern_return_t
+    GetHeadroom(uint8_t * headroom) const = 0;
+
+    virtual kern_return_t
+    SetLinkHeaderLength(uint8_t length) = 0;
+
+    virtual kern_return_t
+    GetLinkHeaderLength(uint8_t * length) const = 0;
+
+    virtual kern_return_t
+    GetMemorySegmentOffset(uint64_t * offset) const = 0;
+
+    virtual kern_return_t
+    GetPacketBufferPool(IOUserNetworkPacketBufferPool ** pool) const = 0;
+
+    virtual kern_return_t
+    PrepareWithQueue(IOUserNetworkPacketQueue * queue,
+        IOUserNetworkPacketDirection direction,
+        const IOUserNetworkPacketState * state) = 0;
+
+    virtual kern_return_t
+    CompleteWithQueue(IOUserNetworkPacketQueue * queue,
+        IOUserNetworkPacketDirection direction,
+        IOUserNetworkPacketState * state) = 0;
+
+};
+
+struct IOUserNetworkPacket_IVars;
+struct IOUserNetworkPacket_LocalIVars;
+
+class IOUserNetworkPacket : public OSObject, public IOUserNetworkPacketInterface
+{
+#if !KERNEL
+    friend class IOUserNetworkPacketMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOUserNetworkPacket_IVars * ivars;
+        IOUserNetworkPacket_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = OSObject;
+
+#if !KERNEL
+    IOUserNetworkPacket_Methods
+    IOUserNetworkPacket_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+
+/* IOUserNetworkPacket.iig:104- */
+#endif /* ! _IOUSERNETWORKPACKET_IIG */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.iig	2019-05-24 21:03:37.000000000 -0400
@@ -0,0 +1,105 @@
+#ifndef _IOUSERNETWORKPACKET_IIG
+#define _IOUSERNETWORKPACKET_IIG
+
+#include <DriverKit/OSObject.iig>
+
+class IOUserNetworkPacketQueue;
+class IOUserNetworkPacketBufferPool;
+
+typedef uint32_t IOUserNetworkPacketDirection;
+enum {
+    kIOUserNetworkPacketDirectionNone = 0x00000000,
+    kIOUserNetworkPacketDirectionTx   = 0x00000001,
+    kIOUserNetworkPacketDirectionRx   = 0x00000002
+};
+
+struct IOUserNetworkPacketState {
+    uint32_t packetIndex;
+    uint8_t  direction;
+    uint8_t  __reserved[3];
+    uint64_t memoryOffset;
+    uint32_t dataLength;
+    uint16_t dataOffset;
+    uint8_t  headroom;
+    uint8_t  linkHeaderLength;
+} __attribute__((packed));
+
+/*!
+@iig implementation
+#if KERNEL
+#include <IOSkywalkFamily/IOSkywalkNetworkPacket.h>
+#include <NetworkingDriverKit/IOUserNetworkPacket_kext.h>
+#endif
+@iig end
+*/
+
+class KERNEL IOUserNetworkPacket : public OSObject
+{
+public:
+    virtual bool
+    init() override;
+
+    virtual void
+    free() override;
+
+    virtual kern_return_t
+    SetDataLength(uint32_t length) LOCALONLY;
+
+    virtual kern_return_t
+    GetDataLength(uint32_t * length) const LOCALONLY;
+
+    virtual kern_return_t
+    SetDataOffset(uint16_t offset) LOCALONLY;
+
+    virtual kern_return_t
+    GetDataOffset(uint16_t * offset) const LOCALONLY;
+
+    virtual kern_return_t
+    SetHeadroom(uint8_t headroom) LOCALONLY;
+
+    virtual kern_return_t
+    GetHeadroom(uint8_t * headroom) const LOCALONLY;
+
+    virtual kern_return_t
+    SetLinkHeaderLength(uint8_t length) LOCALONLY;
+
+    virtual kern_return_t
+    GetLinkHeaderLength(uint8_t * length) const LOCALONLY;
+
+    virtual kern_return_t
+    GetMemorySegmentOffset(uint64_t * offset) const LOCALONLY;
+
+    virtual kern_return_t
+    GetPacketBufferPool(
+        IOUserNetworkPacketBufferPool ** pool) const LOCALONLY;
+
+    virtual kern_return_t
+    PrepareWithQueue(
+        IOUserNetworkPacketQueue * queue,
+        IOUserNetworkPacketDirection direction,
+        const IOUserNetworkPacketState * state) LOCALONLY;
+
+    virtual kern_return_t
+    CompleteWithQueue(
+        IOUserNetworkPacketQueue * queue,
+        IOUserNetworkPacketDirection direction,
+        IOUserNetworkPacketState * state) LOCALONLY;
+};
+
+class EXTENDS (IOUserNetworkPacket) IOUserNetworkPacketPrivate
+{
+    virtual kern_return_t
+    _SetPacketBufferPool(
+        IOUserNetworkPacketBufferPool * pool) LOCALONLY;
+
+    virtual kern_return_t
+    _SetPacketIndex(uint32_t index) LOCALONLY;
+
+    virtual kern_return_t
+    _GetPacketIndex(uint32_t * index) const LOCALONLY;
+
+    virtual kern_return_t
+    _Print(uint64_t mappedPoolAddress) const LOCALONLY;
+};
+
+#endif /* ! _IOUSERNETWORKPACKET_IIG */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.h	2019-05-24 21:04:24.000000000 -0400
@@ -0,0 +1,252 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOUserNetworkPacketBufferPool.iig */
+
+/* IOUserNetworkPacketBufferPool.iig:1-16 */
+#ifndef _IOUSERNETWORKPACKETBUFFERPOOL_IIG
+#define _IOUSERNETWORKPACKETBUFFERPOOL_IIG
+
+#include <DriverKit/IOMemoryDescriptor.h>  /* .iig include */ 
+#include <NetworkingDriverKit/IOUserNetworkPacket.h>  /* .iig include */ 
+
+/*!
+@iig implementation
+#if KERNEL
+#include <IOSkywalkFamily/IOSkywalkPacketBufferPool.h>
+#include <NetworkingDriverKit/IOUserNetworkPacket_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool_kext.h>
+#endif
+@iig end
+*/
+
+/* class IOUserNetworkPacketBufferPool IOUserNetworkPacketBufferPool.iig:17-52 */
+
+#define IOUserNetworkPacketBufferPool__DeallocatePacket_ID            0x96e008792b9286b5ULL
+#define IOUserNetworkPacketBufferPool__CopyPacketWithIndex_ID            0xf0165b114d39c9f8ULL
+#define IOUserNetworkPacketBufferPool_Create_ID            0xc44414cb258d0a15ULL
+#define IOUserNetworkPacketBufferPool_CopyMemoryDescriptor_ID            0xc9a7388ad62f5737ULL
+#define IOUserNetworkPacketBufferPool_GetPacketCount_ID            0xf4aae455ba1082ebULL
+#define IOUserNetworkPacketBufferPool_GetBufferCount_ID            0xe922d59c37bf3bbeULL
+
+#define IOUserNetworkPacketBufferPool__DeallocatePacket_Args \
+        uint32_t packetIndex
+
+#define IOUserNetworkPacketBufferPool__CopyPacketWithIndex_Args \
+        uint32_t index, \
+        IOUserNetworkPacket ** packet
+
+#define IOUserNetworkPacketBufferPool_Create_Args \
+        OSObject * poolOwner, \
+        const char * name, \
+        uint32_t packetCount, \
+        uint32_t bufferCount, \
+        uint32_t bufferSize, \
+        IOUserNetworkPacketBufferPool ** pool
+
+#define IOUserNetworkPacketBufferPool_CopyMemoryDescriptor_Args \
+        IOMemoryDescriptor ** memory
+
+#define IOUserNetworkPacketBufferPool_GetPacketCount_Args \
+        uint32_t * count
+
+#define IOUserNetworkPacketBufferPool_GetBufferCount_Args \
+        uint32_t * count
+
+#define IOUserNetworkPacketBufferPool_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOUserNetworkPacketBufferPool * self, const IORPC rpc);\
+\
+    kern_return_t\
+    _DeallocatePacket(\
+        uint32_t packetIndex,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    _CopyPacketWithIndex(\
+        uint32_t index,\
+        IOUserNetworkPacket ** packet,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    static kern_return_t\
+    Create(\
+        OSObject * poolOwner,\
+        const char * name,\
+        uint32_t packetCount,\
+        uint32_t bufferCount,\
+        uint32_t bufferSize,\
+        IOUserNetworkPacketBufferPool ** pool);\
+\
+    kern_return_t\
+    CopyMemoryDescriptor(\
+        IOMemoryDescriptor ** memory,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    GetPacketCount(\
+        uint32_t * count,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    GetBufferCount(\
+        uint32_t * count,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Call(IOUserNetworkPacketBufferPool_Create_Args);\
+\
+    kern_return_t\
+    GetPacketCount_Impl(IOUserNetworkPacketBufferPool_GetPacketCount_Args);\
+\
+    kern_return_t\
+    GetBufferCount_Impl(IOUserNetworkPacketBufferPool_GetBufferCount_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    _DeallocatePacket_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserNetworkPacketBufferPool::*func)(IOUserNetworkPacketBufferPool__DeallocatePacket_Args));\
+\
+    kern_return_t\
+    _CopyPacketWithIndex_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserNetworkPacketBufferPool::*func)(IOUserNetworkPacketBufferPool__CopyPacketWithIndex_Args));\
+\
+    static kern_return_t\
+    Create_Invoke(const IORPC rpc,\
+        kern_return_t (*func)(IOUserNetworkPacketBufferPool_Create_Args));\
+\
+    kern_return_t\
+    CopyMemoryDescriptor_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserNetworkPacketBufferPool::*func)(IOUserNetworkPacketBufferPool_CopyMemoryDescriptor_Args));\
+\
+    kern_return_t\
+    GetPacketCount_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserNetworkPacketBufferPool::*func)(IOUserNetworkPacketBufferPool_GetPacketCount_Args));\
+\
+    kern_return_t\
+    GetBufferCount_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserNetworkPacketBufferPool::*func)(IOUserNetworkPacketBufferPool_GetBufferCount_Args));\
+\
+
+
+#define IOUserNetworkPacketBufferPool_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    _DeallocatePacket_Impl(IOUserNetworkPacketBufferPool__DeallocatePacket_Args);\
+\
+    kern_return_t\
+    _CopyPacketWithIndex_Impl(IOUserNetworkPacketBufferPool__CopyPacketWithIndex_Args);\
+\
+    static kern_return_t\
+    Create_Impl(IOUserNetworkPacketBufferPool_Create_Args);\
+\
+    kern_return_t\
+    CopyMemoryDescriptor_Impl(IOUserNetworkPacketBufferPool_CopyMemoryDescriptor_Args);\
+\
+
+
+#define IOUserNetworkPacketBufferPool_VirtualMethods \
+\
+public:\
+\
+    virtual kern_return_t\
+    GetPacketWithState(\
+        const IOUserNetworkPacketState * state,\
+        IOUserNetworkPacket ** packet) APPLE_KEXT_OVERRIDE;\
+\
+    virtual bool\
+    init(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    free(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    DeallocatePacket(\
+        IOUserNetworkPacket * packet) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    DeallocatePackets(\
+        IOUserNetworkPacket ** packets,\
+        uint32_t packetsCount) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOUserNetworkPacketBufferPoolMetaClass;
+extern OSClassLoadInformation IOUserNetworkPacketBufferPool_Class;
+
+class IOUserNetworkPacketBufferPoolMetaClass : public OSMetaClass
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
+class IOUserNetworkPacketBufferPoolInterface : public OSInterface
+{
+public:
+    virtual kern_return_t
+    GetPacketWithState(const IOUserNetworkPacketState * state,
+        IOUserNetworkPacket ** packet) = 0;
+
+    virtual kern_return_t
+    DeallocatePacket(IOUserNetworkPacket * packet) = 0;
+
+    virtual kern_return_t
+    DeallocatePackets(IOUserNetworkPacket ** packets,
+        uint32_t packetsCount) = 0;
+
+};
+
+struct IOUserNetworkPacketBufferPool_IVars;
+struct IOUserNetworkPacketBufferPool_LocalIVars;
+
+class IOUserNetworkPacketBufferPool : public OSObject, public IOUserNetworkPacketBufferPoolInterface
+{
+#if !KERNEL
+    friend class IOUserNetworkPacketBufferPoolMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOUserNetworkPacketBufferPool_IVars * ivars;
+        IOUserNetworkPacketBufferPool_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = OSObject;
+
+#if !KERNEL
+    IOUserNetworkPacketBufferPool_Methods
+    IOUserNetworkPacketBufferPool_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+
+/* IOUserNetworkPacketBufferPool.iig:71- */
+#endif /* ! _IOUSERNETWORKPACKETBUFFERPOOL_IIG */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.iig	2019-05-24 21:03:37.000000000 -0400
@@ -0,0 +1,72 @@
+#ifndef _IOUSERNETWORKPACKETBUFFERPOOL_IIG
+#define _IOUSERNETWORKPACKETBUFFERPOOL_IIG
+
+#include <DriverKit/IOMemoryDescriptor.iig>
+#include <NetworkingDriverKit/IOUserNetworkPacket.iig>
+
+/*!
+@iig implementation
+#if KERNEL
+#include <IOSkywalkFamily/IOSkywalkPacketBufferPool.h>
+#include <NetworkingDriverKit/IOUserNetworkPacket_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool_kext.h>
+#endif
+@iig end
+*/
+
+class KERNEL IOUserNetworkPacketBufferPool : public OSObject
+{
+public:
+    virtual bool
+    init() override;
+
+    virtual void
+    free() override;
+
+    static kern_return_t
+    Create(
+        OSObject * poolOwner,
+        const char name[1024],
+        uint32_t packetCount,
+        uint32_t bufferCount,
+        uint32_t bufferSize,
+        IOUserNetworkPacketBufferPool ** pool) LOCAL;
+
+    virtual kern_return_t
+    DeallocatePacket(
+        IOUserNetworkPacket * packet) LOCALONLY;
+
+    virtual kern_return_t
+    DeallocatePackets(
+        IOUserNetworkPacket ** packets,
+        uint32_t packetsCount) LOCALONLY;
+
+    virtual kern_return_t
+    CopyMemoryDescriptor(
+        IOMemoryDescriptor ** memory);
+
+    virtual kern_return_t
+    GetPacketCount(uint32_t * count) LOCAL;
+
+    virtual kern_return_t
+    GetBufferCount(uint32_t * count) LOCAL;
+};
+
+class EXTENDS (IOUserNetworkPacketBufferPool) IOUserNetworkPacketBufferPoolPrivate
+{
+    virtual kern_return_t
+    GetPacketWithState(
+        const IOUserNetworkPacketState * state,
+        IOUserNetworkPacket ** packet) LOCALONLY;
+
+    virtual kern_return_t
+    _CopyPacketWithIndex(
+        uint32_t index,
+        IOUserNetworkPacket ** packet);
+
+    virtual kern_return_t
+    _DeallocatePacket(
+        uint32_t packetIndex);
+};
+
+#endif /* ! _IOUSERNETWORKPACKETBUFFERPOOL_IIG */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.h	2019-05-24 21:04:24.000000000 -0400
@@ -0,0 +1,200 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOUserNetworkPacketQueue.iig */
+
+/* IOUserNetworkPacketQueue.iig:1-16 */
+#ifndef _IOUSERNETWORKPACKETQUEUE_IIG
+#define _IOUSERNETWORKPACKETQUEUE_IIG
+
+#include <DriverKit/OSObject.h>  /* .iig include */ 
+#include <NetworkingDriverKit/IOUserNetworkPacket.h>  /* .iig include */ 
+#include <DriverKit/IODataQueueDispatchSource.h>  /* .iig include */ 
+
+/*!
+@iig implementation
+#if KERNEL
+#include <IOSkywalkFamily/IOSkywalkPacketQueue.h>
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue_kext.h>
+#endif
+@iig end
+*/
+
+/* class IOUserNetworkPacketQueue IOUserNetworkPacketQueue.iig:17-62 */
+
+#define IOUserNetworkPacketQueue_SetEnable_ID            0x8c7770e11b5d2d74ULL
+#define IOUserNetworkPacketQueue_SetDataQueue_ID            0xc42e9c678d3ba3ebULL
+
+#define IOUserNetworkPacketQueue_SetEnable_Args \
+        bool isEnable
+
+#define IOUserNetworkPacketQueue_SetDataQueue_Args \
+        IODataQueueDispatchSource * dataQueue
+
+#define IOUserNetworkPacketQueue_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOUserNetworkPacketQueue * self, const IORPC rpc);\
+\
+    kern_return_t\
+    SetEnable(\
+        bool isEnable,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    SetDataQueue(\
+        IODataQueueDispatchSource * dataQueue,\
+        OSDispatchMethod supermethod = NULL);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    kern_return_t\
+    SetDataQueue_Impl(IOUserNetworkPacketQueue_SetDataQueue_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    kern_return_t\
+    SetEnable_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserNetworkPacketQueue::*func)(IOUserNetworkPacketQueue_SetEnable_Args));\
+\
+    kern_return_t\
+    SetDataQueue_Invoke(const IORPC rpc,\
+        kern_return_t (IOUserNetworkPacketQueue::*func)(IOUserNetworkPacketQueue_SetDataQueue_Args));\
+\
+
+
+#define IOUserNetworkPacketQueue_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define IOUserNetworkPacketQueue_VirtualMethods \
+\
+public:\
+\
+    virtual bool\
+    init(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    free(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    SetPacketBufferPool(\
+        IOUserNetworkPacketBufferPool * pool) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    SetPacketDirection(\
+        IOUserNetworkPacketDirection direction) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    CopyDataQueue(\
+        IODataQueueDispatchSource ** dataQueue) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    EnqueuePacket(\
+        IOUserNetworkPacket * packet) APPLE_KEXT_OVERRIDE;\
+\
+    virtual uint32_t\
+    EnqueuePackets(\
+        IOUserNetworkPacket ** packets,\
+        uint32_t packetCount) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    DequeuePacket(\
+        IOUserNetworkPacket ** packet) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    DequeuePackets(\
+        IOUserNetworkPacket ** packets,\
+        uint32_t maxDequeueCount,\
+        uint32_t * dequeuePktCount) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOUserNetworkPacketQueueMetaClass;
+extern OSClassLoadInformation IOUserNetworkPacketQueue_Class;
+
+class IOUserNetworkPacketQueueMetaClass : public OSMetaClass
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
+class IOUserNetworkPacketQueueInterface : public OSInterface
+{
+public:
+    virtual kern_return_t
+    SetPacketBufferPool(IOUserNetworkPacketBufferPool * pool) = 0;
+
+    virtual kern_return_t
+    SetPacketDirection(IOUserNetworkPacketDirection direction) = 0;
+
+    virtual kern_return_t
+    CopyDataQueue(IODataQueueDispatchSource ** dataQueue) = 0;
+
+    virtual kern_return_t
+    EnqueuePacket(IOUserNetworkPacket * packet) = 0;
+
+    virtual uint32_t
+    EnqueuePackets(IOUserNetworkPacket ** packets,
+        uint32_t packetCount) = 0;
+
+    virtual kern_return_t
+    DequeuePacket(IOUserNetworkPacket ** packet) = 0;
+
+    virtual kern_return_t
+    DequeuePackets(IOUserNetworkPacket ** packets,
+        uint32_t maxDequeueCount,
+        uint32_t * dequeuePktCount) = 0;
+
+};
+
+struct IOUserNetworkPacketQueue_IVars;
+struct IOUserNetworkPacketQueue_LocalIVars;
+
+class IOUserNetworkPacketQueue : public OSObject, public IOUserNetworkPacketQueueInterface
+{
+#if !KERNEL
+    friend class IOUserNetworkPacketQueueMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOUserNetworkPacketQueue_IVars * ivars;
+        IOUserNetworkPacketQueue_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = OSObject;
+
+#if !KERNEL
+    IOUserNetworkPacketQueue_Methods
+    IOUserNetworkPacketQueue_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* IOUserNetworkPacketQueue.iig:64- */
+#endif /* ! _IOUSERNETWORKPACKETQUEUE_IIG */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.iig	2019-05-24 21:03:37.000000000 -0400
@@ -0,0 +1,65 @@
+#ifndef _IOUSERNETWORKPACKETQUEUE_IIG
+#define _IOUSERNETWORKPACKETQUEUE_IIG
+
+#include <DriverKit/OSObject.iig>
+#include <NetworkingDriverKit/IOUserNetworkPacket.iig>
+#include <DriverKit/IODataQueueDispatchSource.iig>
+
+/*!
+@iig implementation
+#if KERNEL
+#include <IOSkywalkFamily/IOSkywalkPacketQueue.h>
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue_kext.h>
+#endif
+@iig end
+*/
+
+class KERNEL IOUserNetworkPacketQueue : public OSObject
+{
+public:
+    virtual bool
+    init() override;
+
+    virtual void
+    free() override;
+
+    virtual kern_return_t
+    SetEnable(bool isEnable) = 0;
+
+    virtual kern_return_t
+    SetPacketBufferPool(
+        IOUserNetworkPacketBufferPool * pool) LOCALONLY;
+
+    virtual kern_return_t
+    SetPacketDirection(
+        IOUserNetworkPacketDirection    direction) LOCALONLY;
+
+    virtual kern_return_t
+    CopyDataQueue(
+        IODataQueueDispatchSource ** dataQueue) LOCALONLY;
+
+    virtual kern_return_t
+    SetDataQueue(
+        IODataQueueDispatchSource * dataQueue) LOCAL;
+
+    virtual kern_return_t
+    EnqueuePacket(
+        IOUserNetworkPacket *    packet) LOCALONLY;
+
+    virtual uint32_t
+    EnqueuePackets(
+        IOUserNetworkPacket **   packets,
+        uint32_t                    packetCount) LOCALONLY;
+
+    virtual kern_return_t
+    DequeuePacket(
+        IOUserNetworkPacket **   packet) LOCALONLY;
+
+    virtual kern_return_t
+    DequeuePackets(
+        IOUserNetworkPacket **   packets,
+        uint32_t                    maxDequeueCount,
+        uint32_t *                  dequeuePktCount) LOCALONLY;
+};
+
+#endif /* ! _IOUSERNETWORKPACKETQUEUE_IIG */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.h	2019-05-24 21:04:24.000000000 -0400
@@ -0,0 +1,151 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOUserNetworkRxCompletionQueue.iig */
+
+/* IOUserNetworkRxCompletionQueue.iig:1-17 */
+#ifndef _IOUSERNETWORKRXCOMPLETIONQUEUE_IIG
+#define _IOUSERNETWORKRXCOMPLETIONQUEUE_IIG
+
+#include <DriverKit/IODispatchQueue.h>  /* .iig include */ 
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool.h>  /* .iig include */ 
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue.h>  /* .iig include */ 
+
+/*!
+@iig implementation
+#if KERNEL
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkRxCompletionQueue_kext.h>
+#endif
+@iig end
+*/
+
+/* class IOUserNetworkRxCompletionQueue IOUserNetworkRxCompletionQueue.iig:18-37 */
+
+#define IOUserNetworkRxCompletionQueue_Create_ID            0xf8300e5138b8e424ULL
+
+#define IOUserNetworkRxCompletionQueue_Create_Args \
+        IOUserNetworkPacketBufferPool * pool, \
+        OSObject * owner, \
+        uint32_t capacity, \
+        uint32_t queueId, \
+        IODispatchQueue * dispatchQueue, \
+        IOUserNetworkRxCompletionQueue ** queue
+
+#define IOUserNetworkRxCompletionQueue_SetEnable_Args \
+        bool isEnable
+
+#define IOUserNetworkRxCompletionQueue_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOUserNetworkRxCompletionQueue * self, const IORPC rpc);\
+\
+    static kern_return_t\
+    Create(\
+        IOUserNetworkPacketBufferPool * pool,\
+        OSObject * owner,\
+        uint32_t capacity,\
+        uint32_t queueId,\
+        IODispatchQueue * dispatchQueue,\
+        IOUserNetworkRxCompletionQueue ** queue);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Call(IOUserNetworkRxCompletionQueue_Create_Args);\
+\
+    kern_return_t\
+    SetEnable_Impl(IOUserNetworkPacketQueue_SetEnable_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    static kern_return_t\
+    Create_Invoke(const IORPC rpc,\
+        kern_return_t (*func)(IOUserNetworkRxCompletionQueue_Create_Args));\
+\
+
+
+#define IOUserNetworkRxCompletionQueue_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Impl(IOUserNetworkRxCompletionQueue_Create_Args);\
+\
+
+
+#define IOUserNetworkRxCompletionQueue_VirtualMethods \
+\
+public:\
+\
+    virtual bool\
+    init(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    free(\
+) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOUserNetworkRxCompletionQueueMetaClass;
+extern OSClassLoadInformation IOUserNetworkRxCompletionQueue_Class;
+
+class IOUserNetworkRxCompletionQueueMetaClass : public OSMetaClass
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
+class IOUserNetworkRxCompletionQueueInterface : public OSInterface
+{
+public:
+};
+
+struct IOUserNetworkRxCompletionQueue_IVars;
+struct IOUserNetworkRxCompletionQueue_LocalIVars;
+
+class IOUserNetworkRxCompletionQueue : public IOUserNetworkPacketQueue, public IOUserNetworkRxCompletionQueueInterface
+{
+#if !KERNEL
+    friend class IOUserNetworkRxCompletionQueueMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOUserNetworkRxCompletionQueue_IVars * ivars;
+        IOUserNetworkRxCompletionQueue_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = IOUserNetworkPacketQueue;
+
+#if !KERNEL
+    IOUserNetworkRxCompletionQueue_Methods
+    IOUserNetworkRxCompletionQueue_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* IOUserNetworkRxCompletionQueue.iig:39- */
+#endif /* ! _IOUSERNETWORKRXCOMPLETIONQUEUE_IIG */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.iig	2019-05-24 21:03:37.000000000 -0400
@@ -0,0 +1,40 @@
+#ifndef _IOUSERNETWORKRXCOMPLETIONQUEUE_IIG
+#define _IOUSERNETWORKRXCOMPLETIONQUEUE_IIG
+
+#include <DriverKit/IODispatchQueue.iig>
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool.iig>
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue.iig>
+
+/*!
+@iig implementation
+#if KERNEL
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkRxCompletionQueue_kext.h>
+#endif
+@iig end
+*/
+
+class KERNEL IOUserNetworkRxCompletionQueue : public IOUserNetworkPacketQueue
+{
+public:
+    static kern_return_t
+    Create(
+        IOUserNetworkPacketBufferPool *         pool,
+        OSObject *                          owner,
+        uint32_t                            capacity,
+        uint32_t                            queueId,
+        IODispatchQueue *                   dispatchQueue,
+        IOUserNetworkRxCompletionQueue **   queue) LOCAL;
+
+    virtual bool
+    init() override;
+
+    virtual void
+    free() override;
+
+    virtual kern_return_t
+    SetEnable(bool isEnable) LOCAL;
+};
+
+#endif /* ! _IOUSERNETWORKRXCOMPLETIONQUEUE_IIG */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.h	2019-05-24 21:04:24.000000000 -0400
@@ -0,0 +1,151 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOUserNetworkRxSubmissionQueue.iig */
+
+/* IOUserNetworkRxSubmissionQueue.iig:1-17 */
+#ifndef _IOUSERNETWORKRXSUBMISSIONQUEUE_IIG
+#define _IOUSERNETWORKRXSUBMISSIONQUEUE_IIG
+
+#include <DriverKit/IODispatchQueue.h>  /* .iig include */ 
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool.h>  /* .iig include */ 
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue.h>  /* .iig include */ 
+
+/*!
+@iig implementation
+#if KERNEL
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkRxSubmissionQueue_kext.h>
+#endif
+@iig end
+*/
+
+/* class IOUserNetworkRxSubmissionQueue IOUserNetworkRxSubmissionQueue.iig:18-37 */
+
+#define IOUserNetworkRxSubmissionQueue_Create_ID            0x9267f6a275193b57ULL
+
+#define IOUserNetworkRxSubmissionQueue_Create_Args \
+        IOUserNetworkPacketBufferPool * pool, \
+        OSObject * owner, \
+        uint32_t capacity, \
+        uint32_t queueId, \
+        IODispatchQueue * dispatchQueue, \
+        IOUserNetworkRxSubmissionQueue ** queue
+
+#define IOUserNetworkRxSubmissionQueue_SetEnable_Args \
+        bool isEnable
+
+#define IOUserNetworkRxSubmissionQueue_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOUserNetworkRxSubmissionQueue * self, const IORPC rpc);\
+\
+    static kern_return_t\
+    Create(\
+        IOUserNetworkPacketBufferPool * pool,\
+        OSObject * owner,\
+        uint32_t capacity,\
+        uint32_t queueId,\
+        IODispatchQueue * dispatchQueue,\
+        IOUserNetworkRxSubmissionQueue ** queue);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Call(IOUserNetworkRxSubmissionQueue_Create_Args);\
+\
+    kern_return_t\
+    SetEnable_Impl(IOUserNetworkPacketQueue_SetEnable_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    static kern_return_t\
+    Create_Invoke(const IORPC rpc,\
+        kern_return_t (*func)(IOUserNetworkRxSubmissionQueue_Create_Args));\
+\
+
+
+#define IOUserNetworkRxSubmissionQueue_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Impl(IOUserNetworkRxSubmissionQueue_Create_Args);\
+\
+
+
+#define IOUserNetworkRxSubmissionQueue_VirtualMethods \
+\
+public:\
+\
+    virtual bool\
+    init(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    free(\
+) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOUserNetworkRxSubmissionQueueMetaClass;
+extern OSClassLoadInformation IOUserNetworkRxSubmissionQueue_Class;
+
+class IOUserNetworkRxSubmissionQueueMetaClass : public OSMetaClass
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
+class IOUserNetworkRxSubmissionQueueInterface : public OSInterface
+{
+public:
+};
+
+struct IOUserNetworkRxSubmissionQueue_IVars;
+struct IOUserNetworkRxSubmissionQueue_LocalIVars;
+
+class IOUserNetworkRxSubmissionQueue : public IOUserNetworkPacketQueue, public IOUserNetworkRxSubmissionQueueInterface
+{
+#if !KERNEL
+    friend class IOUserNetworkRxSubmissionQueueMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOUserNetworkRxSubmissionQueue_IVars * ivars;
+        IOUserNetworkRxSubmissionQueue_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = IOUserNetworkPacketQueue;
+
+#if !KERNEL
+    IOUserNetworkRxSubmissionQueue_Methods
+    IOUserNetworkRxSubmissionQueue_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* IOUserNetworkRxSubmissionQueue.iig:39- */
+#endif /* ! _IOUSERNETWORKRXSUBMISSIONQUEUE_IIG */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.iig	2019-05-24 21:03:37.000000000 -0400
@@ -0,0 +1,40 @@
+#ifndef _IOUSERNETWORKRXSUBMISSIONQUEUE_IIG
+#define _IOUSERNETWORKRXSUBMISSIONQUEUE_IIG
+
+#include <DriverKit/IODispatchQueue.iig>
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool.iig>
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue.iig>
+
+/*!
+@iig implementation
+#if KERNEL
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkRxSubmissionQueue_kext.h>
+#endif
+@iig end
+*/
+
+class KERNEL IOUserNetworkRxSubmissionQueue : public IOUserNetworkPacketQueue
+{
+public:
+    static kern_return_t
+    Create(
+        IOUserNetworkPacketBufferPool *     pool,
+        OSObject *                          owner,
+        uint32_t                            capacity,
+        uint32_t                            queueId,
+        IODispatchQueue *                   dispatchQueue,
+        IOUserNetworkRxSubmissionQueue **   queue) LOCAL;
+
+    virtual bool
+    init() override;
+
+    virtual void
+    free() override;
+
+    virtual kern_return_t
+    SetEnable(bool isEnable) LOCAL;
+};
+
+#endif /* ! _IOUSERNETWORKRXSUBMISSIONQUEUE_IIG */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.h	2019-05-24 21:04:24.000000000 -0400
@@ -0,0 +1,151 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOUserNetworkTxCompletionQueue.iig */
+
+/* IOUserNetworkTxCompletionQueue.iig:1-17 */
+#ifndef _IOUSERNETWORKTXCOMPLETIONQUEUE_IIG
+#define _IOUSERNETWORKTXCOMPLETIONQUEUE_IIG
+
+#include <DriverKit/IODispatchQueue.h>  /* .iig include */ 
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool.h>  /* .iig include */ 
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue.h>  /* .iig include */ 
+
+/*!
+@iig implementation
+#if KERNEL
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkTxCompletionQueue_kext.h>
+#endif
+@iig end
+*/
+
+/* class IOUserNetworkTxCompletionQueue IOUserNetworkTxCompletionQueue.iig:18-37 */
+
+#define IOUserNetworkTxCompletionQueue_Create_ID            0xdc494f5b33a98185ULL
+
+#define IOUserNetworkTxCompletionQueue_Create_Args \
+        IOUserNetworkPacketBufferPool * pool, \
+        OSObject * owner, \
+        uint32_t capacity, \
+        uint32_t queueId, \
+        IODispatchQueue * dispatchQueue, \
+        IOUserNetworkTxCompletionQueue ** queue
+
+#define IOUserNetworkTxCompletionQueue_SetEnable_Args \
+        bool isEnable
+
+#define IOUserNetworkTxCompletionQueue_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOUserNetworkTxCompletionQueue * self, const IORPC rpc);\
+\
+    static kern_return_t\
+    Create(\
+        IOUserNetworkPacketBufferPool * pool,\
+        OSObject * owner,\
+        uint32_t capacity,\
+        uint32_t queueId,\
+        IODispatchQueue * dispatchQueue,\
+        IOUserNetworkTxCompletionQueue ** queue);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Call(IOUserNetworkTxCompletionQueue_Create_Args);\
+\
+    kern_return_t\
+    SetEnable_Impl(IOUserNetworkPacketQueue_SetEnable_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    static kern_return_t\
+    Create_Invoke(const IORPC rpc,\
+        kern_return_t (*func)(IOUserNetworkTxCompletionQueue_Create_Args));\
+\
+
+
+#define IOUserNetworkTxCompletionQueue_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Impl(IOUserNetworkTxCompletionQueue_Create_Args);\
+\
+
+
+#define IOUserNetworkTxCompletionQueue_VirtualMethods \
+\
+public:\
+\
+    virtual bool\
+    init(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    free(\
+) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOUserNetworkTxCompletionQueueMetaClass;
+extern OSClassLoadInformation IOUserNetworkTxCompletionQueue_Class;
+
+class IOUserNetworkTxCompletionQueueMetaClass : public OSMetaClass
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
+class IOUserNetworkTxCompletionQueueInterface : public OSInterface
+{
+public:
+};
+
+struct IOUserNetworkTxCompletionQueue_IVars;
+struct IOUserNetworkTxCompletionQueue_LocalIVars;
+
+class IOUserNetworkTxCompletionQueue : public IOUserNetworkPacketQueue, public IOUserNetworkTxCompletionQueueInterface
+{
+#if !KERNEL
+    friend class IOUserNetworkTxCompletionQueueMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOUserNetworkTxCompletionQueue_IVars * ivars;
+        IOUserNetworkTxCompletionQueue_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = IOUserNetworkPacketQueue;
+
+#if !KERNEL
+    IOUserNetworkTxCompletionQueue_Methods
+    IOUserNetworkTxCompletionQueue_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* IOUserNetworkTxCompletionQueue.iig:39- */
+#endif /* ! _IOUSERNETWORKTXCOMPLETIONQUEUE_IIG */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.iig	2019-05-24 21:03:37.000000000 -0400
@@ -0,0 +1,40 @@
+#ifndef _IOUSERNETWORKTXCOMPLETIONQUEUE_IIG
+#define _IOUSERNETWORKTXCOMPLETIONQUEUE_IIG
+
+#include <DriverKit/IODispatchQueue.iig>
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool.iig>
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue.iig>
+
+/*!
+@iig implementation
+#if KERNEL
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkTxCompletionQueue_kext.h>
+#endif
+@iig end
+*/
+
+class KERNEL IOUserNetworkTxCompletionQueue : public IOUserNetworkPacketQueue
+{
+public:
+    static kern_return_t
+    Create(
+        IOUserNetworkPacketBufferPool *         pool,
+        OSObject *                          owner,
+        uint32_t                            capacity,
+        uint32_t                            queueId,
+        IODispatchQueue *                   dispatchQueue,
+        IOUserNetworkTxCompletionQueue **   queue) LOCAL;
+
+    virtual bool
+    init() override;
+
+    virtual void
+    free() override;
+
+    virtual kern_return_t
+    SetEnable(bool isEnable) LOCAL;
+};
+
+#endif /* ! _IOUSERNETWORKTXCOMPLETIONQUEUE_IIG */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.h	2019-05-24 21:04:25.000000000 -0400
@@ -0,0 +1,151 @@
+/* iig(DriverKit-54.0.0.111.1) generated from IOUserNetworkTxSubmissionQueue.iig */
+
+/* IOUserNetworkTxSubmissionQueue.iig:1-17 */
+#ifndef _IOUSERNETWORKTXSUBMISSIONQUEUE_IIG
+#define _IOUSERNETWORKTXSUBMISSIONQUEUE_IIG
+
+#include <DriverKit/IODispatchQueue.h>  /* .iig include */ 
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool.h>  /* .iig include */ 
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue.h>  /* .iig include */ 
+
+/*!
+@iig implementation
+#if KERNEL
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkTxSubmissionQueue_kext.h>
+#endif
+@iig end
+*/
+
+/* class IOUserNetworkTxSubmissionQueue IOUserNetworkTxSubmissionQueue.iig:18-37 */
+
+#define IOUserNetworkTxSubmissionQueue_Create_ID            0xc2859ee3e17376d3ULL
+
+#define IOUserNetworkTxSubmissionQueue_Create_Args \
+        IOUserNetworkPacketBufferPool * pool, \
+        OSObject * owner, \
+        uint32_t capacity, \
+        uint32_t queueId, \
+        IODispatchQueue * dispatchQueue, \
+        IOUserNetworkTxSubmissionQueue ** queue
+
+#define IOUserNetworkTxSubmissionQueue_SetEnable_Args \
+        bool isEnable
+
+#define IOUserNetworkTxSubmissionQueue_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(IOUserNetworkTxSubmissionQueue * self, const IORPC rpc);\
+\
+    static kern_return_t\
+    Create(\
+        IOUserNetworkPacketBufferPool * pool,\
+        OSObject * owner,\
+        uint32_t capacity,\
+        uint32_t queueId,\
+        IODispatchQueue * dispatchQueue,\
+        IOUserNetworkTxSubmissionQueue ** queue);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Call(IOUserNetworkTxSubmissionQueue_Create_Args);\
+\
+    kern_return_t\
+    SetEnable_Impl(IOUserNetworkPacketQueue_SetEnable_Args);\
+\
+\
+protected:\
+    /* _Invoke methods */\
+\
+    static kern_return_t\
+    Create_Invoke(const IORPC rpc,\
+        kern_return_t (*func)(IOUserNetworkTxSubmissionQueue_Create_Args));\
+\
+
+
+#define IOUserNetworkTxSubmissionQueue_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+    static kern_return_t\
+    Create_Impl(IOUserNetworkTxSubmissionQueue_Create_Args);\
+\
+
+
+#define IOUserNetworkTxSubmissionQueue_VirtualMethods \
+\
+public:\
+\
+    virtual bool\
+    init(\
+) APPLE_KEXT_OVERRIDE;\
+\
+    virtual void\
+    free(\
+) APPLE_KEXT_OVERRIDE;\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gIOUserNetworkTxSubmissionQueueMetaClass;
+extern OSClassLoadInformation IOUserNetworkTxSubmissionQueue_Class;
+
+class IOUserNetworkTxSubmissionQueueMetaClass : public OSMetaClass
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
+class IOUserNetworkTxSubmissionQueueInterface : public OSInterface
+{
+public:
+};
+
+struct IOUserNetworkTxSubmissionQueue_IVars;
+struct IOUserNetworkTxSubmissionQueue_LocalIVars;
+
+class IOUserNetworkTxSubmissionQueue : public IOUserNetworkPacketQueue, public IOUserNetworkTxSubmissionQueueInterface
+{
+#if !KERNEL
+    friend class IOUserNetworkTxSubmissionQueueMetaClass;
+#endif /* !KERNEL */
+
+#if !KERNEL
+public:
+    union
+    {
+        IOUserNetworkTxSubmissionQueue_IVars * ivars;
+        IOUserNetworkTxSubmissionQueue_LocalIVars * lvars;
+    };
+#endif /* !KERNEL */
+
+    using super = IOUserNetworkPacketQueue;
+
+#if !KERNEL
+    IOUserNetworkTxSubmissionQueue_Methods
+    IOUserNetworkTxSubmissionQueue_VirtualMethods
+#endif /* !KERNEL */
+
+};
+#endif /* !KERNEL */
+
+/* IOUserNetworkTxSubmissionQueue.iig:39- */
+#endif /* ! _IOUSERNETWORKTXSUBMISSIONQUEUE_IIG */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.iig /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.iig
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.iig	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.iig	2019-05-24 21:03:37.000000000 -0400
@@ -0,0 +1,40 @@
+#ifndef _IOUSERNETWORKTXSUBMISSIONQUEUE_IIG
+#define _IOUSERNETWORKTXSUBMISSIONQUEUE_IIG
+
+#include <DriverKit/IODispatchQueue.iig>
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool.iig>
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue.iig>
+
+/*!
+@iig implementation
+#if KERNEL
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkTxSubmissionQueue_kext.h>
+#endif
+@iig end
+*/
+
+class KERNEL IOUserNetworkTxSubmissionQueue : public IOUserNetworkPacketQueue
+{
+public:
+    static kern_return_t
+    Create(
+        IOUserNetworkPacketBufferPool *         pool,
+        OSObject *                          owner,
+        uint32_t                            capacity,
+        uint32_t                            queueId,
+        IODispatchQueue *                   dispatchQueue,
+        IOUserNetworkTxSubmissionQueue **   queue) LOCAL;
+
+    virtual bool
+    init() override;
+
+    virtual void
+    free() override;
+
+    virtual kern_return_t
+    SetEnable(bool isEnable) LOCAL;
+};
+
+#endif /* ! _IOUSERNETWORKTXSUBMISSIONQUEUE_IIG */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTypes.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTypes.h	2019-05-22 19:18:17.000000000 -0400
@@ -0,0 +1,120 @@
+/*
+ * Copyright (c) 2019 Apple, Inc. All rights reserved.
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
+#ifndef _IOUSERNETWORKTYPES_H
+#define _IOUSERNETWORKTYPES_H
+
+#include <stdint.h>
+
+struct IOUserNetworkMACAddress {
+    uint8_t octet[6];
+};
+
+typedef uint32_t IOUserNetworkMediaType;
+typedef uint32_t IOUserNetworkLinkStatus;
+typedef uint32_t IOUserNetworkLinkQuality;
+
+enum {
+    kIOUserNetworkSubFamilyAny  = 0,
+    kIOUserNetworkSubFamilyUSB  = 1
+};
+
+enum {
+    kIOUserNetworkLinkStatusInvalid         = 0x00000000,
+    kIOUserNetworkLinkStatusInactive        = 0x00000001,
+    kIOUserNetworkLinkStatusActive          = 0x00000003,
+    kIOUserNetworkLinkStatusWakeSameNet     = 0x00000004
+};
+
+enum {
+    kIOUserNetworkLinkQualityOff            = (-2),
+    kIOUserNetworkLinkQualityUnknown        = (-1),
+    kIOUserNetworkLinkQualityBad            = 10,
+    kIOUserNetworkLinkQualityPoor           = 50,
+    kIOUserNetworkLinkQualityGood           = 100
+};
+
+enum {
+    kIOUserNetworkMediaOptionFullDuplex     = 0x00100000,
+    kIOUserNetworkMediaOptionHalfDuplex     = 0x00200000,
+    kIOUserNetworkMediaOptionFlowControl    = 0x00400000,
+    kIOUserNetworkMediaOptionEEE            = 0x00800000,
+    kIOUserNetworkMediaOptionLoopback       = 0x08000000
+};
+
+enum {
+    kIOUserNetworkMediaEthernetAuto         = 0x00000020,
+    kIOUserNetworkMediaEthernetManual       = 0x00000021,
+    kIOUserNetworkMediaEthernetNone         = 0x00000022,
+    kIOUserNetworkMediaEthernet10BaseT      = 0x00000023,
+    kIOUserNetworkMediaEthernet10Base2      = 0x00000024,
+    kIOSkywalMediakEthernet10Base5      = 0x00000025,
+    kIOUserNetworkMediaEthernet100BaseTX    = 0x00000026,
+    kIOUserNetworkMediaEthernet100BaseFX    = 0x00000027,
+    kIOUserNetworkMediaEthernet100BaseT4    = 0x00000028,
+    kIOUserNetworkMediaEthernet100BaseVG    = 0x00000029,
+    kIOUserNetworkMediaEthernet100BaseT2    = 0x0000002a,
+    kIOUserNetworkMediaEthernet1000BaseSX   = 0x0000002b,
+    kIOUserNetworkMediaEthernet10BaseSTP    = 0x0000002c,
+    kIOUserNetworkMediaEthernet10BaseFL     = 0x0000002d,
+    kIOUserNetworkMediaEthernet1000BaseLX   = 0x0000002e,
+    kIOUserNetworkMediaEthernet1000BaseCX   = 0x0000002f,
+    kIOUserNetworkMediaEthernet1000BaseT    = 0x00000030,
+    kIOUserNetworkMediaEthernetHomePNA1     = 0x00000031,
+    kIOUserNetworkMediaEthernet10GBaseSR    = 0x00000032,
+    kIOUserNetworkMediaEthernet10GBaseLR    = 0x00000033,
+    kIOUserNetworkMediaEthernet10GBaseCX4   = 0x00000034,
+    kIOUserNetworkMediaEthernet10GBaseT     = 0x00000035,
+    kIOUserNetworkMediaEthernet2500BaseT    = 0x00000036,
+    kIOUserNetworkMediaEthernet5000BaseT    = 0x00000037,
+    kIOUserNetworkMediaEthernet1000BaseCX_SGMII = 0x00000038,
+    kIOUserNetworkMediaEthernet1000BaseKX   = 0x00000039,
+    kIOUserNetworkMediaEthernet10GBaseKX4   = 0x0000003a,
+    kIOUserNetworkMediaEthernet10GBaseKR    = 0x0000003b,
+    kIOUserNetworkMediaEthernet10GBaseCR1   = 0x0000003c,
+    kIOUserNetworkMediaEthernet10GBaseER    = 0x0000003d,
+    kIOUserNetworkMediaEthernet20GBaseKR2   = 0x0000003e,
+    kIOUserNetworkMediaEthernet25GBaseCR    = 0x0000003f,
+    kIOUserNetworkMediaEthernet25GBaseKR    = 0x00000820,
+    kIOUserNetworkMediaEthernet25GBaseSR    = 0x00000821,
+    kIOUserNetworkMediaEthernet25GBaseLR    = 0x00000822,
+    kIOUserNetworkMediaEthernet40GBaseCR4   = 0x00000823,
+    kIOUserNetworkMediaEthernet40GBaseSR4   = 0x00000824,
+    kIOUserNetworkMediaEthernet40GBaseLR4   = 0x00000825,
+    kIOUserNetworkMediaEthernet40GBaseKR4   = 0x00000826,
+    kIOUserNetworkMediaEthernet50GBaseCR2   = 0x00000827,
+    kIOUserNetworkMediaEthernet50GBaseKR2   = 0x00000828,
+    kIOUserNetworkMediaEthernet50GBaseSR2   = 0x00000829,
+    kIOUserNetworkMediaEthernet50GBaseLR2   = 0x0000082a,
+    kIOUserNetworkMediaEthernet56GBaseR4    = 0x0000082b,
+    kIOUserNetworkMediaEthernet100GBaseCR4  = 0x0000082c,
+    kIOUserNetworkMediaEthernet100GBaseSR4  = 0x0000082d,
+    kIOUserNetworkMediaEthernet100GBaseKR4  = 0x0000082e,
+    kIOUserNetworkMediaEthernet100GBaseLR4  = 0x0000082f
+};
+
+#endif /* !_IOUSERNETWORKTYPES_H */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/NetworkingDriverKit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/NetworkingDriverKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/NetworkingDriverKit.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/NetworkingDriverKit.h	2019-05-24 21:04:24.000000000 -0400
@@ -0,0 +1,41 @@
+/*
+ * Copyright (c) 2019 Apple, Inc. All rights reserved.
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
+#ifndef _NETWORKINGDRIVERKIT_H
+#define _NETWORKINGDRIVERKIT_H
+
+#include <NetworkingDriverKit/IOUserNetworkTypes.h>
+#include <NetworkingDriverKit/IOUserNetworkPacket.h>
+#include <NetworkingDriverKit/IOUserNetworkPacketBufferPool.h>
+#include <NetworkingDriverKit/IOUserNetworkPacketQueue.h>
+#include <NetworkingDriverKit/IOUserNetworkEthernet.h>
+#include <NetworkingDriverKit/IOUserNetworkRxCompletionQueue.h>
+#include <NetworkingDriverKit/IOUserNetworkRxSubmissionQueue.h>
+#include <NetworkingDriverKit/IOUserNetworkTxCompletionQueue.h>
+#include <NetworkingDriverKit/IOUserNetworkTxSubmissionQueue.h>
+
+#endif /* _NETWORKINGDRIVERKIT_H */

```