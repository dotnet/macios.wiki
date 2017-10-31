#AudioVideoBridging.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBCentralManager.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBCentralManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBCentralManager.h	2017-07-17 18:33:34.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBCentralManager.h	2017-10-24 04:23:39.000000000 -0400
@@ -45,7 +45,7 @@
 /*!
 	@abstract	This method is called when an AVBInterface object is created for a NIC, either when the central manager is first started up or when the NIC is added later.
 	@param		interface	An instance of an AVBInterface subclass (as appropriate for the NIC) which has been added for the discovered NIC.
-	@discussion	The AVBCentralManager maintains it's own internal reference to the interface object until <code>didRevomeInterface:<code> is called with the same interface object,
+	@discussion	The AVBCentralManager maintains it's own internal reference to the interface object until <code>didRemoveInterface:<code> is called with the same interface object,
 				subclasses do not need to maintain another reference to this. A subclass does not need to call the AVBCentralManager implementation. 
 				Note this method is not called on the main thread and is not safe for performing UI actions.
  */

```