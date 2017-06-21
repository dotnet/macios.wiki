#AudioVideoBridging.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBInterface.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBInterface.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBInterface.h	2017-05-07 04:24:09.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBInterface.h	2017-06-10 20:50:43.000000000 -0400
@@ -90,7 +90,7 @@
  */
 + (BOOL)isAVBCapableInterfaceNamed:(NSString *)anInterfaceName;
 
-- (instancetype)init;
+- (instancetype)init NS_UNAVAILABLE;
 
 /*!
 	@method		initWithInterfaceName:
@@ -98,7 +98,7 @@
 	@param		anInterfaceName	The BSD name of the interface.
 	@result		The initialized receiver.
  */
-- (nullable instancetype)initWithInterfaceName:(NSString *)anInterfaceName;
+- (nullable instancetype)initWithInterfaceName:(NSString *)anInterfaceName NS_DESIGNATED_INITIALIZER;
 
 /*!
  @method		myGUID

```