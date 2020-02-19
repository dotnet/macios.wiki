#NetworkingDriverKit.framework

``` diff
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.h	2020-01-28 02:13:56.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.h	2020-02-10 01:10:23.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IOUserNetworkEthernet.iig */
+/* iig(DriverKit-73.100.4) generated from IOUserNetworkEthernet.iig */
 
 /* IOUserNetworkEthernet.iig:1-14 */
 #ifndef _IOUSERNETWORKETHERNET_IIG
@@ -15,7 +15,7 @@
 
 struct _IOUserNetworkEthernetInterfaceDescriptor;
 
-/* source class IOUserNetworkEthernet IOUserNetworkEthernet.iig:15-91 */
+/* source class IOUserNetworkEthernet IOUserNetworkEthernet.iig:15-97 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -90,12 +90,18 @@
 
     virtual kern_return_t
     SetWakeOnMagicPacketEnable(bool enable) = 0;
+
+    virtual kern_return_t
+    SetMTU( uint32_t mtu ) LOCAL = 0;
+
+    virtual kern_return_t
+    GetMaxTransferUnit( uint32_t *mtu ) LOCAL = 0;
 };
 
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOUserNetworkEthernet IOUserNetworkEthernet.iig:15-91 */
+/* generated class IOUserNetworkEthernet IOUserNetworkEthernet.iig:15-97 */
 
 #define IOUserNetworkEthernet__DataAvailable_ID            0xf1fe93bc0f089f02ULL
 #define IOUserNetworkEthernet__ReportAvailableMediaTypes_ID            0xb48b4ba3f53fbc2aULL
@@ -110,6 +116,8 @@
 #define IOUserNetworkEthernet_SetAllMulticastModeEnable_ID            0xe042a87972611225ULL
 #define IOUserNetworkEthernet_SelectMediaType_ID            0xc3e63ac546ebd1feULL
 #define IOUserNetworkEthernet_SetWakeOnMagicPacketEnable_ID            0xb23ee0228705fb95ULL
+#define IOUserNetworkEthernet_SetMTU_ID            0xed7ce2ca0df8ed0eULL
+#define IOUserNetworkEthernet_GetMaxTransferUnit_ID            0xa49568f23ee8efd5ULL
 
 #define IOUserNetworkEthernet__DataAvailable_Args \
         OSAction * action
@@ -161,6 +169,12 @@
 #define IOUserNetworkEthernet_SetWakeOnMagicPacketEnable_Args \
         bool enable
 
+#define IOUserNetworkEthernet_SetMTU_Args \
+        uint32_t mtu
+
+#define IOUserNetworkEthernet_GetMaxTransferUnit_Args \
+        uint32_t * mtu
+
 #define IOUserNetworkEthernet_Methods \
 \
 public:\
@@ -261,6 +275,16 @@
         bool enable,\
         OSDispatchMethod supermethod = NULL);\
 \
+    kern_return_t\
+    SetMTU(\
+        uint32_t mtu,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
+    GetMaxTransferUnit(\
+        uint32_t * mtu,\
+        OSDispatchMethod supermethod = NULL);\
+\
 \
 protected:\
     /* _Impl methods */\
@@ -344,6 +368,18 @@
         OSMetaClassBase * target,\
         SetWakeOnMagicPacketEnable_Handler func);\
 \
+    typedef kern_return_t (*SetMTU_Handler)(OSMetaClassBase * target, IOUserNetworkEthernet_SetMTU_Args);\
+    static kern_return_t\
+    SetMTU_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        SetMTU_Handler func);\
+\
+    typedef kern_return_t (*GetMaxTransferUnit_Handler)(OSMetaClassBase * target, IOUserNetworkEthernet_GetMaxTransferUnit_Args);\
+    static kern_return_t\
+    GetMaxTransferUnit_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        GetMaxTransferUnit_Handler func);\
+\
 
 
 #define IOUserNetworkEthernet_KernelMethods \
@@ -462,7 +498,7 @@
 #endif /* !__DOCUMENTATION__ */
 
 
-/* IOUserNetworkEthernet.iig:116- */
+/* IOUserNetworkEthernet.iig:122- */
 
 enum {
     kIOUserNetworkFeatureFlagWOMP = 0x01,
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.iig /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.iig
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.iig	2020-01-28 02:13:35.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkEthernet.iig	2020-02-10 01:09:57.000000000 -0500
@@ -89,6 +89,12 @@
 
     virtual kern_return_t
     SetWakeOnMagicPacketEnable(bool enable) = 0;
+
+    virtual kern_return_t
+    SetMTU( uint32_t mtu ) LOCAL = 0;
+
+    virtual kern_return_t
+    GetMaxTransferUnit( uint32_t *mtu ) LOCAL = 0;
 };
 
 class EXTENDS (IOUserNetworkEthernet) IOUserNetworkEthernetPrivate
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.h	2020-01-28 02:13:56.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacket.h	2020-02-10 01:10:24.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IOUserNetworkPacket.iig */
+/* iig(DriverKit-73.100.4) generated from IOUserNetworkPacket.iig */
 
 /* IOUserNetworkPacket.iig:1-26 */
 #ifndef _IOUSERNETWORKPACKET_IIG
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.h	2020-01-25 21:11:55.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketBufferPool.h	2020-02-10 01:10:24.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IOUserNetworkPacketBufferPool.iig */
+/* iig(DriverKit-73.100.4) generated from IOUserNetworkPacketBufferPool.iig */
 
 /* IOUserNetworkPacketBufferPool.iig:1-6 */
 #ifndef _IOUSERNETWORKPACKETBUFFERPOOL_IIG
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.h	2020-01-25 21:11:55.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkPacketQueue.h	2020-02-10 01:10:24.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IOUserNetworkPacketQueue.iig */
+/* iig(DriverKit-73.100.4) generated from IOUserNetworkPacketQueue.iig */
 
 /* IOUserNetworkPacketQueue.iig:1-7 */
 #ifndef _IOUSERNETWORKPACKETQUEUE_IIG
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.h	2020-01-28 02:13:56.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxCompletionQueue.h	2020-02-10 01:10:24.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IOUserNetworkRxCompletionQueue.iig */
+/* iig(DriverKit-73.100.4) generated from IOUserNetworkRxCompletionQueue.iig */
 
 /* IOUserNetworkRxCompletionQueue.iig:1-7 */
 #ifndef _IOUSERNETWORKRXCOMPLETIONQUEUE_IIG
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.h	2020-01-28 02:13:56.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkRxSubmissionQueue.h	2020-02-12 03:05:05.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IOUserNetworkRxSubmissionQueue.iig */
+/* iig(DriverKit-73.100.4) generated from IOUserNetworkRxSubmissionQueue.iig */
 
 /* IOUserNetworkRxSubmissionQueue.iig:1-7 */
 #ifndef _IOUSERNETWORKRXSUBMISSIONQUEUE_IIG
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.h	2020-01-28 02:13:57.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxCompletionQueue.h	2020-02-12 03:05:05.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IOUserNetworkTxCompletionQueue.iig */
+/* iig(DriverKit-73.100.4) generated from IOUserNetworkTxCompletionQueue.iig */
 
 /* IOUserNetworkTxCompletionQueue.iig:1-7 */
 #ifndef _IOUSERNETWORKTXCOMPLETIONQUEUE_IIG
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.h	2020-01-25 21:11:55.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetworkingDriverKit.framework/Headers/IOUserNetworkTxSubmissionQueue.h	2020-02-10 01:10:24.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IOUserNetworkTxSubmissionQueue.iig */
+/* iig(DriverKit-73.100.4) generated from IOUserNetworkTxSubmissionQueue.iig */
 
 /* IOUserNetworkTxSubmissionQueue.iig:1-7 */
 #ifndef _IOUSERNETWORKTXSUBMISSIONQUEUE_IIG

```