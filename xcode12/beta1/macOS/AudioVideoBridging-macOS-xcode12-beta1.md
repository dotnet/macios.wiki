#AudioVideoBridging.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221Entity.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221Entity.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221Entity.h	2020-02-29 03:52:50.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221Entity.h	2020-06-06 08:29:32.000000000 -0400
@@ -2,7 +2,7 @@
 //  AVB17221Entity.h
 //  AudioVideoBridging
 //
-//  Copyright (c) 2010-2019 Apple Inc. All rights reserved.
+//  Copyright (c) 2010-2020 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -29,12 +29,7 @@
  */
 API_AVAILABLE(macos(10.8))
 @interface AVB17221Entity : NSObject
-{
-	@private
-	io_service_t service;
-	io_object_t interestNotficiation;
-	IONotificationPortRef notificationPort;
-}
+
 
 /*!
 	@property	localEntity
@@ -128,7 +123,7 @@
 	@property	entityDiscovery
 	@abstract	The AVB17221EntityDiscovery object which discovered the entity.
  */
-@property (assign, nullable) AVB17221EntityDiscovery *entityDiscovery;
+@property (weak, nullable) AVB17221EntityDiscovery *entityDiscovery;
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221EntityDiscovery.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221EntityDiscovery.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221EntityDiscovery.h	2020-02-29 03:52:50.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221EntityDiscovery.h	2020-06-06 08:29:32.000000000 -0400
@@ -2,13 +2,11 @@
 //  AVB17221EntityDiscovery.h
 //  AudioVideoBridging
 //
-//  Copyright (c) 2010-2019 Apple Inc. All rights reserved.
+//  Copyright (c) 2010-2020 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
 
-#include <IOKit/IOKitLib.h>
-
 NS_ASSUME_NONNULL_BEGIN
 
 @class AVB17221Entity;
@@ -30,25 +28,6 @@
  */
 API_AVAILABLE(macos(10.8))
 @interface AVB17221EntityDiscovery : NSObject
-{
-	@private
-	io_connect_t connection;
-	
-	IONotificationPortRef notificationPort;
-	
-	dispatch_queue_t callbackQueue;
-	dispatch_queue_t callbackActionQueue;
-	
-	io_iterator_t localArrivalIterator;
-	io_iterator_t localDepartureIterator;
-	io_iterator_t remoteArrivalIterator;
-	io_iterator_t remoteDepartureIterator;
-	
-	NSMutableDictionary *localEntities;
-	NSMutableDictionary *remoteEntities;
-	
-	io_object_t notification;
-}
 
 /*!
 	@property	interfaceName
@@ -60,13 +39,13 @@
 	@property	interface
 	@abstract	The AVBInterface object which owns this object. This may be nil if it was not created by an instance of AVBInterface
  */
-@property (readonly, assign, nullable) AVBInterface *interface;
+@property (readonly, weak, nullable) AVBInterface *interface;
 
 /*!
 	@property	discoveryDelegate
 	@abstract	The delegate, implementing the AVB17221EntityDiscoveryDelegate protocol, which will handle entities arriving, departing and changing properties.
  */
-@property (assign, nullable) id <AVB17221EntityDiscoveryDelegate> discoveryDelegate;
+@property (weak, nullable) id <AVB17221EntityDiscoveryDelegate> discoveryDelegate;
 
 /*!
 	@method		initWithInterfaceName:
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB1722ControlInterface.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB1722ControlInterface.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB1722ControlInterface.h	2020-02-29 03:52:50.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB1722ControlInterface.h	2020-06-06 08:29:31.000000000 -0400
@@ -2,7 +2,7 @@
 //  AVB1722ControlInterface.h
 //  AudioVideoBridging
 //
-//  Copyright (c) 2010-2019 Apple Inc. All rights reserved.
+//  Copyright (c) 2010-2020 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -21,15 +21,14 @@
  */
 API_AVAILABLE(macos(10.8))
 @interface AVB1722ControlInterface : NSObject
-{
-}
+
 
 @property (readonly, copy) NSString *interfaceName;
 /*!
  @property	interface
  @abstract	The AVBInterface object which owns this object. This may be nil if it was not created by an instance of AVBInterface
  */
-@property (readonly, assign, nullable) AVBInterface *interface;
+@property (readonly, weak, nullable) AVBInterface *interface;
 
 - (instancetype)init NS_UNAVAILABLE;
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBInterface.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBInterface.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBInterface.h	2020-02-29 03:52:50.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBInterface.h	2020-06-06 08:29:31.000000000 -0400
@@ -43,18 +43,18 @@
 	@property	entityDiscovery
 	@abstract	The IEEE Std 1722.1™-2013 entity discovery for the interface.
  */
-@property (retain, readonly, nullable) AVB17221EntityDiscovery *entityDiscovery;
+@property (strong, readonly, nullable) AVB17221EntityDiscovery *entityDiscovery;
 
 /*!
 	@property	aecp
 	@abstract	The IEEE Std 1722.1™-2013 AECP interface for the interface.
  */
-@property (retain, readonly, nullable) AVB17221AECPInterface *aecp;
+@property (strong, readonly, nullable) AVB17221AECPInterface *aecp;
 /*!
 	@property	acmp
 	@abstract	The IEEE Std 1722.1™-2013 ACMP interface for the interface.
  */
-@property (retain, readonly, nullable) AVB17221ACMPInterface *acmp;
+@property (strong, readonly, nullable) AVB17221ACMPInterface *acmp;
 
 /*!
  @method		macAddressForInterfaceNamed:

```