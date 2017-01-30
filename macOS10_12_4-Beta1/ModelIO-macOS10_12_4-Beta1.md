#ModelIO.framework

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAsset.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAsset.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAsset.h	2016-09-23 21:12:04.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLAsset.h	2017-01-13 04:05:26.000000000 -0500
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
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLObject.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLObject.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLObject.h	2016-10-29 03:16:59.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLObject.h	2017-01-13 04:05:26.000000000 -0500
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
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTransform.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTransform.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTransform.h	2016-07-30 20:19:10.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTransform.h	2017-01-13 03:49:34.000000000 -0500
@@ -100,6 +100,8 @@
 - (vector_float3)rotationAtTime:(NSTimeInterval)time;
 - (vector_float3)shearAtTime:(NSTimeInterval)time;
 - (vector_float3)scaleAtTime:(NSTimeInterval)time;
+
+- (void)setMatrix:(matrix_float4x4)matrix forTime:(NSTimeInterval)time;
 - (void)setTranslation:(vector_float3)translation forTime:(NSTimeInterval)time;
 - (void)setRotation:(vector_float3)rotation forTime:(NSTimeInterval)time;
 - (void)setShear:(vector_float3)shear forTime:(NSTimeInterval)time;
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTypes.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTypes.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTypes.h	2016-07-30 20:19:10.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLTypes.h	2017-01-16 02:29:40.000000000 -0500
@@ -74,6 +74,9 @@
 
 - (void)addObject:(MDLObject*)object;
 - (void)removeObject:(MDLObject*)object;
+- (MDLObject *)objectAtIndexedSubscript:(NSUInteger)index;
+
+@property (readonly) NSUInteger count;
 
 // returns an array of this object's contained objects, aka children
 @property (nonatomic, readonly, retain) NSArray<MDLObject*> *objects;

```