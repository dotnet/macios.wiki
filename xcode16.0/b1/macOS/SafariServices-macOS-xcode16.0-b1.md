#SafariServices.framework

``` diff
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionManager.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionManager.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionManager.h	2024-04-23 05:44:08
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionManager.h	2024-05-30 08:12:51
@@ -18,7 +18,7 @@
 SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
 @interface SFSafariExtensionManager : NSObject
 
-+ (void)getStateOfSafariExtensionWithIdentifier:(NSString *)identifier completionHandler:(void (^)(SFSafariExtensionState * _Nullable state, NSError * _Nullable error))completionHandler;
++ (void)getStateOfSafariExtensionWithIdentifier:(NSString *)identifier completionHandler:(NS_SWIFT_UI_ACTOR void (^)(SFSafariExtensionState * _Nullable state, NSError * _Nullable error))completionHandler;
 
 @end
 
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionState.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionState.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionState.h	2024-04-23 05:44:08
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionState.h	2024-05-30 08:12:51
@@ -11,11 +11,13 @@
 
 #import <Foundation/Foundation.h>
 
+NS_HEADER_AUDIT_BEGIN(nullability, sendability)
 SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
+NS_SWIFT_SENDABLE
 @interface SFSafariExtensionState : NSObject
 
 @property (nonatomic, readonly, getter=isEnabled) BOOL enabled;
 
 @end
-
+NS_HEADER_AUDIT_END(nullability, sendability)
 #endif // __OBJC2__

```