# IdentityLookupUI.framework
https://github.com/xamarin/xamarin-macios/pull/6510

``` diff
diff -ruN /tmp/68177-12107/IdentityLookupUI.framework/Headers/ILClassificationUIExtensionContext.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookupUI.framework/Headers/ILClassificationUIExtensionContext.h
--- /tmp/68177-12107/IdentityLookupUI.framework/Headers/ILClassificationUIExtensionContext.h	2019-06-05 16:44:48.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookupUI.framework/Headers/ILClassificationUIExtensionContext.h	2019-06-01 13:44:18.000000000 -0700
@@ -13,8 +13,7 @@
 @class ILClassificationResponse;
 
 /// Represents a Classification UI extension request's context.
-IL_EXTERN API_AVAILABLE(ios(12.0))
-
+IL_EXTERN API_AVAILABLE(ios(12.0), uikitformac(13.0)) API_UNAVAILABLE( macos, tvos, watchos)
 @interface ILClassificationUIExtensionContext : NSExtensionContext
 
 @property (nonatomic, getter=isReadyForClassificationResponse) BOOL readyForClassificationResponse;
diff -ruN /tmp/68177-12107/IdentityLookupUI.framework/Headers/ILClassificationUIExtensionViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookupUI.framework/Headers/ILClassificationUIExtensionViewController.h
--- /tmp/68177-12107/IdentityLookupUI.framework/Headers/ILClassificationUIExtensionViewController.h	2019-06-05 16:44:48.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookupUI.framework/Headers/ILClassificationUIExtensionViewController.h	2019-06-01 13:44:18.000000000 -0700
@@ -15,7 +15,7 @@
 @class ILClassificationRequest;
 
 /// Represents a view controller to subclass for displaying classification UI
-IL_EXTERN API_AVAILABLE(ios(12.0))
+IL_EXTERN API_AVAILABLE(ios(12.0), uikitformac(13.0)) API_UNAVAILABLE( macos, tvos, watchos)
 @interface ILClassificationUIExtensionViewController : UIViewController
 
 /// The extension context to use for completing the classification request

```