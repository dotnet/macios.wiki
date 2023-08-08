#iTunesLibrary.framework

``` diff
diff -ruN /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h /Applications/Xcode_15.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h
--- /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h	2023-07-19 23:16:41
+++ /Applications/Xcode_15.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h	2023-08-01 08:42:33
@@ -284,7 +284,7 @@
 @property (readonly, nonatomic, retain, nullable) NSDate* skipDate;
 
 /*! @abstract The voice-over language of this media item */
-@property (readonly, nonatomic, copy, nullable) NSString* voiceOverLanguage;
+@property (readonly, nonatomic, copy, nullable) NSString* voiceOverLanguage DEPRECATED_ATTRIBUTE;
 
 /*! @abstract The volume adjustment used for this media item if any. */
 @property (readonly, nonatomic, assign) NSInteger volumeAdjustment;
@@ -369,6 +369,7 @@
 ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyTotalTime;
 ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyTrackNumber;
 ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyLocationType;
+ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyVoiceOverLanguage DEPRECATED_ATTRIBUTE;
 ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyVolumeAdjustment;
 ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyWork;
 ITLIB_EXPORT ITLIB_EXTERN NSString * const ITLibMediaItemPropertyYear;

```