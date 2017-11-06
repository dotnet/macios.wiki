#ModelIO.framework

``` diff
diff -ruN /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLMeshBuffer.h /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLMeshBuffer.h
--- /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLMeshBuffer.h	2017-10-15 20:47:38.000000000 -0400
+++ /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLMeshBuffer.h	2017-10-29 22:18:53.000000000 -0400
@@ -40,7 +40,7 @@
            and arrange for unmapping on deallocation.
  */
 -(instancetype) initWithBytes:(void*)bytes
-                  deallocator:(nullable void (^)())deallocator;
+                  deallocator:(nullable void (^)(void))deallocator;
 
 /*!
  @property bytes

```