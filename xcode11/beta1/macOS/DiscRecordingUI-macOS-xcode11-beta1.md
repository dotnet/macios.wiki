#DiscRecordingUI.framework

``` diff
diff -ruN /tmp/59329-18111/DiscRecordingUI.framework/Headers/DRBurnProgressPanel.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRBurnProgressPanel.h
--- /tmp/59329-18111/DiscRecordingUI.framework/Headers/DRBurnProgressPanel.h	2019-06-05 16:02:09.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRBurnProgressPanel.h	2019-05-19 22:23:44.000000000 -0700
@@ -82,19 +82,20 @@
 @interface DRBurnProgressPanel : NSPanel
 {
     /*All instance variables are private*/
-	IBOutlet NSTextField*			_status;
-	IBOutlet NSTextField*			_taskDescription;
-	IBOutlet NSProgressIndicator*	_progress;
-	IBOutlet NSImageView*			_icon;
-	IBOutlet NSButton*				_stopButton;
-	
-	id						_owner;
-	DRBurn*					_burnObject;
-	NSSound*				_successSound;
-	NSSound*				_failureSound;
-	NSString*				_description;
- 	BOOL					_verbose;
-	NSString*				_curState;
+@private
+    IBOutlet NSTextField*            _status;
+    IBOutlet NSTextField*            _taskDescription;
+    IBOutlet NSProgressIndicator*    _progress;
+    IBOutlet NSImageView*            _icon;
+    IBOutlet NSButton*                _stopButton;
+    
+    id                        _owner;
+    DRBurn*                    _burnObject;
+    NSSound*                _successSound;
+    NSSound*                _failureSound;
+    NSString*                _description;
+    BOOL                    _verbose;
+    NSString*                _curState;
 }
 
 /*! 
diff -ruN /tmp/59329-18111/DiscRecordingUI.framework/Headers/DRBurnSetupPanel.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRBurnSetupPanel.h
--- /tmp/59329-18111/DiscRecordingUI.framework/Headers/DRBurnSetupPanel.h	2019-06-05 16:02:09.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRBurnSetupPanel.h	2019-05-19 22:23:44.000000000 -0700
@@ -33,16 +33,17 @@
 @interface DRBurnSetupPanel : DRSetupPanel
 {
     /*All instance variables are private*/
-	IBOutlet id				_advancedItems;
-	IBOutlet NSButton*		_expander;
-	IBOutlet NSPopUpButton*	_burnSpeedPopup;
-	IBOutlet NSButton*		_appendable;
-	IBOutlet NSMatrix*		_completionActions;
-	IBOutlet NSButton*		_testBurn;
-	IBOutlet NSButton*		_verifyBurn;
-	IBOutlet NSButton*		_eraseDisc;
-	void*					_reservedBurnSetupPanel[4];
-	void*					_bsp_privateStorage;
+@private
+    IBOutlet id                _advancedItems;
+    IBOutlet NSButton*        _expander;
+    IBOutlet NSPopUpButton*    _burnSpeedPopup;
+    IBOutlet NSButton*        _appendable;
+    IBOutlet NSMatrix*        _completionActions;
+    IBOutlet NSButton*        _testBurn;
+    IBOutlet NSButton*        _verifyBurn;
+    IBOutlet NSButton*        _eraseDisc;
+    void*                    _reservedBurnSetupPanel[4];
+    void*                    _bsp_privateStorage;
 }
 
 /* ----------------------------------------------------------------------------- */
diff -ruN /tmp/59329-18111/DiscRecordingUI.framework/Headers/DREraseProgressPanel.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DREraseProgressPanel.h
--- /tmp/59329-18111/DiscRecordingUI.framework/Headers/DREraseProgressPanel.h	2019-06-05 16:02:09.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DREraseProgressPanel.h	2019-05-19 22:23:44.000000000 -0700
@@ -82,15 +82,16 @@
 @interface DREraseProgressPanel : NSPanel
 {
     /*All instance variables are private*/
-	IBOutlet NSTextField*			_taskDescription;
-	IBOutlet NSProgressIndicator*	_progress;
-	IBOutlet NSImageView*			_icon;
-	
-	id						_owner;
-	DRErase*				_eraseObject;
-	NSSound*				_successSound;
-	NSSound*				_failureSound;
-	NSString*				_description;
+@private
+    IBOutlet NSTextField*            _taskDescription;
+    IBOutlet NSProgressIndicator*    _progress;
+    IBOutlet NSImageView*            _icon;
+    
+    id                        _owner;
+    DRErase*                _eraseObject;
+    NSSound*                _successSound;
+    NSSound*                _failureSound;
+    NSString*                _description;
 }
 
 /*! 
diff -ruN /tmp/59329-18111/DiscRecordingUI.framework/Headers/DREraseSetupPanel.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DREraseSetupPanel.h
--- /tmp/59329-18111/DiscRecordingUI.framework/Headers/DREraseSetupPanel.h	2019-06-05 16:02:09.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DREraseSetupPanel.h	2019-05-19 22:23:44.000000000 -0700
@@ -44,9 +44,10 @@
 @interface DREraseSetupPanel : DRSetupPanel
 {
     /*All instance variables are private*/
-	IBOutlet NSMatrix*		_eraseTypes;
-	void*					_reservedEraseSetupPanel[2];
-	void*					_esp_privateStorage;
+@private
+    IBOutlet NSMatrix*        _eraseTypes;
+    void*                    _reservedEraseSetupPanel[2];
+    void*                    _esp_privateStorage;
 }
 
 /* --------------------------------------------------------------------------- */
diff -ruN /tmp/59329-18111/DiscRecordingUI.framework/Headers/DRSetupPanel.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRSetupPanel.h
--- /tmp/59329-18111/DiscRecordingUI.framework/Headers/DRSetupPanel.h	2019-06-05 16:02:09.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiscRecordingUI.framework/Headers/DRSetupPanel.h	2019-05-19 22:23:44.000000000 -0700
@@ -36,14 +36,18 @@
 @interface DRSetupPanel : NSPanel
 {
     /*All instance variables are private*/
-	IBOutlet NSButton*		_ok;
-	IBOutlet NSButton*		_cancel;
-	IBOutlet NSButton*		_eject;
-	IBOutlet NSTextField*	_userMessage;
-	IBOutlet NSImageView*	_icon;
-	IBOutlet id				_deviceChooser;
-	id						_sp_privateStorage;
-	void*					_reservedSetupPanel[2];
+@private
+    IBOutlet NSButton*      _eject;
+    IBOutlet NSImageView*   _icon;
+    IBOutlet id             _deviceChooser;
+    void*                   _reservedSetupPanel[2];
+    
+    @package
+    IBOutlet NSTextField*   _userMessage;
+    id                      _sp_privateStorage;
+    IBOutlet NSButton*      _ok;
+    IBOutlet NSButton*      _cancel;
+
 }
 
 /* ----------------------------------------------------------------------------- */

```