#InstallerPlugins.framework

``` diff
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/InstallerPlugins.framework/Headers/InstallerPane.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/InstallerPlugins.framework/Headers/InstallerPane.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/InstallerPlugins.framework/Headers/InstallerPane.h	2023-03-04 17:27:50
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/InstallerPlugins.framework/Headers/InstallerPane.h	2023-05-19 23:08:43
@@ -11,9 +11,10 @@
     @discussion Contains the InstallerPane class definition
 */
 
-
 #import <Cocoa/Cocoa.h>
 
+__BEGIN_DECLS
+
 /*!
     @enum InstallerSectionDirection
     @discussion Describes the direction in which a pane is entered or exited.
@@ -224,3 +225,5 @@
 @property (NS_NONATOMIC_IOSONLY, readonly) BOOL gotoPreviousPane;
 
 @end
+
+__END_DECLS
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/InstallerPlugins.framework/Headers/InstallerSection.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/InstallerPlugins.framework/Headers/InstallerSection.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/InstallerPlugins.framework/Headers/InstallerSection.h	2023-03-04 17:27:50
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/InstallerPlugins.framework/Headers/InstallerSection.h	2023-05-19 23:08:43
@@ -11,8 +11,10 @@
 */
 
 #import <Foundation/Foundation.h>
-#import "InstallerPane.h"
+#import <InstallerPlugins/InstallerPane.h>
 
+__BEGIN_DECLS
+
 /*!
     @class		InstallerSection
     @abstract   An object representing a specific Section of the Installer's UI.
@@ -147,3 +149,5 @@
 - (BOOL)gotoPane:(InstallerPane *)pane;
 
 @end
+
+__END_DECLS
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/InstallerPlugins.framework/Headers/InstallerState.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/InstallerPlugins.framework/Headers/InstallerState.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/InstallerPlugins.framework/Headers/InstallerState.h	2023-03-04 17:27:50
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/InstallerPlugins.framework/Headers/InstallerState.h	2023-05-19 23:08:43
@@ -5,10 +5,10 @@
 	All rights reserved.
 */
 
-
-
 #import <Cocoa/Cocoa.h>
 
+__BEGIN_DECLS
+
 /*!
     @const 		InstallerState_Choice_Identifier
     @abstract   Key for accessing the choice identifier from the choiceDictionary.  The value for this key is an NSString.
@@ -100,3 +100,5 @@
 */
 @property (NS_NONATOMIC_IOSONLY, readonly) BOOL installSucceeded;
 @end
+
+__END_DECLS

```