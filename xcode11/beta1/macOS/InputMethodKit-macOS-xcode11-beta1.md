#InputMethodKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/InputMethodKit.framework/Headers/IMKCandidates.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/InputMethodKit.framework/Headers/IMKCandidates.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/InputMethodKit.framework/Headers/IMKCandidates.h	2018-08-29 15:52:56.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/InputMethodKit.framework/Headers/IMKCandidates.h	2019-05-18 22:24:04.000000000 -0400
@@ -134,15 +134,6 @@
 
 -(void)showSublist:(NSArray *)candidates subListDelegate:(id)delegate;
 
-/*!
- @method     
- @abstract   Returns the current selection.
- @discussion Call this to get the string that the user has selected. Will return nil if no selection or window is not visible.
- */
--(NSAttributedString*)selectedCandidateString;
-
--(void) setCandidateFrameTopLeft:(NSPoint)point;
-
 -(NSRect)candidateFrame;
 
 #pragma mark __Appearance__
@@ -227,13 +218,6 @@
 
 /*!
  @method
- @abstract	Returns the currently selected candidate string.
- @discussion Attempts to determine the string for the selected candidate.  If there is no selection the return value can be nil.  The attributed string is an autoreleased object.
-*/
--(NSAttributedString*)selectedCandidateString AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-/*!
- @method
  @abstract	Returns the currently selected candidate identifer.
  @discussion Attempts to determine the identifier for the selected candidate.  If there is no selection the return value will be NSNotFound.
  */

```