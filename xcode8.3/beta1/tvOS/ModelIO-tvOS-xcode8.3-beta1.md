#ModelIO.framework

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAsset.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAsset.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAsset.h	2016-09-23 21:12:04.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAsset.h	2017-01-13 04:05:26.000000000 -0500
@@ -143,6 +143,42 @@
 + (BOOL)canExportFileExtension:(NSString *)extension;
 
 /*!
+ @property components
+ @abstract Allows applications to introspect the components on the asset.
+ */
+@property (nonatomic, readonly, copy) NSArray<id<MDLComponent>> *components;
+
+/*!
+ @method setComponent:forProtocol:
+ @abstract Extensible component support that allows user of ModelIO to customize
+ MDLAssets to fit their format and workflow.
+ */
+- (void)setComponent:(id<MDLComponent>)component forProtocol:(Protocol *)protocol;
+
+/*!
+ @method componentConformingToProtocol:
+ @abstract Extensible component support that allows user of ModelIO to customize
+ MDLAssets to fit their format and workflow.
+ */
+- (nullable id<MDLComponent>)componentConformingToProtocol:(Protocol *)protocol;
+
+/*!
+ @method objectForKeyedSubscript:
+ @abstract Allows shorthand [key] syntax for componentConformingToProtocol:.
+ @param key The protocol that the component conforms to.
+ @see componentConformingToProtocol:
+ */
+- (nullable id<MDLComponent>)objectForKeyedSubscript:(Protocol *)key;
+
+/*!
+ @method setObject:forKeyedSubscript:
+ @abstract Allows shorthand [key] syntax for setComponent:forProtocol:.
+ @param key The protocol that the component conforms to.
+ @see setComponent:forProtocol:
+ */
+- (void)setObject:(nullable id<MDLComponent>)obj forKeyedSubscript:(Protocol *)key;
+
+/*!
  @method childObjectsOfClass:
  @abstract Inspects an asset's hierarchy for objects of the specified class type
  @return returns an NSArray of all objects in the asset matching the requested class
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLMesh.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLMesh.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLMesh.h	2016-10-28 19:02:11.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLMesh.h	2017-01-13 05:19:55.000000000 -0500
@@ -519,7 +519,6 @@
                         subdivisionLevels:(unsigned int)subdivisionLevels
                                 allocator:(nullable id<MDLMeshBufferAllocator>)allocator;
 
-
 + (instancetype)newBoxWithDimensions:(vector_float3)dimensions
                             segments:(vector_uint3)segments
                         geometryType:(MDLGeometryType)geometryType
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLObject.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLObject.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLObject.h	2016-10-29 03:16:59.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLObject.h	2017-01-13 04:05:26.000000000 -0500
@@ -12,7 +12,6 @@
 NS_ASSUME_NONNULL_BEGIN
 
 @protocol MDLTransformComponent;
-
 /*!
  @class MDLObject
  @abstract Base class for object in a ModelIO asset hierarchy
@@ -24,6 +23,12 @@
 @interface MDLObject : NSObject<MDLNamed>
 
 /*!
+ @property components
+ @abstract Allows applications to introspect the components on the objects.
+ */
+@property (nonatomic, readonly, copy) NSArray<id<MDLComponent>> *components;
+
+/*!
  @method setComponent:forProtocol:
  @abstract Extensible component support that allows user of ModelIO to customize 
            MDLObjects to fit their format and workflow.
@@ -38,6 +43,22 @@
 - (nullable id<MDLComponent>)componentConformingToProtocol:(Protocol *)protocol;
 
 /*!
+ @method objectForKeyedSubscript:
+ @abstract Allows shorthand [key] syntax for componentConformingToProtocol:.
+ @param key The protocol that the component conforms to.
+ @see componentConformingToProtocol:
+ */
+- (nullable id<MDLComponent>)objectForKeyedSubscript:(Protocol *)key;
+
+/*!
+ @method setObject:forKeyedSubscript:
+ @abstract Allows shorthand [key] syntax for setComponent:forProtocol:.
+ @param key The protocol that the component conforms to.
+ @see setComponent:forProtocol:
+ */
+- (void)setObject:(nullable id<MDLComponent>)obj forKeyedSubscript:(Protocol *)key;
+
+/*!
  @property parent
  @abstract Parent object. Nil if no parent.
  @discussion Set to nil when you remove this from an object container inside the 
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTransform.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTransform.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTransform.h	2016-07-30 20:19:10.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTransform.h	2017-01-13 03:49:34.000000000 -0500
@@ -100,6 +100,8 @@
 - (vector_float3)rotationAtTime:(NSTimeInterval)time;
 - (vector_float3)shearAtTime:(NSTimeInterval)time;
 - (vector_float3)scaleAtTime:(NSTimeInterval)time;
+
+- (void)setMatrix:(matrix_float4x4)matrix forTime:(NSTimeInterval)time;
 - (void)setTranslation:(vector_float3)translation forTime:(NSTimeInterval)time;
 - (void)setRotation:(vector_float3)rotation forTime:(NSTimeInterval)time;
 - (void)setShear:(vector_float3)shear forTime:(NSTimeInterval)time;
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTypes.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTypes.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTypes.h	2016-07-28 17:26:19.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTypes.h	2017-01-13 05:17:14.000000000 -0500
@@ -74,6 +74,9 @@
 
 - (void)addObject:(MDLObject*)object;
 - (void)removeObject:(MDLObject*)object;
+- (MDLObject *)objectAtIndexedSubscript:(NSUInteger)index;
+
+@property (readonly) NSUInteger count;
 
 // returns an array of this object's contained objects, aka children
 @property (nonatomic, readonly, retain) NSArray<MDLObject*> *objects;
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLVertexDescriptor.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLVertexDescriptor.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLVertexDescriptor.h	2016-07-30 20:19:10.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLVertexDescriptor.h	2017-01-13 04:05:26.000000000 -0500
@@ -175,7 +175,12 @@
 
 /*!
  @property stride
- @abstract stride in bytes of each vertex element of in the buffer
+ @abstract stride in bytes of each vertex element in the buffer. 
+           - If you store multiple attributes interleaved in the vertex
+             buffer, the stride will be the sum of sizes of each attribute (and any padding).
+           - If you store multiple attributes non-interleaved (back to back),
+             the stride will be the size of an attribute (and all attributes are
+             required to have the same size).
  */
 @property (nonatomic, readwrite) NSUInteger stride;
 @end

```