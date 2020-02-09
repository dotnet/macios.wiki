#AppKit.framework
##Alex [D]

Pending PR https://github.com/dalexsoto/xamarin-macios/commit/d352e28cbccdc843741037612fa229d5eeab8ffe

``` diff
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePicker.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePicker.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePicker.h	2019-10-21 00:00:53.000000000 -0400
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePicker.h	2020-01-27 02:47:20.000000000 -0500
@@ -58,6 +58,10 @@
 
 @property (nullable, copy) NSDate *maxDate;
 
+#pragma mark *** Calender Overlay Support ***
+
+@property BOOL presentsCalendarOverlay API_AVAILABLE(macos(10.15.4));
+
 #pragma mark *** Delegate ***
 
 @property (nullable, weak) id<NSDatePickerCellDelegate> delegate;
 ```
 