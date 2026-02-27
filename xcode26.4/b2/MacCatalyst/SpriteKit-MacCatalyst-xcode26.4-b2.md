#SpriteKit.framework

``` diff
diff -ruN /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SpriteKit.framework/Headers/SKVersion.h /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SpriteKit.framework/Headers/SKVersion.h
--- /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SpriteKit.framework/Headers/SKVersion.h	2025-11-09 05:26:18
+++ /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SpriteKit.framework/Headers/SKVersion.h	2026-02-14 01:05:47
@@ -1 +1 @@
-#define SK_VERSION 52000001
+#define SK_VERSION 52004001
diff -ruN /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SpriteKit.framework/Headers/SKWarpGeometry.h /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SpriteKit.framework/Headers/SKWarpGeometry.h
--- /Applications/Xcode_26.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SpriteKit.framework/Headers/SKWarpGeometry.h	2025-11-09 04:52:47
+++ /Applications/Xcode_26.4.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/SpriteKit.framework/Headers/SKWarpGeometry.h	2026-02-13 10:52:24
@@ -66,7 +66,6 @@
  [0]---[1]---[2]
  
  */
-#if (defined(SWIFT_SDK_OVERLAY_SPRITEKIT_EPOCH) && SWIFT_SDK_OVERLAY_SPRITEKIT_EPOCH >= 1)
 + (instancetype)gridWithColumns:(NSInteger)cols
                            rows:(NSInteger)rows
                 sourcePositions:(nullable const vector_float2 *)sourcePositions
@@ -77,19 +76,7 @@
                            rows:(NSInteger)rows
                 sourcePositions:(nullable const vector_float2 *)sourcePositions
                   destPositions:(nullable const vector_float2 *)destPositions NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT;
-#else
-+ (instancetype)gridWithColumns:(NSInteger)cols
-                           rows:(NSInteger)rows
-                sourcePositions:(nullable const vector_float2 *)sourcePositions
-                  destPositions:(nullable const vector_float2 *)destPositions;
 
-/* init with the specified dimensions, source and dest positions. */
-- (instancetype)initWithColumns:(NSInteger)cols
-                           rows:(NSInteger)rows
-                sourcePositions:(nullable const vector_float2 *)sourcePositions
-                  destPositions:(nullable const vector_float2 *)destPositions NS_DESIGNATED_INITIALIZER;
-#endif
-
 /* the number of columns in this grid */
 @property (nonatomic, readonly) NSInteger numberOfColumns;
 
@@ -104,13 +91,9 @@
 - (vector_float2)sourcePositionAtIndex:(NSInteger)index;
 - (vector_float2)destPositionAtIndex:(NSInteger)index;
 
-#if (defined(SWIFT_SDK_OVERLAY_SPRITEKIT_EPOCH) && SWIFT_SDK_OVERLAY_SPRITEKIT_EPOCH >= 1)
 - (instancetype)gridByReplacingSourcePositions:(const vector_float2 *)sourcePositions NS_REFINED_FOR_SWIFT;
 - (instancetype)gridByReplacingDestPositions:(const vector_float2 *)destPositions NS_REFINED_FOR_SWIFT;
-#else
-- (instancetype)gridByReplacingSourcePositions:(const vector_float2 *)sourcePositions;
-- (instancetype)gridByReplacingDestPositions:(const vector_float2 *)destPositions;
-#endif
+
 @end
 
 

```