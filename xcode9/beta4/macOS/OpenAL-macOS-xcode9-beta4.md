#OpenAL.framework

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenAL.framework/Headers/MacOSX_OALExtensions.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenAL.framework/Headers/MacOSX_OALExtensions.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenAL.framework/Headers/MacOSX_OALExtensions.h	2017-06-23 23:52:04.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenAL.framework/Headers/MacOSX_OALExtensions.h	2017-07-13 23:23:53.000000000 -0400
@@ -45,10 +45,10 @@
 typedef ALvoid (*alcMacOSXMixerMaxiumumBussesProcPtr) (ALint value);
 typedef ALvoid (*alcMacOSXMixerOutputRateProcPtr) (ALdouble value);
 
-typedef ALint (*alcMacOSXGetRenderingQualityProcPtr) ();
-typedef ALint (*alMacOSXGetRenderChannelCountProcPtr) ();
-typedef ALint (*alcMacOSXGetMixerMaxiumumBussesProcPtr) ();
-typedef ALdouble (*alcMacOSXGetMixerOutputRateProcPtr) ();
+typedef ALint (*alcMacOSXGetRenderingQualityProcPtr) (void);
+typedef ALint (*alMacOSXGetRenderChannelCountProcPtr) (void);
+typedef ALint (*alcMacOSXGetMixerMaxiumumBussesProcPtr) (void);
+typedef ALdouble (*alcMacOSXGetMixerOutputRateProcPtr) (void);
 
 /* Render Quality. Used with alcMacOSXRenderingQuality() */
 	
@@ -301,21 +301,21 @@
  
  Start capturing samples rendered by the current context to a maximum of the sample count specified when calling alcOutputCapturerPrepare.
  */
-typedef ALvoid AL_APIENTRY (*alcOutputCapturerStartProcPtr) ();
+typedef ALvoid AL_APIENTRY (*alcOutputCapturerStartProcPtr) (void);
 
 /*
  API: alcOutputCapturerStop
  
  Stop capturing samples rendered by the context. This function resets the captured audio samples to 0.
  */
-typedef ALvoid AL_APIENTRY (*alcOutputCapturerStopProcPtr) ();
+typedef ALvoid AL_APIENTRY (*alcOutputCapturerStopProcPtr) (void);
 
 /*
  API: alcOutputCapturerAvailableSamples
  
  Get the number of captured samples currently available.
  */
-typedef ALint  AL_APIENTRY (*alcOutputCapturerAvailableSamplesProcPtr) ();
+typedef ALint  AL_APIENTRY (*alcOutputCapturerAvailableSamplesProcPtr) (void);
 
 /*
  API: alcOutputCapturerSamples
@@ -332,4 +332,4 @@
 typedef ALvoid AL_APIENTRY (*alcOutputCapturerSamplesProcPtr)   (ALCvoid * __nonnull buffer, ALCsizei samplecount);
 
 
-#endif // __MAC_OSX_OAL_EXTENSIONS_H__
\ No newline at end of file
+#endif // __MAC_OSX_OAL_EXTENSIONS_H__

```