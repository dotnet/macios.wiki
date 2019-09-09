#CoreHaptics.framework
https://github.com/xamarin/xamarin-macios/pull/6943

``` diff
diff -ruN /tmp/92554-22398/CoreHaptics.framework/Headers/CoreHaptics.apinotes /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CoreHaptics.apinotes
--- /tmp/92554-22398/CoreHaptics.framework/Headers/CoreHaptics.apinotes	2019-06-08 22:15:08.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CoreHaptics.apinotes	2019-06-24 00:36:29.000000000 -0400
@@ -35,9 +35,6 @@
     - Name: CHHapticDynamicParameterID
       SwiftName: "CHHapticDynamicParameter.ID"
 
-    - Name: CHHapticAdvancedPatternPlayerCompletionHandler
-      SwiftName: "CHHapticAdvancedPatternPlayer.CompletionHandler"
-
 Classes:
     - Name: CHHapticEngine
       Methods:

```