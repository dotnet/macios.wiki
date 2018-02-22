#MPSMatrix.framework
https://github.com/xamarin/xamarin-macios/issues/3553

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h	2017-10-27 19:45:46.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h	2018-01-04 19:55:03.000000000 -0500
@@ -26,7 +26,8 @@
  *              rows and matrices in batch of the source matrix.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
 @interface MPSMatrixFindTopK : MPSMatrixUnaryKernel
 
 /*! @property   sourceRows
@@ -119,10 +120,12 @@
  *
  *  @return     A valid MPSMatrixFindTopK object or nil, if failure.
  */
+
+// FIXME: Fix availability macros to 10.14 and 12.0 once we get there
 -(nonnull instancetype) initWithDevice: (nonnull id<MTLDevice>) device
                     numberOfTopKValues: (NSUInteger) numberOfTopKValues
-NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0) );
+NS_DESIGNATED_INITIALIZER;
+
 
 
 /*!
@@ -173,9 +176,10 @@
  *  @param      device      The MTLDevice on which to make the MPSMatrixFindTopK
  *  @return     A new MPSMatrixFindTopK object, or nil if failure.
  */
+
+// FIXME: Fix availability macros to 10.14 and 12.0 once we get there
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
-                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
 
 /*!
  *  @abstract   Make a copy of this kernel for a new device - @see MPSKernel
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h	2017-10-27 19:58:29.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h	2018-01-04 19:55:03.000000000 -0500
@@ -333,11 +333,56 @@
 -(nonnull instancetype) initWithBuffer: (nonnull id<MTLBuffer>) buffer
                             descriptor: (nonnull MPSMatrixDescriptor*) descriptor;
 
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
 /*
  * Use one of the above initialization methods instead.
  */
 -(nonnull instancetype) init NS_UNAVAILABLE;
 
+
+/*! @abstract   Flush the underlying MTLBuffer from the device's caches, and invalidate any CPU caches if needed.
+ *  @discussion This will call [id <MTLBlitEncoder> synchronizeResource: ] on the matrix's MTLBuffer, if any.
+ *              This is necessary for all MTLStorageModeManaged resources. For other resources, including temporary
+ *              resources (these are all MTLStorageModePrivate), and buffers that have not yet been allocated, nothing is done.
+ *              It is more efficient to use this method than to attempt to do this yourself with the data property.
+ *  @param      commandBuffer       The commandbuffer on which to synchronize   */
+-(void) synchronizeOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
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
+    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
+
 @end // MPSMatrix
     
 /*!
@@ -406,11 +451,55 @@
 -(nonnull instancetype) initWithBuffer: (nonnull id<MTLBuffer>) buffer
                             descriptor: (nonnull MPSVectorDescriptor*) descriptor;
 
+/*! @abstract   Initialize a lazily backed MPSMatrix object with a descriptor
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
+                            descriptor: (MPSVectorDescriptor * __nonnull) descriptor;
+
 /*
  * Use the above initialization methods instead.
  */
 -(nonnull instancetype) init NS_UNAVAILABLE;
 
+
+/*! @abstract   Flush the underlying MTLBuffer from the device's caches, and invalidate any CPU caches if needed.
+ *  @discussion This will call [id <MTLBlitEncoder> synchronizeResource: ] on the vector's MTLBuffer, if any.
+ *              This is necessary for all MTLStorageModeManaged resources. For other resources, including temporary
+ *              resources (these are all MTLStorageModePrivate), and buffers that have not yet been allocated, nothing is done.
+ *              It is more efficient to use this method than to attempt to do this yourself with the data property.
+ *  @param      commandBuffer       The commandbuffer on which to synchronize   */
+-(void) synchronizeOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer;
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
+    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
+
 @end // MPSVector
     
 /*! @abstract A MPSMatrix allocated on GPU private memory. 

```