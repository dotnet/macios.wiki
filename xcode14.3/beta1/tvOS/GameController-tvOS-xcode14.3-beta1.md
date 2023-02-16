#GameController.framework

``` diff
diff -ruN /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h
--- /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h	2022-11-12 15:58:22
+++ /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h	2023-02-11 16:42:14
@@ -28,6 +28,7 @@
  @see GCControllerElement.boundToSystemGesture
  @see GCControllerElement.preferredSystemGestureState
  */
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(NSInteger, GCSystemGestureState) {
     /** System gesture recognizers will run before input is sent to app, this is the default state */
     GCSystemGestureStateEnabled = 0,
@@ -62,7 +63,7 @@
  @see preferredSystemGestureState
  @see GCSystemGestureState
  */
-@property (nonatomic, readonly, getter = isBoundToSystemGesture) BOOL boundToSystemGesture;
+@property (nonatomic, readonly, getter = isBoundToSystemGesture) BOOL boundToSystemGesture API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  The preferred system gesture state for this element.
@@ -73,35 +74,35 @@
  streaming apps) where it is preferrable to disable system gestures.
  @see boundToSystemGesture
  */
-@property (nonatomic, readwrite) GCSystemGestureState preferredSystemGestureState;
+@property (nonatomic, readwrite) GCSystemGestureState preferredSystemGestureState API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  The element's SF Symbols name, taking input remapping into account.
  
  @note In almost all instances, you should use this over unmappedSfSymbolsName in your UI.
  */
-@property (nonatomic, strong, nullable) NSString *sfSymbolsName;
+@property (nonatomic, strong, nullable) NSString *sfSymbolsName API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  The element's localized name, taking input remapping into account.
  
  @note In almost all instances, you should use this over unmappedLocalizedName in your UI.
  */
-@property (nonatomic, strong, nullable) NSString *localizedName;
+@property (nonatomic, strong, nullable) NSString *localizedName API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  The element's SF Symbols name, not taking any input remapping into account.
  
  @note Use this in your games own remapping UI, or when you need to prompt a user that a given button has no mapping (sfSymbolsName is nil).
  */
-@property (nonatomic, strong, nullable) NSString *unmappedSfSymbolsName;
+@property (nonatomic, strong, nullable) NSString *unmappedSfSymbolsName API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  The element's localized name, not taking any input remapping into account.
  
  @note Use this in your games own remapping UI, or when you need to prompt a user that a given button has no mapping (localizedName is nil).
  */
-@property (nonatomic, strong, nullable) NSString *unmappedLocalizedName;
+@property (nonatomic, strong, nullable) NSString *unmappedLocalizedName API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  A set of aliases that can be used to access this element with keyed subscript notation.

```