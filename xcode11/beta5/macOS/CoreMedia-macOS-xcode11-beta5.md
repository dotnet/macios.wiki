#CoreMedia.framework

``` diff
diff -ruN /tmp/16603-10181/CoreMedia.framework/Headers/CMAudioClock.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioClock.h
--- /tmp/16603-10181/CoreMedia.framework/Headers/CMAudioClock.h	2019-07-29 14:46:57.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioClock.h	2019-07-25 17:55:32.000000000 -0400
@@ -35,7 +35,7 @@
 		Points to a CMClockRef to receive the newly created clock.
 		The caller is responsible for calling CFRelease to release this clock.
 */
-CM_EXPORT OSStatus CMAudioClockCreate(CM_NULLABLE CFAllocatorRef allocator, CM_RETURNS_RETAINED_PARAMETER CM_NULLABLE CMClockRef * CM_NONNULL clockOut) API_AVAILABLE(ios(6.0), tvos(9.0), watchos(6.0), uikitformac(13.0)) API_UNAVAILABLE(macos);
+CM_EXPORT OSStatus CMAudioClockCreate(CM_NULLABLE CFAllocatorRef allocator, CM_RETURNS_RETAINED_PARAMETER CM_NULLABLE CMClockRef * CM_NONNULL clockOut) API_AVAILABLE(ios(6.0), tvos(9.0), watchos(6.0), macCatalyst(13.0)) API_UNAVAILABLE(macos);
 
 #pragma pack(pop)
     
diff -ruN /tmp/16603-10181/CoreMedia.framework/Headers/CMAudioDeviceClock.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioDeviceClock.h
--- /tmp/16603-10181/CoreMedia.framework/Headers/CMAudioDeviceClock.h	2019-07-29 14:46:57.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMAudioDeviceClock.h	2019-07-25 17:55:32.000000000 -0400
@@ -35,7 +35,7 @@
 		CFAllocatorRef CM_NULLABLE allocator,
 		CFStringRef	CM_NULLABLE deviceUID,
 		CM_RETURNS_RETAINED_PARAMETER CMClockRef CM_NULLABLE * CM_NONNULL clockOut)
-			API_AVAILABLE(macosx(10.8), uikitformac(12.0)) API_UNAVAILABLE(ios, tvos, watchos);
+			API_AVAILABLE(macosx(10.8), macCatalyst(12.0)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function	CMAudioDeviceClockCreateFromAudioDeviceID
@@ -46,7 +46,7 @@
 		CFAllocatorRef CM_NULLABLE allocator,
 		AudioDeviceID deviceID,
 		CM_RETURNS_RETAINED_PARAMETER CMClockRef CM_NULLABLE * CM_NONNULL clockOut)
-			API_AVAILABLE(macosx(10.8), uikitformac(12.0)) API_UNAVAILABLE(ios, tvos, watchos);
+			API_AVAILABLE(macosx(10.8), macCatalyst(12.0)) API_UNAVAILABLE(ios, tvos, watchos);
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -60,7 +60,7 @@
 CMAudioDeviceClockSetAudioDeviceUID(
 		CMClockRef CM_NONNULL clock,
 		CFStringRef CM_NULLABLE deviceUID)
-			API_AVAILABLE(macosx(10.8), uikitformac(12.0)) API_UNAVAILABLE(ios, tvos, watchos);
+			API_AVAILABLE(macosx(10.8), macCatalyst(12.0)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function	CMAudioDeviceClockSetAudioDeviceUID
@@ -70,7 +70,7 @@
 CMAudioDeviceClockSetAudioDeviceID(
 		CMClockRef CM_NONNULL clock,
 		AudioDeviceID deviceID)
-			API_AVAILABLE(macosx(10.8), uikitformac(12.0)) API_UNAVAILABLE(ios, tvos, watchos);
+			API_AVAILABLE(macosx(10.8), macCatalyst(12.0)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function	CMAudioDeviceClockGetAudioDevice
@@ -88,7 +88,7 @@
 		CM_RETURNS_NOT_RETAINED_PARAMETER CFStringRef CM_NULLABLE * CM_NULLABLE deviceUIDOut,	// may be NULL
 		AudioDeviceID * CM_NULLABLE deviceIDOut,			// may be NULL
 		Boolean * CM_NULLABLE trackingDefaultDeviceOut)	// may be NULL
-			API_AVAILABLE(macosx(10.8), uikitformac(12.0)) API_UNAVAILABLE(ios, tvos, watchos);
+			API_AVAILABLE(macosx(10.8), macCatalyst(12.0)) API_UNAVAILABLE(ios, tvos, watchos);
 
 CF_IMPLICIT_BRIDGING_DISABLED
 
diff -ruN /tmp/16603-10181/CoreMedia.framework/Headers/CMBase.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h
--- /tmp/16603-10181/CoreMedia.framework/Headers/CMBase.h	2019-07-29 14:46:57.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBase.h	2019-07-25 17:57:00.000000000 -0400
@@ -191,7 +191,7 @@
 	typedef uint32_t CMBaseClassVersion, CMStructVersion;
 	#define COREMEDIA_CMBASECLASS_VERSION_IS_POINTER_ALIGNED COREMEDIA_FALSE
 #else
-#if (TARGET_OS_OSX || TARGET_OS_UIKITFORMAC || 0) && TARGET_CPU_X86_64
+#if (TARGET_OS_OSX || TARGET_OS_MACCATALYST || 0) && TARGET_CPU_X86_64
 	typedef uint32_t CMBaseClassVersion, CMStructVersion;
 	#define COREMEDIA_CMBASECLASS_VERSION_IS_POINTER_ALIGNED COREMEDIA_FALSE
 #else

```