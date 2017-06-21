#OpenGLES.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/OpenGLES.apinotes /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/OpenGLES.apinotes
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/OpenGLES.apinotes	2017-05-18 21:08:36.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/OpenGLES.apinotes	2017-06-09 18:43:51.000000000 -0400
@@ -26,6 +26,7 @@
     - Selector: "initWithAPI:sharegroup:"
       MethodKind: Instance
       NullabilityOfRet: U
+      Nullability: [S, U]
     - Selector: "currentContext"
       MethodKind: Class
       NullabilityOfRet: U

```