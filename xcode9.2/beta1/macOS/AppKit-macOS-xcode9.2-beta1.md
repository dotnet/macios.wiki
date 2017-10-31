#AppKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPanel.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPanel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPanel.h	2017-08-28 23:45:31.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPanel.h	2017-10-24 03:31:43.000000000 -0400
@@ -51,7 +51,7 @@
     id			_opacitySlider;
     id			_opacityText;
     id			_opacityView;
-    id            _modalButtons;
+    id                  _modalButtons;
     id			_pickerView;
     id			_customViewsList;
     id			_customPickerList;
@@ -65,14 +65,14 @@
     id                  _accessoryContainerViewHeight;
     id                  _opacityViewHeight;
     id                  _reserved1;
-    id                  _reserved2;
+    NSUInteger          _colorSettingSuppressionCount;
     id			_resizeDimple;
     BOOL                _reserved3;
     BOOL		_reserved4;
     BOOL		_handlingOpacityMoveAction;
     BOOL		_ignoreConstraints;
     BOOL		_continuous;
-    BOOL		_allowColorSetting;
+    BOOL	        _reserved5;
     BOOL		_stillInitializing;
     BOOL                _hasModalAppearance;
     id			_opacityTextController;

```