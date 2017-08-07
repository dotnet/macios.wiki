#OpenAL.framework

``` diff
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenAL.framework/Headers/oalMacOSX_OALExtensions.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenAL.framework/Headers/oalMacOSX_OALExtensions.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenAL.framework/Headers/oalMacOSX_OALExtensions.h	2017-07-13 03:57:01.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenAL.framework/Headers/oalMacOSX_OALExtensions.h	2017-07-27 22:19:15.000000000 -0400
@@ -43,10 +43,10 @@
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
 	
@@ -219,21 +219,21 @@
  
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

```