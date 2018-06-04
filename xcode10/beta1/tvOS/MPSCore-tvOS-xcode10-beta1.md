#MPSCore.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCore.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCore.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCore.h	2018-04-25 16:13:37.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSCore.h	2018-05-30 21:11:02.000000000 -0700
@@ -15,6 +15,7 @@
 #import <MPSCore/MPSImage.h>
 #import <MPSCore/MPSKernel.h>
 #import <MPSCore/MPSState.h>
+#import <MPSCore/MPSKernelTypes.h>
 #import <MPSCore/MPSKeyedUnarchiver.h>
 
 #endif /* MPSCore_h */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h	2018-04-27 19:13:12.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSImage.h	2018-05-31 01:40:37.000000000 -0700
@@ -130,6 +130,10 @@
 void MPSImageBatchSynchronize( MPSImageBatch * __nonnull batch, __nonnull id <MTLCommandBuffer> cmdBuf )
             MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
+/*! @abstract Call [MTLBlitEncoder resourceSize] on unique resources and return sum*/
+NSUInteger MPSImageBatchResourceSize( MPSImageBatch * __nonnull batch )
+    MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+
 
 /*! @abstract       A class  that allocates new MPSImage or MPSTemporaryImage
  *  @discussion     Sometimes it is prohibitively costly for MPS to figure out how
@@ -734,7 +738,7 @@
  *              the the amount of memory used by your application.  Like malloc, MPS 
  *              maintains a heap of memory usable in a command buffer. Over the lifetime 
  *              of a command buffer, the same piece of memory may be reused many times. 
- *              This means that each time the same meory is reused, it aliases with previous
+ *              This means that each time the same memory is reused, it aliases with previous
  *              uses. If we aren't careful, we might find that needed data is overwritten
  *              by successive allocations. However, this is no different than accessing freed
  *              memory only to discover it doesn't contain what you thought it did anymore, 
@@ -878,8 +882,7 @@
                                         featureChannels: (NSUInteger) featureChannels
                             MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
-/*!
- *  @abstract       Help MPS decide which allocations to make ahead of time
+/*! @abstract       Help MPS decide which allocations to make ahead of time
  *  @discussion     The texture cache that underlies the MPSTemporaryImage can automatically allocate new storage as
  *                  needed as you create new temporary images.  However, sometimes a more global view of what you
  *                  plan to make is useful for maximizing memory reuse to get the most efficient operation.
@@ -887,6 +890,12 @@
  *
  *                  It is never necessary to call this method. It is purely a performance and memory optimization.
  *
+ *                  This method makes a conservative estimate of memory required and may not fully
+ *                  cover temporary memory needs, resulting in additional allocations later that could
+ *                  encounter pathological behavior, if they are too small. If the full extent and timing of the
+ *                  workload is known in advance, it is recommended that MPSHintTemporaryMemoryHighWaterMark() be
+ *                  used instead.
+ *
  *  @param commandBuffer        The command buffer on which the MPSTemporaryImages will be used
  *  @param descriptorList       A NSArray of MPSImageDescriptors, indicating images that will be created
  */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernelTypes.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernelTypes.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernelTypes.h	2018-02-24 16:34:09.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKernelTypes.h	2018-05-18 23:31:18.000000000 -0700
@@ -10,32 +10,22 @@
 #define MPSKernelTypes_h    1
 
 #define MPSFunctionConstantIndex               127
+#define MPSBatchSizeIndex                      126
+
 #if defined(__METAL_MACOS__) || MPS_TARGET_MAC || (defined (__i386__) || defined(__x86_64__))
 #    define MPSMaxTextures                     128
 #else
 #    define MPSMaxTextures                      32
 #endif
 
-#ifndef MPSMaxBatchSize
-#   if defined(__METAL_MACOS__) || MPS_TARGET_MAC || (defined (__i386__) || defined(__x86_64__))
-#       define MPSMaxBatchSize                    (MPSMaxTextures/4)
-#   else
-#       define MPSMaxBatchSize                     1 /*can't write to texture arrays*/
-#   endif
-#endif
-
 typedef enum
 {
-    MPSCustomKernelIndexDest = 0,
-    MPSCustomKernelIndexDestInfo = 0,
-    MPSCustomKernelIndexSrc1 = MPSMaxBatchSize,
-    MPSCustomKernelIndexSrc1Info = 1,
-    MPSCustomKernelIndexSrc2 = 2*MPSMaxBatchSize,
-    MPSCustomKernelIndexSrc2Info = 2,
-    MPSCustomKernelIndexSrc3 = 3*MPSMaxBatchSize,   // caution: may overlap with MPSCustomKernelIndexUserData
-    MPSCustomKernelIndexSrc3Info = 3,
+    MPSCustomKernelIndexDestIndex = 0,
+    MPSCustomKernelIndexSrc1Index = 1,
+    MPSCustomKernelIndexSrc2Index = 2,
+    MPSCustomKernelIndexSrc3Index = 3,   // caution: may overlap with MPSCustomKernelIndexUserDataIndex
     // ...
-    MPSCustomKernelIndexUserData = 30
+    MPSCustomKernelIndexUserDataIndex = 30
 }MPSCustomKernelIndex;
 
 /*! @abstract the [[function_constant(index)]] index where the kMPSConstant is passed to the kernel */
@@ -118,6 +108,7 @@
 using namespace metal;
 typedef uint32_t MPSFunctionConstant;
 constant MPSFunctionConstant  kMPSConstant [[function_constant(MPSFunctionConstantIndex)]];
+constant MPSFunctionConstant  MPSMaxBatchSize[[function_constant(MPSBatchSizeIndex)]];
 constant MPSImageType  kMPSDestTextureType = MPSImageType(kMPSConstant & 7);
 constant MPSImageType  kMPSSrc1TextureType = MPSImageType((kMPSConstant >> 3) & 7);
 constant MPSImageType  kMPSSrc2TextureType = MPSImageType((kMPSConstant >> 6) & 7);
@@ -126,7 +117,7 @@
 constant uint16_t      kMPSUserConstant = (kMPSConstant >> 16) & 0xffffU;
 
 
-template <typename T> using MPSTextureArray = array<T, MPSMaxBatchSize>;
+// template <typename T> using MPSTextureArray = array<T, MPSMaxBatchSize>;
 
 typedef struct
 {
@@ -194,22 +185,28 @@
 constant bool kMPSSrc2IsArray2d = (kMPSSrc2TextureType & MPSImageType_typeMask) == MPSImageTypeArray2d;
 constant bool kMPSSrc2IsArray2dArray = (kMPSSrc2TextureType & MPSImageType_typeMask) == MPSImageTypeArray2d_array;
 
+constant bool kMPSSrc3Is2d = (kMPSSrc3TextureType & MPSImageType_typeMask) == MPSImageType2d;
+constant bool kMPSSrc3Is2dArray = (kMPSSrc3TextureType & MPSImageType_typeMask) == MPSImageType2d_array;
+constant bool kMPSSrc3IsArray2d = (kMPSSrc3TextureType & MPSImageType_typeMask) == MPSImageTypeArray2d;
+constant bool kMPSSrc3IsArray2dArray = (kMPSSrc3TextureType & MPSImageType_typeMask) == MPSImageTypeArray2d_array;
+
+
 template <class _type, access _access, class _type4>
 class _MPSSrcImage
 {
     private:
     thread texture2d<_type, _access> &                          _img;
     thread texture2d_array<_type, _access> &                    _imgA;
-    thread MPSTextureArray<texture2d<_type, _access>> &         _Aimg;
-    thread MPSTextureArray<texture2d_array<_type, _access>> &   _AimgA;
+    array_ref<texture2d<_type, _access>>                        _Aimg;
+    array_ref<texture2d_array<_type, _access>>                  _AimgA;
     const int                                                   _texType;
     constant MPSCustomKernelSourceInfo &                        _info;
     
     public:
     _MPSSrcImage( thread texture2d<_type, _access> & img,
                   thread texture2d_array<_type, _access> & imgA,
-                  thread MPSTextureArray<texture2d<_type, _access>> & Aimg,
-                  thread MPSTextureArray<texture2d_array<_type, _access>> & AimgA,
+                  array_ref<texture2d<_type, _access>> Aimg,
+                  array_ref<texture2d_array<_type, _access>> AimgA,
                   const int texType,
                   constant MPSCustomKernelSourceInfo &info ) : _img(img), _imgA(imgA), _Aimg(Aimg), _AimgA(AimgA), _texType(texType), _info(info) { }
     
@@ -384,8 +381,8 @@
     thread texture2d<_type, access::write> &                            _img;
     thread texture2d_array<_type, access::write> &                      _imgA;
 #if defined(__METAL_MACOS__)    // writable arrays of texture are not an iOS feature
-    thread MPSTextureArray<texture2d<_type, access::write>> &           _Aimg;
-    thread MPSTextureArray<texture2d_array<_type, access::write>> &     _AimgA;
+    array_ref<texture2d<_type, access::write>>                          _Aimg;
+    array_ref<texture2d_array<_type, access::write>>                    _AimgA;
 #endif
     const int                                                           _texType;
     constant MPSCustomKernelInfo &                                      _info;
@@ -394,8 +391,8 @@
     _MPSDestImage(thread texture2d<_type, access::write> & img,
                   thread texture2d_array<_type, access::write> & imgA,
 #if defined(__METAL_MACOS__)    // writable arrays of texture are not an iOS feature
-                  thread MPSTextureArray<texture2d<_type, access::write>> & Aimg,
-                  thread MPSTextureArray<texture2d_array<_type, access::write>> & AimgA,
+                  array_ref<texture2d<_type, access::write>> Aimg,
+                  array_ref<texture2d_array<_type, access::write>> AimgA,
 #endif
                   const int texType,
                   constant MPSCustomKernelInfo &info ) : _img(img), _imgA(imgA),
@@ -483,30 +480,30 @@
 #define MPSDestImage    _MPSDestImage<MPSType, MPSType4>
 
 #   define __MPS_SRC_IMAGE_ARG( _name, _access, _type, _index  )                                                                                                                \
-        texture2d<_type, access::_access>  _name  [[texture(MPSCustomKernelIndexSrc##_index), function_constant(kMPSSrc##_index##Is2d)]],                                       \
-        texture2d_array<_type, access::_access>  _name##A  [[texture(MPSCustomKernelIndexSrc##_index), function_constant(kMPSSrc##_index##Is2dArray)]],                         \
-        MPSTextureArray<texture2d<_type, access::_access>> A##_name [[texture(MPSCustomKernelIndexSrc##_index), function_constant(kMPSSrc##_index##IsArray2d)]],                \
-        MPSTextureArray<texture2d_array<_type, access::_access>> A##_name##A [[texture(MPSCustomKernelIndexSrc##_index), function_constant(kMPSSrc##_index##IsArray2dArray)]],  \
-        constant MPSCustomKernelSourceInfo & _name##Info [[buffer(MPSCustomKernelIndexSrc##_index##Info)]]
+        texture2d<_type, access::_access>  _name  [[texture(MPSCustomKernelIndexSrc##_index##Index * MPSMaxBatchSize), function_constant(kMPSSrc##_index##Is2d)]],                                       \
+        texture2d_array<_type, access::_access>  _name##A  [[texture(MPSCustomKernelIndexSrc##_index##Index * MPSMaxBatchSize), function_constant(kMPSSrc##_index##Is2dArray)]],                         \
+        array_ref<texture2d<_type, access::_access>>  A##_name [[texture(MPSCustomKernelIndexSrc##_index##Index * MPSMaxBatchSize), function_constant(kMPSSrc##_index##IsArray2d)]] [[array_ref_size(MPSMaxBatchSize)]],                \
+        array_ref<texture2d_array<_type, access::_access>> A##_name##A [[texture(MPSCustomKernelIndexSrc##_index##Index * MPSMaxBatchSize), function_constant(kMPSSrc##_index##IsArray2dArray)]] [[array_ref_size(MPSMaxBatchSize)]],  \
+        constant MPSCustomKernelSourceInfo & _name##Info [[buffer(MPSCustomKernelIndexSrc##_index##Index)]]
 
 #   define __MPS_SRC_IMAGE_PARAMS(_name, _index)     _name, _name##A, A##_name, A##_name##A, kMPSSrc##_index##TextureType, _name##Info
 
 #if defined(__METAL_MACOS__)
 //  macOS:  use texture arrays
 #   define __MPS_DEST_IMAGE_ARG( _name, _type  )                                                                                                                \
-        texture2d<_type, access::write>  _name  [[texture(MPSCustomKernelIndexDest), function_constant(kMPSDestIs2d)]],                                         \
-        texture2d_array<_type, access::write>  _name ## A  [[texture(MPSCustomKernelIndexDest), function_constant(kMPSDestIs2dArray)]],                         \
-        MPSTextureArray<texture2d<_type, access::write>> A##_name [[texture(MPSCustomKernelIndexDest), function_constant(kMPSDestIsArray2d)]],                  \
-        MPSTextureArray<texture2d_array<_type, access::write>> A##_name##A [[texture(MPSCustomKernelIndexDest), function_constant(kMPSDestIsArray2dArray)]],    \
-        constant MPSCustomKernelInfo & _name ## Info [[buffer(MPSCustomKernelIndexDestInfo)]]
+        texture2d<_type, access::write>  _name  [[texture(MPSCustomKernelIndexDestIndex * MPSMaxBatchSize), function_constant(kMPSDestIs2d)]],                                         \
+        texture2d_array<_type, access::write>  _name ## A  [[texture(MPSCustomKernelIndexDestIndex * MPSMaxBatchSize), function_constant(kMPSDestIs2dArray)]],                         \
+        array_ref<texture2d<_type, access::write>> A##_name [[texture(MPSCustomKernelIndexDestIndex * MPSMaxBatchSize), function_constant(kMPSDestIsArray2d)]] [[array_ref_size(MPSMaxBatchSize)]],                  \
+        array_ref<texture2d_array<_type, access::write>> A##_name##A [[texture(MPSCustomKernelIndexDestIndex * MPSMaxBatchSize), function_constant(kMPSDestIsArray2dArray)]] [[array_ref_size(MPSMaxBatchSize)]],    \
+        constant MPSCustomKernelInfo & _name ## Info [[buffer(MPSCustomKernelIndexDestIndex)]]
 
 #   define __MPS_DEST_IMAGE_PARAMS(_name)     _name, _name##A, A##_name, A##_name##A, kMPSDestTextureType, _name ## Info
 #else
 //  not macOS: writable texture arrays are not a feature
 #   define __MPS_DEST_IMAGE_ARG( _name, _type  )                                                                                            \
-        texture2d<_type, access::write>  _name  [[texture(MPSCustomKernelIndexDest), function_constant(kMPSDestIs2d)]],                     \
-        texture2d_array<_type, access::write>  _name ## A  [[texture(MPSCustomKernelIndexDest), function_constant(kMPSDestIs2dArray)]],     \
-        constant MPSCustomKernelInfo & _name ## Info [[buffer(MPSCustomKernelIndexDestInfo)]]
+        texture2d<_type, access::write>  _name  [[texture(MPSCustomKernelIndexDestIndex * MPSMaxBatchSize), function_constant(kMPSDestIs2d)]],                     \
+        texture2d_array<_type, access::write>  _name ## A  [[texture(MPSCustomKernelIndexDestIndex * MPSMaxBatchSize), function_constant(kMPSDestIs2dArray)]],     \
+        constant MPSCustomKernelInfo & _name ## Info [[buffer(MPSCustomKernelIndexDestIndex)]]
 
 #   define __MPS_DEST_IMAGE_PARAMS(_name)     _name, _name##A, kMPSDestTextureType, _name ## Info
 #endif
@@ -516,11 +513,11 @@
 //  _access         read or sample
 //  _type           float or half
 #   define __MPS_MAKE_CUSTOM_KERNEL( _func, _access, _type)                                                                                                 \
-    kernel void _func ## _MPSCustomV1_ ## MPSMaxBatchSize ## _ ##_access ## _ ##  _type (                                                                   \
+    kernel void _func ## _MPSCustomV1_ ## _ ##_access ## _ ##  _type (                                                                   \
         __MPS_DEST_IMAGE_ARG( dest, _type),                                                                                                                 \
         __MPS_SRC_IMAGE_ARG( src, _access, _type, 1 ),                                                                                                      \
-        device void * userData [[buffer(MPSCustomKernelIndexUserData)]],                                                                                    \
-        threadgroup void * threadgroupData [[threadgroup(MPSCustomKernelIndexUserData)]],                                                                   \
+        device void * userData [[buffer(MPSCustomKernelIndexUserDataIndex)]],                                                                                    \
+        threadgroup void * threadgroupData [[threadgroup(MPSCustomKernelIndexUserDataIndex)]],                                                                   \
         ushort3 globalID [[thread_position_in_grid]],                                                                                                       \
         ushort3 threadgroupID [[threadgroup_position_in_grid]],                                                                                             \
         ushort3 localID [[thread_position_in_threadgroup]] )                                                                                                \
@@ -567,6 +564,10 @@
 
 #   endif /* __cplusplus */
 
+#ifdef __cplusplus
+extern "C" {
+#endif
+
 // a/b = (a * recip + addend) >> shift      imad(a, recip, addend) >> shift
 // valid for all uint16_t a and b
 // div/0 is returned as div/1
@@ -609,9 +610,39 @@
     return result;
 }
 
+typedef struct MPSCustomKernelArgumentCount
+{
+    unsigned long   destinationTextureCount;        ///< must be 1. Can't have 2 or more. If you have 0, this is 1.
+    unsigned long   sourceTextureCount;             ///< number of source textures. These textures will be scaled by batchCount.
+    unsigned long   broadcastTextureCount;          ///< number of source textures shared across all parts of a batch
+}MPSCustomKernelArgumentCount;
 
+/*! @abstract  maximum allowed batch size   */
+static inline unsigned long MPSGetCustomKernelMaxBatchSize( MPSCustomKernelArgumentCount  c ){ return (MPSMaxTextures - c.broadcastTextureCount) / (1 + c.sourceTextureCount);}
 
-#endif
+/*! @abstract  The index of the first destination texture argument   */
+static inline unsigned long MPSGetCustomKernelBatchedDestinationIndex( MPSCustomKernelArgumentCount c ){ return 0;}
+
+/*! @abstract  The index of the ith batched source texture argument  */
+static inline unsigned long MPSGetCustomKernelBatchedSourceIndex( MPSCustomKernelArgumentCount c, unsigned long sourceIndex )
+{
+    unsigned long maxBatchSize = MPSGetCustomKernelMaxBatchSize(c);
+    return (sourceIndex+1) * maxBatchSize;
+}
+
+/*! @abstract The index of the ith non-batched source texture argument.
+ *  @discussion  A non-batched source is one that is shared for all items in a batch   */
+static inline unsigned long MPSGetCustomKernelBroadcastSourceIndex( MPSCustomKernelArgumentCount c, unsigned long sourceIndex )
+{
+    unsigned long maxBatchSize = MPSGetCustomKernelMaxBatchSize(c);
+    return (c.sourceTextureCount+1) * maxBatchSize + sourceIndex;
+}
+
+#   ifdef __cplusplus
+}
+#   endif
+
+#endif /* __METAL_VERSION__ */
 
 
 #endif /* MPSKernelTypes_h */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h	2018-04-25 16:13:37.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSKeyedUnarchiver.h	2018-05-18 23:31:18.000000000 -0700
@@ -1,13 +1,13 @@
 //
-//  MPSKeyedArchiver.h
+//  MPSKeyedUnarchiver.h
 //  MPSCore
 //
 //  Created by Ian Ollmann on 1/23/18.
 //  Copyright © 2018 Apple. All rights reserved.
 //
 
-#ifndef MPSKeyedArchiver_h
-#define MPSKeyedArchiver_h
+#ifndef MPSKeyedUnarchiver_h
+#define MPSKeyedUnarchiver_h
 #ifdef __cplusplus
 extern "C" {
 #endif
@@ -20,29 +20,64 @@
 @interface MPSKeyedUnarchiver : NSKeyedUnarchiver <MPSDeviceProvider>
 
 /* Common NSKeyedUnarchiver methods */
++ (nullable id)unarchivedObjectOfClasses:(NSSet<Class> * __nonnull)classes
+                                fromData:(NSData * __nonnull)data
+                                  device: (__nonnull id <MTLDevice>) device
+                                   error:(NSError * __nullable * __nullable)error
+        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+
++ (nullable id)unarchivedObjectOfClass:(__nonnull Class)cls
+                              fromData:(NSData * __nonnull)data
+                                device: (__nonnull id <MTLDevice>) device
+                                 error:(NSError * __nullable * __nullable)error
+        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+
+- (nonnull instancetype)initForReadingFromData: (NSData * __nonnull)data
+                                        device: (__nonnull id <MTLDevice>) device
+                                         error: (NSError * __nullable * __nullable)error
+        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+
+/*! @abstract   Reports which device to use for unarchiving MPSKernels */
+-(__nonnull id <MTLDevice>) mpsMTLDevice;
+
+/* Unavailable API from superclass. */
++ (nullable id)unarchivedObjectOfClasses:(NSSet<Class> * __nonnull)classes
+                                fromData:(NSData * __nonnull)data
+                                   error:(NSError * __nullable * __nullable)error NS_UNAVAILABLE;
++ (nullable id)unarchivedObjectOfClass:(__nonnull Class)cls
+                              fromData:(NSData * __nonnull)data
+                                 error:(NSError * __nullable * __nullable)error NS_UNAVAILABLE;
+- (nonnull instancetype)init NS_UNAVAILABLE;
+- (nonnull instancetype)initForReadingFromData:(NSData * __nonnull)data
+                                         error:(NSError * __nullable * __nullable)error NS_UNAVAILABLE;
+
+
+/* Deprecated API. */
 + (nullable id)unarchiveObjectWithData: (NSData * __nonnull)data NS_UNAVAILABLE;
 + (nullable id)unarchiveObjectWithData: (NSData *__nonnull)data
-                                device: (__nonnull id <MTLDevice>) device;
+                                device: (__nonnull id <MTLDevice>) device
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -unarchivedObjectOfClass:fromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0));
 + (nullable id)unarchiveTopLevelObjectWithData:(NSData *__nonnull)data
                                          error:(NSError * __nullable * __nullable)error NS_UNAVAILABLE;
 + (nullable id)unarchiveTopLevelObjectWithData:(NSData *__nonnull)data
                                         device: (__nonnull id <MTLDevice>) device
-                                         error:(NSError * __nullable * __nullable)error;
+                                         error:(NSError * __nullable * __nullable)error
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -unarchivedObjectOfClass:fromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0));
 
 + (nullable id)unarchiveObjectWithFile:(NSString * __nonnull)path NS_UNAVAILABLE;
+- (nonnull instancetype)initForReadingWithData:(NSData * __nonnull)data NS_UNAVAILABLE;
+
 + (nullable id)unarchiveObjectWithFile:(NSString * __nonnull)path
-                                device: (__nonnull id <MTLDevice>) device;
+                                device: (__nonnull id <MTLDevice>) device
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -initForReadingFromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0));
 
-- (nullable instancetype)init NS_UNAVAILABLE;
-- (nullable instancetype)initWithDevice: (__nonnull id <MTLDevice>) device;
+- (nullable instancetype)initWithDevice: (__nonnull id <MTLDevice>) device
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -initForReadingFromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0));
 
-- (nonnull instancetype)initForReadingWithData:(NSData * __nonnull)data NS_UNAVAILABLE;
 - (nonnull instancetype)initForReadingWithData:(NSData * __nonnull)data
-                                        device: (__nonnull id <MTLDevice>) device;
-
+                                        device: (__nonnull id <MTLDevice>) device
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -initForReadingFromData:device:error: instead", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3,12.0));
 
-/*! @abstract   Reports which device to use for unarchiving MPSKernels */
--(__nonnull id <MTLDevice>) mpsMTLDevice;
 @end
     
     
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h	2018-02-24 16:34:09.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSCore.framework/Headers/MPSState.h	2018-05-18 23:31:18.000000000 -0700
@@ -484,6 +484,10 @@
 void MPSStateBatchSynchronize( MPSStateBatch * __nonnull batch, __nonnull id <MTLCommandBuffer> cmdBuf )
     MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
+/*! @abstract Call [MTLBlitEncoder resourceSize] on unique resources */
+NSUInteger MPSStateBatchResourceSize( MPSStateBatch * __nullable batch )
+    MPS_AVAILABLE_STARTING( macos(10.14.0), ios(12.0), tvos(12.0));
+
 #ifdef __cplusplus
 }
 #endif

```