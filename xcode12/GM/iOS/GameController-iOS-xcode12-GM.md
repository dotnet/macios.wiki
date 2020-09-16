#GameController.framework
https://github.com/xamarin/xamarin-macios/pull/9644

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h	2020-08-21 12:59:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h	2020-09-02 07:06:19.000000000 -0400
@@ -76,16 +76,34 @@
 @property (nonatomic, readwrite) GCSystemGestureState preferredSystemGestureState;
 
 /**
- The element's SF Symbols name
+ The element's SF Symbols name, taking input remapping into account.
+ 
+ @note In almost all instances, you should use this over unmappedSfSymbolsName in your UI.
  */
 @property (nonatomic, strong, nullable) NSString *sfSymbolsName;
 
 /**
- The element's localized name
+ The element's localized name, taking input remapping into account.
+ 
+ @note In almost all instances, you should use this over unmappedLocalizedName in your UI.
  */
 @property (nonatomic, strong, nullable) NSString *localizedName;
 
 /**
+ The element's SF Symbols name, not taking any input remapping into account.
+ 
+ @note Use this in your games own remapping UI, or when you need to prompt a user that a given button has no mapping (sfSymbolsName is nil).
+ */
+@property (nonatomic, strong, nullable) NSString *unmappedSfSymbolsName;
+
+/**
+ The element's localized name, not taking any input remapping into account.
+ 
+ @note Use this in your games own remapping UI, or when you need to prompt a user that a given button has no mapping (localizedName is nil).
+ */
+@property (nonatomic, strong, nullable) NSString *unmappedLocalizedName;
+
+/**
  A set of aliases that can be used to access this element with keyed subscript notation.
  
  */

```