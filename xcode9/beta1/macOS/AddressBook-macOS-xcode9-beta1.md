#AddressBook.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerView.h	2016-09-27 22:57:46.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AddressBook.framework/Headers/ABPeoplePickerView.h	2017-05-22 01:46:54.000000000 -0400
@@ -40,7 +40,7 @@
  */
 
 // The accessory view is placed to the left of the search field. Setting to nil removes the view.
-@property (nonatomic, retain) NSView* accessoryView;
+@property (nonatomic, retain) IBOutlet NSView* accessoryView;
 
 // Modifies the selection behavior. Defaults to ABSingleValueSelection.
 //

```