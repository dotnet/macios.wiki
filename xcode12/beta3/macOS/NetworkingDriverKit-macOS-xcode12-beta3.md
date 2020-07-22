#NetworkingDriverKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.h	2020-06-06 05:42:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.h	2020-07-17 02:24:44.000000000 -0400
@@ -1,6 +1,34 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserNetworkEthernet.iig */
+/* iig(DriverKit-106) generated from IOUserNetworkEthernet.iig */
+
+/* IOUserNetworkEthernet.iig:1-44 */
+/*
+ * Copyright (c) 2019-2020 Apple, Inc. All rights reserved.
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
 
-/* IOUserNetworkEthernet.iig:1-16 */
 #ifndef _IOUSERNETWORKETHERNET_IIG
 #define _IOUSERNETWORKETHERNET_IIG
 
@@ -17,7 +45,7 @@
 struct nicproxy_limits_info_s;
 struct offload_info_s;
 
-/* source class IOUserNetworkEthernet IOUserNetworkEthernet.iig:17-112 */
+/* source class IOUserNetworkEthernet IOUserNetworkEthernet.iig:45-140 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -116,7 +144,7 @@
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOUserNetworkEthernet IOUserNetworkEthernet.iig:17-112 */
+/* generated class IOUserNetworkEthernet IOUserNetworkEthernet.iig:45-140 */
 
 #define IOUserNetworkEthernet_ReleaseNicProxyData_ID            0x9f4819c35f444e74ULL
 #define IOUserNetworkEthernet_RetainNicProxyData_ID            0xaa273d9e353db313ULL
@@ -696,7 +724,7 @@
 #endif /* !__DOCUMENTATION__ */
 
 
-/* IOUserNetworkEthernet.iig:143- */
+/* IOUserNetworkEthernet.iig:171- */
 
 struct _IOUserNetworkEthernetInterfaceDescriptor {
     IOUserNetworkMACAddress     macAddress;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.iig /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.iig
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.iig	2020-06-06 05:42:13.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.iig	2020-07-17 02:24:38.000000000 -0400
@@ -1,3 +1,31 @@
+/*
+ * Copyright (c) 2019-2020 Apple, Inc. All rights reserved.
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
 #ifndef _IOUSERNETWORKETHERNET_IIG
 #define _IOUSERNETWORKETHERNET_IIG
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernetNicProxy.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernetNicProxy.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernetNicProxy.h	2020-06-06 05:42:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernetNicProxy.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,30 +1,30 @@
 /*
-* Copyright (c) 2020 Apple, Inc. All rights reserved.
-*
-* @APPLE_OSREFERENCE_LICENSE_HEADER_START@
-*
-* This file contains Original Code and/or Modifications of Original Code
-* as defined in and that are subject to the Apple Public Source License
-* Version 2.0 (the 'License'). You may not use this file except in
-* compliance with the License. The rights granted to you under the License
-* may not be used to create, or enable the creation or redistribution of,
-* unlawful or unlicensed copies of an Apple operating system, or to
-* circumvent, violate, or enable the circumvention or violation of, any
-* terms of an Apple operating system software license agreement.
-*
-* Please obtain a copy of the License at
-* http://www.opensource.apple.com/apsl/ and read it before using this file.
-*
-* The Original Code and all software distributed under the License are
-* distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
-* EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
-* INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
-* FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
-* Please see the License for the specific language governing rights and
-* limitations under the License.
-*
-* @APPLE_OSREFERENCE_LICENSE_HEADER_END@
-*/
+ * Copyright (c) 2020 Apple, Inc. All rights reserved.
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
 
 #ifndef _IOUSERNETWORKETHERNETNICPROXY_H
 #define _IOUSERNETWORKETHERNETNICPROXY_H
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.h	2020-06-13 21:01:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,6 +1,34 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserNetworkPacket.iig */
+/* iig(DriverKit-106) generated from IOUserNetworkPacket.iig */
+
+/* IOUserNetworkPacket.iig:1-55 */
+/*
+ * Copyright (c) 2019-2020 Apple, Inc. All rights reserved.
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
 
-/* IOUserNetworkPacket.iig:1-28 */
 #ifndef _IOUSERNETWORKPACKET_IIG
 #define _IOUSERNETWORKPACKET_IIG
 
@@ -17,19 +45,18 @@
 };
 
 struct IOUserNetworkPacketState {
-    uint32_t packetIndex;
-    uint8_t  direction;
-    uint8_t  __reserved[3];
     uint64_t memoryOffset;
     uint64_t dataDKVA;
     uint64_t dataIOVA;
+    uint32_t packetIndex;
     uint32_t dataLength;
     uint16_t dataOffset;
-    uint8_t  headroom;
+    uint8_t  direction;
     uint8_t  linkHeaderLength;
-} __attribute__((packed));
+    uint8_t  __reserved[4];
+} __attribute__((packed, aligned(8)));
 
-/* source class IOUserNetworkPacket IOUserNetworkPacket.iig:29-130 */
+/* source class IOUserNetworkPacket IOUserNetworkPacket.iig:56-142 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -78,30 +105,26 @@
     virtual kern_return_t
     GetLinkHeaderLength(uint8_t * length) const LOCALONLY;
 
+    /** @deprectated */
     virtual kern_return_t
     GetMemorySegmentOffset(uint64_t * offset) const LOCALONLY;
 
-    virtual kern_return_t
-    GetDataVirtualAddress(uint64_t * address) const LOCALONLY;
-
-    virtual kern_return_t
-    GetDataIOVirtualAddress(uint64_t * address) const LOCALONLY;
-
+    /** @deprectated */
     virtual kern_return_t
     GetPacketBufferPool(
         IOUserNetworkPacketBufferPool ** pool) const LOCALONLY;
 
-    virtual kern_return_t
-    PrepareWithQueue(
-        IOUserNetworkPacketQueue * queue,
-        IOUserNetworkPacketDirection direction,
-        const IOUserNetworkPacketState * state) LOCALONLY;
+    virtual uint64_t
+    getDataVirtualAddress() const LOCALONLY;
 
-    virtual kern_return_t
-    CompleteWithQueue(
-        IOUserNetworkPacketQueue * queue,
-        IOUserNetworkPacketDirection direction,
-        IOUserNetworkPacketState * state) LOCALONLY;
+    virtual uint64_t
+    getDataIOVirtualAddress() const LOCALONLY;
+
+    virtual IOUserNetworkPacketBufferPool *
+    getPacketBufferPool() const LOCALONLY;
+
+    virtual uint64_t
+    getMemorySegmentOffset() const LOCALONLY;
 
     virtual kern_return_t
     setDataLength(uint32_t length) LOCALONLY final;
@@ -115,27 +138,16 @@
     virtual uint16_t
     getDataOffset() const LOCALONLY final;
 
-    virtual kern_return_t setDataOffsetAndLength(
+    virtual kern_return_t
+    setDataOffsetAndLength(
         uint16_t offset,
         uint32_t length) LOCALONLY final;
-
-    virtual kern_return_t
-    setHeadroom(uint8_t headroom) LOCALONLY final;
-
-    virtual uint8_t
-    getHeadroom() const LOCALONLY final;
-
-    virtual kern_return_t
-    setLinkHeaderLength(uint8_t length) LOCALONLY final;
-
-    virtual uint8_t
-    getLinkHeaderLength() const LOCALONLY final;
 };
 
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOUserNetworkPacket IOUserNetworkPacket.iig:29-130 */
+/* generated class IOUserNetworkPacket IOUserNetworkPacket.iig:56-142 */
 
 
 #define IOUserNetworkPacket_Methods \
@@ -185,6 +197,18 @@
     _SetPacketBufferPool(\
         IOUserNetworkPacketBufferPool * pool) APPLE_KEXT_OVERRIDE;\
 \
+    virtual kern_return_t\
+    _CompleteWithQueue(\
+        IOUserNetworkPacketQueue * queue,\
+        IOUserNetworkPacketDirection direction,\
+        IOUserNetworkPacketState * state) APPLE_KEXT_OVERRIDE;\
+\
+    virtual kern_return_t\
+    _PrepareWithQueue(\
+        IOUserNetworkPacketQueue * queue,\
+        IOUserNetworkPacketDirection direction,\
+        const IOUserNetworkPacketState * state) APPLE_KEXT_OVERRIDE;\
+\
     virtual bool\
     init(\
 ) APPLE_KEXT_OVERRIDE;\
@@ -230,28 +254,24 @@
         uint64_t * offset) const APPLE_KEXT_OVERRIDE;\
 \
     virtual kern_return_t\
-    GetDataVirtualAddress(\
-        uint64_t * address) const APPLE_KEXT_OVERRIDE;\
-\
-    virtual kern_return_t\
-    GetDataIOVirtualAddress(\
-        uint64_t * address) const APPLE_KEXT_OVERRIDE;\
-\
-    virtual kern_return_t\
     GetPacketBufferPool(\
         IOUserNetworkPacketBufferPool ** pool) const APPLE_KEXT_OVERRIDE;\
 \
-    virtual kern_return_t\
-    PrepareWithQueue(\
-        IOUserNetworkPacketQueue * queue,\
-        IOUserNetworkPacketDirection direction,\
-        const IOUserNetworkPacketState * state) APPLE_KEXT_OVERRIDE;\
+    virtual uint64_t\
+    getDataVirtualAddress(\
+) const APPLE_KEXT_OVERRIDE;\
 \
-    virtual kern_return_t\
-    CompleteWithQueue(\
-        IOUserNetworkPacketQueue * queue,\
-        IOUserNetworkPacketDirection direction,\
-        IOUserNetworkPacketState * state) APPLE_KEXT_OVERRIDE;\
+    virtual uint64_t\
+    getDataIOVirtualAddress(\
+) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual IOUserNetworkPacketBufferPool *\
+    getPacketBufferPool(\
+) const APPLE_KEXT_OVERRIDE;\
+\
+    virtual uint64_t\
+    getMemorySegmentOffset(\
+) const APPLE_KEXT_OVERRIDE;\
 \
     virtual kern_return_t\
     setDataLength(\
@@ -274,22 +294,6 @@
         uint16_t offset,\
         uint32_t length) APPLE_KEXT_OVERRIDE;\
 \
-    virtual kern_return_t\
-    setHeadroom(\
-        uint8_t headroom) APPLE_KEXT_OVERRIDE;\
-\
-    virtual uint8_t\
-    getHeadroom(\
-) const APPLE_KEXT_OVERRIDE;\
-\
-    virtual kern_return_t\
-    setLinkHeaderLength(\
-        uint8_t length) APPLE_KEXT_OVERRIDE;\
-\
-    virtual uint8_t\
-    getLinkHeaderLength(\
-) const APPLE_KEXT_OVERRIDE;\
-\
 
 
 #if !KERNEL
@@ -326,6 +330,16 @@
     _SetPacketBufferPool(IOUserNetworkPacketBufferPool * pool) = 0;
 
     virtual kern_return_t
+    _CompleteWithQueue(IOUserNetworkPacketQueue * queue,
+        IOUserNetworkPacketDirection direction,
+        IOUserNetworkPacketState * state) = 0;
+
+    virtual kern_return_t
+    _PrepareWithQueue(IOUserNetworkPacketQueue * queue,
+        IOUserNetworkPacketDirection direction,
+        const IOUserNetworkPacketState * state) = 0;
+
+    virtual kern_return_t
     SetDataLength(uint32_t length) = 0;
 
     virtual kern_return_t
@@ -353,23 +367,19 @@
     GetMemorySegmentOffset(uint64_t * offset) const = 0;
 
     virtual kern_return_t
-    GetDataVirtualAddress(uint64_t * address) const = 0;
+    GetPacketBufferPool(IOUserNetworkPacketBufferPool ** pool) const = 0;
 
-    virtual kern_return_t
-    GetDataIOVirtualAddress(uint64_t * address) const = 0;
+    virtual uint64_t
+    getDataVirtualAddress() const = 0;
 
-    virtual kern_return_t
-    GetPacketBufferPool(IOUserNetworkPacketBufferPool ** pool) const = 0;
+    virtual uint64_t
+    getDataIOVirtualAddress() const = 0;
 
-    virtual kern_return_t
-    PrepareWithQueue(IOUserNetworkPacketQueue * queue,
-        IOUserNetworkPacketDirection direction,
-        const IOUserNetworkPacketState * state) = 0;
+    virtual IOUserNetworkPacketBufferPool *
+    getPacketBufferPool() const = 0;
 
-    virtual kern_return_t
-    CompleteWithQueue(IOUserNetworkPacketQueue * queue,
-        IOUserNetworkPacketDirection direction,
-        IOUserNetworkPacketState * state) = 0;
+    virtual uint64_t
+    getMemorySegmentOffset() const = 0;
 
     virtual kern_return_t
     setDataLength(uint32_t length) = 0;
@@ -387,18 +397,6 @@
     setDataOffsetAndLength(uint16_t offset,
         uint32_t length) = 0;
 
-    virtual kern_return_t
-    setHeadroom(uint8_t headroom) = 0;
-
-    virtual uint8_t
-    getHeadroom() const = 0;
-
-    virtual kern_return_t
-    setLinkHeaderLength(uint8_t length) = 0;
-
-    virtual uint8_t
-    getLinkHeaderLength() const = 0;
-
 };
 
 struct IOUserNetworkPacket_IVars;
@@ -433,6 +431,6 @@
 #endif /* !__DOCUMENTATION__ */
 
 
-/* IOUserNetworkPacket.iig:148- */
+/* IOUserNetworkPacket.iig:172- */
 
 #endif /* ! _IOUSERNETWORKPACKET_IIG */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.iig /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.iig
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.iig	2020-06-13 20:59:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.iig	2020-07-17 02:24:44.000000000 -0400
@@ -1,3 +1,31 @@
+/*
+ * Copyright (c) 2019-2020 Apple, Inc. All rights reserved.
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
 #ifndef _IOUSERNETWORKPACKET_IIG
 #define _IOUSERNETWORKPACKET_IIG
 
@@ -14,17 +42,16 @@
 };
 
 struct IOUserNetworkPacketState {
-    uint32_t packetIndex;
-    uint8_t  direction;
-    uint8_t  __reserved[3];
     uint64_t memoryOffset;
     uint64_t dataDKVA;
     uint64_t dataIOVA;
+    uint32_t packetIndex;
     uint32_t dataLength;
     uint16_t dataOffset;
-    uint8_t  headroom;
+    uint8_t  direction;
     uint8_t  linkHeaderLength;
-} __attribute__((packed));
+    uint8_t  __reserved[4];
+} __attribute__((packed, aligned(8)));
 
 /*!
 @iig implementation
@@ -76,30 +103,26 @@
     virtual kern_return_t
     GetLinkHeaderLength(uint8_t * length) const LOCALONLY;
 
+    /** @deprectated */
     virtual kern_return_t
     GetMemorySegmentOffset(uint64_t * offset) const LOCALONLY;
 
-    virtual kern_return_t
-    GetDataVirtualAddress(uint64_t * address) const LOCALONLY;
-
-    virtual kern_return_t
-    GetDataIOVirtualAddress(uint64_t * address) const LOCALONLY;
-
+    /** @deprectated */
     virtual kern_return_t
     GetPacketBufferPool(
         IOUserNetworkPacketBufferPool ** pool) const LOCALONLY;
 
-    virtual kern_return_t
-    PrepareWithQueue(
-        IOUserNetworkPacketQueue * queue,
-        IOUserNetworkPacketDirection direction,
-        const IOUserNetworkPacketState * state) LOCALONLY;
+    virtual uint64_t
+    getDataVirtualAddress() const LOCALONLY;
 
-    virtual kern_return_t
-    CompleteWithQueue(
-        IOUserNetworkPacketQueue * queue,
-        IOUserNetworkPacketDirection direction,
-        IOUserNetworkPacketState * state) LOCALONLY;
+    virtual uint64_t
+    getDataIOVirtualAddress() const LOCALONLY;
+
+    virtual IOUserNetworkPacketBufferPool *
+    getPacketBufferPool() const LOCALONLY;
+
+    virtual uint64_t
+    getMemorySegmentOffset() const LOCALONLY;
 
     virtual kern_return_t
     setDataLength(uint32_t length) LOCALONLY final;
@@ -113,25 +136,26 @@
     virtual uint16_t
     getDataOffset() const LOCALONLY final;
 
-    virtual kern_return_t setDataOffsetAndLength(
+    virtual kern_return_t
+    setDataOffsetAndLength(
         uint16_t offset,
         uint32_t length) LOCALONLY final;
+};
 
+class EXTENDS (IOUserNetworkPacket) IOUserNetworkPacketPrivate
+{
     virtual kern_return_t
-    setHeadroom(uint8_t headroom) LOCALONLY final;
-
-    virtual uint8_t
-    getHeadroom() const LOCALONLY final;
+    _PrepareWithQueue(
+        IOUserNetworkPacketQueue * queue,
+        IOUserNetworkPacketDirection direction,
+        const IOUserNetworkPacketState * state) LOCALONLY;
 
     virtual kern_return_t
-    setLinkHeaderLength(uint8_t length) LOCALONLY final;
-
-    virtual uint8_t
-    getLinkHeaderLength() const LOCALONLY final;
-};
+    _CompleteWithQueue(
+        IOUserNetworkPacketQueue * queue,
+        IOUserNetworkPacketDirection direction,
+        IOUserNetworkPacketState * state) LOCALONLY;
 
-class EXTENDS (IOUserNetworkPacket) IOUserNetworkPacketPrivate
-{
     virtual kern_return_t
     _SetPacketBufferPool(
         IOUserNetworkPacketBufferPool * pool) LOCALONLY;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.h	2020-06-13 21:01:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,24 +1,45 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserNetworkPacketBufferPool.iig */
+/* iig(DriverKit-106) generated from IOUserNetworkPacketBufferPool.iig */
+
+/* IOUserNetworkPacketBufferPool.iig:1-59 */
+/*
+ * Copyright (c) 2019-2020 Apple, Inc. All rights reserved.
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
 
-/* IOUserNetworkPacketBufferPool.iig:1-27 */
 #ifndef _IOUSERNETWORKPACKETBUFFERPOOL_IIG
 #define _IOUSERNETWORKPACKETBUFFERPOOL_IIG
 
 #include <DriverKit/IOMemoryDescriptor.h>  /* .iig include */
+#include <DriverKit/IODMACommand.h>  /* .iig include */
 #include <NetworkingDriverKit/IOUserNetworkPacket.h>  /* .iig include */
 
-struct IOUserNetworkPacketBufferPoolOptions {
-    uint32_t packetCount;
-    uint32_t bufferCount;
-    uint32_t bufferSize;
-    uint32_t maxBuffersPerPacket;
-    uint32_t memorySegmentSize;
-    uint32_t poolFlags;
-};
-
 /*! @enum PoolFlags
     @abstract Flags for PoolOptions::poolFlags.
-    @constant PoolFlagNonMonolithicMemorySegment The pool will be constucted with mutiple memory segments
+    @constant PoolFlagSingleMemorySegment The pool will be constucted with single memory segment of buffers.
+    @constant PoolFlagPersistentMemory The pool memory will be persistently wired.
 */
 enum IOUserNetworkPacketBufferPoolFlags {
     PoolFlagSingleMemorySegment = 0x00000002,
@@ -28,7 +49,18 @@
     PoolFlagMask = PoolFlagSingleMemorySegment | PoolFlagPersistentMemory | PoolFlagMapToDext | PoolFlagMapToDevice,
 };
 
-/* source class IOUserNetworkPacketBufferPool IOUserNetworkPacketBufferPool.iig:28-81 */
+struct IOUserNetworkPacketBufferPoolOptions {
+    uint32_t packetCount;
+    uint32_t bufferCount;
+    uint32_t bufferSize;
+    uint32_t maxBuffersPerPacket;
+    uint32_t memorySegmentSize;
+    uint32_t poolFlags;
+    IODMACommandSpecification dmaSpecification;
+    uint32_t _resv[16];
+};
+
+/* source class IOUserNetworkPacketBufferPool IOUserNetworkPacketBufferPool.iig:60-114 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -45,6 +77,7 @@
     virtual void
     free() override;
 
+    /** @deprectated, use CreateWithOptions instead */
     static kern_return_t
     Create(
         OSObject * poolOwner,
@@ -56,10 +89,10 @@
 
     static kern_return_t
     CreateWithOptions(
-        OSObject * poolOwner,
+        IOService * device,
         const char name[1024],
-        IOUserNetworkPacketBufferPoolOptions options,
-        IOUserNetworkPacketBufferPool ** pool) LOCAL;
+        const IOUserNetworkPacketBufferPoolOptions * options,
+        IOUserNetworkPacketBufferPool ** pool) LOCALONLY;
 
     virtual kern_return_t
     DeallocatePacket(
@@ -84,11 +117,11 @@
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOUserNetworkPacketBufferPool IOUserNetworkPacketBufferPool.iig:28-81 */
+/* generated class IOUserNetworkPacketBufferPool IOUserNetworkPacketBufferPool.iig:60-114 */
 
 #define IOUserNetworkPacketBufferPool__DeallocatePacket_ID            0x96e008792b9286b5ULL
 #define IOUserNetworkPacketBufferPool__CopyPacketWithIndex_ID            0xf0165b114d39c9f8ULL
-#define IOUserNetworkPacketBufferPool_CreateWithOptions_ID            0xe0da03caa3711026ULL
+#define IOUserNetworkPacketBufferPool__Create_ID            0x8e2ec93abf72f427ULL
 #define IOUserNetworkPacketBufferPool_CopyMemoryDescriptor_ID            0xc9a7388ad62f5737ULL
 #define IOUserNetworkPacketBufferPool_GetPacketCount_ID            0xf4aae455ba1082ebULL
 #define IOUserNetworkPacketBufferPool_GetBufferCount_ID            0xe922d59c37bf3bbeULL
@@ -100,10 +133,10 @@
         uint32_t index, \
         IOUserNetworkPacket ** packet
 
-#define IOUserNetworkPacketBufferPool_CreateWithOptions_Args \
-        OSObject * poolOwner, \
+#define IOUserNetworkPacketBufferPool__Create_Args \
+        IOService * device, \
         const char * name, \
-        IOUserNetworkPacketBufferPoolOptions options, \
+        const IOUserNetworkPacketBufferPoolOptions * options, \
         IOUserNetworkPacketBufferPool ** pool
 
 #define IOUserNetworkPacketBufferPool_CopyMemoryDescriptor_Args \
@@ -137,6 +170,13 @@
         OSDispatchMethod supermethod = NULL);\
 \
     static kern_return_t\
+    _Create(\
+        IOService * device,\
+        const char * name,\
+        const IOUserNetworkPacketBufferPoolOptions * options,\
+        IOUserNetworkPacketBufferPool ** pool);\
+\
+    static kern_return_t\
     Create(\
         OSObject * poolOwner,\
         const char * name,\
@@ -147,9 +187,9 @@
 \
     static kern_return_t\
     CreateWithOptions(\
-        OSObject * poolOwner,\
+        IOService * device,\
         const char * name,\
-        IOUserNetworkPacketBufferPoolOptions options,\
+        const IOUserNetworkPacketBufferPoolOptions * options,\
         IOUserNetworkPacketBufferPool ** pool);\
 \
     kern_return_t\
@@ -172,7 +212,7 @@
     /* _Impl methods */\
 \
     static kern_return_t\
-    CreateWithOptions_Call(IOUserNetworkPacketBufferPool_CreateWithOptions_Args);\
+    _Create_Call(IOUserNetworkPacketBufferPool__Create_Args);\
 \
     kern_return_t\
     GetPacketCount_Impl(IOUserNetworkPacketBufferPool_GetPacketCount_Args);\
@@ -196,10 +236,10 @@
         OSMetaClassBase * target,\
         _CopyPacketWithIndex_Handler func);\
 \
-    typedef kern_return_t (*CreateWithOptions_Handler)(IOUserNetworkPacketBufferPool_CreateWithOptions_Args);\
+    typedef kern_return_t (*_Create_Handler)(IOUserNetworkPacketBufferPool__Create_Args);\
     static kern_return_t\
-    CreateWithOptions_Invoke(const IORPC rpc,\
-        CreateWithOptions_Handler func);\
+    _Create_Invoke(const IORPC rpc,\
+        _Create_Handler func);\
 \
     typedef kern_return_t (*CopyMemoryDescriptor_Handler)(OSMetaClassBase * target, IOUserNetworkPacketBufferPool_CopyMemoryDescriptor_Args);\
     static kern_return_t\
@@ -233,7 +273,7 @@
     _CopyPacketWithIndex_Impl(IOUserNetworkPacketBufferPool__CopyPacketWithIndex_Args);\
 \
     static kern_return_t\
-    CreateWithOptions_Impl(IOUserNetworkPacketBufferPool_CreateWithOptions_Args);\
+    _Create_Impl(IOUserNetworkPacketBufferPool__Create_Args);\
 \
     kern_return_t\
     CopyMemoryDescriptor_Impl(IOUserNetworkPacketBufferPool_CopyMemoryDescriptor_Args);\
@@ -334,6 +374,6 @@
 #endif /* !__DOCUMENTATION__ */
 
 
-/* IOUserNetworkPacketBufferPool.iig:100- */
+/* IOUserNetworkPacketBufferPool.iig:140- */
 
 #endif /* ! _IOUSERNETWORKPACKETBUFFERPOOL_IIG */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.iig /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.iig
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.iig	2020-06-13 20:59:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.iig	2020-07-17 02:24:38.000000000 -0400
@@ -1,21 +1,42 @@
+/*
+ * Copyright (c) 2019-2020 Apple, Inc. All rights reserved.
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
 #ifndef _IOUSERNETWORKPACKETBUFFERPOOL_IIG
 #define _IOUSERNETWORKPACKETBUFFERPOOL_IIG
 
 #include <DriverKit/IOMemoryDescriptor.iig>
+#include <DriverKit/IODMACommand.iig>
 #include <NetworkingDriverKit/IOUserNetworkPacket.iig>
 
-struct IOUserNetworkPacketBufferPoolOptions {
-    uint32_t packetCount;
-    uint32_t bufferCount;
-    uint32_t bufferSize;
-    uint32_t maxBuffersPerPacket;
-    uint32_t memorySegmentSize;
-    uint32_t poolFlags;
-};
-
 /*! @enum PoolFlags
     @abstract Flags for PoolOptions::poolFlags.
-    @constant PoolFlagNonMonolithicMemorySegment The pool will be constucted with mutiple memory segments
+    @constant PoolFlagSingleMemorySegment The pool will be constucted with single memory segment of buffers.
+    @constant PoolFlagPersistentMemory The pool memory will be persistently wired.
 */
 enum IOUserNetworkPacketBufferPoolFlags {
     PoolFlagSingleMemorySegment = 0x00000002,
@@ -25,6 +46,17 @@
     PoolFlagMask = PoolFlagSingleMemorySegment | PoolFlagPersistentMemory | PoolFlagMapToDext | PoolFlagMapToDevice,
 };
 
+struct IOUserNetworkPacketBufferPoolOptions {
+    uint32_t packetCount;
+    uint32_t bufferCount;
+    uint32_t bufferSize;
+    uint32_t maxBuffersPerPacket;
+    uint32_t memorySegmentSize;
+    uint32_t poolFlags;
+    IODMACommandSpecification dmaSpecification;
+    uint32_t _resv[16];
+};
+
 /*!
 @iig implementation
 #if KERNEL
@@ -45,6 +77,7 @@
     virtual void
     free() override;
 
+    /** @deprectated, use CreateWithOptions instead */
     static kern_return_t
     Create(
         OSObject * poolOwner,
@@ -56,10 +89,10 @@
 
     static kern_return_t
     CreateWithOptions(
-        OSObject * poolOwner,
+        IOService * device,
         const char name[1024],
-        IOUserNetworkPacketBufferPoolOptions options,
-        IOUserNetworkPacketBufferPool ** pool) LOCAL;
+        const IOUserNetworkPacketBufferPoolOptions * options,
+        IOUserNetworkPacketBufferPool ** pool) LOCALONLY;
 
     virtual kern_return_t
     DeallocatePacket(
@@ -83,6 +116,13 @@
 
 class EXTENDS (IOUserNetworkPacketBufferPool) IOUserNetworkPacketBufferPoolPrivate
 {
+    static kern_return_t
+    _Create(
+        IOService * device,
+        const char name[1024],
+        const IOUserNetworkPacketBufferPoolOptions * options,
+        IOUserNetworkPacketBufferPool ** pool) LOCAL;
+
     virtual kern_return_t
     GetPacketWithState(
         const IOUserNetworkPacketState * state,
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.h	2020-06-13 21:01:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,6 +1,34 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserNetworkPacketQueue.iig */
+/* iig(DriverKit-106) generated from IOUserNetworkPacketQueue.iig */
+
+/* IOUserNetworkPacketQueue.iig:1-35 */
+/*
+ * Copyright (c) 2019-2020 Apple, Inc. All rights reserved.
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
 
-/* IOUserNetworkPacketQueue.iig:1-7 */
 #ifndef _IOUSERNETWORKPACKETQUEUE_IIG
 #define _IOUSERNETWORKPACKETQUEUE_IIG
 
@@ -8,7 +36,7 @@
 #include <NetworkingDriverKit/IOUserNetworkPacket.h>  /* .iig include */
 #include <DriverKit/IODataQueueDispatchSource.h>  /* .iig include */
 
-/* source class IOUserNetworkPacketQueue IOUserNetworkPacketQueue.iig:8-61 */
+/* source class IOUserNetworkPacketQueue IOUserNetworkPacketQueue.iig:36-89 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -66,7 +94,7 @@
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOUserNetworkPacketQueue IOUserNetworkPacketQueue.iig:8-61 */
+/* generated class IOUserNetworkPacketQueue IOUserNetworkPacketQueue.iig:36-89 */
 
 #define IOUserNetworkPacketQueue_SetEnable_ID            0x8c7770e11b5d2d74ULL
 #define IOUserNetworkPacketQueue_SetDataQueue_ID            0xc42e9c678d3ba3ebULL
@@ -250,6 +278,6 @@
 
 #endif /* !__DOCUMENTATION__ */
 
-/* IOUserNetworkPacketQueue.iig:63- */
+/* IOUserNetworkPacketQueue.iig:91- */
 
 #endif /* ! _IOUSERNETWORKPACKETQUEUE_IIG */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.iig /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.iig
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.iig	2020-06-13 20:59:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.iig	2020-07-17 02:24:44.000000000 -0400
@@ -1,3 +1,31 @@
+/*
+ * Copyright (c) 2019-2020 Apple, Inc. All rights reserved.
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
 #ifndef _IOUSERNETWORKPACKETQUEUE_IIG
 #define _IOUSERNETWORKPACKETQUEUE_IIG
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.h	2020-06-13 21:01:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.h	2020-07-17 02:24:44.000000000 -0400
@@ -1,6 +1,34 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserNetworkRxCompletionQueue.iig */
+/* iig(DriverKit-106) generated from IOUserNetworkRxCompletionQueue.iig */
+
+/* IOUserNetworkRxCompletionQueue.iig:1-35 */
+/*
+ * Copyright (c) 2019-2020 Apple, Inc. All rights reserved.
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
 
-/* IOUserNetworkRxCompletionQueue.iig:1-7 */
 #ifndef _IOUSERNETWORKRXCOMPLETIONQUEUE_IIG
 #define _IOUSERNETWORKRXCOMPLETIONQUEUE_IIG
 
@@ -8,7 +36,7 @@
 #include <NetworkingDriverKit/IOUserNetworkPacketBufferPool.h>  /* .iig include */
 #include <NetworkingDriverKit/IOUserNetworkPacketQueue.h>  /* .iig include */
 
-/* source class IOUserNetworkRxCompletionQueue IOUserNetworkRxCompletionQueue.iig:8-37 */
+/* source class IOUserNetworkRxCompletionQueue IOUserNetworkRxCompletionQueue.iig:36-65 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -41,7 +69,7 @@
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOUserNetworkRxCompletionQueue IOUserNetworkRxCompletionQueue.iig:8-37 */
+/* generated class IOUserNetworkRxCompletionQueue IOUserNetworkRxCompletionQueue.iig:36-65 */
 
 #define IOUserNetworkRxCompletionQueue_Create_ID            0xf8300e5138b8e424ULL
 
@@ -174,6 +202,6 @@
 
 #endif /* !__DOCUMENTATION__ */
 
-/* IOUserNetworkRxCompletionQueue.iig:39- */
+/* IOUserNetworkRxCompletionQueue.iig:67- */
 
 #endif /* ! _IOUSERNETWORKRXCOMPLETIONQUEUE_IIG */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.iig /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.iig
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.iig	2020-06-13 20:59:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.iig	2020-07-17 02:24:44.000000000 -0400
@@ -1,3 +1,31 @@
+/*
+ * Copyright (c) 2019-2020 Apple, Inc. All rights reserved.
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
 #ifndef _IOUSERNETWORKRXCOMPLETIONQUEUE_IIG
 #define _IOUSERNETWORKRXCOMPLETIONQUEUE_IIG
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.h	2020-06-06 05:42:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,6 +1,34 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserNetworkRxSubmissionQueue.iig */
+/* iig(DriverKit-106) generated from IOUserNetworkRxSubmissionQueue.iig */
+
+/* IOUserNetworkRxSubmissionQueue.iig:1-35 */
+/*
+ * Copyright (c) 2019-2020 Apple, Inc. All rights reserved.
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
 
-/* IOUserNetworkRxSubmissionQueue.iig:1-7 */
 #ifndef _IOUSERNETWORKRXSUBMISSIONQUEUE_IIG
 #define _IOUSERNETWORKRXSUBMISSIONQUEUE_IIG
 
@@ -8,7 +36,7 @@
 #include <NetworkingDriverKit/IOUserNetworkPacketBufferPool.h>  /* .iig include */
 #include <NetworkingDriverKit/IOUserNetworkPacketQueue.h>  /* .iig include */
 
-/* source class IOUserNetworkRxSubmissionQueue IOUserNetworkRxSubmissionQueue.iig:8-37 */
+/* source class IOUserNetworkRxSubmissionQueue IOUserNetworkRxSubmissionQueue.iig:36-65 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -41,7 +69,7 @@
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOUserNetworkRxSubmissionQueue IOUserNetworkRxSubmissionQueue.iig:8-37 */
+/* generated class IOUserNetworkRxSubmissionQueue IOUserNetworkRxSubmissionQueue.iig:36-65 */
 
 #define IOUserNetworkRxSubmissionQueue_Create_ID            0x9267f6a275193b57ULL
 
@@ -174,6 +202,6 @@
 
 #endif /* !__DOCUMENTATION__ */
 
-/* IOUserNetworkRxSubmissionQueue.iig:39- */
+/* IOUserNetworkRxSubmissionQueue.iig:67- */
 
 #endif /* ! _IOUSERNETWORKRXSUBMISSIONQUEUE_IIG */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.iig /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.iig
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.iig	2020-06-13 20:59:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.iig	2020-07-17 02:24:44.000000000 -0400
@@ -1,3 +1,31 @@
+/*
+ * Copyright (c) 2019-2020 Apple, Inc. All rights reserved.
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
 #ifndef _IOUSERNETWORKRXSUBMISSIONQUEUE_IIG
 #define _IOUSERNETWORKRXSUBMISSIONQUEUE_IIG
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.h	2020-06-13 21:01:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,6 +1,34 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserNetworkTxCompletionQueue.iig */
+/* iig(DriverKit-106) generated from IOUserNetworkTxCompletionQueue.iig */
+
+/* IOUserNetworkTxCompletionQueue.iig:1-35 */
+/*
+ * Copyright (c) 2019-2020 Apple, Inc. All rights reserved.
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
 
-/* IOUserNetworkTxCompletionQueue.iig:1-7 */
 #ifndef _IOUSERNETWORKTXCOMPLETIONQUEUE_IIG
 #define _IOUSERNETWORKTXCOMPLETIONQUEUE_IIG
 
@@ -8,7 +36,7 @@
 #include <NetworkingDriverKit/IOUserNetworkPacketBufferPool.h>  /* .iig include */
 #include <NetworkingDriverKit/IOUserNetworkPacketQueue.h>  /* .iig include */
 
-/* source class IOUserNetworkTxCompletionQueue IOUserNetworkTxCompletionQueue.iig:8-37 */
+/* source class IOUserNetworkTxCompletionQueue IOUserNetworkTxCompletionQueue.iig:36-65 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -41,7 +69,7 @@
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOUserNetworkTxCompletionQueue IOUserNetworkTxCompletionQueue.iig:8-37 */
+/* generated class IOUserNetworkTxCompletionQueue IOUserNetworkTxCompletionQueue.iig:36-65 */
 
 #define IOUserNetworkTxCompletionQueue_Create_ID            0xdc494f5b33a98185ULL
 
@@ -174,6 +202,6 @@
 
 #endif /* !__DOCUMENTATION__ */
 
-/* IOUserNetworkTxCompletionQueue.iig:39- */
+/* IOUserNetworkTxCompletionQueue.iig:67- */
 
 #endif /* ! _IOUSERNETWORKTXCOMPLETIONQUEUE_IIG */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.iig /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.iig
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.iig	2020-06-13 20:59:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.iig	2020-07-17 02:24:44.000000000 -0400
@@ -1,3 +1,31 @@
+/*
+ * Copyright (c) 2019-2020 Apple, Inc. All rights reserved.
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
 #ifndef _IOUSERNETWORKTXCOMPLETIONQUEUE_IIG
 #define _IOUSERNETWORKTXCOMPLETIONQUEUE_IIG
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.h	2020-06-06 05:42:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.h	2020-07-17 02:24:38.000000000 -0400
@@ -1,6 +1,34 @@
-/* iig(DriverKit-103.0.0.0.1) generated from IOUserNetworkTxSubmissionQueue.iig */
+/* iig(DriverKit-106) generated from IOUserNetworkTxSubmissionQueue.iig */
+
+/* IOUserNetworkTxSubmissionQueue.iig:1-35 */
+/*
+ * Copyright (c) 2019-2020 Apple, Inc. All rights reserved.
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
 
-/* IOUserNetworkTxSubmissionQueue.iig:1-7 */
 #ifndef _IOUSERNETWORKTXSUBMISSIONQUEUE_IIG
 #define _IOUSERNETWORKTXSUBMISSIONQUEUE_IIG
 
@@ -8,7 +36,7 @@
 #include <NetworkingDriverKit/IOUserNetworkPacketBufferPool.h>  /* .iig include */
 #include <NetworkingDriverKit/IOUserNetworkPacketQueue.h>  /* .iig include */
 
-/* source class IOUserNetworkTxSubmissionQueue IOUserNetworkTxSubmissionQueue.iig:8-37 */
+/* source class IOUserNetworkTxSubmissionQueue IOUserNetworkTxSubmissionQueue.iig:36-65 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -41,7 +69,7 @@
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOUserNetworkTxSubmissionQueue IOUserNetworkTxSubmissionQueue.iig:8-37 */
+/* generated class IOUserNetworkTxSubmissionQueue IOUserNetworkTxSubmissionQueue.iig:36-65 */
 
 #define IOUserNetworkTxSubmissionQueue_Create_ID            0xc2859ee3e17376d3ULL
 
@@ -174,6 +202,6 @@
 
 #endif /* !__DOCUMENTATION__ */
 
-/* IOUserNetworkTxSubmissionQueue.iig:39- */
+/* IOUserNetworkTxSubmissionQueue.iig:67- */
 
 #endif /* ! _IOUSERNETWORKTXSUBMISSIONQUEUE_IIG */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.iig /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.iig
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.iig	2020-06-13 20:59:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.iig	2020-07-17 02:24:44.000000000 -0400
@@ -1,3 +1,31 @@
+/*
+ * Copyright (c) 2019-2020 Apple, Inc. All rights reserved.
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
 #ifndef _IOUSERNETWORKTXSUBMISSIONQUEUE_IIG
 #define _IOUSERNETWORKTXSUBMISSIONQUEUE_IIG
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTypes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTypes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTypes.h	2020-06-06 05:42:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTypes.h	2020-07-17 02:24:44.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2019 Apple, Inc. All rights reserved.
+ * Copyright (c) 2019-2020 Apple, Inc. All rights reserved.
  *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
  * 
@@ -25,6 +25,7 @@
  * 
  * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
  */
+
 #ifndef _IOUSERNETWORKTYPES_H
 #define _IOUSERNETWORKTYPES_H
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/NetworkingDriverKit.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/NetworkingDriverKit.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/NetworkingDriverKit.h	2020-06-13 21:01:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/NetworkingDriverKit.h	2020-07-17 02:24:44.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2019 Apple, Inc. All rights reserved.
+ * Copyright (c) 2019-2020 Apple, Inc. All rights reserved.
  *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
  *
@@ -25,6 +25,7 @@
  *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
  */
+
 #ifndef _NETWORKINGDRIVERKIT_H
 #define _NETWORKINGDRIVERKIT_H
 

```