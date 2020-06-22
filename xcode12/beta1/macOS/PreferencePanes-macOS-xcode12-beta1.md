#PreferencePanes.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PreferencePanes.framework/Headers/NSPreferencePane.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PreferencePanes.framework/Headers/NSPreferencePane.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PreferencePanes.framework/Headers/NSPreferencePane.h	2020-02-29 04:34:55.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PreferencePanes.framework/Headers/NSPreferencePane.h	2020-06-06 09:22:32.000000000 -0400
@@ -8,6 +8,8 @@
 
 #import <Cocoa/Cocoa.h>
 
+API_UNAVAILABLE_BEGIN(ios, tvos, watchos)
+
 typedef NS_ENUM(NSUInteger, NSPreferencePaneUnselectReply)
 {
     NSUnselectCancel = 0,
@@ -15,7 +17,6 @@
     NSUnselectLater = 2
 };
 
-
 extern NSString * __nonnull const 	NSPreferencePaneDoUnselectNotification;
 extern NSString * __nonnull const 	NSPreferencePaneCancelUnselectNotification;
 
@@ -24,22 +25,22 @@
 extern NSString * __nonnull const	NSPreferencePaneUpdateHelpMenuNotification;
 
 // Help Menu support
-APPKIT_EXTERN NSString * __nonnull const				NSPrefPaneHelpMenuInfoPListKey;
-APPKIT_EXTERN NSString * __nonnull const				NSPrefPaneHelpMenuTitleKey;
-APPKIT_EXTERN NSString * __nonnull const				NSPrefPaneHelpMenuAnchorKey;
+APPKIT_EXTERN NSString * __nonnull const	NSPrefPaneHelpMenuInfoPListKey;
+APPKIT_EXTERN NSString * __nonnull const	NSPrefPaneHelpMenuTitleKey;
+APPKIT_EXTERN NSString * __nonnull const	NSPrefPaneHelpMenuAnchorKey;
 
 
 #if MAC_OS_X_VERSION_MIN_REQUIRED >= MAC_OS_X_VERSION_10_7
 
 #define kNSPrefPaneHelpMenuInfoPListKey		NSPrefPaneHelpMenuInfoPListKey	
 #define kNSPrefPaneHelpMenuTitleKey			NSPrefPaneHelpMenuTitleKey		
-#define kNSPrefPaneHelpMenuAnchorKey			NSPrefPaneHelpMenuAnchorKey		
+#define kNSPrefPaneHelpMenuAnchorKey		NSPrefPaneHelpMenuAnchorKey		
 
 #else /* MAC_OS_X_VERSION_MIN_REQUIRED < MAC_OS_X_VERSION_10_7 */
 
 #define	kNSPrefPaneHelpMenuInfoPListKey		@"NSPrefPaneHelpAnchors"
 #define	kNSPrefPaneHelpMenuTitleKey			@"title"		
-#define	kNSPrefPaneHelpMenuAnchorKey			@"anchor"
+#define	kNSPrefPaneHelpMenuAnchorKey		@"anchor"
 
 #endif
 
@@ -216,3 +217,4 @@
 - (void) updateHelpMenuWithArray:(nullable NSArray<NSDictionary<NSString *, NSString *> *> *)inArrayOfMenuItems;
 @end
 
+API_UNAVAILABLE_END

```