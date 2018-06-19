#UIKit.framework

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h	2018-05-31 00:11:07.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h	2018-06-14 00:57:21.000000000 -0400
@@ -17,7 +17,6 @@
 
 @optional
 
-// Required
 - (void)documentPicker:(UIDocumentPickerViewController *)controller didPickDocumentsAtURLs:(NSArray <NSURL *>*)urls NS_AVAILABLE_IOS(11_0);
 
 // called if the user dismisses the document picker without selecting a document (using the Cancel button)
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h	2018-05-31 00:11:33.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h	2018-06-14 08:50:20.000000000 -0400
@@ -173,7 +173,7 @@
 @interface CIImage(UIKitAdditions)
 
 - (nullable instancetype)initWithImage:(UIImage *)image NS_AVAILABLE_IOS(5_0);
-- (nullable instancetype)initWithImage:(UIImage *)image options:(nullable NSDictionary *)options NS_AVAILABLE_IOS(5_0);
+- (nullable instancetype)initWithImage:(UIImage *)image options:(nullable NSDictionary<CIImageOption, id> *)options NS_AVAILABLE_IOS(5_0);
 
 @end
 #endif
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2018-05-25 02:27:56.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2018-06-13 01:12:49.000000000 -0400
@@ -968,6 +968,10 @@
   SwiftName: NSTextAttachment.character
 - Name: UISegmentedControlNoSegment
   SwiftName: UISegmentedControl.noSegment
+- Name: UITableViewCellStateShowingEditControlMask
+  SwiftName: showingEditControl
+- Name: UITableViewCellStateShowingDeleteConfirmationMask
+  SwiftName: showingDeleteConfirmation
 Globals:
 - Name: UIEdgeInsetsZero
   SwiftName: UIEdgeInsets.zero
@@ -1772,6 +1776,13 @@
     - Selector: 'didMoveToParentViewController:'
       SwiftName: didMove(toParentViewController:)
       MethodKind: Instance
+  - Name: CIImage
+    Methods:
+    - Selector: 'initWithImage:options:'
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary * _Nullable"
   Protocols:
   - Name: UITextPasteItem
     Properties:
@@ -2152,6 +2163,10 @@
     SwiftName: NSAttachmentCharacter
   - Name: UISegmentedControlNoSegment
     SwiftName: UISegmentedControlNoSegment
+  - Name: UITableViewCellStateShowingEditControlMask
+    SwiftName: showingEditControlMask
+  - Name: UITableViewCellStateShowingDeleteConfirmationMask
+    SwiftName: showingDeleteConfirmationMask
   Globals:
   # Swift 4.2 Renames
   - Name: UIApplicationBackgroundRefreshStatusDidChangeNotification
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.h	2018-05-31 00:11:07.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.h	2018-06-14 00:57:22.000000000 -0400
@@ -6,10 +6,6 @@
 //
 
 #import <Foundation/Foundation.h>
-
-FOUNDATION_EXPORT double UIKitVersionNumber;
-FOUNDATION_EXPORT const unsigned char UIKitVersionString[];
-
 #import <UIKit/UIKitCore.h>
 
 #if __has_include(<UIKit/DocumentManager.h>)

```