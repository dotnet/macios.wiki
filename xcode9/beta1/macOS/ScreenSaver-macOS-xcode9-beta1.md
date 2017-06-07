#ScreenSaver.framework
## not bound

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaverDefaults.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaverDefaults.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaverDefaults.h	2016-07-30 21:39:10.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaverDefaults.h	2017-05-07 04:42:09.000000000 -0400
@@ -17,7 +17,6 @@
 	NSString				*_userName;
 	NSString				*_domainName;
 	BOOL					_dirty;
-	BOOL					_screenLockPrefChanged;
 }
 
 + (nullable instancetype) defaultsForModuleWithName:(NSString *)inModuleName;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaverView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaverView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaverView.h	2016-07-30 21:39:10.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ScreenSaver.framework/Headers/ScreenSaverView.h	2017-05-07 04:42:09.000000000 -0400
@@ -24,7 +24,6 @@
 + (NSBackingStoreType)backingStoreType;
 + (BOOL)performGammaFade;
 
-- (nullable instancetype)initWithFrame:(NSRect)frame;
 - (nullable instancetype)initWithFrame:(NSRect)frame isPreview:(BOOL)isPreview NS_DESIGNATED_INITIALIZER;
 
 @property (NS_NONATOMIC_IOSONLY) NSTimeInterval animationTimeInterval;
@@ -36,8 +35,8 @@
 - (void)drawRect:(NSRect)rect;
 - (void)animateOneFrame;
 
-- (BOOL)hasConfigureSheet;
-- (nullable NSWindow*)configureSheet;
+@property (readonly) BOOL hasConfigureSheet;
+@property (readonly, strong) NSWindow * _Nullable configureSheet;
 
 @property (NS_NONATOMIC_IOSONLY, getter=isPreview, readonly) BOOL preview;
 

```