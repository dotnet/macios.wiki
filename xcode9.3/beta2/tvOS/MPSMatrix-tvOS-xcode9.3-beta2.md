#MPSMatrix.framework
https://github.com/xamarin/xamarin-macios/issues/3553

``` diff
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixDecomposition.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixDecomposition.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixDecomposition.h	2018-01-10 22:27:56.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixDecomposition.h	2018-01-27 02:18:17.000000000 -0500
@@ -119,9 +119,9 @@
  *              are undefined.
  */
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                 sourceMatrix: (MPSMatrix const* __nonnull) sourceMatrix
-                 resultMatrix: (MPSMatrix* __nonnull) resultMatrix
-                 pivotIndices: (MPSMatrix* __nonnull) pivotIndices
+                 sourceMatrix: (MPSMatrix * __nonnull) sourceMatrix
+                 resultMatrix: (MPSMatrix * __nonnull) resultMatrix
+                 pivotIndices: (MPSMatrix * __nonnull) pivotIndices
                        status: (__nullable id <MTLBuffer>) status
 MPS_SWIFT_NAME(encode(commandBuffer:sourceMatrix:resultMatrix:pivotIndices:info:));
 
@@ -202,8 +202,8 @@
  *              are undefined.
  */
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                 sourceMatrix: (MPSMatrix const* __nonnull) sourceMatrix
-                 resultMatrix: (MPSMatrix* __nonnull) resultMatrix
+                 sourceMatrix: (MPSMatrix * __nonnull) sourceMatrix
+                 resultMatrix: (MPSMatrix * __nonnull) resultMatrix
                        status: (__nullable id <MTLBuffer>) status
 MPS_SWIFT_NAME(encode(commandBuffer:sourceMatrix:resultMatrix:status:));
 
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h	2018-01-10 23:23:41.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixFindTopK.h	2018-01-27 01:56:57.000000000 -0500
@@ -26,7 +26,8 @@
  *              rows and matrices in batch of the source matrix.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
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
@@ -160,9 +163,9 @@
  *              MPSDataTypeFloat32 or MPSDataTypeFloat16.
  */
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                  inputMatrix: (MPSMatrix const* __nonnull) inputMatrix
-            resultIndexMatrix: (MPSMatrix* __nonnull) resultIndexMatrix
-            resultValueMatrix: (MPSMatrix* __nonnull) resultValueMatrix
+                  inputMatrix: (MPSMatrix * __nonnull) inputMatrix
+            resultIndexMatrix: (MPSMatrix * __nonnull) resultIndexMatrix
+            resultValueMatrix: (MPSMatrix * __nonnull) resultValueMatrix
 MPS_SWIFT_NAME(encode(commandBuffer:inputMatrix:resultIndexMatrix:resultValueMatrix:));
 
 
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
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixMultiplication.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixMultiplication.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixMultiplication.h	2018-01-10 23:23:41.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixMultiplication.h	2018-01-27 02:18:17.000000000 -0500
@@ -183,9 +183,9 @@
  *              be processed.
  */
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                   leftMatrix: (MPSMatrix const* __nonnull) leftMatrix
-                  rightMatrix: (MPSMatrix const* __nonnull) rightMatrix
-                 resultMatrix: (MPSMatrix* __nonnull) resultMatrix
+                   leftMatrix: (MPSMatrix * __nonnull) leftMatrix
+                  rightMatrix: (MPSMatrix * __nonnull) rightMatrix
+                 resultMatrix: (MPSMatrix * __nonnull) resultMatrix
                     MPS_SWIFT_NAME(encode(commandBuffer:leftMatrix:rightMatrix:resultMatrix:));
 
 
@@ -298,9 +298,9 @@
  *              resultMatrixOrigin.z must be zero.
  */
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>)  commandBuffer
-                  inputMatrix: (MPSMatrix const* __nonnull)     inputMatrix
-                  inputVector: (MPSVector const* __nonnull)     inputVector
-                 resultVector: (MPSVector* __nonnull)           resultVector
+                  inputMatrix: (MPSMatrix * __nonnull)     inputMatrix
+                  inputVector: (MPSVector * __nonnull)     inputVector
+                 resultVector: (MPSVector * __nonnull)           resultVector
                     MPS_SWIFT_NAME(encode(commandBuffer:inputMatrix:inputVector:resultVector:));
 
 @end // MPSMatrixVectorMultiplication
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h	2018-01-10 23:23:41.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSoftMax.h	2018-01-27 02:21:13.000000000 -0500
@@ -106,8 +106,8 @@
  *              MPSDataTypeFloat32 or MPSDataTypeFloat16.
  */
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                  inputMatrix: (MPSMatrix const* __nonnull) inputMatrix
-                 resultMatrix: (MPSMatrix* __nonnull) resultMatrix
+                  inputMatrix: (MPSMatrix * __nonnull) inputMatrix
+                 resultMatrix: (MPSMatrix * __nonnull) resultMatrix
 MPS_SWIFT_NAME(encode(commandBuffer:inputMatrix:resultMatrix:));
 
 
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSolve.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSolve.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSolve.h	2018-01-10 23:09:18.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixSolve.h	2018-01-29 05:15:35.000000000 -0500
@@ -106,9 +106,9 @@
  *              primarySourceMatrixOrigin.
  */
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                 sourceMatrix: (MPSMatrix const* __nonnull) sourceMatrix
-          rightHandSideMatrix: (MPSMatrix const* __nonnull) rightHandSideMatrix
-               solutionMatrix: (MPSMatrix* __nonnull) solutionMatrix
+                 sourceMatrix: (MPSMatrix * __nonnull) sourceMatrix
+          rightHandSideMatrix: (MPSMatrix * __nonnull) rightHandSideMatrix
+               solutionMatrix: (MPSMatrix * __nonnull) solutionMatrix
 MPS_SWIFT_NAME(encode(commandBuffer:sourceMatrix:rightHandSideMatrix:solutionMatrix:));
 
 @end // MPSMatrixSolveTriangular
@@ -183,10 +183,10 @@
  *              sourceMatrix must be at least size order x order starting at primarySourceMatrixOrigin.
  */
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                 sourceMatrix: (MPSMatrix const* __nonnull) sourceMatrix
-          rightHandSideMatrix: (MPSMatrix const* __nonnull) rightHandSideMatrix
-                 pivotIndices: (MPSMatrix const* __nonnull) pivotIndices
-               solutionMatrix: (MPSMatrix* __nonnull) solutionMatrix
+                 sourceMatrix: (MPSMatrix * __nonnull) sourceMatrix
+          rightHandSideMatrix: (MPSMatrix * __nonnull) rightHandSideMatrix
+                 pivotIndices: (MPSMatrix * __nonnull) pivotIndices
+               solutionMatrix: (MPSMatrix * __nonnull) solutionMatrix
 MPS_SWIFT_NAME(encode(commandBuffer:sourceMatrix:rightHandSideMatrix:pivotIndices:solutionMatrix:));
 
 @end // MPSMatrixSolveLU
@@ -257,9 +257,9 @@
  *              sourceMatrix must be at least size order x order starting at primarySourceMatrixOrigin.
  */
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                 sourceMatrix: (MPSMatrix const* __nonnull) sourceMatrix
-          rightHandSideMatrix: (MPSMatrix const* __nonnull) rightHandSideMatrix
-               solutionMatrix: (MPSMatrix* __nonnull) solutionMatrix
+                 sourceMatrix: (MPSMatrix * __nonnull) sourceMatrix
+          rightHandSideMatrix: (MPSMatrix * __nonnull) rightHandSideMatrix
+               solutionMatrix: (MPSMatrix * __nonnull) solutionMatrix
 MPS_SWIFT_NAME(encode(commandBuffer:sourceMatrix:rightHandSideMatrix:solutionMatrix:));
 
 @end // MPSMatrixSolveCholesky
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h	2018-01-10 23:09:18.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSMatrix.framework/Headers/MPSMatrixTypes.h	2018-01-27 02:18:17.000000000 -0500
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
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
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
+    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
 @end // MPSMatrix
     
 /*!
@@ -406,11 +451,57 @@
 -(nonnull instancetype) initWithBuffer: (nonnull id<MTLBuffer>) buffer
                             descriptor: (nonnull MPSVectorDescriptor*) descriptor;
 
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
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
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
+-(void) synchronizeOnCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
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
+    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
 @end // MPSVector
     
 /*! @abstract A MPSMatrix allocated on GPU private memory. 

```