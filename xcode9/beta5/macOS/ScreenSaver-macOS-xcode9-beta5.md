#ScreenSaver.framework

``` diff
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaver.apinotes /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaver.apinotes
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaver.apinotes	2017-07-07 19:42:48.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaver.apinotes	2017-07-20 21:49:44.000000000 -0400
@@ -11,3 +11,6 @@
     - Name: configureSheet
       PropertyKind: Instance
       SwiftImportAsAccessors: true
+    Methods:
+    - Selector: 'initWithFrame:'
+    - NullabilityOfRet: O

```