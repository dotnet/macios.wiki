#UIKit.framework

``` diff
diff -ruN /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h /Applications/Xcode1141.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h
--- /Applications/Xcode115-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h	2020-04-25 13:52:26.000000000 -0400
+++ /Applications/Xcode1141.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h	2020-03-06 13:48:21.000000000 -0500
@@ -94,8 +94,8 @@
 - (nullable id)targetForAction:(SEL)action withSender:(nullable id)sender API_AVAILABLE(ios(7.0));
 
 // Overrides for menu building and validation
-- (void)buildMenuWithBuilder:(id<UIMenuBuilder>)builder API_AVAILABLE(ios(13.0));
-- (void)validateCommand:(UICommand *)command API_AVAILABLE(ios(13.0));
+- (void)buildMenuWithBuilder:(id<UIMenuBuilder>)builder;
+- (void)validateCommand:(UICommand *)command;
 
 @property(nullable, nonatomic,readonly) NSUndoManager *undoManager API_AVAILABLE(ios(3.0));
 

```