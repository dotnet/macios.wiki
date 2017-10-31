#ModelIO.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLMeshBuffer.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLMeshBuffer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLMeshBuffer.h	2017-08-05 02:07:31.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ModelIO.framework/Headers/MDLMeshBuffer.h	2017-10-26 00:27:15.000000000 -0400
@@ -40,7 +40,7 @@
            and arrange for unmapping on deallocation.
  */
 -(instancetype) initWithBytes:(void*)bytes
-                  deallocator:(nullable void (^)())deallocator;
+                  deallocator:(nullable void (^)(void))deallocator;
 
 /*!
  @property bytes

```