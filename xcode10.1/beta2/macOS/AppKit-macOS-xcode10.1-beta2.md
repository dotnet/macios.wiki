#AppKit.framework

``` diff
diff -ruN /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextFieldCell.h /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextFieldCell.h
--- /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextFieldCell.h	2018-08-30 22:23:05.000000000 -0400
+++ /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextFieldCell.h	2018-09-28 02:43:02.000000000 -0400
@@ -41,7 +41,8 @@
         unsigned int allowsDefaultTightening:1;
         unsigned int enableCP:1;
         unsigned int automaticCompletionDisabled:1;
-        unsigned int reservedTextFieldCell:7;
+        unsigned int determiningMenuItemTextColor:1;
+        unsigned int reservedTextFieldCell:6;
     } _tfFlags APPKIT_IVAR;
 }
 

```