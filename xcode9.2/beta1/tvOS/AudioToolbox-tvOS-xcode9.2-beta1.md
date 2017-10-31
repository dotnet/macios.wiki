#AudioToolbox.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h	2017-08-08 21:27:33.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h	2017-10-13 23:16:11.000000000 -0400
@@ -75,9 +75,12 @@
 :	The name of the principal class.
 
 AudioComponentBundle
-:	Optional. If specified, the identifier of a bundle in the .appex
-	or its enclosing app container in which the factory function and/or
-	principal class are implemented.
+:	Optional. A version 3 audio unit can be loaded into a separate extension process and
+	this is the default behavior. To be able to load in-process on macOS (see 
+	kAudioComponentInstantiation_LoadInProcess) the audio unit has to be packaged 
+	separately. The AudioComponentBundle entry supports loading in-process by designating 
+	the identifier of a bundle in the .appex or its enclosing app container in which the 
+	factory function and/or principal class are implemented. 
 
 AudioComponents
 :	Registration info for each audio component type/subtype/manufacturer

```