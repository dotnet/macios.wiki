#GameController.framework
##mandel

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h	2020-08-21 13:03:54.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h	2020-09-13 14:49:16.000000000 -0400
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