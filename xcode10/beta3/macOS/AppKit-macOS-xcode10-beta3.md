#AppKit.framework
https://github.com/xamarin/xamarin-macios/pull/4399

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h	2018-06-14 00:37:58.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h	2018-06-28 00:40:12.000000000 -0400
@@ -148,6 +148,8 @@
 @property (nullable, readonly, strong) NSMenuItem *enclosingMenuItem NS_AVAILABLE_MAC(10_5);
 @end
 
+APPKIT_EXTERN NSUserInterfaceItemIdentifier const NSMenuItemImportFromDeviceIdentifier NS_AVAILABLE_MAC(10_14); // Continuity Camera menu item.
+
 // The NSMenuItem protocol is deprecated.  Use the NSMenuItem class in your code.
 #if defined(__GNUC__) && (__GNUC__ >= 4) && (__GNUC_MINOR__ >= 2)
 NS_DEPRECATED_MAC(10_0, 10_6)
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h	2018-06-14 00:37:59.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h	2018-06-28 00:40:13.000000000 -0400
@@ -25,25 +25,28 @@
 
 /* built-in sharing services
  */
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnFacebook NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnTwitter NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnSinaWeibo NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnTencentWeibo NS_AVAILABLE_MAC(10_9);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnLinkedIn NS_AVAILABLE_MAC(10_9);
 APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameComposeEmail NS_AVAILABLE_MAC(10_8);
 APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameComposeMessage NS_AVAILABLE_MAC(10_8);
 APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameSendViaAirDrop NS_AVAILABLE_MAC(10_8);
 APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameAddToSafariReadingList NS_AVAILABLE_MAC(10_8);
 APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameAddToIPhoto NS_AVAILABLE_MAC(10_8);
 APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameAddToAperture NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameUseAsTwitterProfileImage NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameUseAsFacebookProfileImage NS_AVAILABLE_MAC(10_9);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameUseAsLinkedInProfileImage NS_AVAILABLE_MAC(10_9);
 APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameUseAsDesktopPicture NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostImageOnFlickr NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostVideoOnVimeo NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostVideoOnYouku NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostVideoOnTudou NS_AVAILABLE_MAC(10_8);
+
+/* Formerly built-in sharing services. Deprecated as of 10.14
+ */
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnFacebook NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnTwitter NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnSinaWeibo NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnTencentWeibo NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnLinkedIn NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameUseAsTwitterProfileImage NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameUseAsFacebookProfileImage NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameUseAsLinkedInProfileImage NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostImageOnFlickr NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostVideoOnVimeo NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostVideoOnYouku NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostVideoOnTudou NS_DEPRECATED_MAC(10_8, 10_14, "This service is no longer included with the system.");
 
 /* This service differs from other NSSharingServices in that it allows the user to establishes a persistent sharing session for the specified items with potentially many participants, instead of sending a copy of the items. You can invoke this service with an NSItemProvider that has registered a CKShare & CKContainer via either -registerCloudKitShare:container: or -registerCloudKitShareWithPreparationHandler:. (Registering other types on the same provider to enable other sharing services is allowed.)
  
```