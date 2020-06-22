#NetworkingDriverKit.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.h	2020-03-05 01:25:32.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.h	2020-06-06 05:42:51.000000000 -0400
@@ -1,6 +1,6 @@
-/* iig(DriverKit-73.100.4) generated from IOUserNetworkEthernet.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOUserNetworkEthernet.iig */
 
-/* IOUserNetworkEthernet.iig:1-14 */
+/* IOUserNetworkEthernet.iig:1-16 */
 #ifndef _IOUSERNETWORKETHERNET_IIG
 #define _IOUSERNETWORKETHERNET_IIG
 
@@ -14,8 +14,10 @@
 #include <NetworkingDriverKit/IOUserNetworkPacketBufferPool.h>  /* .iig include */
 
 struct _IOUserNetworkEthernetInterfaceDescriptor;
+struct nicproxy_limits_info_s;
+struct offload_info_s;
 
-/* source class IOUserNetworkEthernet IOUserNetworkEthernet.iig:15-103 */
+/* source class IOUserNetworkEthernet IOUserNetworkEthernet.iig:17-112 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -102,13 +104,22 @@
 
     virtual kern_return_t
     GetHardwareAssists( uint32_t *hardwareAssists ) LOCAL = 0;
+
+    virtual kern_return_t
+    ReportNicProxyLimits(nicproxy_limits_info_s nicproxy_limits_info);
+    
+    virtual kern_return_t SetPowerState(uint32_t powerstate) override;
+
+    virtual void hwConfigNicProxyData(offload_info_s *handoff) LOCALONLY;
 };
 
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOUserNetworkEthernet IOUserNetworkEthernet.iig:15-103 */
+/* generated class IOUserNetworkEthernet IOUserNetworkEthernet.iig:17-112 */
 
+#define IOUserNetworkEthernet_ReleaseNicProxyData_ID            0x9f4819c35f444e74ULL
+#define IOUserNetworkEthernet_RetainNicProxyData_ID            0xaa273d9e353db313ULL
 #define IOUserNetworkEthernet__DataAvailable_ID            0xf1fe93bc0f089f02ULL
 #define IOUserNetworkEthernet__ReportAvailableMediaTypes_ID            0xb48b4ba3f53fbc2aULL
 #define IOUserNetworkEthernet__SetMulticastAddresses_ID            0xfce8a9ef10e7e262ULL
@@ -126,6 +137,13 @@
 #define IOUserNetworkEthernet_GetMaxTransferUnit_ID            0xa49568f23ee8efd5ULL
 #define IOUserNetworkEthernet_SetHardwareAssists_ID            0xe397b741b15a61d6ULL
 #define IOUserNetworkEthernet_GetHardwareAssists_ID            0xe77a9aa5db9c706cULL
+#define IOUserNetworkEthernet_ReportNicProxyLimits_ID            0xa4ee315532585173ULL
+
+#define IOUserNetworkEthernet_ReleaseNicProxyData_Args \
+
+
+#define IOUserNetworkEthernet_RetainNicProxyData_Args \
+        uint64_t * handoff
 
 #define IOUserNetworkEthernet__DataAvailable_Args \
         OSAction * action
@@ -189,6 +207,12 @@
 #define IOUserNetworkEthernet_GetHardwareAssists_Args \
         uint32_t * hardwareAssists
 
+#define IOUserNetworkEthernet_ReportNicProxyLimits_Args \
+        nicproxy_limits_info_s nicproxy_limits_info
+
+#define IOUserNetworkEthernet_SetPowerState_Args \
+        uint32_t powerstate
+
 #define IOUserNetworkEthernet_Methods \
 \
 public:\
@@ -200,6 +224,15 @@
     _Dispatch(IOUserNetworkEthernet * self, const IORPC rpc);\
 \
     kern_return_t\
+    ReleaseNicProxyData(\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    RetainNicProxyData(\
+        uint64_t * handoff,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
     CreateAction_DataAvailable(size_t referenceSize, OSAction ** action);\
 \
     kern_return_t\
@@ -309,6 +342,11 @@
         uint32_t * hardwareAssists,\
         OSDispatchMethod supermethod = NULL);\
 \
+    kern_return_t\
+    ReportNicProxyLimits(\
+        nicproxy_limits_info_s nicproxy_limits_info,\
+        OSDispatchMethod supermethod = NULL);\
+\
 \
 protected:\
     /* _Impl methods */\
@@ -316,10 +354,25 @@
     kern_return_t\
     _SetMulticastAddresses_Impl(IOUserNetworkEthernet__SetMulticastAddresses_Args);\
 \
+    kern_return_t\
+    SetPowerState_Impl(IOService_SetPowerState_Args);\
+\
 \
 public:\
     /* _Invoke methods */\
 \
+    typedef kern_return_t (*ReleaseNicProxyData_Handler)(OSMetaClassBase * targetIOUserNetworkEthernet_ReleaseNicProxyData_Args);\
+    static kern_return_t\
+    ReleaseNicProxyData_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        ReleaseNicProxyData_Handler func);\
+\
+    typedef kern_return_t (*RetainNicProxyData_Handler)(OSMetaClassBase * target, IOUserNetworkEthernet_RetainNicProxyData_Args);\
+    static kern_return_t\
+    RetainNicProxyData_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        RetainNicProxyData_Handler func);\
+\
     typedef kern_return_t (*_ReportAvailableMediaTypes_Handler)(OSMetaClassBase * target, IOUserNetworkEthernet__ReportAvailableMediaTypes_Args);\
     static kern_return_t\
     _ReportAvailableMediaTypes_Invoke(const IORPC rpc,\
@@ -416,6 +469,12 @@
         OSMetaClassBase * target,\
         GetHardwareAssists_Handler func);\
 \
+    typedef kern_return_t (*ReportNicProxyLimits_Handler)(OSMetaClassBase * target, IOUserNetworkEthernet_ReportNicProxyLimits_Args);\
+    static kern_return_t\
+    ReportNicProxyLimits_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        ReportNicProxyLimits_Handler func);\
+\
 
 
 #define IOUserNetworkEthernet_KernelMethods \
@@ -423,6 +482,12 @@
 protected:\
     /* _Impl methods */\
 \
+    kern_return_t\
+    ReleaseNicProxyData_Impl(IOUserNetworkEthernet_ReleaseNicProxyData_Args);\
+\
+    kern_return_t\
+    RetainNicProxyData_Impl(IOUserNetworkEthernet_RetainNicProxyData_Args);\
+\
     void\
     _DataAvailable_Impl(IOUserNetworkEthernet__DataAvailable_Args);\
 \
@@ -441,6 +506,9 @@
     kern_return_t\
     ReportDataBandwidths_Impl(IOUserNetworkEthernet_ReportDataBandwidths_Args);\
 \
+    kern_return_t\
+    ReportNicProxyLimits_Impl(IOUserNetworkEthernet_ReportNicProxyLimits_Args);\
+\
 
 
 #define IOUserNetworkEthernet_VirtualMethods \
@@ -467,6 +535,10 @@
         const IOUserNetworkMediaType * mediaTypes,\
         uint32_t count) APPLE_KEXT_OVERRIDE;\
 \
+    virtual void\
+    hwConfigNicProxyData(\
+        offload_info_s * handoff) APPLE_KEXT_OVERRIDE;\
+\
 
 
 #if !KERNEL
@@ -500,6 +572,9 @@
     ReportAvailableMediaTypes(const IOUserNetworkMediaType * mediaTypes,
         uint32_t count) = 0;
 
+    virtual void
+    hwConfigNicProxyData(offload_info_s * handoff) = 0;
+
 };
 
 struct IOUserNetworkEthernet_IVars;
@@ -531,22 +606,117 @@
 #endif /* !KERNEL */
 
 
-#endif /* !__DOCUMENTATION__ */
+#define OSAction_IOUserNetworkEthernet__DataAvailable_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(OSAction_IOUserNetworkEthernet__DataAvailable * self, const IORPC rpc);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+public:\
+    /* _Invoke methods */\
+\
+
+
+#define OSAction_IOUserNetworkEthernet__DataAvailable_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSAction_IOUserNetworkEthernet__DataAvailable_VirtualMethods \
+\
+public:\
+\
+
+
+#if !KERNEL
+
+extern OSMetaClass          * gOSAction_IOUserNetworkEthernet__DataAvailableMetaClass;
+extern const OSClassLoadInformation OSAction_IOUserNetworkEthernet__DataAvailable_Class;
+
+class OSAction_IOUserNetworkEthernet__DataAvailableMetaClass : public OSMetaClass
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
+class OSAction_IOUserNetworkEthernet__DataAvailableInterface : public OSInterface
+{
+public:
+};
+
+struct OSAction_IOUserNetworkEthernet__DataAvailable_IVars;
+struct OSAction_IOUserNetworkEthernet__DataAvailable_LocalIVars;
+
+class OSAction_IOUserNetworkEthernet__DataAvailable : public OSAction, public OSAction_IOUserNetworkEthernet__DataAvailableInterface
+{
+#if KERNEL
+    OSDeclareDefaultStructorsWithDispatch(OSAction_IOUserNetworkEthernet__DataAvailable);
+#endif /* KERNEL */
+
+#if !KERNEL
+    friend class OSAction_IOUserNetworkEthernet__DataAvailableMetaClass;
+#endif /* !KERNEL */
 
+public:
+    union
+    {
+        OSAction_IOUserNetworkEthernet__DataAvailable_IVars * ivars;
+        OSAction_IOUserNetworkEthernet__DataAvailable_LocalIVars * lvars;
+    };
+#if !KERNEL
+    virtual const OSMetaClass *
+    getMetaClass() const APPLE_KEXT_OVERRIDE { return OSTypeID(OSAction_IOUserNetworkEthernet__DataAvailable); };
+#endif /* KERNEL */
 
-/* IOUserNetworkEthernet.iig:128- */
+    using super = OSAction;
 
-enum {
-    kIOUserNetworkFeatureFlagWOMP = 0x01,
-    kIOUserNetworkFeatureFlagSoftwareVlan = 0x02,
+#if !KERNEL
+    OSAction_IOUserNetworkEthernet__DataAvailable_Methods
+#endif /* !KERNEL */
+
+    OSAction_IOUserNetworkEthernet__DataAvailable_VirtualMethods
 };
 
+#endif /* !__DOCUMENTATION__ */
+
+
+/* IOUserNetworkEthernet.iig:143- */
+
 struct _IOUserNetworkEthernetInterfaceDescriptor {
     IOUserNetworkMACAddress     macAddress;
-    uint8_t                 featureFlags;
-    uint8_t                 _reserved;
+    uint32_t                featureFlags;
+    uint32_t                 _reserved;
     uint16_t                txPacketHeadroomBytes;
     uint16_t                txPacketTailroomBytes;
 } __attribute__((packed));
 
+typedef struct nicproxy_limits_info_s {
+    uint8_t ipv4_cnt;
+    uint8_t ipv6_cnt;
+    uint16_t kaIPv4Count;
+    uint16_t kaIPv6Count;
+    uint16_t wakeUDPCount;
+    uint16_t wakeTCPCount;
+    uint16_t rr_cnt;
+    uint8_t mDnsMaxDomainLen;
+    uint8_t ethCount;
+    uint16_t rr_buf_size;
+} __attribute__((packed)) nicproxy_limits_info_t;
+
 #endif /* ! _IOUSERNETWORKETHERNET_H */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.iig /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.iig
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.iig	2020-03-05 01:25:04.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.iig	2020-06-06 05:42:13.000000000 -0400
@@ -11,6 +11,8 @@
 #include <NetworkingDriverKit/IOUserNetworkPacketBufferPool.iig>
 
 struct _IOUserNetworkEthernetInterfaceDescriptor;
+struct nicproxy_limits_info_s;
+struct offload_info_s;
 
 /*!
 @iig implementation
@@ -101,6 +103,13 @@
 
     virtual kern_return_t
     GetHardwareAssists( uint32_t *hardwareAssists ) LOCAL = 0;
+
+    virtual kern_return_t
+    ReportNicProxyLimits(nicproxy_limits_info_s nicproxy_limits_info);
+    
+    virtual kern_return_t SetPowerState(uint32_t powerstate) override;
+
+    virtual void hwConfigNicProxyData(offload_info_s *handoff) LOCALONLY;
 };
 
 class EXTENDS (IOUserNetworkEthernet) IOUserNetworkEthernetPrivate
@@ -124,19 +133,33 @@
     virtual void
     _DataAvailable(
         OSAction * action) TYPE(IODataQueueDispatchSource::DataAvailable);
-};
+    
+    virtual kern_return_t
+    RetainNicProxyData(uint64_t *handoff);
 
-enum {
-    kIOUserNetworkFeatureFlagWOMP = 0x01,
-    kIOUserNetworkFeatureFlagSoftwareVlan = 0x02,
+    virtual kern_return_t
+    ReleaseNicProxyData();
 };
 
 struct _IOUserNetworkEthernetInterfaceDescriptor {
     IOUserNetworkMACAddress     macAddress;
-    uint8_t                 featureFlags;
-    uint8_t                 _reserved;
+    uint32_t                featureFlags;
+    uint32_t                 _reserved;
     uint16_t                txPacketHeadroomBytes;
     uint16_t                txPacketTailroomBytes;
 } __attribute__((packed));
 
+typedef struct nicproxy_limits_info_s {
+    uint8_t ipv4_cnt;
+    uint8_t ipv6_cnt;
+    uint16_t kaIPv4Count;
+    uint16_t kaIPv6Count;
+    uint16_t wakeUDPCount;
+    uint16_t wakeTCPCount;
+    uint16_t rr_cnt;
+    uint8_t mDnsMaxDomainLen;
+    uint8_t ethCount;
+    uint16_t rr_buf_size;
+} __attribute__((packed)) nicproxy_limits_info_t;
+
 #endif /* ! _IOUSERNETWORKETHERNET_H */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernetNicProxy.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernetNicProxy.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernetNicProxy.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernetNicProxy.h	2020-06-13 21:01:57.000000000 -0400
@@ -0,0 +1,218 @@
+/*
+* Copyright (c) 2020 Apple, Inc. All rights reserved.
+*
+* @APPLE_OSREFERENCE_LICENSE_HEADER_START@
+*
+* This file contains Original Code and/or Modifications of Original Code
+* as defined in and that are subject to the Apple Public Source License
+* Version 2.0 (the 'License'). You may not use this file except in
+* compliance with the License. The rights granted to you under the License
+* may not be used to create, or enable the creation or redistribution of,
+* unlawful or unlicensed copies of an Apple operating system, or to
+* circumvent, violate, or enable the circumvention or violation of, any
+* terms of an Apple operating system software license agreement.
+*
+* Please obtain a copy of the License at
+* http://www.opensource.apple.com/apsl/ and read it before using this file.
+*
+* The Original Code and all software distributed under the License are
+* distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+* EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+* INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+* FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+* Please see the License for the specific language governing rights and
+* limitations under the License.
+*
+* @APPLE_OSREFERENCE_LICENSE_HEADER_END@
+*/
+
+#ifndef _IOUSERNETWORKETHERNETNICPROXY_H
+#define _IOUSERNETWORKETHERNETNICPROXY_H
+
+// #include <netinet/in.h>
+
+#pragma pack(1)
+
+#ifndef KERNEL
+//
+// These really should be fixed with Driverkit having the right system headers for
+// a Driver compile.
+//
+#define ETHER_ADDR_LEN 6
+
+typedef struct  ether_addr {
+    uint8_t octet[ETHER_ADDR_LEN];
+} ether_addr_t;
+
+/*
+ * IPv4 address
+ */
+typedef uint32_t in_addr_t;
+
+/*
+ * IPv6 address
+ */
+typedef struct in6_addr {
+    union {
+        uint8_t   __u6_addr8[16];
+        uint16_t  __u6_addr16[8];
+        uint32_t  __u6_addr32[4];
+    } __u6_addr;                    /* 128-bit IP6 address */
+} in6_addr_t;
+
+typedef uint16_t in_port_t;
+#endif
+
+//
+// IP V4 TCP Keepalive structure.
+//
+typedef struct offload_v4_keep_alive_s {
+    uint32_t timeout;
+    in_port_t local_port;
+    in_port_t remote_port;
+    ether_addr_t remote_mac_addr;
+    uint16_t win_size;
+    uint32_t seq_num;
+    uint32_t ack_num;
+    in_addr_t local_ip;
+    in_addr_t remote_ip;
+} offload_v4_keep_alive_t;
+
+//
+// IP V6 TCP Keepalive structure.
+//
+typedef struct offload_v6_keep_alive_s {
+    uint32_t timeout;
+    in_port_t local_port;
+    in_port_t remote_port;
+    ether_addr_t remote_mac_addr;
+    uint16_t win_size;
+    uint32_t seq_num;
+    uint32_t ack_num;
+    in6_addr_t local_ip;
+    in6_addr_t remote_ip;
+} offload_v6_keep_alive_t;
+
+typedef struct offload_inet_info_s {
+    uint8_t v4LocalAddrCount;
+    uint8_t v4AddrCount;
+    uint8_t v6LocalAddrCount;
+    uint8_t v6AddrCount;
+    // FW will add the base to the following offset members and will treat them as pointers.
+    // The offsets are relative to the start of this struct so that the struct is pretty much self-contained
+    // in_addr_t *
+    uint32_t v4AddrOfft;
+    // uint8_t *
+    uint32_t v4PrefixOfft;
+    // in6_addr *
+    uint32_t v6AddrOfft;
+    // uint8_t *
+    uint32_t v6PrefixOfft;
+} offload_inet_info_t;
+
+typedef struct offload_port_info_s {
+    uint16_t UDPPortCount;
+    uint16_t TCPPortCount;
+    // in_port_t *
+    uint32_t UDPPortOfft;       // See the comment in the offload_inet_info struct
+    // in_port_t *
+    uint32_t TCPPortOfft;
+} offload_port_info_t;
+
+typedef struct offload_keep_alive_info_s {
+    uint16_t v4KACount;
+    uint16_t v6KACount;
+    uint32_t retryCount;
+    uint32_t retryInterval;
+    // offload_v4_keep_alive_t *
+    uint32_t v4KAOfft;          // See the comment in the offload_inet_info struct
+    // offload_v6_keep_alive_t *
+    uint32_t v6KAOfft;
+} offload_keep_alive_info_t;
+
+typedef struct offload_rr_info_s {
+    uint32_t RRCount;
+    uint32_t RRBufLen;
+    // Offset to RR index table relative to the start of offloadRRInfo struct. The indices
+    // themselves are relative to the start of RR buffer. FW can add the buffer address
+    // and treat them as pointers.
+    // uint8_t **
+    uint32_t RRIdxOfft;
+    // Offset to the RR buffer relative to the start of offloadRRInfo struct.
+    // uint8_t *
+    uint32_t RRBufOfft;
+} offload_rr_info_t;
+
+#define NIC_PROXY_FLAGS_WONLINK     (1 << 7);
+#define NIC_PROXY_FLAGS_WOMP        (1 << 6);
+
+typedef struct offload_info_s {
+    uint32_t len;                   // The whole structure length including the variable-size buf
+    ether_addr_t mac_addr;
+    uint8_t flags;
+    uint8_t reserved;
+    offload_inet_info_t ips;
+    offload_port_info_t ports;
+    offload_keep_alive_info_t kas;
+    offload_rr_info_t rrs;
+    uint8_t buf[0];
+} offload_info_t;
+
+//
+// Resource Record definitions.
+//
+typedef union rr_record_s {
+    struct {
+        uint8_t len;
+        union {
+            uint8_t name[];
+            uint8_t record[];
+        };
+    } label;
+    struct {
+        uint8_t hb;
+        uint8_t lb;
+        uint8_t record[];
+    } ptr;
+    struct {
+        uint16_t type;
+        uint16_t rr_class;
+        uint32_t ttl;
+        uint16_t len;
+    } rr;
+} rr_record_t;
+
+typedef struct rr_sub_type_s {
+    uint16_t sub_typ_cnt;
+    uint8_t sub_typ_name[];
+} rr_sub_type_t;
+
+typedef struct rr_srv_record_s {
+    rr_record_t rr_record;
+    struct {
+        uint16_t priority;
+        uint16_t weight;
+        uint16_t port;
+        uint8_t target[];
+    };
+    rr_sub_type_t sub_type;
+} rr_srv_record_t;
+
+typedef struct rr_txt_record_s {
+    rr_record_t rr_record;
+    uint8_t txt[];
+} rr_txt_record_t;
+
+typedef struct rr_ptr_record_s {
+    rr_record_t rr_record;
+    uint8_t name[];
+} rr_ptr_record_t;
+
+typedef struct rr_null_record_s {
+    rr_record_t rr_record;
+    uint8_t data[];
+} rr_null_record_t;
+
+#pragma pack()
+
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.h	2020-02-29 01:26:09.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.h	2020-06-06 05:42:51.000000000 -0400
@@ -1,6 +1,6 @@
-/* iig(DriverKit-73.100.4) generated from IOUserNetworkPacket.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOUserNetworkPacket.iig */
 
-/* IOUserNetworkPacket.iig:1-26 */
+/* IOUserNetworkPacket.iig:1-28 */
 #ifndef _IOUSERNETWORKPACKET_IIG
 #define _IOUSERNETWORKPACKET_IIG
 
@@ -21,13 +21,15 @@
     uint8_t  direction;
     uint8_t  __reserved[3];
     uint64_t memoryOffset;
+    uint64_t dataDKVA;
+    uint64_t dataIOVA;
     uint32_t dataLength;
     uint16_t dataOffset;
     uint8_t  headroom;
     uint8_t  linkHeaderLength;
 } __attribute__((packed));
 
-/* source class IOUserNetworkPacket IOUserNetworkPacket.iig:27-86 */
+/* source class IOUserNetworkPacket IOUserNetworkPacket.iig:29-130 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -44,27 +46,35 @@
     virtual void
     free() override;
 
+    /** @deprectated */
     virtual kern_return_t
     SetDataLength(uint32_t length) LOCALONLY;
 
+    /** @deprectated */
     virtual kern_return_t
     GetDataLength(uint32_t * length) const LOCALONLY;
 
+    /** @deprectated */
     virtual kern_return_t
     SetDataOffset(uint16_t offset) LOCALONLY;
 
+    /** @deprectated */
     virtual kern_return_t
     GetDataOffset(uint16_t * offset) const LOCALONLY;
 
+    /** @deprectated */
     virtual kern_return_t
     SetHeadroom(uint8_t headroom) LOCALONLY;
 
+    /** @deprectated */
     virtual kern_return_t
     GetHeadroom(uint8_t * headroom) const LOCALONLY;
 
+    /** @deprectated */
     virtual kern_return_t
     SetLinkHeaderLength(uint8_t length) LOCALONLY;
 
+    /** @deprectated */
     virtual kern_return_t
     GetLinkHeaderLength(uint8_t * length) const LOCALONLY;
 
@@ -72,6 +82,12 @@
     GetMemorySegmentOffset(uint64_t * offset) const LOCALONLY;
 
     virtual kern_return_t
+    GetDataVirtualAddress(uint64_t * address) const LOCALONLY;
+
+    virtual kern_return_t
+    GetDataIOVirtualAddress(uint64_t * address) const LOCALONLY;
+
+    virtual kern_return_t
     GetPacketBufferPool(
         IOUserNetworkPacketBufferPool ** pool) const LOCALONLY;
 
@@ -86,12 +102,40 @@
         IOUserNetworkPacketQueue * queue,
         IOUserNetworkPacketDirection direction,
         IOUserNetworkPacketState * state) LOCALONLY;
+
+    virtual kern_return_t
+    setDataLength(uint32_t length) LOCALONLY final;
+
+    virtual uint32_t
+    getDataLength() const LOCALONLY final;
+
+    virtual kern_return_t
+    setDataOffset(uint16_t offset) LOCALONLY final;
+
+    virtual uint16_t
+    getDataOffset() const LOCALONLY final;
+
+    virtual kern_return_t setDataOffsetAndLength(
+        uint16_t offset,
+        uint32_t length) LOCALONLY final;
+
+    virtual kern_return_t
+    setHeadroom(uint8_t headroom) LOCALONLY final;
+
+    virtual uint8_t
+    getHeadroom() const LOCALONLY final;
+
+    virtual kern_return_t
+    setLinkHeaderLength(uint8_t length) LOCALONLY final;
+
+    virtual uint8_t
+    getLinkHeaderLength() const LOCALONLY final;
 };
 
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOUserNetworkPacket IOUserNetworkPacket.iig:27-86 */
+/* generated class IOUserNetworkPacket IOUserNetworkPacket.iig:29-130 */
 
 
 #define IOUserNetworkPacket_Methods \
@@ -186,6 +230,14 @@
         uint64_t * offset) const APPLE_KEXT_OVERRIDE;\
 \
     virtual kern_return_t\
+    GetDataVirtualAddress(\
+        uint64_t * address) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    GetDataIOVirtualAddress(\
+        uint64_t * address) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
     GetPacketBufferPool(\
         IOUserNetworkPacketBufferPool ** pool) const APPLE_KEXT_OVERRIDE;\
 \
@@ -201,6 +253,43 @@
         IOUserNetworkPacketDirection direction,\
         IOUserNetworkPacketState * state) APPLE_KEXT_OVERRIDE;\
 \
+    virtual kern_return_t\
+    setDataLength(\
+        uint32_t length) APPLE_KEXT_OVERRIDE;\
+\
+    virtual uint32_t\
+    getDataLength(\
+) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    setDataOffset(\
+        uint16_t offset) APPLE_KEXT_OVERRIDE;\
+\
+    virtual uint16_t\
+    getDataOffset(\
+) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    setDataOffsetAndLength(\
+        uint16_t offset,\
+        uint32_t length) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    setHeadroom(\
+        uint8_t headroom) APPLE_KEXT_OVERRIDE;\
+\
+    virtual uint8_t\
+    getHeadroom(\
+) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    setLinkHeaderLength(\
+        uint8_t length) APPLE_KEXT_OVERRIDE;\
+\
+    virtual uint8_t\
+    getLinkHeaderLength(\
+) const APPLE_KEXT_OVERRIDE;\
+\
 
 
 #if !KERNEL
@@ -264,6 +353,12 @@
     GetMemorySegmentOffset(uint64_t * offset) const = 0;
 
     virtual kern_return_t
+    GetDataVirtualAddress(uint64_t * address) const = 0;
+
+    virtual kern_return_t
+    GetDataIOVirtualAddress(uint64_t * address) const = 0;
+
+    virtual kern_return_t
     GetPacketBufferPool(IOUserNetworkPacketBufferPool ** pool) const = 0;
 
     virtual kern_return_t
@@ -276,6 +371,34 @@
         IOUserNetworkPacketDirection direction,
         IOUserNetworkPacketState * state) = 0;
 
+    virtual kern_return_t
+    setDataLength(uint32_t length) = 0;
+
+    virtual uint32_t
+    getDataLength() const = 0;
+
+    virtual kern_return_t
+    setDataOffset(uint16_t offset) = 0;
+
+    virtual uint16_t
+    getDataOffset() const = 0;
+
+    virtual kern_return_t
+    setDataOffsetAndLength(uint16_t offset,
+        uint32_t length) = 0;
+
+    virtual kern_return_t
+    setHeadroom(uint8_t headroom) = 0;
+
+    virtual uint8_t
+    getHeadroom() const = 0;
+
+    virtual kern_return_t
+    setLinkHeaderLength(uint8_t length) = 0;
+
+    virtual uint8_t
+    getLinkHeaderLength() const = 0;
+
 };
 
 struct IOUserNetworkPacket_IVars;
@@ -310,6 +433,6 @@
 #endif /* !__DOCUMENTATION__ */
 
 
-/* IOUserNetworkPacket.iig:104- */
+/* IOUserNetworkPacket.iig:148- */
 
 #endif /* ! _IOUSERNETWORKPACKET_IIG */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.iig /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.iig
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.iig	2020-03-05 01:25:04.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.iig	2020-06-13 20:59:12.000000000 -0400
@@ -18,6 +18,8 @@
     uint8_t  direction;
     uint8_t  __reserved[3];
     uint64_t memoryOffset;
+    uint64_t dataDKVA;
+    uint64_t dataIOVA;
     uint32_t dataLength;
     uint16_t dataOffset;
     uint8_t  headroom;
@@ -42,27 +44,35 @@
     virtual void
     free() override;
 
+    /** @deprectated */
     virtual kern_return_t
     SetDataLength(uint32_t length) LOCALONLY;
 
+    /** @deprectated */
     virtual kern_return_t
     GetDataLength(uint32_t * length) const LOCALONLY;
 
+    /** @deprectated */
     virtual kern_return_t
     SetDataOffset(uint16_t offset) LOCALONLY;
 
+    /** @deprectated */
     virtual kern_return_t
     GetDataOffset(uint16_t * offset) const LOCALONLY;
 
+    /** @deprectated */
     virtual kern_return_t
     SetHeadroom(uint8_t headroom) LOCALONLY;
 
+    /** @deprectated */
     virtual kern_return_t
     GetHeadroom(uint8_t * headroom) const LOCALONLY;
 
+    /** @deprectated */
     virtual kern_return_t
     SetLinkHeaderLength(uint8_t length) LOCALONLY;
 
+    /** @deprectated */
     virtual kern_return_t
     GetLinkHeaderLength(uint8_t * length) const LOCALONLY;
 
@@ -70,6 +80,12 @@
     GetMemorySegmentOffset(uint64_t * offset) const LOCALONLY;
 
     virtual kern_return_t
+    GetDataVirtualAddress(uint64_t * address) const LOCALONLY;
+
+    virtual kern_return_t
+    GetDataIOVirtualAddress(uint64_t * address) const LOCALONLY;
+
+    virtual kern_return_t
     GetPacketBufferPool(
         IOUserNetworkPacketBufferPool ** pool) const LOCALONLY;
 
@@ -84,6 +100,34 @@
         IOUserNetworkPacketQueue * queue,
         IOUserNetworkPacketDirection direction,
         IOUserNetworkPacketState * state) LOCALONLY;
+
+    virtual kern_return_t
+    setDataLength(uint32_t length) LOCALONLY final;
+
+    virtual uint32_t
+    getDataLength() const LOCALONLY final;
+
+    virtual kern_return_t
+    setDataOffset(uint16_t offset) LOCALONLY final;
+
+    virtual uint16_t
+    getDataOffset() const LOCALONLY final;
+
+    virtual kern_return_t setDataOffsetAndLength(
+        uint16_t offset,
+        uint32_t length) LOCALONLY final;
+
+    virtual kern_return_t
+    setHeadroom(uint8_t headroom) LOCALONLY final;
+
+    virtual uint8_t
+    getHeadroom() const LOCALONLY final;
+
+    virtual kern_return_t
+    setLinkHeaderLength(uint8_t length) LOCALONLY final;
+
+    virtual uint8_t
+    getLinkHeaderLength() const LOCALONLY final;
 };
 
 class EXTENDS (IOUserNetworkPacket) IOUserNetworkPacketPrivate
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.h	2020-03-05 01:25:33.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.h	2020-06-06 05:42:51.000000000 -0400
@@ -1,13 +1,34 @@
-/* iig(DriverKit-73.100.4) generated from IOUserNetworkPacketBufferPool.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOUserNetworkPacketBufferPool.iig */
 
-/* IOUserNetworkPacketBufferPool.iig:1-6 */
+/* IOUserNetworkPacketBufferPool.iig:1-27 */
 #ifndef _IOUSERNETWORKPACKETBUFFERPOOL_IIG
 #define _IOUSERNETWORKPACKETBUFFERPOOL_IIG
 
 #include <DriverKit/IOMemoryDescriptor.h>  /* .iig include */
 #include <NetworkingDriverKit/IOUserNetworkPacket.h>  /* .iig include */
 
-/* source class IOUserNetworkPacketBufferPool IOUserNetworkPacketBufferPool.iig:7-52 */
+struct IOUserNetworkPacketBufferPoolOptions {
+    uint32_t packetCount;
+    uint32_t bufferCount;
+    uint32_t bufferSize;
+    uint32_t maxBuffersPerPacket;
+    uint32_t memorySegmentSize;
+    uint32_t poolFlags;
+};
+
+/*! @enum PoolFlags
+    @abstract Flags for PoolOptions::poolFlags.
+    @constant PoolFlagNonMonolithicMemorySegment The pool will be constucted with mutiple memory segments
+*/
+enum IOUserNetworkPacketBufferPoolFlags {
+    PoolFlagSingleMemorySegment = 0x00000002,
+    PoolFlagPersistentMemory    = 0x00000004,
+    PoolFlagMapToDext           = 0x10000000,
+    PoolFlagMapToDevice         = 0x20000000,
+    PoolFlagMask = PoolFlagSingleMemorySegment | PoolFlagPersistentMemory | PoolFlagMapToDext | PoolFlagMapToDevice,
+};
+
+/* source class IOUserNetworkPacketBufferPool IOUserNetworkPacketBufferPool.iig:28-81 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -31,6 +52,13 @@
         uint32_t packetCount,
         uint32_t bufferCount,
         uint32_t bufferSize,
+        IOUserNetworkPacketBufferPool ** pool) LOCALONLY;
+
+    static kern_return_t
+    CreateWithOptions(
+        OSObject * poolOwner,
+        const char name[1024],
+        IOUserNetworkPacketBufferPoolOptions options,
         IOUserNetworkPacketBufferPool ** pool) LOCAL;
 
     virtual kern_return_t
@@ -56,11 +84,11 @@
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOUserNetworkPacketBufferPool IOUserNetworkPacketBufferPool.iig:7-52 */
+/* generated class IOUserNetworkPacketBufferPool IOUserNetworkPacketBufferPool.iig:28-81 */
 
 #define IOUserNetworkPacketBufferPool__DeallocatePacket_ID            0x96e008792b9286b5ULL
 #define IOUserNetworkPacketBufferPool__CopyPacketWithIndex_ID            0xf0165b114d39c9f8ULL
-#define IOUserNetworkPacketBufferPool_Create_ID            0xc44414cb258d0a15ULL
+#define IOUserNetworkPacketBufferPool_CreateWithOptions_ID            0xe0da03caa3711026ULL
 #define IOUserNetworkPacketBufferPool_CopyMemoryDescriptor_ID            0xc9a7388ad62f5737ULL
 #define IOUserNetworkPacketBufferPool_GetPacketCount_ID            0xf4aae455ba1082ebULL
 #define IOUserNetworkPacketBufferPool_GetBufferCount_ID            0xe922d59c37bf3bbeULL
@@ -72,12 +100,10 @@
         uint32_t index, \
         IOUserNetworkPacket ** packet
 
-#define IOUserNetworkPacketBufferPool_Create_Args \
+#define IOUserNetworkPacketBufferPool_CreateWithOptions_Args \
         OSObject * poolOwner, \
         const char * name, \
-        uint32_t packetCount, \
-        uint32_t bufferCount, \
-        uint32_t bufferSize, \
+        IOUserNetworkPacketBufferPoolOptions options, \
         IOUserNetworkPacketBufferPool ** pool
 
 #define IOUserNetworkPacketBufferPool_CopyMemoryDescriptor_Args \
@@ -119,6 +145,13 @@
         uint32_t bufferSize,\
         IOUserNetworkPacketBufferPool ** pool);\
 \
+    static kern_return_t\
+    CreateWithOptions(\
+        OSObject * poolOwner,\
+        const char * name,\
+        IOUserNetworkPacketBufferPoolOptions options,\
+        IOUserNetworkPacketBufferPool ** pool);\
+\
     kern_return_t\
     CopyMemoryDescriptor(\
         IOMemoryDescriptor ** memory,\
@@ -139,7 +172,7 @@
     /* _Impl methods */\
 \
     static kern_return_t\
-    Create_Call(IOUserNetworkPacketBufferPool_Create_Args);\
+    CreateWithOptions_Call(IOUserNetworkPacketBufferPool_CreateWithOptions_Args);\
 \
     kern_return_t\
     GetPacketCount_Impl(IOUserNetworkPacketBufferPool_GetPacketCount_Args);\
@@ -163,10 +196,10 @@
         OSMetaClassBase * target,\
         _CopyPacketWithIndex_Handler func);\
 \
-    typedef kern_return_t (*Create_Handler)(IOUserNetworkPacketBufferPool_Create_Args);\
+    typedef kern_return_t (*CreateWithOptions_Handler)(IOUserNetworkPacketBufferPool_CreateWithOptions_Args);\
     static kern_return_t\
-    Create_Invoke(const IORPC rpc,\
-        Create_Handler func);\
+    CreateWithOptions_Invoke(const IORPC rpc,\
+        CreateWithOptions_Handler func);\
 \
     typedef kern_return_t (*CopyMemoryDescriptor_Handler)(OSMetaClassBase * target, IOUserNetworkPacketBufferPool_CopyMemoryDescriptor_Args);\
     static kern_return_t\
@@ -200,7 +233,7 @@
     _CopyPacketWithIndex_Impl(IOUserNetworkPacketBufferPool__CopyPacketWithIndex_Args);\
 \
     static kern_return_t\
-    Create_Impl(IOUserNetworkPacketBufferPool_Create_Args);\
+    CreateWithOptions_Impl(IOUserNetworkPacketBufferPool_CreateWithOptions_Args);\
 \
     kern_return_t\
     CopyMemoryDescriptor_Impl(IOUserNetworkPacketBufferPool_CopyMemoryDescriptor_Args);\
@@ -301,6 +334,6 @@
 #endif /* !__DOCUMENTATION__ */
 
 
-/* IOUserNetworkPacketBufferPool.iig:71- */
+/* IOUserNetworkPacketBufferPool.iig:100- */
 
 #endif /* ! _IOUSERNETWORKPACKETBUFFERPOOL_IIG */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.iig /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.iig
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.iig	2020-03-05 01:25:04.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.iig	2020-06-13 20:59:12.000000000 -0400
@@ -4,12 +4,34 @@
 #include <DriverKit/IOMemoryDescriptor.iig>
 #include <NetworkingDriverKit/IOUserNetworkPacket.iig>
 
+struct IOUserNetworkPacketBufferPoolOptions {
+    uint32_t packetCount;
+    uint32_t bufferCount;
+    uint32_t bufferSize;
+    uint32_t maxBuffersPerPacket;
+    uint32_t memorySegmentSize;
+    uint32_t poolFlags;
+};
+
+/*! @enum PoolFlags
+    @abstract Flags for PoolOptions::poolFlags.
+    @constant PoolFlagNonMonolithicMemorySegment The pool will be constucted with mutiple memory segments
+*/
+enum IOUserNetworkPacketBufferPoolFlags {
+    PoolFlagSingleMemorySegment = 0x00000002,
+    PoolFlagPersistentMemory    = 0x00000004,
+    PoolFlagMapToDext           = 0x10000000,
+    PoolFlagMapToDevice         = 0x20000000,
+    PoolFlagMask = PoolFlagSingleMemorySegment | PoolFlagPersistentMemory | PoolFlagMapToDext | PoolFlagMapToDevice,
+};
+
 /*!
 @iig implementation
 #if KERNEL
 #include <IOSkywalkFamily/IOSkywalkPacketBufferPool.h>
 #include <NetworkingDriverKit/IOUserNetworkPacket_kext.h>
 #include <NetworkingDriverKit/IOUserNetworkPacketBufferPool_kext.h>
+#include <NetworkingDriverKit/IOUserNetworkMemorySegment_kext.h>
 #endif
 @iig end
 */
@@ -30,6 +52,13 @@
         uint32_t packetCount,
         uint32_t bufferCount,
         uint32_t bufferSize,
+        IOUserNetworkPacketBufferPool ** pool) LOCALONLY;
+
+    static kern_return_t
+    CreateWithOptions(
+        OSObject * poolOwner,
+        const char name[1024],
+        IOUserNetworkPacketBufferPoolOptions options,
         IOUserNetworkPacketBufferPool ** pool) LOCAL;
 
     virtual kern_return_t
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.h	2020-03-05 01:25:33.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.h	2020-06-13 21:01:57.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOUserNetworkPacketQueue.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOUserNetworkPacketQueue.iig */
 
 /* IOUserNetworkPacketQueue.iig:1-7 */
 #ifndef _IOUSERNETWORKPACKETQUEUE_IIG
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.h	2020-03-05 01:25:33.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.h	2020-06-13 21:01:57.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOUserNetworkRxCompletionQueue.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOUserNetworkRxCompletionQueue.iig */
 
 /* IOUserNetworkRxCompletionQueue.iig:1-7 */
 #ifndef _IOUSERNETWORKRXCOMPLETIONQUEUE_IIG
@@ -35,7 +35,7 @@
     free() override;
 
     virtual kern_return_t
-    SetEnable(bool isEnable) LOCAL;
+    SetEnable(bool isEnable) override LOCAL;
 };
 
 #undef KERNEL
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.iig /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.iig
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.iig	2020-03-05 01:25:04.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.iig	2020-06-13 20:59:12.000000000 -0400
@@ -34,7 +34,7 @@
     free() override;
 
     virtual kern_return_t
-    SetEnable(bool isEnable) LOCAL;
+    SetEnable(bool isEnable) override LOCAL;
 };
 
 #endif /* ! _IOUSERNETWORKRXCOMPLETIONQUEUE_IIG */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.h	2020-02-29 01:26:09.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.h	2020-06-13 21:01:57.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOUserNetworkRxSubmissionQueue.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOUserNetworkRxSubmissionQueue.iig */
 
 /* IOUserNetworkRxSubmissionQueue.iig:1-7 */
 #ifndef _IOUSERNETWORKRXSUBMISSIONQUEUE_IIG
@@ -35,7 +35,7 @@
     free() override;
 
     virtual kern_return_t
-    SetEnable(bool isEnable) LOCAL;
+    SetEnable(bool isEnable) override LOCAL;
 };
 
 #undef KERNEL
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.iig /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.iig
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.iig	2020-03-05 01:25:04.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.iig	2020-06-13 20:59:12.000000000 -0400
@@ -34,7 +34,7 @@
     free() override;
 
     virtual kern_return_t
-    SetEnable(bool isEnable) LOCAL;
+    SetEnable(bool isEnable) override LOCAL;
 };
 
 #endif /* ! _IOUSERNETWORKRXSUBMISSIONQUEUE_IIG */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.h	2020-02-29 01:26:09.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.h	2020-06-06 05:42:51.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOUserNetworkTxCompletionQueue.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOUserNetworkTxCompletionQueue.iig */
 
 /* IOUserNetworkTxCompletionQueue.iig:1-7 */
 #ifndef _IOUSERNETWORKTXCOMPLETIONQUEUE_IIG
@@ -35,7 +35,7 @@
     free() override;
 
     virtual kern_return_t
-    SetEnable(bool isEnable) LOCAL;
+    SetEnable(bool isEnable) override LOCAL;
 };
 
 #undef KERNEL
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.iig /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.iig
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.iig	2020-03-05 01:25:04.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.iig	2020-06-13 20:59:12.000000000 -0400
@@ -34,7 +34,7 @@
     free() override;
 
     virtual kern_return_t
-    SetEnable(bool isEnable) LOCAL;
+    SetEnable(bool isEnable) override LOCAL;
 };
 
 #endif /* ! _IOUSERNETWORKTXCOMPLETIONQUEUE_IIG */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.h	2020-02-29 01:26:09.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.h	2020-06-06 05:42:51.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOUserNetworkTxSubmissionQueue.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOUserNetworkTxSubmissionQueue.iig */
 
 /* IOUserNetworkTxSubmissionQueue.iig:1-7 */
 #ifndef _IOUSERNETWORKTXSUBMISSIONQUEUE_IIG
@@ -35,7 +35,7 @@
     free() override;
 
     virtual kern_return_t
-    SetEnable(bool isEnable) LOCAL;
+    SetEnable(bool isEnable) override LOCAL;
 };
 
 #undef KERNEL
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.iig /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.iig
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.iig	2020-03-05 01:25:04.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.iig	2020-06-13 20:59:12.000000000 -0400
@@ -34,7 +34,7 @@
     free() override;
 
     virtual kern_return_t
-    SetEnable(bool isEnable) LOCAL;
+    SetEnable(bool isEnable) override LOCAL;
 };
 
 #endif /* ! _IOUSERNETWORKTXSUBMISSIONQUEUE_IIG */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTypes.h	2020-03-05 01:25:33.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTypes.h	2020-06-06 05:42:51.000000000 -0400
@@ -113,4 +113,10 @@
     kIOUserNetworkMediaEthernetMask         = 0x00000fff,
 };
 
+enum {
+    kIOUserNetworkFeatureFlagSoftwareVlan = 0x00020000,
+    kIOUserNetworkFeatureFlagWOMP = 0x04000000,
+    kIOUserNetworkFeatureFlagNicProxy = 0x08000000,
+};
+ 
 #endif /* !_IOUSERNETWORKTYPES_H */

```