#CoreHaptics.framework

``` diff
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticEngine.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticEngine.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticEngine.h	2026-04-18 22:29:42
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticEngine.h	2026-05-21 11:33:36
@@ -77,21 +77,21 @@
 		The AVAudioSession bound to this engine has been interrupted.
  
  	@constant	CHHapticEngineStoppedReasonApplicationSuspended
- 		The application owning this engine has been suspended (i.e., put into the background).
+ 		The application owning this engine has been suspended (e.g., upon being put into the background).
  
 	@constant	CHHapticEngineStoppedReasonIdleTimeout
-		The engine has stopped due to an idle timeout when the engine's `autoShutdownEnabled` property was set to YES.
+		The engine has stopped due to an idle timeout, for instance under `autoShutdownEnabled` policy or background inactivity.
  
 	@constant	CHHapticEngineStoppedReasonNotifyWhenFinished
  		The engine has stopped due to a call to a `CHHapticEngineFinishedHandler` returning `CHHapticEngineFinishedActionStopEngine`.
  
-    @constant    CHHapticEngineStoppedReasonEngineDestroyed
+	@constant	CHHapticEngineStoppedReasonEngineDestroyed
         The engine has stopped because the CHHapticEngine instance was destroyed.
 
-    @constant    CHHapticEngineStoppedReasonGameControllerDisconnect
+	@constant	CHHapticEngineStoppedReasonGameControllerDisconnect
         The engine has stopped because the Game Controller associated with this engine disconnected.
 
- 	@constant	CHHapticEngineStoppedReasonSystemError
+	@constant	CHHapticEngineStoppedReasonSystemError
  		An error has occurred.
  */
 

```