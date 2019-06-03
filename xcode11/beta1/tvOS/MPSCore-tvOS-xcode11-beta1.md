#MPSCore.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCommandBuffer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCommandBuffer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCommandBuffer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCommandBuffer.h	2019-06-01 16:49:33.000000000 -0400
@@ -0,0 +1,242 @@
+//
+//  MPSCommandBuffer.h
+//  MPSCore
+//
+//  Created by Ian Ollmann on 4/15/19.
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#ifndef MPSCommandBuffer_h
+#define MPSCommandBuffer_h
+
+#include <MPSCore/MPSCoreTypes.h>
+
+#ifdef __cplusplus
+    extern "C" {
+#endif
+
+/*!
+ *  @class      MPSPredicate
+ *  @dependency This depends on Metal.framework
+ *  @abstract   A MPSPredicate can be used to run MPS kernels subject to a predicate.
+ *  @discussion The MPSPredicate defines a way to refrain running a kernel on the GPU
+ *              based on values computed on the GPU. That way one can build control flow operations
+ *              that do the decisions on the GPU side mitigating the need to synchronize CPU and GPU
+ *              execution. The predicate is used with the version of encode calls that take
+ *              a object of type @ref MPSKernelEncodeOptions as a parameter (@see MPSCNNKernel for example).
+ *              The code associated with the kernel's encode call is executed on the GPU if and only if
+ *              the predicate is considered to be true.
+ *              NOTE: It is advisable to release MPSPredicate objects promptly as they take a reference
+ *              to a MTLBuffer object and therefore can keep the memory allocated for long periods of time.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSPredicate :  NSObject
+
+/*! @property predicateBuffer
+ *  @abstract The buffer that is used as the predicate
+ */
+@property (readonly, retain, nonatomic, nonnull)  id <MTLBuffer> predicateBuffer;
+
+/*! @property   predicateOffset
+ *  @abstract   Location of the predicate in bytes, must be multiple of four.
+ *  @discussion If the uint32_t value stored at this location in @ref predicateBuffer is other than zero,
+ *              then the predicate is considered to be true and the code is executed on the GPU.
+ *              With this property a single MPSPredicate object can be used with multiple different predication
+ *              operations.
+ *              Default = 0;
+ */
+@property (readonly, nonatomic) NSUInteger predicateOffset;
+
+/*!
+ *  @abstract   Initializes a MPSPredicate object with a buffer and given offset.
+ *  @param      buffer      The buffer to use as a predicate.
+ *  @param      offset      Byteoffset to the predicate buffer where the predicate is stored.
+ *  @result     A pointer to the newly initialized MPSPredicate object.
+ */
++(__nonnull instancetype) predicateWithBuffer: (nonnull id <MTLBuffer>)buffer
+                                       offset: (NSUInteger) offset;
+
+/*!
+ *  @abstract   Initializes a MPSPredicate object with a buffer and given offset.
+ *  @param      buffer      The buffer to use as a predicate.
+ *  @param      offset      Byteoffset to the predicate buffer where the predicate is stored.
+ *  @result     A pointer to the newly initialized MPSPredicate object.
+ */
+-(nonnull instancetype)  initWithBuffer: (nonnull id <MTLBuffer>)buffer
+                                 offset: (NSUInteger) offset
+NS_DESIGNATED_INITIALIZER;
+
+/*!
+ *  @abstract   Initializes a MPSPredicate object for a given device.
+ *  @discussion NOTE: The metal buffer used by the resulting MPSPredicate object may be
+ *              shared among many MPSPredicate objects and therefore care must be used when
+ *              writing to this buffer: writing to any other location in this buffer than the
+ *              four bytes at the offset @ref predicateOffset results in undefined behavior.
+ *
+ *  @param      device      The device the predicate is used with
+ *  @result     A pointer to the newly initialized MPSPredicate object.
+ */
+-(nonnull instancetype)  initWithDevice: (nonnull id <MTLDevice>)device
+NS_DESIGNATED_INITIALIZER;
+
+@end /* MPSPredicate */
+
+#pragma mark MPSPredicate
+@protocol MPSHeapProvider <NSObject>
+@required
+
+/*! @abstract   Return a heap of the size indicated
+ *  @discussion The heap may be larger than requested. 
+ *              id <MTLDevice> implements this method.
+ *  @param      descriptor    A descriptor for the new heap
+ *  @return     A new heap of size at least descriptor.size.  If nil is returned, MPS
+ *              will use the MPS internal heap cache instead to satisfy the allocation. */
+-(nullable id <MTLHeap>) newHeapWithDescriptor: (MTLHeapDescriptor * __nonnull) descriptor;
+        
+@optional
+/*! @abstract   Retire a heap
+ *  @discussion When MPS is done with the heap, this is called to return the heap to the heap provider
+ *              MPS will release the heap after this is called.
+ *  @param      heap                The heap to be retired
+ *  @param      seconds          A hint for how long to cache the heap before retiring it.  See MPSSetHeapCacheDuration(). */
+-(void) retireHeap: (nonnull id <MTLHeap>) heap
+        cacheDelay: (double) seconds;
+        
+@end /* MPSHeapProvider */
+
+
+
+
+/*!
+ *  @class      MPSCommandBuffer
+ *  @dependency This depends on Metal.framework
+ *  @abstract   A MPSCommandBuffer object is used to wrap an existing command buffer with MPS specific options.
+ *  @discussion A MPS kernel typically operates between a fixed set of inputs and outputs.
+ *              The MPSCommandBuffer class provides a way to add further encode-time parameters
+ *              to the encode call using the command buffer. Currently the only parameter included in the
+ *              MPSCommandBuffer that all MPS kernels support is the the predicate option,
+ *              which can be used to pre-empt the kernel from the GPU side.
+ *              NOTE: the options that contain metal resources will be referenced by this object and
+ *              therefore it is advisable to make the lifetime of this object as short as possible as is the
+ *              case for all command buffers.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSCommandBuffer : NSObject <MTLCommandBuffer>
+
+/*! @property   commandBuffer
+ *  @abstract   The Metal Command Buffer that was used to initialize this object.
+ */
+@property (readonly, retain, nonatomic, nonnull)  id <MTLCommandBuffer> commandBuffer;
+
+/*! @property   rootCommandBuffer
+ *  @abstract   The base MTLCommandBuffer underlying the MPSCommandBuffer
+ *  @discussion MPSCommandBuffers may wrap other MPSCommandBuffers, in the process
+ *              creating what is in effect a stack of predicate objects that may be
+ *              pushed or popped by making new MPSCommandBuffers or by calling -commandBuffer.
+ *              In some circumstances, it is preferable to use the root command buffer,
+ *              particularly when trying to identify the command buffer that will be commited
+ *              by -commitAndContinue. */
+@property (readonly, retain, nonatomic, nonnull) id <MTLCommandBuffer> rootCommandBuffer;
+
+
+/*! @property   predicate
+ *  @abstract   A GPU predicate object. Default: nil.
+ */
+@property (readwrite, retain, nonatomic, nullable)  MPSPredicate * predicate;
+
+/*! @property   heapProvider
+ *  @abstract   A application supplied object to allocate MTLHeaps for MPS
+ *  @discussion By default this is nil, which will use MPS' device level global heap cache to
+ *              allocate the heaps. This is a reasonable choice. However, it may be inefficient
+ *              if you are keeping your own MTLHeap, since there will be two pessimistically
+ *              sized free stores which may be larger than is strictly necessary, and of course
+ *              fragmentation across multiple heaps. In such cases, the problem may be solved
+ *              either by using MPS' automatically managed heap (simple) or having MPS use
+ *              your heap. The heapProvider allows you to implement the second case.  To use
+ *              the MPS heap, simply make temporary MPSImages, vectors and matrices.
+ *
+ *              If multiple MPSCommandBuffers reference the same MTLCommandBuffer, changing
+ *              the heapProvider on one will change the heap provider for all of them. */
+@property (readwrite, retain, nonatomic, nullable) id <MPSHeapProvider> heapProvider;
+
+/*!
+ *  @abstract   Initializes a MPSCommandBuffer object with given MTLCommandBuffer.
+ *  @result     A pointer to the newly initialized MPSCommandBuffer object.
+ */
++(__nonnull instancetype) commandBufferWithCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer;
+
+/*!
+ *  @abstract   Initializes a MPSCommandBuffer object from a given command queue.
+ *  @result     A pointer to the newly initialized MPSCommandBuffer object.
+ */
++(__nonnull instancetype) commandBufferFromCommandQueue: (nonnull id <MTLCommandQueue>) commandQueue;
+
+
+/*!
+ *  @abstract   Initializes an empty MPSCommandBuffer object with given MTLCommandBuffer.
+ *  @result     A pointer to the newly initialized MPSCommandBuffer object.
+ */
+-(nonnull instancetype) initWithCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+NS_DESIGNATED_INITIALIZER;
+
+/*
+ * Use initWithCommandBuffer: instead
+ */
+-(nonnull instancetype) init NS_UNAVAILABLE;
+
+/*!     @abstract   Commit work encoded so far and continue with a new underlying command buffer
+ *      @discussion This method commits the underlying root MTLCommandBuffer, and makes
+ *                  a new one on the same command queue. The MPS heap is moved forward
+ *                  to the new command buffer such that temporary objects used by
+ *                  the previous command buffer can be still be used with the new one.
+ *
+ *                  This provides a way to move work already encoded into consideration
+ *                  by the Metal back end sooner. For large workloads, e.g. a neural networking graph
+ *                  periodically calling -commitAndContinue may allow you to improve CPU / GPU parallelism
+ *                  without the substantial memory increases associated with double buffering.
+ *                  It will also help decrease overall latency.
+ *
+ *                  Any Metal schedule or completion callbacks previously attached to this
+ *                  object will remain attached to the old command buffer and
+ *                  will fire as expected as the old command buffer is scheduled and
+ *                  completes. If your application is relying on such callbacks to coordinate
+ *                  retain / release of important objects that are needed for work encoded after
+ *                  -commitAndContinue, your application should retain these objects before
+ *                  calling commitAndContinue, and attach new release callbacks to this
+ *                  object with a new completion handler so that they persist through the
+ *                  lifetime of the new underlying command buffer. You may do this, for example
+ *                  by adding the objects to a mutable array before calling -commitAndContinue, then
+ *                  release the mutable array in a new completion callback added after -commitAndContinue.
+ *
+ *                  Because -commitAndContinue commits the old command buffer then switches to a new one,
+ *                  some aspects of command buffer completion may surprise unwary developers. For example,
+ *                  -waitUntilCompleted called immediately after -commitAndContinue asks Metal to wait for
+ *                  the new command buffer to finish, not the old one. Since the new command buffer presumably
+ *                  hasn't been committed yet, it is formally a deadlock, resources may leak and Metal may
+ *                  complain. Your application should ether call -commit before -waitUntilCompleted, or
+ *                  capture the -rootCommandBuffer from before the call to -commitAndContinue and wait
+ *                  on that.  Similarly, your application should be sure to use the appropriate command buffer
+ *                  when querying the [MTLCommandBuffer status] property.
+ *
+ *                  If the underlying MTLCommandBuffer also implements -commitAndContinue, then the message
+ *                  will be forwarded to that object instead. In this way, underlying predicate objects and
+ *                  other state will be preserved.
+ */
+-(void) commitAndContinue;
+
+/*! @abstract   Prefetch heap into the MPS command buffer heap cache.
+ *  @discussion If there is not sufficient free storage in the MPS heap for the command buffer for allocations of total size size,
+ *              pre-warm the MPS heap with a new MTLHeap allocation of sufficient size.  If this size turns out to be too small
+ *              MPS may ask for more heaps later to cover additional allocations. If heapProvider is not nil, the heapProvider
+ *              will be used.
+ *  @param      size        The minimum size of the free store needed */
+-(void) prefetchHeapForWorkloadSize: (size_t) size;
+
+@end /* MPSCommandBuffer */
+
+
+#ifdef __cplusplus
+    }   // extern "C"
+#endif
+
+#endif /* MPSCommandBuffer_h */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCore.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCore.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCore.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCore.h	2019-06-02 01:37:56.000000000 -0400
@@ -14,8 +14,10 @@
 #import <MPSCore/MPSCoreTypes.h>
 #import <MPSCore/MPSImage.h>
 #import <MPSCore/MPSKernel.h>
+#import <MPSCore/MPSMatrix.h>
 #import <MPSCore/MPSState.h>
 #import <MPSCore/MPSKernelTypes.h>
 #import <MPSCore/MPSKeyedUnarchiver.h>
+#import <MPSCore/MPSNDArray.h>
 
 #endif /* MPSCore_h */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h	2018-10-19 17:06:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCoreTypes.h	2019-06-01 16:44:13.000000000 -0400
@@ -31,6 +31,7 @@
 #if defined(DOXYGEN)
 #   define  MPS_HIDE_AVAILABILITY 1
 #endif
+
     
 /*
  *  Macros to describe MPS functionality availability by operating system revision.
@@ -41,12 +42,14 @@
 #    define MPS_CLASS_AVAILABLE_STARTING(...)
 #    define MPS_AVAILABLE_STARTING(...)
 #    define MPS_AVAILABLE_STARTING_BUT_DEPRECATED(...)
+#    define MPS_UNAVAILABLE(...)
 #else
 #    define MPS_ENUM_AVAILABLE_STARTING(...)                    __API_AVAILABLE(__VA_ARGS__)
 #    define MPS_ENUM_AVAILABLE_STARTING_BUT_DEPRECATED(...)     __API_DEPRECATED_WITH_REPLACEMENT(__VA_ARGS__)
 #    define MPS_CLASS_AVAILABLE_STARTING(...)                   __API_AVAILABLE(__VA_ARGS__)
 #    define MPS_AVAILABLE_STARTING(...)                         __API_AVAILABLE(__VA_ARGS__)
 #    define MPS_AVAILABLE_STARTING_BUT_DEPRECATED(...)          __API_DEPRECATED_WITH_REPLACEMENT(__VA_ARGS__)
+#    define MPS_UNAVAILABLE(...)                                __API_UNAVAILABLE(__VA_ARGS__)
 #endif
     
 /*
@@ -61,6 +64,7 @@
 #else
 #   define  MPS_SWIFT_NAME(_name)
 #endif
+
     
 /*! @enum       MPSKernelOptions
  *  @memberof   MPSKernel
@@ -73,7 +77,7 @@
 #endif
 {
     /*! Use default options */
-    MPSKernelOptionsNone                         MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0)) MPS_SWIFT_NAME(none) = 0U,
+    MPSKernelOptionsNone                         MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0)) MPS_SWIFT_NAME(none) = 0U,
     
     /*! Most MPS functions will sanity check their arguments. This has a small but
      *  non-zero CPU cost. Setting the MPSKernelOptionsSkipAPIValidation will skip these checks.
@@ -82,7 +86,7 @@
      *  if the requested operation can not be completed for some reason. Most error states
      *  will be passed through to Metal which may do nothing or abort the program if Metal
      *  API validation is turned on. */
-    MPSKernelOptionsSkipAPIValidation            MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))  = 1U << 0,
+    MPSKernelOptionsSkipAPIValidation            MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))  = 1U << 0,
     
     /*! When possible, MPSKernels use a higher precision data representation internally than
      *  the destination storage format to avoid excessive accumulation of computational
@@ -92,7 +96,7 @@
      *  internally when it feels that a less precise result would yield better performance.
      *  The expected performance win is often small, perhaps 0-20%. When enabled, the
      *  precision of the result may vary by hardware and operating system. */
-    MPSKernelOptionsAllowReducedPrecision        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))  = 1U << 1,
+    MPSKernelOptionsAllowReducedPrecision        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))  = 1U << 1,
     
     /*! Some MPSKernels may automatically split up the work internally into multiple tiles.
      *  This improves performance on larger textures and reduces the amount of memory needed by
@@ -101,12 +105,12 @@
      *  one another causing MPS to subdivide your tiles for its own use inefficiently. Pass
      *  MPSKernelOptionsDisableInternalTiling to force MPS to process your data tile as a
      *  single chunk.   */
-    MPSKernelOptionsDisableInternalTiling        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0)) = 1U << 2,
+    MPSKernelOptionsDisableInternalTiling        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = 1U << 2,
     
     /*! Enabling this bit will cause various -encode... methods to call MTLCommandEncoder
      *  push/popDebugGroup.  The debug string will be drawn from MPSKernel.label, if any
      *  or the name of the class otherwise. */
-    MPSKernelOptionsInsertDebugGroups            MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0)) = 1U << 3,
+    MPSKernelOptionsInsertDebugGroups            MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = 1U << 3,
 
     /*! Some parts of MPS can provide debug commentary and tuning advice when run.
      *  Setting this bit to 1 will cause the commentary to be emitted to stderr. Otherwise,
@@ -117,7 +121,7 @@
      *  @code
      *    llvm>  po  <MPS object pointer>
      *  @endcode */
-    MPSKernelOptionsVerbose                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0)) = 1U << 4,
+    MPSKernelOptionsVerbose                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) = 1U << 4,
     
 };
     
@@ -133,22 +137,22 @@
 {
     /*! Out of bound pixels are (0,0,0,1) for image with pixel format without alpha channel
      *  and (0,0,0,0) for image with pixel format that has an alpha channel */
-    MPSImageEdgeModeZero                MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(9.0), tvos(9.0)) MPS_SWIFT_NAME(zero)  = 0,
+    MPSImageEdgeModeZero                MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0)) MPS_SWIFT_NAME(zero)  = 0,
     
     /*! Out of bound pixels are clamped to nearest edge pixel */
-    MPSImageEdgeModeClamp               MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(9.0), tvos(9.0))  = 1,
+    MPSImageEdgeModeClamp               MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))  = 1,
 
     /*! Out of bound pixels are mirrored wrt. the nearest edge pixel center - ie. the edge of the image is not repeated.
      *  NOTE: The only filter that currently supports this mode is @ref MPSNNPad - using this with other filters results in undefined behavior. */
-    MPSImageEdgeModeMirror              MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1)),
+    MPSImageEdgeModeMirror              MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1)),
 
     /*! Out of bound pixels are mirrored wrt. the nearest edge pixel nearest border - ie. the edge of the image is repeated.
      *  NOTE: The only filter that currently supports this mode is @ref MPSNNPad - using this with other filters results in undefined behavior. */
-    MPSImageEdgeModeMirrorWithEdge      MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1)),
+    MPSImageEdgeModeMirrorWithEdge      MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1)),
 
     /*! Out of bound pixels are filled with a constant value defined by the filter.
      *  NOTE: The only filter that currently supports this mode is @ref MPSNNPad - using this with other filters results in undefined behavior. */
-    MPSImageEdgeModeConstant            MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1)),
+    MPSImageEdgeModeConstant            MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1)),
 }
 #if defined(DOXYGEN)
     MPSImageEdgeMode
@@ -175,23 +179,25 @@
 {
     /*! No format. This can mean  according to context invalid format or any format.  In the
         latter case, it is an invitation to MPS to pick a format. */
-    MPSImageFeatureChannelFormatNone        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), tvos(10.0)) MPS_SWIFT_NAME(none)  = 0,
+    MPSImageFeatureChannelFormatNone        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) MPS_SWIFT_NAME(none)  = 0,
     
     /*! uint8_t with value [0,255] encoding [0,1.0] */
-    MPSImageFeatureChannelFormatUnorm8      MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), tvos(10.0))   = 1,
+    MPSImageFeatureChannelFormatUnorm8      MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))   = 1,
     
     /*! uint16_t with value [0,65535] encoding [0,1.0] */
-    MPSImageFeatureChannelFormatUnorm16     MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), tvos(10.0))  = 2,
+    MPSImageFeatureChannelFormatUnorm16     MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))  = 2,
     
     /*! IEEE-754 16-bit floating-point value. "half precision" Representable normal range is +-[2**-14, 65504], 0, Infinity, NaN. 11 bits of precision + exponent. */
-    MPSImageFeatureChannelFormatFloat16     MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), tvos(10.0))  = 3,
+    MPSImageFeatureChannelFormatFloat16     MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))  = 3,
     
     /*! IEEE-754 32-bit floating-point value.  "single precision" (standard float type in C) 24 bits of precision + exponent */
-    MPSImageFeatureChannelFormatFloat32     MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), tvos(10.0))  = 4,
-    
+    MPSImageFeatureChannelFormatFloat32     MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))  = 4,
     
+    /*! Reserved for later expansion*/
+    MPSImageFeatureChannelFormat_reserved0  MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))  = 5,
+
     /* Always last */
-    MPSImageFeatureChannelFormatCount        MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+    MPSImageFeatureChannelFormatCount        MPS_ENUM_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 }
 #if defined(DOXYGEN)
     MPSImageFeatureChannelFormat
@@ -223,33 +229,65 @@
     typedef NS_ENUM(uint32_t, MPSDataType)
 #endif
 {
-    MPSDataTypeInvalid MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0)) MPS_SWIFT_NAME(invalid) = 0,
+    MPSDataTypeInvalid MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) MPS_SWIFT_NAME(invalid) = 0,
     
-    MPSDataTypeFloatBit MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0)) = 0x10000000,
-    MPSDataTypeFloat32  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0)) = MPSDataTypeFloatBit | 32,
-    MPSDataTypeFloat16  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0)) = MPSDataTypeFloatBit | 16,
+    MPSDataTypeFloatBit MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = 0x10000000,
+    MPSDataTypeFloat32  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = MPSDataTypeFloatBit | 32,
+    MPSDataTypeFloat16  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) = MPSDataTypeFloatBit | 16,
     
     // signed integers
-    MPSDataTypeSignedBit MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0)) = 0x20000000,
+    MPSDataTypeSignedBit MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = 0x20000000,
     MPSDataTypeIntBit DEPRECATED_ATTRIBUTE = MPSDataTypeSignedBit,
-    MPSDataTypeInt8   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))   = MPSDataTypeSignedBit | 8,
-    MPSDataTypeInt16  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))   = MPSDataTypeSignedBit | 16,
+    MPSDataTypeInt8   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))   = MPSDataTypeSignedBit | 8,
+    MPSDataTypeInt16  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))   = MPSDataTypeSignedBit | 16,
+    MPSDataTypeInt32  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))   = MPSDataTypeSignedBit | 32,
 
     // unsigned integers. Range: [0, UTYPE_MAX]
-    MPSDataTypeUInt8   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))   = 8,
-    MPSDataTypeUInt16  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))   = 16,
-    MPSDataTypeUInt32  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))   = 32,
+    MPSDataTypeUInt8   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))   = 8,
+    MPSDataTypeUInt16  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))   = 16,
+    MPSDataTypeUInt32  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))   = 32,
 
     // unsigned normalized  (see for example Metal's unorm8 and unorm16 pixel formats). Range: [0, 1.0]
-    MPSDataTypeNormalizedBit MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))   = 0x40000000,
-    MPSDataTypeUnorm1   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0)) = MPSDataTypeNormalizedBit | 1,
-    MPSDataTypeUnorm8   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0)) = MPSDataTypeNormalizedBit | 8,
+    MPSDataTypeNormalizedBit MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))   = 0x40000000,
+    MPSDataTypeUnorm1   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) = MPSDataTypeNormalizedBit | 1,
+    MPSDataTypeUnorm8   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) = MPSDataTypeNormalizedBit | 8,
 }
 #if defined(DOXYGEN)
     MPSDataType
 #endif
     ;
 
+/*! @enum       MPSAliasingStrategy
+ *  @discussion  A description of whether slices,transposes and other views should alias their underlying content or be copied into new storage.
+ *
+ *  @constant   MPSAliasingStrategyDefault              View should alias if possible, otherwise make a copy. In the latter case if the allocation fails, nil will be returned.
+ *  @constant   MPSAliasingStrategyShallAlias           View must alias. If it can not, nil is returned.
+ *  @constant   MPSAliasingStrategyShallNotAlias        Always make a copy. If there isn't enough memory available the allocation may fail and nil will be returned.
+ *  @constant   MPSAliasingStrategyPreferTemporaryMemory If the view doesn't alias the old object, use temporary for it. If they do alias, the same type of memory must be used.
+ *  @constant   MPSAliasingStrategyPreferNonTemporaryMemory If the view doesn't alias the old object, use non-temporary for it. If they do alias, the same type of memory must be used.
+ */
+#if defined(DOXYGEN)
+    typedef enum MPSAliasingStrategy
+#else
+    typedef NS_OPTIONS(NSUInteger, MPSAliasingStrategy)
+#endif
+    {
+        MPSAliasingStrategyDefault  MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) MPS_SWIFT_NAME( Default ) = 0,
+
+        /* should new object alias the old one? */
+        MPSAliasingStrategyDontCare = MPSAliasingStrategyDefault,
+        MPSAliasingStrategyShallAlias MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) = 1UL << 0,
+        MPSAliasingStrategyShallNotAlias MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) = 1UL << 1,
+        MPSAliasingStrategyAliasingReserved = MPSAliasingStrategyShallAlias | MPSAliasingStrategyShallNotAlias,
+
+        /* If they don't alias, should new object use temporary memory or not? */
+        MPSAliasingStrategyPreferTemporaryMemory MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) = 1UL << 2,                                ///< The view must alias the original.  Typical usage for views used for destination slicing.
+        MPSAliasingStrategyPreferNonTemporaryMemory MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) = 1UL << 3,                                ///< The view must alias the original.  Typical usage for views used for destination slicing.
+    }
+#if defined(DOXYGEN)
+    MPSAliasingStrategy
+#endif
+;
 
 /*!
  *  @struct     MPSOffset
@@ -286,6 +324,16 @@
     double  height;     /**< The height of the region   */
     double  depth;      /**< The depth of the region    */
 }MPSSize;
+    
+/*! @struct MPSDimensionSize
+ *  @memberof MPSNDArray
+ *  @abstract Describes a sub-region of an array dimension   */
+ typedef struct MPSDimensionSlice
+ {
+     NSUInteger        start;        /**< the position of the first element in the slice */
+     NSUInteger        length;        /**< the number of elements in the slice. */
+ }MPSDimensionSlice;
+
 
 /*!
  *  @struct     MPSRegion
@@ -300,7 +348,7 @@
     
 /*!
  *  @struct         MPSScaleTransform
- *  @abstract       Transform matrix for explict control over resampling in MPSImageLanczosScale.
+ *  @abstract       Transform matrix for explict control over resampling in MPSImageScale.
  *  @discussion     The MPSScaleTransform is equivalent to:
  *       @code
  *          (CGAffineTransform) {
@@ -310,7 +358,7 @@
  *           }
  *       @endcode
  *
- *  @memberof       MPSImageLanczosScale
+ *  @memberof       MPSImageScale
  */
 typedef struct MPSScaleTransform
 {
@@ -352,7 +400,7 @@
  *              This is the default clipping rectangle or the input extent for MPSKernels.
  */
 extern const MTLRegion  MPSRectNoClip
-    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
+    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
     
 /*! @abstract   A way of extending a NSCoder to enable the setting of MTLDevice for unarchived objects
  *  @discussion When a object is initialized by a NSCoder, it calls -initWithCoder:, which is 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h	2019-06-01 16:49:33.000000000 -0400
@@ -25,7 +25,7 @@
  *  @abstract   A MPSImageDescriptor object describes a attributes of MPSImage and is used to
  *              create one (see MPSImage discussion below)
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface MPSImageDescriptor : NSObject <NSCopying>
 /*! @property   width
  *  @abstract   The width of the CNN image.
@@ -102,7 +102,7 @@
                                                      usage: (MTLTextureUsage)usage;
 
 -(nonnull instancetype) copyWithZone: (NSZone* __nullable) zone
-        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 @end
 
 @class MPSKernel;
@@ -121,24 +121,34 @@
  *                  each object in the batch only once, avoiding this problem. Non-temporary
  *                  images and images with readCount already 0 will be ignored.
  *
+ *                  CAUTION: At many places in MPS, the framework assumes all images
+ *                  in the batch have the same characteristics, such as MPSImageFeatureChannelFormat.
+ *                  At times, for example, it is necessary to patch in a special version of the
+ *                  kernel to handle BFloat16 or another characteristic. When this happens, the
+ *                  kernel generally can't respond correctly when some images in a batch have that
+ *                  characteristic and some do not, because the special case handling code is hard
+ *                  compiled in.  For this reason, all images in a batch should be constructed from
+ *                  the same list of descriptor parameters.
+ *
  *  @param  batch   The MPSImageBatch to increment
  *  @param  amount  The value to add to the read count for each unique image in the batch
  *  @return         The number of different images in the batch
  */
 NSUInteger MPSImageBatchIncrementReadCount( MPSImageBatch * __nonnull batch, NSInteger amount )
-    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract Call [MTLBlitEncoder synchronizeResource:] on unique resources*/
 void MPSImageBatchSynchronize( MPSImageBatch * __nonnull batch, __nonnull id <MTLCommandBuffer> cmdBuf )
-    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract Call [MTLBlitEncoder resourceSize] on unique resources and return sum */
 NSUInteger MPSImageBatchResourceSize( MPSImageBatch * __nonnull batch )
-    MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+    MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /*! @abstract   Iterate over unique images in the batch
  *  @discussion This function looks only at image address to determine uniqueness.
  *              The same texture stored in different MPSImages would be considered not unique.
+ *
  *  @param      batch           The image batch
  *  @param      iteratorBlock   Callback block to execute once for each unique image.
  *                              Return a value greater than NSIntegerMin to terminate early.
@@ -147,7 +157,7 @@
  *  @return     The value returned by the iterator block for the last image on which it ran */
 NSInteger MPSImageBatchIterate( MPSImageBatch * __nonnull batch,
                                 NSInteger (^__nonnull iteratorBlock)( MPSImage * __nonnull image, NSUInteger index ) )
-    MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+    MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
 
 /*! @abstract       A class  that allocates new MPSImage or MPSTemporaryImage
  *  @discussion     Sometimes it is prohibitively costly for MPS to figure out how
@@ -269,12 +279,12 @@
     typedef NS_ENUM(NSUInteger, MPSPurgeableState)
 #endif
 {
-    MPSPurgeableStateAllocationDeferred MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0)) MPS_SWIFT_NAME(allocationDeferred) = 0,                // The buffer hasn't been allocated yet. Attempts to set purgeability will be ignored.
-    MPSPurgeableStateKeepCurrent        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0)) = MTLPurgeableStateKeepCurrent,
+    MPSPurgeableStateAllocationDeferred MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) MPS_SWIFT_NAME(allocationDeferred) = 0,                // The buffer hasn't been allocated yet. Attempts to set purgeability will be ignored.
+    MPSPurgeableStateKeepCurrent        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = MTLPurgeableStateKeepCurrent,
     
-    MPSPurgeableStateNonVolatile        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0)) = MTLPurgeableStateNonVolatile,
-    MPSPurgeableStateVolatile           MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0)) = MTLPurgeableStateVolatile,
-    MPSPurgeableStateEmpty              MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0)) = MTLPurgeableStateEmpty,
+    MPSPurgeableStateNonVolatile        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = MTLPurgeableStateNonVolatile,
+    MPSPurgeableStateVolatile           MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = MTLPurgeableStateVolatile,
+    MPSPurgeableStateEmpty              MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) = MTLPurgeableStateEmpty,
 } NS_ENUM_AVAILABLE(10_11, 8_0)
 #if defined(DOXYGEN)
     MPSPurgeableState
@@ -288,9 +298,9 @@
 #endif
 {
     // output as order [imageNum][imageHeight][imageWidth][numberOfFeatureChannels]
-    MPSDataLayoutHeightxWidthxFeatureChannels MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0)) MPS_SWIFT_NAME(HeightxWidthxFeatureChannels) = 0,
+    MPSDataLayoutHeightxWidthxFeatureChannels MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(HeightxWidthxFeatureChannels) = 0,
     // output as order [imageNum][numberOfFeatureChannels][imageHeight][imageWidth]
-    MPSDataLayoutFeatureChannelsxHeightxWidth MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0)) = 1,
+    MPSDataLayoutFeatureChannelsxHeightxWidth MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) = 1,
 } NS_ENUM_AVAILABLE(10_13, 11_0)
 #if defined(DOXYGEN)
     MPSDataLayout
@@ -375,7 +385,7 @@
  *              Most MPSImages of 4 or fewer feature channels can generate quicklooks output in
  *              Xcode for easy visualization of image data in the object. MPSTemporaryImages can not.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface MPSImage :  NSObject
 
 /*!     Get a well known MPSImageAllocator that makes MPSImages */
@@ -414,6 +424,9 @@
 
 /*! @property   pixelFormat
  *  @abstract   The MTLPixelFormat of the underlying texture
+ *  @discussion Note that in some cases, this value may be misleading. For example,
+ *              float16 data (BFloat16) is sometimes stored in MTLPixelFormatRGBA16Unorm
+ *              Please consult the featureChannelFormat.
  */
 @property (readonly, nonatomic) MTLPixelFormat pixelFormat;
 
@@ -433,6 +446,11 @@
  */
 @property (readonly, nonatomic) MTLTextureUsage usage;
 
+/*! @property   featureChannelFormat
+ *  @abstract   The true encoding of the feature channels
+ */
+@property (readonly, nonatomic) MPSImageFeatureChannelFormat featureChannelFormat;
+
 /*!
  *  @property   pixelSize
  *  @abstract   Number of bytes from the first byte of one pixel to the first byte of the next 
@@ -461,7 +479,7 @@
 /*! @abstract   The MPSImage from which this MPSImage was derived. Otherwise nil.
  *  @discussion This will point to the original image if this image was created using
  *              -batchRepresentation, -batchRepresentationWithRange: or
- *              -subImageWithRange:.  */
+ *              -subImageWithFeatureChannelRange:.  */
 @property (readonly, nullable, retain, nonatomic)  MPSImage * parent;
 
 /*!
@@ -608,7 +626,7 @@
  *                  it is a sub-image or sub-batch (.parent is not nil).
  */
 -(NSUInteger)  resourceSize
-    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
+    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*! @abstract       Set (or query) the purgeability state of a MPSImage
  *  @discussion     Usage is per [MTLResource setPurgeableState:], except that the MTLTexture might be
@@ -639,12 +657,10 @@
             region: (MTLRegion)region
 featureChannelInfo: (MPSImageReadWriteParams)featureChannelInfo
         imageIndex: (NSUInteger)imageIndex
-        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
+        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 
-/*!
- *  @method         writeBytes
- *  @abstract       Set the values inside MPSImage with the Buffer passed in.
+/*! @abstract       Set the values inside MPSImage with the Buffer passed in.
  *  @param          dataBytes                    The array allocated by the user to be used to put data from MPSImage, the length should be
  *                                               imageWidth * imageHeight * numberOfFeatureChannels and dataType should be inferred from pixelFormat
  *                                               defined in the Image Descriptor.
@@ -655,16 +671,47 @@
  *                                               The z direction denotes the number of images, thus for 1 image, origin.z = 0 and size.depth = 1
  *  @param          featureChannelInfo           information user fills in to read from a set of feature channels in the image
  *  @param          imageIndex                   Image index in MPSImage to write to.
- *  @discussion     Use the enum to set data is coming in with what order. The data type will be determined by the pixelFormat
- *                  defined in the Image Descriptor.
+ *  @discussion     This method is used to copy data from the storage provided by dataBytes to the MPSImage. The ordering of data in
+ *                  your dataBytes buffer is given by dataLayout. Each image may be stored as either a series of planar images (a series of single WxH images, one per
+ *                  feature channel) or a single chunky image, WxHxfeature_channels. BytesPerRow and BytesPerImage are there to allow some padding between
+ *                  successive rows and successive images. No padding is allowed between successive feature channels.
+ */
+-(void) writeBytes: (const void * __nonnull)dataBytes
+        dataLayout: (MPSDataLayout)dataLayout
+       bytesPerRow: (NSUInteger)bytesPerRow
+            region: (MTLRegion)region
+featureChannelInfo: (MPSImageReadWriteParams)featureChannelInfo
+        imageIndex: (NSUInteger)imageIndex
+        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+
+/*! @abstract       Set the values inside MPSImage with the Buffer passed in.
+ *  @param          dataBytes                    The array allocated by the user to be used to put data from MPSImage, the length should be
+ *                                               imageWidth * imageHeight * numberOfFeatureChannels and dataType should be inferred from pixelFormat
+ *                                               defined in the Image Descriptor.
+ *  @param          dataLayout                   The enum tells how to layout MPS data in the buffer.
+ *  @param          bytesPerColumn               This is the stride in bytes from W[0] to W[1], for both HWC and CHW orderings in the buffer pointed to by dataBytes.
+ *  @param          bytesPerRow                  Bytes to stride to point to next row(pixel just below current one, i.e. H[0] to H[1]) in the buffer pointed to by  dataBytes.
+ *  @param          bytesPerImage                This is the stride in bytes from image[0] to image[1] im the buffer pointed to by dataBytes.
+ *  @param          region                       region of the MPSImage to write to. A region is a structure with the origin in the Image from which to start
+ *                                               writing values and a size which represents the width and height of the rectangular region to write in.
+ *                                               The z direction denotes the number of images, thus for 1 image, origin.z = 0 and size.depth = 1
+ *  @param          featureChannelInfo           information user fills in to read from a set of feature channels in the image
+ *  @param          imageIndex                   Image index in MPSImage to write to.
+ *  @discussion     This method is used to copy data from the storage provided by dataBytes to the MPSImage. The ordering of data in
+ *                  your dataBytes buffer is given by dataLayout. Each image may be stored as either a series of planar images (a series of single WxH images, one per
+ *                  feature channel) or a single chunky image, WxHxfeature_channels. BytesPerRow and BytesPerImage are there to allow some padding between
+ *                  successive rows and successive images. No padding is allowed between successive feature channels.
  */
 -(void) writeBytes: (const void * __nonnull)dataBytes
         dataLayout: (MPSDataLayout)dataLayout
+    bytesPerColumn: (NSUInteger)bytesPerColumn
        bytesPerRow: (NSUInteger)bytesPerRow
+     bytesPerImage: (NSUInteger)bytesPerImage
             region: (MTLRegion)region
 featureChannelInfo: (MPSImageReadWriteParams)featureChannelInfo
         imageIndex: (NSUInteger)imageIndex
-        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
+        MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+
 
 /*!
  *  @method         readBytes
@@ -674,14 +721,24 @@
  *                                               defined in the Image Descriptor.
  *  @param          dataLayout                   The enum tells how to layout MPS data in the buffer.
  *  @param          bytesPerRow                  Bytes to stride to point to next row(pixel just below current one) in the user buffer.
- *  @param          bytesPerImage                Bytes to stride to point to next slice in the user buffer.
+ *  @param          bytesPerImage                Bytes to stride to point to next dataBytes image. See region.size.depth for image count.
  *  @param          featureChannelInfo           information user fills in to write to a set of feature channels in the image
  *  @param          imageIndex                   Image index in MPSImage to write to.
  *  @param          region                       region of the MPSImage to read from. A region is a structure with the origin in the Image from which to start
  *                                               reading values and a size which represents the width and height of the rectangular region to read from.
  *                                               The z direction denotes the number of images, thus for 1 image, origin.z = 0 and size.depth = 1
- *  @discussion     Use the enum to set data is coming in with what order. The data type will be determined by the pixelFormat
- *                  defined in the Image Descriptor.
+ *
+ *  @discussion     This method is used to copy data from the MPSImage to the storage provided by dataBytes. The ordering of data in
+ *                  your dataBytes buffer is given by dataLayout. Each image may be stored as either a series of planar images (a series of single WxH images, one per
+ *                  feature channel) or a single chunky image, WxHxfeature_channels. BytesPerRow and BytesPerImage are there to allow some padding between
+ *                  successive rows and successive images. No padding is allowed between successive feature channels.
+ *
+ *                  BUG: Prior to MacOS 10.15, iOS/tvOS 13.0, incorrect behavior may be observed if region.size.depth != 1 or if
+ *                       bytesPerRow allowed for unused padding between rows.
+ *                  BUG: To provide for full capability to extract and insert content from arbitrarily sized buffers, there should
+ *                       also be a featureChannelStride in addition to bytesPerRow and bytesPerImage. With the current design, when we finish the
+ *                       last feature channel, the next byte will contain the 0th feature channel for the next texel or slice, depending
+ *                       on packing order. This method can not be used to modify some but not all of the feature channels in an image.
  */
 -(void)  readBytes: (void * __nonnull)dataBytes
         dataLayout: (MPSDataLayout)dataLayout
@@ -690,7 +747,7 @@
             region: (MTLRegion)region
 featureChannelInfo: (MPSImageReadWriteParams)featureChannelInfo
         imageIndex: (NSUInteger)imageIndex
-        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
+        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*!
  *  @method         writeBytes
@@ -700,7 +757,7 @@
  *                                               defined in the Image Descriptor.
  *  @param          dataLayout                   The enum tells how to layout MPS data in the buffer.
  *  @param          bytesPerRow                  Bytes to stride to point to next row(pixel just below current one) in the user buffer.
- *  @param          bytesPerImage                Bytes to stride to point to next slice in the user buffer.
+ *  @param          bytesPerImage                Bytes to stride to point to next dataBytes image. See region.size.depth for image count.
  *  @param          region                       region of the MPSImage to write to. A region is a structure with the origin in the Image from which to start
  *                                               writing values and a size which represents the width and height of the rectangular region to write in.
  *                                               The z direction denotes the number of images, thus for 1 image, origin.z = 0 and size.depth = 1
@@ -708,6 +765,13 @@
  *  @param          imageIndex                   Image index in MPSImage to write to.
  *  @discussion     Use the enum to set data is coming in with what order. The data type will be determined by the pixelFormat
  *                  defined in the Image Descriptor.
+ *
+ *                  BUG: Prior to MacOS 10.15, iOS/tvOS 13.0, incorrect behavior may be observed if region.size.depth != 1 or if
+ *                       bytesPerRow allowed for unused padding between rows.
+ *                  BUG: To provide for full capability to extract and insert content from arbitrarily sized buffers, there should
+ *                       also be a featureChannelStride in addition to bytesPerRow and bytesPerImage. With the current design, when we finish the
+ *                       last feature channel, the next byte will contain the 0th feature channel for the next texel or slice, depending
+ *                       on packing order. This method can not be used to modify some but not all of the feature channels in an image.
  */
 -(void) writeBytes: (const void * __nonnull)dataBytes
         dataLayout: (MPSDataLayout)dataLayout
@@ -716,7 +780,7 @@
             region: (MTLRegion)region
 featureChannelInfo: (MPSImageReadWriteParams)featureChannelInfo
         imageIndex: (NSUInteger)imageIndex
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 
 /*!
@@ -733,7 +797,7 @@
 -(void) readBytes: (void * __nonnull)dataBytes
        dataLayout: (MPSDataLayout)dataLayout
        imageIndex: (NSUInteger)imageIndex
-        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
+        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 
 /*!
@@ -750,7 +814,7 @@
 -(void) writeBytes: (const void * __nonnull)dataBytes
         dataLayout: (MPSDataLayout)dataLayout
         imageIndex: (NSUInteger)imageIndex
-        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
+        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*! @abstract   Flush the underlying MTLTexture from the device's caches, and invalidate any CPU caches if needed.
  *  @discussion This will call [id <MTLBlitEncoder> synchronizeResource: ] on the image's MTLTexture, if any.
@@ -759,7 +823,7 @@
  *              It is more efficient to use this method than to attempt to do this yourself with the texture property.
  *  @param      commandBuffer       The commandbuffer on which to synchronize   */
 -(void) synchronizeOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 
 @end
@@ -861,7 +925,7 @@
  *
  *              MPSTemporaryImages can otherwise be used wherever MPSImages are used.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSTemporaryImage : MPSImage
 
 /*!     Get a well known MPSImageAllocator that makes MPSTemporaryImages */
@@ -927,7 +991,7 @@
 +(nonnull instancetype) temporaryImageWithCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                       textureDescriptor: (const MTLTextureDescriptor * __nonnull) textureDescriptor
                                         featureChannels: (NSUInteger) featureChannels
-                            MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+                            MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract       Help MPS decide which allocations to make ahead of time
  *  @discussion     The texture cache that underlies the MPSTemporaryImage can automatically allocate new storage as
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernel.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernel.h	2018-10-19 17:06:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernel.h	2019-06-01 16:44:17.000000000 -0400
@@ -11,6 +11,7 @@
 #define MPSKernel_h
 
 #include <MPSCore/MPSCoreTypes.h>
+#include <MPSCore/MPSCommandBuffer.h>
 
 #ifdef __cplusplus
 extern "C" {
@@ -77,7 +78,7 @@
  *              to add this method.
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface MPSKernel  : NSObject <NSCopying, NSSecureCoding>
 
 /****************
@@ -160,7 +161,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernelTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernelTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernelTypes.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernelTypes.h	2019-06-01 16:39:45.000000000 -0400
@@ -9,27 +9,42 @@
 #ifndef MPSKernelTypes_h
 #define MPSKernelTypes_h    1
 
-#define MPSFunctionConstantIndex               127
-#define MPSBatchSizeIndex                      126
+#define MPSFunctionConstantIndex                127
+#define MPSBatchSizeIndex                       126
+#define MPSUserConstantIndex                    125
+#define MPSNDArrayConstantIndex                 124
 
 #if defined(__METAL_MACOS__) || MPS_TARGET_MAC || (defined (__i386__) || defined(__x86_64__))
-#    define MPSMaxTextures                     128
+#    define MPSMaxTextures                      128
 #else
 #    define MPSMaxTextures                      32
 #endif
 
+
 typedef enum
 {
     MPSCustomKernelIndexDestIndex = 0,
+    MPSCustomKernelIndexSrc0Index = 0,
     MPSCustomKernelIndexSrc1Index = 1,
     MPSCustomKernelIndexSrc2Index = 2,
     MPSCustomKernelIndexSrc3Index = 3,   // caution: may overlap with MPSCustomKernelIndexUserDataIndex
+    MPSCustomKernelIndexSrc4Index = 4,   // caution: may overlap with MPSCustomKernelIndexUserDataIndex
     // ...
     MPSCustomKernelIndexUserDataIndex = 30
 }MPSCustomKernelIndex;
 
 /*! @abstract the [[function_constant(index)]] index where the kMPSConstant is passed to the kernel */
 
+/*!
+ *  @struct     MPSMatrixOffset
+ *  @memberof   MPSMatrix
+ *  @abstract   Specifies a row and column offset into an MPSMatrix.
+ */
+typedef struct
+{
+    uint32_t    rowOffset;        /**< offset to start of source region to read in rows */
+    uint32_t    columnOffset;     /**< offset to start of source region to read in columns */
+}MPSMatrixOffset;
 
 #if defined(__METAL_VERSION__)
 #   include <metal_stdlib>
@@ -51,16 +66,16 @@
 
 typedef struct
 {
-    vector_short2   kernelOrigin;   // MPS estimate of where the top left corner of the kernel will fall. May be negative !
-    vector_ushort2  kernelPhase;    // for gradient filters, when stride > 1, stride kernel taps may apply to each source input. The phase gives which one corresponds to non-zero input.
-    vector_ushort2  kernelSize;     // MPSCNNCustomKernel.kernelSize
-    vector_short2   offset;         // MPSCNNCustomKernel.offsetAtIndex:   may be negative!
-    vector_ushort2  stride;         // MPSCNNCustomKernel.strideInPixelsAtIndex:
-    vector_ushort2  dilationRate;   // MPSCNNCustomKernel.dilationRateAtIndex:
+    vector_short2   kernelOrigin;           // MPS estimate of where the top left corner of the kernel will fall. May be negative !
+    vector_ushort2  kernelPhase;            // for gradient filters, when stride > 1, stride kernel taps may apply to each source input. The phase gives which one corresponds to non-zero input.
+    vector_ushort2  kernelSize;             // MPSCNNCustomKernel.kernelSize
+    vector_short2   offset;                 // MPSCNNCustomKernel.offsetAtIndex:   may be negative!
+    vector_ushort2  stride;                 // MPSCNNCustomKernel.strideInPixelsAtIndex:
+    vector_ushort2  dilationRate;           // MPSCNNCustomKernel.dilationRateAtIndex:
     uint16_t        featureChannelOffset;   // offset into image for the first feature channel to read
-    uint16_t        featureChannels; // number of actual feature channels. May be smaller than slices * 4
+    uint16_t        featureChannels;        // number of actual feature channels. May be smaller than slices * 4
     uint16_t        imageArrayOffset;       // offset into batch for first image to read
-    uint16_t        imageArraySize; // number of images in a MPSTextureArray, or 1 if texture2d/texture2d_array
+    uint16_t        imageArraySize;         // number of images in a MPSTextureArray, or 1 if texture2d/texture2d_array
 }MPSCustomKernelSourceInfo;
 
 typedef struct
@@ -78,8 +93,13 @@
 
     MPSIntegerDivisionParams    idiv;   // Used to decompose the Z grid component into feature channel and batchID
                                         // globalID.z = batchID * feature_channel_slice_count + feature_channel_slice
+                                        // see MPSFindIntegerDivisionParams and MPSDecomposeGlobalID
 }MPSCustomKernelInfo;
 
+#ifdef __cplusplus
+extern "C" {
+#endif
+
 typedef enum : uint32_t {
     MPSImageType2d,                              // texture2d                Standard Metal type
     MPSImageType2d_array,                        // texture2d_array          Standard Metal type
@@ -89,12 +109,29 @@
     MPSImageType_BatchMask = 2,
     MPSImageType_typeMask = 3,
     MPSImageType_noAlpha = 4,
+    MPSImageType_texelFormatMask = 0x38,
+    MPSImageType_texelFormatShift = 3,
+    MPSImageType_texelFormatStandard = 0 << MPSImageType_texelFormatShift,
+    MPSImageType_texelFormatUnorm8   = 1 << MPSImageType_texelFormatShift,
+    MPSImageType_texelFormatFloat16  = 2 << MPSImageType_texelFormatShift,
+    MPSImageType_texelFormatBFloat16 = 3 << MPSImageType_texelFormatShift,
+    MPSImageType_bitCount = 6,
+    MPSImageType_mask = (1U << MPSImageType_bitCount) - 1U,
     MPSImageType2d_noAlpha = MPSImageType2d | MPSImageType_noAlpha,
     MPSImageType2d_array_noAlpha = MPSImageType2d_array | MPSImageType_noAlpha,
     MPSImageTypeArray2d_noAlpha = MPSImageType2d | MPSImageType_BatchMask| MPSImageType_noAlpha,
     MPSImageTypeArray2d_array_noAlpha = MPSImageType2d_array | MPSImageType_BatchMask | MPSImageType_noAlpha,
 }MPSImageType;
 
+#ifdef __OBJC__
+    @class MPSImage;
+    MPSImageType MPSGetImageType( MPSImage * __nonnull image);
+#endif
+    
+#ifdef __cplusplus
+}
+#endif
+
 #ifdef __cplusplus
     inline MPSImageType operator|(MPSImageType a, MPSImageType b){ return MPSImageType(uint32_t(a)|uint32_t(b));}
     inline MPSImageType operator&(MPSImageType a, MPSImageType b){ return MPSImageType(uint32_t(a)&uint32_t(b));}
@@ -107,15 +144,40 @@
 #include <metal_stdlib>
 using namespace metal;
 typedef uint32_t MPSFunctionConstant;
-constant MPSFunctionConstant  kMPSConstant [[function_constant(MPSFunctionConstantIndex)]];
-constant MPSFunctionConstant  MPSMaxBatchSize[[function_constant(MPSBatchSizeIndex)]];
-constant MPSImageType  kMPSDestTextureType = MPSImageType(kMPSConstant & 7);
-constant MPSImageType  kMPSSrc1TextureType = MPSImageType((kMPSConstant >> 3) & 7);
-constant MPSImageType  kMPSSrc2TextureType = MPSImageType((kMPSConstant >> 6) & 7);
-constant MPSImageType  kMPSSrc3TextureType = MPSImageType((kMPSConstant >> 9) & 7);
-constant MPSImageType  kMPSSrc4TextureType = MPSImageType((kMPSConstant >>12) & 7);
-constant uint16_t      kMPSUserConstant = (kMPSConstant >> 16) & 0xffffU;
+constant MPSFunctionConstant  kMPSConstant [[function_constant(MPSFunctionConstantIndex)]];     // describes data types of input and output textures
+constant MPSFunctionConstant  kMPSUserConstant [[function_constant(MPSUserConstantIndex)]];     // uint32_t for user use
+constant MPSFunctionConstant  MPSMaxBatchSize[[function_constant(MPSBatchSizeIndex)]];          // the largest the batch can be
+constant MPSImageType  kMPSDestTextureType = MPSImageType((kMPSConstant >> 0*MPSImageType_bitCount) & MPSImageType_mask);
+constant MPSImageType  kMPSSrc0TextureType = MPSImageType((kMPSConstant >> 0*MPSImageType_bitCount) & MPSImageType_mask);
+constant MPSImageType  kMPSSrc1TextureType = MPSImageType((kMPSConstant >> 1*MPSImageType_bitCount) & MPSImageType_mask);
+constant MPSImageType  kMPSSrc2TextureType = MPSImageType((kMPSConstant >> 2*MPSImageType_bitCount) & MPSImageType_mask);
+constant MPSImageType  kMPSSrc3TextureType = MPSImageType((kMPSConstant >> 3*MPSImageType_bitCount) & MPSImageType_mask);
+constant MPSImageType  kMPSSrc4TextureType = MPSImageType((kMPSConstant >> 4*MPSImageType_bitCount) & MPSImageType_mask);
+
 
+// Decompose a ushort3 globalID on a grid {width, height, feature_channel_slice_count * batch_image_count}
+// into a ushort3 {x, y, feature_channel} and a uniform<ushort> batch_image_id.
+//
+// The MPSIntegerDivisionParams are initialized on the CPU as MPSFindIntegerDivisionParams(feature_channel_slice_count)
+// Caution: for the uniform<> guarantee to be valid, the threadgroup size must be 1 or featureChannelSliceCount, so
+// that all threads in the threadgroup are in the same image.  Behavior is undefined otherwise.
+static inline uniform<ushort>  MPSDecomposeGlobalID( constant MPSIntegerDivisionParams &  params, thread ushort3 * globalID )
+{
+    ushort3 gid = *globalID;
+    
+    // batch image = globalID.z / feature_channel_slice_count
+    ushort image = (gid.z * params.recip + (uint) params.addend) >> params.shift;  //imad(16,16,32), shift
+    
+    // feature channel = globalID.z % feature_channel_slice_count;
+    ushort featureChannel = gid.z - image * params.divisor;                        //imad16
+    
+    // reduce globalID to {X, Y, feature channel}
+    gid.z = featureChannel;
+    
+    // write out results
+    *globalID = gid;
+    return make_uniform(image);
+}
 
 // template <typename T> using MPSTextureArray = array<T, MPSMaxBatchSize>;
 
@@ -125,6 +187,8 @@
     ushort2         threadgroupID;   //{x, y}
     ushort2         localID;         //{x, y}
     ushort2         gridSize;        //{x, y}
+    ushort          sliceID;
+    ushort          sliceCount;
     uniform<ushort> imageID;
     uniform<ushort> imageCount;
     uniform<ushort> threadgroupStorageSize;
@@ -135,46 +199,94 @@
                                                       ushort3 localID,
                                                       constant MPSCustomKernelInfo &info )
 {
+    uniform <ushort> imageID = MPSDecomposeGlobalID( info.idiv, &globalID );
     return (ThreadgroupInfo){
         .globalID = globalID.xy,
         .threadgroupID = threadgroupID.xy,
         .localID = localID.xy,
         .gridSize = info.clipSize.xy,
-        .imageID = make_uniform(globalID.z),            // Caution: Assumes threadgroup is 2D: {X, Y, 1}. MPSNNSimpleCustomKernel does this automatically.
-        .imageCount = make_uniform(info.clipSize.z),
+        .sliceID = globalID.z,
+        .sliceCount = info.idiv.divisor,
+        .imageID = imageID,            // Caution: Assumes threadgroup is 2D: {X, Y, 1}. MPSNNSimpleCustomKernel does this automatically.
+        .imageCount = make_uniform(info.clipSize.w),
         .threadgroupStorageSize = make_uniform(info.threadgroupSize)
     };
 }
 
-// Decompose a ushort3 globalID on a grid {width, height, feature_channel_slice_count * batch_image_count}
-// into a ushort3 {x, y, feature_channel} and a uniform<ushort> batch_image_id.
-//
-// The MPSIntegerDivisionParams are initialized on the CPU as MPSFindIntegerDivisionParams(feature_channel_slice_count)
-// Caution: for the uniform<> guarantee to be valid, the threadgroup size must be 1 or featureChannelSliceCount, so
-// that all threads in the threadgroup are in the same image.  Behavior is undefined otherwise.
-static inline uniform<ushort>  MPSDecomposeGlobalID( constant MPSIntegerDivisionParams &  params, thread ushort3 * globalID )
+
+
+
+// BFloat16 is typically not supported directly by hardware. Consequently,
+// it is aliased on top of some other type such as uint16, unorm16, or float16.
+// While uint16 is the cheapes way to do this -- bits do not change when it is loaded,
+// or stored, the change of the sample/read texture return type to uint4 causes
+// severe template bloat which MPS can not afford due to the large number
+// of kernels therein. (The problem explodes geometrically with increasing numbers
+// of textures passed into each kernel.)  Instead, we have code here to use
+// half and unorm16, both of which are capable of returning a float return type.
+// Some extra arithmetic is required after load and before store to make sure
+// that once the data has been mangled appropriately by the TPU, we end up with
+// a canonical bfloat16 in memory.
+static inline float4 MPSConvertToBFloat16AsUnorm16( float4 f)
+{
+    float4 round = as_type<float4>( as_type<uint4>(f) & 0xff800000U );  // extract power of two of f. Returns 0 for subnormals.
+    float4 rounded = fma(round, 0x1.0p-8f, f);                          // round to nearest, ties away from zero
+    rounded = float4( as_type<uint4>(rounded)>>16);                     // truncate to bfloat16 precision. Reinterpret as uint16_t. Convert to float.
+    rounded *= 1.0f / 65535.0f;                                         // normalize
+    return rounded;
+}
+
+static inline half4
+#if MPS_WARN_ABOUT_BROKEN_BFLOAT16_USAGE
+__attribute__ ((deprecated("Warning: can not convert to bfloat16 from half precision. Signal will be destroyed. Will return NaN.")))
+#endif
+MPSConvertToBFloat16AsUnorm16( half4 f){ return __builtin_nanf("");}    // too many bits lost. Can not work correctly.
+
+static inline uint4
+#if MPS_WARN_ABOUT_BROKEN_BFLOAT16_USAGE
+__attribute__ ((deprecated("Warning: can not convert to bfloat16 from uint sample. 0 is returned.")))
+#endif
+MPSConvertToBFloat16AsUnorm16( uint4 f){ return 0;}    // too many bits lost. Can not work correctly.
+
+static inline int4
+#if MPS_WARN_ABOUT_BROKEN_BFLOAT16_USAGE
+__attribute__ ((deprecated("Warning: can not convert to bfloat16 from int sample. 0 is returned.")))
+#endif
+MPSConvertToBFloat16AsUnorm16( int4 f){ return 0;}    // too many bits lost. Can not work correctly.
+
+// This function requires full float precision from the LHS of texture::sample
+// through to the RHS of MPSConvertFromBFloat16AsUnorm16.  Casting to/from
+// half precision in that span will cause this function to have undefined behavior.
+static inline float4 MPSConvertFromBFloat16AsUnorm16( float4 f )
 {
-    ushort3 gid = *globalID;
-    
-    // batch image = globalID.z / feature_channel_slice_count
-    ushort image = (gid.z * params.recip + (uint) params.addend) >> params.shift;  //imad(16,16,32), shift
-    
-    // feature channel = globalID.z % feature_channel_slice_count;
-    ushort featureChannel = gid.z - image * params.divisor;                        //imad16
-    
-    // reduce globalID to {X, Y, feature channel}
-    gid.z = featureChannel;
-    
-    // write out results
-    *globalID = gid;
-    return make_uniform(image);
+    f = fma(f, 65535.0f, 0x1.0p23f);
+    f =  as_type<float4>( as_type<uint4>(f) << 16);
+    return float4(f);
+}
+
+static inline half4
+#if MPS_WARN_ABOUT_BROKEN_BFLOAT16_USAGE
+    __attribute__ ((deprecated("Warning: can not convert to bfloat16 from half precision. Signal already destroyed. Will return NaN.")))
+#endif
+    MPSConvertFromBFloat16AsUnorm16( half4 f)
+{
+    // poison bfloat16 results if the user is trying to convert them to
+    // half.  This destroys the entire point of bfloat16, extended range.
+    return  __builtin_nanf("");
 }
 
+
+
 constant bool kMPSDestIs2d = (kMPSDestTextureType & MPSImageType_typeMask) == MPSImageType2d;
 constant bool kMPSDestIs2dArray = (kMPSDestTextureType & MPSImageType_typeMask) == MPSImageType2d_array;
 constant bool kMPSDestIsArray2d = (kMPSDestTextureType & MPSImageType_typeMask) == MPSImageTypeArray2d;
 constant bool kMPSDestIsArray2dArray = (kMPSDestTextureType & MPSImageType_typeMask) == MPSImageTypeArray2d_array;
 
+constant bool kMPSSrc0Is2d = (kMPSSrc0TextureType & MPSImageType_typeMask) == MPSImageType2d;
+constant bool kMPSSrc0Is2dArray = (kMPSSrc0TextureType & MPSImageType_typeMask) == MPSImageType2d_array;
+constant bool kMPSSrc0IsArray2d = (kMPSSrc0TextureType & MPSImageType_typeMask) == MPSImageTypeArray2d;
+constant bool kMPSSrc0IsArray2dArray = (kMPSSrc0TextureType & MPSImageType_typeMask) == MPSImageTypeArray2d_array;
+
 constant bool kMPSSrc1Is2d = (kMPSSrc1TextureType & MPSImageType_typeMask) == MPSImageType2d;
 constant bool kMPSSrc1Is2dArray = (kMPSSrc1TextureType & MPSImageType_typeMask) == MPSImageType2d_array;
 constant bool kMPSSrc1IsArray2d = (kMPSSrc1TextureType & MPSImageType_typeMask) == MPSImageTypeArray2d;
@@ -190,7 +302,14 @@
 constant bool kMPSSrc3IsArray2d = (kMPSSrc3TextureType & MPSImageType_typeMask) == MPSImageTypeArray2d;
 constant bool kMPSSrc3IsArray2dArray = (kMPSSrc3TextureType & MPSImageType_typeMask) == MPSImageTypeArray2d_array;
 
+constant bool kMPSSrc4Is2d = (kMPSSrc4TextureType & MPSImageType_typeMask) == MPSImageType2d;
+constant bool kMPSSrc4Is2dArray = (kMPSSrc4TextureType & MPSImageType_typeMask) == MPSImageType2d_array;
+constant bool kMPSSrc4IsArray2d = (kMPSSrc4TextureType & MPSImageType_typeMask) == MPSImageTypeArray2d;
+constant bool kMPSSrc4IsArray2dArray = (kMPSSrc4TextureType & MPSImageType_typeMask) == MPSImageTypeArray2d_array;
+
 
+// Generally type would be {half, float} and _type4 would be {half4, float4}
+// For BFloat16, use _type = {uint} and _type4 = {half4, float4}
 template <class _type, access _access, class _type4>
 class _MPSSrcImage
 {
@@ -236,10 +355,10 @@
     // where = {X,Y} and which = {feature channel slice, batch image}.
     // It wasn't possible to declare just the w component of a float4 to be uniform<>
     // See small uniform tutorial below
-    _type4  sample( sampler s, float2 where, ushort slice, uniform<ushort> image, int2 offset = int2(0) ) const;
-    _type4  gather( sampler s, float2 where, ushort slice, uniform<ushort> image, int2 offset = int2(0), component c = component::x ) const;
-    _type4  read( ushort2 where, ushort slice, uniform<ushort> image ) const;
-    _type4  read( uint2 where, uint slice, uniform<uint> image ) const;
+    __attribute__((__always_inline__)) _type4  sample( sampler s, float2 where, ushort slice, uniform<ushort> image, int2 offset = int2(0) ) const;
+    __attribute__((__always_inline__)) _type4  gather( sampler s, float2 where, ushort slice, uniform<ushort> image, int2 offset = int2(0), component c = component::x ) const;
+    __attribute__((__always_inline__)) _type4  read( ushort2 where, ushort slice, uniform<ushort> image ) const;
+    __attribute__((__always_inline__)) _type4  read( uint2 where, uint slice, uniform<uint> image ) const;
 };
 
 //
@@ -272,20 +391,29 @@
 
 // 1- and 2-channel image formats always set alpha = 1, which is the wrong
 // thing to do for feature channel based images. These need to be zero.
-#define __MPS_TEX_TYPE_SELECT_TYPE4( _2d, _2da, _a2d, _a2da, _default )     \
-     { _type4 _r;                                                           \
-        switch(_texType & MPSImageType_typeMask){                           \
-        /* _texType is known at compile time, so */                         \
-        /* this switch should be optimized away. */                         \
-            case MPSImageType2d: _r = (_2d); break;                         \
-            case MPSImageType2d_array: _r = (_2da); break;                  \
-            case MPSImageTypeArray2d: _r = (_a2d); break;                   \
-            case MPSImageTypeArray2d_array: _r = (_a2da); break;            \
-            default: _r = (_default); break;                                \
-        }                                                                   \
-        if( _texType & MPSImageType_noAlpha)                                \
-            _r.w = 0;                                                       \
-        return _r;  }
+#define __MPS_TEX_TYPE_SELECT_TYPE4(_2d, _2da, _a2d, _a2da, _default )              \
+     ({                                                                             \
+        _type4 _r;                                                                  \
+        switch(_texType & MPSImageType_typeMask){                                   \
+        /* _texType is known at compile time, so */                                 \
+        /* this switch should be optimized away. */                                 \
+            case MPSImageType2d: _r = (_2d); break;                                 \
+            case MPSImageType2d_array: _r = (_2da); break;                          \
+            case MPSImageTypeArray2d: _r = (_a2d); break;                           \
+            case MPSImageTypeArray2d_array: _r = (_a2da); break;                    \
+            default: _r = (_default); break;                                        \
+        }                                                                           \
+        if( _texType & MPSImageType_noAlpha)                                        \
+            _r.w = 0;                                                               \
+        switch( MPSImageType_texelFormatMask & _texType) {                          \
+            case MPSImageType_texelFormatBFloat16:                                  \
+                _r = MPSConvertFromBFloat16AsUnorm16(_r);                           \
+                break;                                                              \
+            default:                                                                \
+                break;                                                              \
+        }                                                                           \
+        /* return */ _r;                                                            \
+    })
 
 //ushort  get_width(uint imageIndex = 0) const;
 template<class _type, access _access, class _type4> ushort _MPSSrcImage<_type, _access, _type4>::get_width(uint index) const {
@@ -308,66 +436,63 @@
 }
 
 //_type4   sample( sampler s, float2 where, ushort slice, uniform<ushort> image, int2 offset = int2(0) );
-template<class _type, access _access, class _type4> _type4 _MPSSrcImage<_type, _access, _type4>::sample( sampler s, float2 where, ushort slice, uniform<ushort> image, int2 offset ) const {
-    __MPS_TEX_TYPE_SELECT_TYPE4( _img.sample(s, where, offset),
-                                 _imgA.sample(s, where, slice, offset),
-                                 _Aimg[image].sample(s, where, offset),
-                                 _AimgA[image].sample(s, where, slice, offset),
-                                0);
+template<class _type, access _access, class _type4> __attribute__((__always_inline__)) _type4 _MPSSrcImage<_type, _access, _type4>::sample( sampler s, float2 where, ushort slice, uniform<ushort> image, int2 offset ) const {
+   return  __MPS_TEX_TYPE_SELECT_TYPE4( _img.sample(s, where, offset),
+                                        _imgA.sample(s, where, slice, offset),
+                                        _Aimg[image].sample(s, where, offset),
+                                        _AimgA[image].sample(s, where, slice, offset),
+                                        0);
 }
 
 
 //_type4   gather( sampler s, float2 where, ushort2 which, int2 offset = int2(0), component c = component::x );
-template<class _type, access _access, class _type4> _type4 _MPSSrcImage<_type, _access, _type4>::gather( sampler s, float2 where, ushort slice, uniform<ushort> image, int2 offset, component c ) const {
+template<class _type, access _access, class _type4> __attribute__((__always_inline__)) _type4 _MPSSrcImage<_type, _access, _type4>::gather( sampler s, float2 where, ushort slice, uniform<ushort> image, int2 offset, component c ) const {
     switch(c)
     { // this switch should be optimized away, since c is known at compile time.
         case component::x:
-        __MPS_TEX_TYPE_SELECT_TYPE4( _img.gather(s, where, offset, component::x),
-                                     _imgA.gather(s, where, slice, offset, component::x),
-                                     _Aimg[image].gather(s, where, offset, component::x),
-                                     _AimgA[image].gather(s, where, slice, offset, component::x),
-                                     0);
-        break;
+            return __MPS_TEX_TYPE_SELECT_TYPE4( _img.gather(s, where, offset, component::x),
+                                                _imgA.gather(s, where, slice, offset, component::x),
+                                                _Aimg[image].gather(s, where, offset, component::x),
+                                                _AimgA[image].gather(s, where, slice, offset, component::x),
+                                                0);
         case component::y:
-        __MPS_TEX_TYPE_SELECT_TYPE4( _img.gather(s, where, offset, component::y),
-                                     _imgA.gather(s, where, slice, offset, component::y),
-                                     _Aimg[image].gather(s, where, offset, component::y),
-                                     _AimgA[image].gather(s, where, slice, offset, component::y),
-                                     0);
-        break;
+            return __MPS_TEX_TYPE_SELECT_TYPE4( _img.gather(s, where, offset, component::y),
+                                                _imgA.gather(s, where, slice, offset, component::y),
+                                                _Aimg[image].gather(s, where, offset, component::y),
+                                                _AimgA[image].gather(s, where, slice, offset, component::y),
+                                                0);
         case component::z:
-        __MPS_TEX_TYPE_SELECT_TYPE4( _img.gather(s, where, offset, component::z),
-                                     _imgA.gather(s, where, slice, offset, component::z),
-                                     _Aimg[image].gather(s, where, offset, component::z),
-                                     _AimgA[image].gather(s, where, slice, offset, component::z),
-                                    0);
-        break;
+            return __MPS_TEX_TYPE_SELECT_TYPE4( _img.gather(s, where, offset, component::z),
+                                                _imgA.gather(s, where, slice, offset, component::z),
+                                                _Aimg[image].gather(s, where, offset, component::z),
+                                                _AimgA[image].gather(s, where, slice, offset, component::z),
+                                                0);
         case component::w:
-        __MPS_TEX_TYPE_SELECT_TYPE4( _img.gather(s, where, offset, component::w),
-                                     _imgA.gather(s, where, slice, offset, component::w),
-                                     _Aimg[image].gather(s, where, offset, component::w),
-                                     _AimgA[image].gather(s, where, slice, offset, component::w),
-                                     0);
-        break;
+            return __MPS_TEX_TYPE_SELECT_TYPE4( _img.gather(s, where, offset, component::w),
+                                                _imgA.gather(s, where, slice, offset, component::w),
+                                                _Aimg[image].gather(s, where, offset, component::w),
+                                                _AimgA[image].gather(s, where, slice, offset, component::w),
+                                                0);
     }
+    return 0;
 }
 
 //_type4   read( ushort4 where );
-template<class _type, access _access, class _type4> _type4 _MPSSrcImage<_type, _access, _type4>::read( ushort2 where, ushort slice, uniform<ushort> image ) const {
-    __MPS_TEX_TYPE_SELECT_TYPE4( _img.read(where),
-                                _imgA.read(where, slice),
-                                _Aimg[image].read( where),
-                                _AimgA[image].read( where, slice),
-                                0);
+template<class _type, access _access, class _type4> __attribute__((__always_inline__)) _type4 _MPSSrcImage<_type, _access, _type4>::read( ushort2 where, ushort slice, uniform<ushort> image ) const {
+    return __MPS_TEX_TYPE_SELECT_TYPE4( _img.read(where),
+                                        _imgA.read(where, slice),
+                                        _Aimg[image].read( where),
+                                        _AimgA[image].read( where, slice),
+                                        0);
 }
 
 //_type4   read( uint4 where );
-template<class _type, access _access, class _type4> _type4 _MPSSrcImage<_type, _access, _type4>::read( uint2 where, uint slice, uniform<uint> image ) const {
-    __MPS_TEX_TYPE_SELECT_TYPE4( _img.read(where),
-                                _imgA.read(where, slice),
-                                _Aimg[image].read( where),
-                                _AimgA[image].read( where, slice),
-                                0);
+template<class _type, access _access, class _type4> __attribute__((__always_inline__)) _type4 _MPSSrcImage<_type, _access, _type4>::read( uint2 where, uint slice, uniform<uint> image ) const {
+    return __MPS_TEX_TYPE_SELECT_TYPE4( _img.read(where),
+                                        _imgA.read(where, slice),
+                                        _Aimg[image].read( where),
+                                        _AimgA[image].read( where, slice),
+                                        0);
 }
 
 
@@ -378,46 +503,46 @@
 class _MPSDestImage
 {
     private:
-    thread texture2d<_type, access::write> &                            _img;
-    thread texture2d_array<_type, access::write> &                      _imgA;
+        thread texture2d<_type, access::write> &                            _img;
+        thread texture2d_array<_type, access::write> &                      _imgA;
 #if defined(__METAL_MACOS__)    // writable arrays of texture are not an iOS feature
-    array_ref<texture2d<_type, access::write>>                          _Aimg;
-    array_ref<texture2d_array<_type, access::write>>                    _AimgA;
+        array_ref<texture2d<_type, access::write>>                          _Aimg;
+        array_ref<texture2d_array<_type, access::write>>                    _AimgA;
 #endif
-    const int                                                           _texType;
-    constant MPSCustomKernelInfo &                                      _info;
+        const int                                                           _texType;
+        constant MPSCustomKernelInfo &                                      _info;
     
     public:
-    _MPSDestImage(thread texture2d<_type, access::write> & img,
-                  thread texture2d_array<_type, access::write> & imgA,
+        _MPSDestImage(thread texture2d<_type, access::write> & img,
+                      thread texture2d_array<_type, access::write> & imgA,
 #if defined(__METAL_MACOS__)    // writable arrays of texture are not an iOS feature
-                  array_ref<texture2d<_type, access::write>> Aimg,
-                  array_ref<texture2d_array<_type, access::write>> AimgA,
+                      array_ref<texture2d<_type, access::write>> Aimg,
+                      array_ref<texture2d_array<_type, access::write>> AimgA,
 #endif
-                  const int texType,
-                  constant MPSCustomKernelInfo &info ) : _img(img), _imgA(imgA),
+                      const int texType,
+                      constant MPSCustomKernelInfo &info ) : _img(img), _imgA(imgA),
 #if defined(__METAL_MACOS__)    // writable arrays of texture are not an iOS feature
-                                                         _Aimg(Aimg), _AimgA(AimgA),
+                                                             _Aimg(Aimg), _AimgA(AimgA),
 #endif
-                                                         _texType(texType), _info(info) { }
+                                                             _texType(texType), _info(info) { }
     
     // image metadata
     // The imageIndex parameter for width, height and slices, can be ignored.
     // It may save some registers / memory access if you use the same where.w as your write call
-    ushort  get_width(uint imageIndex = 0) const;
-    ushort  get_height(uint imageIndex = 0) const;
-    ushort  get_slices(uint imageIndex = 0) const;
-    ushort  get_image_count(void) const;
-    ushort4 get_size(uint imageIndex = 0){ return ushort4(get_width(imageIndex), get_height(imageIndex), get_slices(imageIndex), get_image_count()); }
-    ushort  get_feature_channels(void) const {return _info.destinationFeatureChannels;}
+    ushort  get_width(uint imageIndex = 0) const;    ///< width of image in texels
+    ushort  get_height(uint imageIndex = 0) const;   ///< height of image in texels
+    ushort  get_slices(uint imageIndex = 0) const;   ///< number of slices in a single image
+    ushort  get_image_count(void) const;             ///< number of images in the _MPSDestImage
+    ushort4 get_size(uint imageIndex = 0){ return ushort4(get_width(imageIndex), get_height(imageIndex), get_slices(imageIndex), get_image_count()); }  ///< (ushor4){ width, height, slice count, image count }
+    ushort  get_feature_channels(void) const {return _info.destinationFeatureChannels;} ///< number of feature channels in the images.
+    
+    uniform<ushort> get_image_offset(void)const { return make_uniform(_info.clipOrigin.w);} ///< The index of the first image to start writing to
+    ushort  get_slice_offset(void)const { return _info.clipOrigin.z;}                       ///< The index of the first slice to start writing to
+    ushort4 get_clip_origin(void){ return _info.clipOrigin;}                                ///< {x,y, destinationFeatureChannelOffset/4}
+    ushort4 get_clip_size(void){ return _info.clipSize;}                                    ///< {clip.width, clip.height, clip.slice_cout, clip_image_count }
     
-    uniform<ushort> get_image_offset(void)const { return make_uniform(_info.clipOrigin.w);}
-    ushort  get_slice_offset(void)const { return _info.clipOrigin.z;}
-    ushort4 get_clip_origin(void){ return _info.clipOrigin;}   // {x,y, destinationFeatureChannelOffset}
-    ushort4 get_clip_size(void){ return _info.clipSize;}
-    
-    void    write( _type4 v, ushort2 where, ushort slice, uniform<ushort> image );
-    void    write( _type4 v, uint2 where, uint slice, uniform<uint> image );
+    __attribute__((__always_inline__)) void    write( _type4 v, ushort2 where, ushort slice, uniform<ushort> image );
+    __attribute__((__always_inline__)) void    write( _type4 v, uint2 where, uint slice, uniform<uint> image );
 };
 
 #if defined(__METAL_MACOS__)    // writable arrays of texture are not an iOS feature
@@ -427,6 +552,7 @@
                 case MPSImageType2d_array: return (_2da);           \
                 case MPSImageTypeArray2d: return (_a2d);            \
                 case MPSImageTypeArray2d_array: return (_a2da);     \
+                default: return (_2d);                              \
     }
 #else
 #   define __MPS_DEST_TEX_TYPE_SELECT( _2d, _2da, _a2d, _a2da )                         \
@@ -457,7 +583,16 @@
 }
 
 //void    write( _vec4 v, ushort2 where, ushort slice, uniform<ushort> image );
-template<class _type, class _type4> void _MPSDestImage<_type, _type4>::write( _type4 v, ushort2 where, ushort slice, uniform<ushort> image ) {
+template<class _type, class _type4> __attribute__((__always_inline__)) void _MPSDestImage<_type, _type4>::write( _type4 v, ushort2 where, ushort slice, uniform<ushort> image ) {
+    switch(_texType & MPSImageType_texelFormatMask)
+    {
+        case MPSImageType_texelFormatBFloat16:
+            v = MPSConvertToBFloat16AsUnorm16(v);
+            break;
+        default:
+            break;
+    }
+
     __MPS_DEST_TEX_TYPE_SELECT( _img.write(v,where),
                                 _imgA.write(v, where, slice),
                                 _Aimg[image].write(v, where),
@@ -465,7 +600,15 @@
 }
 
 //void    write( _vec4 v, uint2 where, uint slice, uniform<uint> image );
-template<class _type, class _type4> void _MPSDestImage<_type, _type4>::write( _type4 v, uint2 where, uint slice, uniform<uint> image ) {
+template<class _type, class _type4> __attribute__((__always_inline__)) void _MPSDestImage<_type, _type4>::write( _type4 v, uint2 where, uint slice, uniform<uint> image ) {
+    switch(_texType & MPSImageType_texelFormatMask)
+    {
+        case MPSImageType_texelFormatBFloat16:
+            v = MPSConvertToBFloat16AsUnorm16(v);
+            break;
+        default:
+            break;
+    }
     __MPS_DEST_TEX_TYPE_SELECT( _img.write(v,where),
                                 _imgA.write(v, where, slice),
                                 _Aimg[image].write(v, where),
@@ -508,21 +651,63 @@
 #   define __MPS_DEST_IMAGE_PARAMS(_name)     _name, _name##A, kMPSDestTextureType, _name ## Info
 #endif
 
+#define GET_GLOBALID_DIVISOR(_name)  ((_name ## Info).idiv)
 
-//  _func           function name to inline
-//  _access         read or sample
-//  _type           float or half
-#   define __MPS_MAKE_CUSTOM_KERNEL( _func, _access, _type)                                                                                                 \
-    kernel void _func ## _MPSCustomV1_ ## _ ##_access ## _ ##  _type (                                                                   \
+/*! @abstract   __MPS_MAKE_CUSTOM_KERNEL -- macro to construct custom kernel
+ *  @discussion MPS custom kernels insert a wrapper kernel around your function to abstract away code complication
+ *              that arises from the diversity of hardware and MTLResource types. This wrapper is also intended to
+ *              provide some limited ability to automatically adapt to ever changing MPS best practices and
+ *              hardware landscape. The wrapper is versioned to reduce maintenance.
+ *
+ *              Caution: The custom kernel was delayed two major operating systems because we couldn't be sure
+ *              it would work properly the following year -- and in fact it would not have. This remains a
+ *              continuing risk. MPS workarounds to keep this feature operating may be very performance costly.
+ *              This feature is intended for use by application developers that are able to commit to
+ *              ongoing maintenance of this segment of their application in exchange for the simplification custom
+ *              kernels allow elsewhere. This interface is more likely than most to be deprecated in the future.
+ *
+ *  @param      _func           function to inline (e.g. MyFunc)
+ *              @code
+ *                  Example:
+ *                      #include <MetalPerformanceShaders/MPSKernelTypes.h>
+ *                      void MyFunc<class srcTexAccess, class scalarType, class vectorType2, class vectorType3, class vectorType4>
+ *                          (   _MPSSrcImage<scalarType, srcTexAccess, vectorType4> & src,
+ *                              _MPSDestImage<scalarType, vectorType4> & dest,
+ *                              device void * __nullable userData,                 // put whatever you want in here
+ *                              threadgroup void * __nullabe threadgroupData,      // threadgroup memory if you needed any
+ *                              ThreadgroupInfo & threadgroupInfo )
+ *                      {
+ *                          ushort sliceCount = dest.get_slices( threadgroupInfo.imageID );
+ *
+ *                          // Note: striding this way through memory is not usually the best thing for caches
+ *                          //       It is often a performance improvement to have each thread produce 2-4
+ *                          //       destination texels that are spatially adjacent in the X,Y plane. Some
+ *                          //       computation for the different result texels may also be identical and
+ *                          //       can be optimized away.
+ *                          for( ushort slice = 0; i < sliceCount; slice++ )
+ *                          {
+ *                              // simple copy
+ *                              vectorType4 texel = src.read(threadgroupInfo.globalID, slice, threadgroupInfo.imageID);
+ *                              dest.write( texel, threadgroupInfo.globalID, slice, threadgroupInfo.imageID);
+ *                          }
+ *                      }
+ *
+ *                      MPS_MAKE_CUSTOM_KERNELS(MyFunc);
+ *              @endcode
+ *  @param _access      read or sample
+ *  @param _type        float or half
+ */
+#   define __MPS_MAKE_CUSTOM_KERNEL( _func, _access, _type, _userDatType)                                                                                                 \
+    kernel void _func ## _MPSCustomV1_ ##_access ## _ ##  _type (                                                                                      \
         __MPS_DEST_IMAGE_ARG( dest, _type),                                                                                                                 \
         __MPS_SRC_IMAGE_ARG( src, _access, _type, 1 ),                                                                                                      \
-        device void * userData [[buffer(MPSCustomKernelIndexUserDataIndex)]],                                                                                    \
-        threadgroup void * threadgroupData [[threadgroup(MPSCustomKernelIndexUserDataIndex)]],                                                                   \
+        constant _userDatType * userData [[buffer(MPSCustomKernelIndexUserDataIndex)]], /* indirect argument buffer */                                                                   \
+        threadgroup void * threadgroupData [[threadgroup(MPSCustomKernelIndexUserDataIndex)]],                                                              \
         ushort3 globalID [[thread_position_in_grid]],                                                                                                       \
         ushort3 threadgroupID [[threadgroup_position_in_grid]],                                                                                             \
         ushort3 localID [[thread_position_in_threadgroup]] )                                                                                                \
     {                                                                                                                                                       \
-        if( any(globalID >= destInfo.gridSize.xyz) )  return;                                                                                               \
+        if( any(globalID >= destInfo.clipSize.xyz) )  return;                                                                                               \
         ThreadgroupInfo threadgroupInfo = MPSInitThreadgroupInfo( globalID, threadgroupID, localID, destInfo );                                             \
         _MPSSrcImage<_type, access::_access, _type ## 4> srcImage( __MPS_SRC_IMAGE_PARAMS(src, 1));                                                         \
         _MPSDestImage<_type, _type ## 4> destImage( __MPS_DEST_IMAGE_PARAMS(dest));                                                                         \
@@ -531,9 +716,9 @@
     }
 
 
-#   define MPS_MAKE_CUSTOM_KERNELS(_funcName)                                       \
-    __MPS_MAKE_CUSTOM_KERNEL( _funcName, sample, half)                              \
-    __MPS_MAKE_CUSTOM_KERNEL( _funcName, sample, float)
+#   define MPS_MAKE_CUSTOM_KERNELS(_funcName, _userDatType)                                       \
+    __MPS_MAKE_CUSTOM_KERNEL( _funcName, sample, half, _userDatType)                              \
+    __MPS_MAKE_CUSTOM_KERNEL( _funcName, sample, float, _userDatType)
 
 
 
@@ -544,21 +729,18 @@
 typedef uint32_t MPSFunctionConstantInMetal;
 static const MPSFunctionConstant    MPSFunctionConstantNone = -1LL;
 
-
 #   ifdef __cplusplus
-static inline MPSFunctionConstant MPSMakeFunctionConstant( uint16_t    userValue,
-                                                           MPSImageType destType,
+static inline MPSFunctionConstant MPSMakeFunctionConstant( MPSImageType destType,
                                                            MPSImageType src1Type,
                                                            MPSImageType src2Type = MPSImageType2d,
                                                            MPSImageType src3Type = MPSImageType2d,
                                                            MPSImageType src4Type = MPSImageType2d )
 {
-    MPSFunctionConstant result = uint32_t(destType) & 7;
-    result |= (uint32_t(src1Type) & 7) << 3;
-    result |= (uint32_t(src2Type) & 7) << 6;
-    result |= (uint32_t(src3Type) & 7) << 9;
-    result |= (uint32_t(src4Type) & 7) << 12;
-    result |= uint32_t(userValue) << 16;
+    MPSFunctionConstant result = uint32_t(destType) & MPSImageType_mask;
+    result |= (uint32_t(src1Type) & MPSImageType_mask) << 1 * MPSImageType_bitCount;
+    result |= (uint32_t(src2Type) & MPSImageType_mask) << 2 * MPSImageType_bitCount;
+    result |= (uint32_t(src3Type) & MPSImageType_mask) << 3 * MPSImageType_bitCount;
+    result |= (uint32_t(src4Type) & MPSImageType_mask) << 4 * MPSImageType_bitCount;
     return result;
 }
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h	2018-09-15 03:38:49.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h	2019-06-02 01:41:23.000000000 -0400
@@ -16,7 +16,7 @@
 
 /*! @class MPSKeyedUnarchiver
  *  @abstract A NSKeyedArchiver that supports the MPSDeviceProvider protocol for MPSKernel decoding */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSKeyedUnarchiver : NSKeyedUnarchiver <MPSDeviceProvider>
 
 /* Common NSKeyedUnarchiver methods */
@@ -24,18 +24,18 @@
                                 fromData:(NSData * __nonnull)data
                                   device: (__nonnull id <MTLDevice>) device
                                    error:(NSError * __nullable * __nullable)error
-        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 + (nullable id)unarchivedObjectOfClass:(__nonnull Class)cls
                               fromData:(NSData * __nonnull)data
                                 device: (__nonnull id <MTLDevice>) device
                                  error:(NSError * __nullable * __nullable)error
-        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 - (nonnull instancetype)initForReadingFromData: (NSData * __nonnull)data
                                         device: (__nonnull id <MTLDevice>) device
                                          error: (NSError * __nullable * __nullable)error
-        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /*! @abstract   Reports which device to use for unarchiving MPSKernels */
 -(__nonnull id <MTLDevice>) mpsMTLDevice;
@@ -56,27 +56,27 @@
 + (nullable id)unarchiveObjectWithData: (NSData * __nonnull)data NS_UNAVAILABLE;
 + (nullable id)unarchiveObjectWithData: (NSData *__nonnull)data
                                 device: (__nonnull id <MTLDevice>) device
-        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -unarchivedObjectOfClass:fromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0));
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -unarchivedObjectOfClass:fromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0))  MPS_UNAVAILABLE(uikitformac);
 + (nullable id)unarchiveTopLevelObjectWithData:(NSData *__nonnull)data
                                          error:(NSError * __nullable * __nullable)error NS_UNAVAILABLE;
 + (nullable id)unarchiveTopLevelObjectWithData:(NSData *__nonnull)data
                                         device: (__nonnull id <MTLDevice>) device
                                          error:(NSError * __nullable * __nullable)error
-        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -unarchivedObjectOfClass:fromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0));
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -unarchivedObjectOfClass:fromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0))  MPS_UNAVAILABLE(uikitformac);
 
 + (nullable id)unarchiveObjectWithFile:(NSString * __nonnull)path NS_UNAVAILABLE;
 - (nonnull instancetype)initForReadingWithData:(NSData * __nonnull)data NS_UNAVAILABLE;
 
 + (nullable id)unarchiveObjectWithFile:(NSString * __nonnull)path
                                 device: (__nonnull id <MTLDevice>) device
-        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -initForReadingFromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0));
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -initForReadingFromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0))  MPS_UNAVAILABLE(uikitformac);
 
 - (nullable instancetype)initWithDevice: (__nonnull id <MTLDevice>) device
-        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -initForReadingFromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0));
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -initForReadingFromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0))  MPS_UNAVAILABLE(uikitformac);
 
 - (nonnull instancetype)initForReadingWithData:(NSData * __nonnull)data
                                         device: (__nonnull id <MTLDevice>) device
-        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -initForReadingFromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0));
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -initForReadingFromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0))  MPS_UNAVAILABLE(uikitformac);
 
 @end
     
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSMatrix.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSMatrix.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSMatrix.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSMatrix.h	2019-06-01 16:49:33.000000000 -0400
@@ -0,0 +1,653 @@
+//
+//  MPSMatrix.h
+//  MPS
+//
+//  Created by Ian Ollmann on 9/4/18.
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#ifndef MPSMatrix_h
+#define MPSMatrix_h
+
+/*!
+ *  @class      MPSMatrixDescriptor
+ *
+ *  @dependency This depends on Metal.framework
+ *
+ *  @discussion A MPSMatrixDescriptor describes the sizes, strides, and data type of a
+ *              an array of 2-dimensional matrices.  All storage is assumed to be in
+ *              "matrix-major".  See the description for MPSMatrix for further details.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+@interface MPSMatrixDescriptor: NSObject
+
+/*! @property   rows
+ *  @discussion The number of rows in a matrix.
+ */
+@property (readwrite, nonatomic) NSUInteger rows;
+
+/*! @property   columns
+ *  @discussion The number of columns in a matrix.
+ */
+@property (readwrite, nonatomic) NSUInteger columns;
+
+/*! @property   matrices
+ *  @discussion The number of matrices.
+ */
+@property (readonly, nonatomic) NSUInteger matrices MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+
+/*! @property   dataType
+ *  @discussion The type of the data which makes up the values of the matrix.
+ */
+@property (readwrite, nonatomic) MPSDataType dataType;
+
+/*! @property   rowBytes
+ *  @discussion The stride, in bytes, between corresponding elements of
+ *              consecutive rows.  Must be a multiple of the element size.
+ */
+@property (readwrite, nonatomic) NSUInteger rowBytes;
+
+/*! @property   matrixBytes
+ *  @discussion The stride, in bytes, between corresponding elements of
+ *              consecutive matrices.  Must be a multiple of rowBytes.
+ */
+@property (readonly, nonatomic) NSUInteger matrixBytes MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+
+/*!
+ *  @abstract   Create a MPSMatrixDescriptor with the specified dimensions and data type.
+ *
+ *  @param      rows                The number of rows of the matrix.
+ *
+ *  @param      columns             The number of columns of the matrix.
+ *
+ *  @param      rowBytes            The number of bytes between starting elements of consecutive
+ *                                  rows.  Must be a multiple of the element size.
+ *
+ *  @param      dataType            The type of the data to be stored in the matrix.
+ *
+ *  @discussion For performance considerations the optimal row stride may not necessarily be equal
+ *              to the number of columns in the matrix.  The MPSMatrix class provides a method which
+ *              may be used to determine this value, see the rowBytesForColumns API in the MPSMatrix
+ *              class.
+ *              The number of matrices described is initialized to 1.
+ */
++(__nonnull instancetype) matrixDescriptorWithDimensions: (NSUInteger)              rows
+                                                 columns: (NSUInteger)              columns
+                                                rowBytes: (NSUInteger)              rowBytes
+                                                dataType: (MPSDataType)             dataType
+MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use matrixDescriptorWithRows:columns:rowBytes:dataType instead.",
+                                      ios(10.0, 11.0), tvos(10.0, 11.0)) MPS_UNAVAILABLE(uikitformac);
+
++(__nonnull instancetype) matrixDescriptorWithRows: (NSUInteger)              rows
+                                           columns: (NSUInteger)              columns
+                                          rowBytes: (NSUInteger)              rowBytes
+                                          dataType: (MPSDataType)             dataType
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+/*!
+ *  @abstract   Create a MPSMatrixDescriptor with the specified dimensions and data type.
+ *
+ *  @param      rows                The number of rows of a single matrix.
+ *
+ *  @param      columns             The number of columns of a single matrix.
+ *
+ *  @param      matrices            The number of matrices in the MPSMatrix object.
+ *
+ *  @param      rowBytes            The number of bytes between starting elements of consecutive
+ *                                  rows.  Must be a multiple of the element size.
+ *
+ *  @param      matrixBytes         The number of bytes between starting elements of consecutive
+ *                                  matrices.  Must be a multiple of rowBytes.
+ *
+ *  @param      dataType            The type of the data to be stored in the matrix.
+ *
+ *  @discussion For performance considerations the optimal row stride may not necessarily be equal
+ *              to the number of columns in the matrix.  The MPSMatrix class provides a method which
+ *              may be used to determine this value, see the rowBytesForColumns API in the MPSMatrix
+ *              class.
+ */
++(__nonnull instancetype) matrixDescriptorWithRows: (NSUInteger)              rows
+                                           columns: (NSUInteger)              columns
+                                          matrices: (NSUInteger)              matrices
+                                          rowBytes: (NSUInteger)              rowBytes
+                                       matrixBytes: (NSUInteger)              matrixBytes
+                                          dataType: (MPSDataType)             dataType
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+/*!
+ *  @abstract   Return the recommended row stride, in bytes, for a given number of
+ *              columns.
+ *
+ *  @param      columns         The number of columns in the matrix for which the recommended
+ *                              row stride, in bytes, is to be determined.
+ *
+ *  @param      dataType        The type of matrix data values.
+ *
+ *  @discussion To achieve best performance the optimal stride between rows of a matrix is not
+ *              necessarily equivalent to the number of columns.  This method returns the row stride, in
+ *              bytes, which gives best performance for a given number of columns.  Using this row stride
+ *              to construct your array is recommended, but not required (provided that the stride
+ *              used is still large enough to allocate a full row of data).
+ */
++(size_t) rowBytesFromColumns: (NSUInteger) columns
+                     dataType: (MPSDataType) dataType
+MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Use rowBytesForColumns:dataType instead.",
+                                      ios(10.0, 11.0), tvos(10.0, 11.0)) MPS_UNAVAILABLE(uikitformac);
+
++(size_t) rowBytesForColumns:   (NSUInteger) columns
+                    dataType:   (MPSDataType) dataType
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+@end // MPSMatrixDescriptor
+
+/*!
+ *  @class      MPSVectorDescriptor
+ *
+ *  @dependency This depends on Metal.framework
+ *
+ *  @discussion A MPSVectorDescriptor describes the length and data type of a
+ *              an array of 1-dimensional vectors.  All vectors are stored as
+ *              contiguous arrays of data.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+@interface MPSVectorDescriptor: NSObject
+
+/*! @property   length
+ *  @discussion The number of elements in the vector.
+ */
+@property (readwrite, nonatomic) NSUInteger length;
+
+/*! @property   vectors
+ *  @discussion The number of vectors.
+ */
+@property (readonly, nonatomic) NSUInteger vectors;
+
+/*! @property   dataType
+ *  @discussion The type of the data which makes up the values of the vector.
+ */
+@property (readwrite, nonatomic) MPSDataType dataType;
+
+/*! @property   vectorBytes
+ *  @discussion The stride, in bytes, between corresponding elements of
+ *              consecutive vectors.  Must be a multiple of the element size
+ */
+@property (readonly, nonatomic) NSUInteger vectorBytes;
+
+/*!
+ *  @abstract   Create a MPSVectorDescriptor with the specified length and data type.
+ *
+ *  @param      length              The number of elements in a single vector.
+ *
+ *  @param      dataType            The type of the data to be stored in the vector.
+ *
+ *  @discussion Use this function for creating a descriptor of a MPSVector object
+ *              containing a single vector.
+ */
++(__nonnull instancetype) vectorDescriptorWithLength: (NSUInteger)              length
+                                            dataType: (MPSDataType)             dataType;
+
+/*!
+ *  @abstract   Create a MPSVectorDescriptor with the specified length and data type.
+ *
+ *  @param      length              The number of elements in a single vector.
+ *
+ *  @param      vectors             The number of vectors in the MPSVector object.
+ *
+ *  @param      vectorBytes         The number of bytes between starting elements of consecutive
+ *                                  vectors.
+ *
+ *  @param      dataType            The type of the data to be stored in the vector.
+ *
+ *  @discussion For performance considerations the optimal stride between vectors may not necessarily be equal
+ *              to the vector length.  The MPSVectorDescriptor class provides a method which
+ *              may be used to determine this value, see the vectorBytesForLength API.
+ */
++(__nonnull instancetype) vectorDescriptorWithLength: (NSUInteger)              length
+                                             vectors: (NSUInteger)              vectors
+                                         vectorBytes: (NSUInteger)              vectorBytes
+                                            dataType: (MPSDataType)             dataType;
+
+/*!
+ *  @abstract   Return the recommended stride, in bytes, to be used for an array
+ *              of vectors of a given length.
+ *
+ *  @param      length          The number of elements in a single vector.
+ *
+ *  @param      dataType        The type of vector data values.
+ *
+ *  @discussion To achieve best performance the optimal stride between vectors within an array of
+ *              vectors is not necessarily equivalent to the number of elements per vector.  This method
+ *              returns the stride, in bytes, which gives best performance for a given vector length.
+ *              Using this stride to construct your array is recommended, but not required (provided that
+ *              the stride used is still large enough to allocate a full vector of data).
+ */
++(size_t) vectorBytesForLength:   (NSUInteger) length
+                      dataType:   (MPSDataType) dataType;
+@end // MPSVectorDescriptor
+
+/*!
+ *  @class      MPSMatrix
+ *
+ *  @dependency This depends on Metal.framework
+ *
+ *  @discussion A MPSMatrix object describes a set of 2-dimensional arrays of data and provides storage
+ *              for its values.  MPSMatrix objects serve as inputs and outputs of MPSMatrixKernel
+ *              objects.
+ *
+ *              Implementation note:
+ *              A MPSMatrix object maintains its internal storage using a MTLBuffer object and thus
+ *              the same rules for maintaining coherency of a MTLBuffer's data between CPU memory and GPU
+ *              memory apply to a MPSMatrix.  An MPSMatrix object's data refers to an array of matrices.
+ *              Data is assumed to be ordered by matrix first, followed by row, followed by column.
+ *
+ *              For example, index [i,j] of the k'th matrix of an MPSMatrix is located at byte offset:
+ *                       k * matrixBytes + i * rowBytes + j * sizeof(dataType)
+ *
+ *               Where matrixBytes is a multiple of rowBytes at least equal to rows * rowBytes.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+@interface MPSMatrix: NSObject
+
+/*! @property   device
+ *  @discussion The device on which the MPSMatrix will be used.
+ */
+@property (readonly, retain, nonatomic, nonnull) id<MTLDevice> device;
+
+/*! @property   rows
+ *  @discussion The number of rows in a matrix in the MPSMatrix.
+ */
+@property (readonly, nonatomic) NSUInteger rows;
+
+/*! @property   columns
+ *  @discussion The number of columns in a matrix in the MPSMatrix.
+ */
+@property (readonly, nonatomic) NSUInteger columns;
+
+/*! @property   matrices
+ *  @discussion The number of matrices in the MPSMatrix.
+ */
+@property (readonly, nonatomic) NSUInteger matrices MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+
+/*! @property   dataType
+ *  @discussion The type of the MPSMatrix data.
+ */
+@property (readonly, nonatomic) MPSDataType dataType;
+
+/*! @property   rowBytes
+ *  @discussion The stride, in bytes, between corresponding elements of
+ *              consecutive rows.
+ */
+@property (readonly, nonatomic) NSUInteger rowBytes;
+
+/*! @property   matrixBytes
+ *  @discussion The stride, in bytes, between corresponding elements of
+ *              consecutive matrices.
+ */
+@property (readonly, nonatomic) NSUInteger matrixBytes MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+
+/*! @property   data
+ *  @discussion An MTLBuffer to store the data.
+ */
+@property (readonly, nonnull, nonatomic) id<MTLBuffer> data;
+
+/*!
+ *  @abstract   Initialize a MPSMatrix object with a MTLBuffer.
+ *
+ *  @param      buffer          The MTLBuffer object which contains the data to use for the
+ *                              MPSMatrix. May not be NULL.
+ *
+ *  @param      descriptor      The MPSMatrixDescriptor. May not be NULL.
+ *
+ *  @return     A valid MPSMatrix object or nil, if failure.
+ *
+ *  @discussion This function returns a MPSMatrix object which uses the supplied MTLBuffer.  The
+ *              dimensions and stride of the matrix are specified by the MPSMatrixDescriptor object.
+ *
+ *              The provided MTLBuffer must have enough storage to hold
+ *
+ *                  (descriptor.matrices-1) * descriptor.matrixBytes +
+ *                  (descriptor.rows-1) * descriptor.rowBytes +
+ *                   descriptor.columns * (element size) bytes.
+ *
+ */
+-(nonnull instancetype) initWithBuffer: (nonnull id<MTLBuffer>) buffer
+                            descriptor: (nonnull MPSMatrixDescriptor*) descriptor;
+
+/*!
+ *  @abstract   Initialize a MPSMatrix object with a MTLBuffer at a given offset.
+ *
+ *  @param      buffer      The MTLBuffer object which contains the data to use for the
+ *                          MPSMatrix.  May not be NULL.
+ *
+ *  @param      offset      The offset, in bytes, into the buffer at which the data begins.
+ *
+ *  @param      descriptor  The MPSMatrixDescriptor describing the shape of the matrix.
+ */
+-(nonnull instancetype) initWithBuffer: (nonnull id<MTLBuffer>) buffer
+                                offset: (NSUInteger) offset
+                            descriptor: (nonnull MPSMatrixDescriptor*) descriptor
+MPS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13));
+
+/*! @abstract   Initialize a MPSMatrix object with a descriptor. Allocate the buffer.
+ *  @param      device      The device with which it will be used
+ *  @param      descriptor  The shape and style of the matrix
+ *  @return     A valid MPSMatrix object or nil
+ *  @discussion The matrix object will be created, but the storage to hold the
+ *              matrix data will only be allocated when it is needed, typically
+ *              when the data property is invoked.  In conjunction
+ *              with -resourceSize, this will allow you to estimate storage needs
+ *              without actually creating the backing store for the matrix.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                            descriptor: (MPSMatrixDescriptor * __nonnull) descriptor;
+
+/*
+ * Use one of the above initialization methods instead.
+ */
+-(nonnull instancetype) init NS_UNAVAILABLE;
+
+
+/*! @abstract   Flush the underlying MTLBuffer from the device's caches, and invalidate any CPU caches if needed.
+ *  @discussion This will call [id <MTLBlitEncoder> synchronizeResource: ] on the matrix's MTLBuffer, if any.
+ *              This is necessary for all MTLStorageModeManaged resources. For other resources, including temporary
+ *              resources (these are all MTLStorageModePrivate), and buffers that have not yet been allocated, nothing is done.
+ *              It is more efficient to use this method than to attempt to do this yourself with the data property.
+ *  @param      commandBuffer       The commandbuffer on which to synchronize   */
+-(void) synchronizeOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+
+/*! @abstract       Get the number of bytes used to allocate underyling MTLResources
+ *  @discussion     This is the size of the backing store of underlying MTLResources.
+ *                  It does not include all storage used by the object, for example
+ *                  the storage used to hold the MPSMatrix instantiation and MTLBuffer
+ *                  is not included. It only measures the size of the allocation used
+ *                  to hold the matrix data in the buffer. This value is subject to
+ *                  change between different devices and operating systems.
+ *
+ *                  Except when -initWithBuffer:descriptor: is used, most MPSMatrixes are allocated
+ *                  without a backing store. The backing store is allocated lazily when
+ *                  it is needed, typically when the .texture property is called.
+ *                  Consequently, in most cases, it should be inexpensive to make
+ *                  a MPSImage to see how much memory it will need, and release it
+ *                  if it is too large.
+ *
+ *                  This method may fail in certain circumstances, such as when the
+ *                  MPSImage is created with -initWithTexture:featureChannels:. In
+ *                  such cases, 0 will be returned.
+ */
+-(NSUInteger)  resourceSize
+MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+
+@end // MPSMatrix
+
+/*!
+ *  @class      MPSVector
+ *
+ *  @dependency This depends on Metal.framework
+ *
+ *  @discussion A MPSVector object describes a 1-dimensional array of data and provides storage
+ *              for its values.  Some MPSMatrixKernel objects operate on MPSVector objects
+ *              for convenience.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+@interface MPSVector: NSObject
+
+/*! @property   device
+ *  @discussion The device on which the MPSVector will be used.
+ */
+@property (readonly, retain, nonatomic, nonnull) id<MTLDevice> device;
+
+/*! @property   length
+ *  @discussion The number of elements in the vector.
+ */
+@property (readonly, nonatomic) NSUInteger length;
+
+/*! @property   vectors
+ *  @discussion The number of vectors in the MPSVector.
+ */
+@property (readonly, nonatomic) NSUInteger vectors;
+
+/*! @property   dataType
+ *  @discussion The type of the MPSVector data.
+ */
+@property (readonly, nonatomic) MPSDataType dataType;
+
+/*! @property   vectorBytes
+ *  @discussion The stride, in bytes, between corresponding elements of
+ *              consecutive vectors.
+ */
+@property (readonly, nonatomic) NSUInteger vectorBytes;
+
+/*! @property   data
+ *  @discussion An MTLBuffer to store the data.
+ */
+@property (readonly, nonnull, nonatomic) id<MTLBuffer> data;
+
+/*!
+ *  @abstract   Initialize a MPSVector object with a MTLBuffer.
+ *
+ *  @param      buffer          The MTLBuffer object which contains the data to use for the
+ *                              MPSVector. May not be NULL.
+ *
+ *  @param      descriptor      The MPSVectorDescriptor. May not be NULL.
+ *
+ *  @return     A valid MPSVector object or nil, if failure.
+ *
+ *  @discussion This function returns a MPSVector object which uses the supplied MTLBuffer.  The
+ *              length, number of vectors, and stride between vectors are specified by the
+ *              MPSVectorDescriptor object.
+ *
+ *              The provided MTLBuffer must have enough storage to hold
+ *
+ *                  (descriptor.vectors-1) * descriptor.vectorBytes +
+ *                   descriptor.length * (element size) bytes.
+ *
+ */
+-(nonnull instancetype) initWithBuffer: (nonnull id<MTLBuffer>) buffer
+                            descriptor: (nonnull MPSVectorDescriptor*) descriptor;
+
+/*!
+ *  @abstract   Initialize a MPSVector object with a MTLBuffer and an offset.
+ *
+ *  @param      buffer  The MTLBuffer containing the data.
+ *
+ *  @param      offset  The offset, in bytes, into the buffer at which data begins.
+ *
+ *  @param      descriptor  The MPSVectorDescriptor.
+ */
+-(nonnull instancetype) initWithBuffer: (nonnull id<MTLBuffer>) buffer
+                                offset: (NSUInteger) offset
+                            descriptor: (nonnull MPSVectorDescriptor*) descriptor
+MPS_AVAILABLE_STARTING( macos(10.15), ios(13), uikitformac(13), tvos(13));
+
+/*! @abstract   Initialize a lazily backed MPSVector object with a descriptor
+ *  @param      device      The device with which it will be used
+ *  @param      descriptor  The shape and style of the matrix
+ *  @return     A valid MPSVector object or nil
+ *  @discussion The vector object will be created, but the storage to hold the
+ *              vector data will only be allocated when it is needed, typically
+ *              when the data property is invoked.  In conjunction
+ *              with -resourceSize, this will allow you to estimate storage needs
+ *              without actually creating the backing store for the vector.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                            descriptor: (MPSVectorDescriptor * __nonnull) descriptor
+MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+
+/*
+ * Use the above initialization methods instead.
+ */
+-(nonnull instancetype) init NS_UNAVAILABLE;
+
+
+/*! @abstract   Flush the underlying MTLBuffer from the device's caches, and invalidate any CPU caches if needed.
+ *  @discussion This will call [id <MTLBlitEncoder> synchronizeResource: ] on the vector's MTLBuffer, if any.
+ *              This is necessary for all MTLStorageModeManaged resources. For other resources, including temporary
+ *              resources (these are all MTLStorageModePrivate), and buffers that have not yet been allocated, nothing is done.
+ *              It is more efficient to use this method than to attempt to do this yourself with the data property.
+ *  @param      commandBuffer       The commandbuffer on which to synchronize   */
+-(void) synchronizeOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+
+/*! @abstract       Get the number of bytes used to allocate underyling MTLResources
+ *  @discussion     This is the size of the backing store of underlying MTLResources.
+ *                  It does not include all storage used by the object, for example
+ *                  the storage used to hold the MPSVector instantiation and MTLBuffer
+ *                  is not included. It only measures the size of the allocation used
+ *                  to hold the vector data in the buffer. This value is subject to
+ *                  change between different devices and operating systems.
+ *
+ *                  Except when -initWithBuffer:descriptor: is used, most MPSVectors are allocated
+ *                  without a backing store. The backing store is allocated lazily when
+ *                  it is needed, typically when the .texture property is called.
+ *                  Consequently, in most cases, it should be inexpensive to make
+ *                  a MPSMatrix to see how much memory it will need, and release it
+ *                  if it is too large.
+ *
+ *                  This method may fail in certain circumstances, such as when the
+ *                  MPSMatrix is created with -initWithBuffer:descriptor:. In
+ *                  such cases, 0 will be returned.
+ */
+-(NSUInteger)  resourceSize
+MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+
+@end // MPSVector
+
+/*! @abstract A MPSMatrix allocated on GPU private memory.
+ *  @discussion It may alias one or more other MPSTemporaryMatrices. Undesired data destruction
+ *              due to aliasing is avoided using the readCount property.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+@interface MPSTemporaryMatrix : MPSMatrix
+
+/*!
+ *  @abstract   Initialize a MPSTemporaryMatrix for use on a MTLCommandBuffer
+ *  @param      commandBuffer       The MTLCommandBuffer on which the MPSTemporaryMatrix will be exclusively used
+ *  @param      matrixDescriptor    A valid MPSMatrixDescriptor describing the MPSMatrix format to create
+ *  @return     A valid MPSTemporaryMatrix.  The object is not managed by a NSAutoreleasePool. The object will be
+ *              released when the command buffer is committed. The underlying buffer will become invalid before
+ *              this time due to the action of the readCount property.  Please read and understand the use of
+ *              the readCount property before using this object.
+ */
++(nonnull instancetype) temporaryMatrixWithCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                        matrixDescriptor: (nonnull MPSMatrixDescriptor*) matrixDescriptor;
+
+/*!
+ *  @abstract       Help MPS decide which allocations to make ahead of time
+ *  @discussion     The buffer cache that underlies the MPSTemporaryMatrix can automatically allocate new storage as
+ *                  needed as you create new temporary matrices.  However, sometimes a more global view of what you
+ *                  plan to make is useful for maximizing memory reuse to get the most efficient operation.
+ *                  This class method hints to the cache what the list of matrices will be.
+ *
+ *                  It is never necessary to call this method. It is purely a performance and memory optimization.
+ *
+ *  @param commandBuffer        The command buffer on which the MPSTemporaryMatrix will be used
+ *  @param descriptorList       A NSArray of MPSMatrixDescriptor, indicating matrices that will be created
+ */
++(void) prefetchStorageWithCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                    matrixDescriptorList: (NSArray <MPSMatrixDescriptor*> * __nonnull) descriptorList;
+
+/* MPS can not make a temporary matrix with a outside buffer. Please use the above methods. */
+/*! @abstract *** unavailable */
+-(nonnull instancetype) initWithBuffer: (nonnull id<MTLBuffer>) buffer
+                            descriptor: (nonnull MPSMatrixDescriptor*) descriptor NS_UNAVAILABLE;
+
+/*!
+ *  @abstract       The number of times a temporary matrix may be read by a MPSMatrix... kernel
+ *                  before its contents become undefined.
+ *
+ *  @discussion     MPSTemporaryMatrices must release their underlying buffers for reuse
+ *                  immediately after last use. So as to facilitate *prompt* convenient
+ *                  memory recycling, each time a MPSTemporaryMatrix is read by a
+ *                  MPSMatrix... -encode... method, its readCount is automatically
+ *                  decremented. When the readCount reaches 0, the underlying buffer is
+ *                  automatically made available for reuse to MPS for its own needs and for
+ *                  other MPSTemporaryMatrices prior to return from the -encode.. function.
+ *                  The contents of the buffer become undefined at this time.
+ *
+ *                  By default, the readCount is initialized to 1, indicating a matrix that
+ *                  may be overwritten any number of times, but read only once.
+ *
+ *                  You may change the readCount as desired to allow MPSMatrixKernels to read
+ *                  the MPSTemporaryMatrix additional times. However, it is an error to change
+ *                  the readCount once it is zero. It is an error to read or write to a
+ *                  MPSTemporaryMatrix with a zero readCount. You may set the readCount to 0
+ *                  yourself to cause the underlying buffer to be returned to MPS. Writing
+ *                  to a MPSTemporaryMatrix does not adjust the readCount.
+ *
+ *                  The Metal API Validation layer will assert if a MPSTemporaryMatrix is
+ *                  deallocated with non-zero readCount to help identify cases when resources
+ *                  are not returned promptly.
+ */
+@property (readwrite, nonatomic)  NSUInteger  readCount;
+
+@end
+
+/*! @abstract A MPSVector allocated on GPU private memory.
+ *  @discussion It may alias one or more other MPSTemporaryVector objects. Undesired data destruction
+ *              due to aliasing is avoided using the readCount property.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+@interface MPSTemporaryVector : MPSVector
+/*!
+ *  @abstract   Initialize a MPSTemporaryVector for use on a MTLCommandBuffer
+ *  @param      commandBuffer       The MTLCommandBuffer on which the MPSTemporaryMatrix will be exclusively used
+ *  @param      descriptor    A valid MPSVectorDescriptor describing the MPSVector format to create
+ *  @return     A valid MPSTemporaryVector.  The object is not managed by a NSAutoreleasePool. The object will be
+ *              released when the command buffer is committed. The underlying buffer will become invalid before
+ *              this time due to the action of the readCount property.  Please read and understand the use of
+ *              the readCount property before using this object.
+ */
++(nonnull instancetype) temporaryVectorWithCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                              descriptor: (nonnull MPSVectorDescriptor*) descriptor;
+
+/*!
+ *  @abstract       Help MPS decide which allocations to make ahead of time
+ *  @discussion     The buffer cache that underlies the MPSTemporaryVector can automatically allocate new storage as
+ *                  needed as you create new temporary vectors.  However, sometimes a more global view of what you
+ *                  plan to make is useful for maximizing memory reuse to get the most efficient operation.
+ *                  This class method hints to the cache what the list of matrices will be.
+ *
+ *                  It is never necessary to call this method. It is purely a performance and memory optimization.
+ *
+ *  @param commandBuffer        The command buffer on which the MPSTemporaryVector will be used
+ *  @param descriptorList       A NSArray of MPSVectorDescriptor objects, indicating vectors that will be created
+ */
++(void) prefetchStorageWithCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                          descriptorList: (NSArray <MPSVectorDescriptor*> * __nonnull) descriptorList;
+
+/* MPS can not make a temporary vector with an outside buffer. Please use the above methods. */
+/*! @abstract *** unavailable */
+-(nonnull instancetype) initWithBuffer: (nonnull id<MTLBuffer>) buffer
+                            descriptor: (nonnull MPSVectorDescriptor*) descriptor NS_UNAVAILABLE;
+
+/*!
+ *  @abstract       The number of times a temporary vector may be read by a MPSMatrix... kernel
+ *                  before its contents become undefined.
+ *
+ *  @discussion     MPSTemporaryVector objects must release their underlying buffers for reuse
+ *                  immediately after last use. So as to facilitate *prompt* convenient
+ *                  memory recycling, each time a MPSTemporaryVector is read by a
+ *                  MPSMatrix... -encode... method, its readCount is automatically
+ *                  decremented. When the readCount reaches 0, the underlying buffer is
+ *                  automatically made available for reuse to MPS for its own needs and for
+ *                  other MPSTemporaryVector objects prior to return from the -encode.. function.
+ *                  The contents of the buffer become undefined at this time.
+ *
+ *                  By default, the readCount is initialized to 1, indicating a matrix that
+ *                  may be overwritten any number of times, but read only once.
+ *
+ *                  You may change the readCount as desired to allow MPSMatrix kernels to read
+ *                  the MPSTemporaryVector additional times. However, it is an error to change
+ *                  the readCount once it is zero. It is an error to read or write to a
+ *                  MPSTemporaryVector with a zero readCount. You may set the readCount to 0
+ *                  yourself to cause the underlying buffer to be returned to MPS. Writing
+ *                  to a MPSTemporaryVector does not adjust the readCount.
+ *
+ *                  The Metal API Validation layer will assert if a MPSTemporaryVector is
+ *                  deallocated with non-zero readCount to help identify cases when resources
+ *                  are not returned promptly.
+ */
+@property (readwrite, nonatomic)  NSUInteger  readCount;
+
+@end    // MPSTemporaryVector
+
+
+#endif /* MPSMatrix_h */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSNDArray.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSNDArray.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSNDArray.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSNDArray.h	2019-06-01 16:49:33.000000000 -0400
@@ -0,0 +1,468 @@
+//
+//  MPSNDArray.h
+//  MPSCore
+//
+//  Created by Ian Ollmann on 11/16/18.
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#ifndef MPSNDArray_h
+#define MPSNDArray_h
+
+#include <MPSCore/MPSCoreTypes.h>
+#import <Metal/MTLBuffer.h>
+#include <simd/simd.h>
+
+@class MPSMatrix;
+@class MPSMatrixDescriptor;
+@class MPSImage;
+typedef NSArray<MPSImage*>  MPSImageBatch;
+
+/*!
+ *  @class      MPSNDArrayDescriptor
+ *  @dependency This depends on Metal.framework
+ *  @abstract   A MPSNDArrayDescriptor object describes a attributes of MPSNDArray and is used to
+ *              create one (see MPSNDArray discussion below) */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSNDArrayDescriptor : NSObject
+
+/*! @abstract  Data Type of the MPSNDArray elements
+ */
+@property (readwrite, nonatomic)  MPSDataType dataType;
+
+/*! @abstract   The number of dimensions in the NDArray.
+ *  @discussion May not exceed 16. A 0-diumension MPSNDArray is a single scalar value.
+ *              Undefined dimensions are implicitly length 1. */
+@property (readwrite, nonatomic)  NSUInteger numberOfDimensions;
+
+/*! @abstract   The number of elements of type dataType in the indicated dimension.
+ *  @discussion If dimensionIndex >= numberOfDimensions, 1 will be returned.
+ *  @param      dimensionIndex  dimension the MPSNDArray for which to return the length
+ *  @return     The number of elements in that dimension. */
+-(NSUInteger)  lengthOfDimension: (NSUInteger)dimensionIndex;
+
+/*! @abstract      The slice dimensions for each dimension
+ *  @discusion     A slice is a subregion of a dimension. It is
+ *                 used to calve off a fraction of a larger NDArray.
+ *  @param         dimensionIndex           The index of the dimension
+ *  @return        Returns the slice range for the index. If the
+ *                 dimensionIndex >= numberOfDimensions, {0,1} is returned. */
+-(MPSDimensionSlice)   sliceRangeForDimension:  (NSUInteger) dimensionIndex;
+
+/*! @abstract      The slice dimensions for each dimension
+ *  @discusion     A slice is a subregion of a dimension. It is
+ *                 used to calve off a fraction of a larger NDArray.
+ *
+ *                 Default:  NSRange(0, lengthOfDimension(i))
+ *
+ *  @param         subRange                 The region of the slice
+ *  @param         dimensionIndex           The index of the dimension. Must be < numberOfDimensions */
+-(void)      sliceDimension: (NSUInteger) dimensionIndex
+               withSubrange: (MPSDimensionSlice) subRange;
+
+/*! @abstract    transpose two dimensions
+ *  @discusion   If the intention is to insert a length 1 dimension, increment the numberOfDimensions first.
+ *  @param       dimensionIndex  The first dimension. Must be < numberOfDimensions
+ *  @param       dimensionIndex2 The second dimension.  Must be < number of Dimensions. */
+-(void)     transposeDimension: (NSUInteger) dimensionIndex
+                 withDimension: (NSUInteger) dimensionIndex2;
+
+/*! @abstract    The new ordering of dimensions
+ *  @discussion  If a transpose is applied, it will change the order
+ *               of dimensions in the MPSNDArray. The default ordering is
+ *               {0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15}.  After a transpose
+ *               of dimensions 0 and 1, it will be: {1,0,2,3,4,5,6,7,8,9,10,11,12,13,14,15}     */
+-(vector_uchar16)   dimensionOrder;
+
+/*! @abstract   Create an MPSNDArrayDescriptor object for a given size of dimensions.
+ *  @discussion Sample code:
+ *   @code
+ *                // Creates an NDArrayDescriptor of dimensions [32, 6, 5, 3]
+ *                NSUInteger sizes[] = {3,5,6,32};
+ *                [ MPSNDArray descriptorWithDataType: MPSDataTypeFloat32
+ *                                     dimensionCount: 4
+ *                                     dimensionSizes: sizes ];    // array of numberOfDimensions dimensions. Starts with dimension 0
+ *   @endcode
+ *  @param      dataType           MPSDataType of elements in the MPSNDArray
+ *  @param      numberOfDimensions Number of dimensions in the NDArray. May not exceed 16.
+ *  @param      dimensionSizes     An array of NSUIntegers where dimension lengths provided by the user goes from fastest
+ *                                 moving to slowest moving dimension.
+ *                                 The product of all dimension lengths must be less than 2**31.
+ *                                 Additional system memory limits may apply
+ *  @return     A valid MPSNDArrayDescriptor object or nil, if failure. */
++(nonnull instancetype) descriptorWithDataType: (MPSDataType) dataType
+                                dimensionCount: (NSUInteger) numberOfDimensions
+                                dimensionSizes: (NSUInteger*__nonnull) dimensionSizes;
+
+/*! @abstract   A convenience function to create an MPSNDArrayDescriptor object for a given size of dimensions.
+ *  @discussion Sample code:
+ *   @code
+ *                // Creates an NDArrayDescriptor of dimensions [32, 6, 5, 3]
+ *                NSArray<NSNumber *> sizes = {@32,@6,@5,@3};
+ *                [ MPSNDArray descriptorWithDataType: MPSDataTypeFloat32
+ *                                              shape: &sizes];
+ *   @endcode
+ *  @param      dataType           MPSDataType of elements in the MPSNDArray
+ *  @param      shape              An array of NSUIntegers where dimension lengths provided by the user goes from slowest
+ *                                 moving to fastest moving dimension. This is same order as MLMultiArray in coreML and most frameworks in Python
+ *                                 The product of all dimension lengths must be less than 2**31.
+ *                                 Additional system memory limits may apply
+ *  @return     A valid MPSNDArrayDescriptor object or nil, if failure. */
++(nonnull instancetype) descriptorWithDataType: (MPSDataType) dataType
+                                         shape: (NSArray<NSNumber *> * _Nonnull) shape;
+
+
+/*! @abstract   Create an MPSNDArrayDescriptor object for a given size of dimensions.
+ *  @discussion     Sample code:
+ *   @code
+ *                // Creates an NDArrayDescriptor of dimensions [32, 5, 6, 3]
+ *                [ MPSNDArray descriptorWithDataType: MPSDataTypeFloat32
+ *                                     dimensionSizes: 3, 6, 5, 32, 0 //<--list terminator! ]; // array of numberOfDimensions dimensions. Starts with dimension 0
+ *   @endcode
+ *  @param      dataType           MPSDataType of elements in the MPSNDArray
+ *  @param      dimension0         The start of a 0-terminated variadric list of NSUIntegers where dimension lengths provided by the user goes from fastest
+ *                                 moving to slowest moving dimension.
+ *                                 The product of all dimension sizes must be less than 2**31.
+ *                                 Additional system memory limits may apply
+ *  @return     A valid MPSNDArrayDescriptor object or nil, if failure. */
++(nonnull instancetype) descriptorWithDataType: (MPSDataType) dataType
+                                dimensionSizes: (NSUInteger) dimension0, ...;
+
+/*! @abstract   Changes dimension sizes and number of dimensions on the current descriptor
+ *  @param      numberOfDimensions Number of dimensions in the NDArray. May not exceed 16.
+ *  @param      dimensionSizes     An array of NSUIntegers where dimension lengths provided by the user goes from fastest
+ *                                 moving to slowest moving dimension.
+ *                                 The product of all dimension lengths must be less than 2**31.
+ *                                 Additional system memory limits may apply
+ */
+-(void) reshapeWithDimensionCount: (NSUInteger) numberOfDimensions
+                   dimensionSizes: (NSUInteger*__nonnull) dimensionSizes;
+
+/*! @abstract   Changes dimension sizes and number of dimensions on the current descriptor
+ *  @param      shape              An array of NSUIntegers where dimension lengths provided by the user goes from slowest
+ *                                 moving to fastest moving dimension. This is same order as MLMultiArray in coreML and most frameworks in Python
+ *                                 The product of all dimension lengths must be less than 2**31.
+ *                                 Additional system memory limits may apply
+ */
+-(void) reshapeWithShape: (NSArray<NSNumber *> * _Nonnull) shape;
+
+/*! @abstract Use -descriptorWithDataType:... instead */
+-(nonnull instancetype) init NS_UNAVAILABLE;
+@end
+
+@class MPSKernel;
+@class MPSNDArray;
+
+@protocol MPSNDArrayAllocator <NSObject, NSSecureCoding, NSCopying>
+@required
+
+/*! @abstract   Create a new MPSNDArray
+ *  @discussion See class description for sample implementation
+ *  @param          cmdBuf      The MTLCommandBuffer on which the array will be initialized.
+ *                              cmdBuf.device encodes the MTLDevice.
+ *  @param          descriptor  A MPSNDArrayDescriptor containing the array parameters to use.
+ *                              This format is the result of your MPSPadding policy.
+ *  @param          kernel      The kernel that will overwrite the array returned by the filter.
+ *                              Note that the MPS implementations of this protocol don't need
+ *                              this field. It is provided for your convenience.
+ *
+ *  @return         A valid MPSNDArray or MPSTemporaryNDArray. It will be automatically released when the command buffer completes.
+ */
+-(MPSNDArray * __nonnull)  arrayForCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                                 arrayDescriptor: (MPSNDArrayDescriptor * __nonnull) descriptor
+                                          kernel: (MPSKernel * __nonnull) kernel;
+
+@end
+
+
+/*! @class      MPSNDArray
+ *  @abstract   A MPSNDArray object is a MTLBuffer based storage container for multi-dimensional data.
+ *  @discussion Operations on MPSNDArrays will commonly implicitly reshape the multidimensional
+ *              structure into a 2-dimensional structure by reinterpreting higher dimensions as a single dimensional
+ *              array of matrix rows. For example a [a, b, c, d] NDArray passed to a matrix multiplication may
+ *              be implicitly reinterpreted as a [a*b*c, d] matrix and a 2D matrix multiplication performed.
+ *              In practice, the major row (the dimension in which successive elements appear adjacent to one
+ *              another in memory) is the 0th dimension (represented as 'd' in the above example).  It has both a
+ *              dimension size indicating the number of elements and a storage size which may be slightly bigger
+ *              to allow for performance improvement arising from better data alignment in memory.  In principle,
+ *              the rowBytes may also be used to create a 0th-dimension slice out of a larger array stored in the
+ *              underlying MTLBuffer.
+ *
+ *              MPS will automatically manage the storage size of the major row ("rowBytes") though you may
+ *              set it in the descriptor if you have a need to do so. Generally, it should be at least a multiple
+ *              of 16 bytes.   Dimensions after the 0th are a densely packed array of rows of size rowBytes.
+ *              Thus, the 1st dimension is an array of rows. The 2nd dimension is an array of arrays of rows with
+ *              identical size, and so forth.  When the reduction to 2 dimensions is done, no data is moved. MPS
+ *              just reinterprets a higher order N-1 dimensions of matrix rows as a single large 1-dimensional
+ *              array of rows.
+ *
+ *              It is a common desire to reorder the dimensions of NDArrays or define a subregion thereof. A transpose
+ *              or slice operation is performed by making a MPSNDArray view of the original. The dimensions to transpose
+ *              or slice are given by the descriptor for the new view. If both a transpose and slice operation are defined,
+ *              then the slice is performed first and the result of the slice is transposed. Because many MPS kernels can
+ *              operate on transposed data at speed, MPS will usually defer doing a physical transpose operation until later,
+ *              when it becomes clear that one is actually required. For this reason, conversions to formats that do not
+ *              support deferred transposes and slices such as MPSMatrix MPSVector view or using -exportWithCommandBuffer:
+ *              toBuffer:offset:rowStrides, may cause substantial new computation to be done and new memory to be allocated.
+ *              These should be avoided except when necessary.  As a general rule, transposes that do not involve the 0th
+ *              dimension should be able to be handled by nearly everything natively. MPSNDArrayMatrixMultiplication and reductions
+ *              can handle 0th dimension transposes. Other filters may insert a physical repacking operation. If you wish
+ *              to force a physical repacking use MPSAliasingStrategyShallNotAlias. To avoid confusion with aliased NDArrays
+ *              the parent property is provided.  MPSNDArrays that alias share a common ancestor.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSNDArray : NSObject
+
+/*!     Get a well known <MPSNDArrayAllocator> that makes standard MTLBuffers */
++(nonnull id <MPSNDArrayAllocator>) defaultAllocator;
+
+/*! @abstract   A used specified string to help identify the array during debugging.
+ *  @discussion May be externally visible to tools like Instruments */
+@property (copy, atomic, nullable)  NSString *label;
+
+/*! @abstract  The type of data stored by each element in the array */
+@property (readonly, nonatomic)  MPSDataType dataType;
+
+/*! @abstract  The size of one element in the MPSNDArray */
+@property (readonly, nonatomic)  size_t dataTypeSize;
+
+/*! @abstract  Number of dimensions in the NDArray */
+@property (readonly, nonatomic)  NSUInteger numberOfDimensions;
+
+/*! @abstract    The number of elements in the dimension at dimensionIndex
+ *  @discussion     The dimension length is at least as large as the existing
+ *                  slice length.  Views of this MPSNDArray may have differing
+ *                  dimension lengths.
+ */
+-(NSUInteger)  lengthOfDimension: (NSUInteger)dimensionIndex;
+
+/*! @property device
+ *  @abstract The device on which the MSPNDArray may be used */
+@property (readonly, retain, nonatomic, nonnull)  id <MTLDevice>  device;
+
+
+/*! @abstract  Create a MPSNDArrayDescriptor that describes this MPSNDArray
+ *  @discussion The descriptor will describe the shape of the MPSNDArray
+ *              after all deferred slicing and transposes have completed.
+ *              A new descriptor is created each time to allow for
+ *              further customization of the descriptor by the application.
+ *  @return     A new autoreleased MPSNDArrayDescriptor that matches the
+ *              shape of the MPSNDArray, suitable for introduction of slice,
+ *              cast and transpose operations. */
+-(MPSNDArrayDescriptor * __nonnull) descriptor;
+
+
+/* @abstract Please use -initWithDevice:descriptor: instead */
+-(nonnull instancetype) init NS_UNAVAILABLE;
+
+/*! @abstract   Initialize an MPSNDArrayDescriptor object on a device
+ *              for given dimension sizes in descriptor.
+ *
+ *   @param      device          The device on which the data type will be created.
+ *
+ *   @param      descriptor      The MPSNDArrayDescriptor used for initializing the the NDArray
+ *
+ *   @return     A valid MPSNDArray object or nil, if failure. */
+-(nonnull instancetype) initWithDevice:(id<MTLDevice> _Nonnull) device
+                            descriptor:(MPSNDArrayDescriptor * _Nonnull) descriptor NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract   Create a 1-Dimensional length=1 NDArray to hold a scalar    */
+-(nonnull instancetype) initWithDevice:(id<MTLDevice> _Nonnull) device
+                                scalar:(double) value;
+
+/*! @abstract       Get the number of bytes used to allocate underyling MTLResources
+ *  @discussion     This is the size of the backing store of underlying MTLResources.
+ *                  It does not include all storage used by the object, for example
+ *                  the storage used to hold the MPSNDArray instantiation and MTLBuffer
+ *                  is not included. It only measures the size of the allocation used
+ *                  to hold the MPSNDArray data in the MTLBuffer. This value is subject to
+ *                  change between different devices and operating systems.
+ *
+ *                  Except when -initWithBuffer:descriptor: is used, most MPSNDArrays are allocated
+ *                  initiallly without a backing store. The backing store is allocated lazily when
+ *                  it is needed, typically when the MPSNDArray is written to the first time.
+ *                  Consequently, in most cases, it should be inexpensive to make
+ *                  a MPSImage to see how much memory it will need, and release it
+ *                  if it is too large.
+ */
+-(NSUInteger)  resourceSize;
+
+/*! @abstract   Make a new representation of a MPSNDArray with a slice, transpose or other change in property
+ *  @discussion If possible, the views will merely record the slice or transpose without performing the
+ *              operation. Many MPSKernels are able to operate on subregions of a MPSNDArray or operate on transposed
+ *              data, so making a new copy of the data for these operations would be wasteful.  A copy may be forced by
+ *              a change in dataType, rowBytes, or when using a view with a MPSKernel that does not support
+ *              the deferred operation. To force an operation to occur immediately, use MPSAliasingStrategyShallNotAlias
+ *              Otherwise, it is likely that the new MPSNDArray will share a MTLBuffer with the parent and alias
+ *              its memory.
+ *  @param      cmdBuf      The command buffer on which to perform physical copies if any are required
+ *  @param      descriptor  A MPSNDArrayDescriptor describing the shape of the new view of the data
+ *  @param      aliasing    A aliasing strategy to direct MPS how to respond to cases when aliasing can or can not
+ *                          be performed.
+ *  @return     A new MPSNDArray, if it is possible to make one. Otherwise nil is returned. The MPSNDArray is autoreleased. */
+-(MPSNDArray * __nullable)     arrayViewWithCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                                               descriptor: (MPSNDArrayDescriptor * _Nonnull) descriptor
+                                                 aliasing: (MPSAliasingStrategy) aliasing;
+
+/*! @abstract   The parent MPSNDArray that this object aliases
+ *  @discussion If the MPSNDArray was createrd as a array view of another MPSNDArray object, and aliases content
+ *              in the same MTLBuffer, the original MPSNDArray will be retained as the parent here. Two MPSNDArrays
+ *              alias if they share a common ancestor. Note that the parent may itself have a parent, and so forth. */
+@property (readonly, retain, nonatomic, nullable)  MPSNDArray *  parent;
+
+
+/*! @abstract   Do a GPU side copy of the contents of a MPSNDArray to a MTLBuffer
+ *  @discussion To do a transpose or slice as part of the operation, make a MPSNDArray view first that encodes that operation.
+ *  @param      cmdBuf      The command buffer on which to encode the operation
+ *  @param      buffer      The destination to overwrite
+ *  @param      destinationDataType The destination data type.
+ *  @param      offset      The byte offset to where the {0,0,0...}th element will be written
+ *  @param      rowStrides  An optional array of (numberOfDimensions-1) byte counts which describe
+ *                          the byte offset from position 0 of the respective dimension to position 1.  */
+-(void) exportDataWithCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                           toBuffer: (__nonnull id <MTLBuffer>) buffer
+                destinationDataType: (MPSDataType) destinationDataType
+                             offset: (NSUInteger) offset
+                         rowStrides: (NSInteger * __nullable) rowStrides;
+
+/*! @abstract   Do a GPU side copy of the contents of a MTLBuffer into a MPSNDArray
+ *  @discussion Copy data from provided buffer to the NDArray. Implicit transposes and slicing shall be honored.
+ *  @param      cmdBuf      The command buffer on which to encode the operation
+ *  @param      buffer      The destination to read from
+ *  @param      sourceDataType  The source data type.
+ *  @param      offset      The byte offset to where the {0,0,0...}th element will be written
+ *  @param      rowStrides  An optional array of (numberOfDimensions-1) byte counts which describe
+ *                          the byte offset from position 0 of the respective dimension to position 1.  */
+-(void) importDataWithCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                         fromBuffer: (__nonnull id <MTLBuffer>) buffer
+                     sourceDataType: (MPSDataType) sourceDataType
+                             offset: (NSUInteger) offset
+                         rowStrides: (NSInteger * __nullable) rowStrides;
+
+
+
+/*! @abstract   Do a GPU side copy of the contents of a MPSNDArray to a MPSImageBatch.
+ *  @discussion To do a transpose or slice as part of the operation, make a MPSNDArray view first that encodes that operation.
+ *              The shape of the array must be [ C, W, H, N, 1, 1, ... ], where C is dimension 0 (normally the fastest running index)
+ *              and is mapped to feature channels in the destination image, W and H are mapped to x and y coordinates in the destination
+ *              image and N is mapped to the image batch index. You can use arrayViewWithCommandBuffer: to transpose, slice and reshape
+ *              the source array to layout the data in the desired way for the image(s).
+ *
+ *  @param      cmdBuf      The command buffer on which to encode the operation/
+ *  @param      images      The destination images. NOTE: you can use [images subarrayWithRange:...] to get a sub-batch of images.
+ *  @param      offset      The offset to the image where to write - the size of the operation is defined by the source array.
+ *                          Note: offset.featureChannel must be multiple of four, otherwise results are undefined.
+ */
+
+-(void) exportDataWithCommandBuffer: (id <MTLCommandBuffer> _Nonnull) cmdBuf
+                           toImages: (MPSImageBatch * _Nonnull) images
+                             offset: (MPSImageCoordinate) offset;
+
+/*! @abstract   Do a GPU side copy of the contents of a MPSImageBatch into a MPSNDArray.
+ *  @discussion This reverses exportDataWithCommandBuffer:toImages: function.
+ *  @param      cmdBuf      The command buffer on which to encode the operation.
+ *  @param      images      The source images. NOTE: you can use [images subarrayWithRange:...] to get a sub-batch of images.
+ *  @param      offset      The offset to the image where to read - the size of the operation is defined by the destination array.
+ */
+-(void) importDataWithCommandBuffer: (id <MTLCommandBuffer> _Nonnull) cmdBuf
+                         fromImages: (MPSImageBatch * _Nonnull) images
+                             offset: (MPSImageCoordinate) offset;
+
+
+
+/*! @abstract       Copy bytes from MPSNDArray into buffer
+ *  @discussion     The dimensionality and size of the copy region is given by the size of the MPSNDArray
+ *                  For subregions, use a MPSNDArray view.
+ *  @param          buffer                  A pointer to memory where to write the data
+ *  @param          strideBytesPerDimension An optional array of numberOfDimensions sizes, which gives the distance
+ *                                          in bytes from one element to the next in that dimension in buffer. The first value
+ *                                          is typically dataTypeSize. The next is a row bytes. The next is 2d matrix bytes,
+ *                                          and so forth.  If the value is nil, these are calculated for you assuming that the
+ *                                          data is packed without additional space in between elements, rows, etc.
+ *                                          0 and negative values are permitted. */
+-(void) readBytes: (void*__nonnull) buffer
+      strideBytes: (NSInteger*__nullable) strideBytesPerDimension;
+
+
+/*! @abstract       Copy bytes from a buffer into the MPSNDArray
+ *  @discussion     The dimensionality and size of the copy region is given by the size of the MPSNDArray
+ *                  For subregions, use a MPSNDArray view.
+ *  @param          buffer                  A pointer to memory where to read the data
+ *  @param          strideBytesPerDimension An optional array of numberOfDimensions sizes, which gives the distance
+ *                                          in bytes from one element to the next in that dimension in buffer. The first value
+ *                                          is typically dataTypeSize. The next is a row bytes. The next is 2d matrix bytes,
+ *                                          and so forth.  If strideBytesPerDimension is nil, these are calculated for you assuming that the
+ *                                          data is packed without additional space in between elements, rows, etc.
+ *                                          0 and negative values are permitted. */
+-(void) writeBytes: (void*__nonnull) buffer
+       strideBytes: (NSInteger*__nullable) strideBytesPerDimension;
+
+
+/*! @abstract   Use a blit encoder if a discrete device to update CPU contents of underlying buffer with latest GPU value
+ *  @param      commandBuffer     The commandBuffer on which we transfer the contents. */
+-(void) synchronizeOnCommandBuffer:(id<MTLCommandBuffer> _Nonnull) commandBuffer;
+
+@end
+
+/*! @class MPSTemporaryNDArray
+ *  @abstract   A MPSNDArray that uses command buffer specific memory to store the array data
+ *  @discussion Temporary memory is command buffer specific memory, and is useful for MPSNDArray allocations
+ *              with limited lifetime within a single command buffer. Typically, most MPSNDArrays that
+ *              are not read or written to by the CPU or needed in other command buffers should be
+ *              MPSTemporaryNDArray. This will greatly reduce time spent allocating new memory, reduce memory usage
+ *              and help improve memory locality. */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSTemporaryNDArray : MPSNDArray
+
+/*!     Get a well known <MPSNDArrayAllocator> that makes temporary MTLBuffers */
++(nonnull id <MPSNDArrayAllocator>) defaultAllocator;
+
+/*!
+ *  @abstract   Initialize a MPSTemporaryNDArray for use on a MTLCommandBuffer
+ *  @param      commandBuffer       The MTLCommandBuffer on which the MPSTemporaryNDArray will be exclusively used
+ *  @param      descriptor          A valid MPSNDArrayDescriptor describing the MPSNDArray format to create
+ *  @return     A valid MPSTemporaryNDArray.  The object is not managed by a NSAutoreleasePool. The object will be
+ *              released when the command buffer is committed. The underlying buffer will become invalid before
+ *              this time due to the action of the readCount property.  Please read and understand the use of
+ *              the readCount property before using this object. */
++(nonnull instancetype) temporaryNDArrayWithCommandBuffer: (id <MTLCommandBuffer> _Nonnull) commandBuffer
+                                               descriptor: (MPSNDArrayDescriptor* _Nonnull) descriptor;
+
+
+/*! @abstract  Please use temporaryNDArrayWithCommandBuffer:descriptor: instead */
+-(nonnull instancetype) initWithDevice:(id<MTLDevice> _Nonnull) device
+                            descriptor:(MPSNDArrayDescriptor * _Nonnull) descriptor NS_UNAVAILABLE;
+
+
+/*!
+ *  @abstract       The number of times a temporary MPSNDArray may be read by a MPSNDArray... kernel
+ *                  before its contents become undefined.
+ *
+ *  @discussion     MPSTemporaryNDArrays must release their underlying buffers for reuse
+ *                  immediately after last use. So as to facilitate *prompt* convenient
+ *                  memory recycling, each time a MPSTemporaryNDArray is read by a
+ *                  MPSNDArray... -encode... method, its readCount is automatically
+ *                  decremented. When the readCount reaches 0, the underlying buffer is
+ *                  automatically made available for reuse to MPS for its own needs and for
+ *                  other MPSTemporaryNDArrays prior to return from the -encode.. function.
+ *                  The contents of the buffer become undefined at this time.
+ *
+ *                  By default, the readCount is initialized to 1, indicating a MPSNDArray that
+ *                  may be overwritten any number of times, but read only once.
+ *
+ *                  You may change the readCount as desired to allow MPSNDArrayKernels to read
+ *                  the MPSTemporaryNDArray additional times. However, it is an error to change
+ *                  the readCount once it is zero. It is an error to read or write to a
+ *                  MPSTemporaryNDArray with a zero readCount. You may set the readCount to 0
+ *                  yourself to cause the underlying buffer to be returned to MPS. Writing
+ *                  to a MPSTemporaryNDArray does not adjust the readCount.
+ *
+ *                  The Metal API Validation layer will assert if a MPSTemporaryNDArray is
+ *                  deallocated with non-zero readCount to help identify cases when resources
+ *                  are not returned promptly.
+ */
+@property (readwrite, nonatomic)  NSUInteger  readCount;
+
+@end
+
+#endif /* MPSNDArray_h */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h	2019-06-02 01:41:23.000000000 -0400
@@ -19,7 +19,7 @@
 @class MPSKernel;
 @class MPSImageDescriptor;
     
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSStateResourceList : NSObject
 /*! @abstract Init an empty autoreleased resource list */
 +(nonnull instancetype) resourceList;
@@ -62,9 +62,9 @@
     typedef NS_ENUM(NSUInteger, MPSStateResourceType)
 #endif
     {
-        MPSStateResourceTypeNone            MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(none)  = 0,
-        MPSStateResourceTypeBuffer          MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))  = 1,
-        MPSStateResourceTypeTexture         MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))  = 2,
+        MPSStateResourceTypeNone            MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) MPS_SWIFT_NAME(none)  = 0,
+        MPSStateResourceTypeBuffer          MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))  = 1,
+        MPSStateResourceTypeTexture         MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))  = 2,
     }
 #if defined(DOXYGEN)
     MPSStateResourceType
@@ -137,7 +137,7 @@
  *                  blit encoder, -synchronizeResource: can not encounter this problem because temporary
  *                  images and states live in GPU private memory and can not be read by the CPU.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSState : NSObject
 
 /******************************
@@ -180,13 +180,13 @@
  *  @param          resourceList The list of resources to create. */
 -(nonnull instancetype) initWithDevice: (__nonnull id <MTLDevice>) device
                           resourceList: (MPSStateResourceList * __nonnull) resourceList
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract       Initialize a temporary state to hold a number of textures and buffers
  *  @discussion     The textures occur first in sequence*/
  +(nonnull instancetype) temporaryStateWithCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
                                             resourceList: (MPSStateResourceList * __nonnull) resourceList
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
  
 /*! @abstract Create a state object with a list of MTLResources
  *  @discussion     Because MPS prefers deferred allocation of resources
@@ -318,7 +318,7 @@
  *              resources (these are all MTLStorageModePrivate), nothing is done.
  *  @param      commandBuffer       The commandbuffer on which to synchronize   */
 -(void) synchronizeOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
-            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract       Get the number of bytes used to allocate underyling MTLResources
  *  @discussion     This is the size of the backing store of underlying MTLResources.
@@ -341,7 +341,7 @@
  *                  which case 0 will be returned.
  */
 -(NSUInteger)  resourceSize
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 
 /*! @abstract       Determine padding and sizing of result images
@@ -455,7 +455,7 @@
  */
 @property (readonly, nonatomic, retain, nullable) id <MTLResource> resource
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use -resourceAtIndex:allocateMemory: instead",
-        macos(10.13, 10.13.4), ios(11.0,12.0), tvos(11.0, 12.0));
+        macos(10.13, 10.13.4), ios(11.0,12.0), tvos(11.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 
 @end
@@ -478,15 +478,15 @@
  *  @return  The number of different objects in the batch
  */
 NSUInteger MPSStateBatchIncrementReadCount( MPSStateBatch * __nullable batch, NSInteger amount )
-     MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+     MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
     
 /*! @abstract Call [MTLBlitEncoder synchronizeResource:] on unique resources */
 void MPSStateBatchSynchronize( MPSStateBatch * __nonnull batch, __nonnull id <MTLCommandBuffer> cmdBuf )
-    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract Call [MTLBlitEncoder resourceSize] on unique resources */
 NSUInteger MPSStateBatchResourceSize( MPSStateBatch * __nullable batch )
-    MPS_AVAILABLE_STARTING( macos(10.14.0), ios(12.0), tvos(12.0));
+    MPS_AVAILABLE_STARTING( macos(10.14.0), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 #ifdef __cplusplus
 }

```