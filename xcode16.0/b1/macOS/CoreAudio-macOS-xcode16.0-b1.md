#CoreAudio.framework

``` diff
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioDriverPlugIn.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioDriverPlugIn.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioDriverPlugIn.h	2024-04-16 05:58:43
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioDriverPlugIn.h	2024-05-31 06:59:09
@@ -142,7 +142,7 @@
     @function       AudioDriverPlugInClose
     @abstract       Closes an instance of the driver plug-in.
     @param          inDevice
-                        The AudioDeviceID that describes the device who's plug-in instance is being
+                        The AudioDeviceID that describes the device whose plug-in instance is being
                         closed.
     @result         An OSStatus indicating success or failure.
 */
@@ -251,7 +251,7 @@
     @function       AudioDriverPlugInStreamGetPropertyInfo
     @abstract       Retrieve information about the given property of an AudioStream.
     @param          inDevice
-                        The AudioDevice who's stream is being queried.
+                        The AudioDevice whose stream is being queried.
     @param          inIOAudioStream
                         The IOAudioStream to query.
     @param          inChannel
@@ -283,7 +283,7 @@
     @abstract       Queries an the AudioStream object to get the data of the given property and
                     places it in the provided buffer.
     @param          inDevice
-                        The AudioDevice who's stream is being queried.
+                        The AudioDevice whose stream is being queried.
     @param          inIOAudioStream
                         The IOAudioStream to query.
     @param          inChannel
@@ -316,7 +316,7 @@
                     HAL has called the listeners as many properties values are changed
                     asynchronously.
     @param          inDevice
-                        The AudioDevice who's stream is being changed.
+                        The AudioDevice whose stream is being changed.
     @param          inIOAudioStream
                         The IOAudioStream to change.
     @param          inWhen
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/CATapDescription.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/CATapDescription.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/CATapDescription.h	2024-04-16 05:58:43
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/CATapDescription.h	2024-05-31 06:59:09
@@ -89,9 +89,9 @@
          An NSArray of NSNumbers where each NSNumber holds an AudioObjectID of the process object to exclude from the tap.
          All other processes that output audio will be included in the tap.
 	@param	deviceUID
-         The device UID of the output device who's audio will be captured
+         The device UID of the output device whose audio will be captured
 	@param	stream
-         NSInteger that represents the index of the stream on the device who's audio will be captured. The format of the tap
+         NSInteger that represents the index of the stream on the device whose audio will be captured. The format of the tap
          will match the format of this stream.
  */
 - (instancetype) initWithProcesses:(NSArray<NSNumber*>*)processesObjectIDsToIncludeInTap andDeviceUID:(NSString*) deviceUID withStream:(NSInteger) stream NS_REFINED_FOR_SWIFT;
@@ -103,9 +103,9 @@
          An NSArray of NSNumbers where each NSNumber holds an AudioObjectID of the process object to exclude from the tap.
          All other processes that output audio will be included in the tap.
 	@param	deviceUID
-         The device UID of the output device who's audio will be captured
+         The device UID of the output device whose audio will be captured
 	@param	stream
-         NSInteger that represents the index of the stream on the device who's audio will be captured. The format of the tap
+         NSInteger that represents the index of the stream on the device whose audio will be captured. The format of the tap
          will match the format of this stream.
  */
 - (instancetype) initExcludingProcesses:(NSArray<NSNumber*>*)processesObjectIDsToExcludeFromTap andDeviceUID:(NSString*) deviceUID withStream:(NSInteger) stream NS_REFINED_FOR_SWIFT;

```