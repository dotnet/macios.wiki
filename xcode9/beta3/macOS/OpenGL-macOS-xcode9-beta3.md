#OpenGL.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/CGLTypes.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/CGLTypes.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/CGLTypes.h	2017-06-10 20:03:57.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenGL.framework/Headers/CGLTypes.h	2017-06-30 00:09:12.000000000 -0400
@@ -128,6 +128,10 @@
 	kCGLRPTextureMemoryMegabytes OPENGL_ENUM_AVAILABLE(10_7) = 132, /* video memory useable for textures (in megabytes) */
 	kCGLRPMajorGLVersion OPENGL_ENUM_AVAILABLE(10_9)         = 133, /* maximum supported major GL revision              */
 
+	kCGLRPRegistryIDLow OPENGL_ENUM_AVAILABLE(10_13)         = 140, /* Low 32-bits of registryID */
+	kCGLRPRegistryIDHigh OPENGL_ENUM_AVAILABLE(10_13)        = 141, /* High 32-bits of registryID */
+	kCGLRPRemovable OPENGL_ENUM_AVAILABLE(10_13)             = 142, /* renderer is removable (eGPU) */
+	
 	kCGLRPRobust OPENGL_ENUM_DEPRECATED(10_0, 10_5)      =  75,
 	kCGLRPMPSafe OPENGL_ENUM_DEPRECATED(10_0, 10_5)      =  78,
 	kCGLRPMultiScreen OPENGL_ENUM_DEPRECATED(10_0, 10_5) =  81,

```