#OpenGLES.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/OpenGLES.apinotes /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/OpenGLES.apinotes
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/OpenGLES.apinotes	2017-05-19 22:29:19.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/OpenGLES.apinotes	2017-06-09 20:33:19.000000000 -0400
@@ -26,6 +26,7 @@
     - Selector: "initWithAPI:sharegroup:"
       MethodKind: Instance
       NullabilityOfRet: U
+      Nullability: [S, U]
     - Selector: "currentContext"
       MethodKind: Class
       NullabilityOfRet: U

```