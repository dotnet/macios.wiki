#AVFAudio.framework

``` diff
diff -ruN /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h /Applications/Xcode_14.1.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h
--- /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h	2022-09-23 15:01:15.000000000 -0400
+++ /Applications/Xcode_14.1.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h	2022-10-06 14:46:45.000000000 -0400
@@ -177,10 +177,6 @@
 		determines how the file's contents are mapped to tracks inside the sequence
 	@param outError
         on exit, if an error occurs, a description of the error
-	@discussion
-		Loading a MIDI file that was previously saved via this system will restore the complete state
-		of the sequence, including muting, loop points and enablement, etc. of all tracks.  It will also
-		restore all non-MIDI AVMusicEvent types which had been added to the sequence's tracks.
 */
 - (BOOL)loadFromURL:(NSURL *)fileURL options:(AVMusicSequenceLoadOptions)options error:(NSError **)outError;
 
@@ -192,10 +188,6 @@
 		determines how the contents are mapped to tracks inside the sequence
 	@param outError
         on exit, if an error occurs, a description of the error
-	@discussion
-		Loading a MIDI file that was previously saved via this system will restore the complete state
-		of the sequence, including muting, loop points and enablement, etc. of all tracks.  It will also
-		restore all non-MIDI AVMusicEvent types which had been added to the sequence's tracks.
 */
 - (BOOL)loadFromData:(NSData *)data options:(AVMusicSequenceLoadOptions)options error:(NSError **)outError;
 

```