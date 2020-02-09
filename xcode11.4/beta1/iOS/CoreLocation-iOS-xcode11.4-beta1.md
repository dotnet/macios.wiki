#CoreLocation.framework
## Alex [D]

To be commited:
https://github.com/dalexsoto/xamarin-macios/commit/108ef5e807a1f925082e2131e515d8875bc77055

``` diff
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocation.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocation.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocation.h	2019-11-04 22:27:34.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLLocation.h	2020-02-03 05:20:23.000000000 -0500
@@ -38,6 +38,15 @@
 typedef double CLLocationSpeed;
 
 /*
+ *  CLLocationSpeedAccuracy
+ *
+ *  Discussion:
+ *    Type used to represent a speed accuracy level in meters/second.  The lower the value the more
+ *    precise the speed is.  A negative accuracy value indicates an invalid speed.
+ */
+typedef double CLLocationSpeedAccuracy;
+
+/*
  *  CLLocationDirection
  *  
  *  Discussion:
@@ -47,6 +56,15 @@
 typedef double CLLocationDirection;
 
 /*
+ *  CLLocationDirectionAccuracy
+ *
+ *  Discussion:
+ *    Type used to represent a direction accuracy in degrees.  The lower the value the more precise the
+ *    direction is.  A negative accuracy value indicates an invalid direction.
+ */
+typedef double CLLocationDirectionAccuracy;
+
+/*
  *  CLLocationCoordinate2D
  *  
  *  Discussion:
@@ -223,6 +241,22 @@
     timestamp:(NSDate *)timestamp API_AVAILABLE(ios(4.2), macos(10.7));
 
 /*
+ *  initWithCoordinate:altitude:horizontalAccuracy:verticalAccuracy:course:courseAccuracy:speed:speedAccuracy:timestamp:
+ *
+ *  Discussion:
+ *    Initialize with the specified parameters.
+ */
+- (instancetype)initWithCoordinate:(CLLocationCoordinate2D)coordinate
+    altitude:(CLLocationDistance)altitude
+    horizontalAccuracy:(CLLocationAccuracy)hAccuracy
+    verticalAccuracy:(CLLocationAccuracy)vAccuracy
+    course:(CLLocationDirection)course
+    courseAccuracy:(CLLocationDirectionAccuracy)courseAccuracy
+    speed:(CLLocationSpeed)speed
+    speedAccuracy:(CLLocationSpeedAccuracy)speedAccuracy
+    timestamp:(NSDate *)timestamp API_AVAILABLE(ios(13.4), macos(10.15.4), watchos(6.2), tvos(13.4));
+
+/*
  *  coordinate
  *  
  *  Discussion:
@@ -266,6 +300,14 @@
 @property(readonly, nonatomic) CLLocationDirection course API_AVAILABLE(ios(2.2), macos(10.7));
 
 /*
+ *  courseAccuracy
+ *
+ *  Discussion:
+ *    Returns the course accuracy of the location in degrees.  Returns negative if course is invalid.
+ */
+@property(readonly, nonatomic) CLLocationDirectionAccuracy courseAccuracy API_AVAILABLE(ios(13.4), macos(10.15.4), watchos(6.2), tvos(13.4));
+
+/*
  *  speed
  *  
  *  Discussion:
@@ -274,6 +316,14 @@
 @property(readonly, nonatomic) CLLocationSpeed speed API_AVAILABLE(ios(2.2), macos(10.7));
 
 /*
+ *  speedAccuracy
+ *
+ *  Discussion:
+ *    Returns the speed accuracy of the location in m/s. Returns -1 if invalid.
+ */
+@property(readonly, nonatomic) CLLocationSpeedAccuracy speedAccuracy API_AVAILABLE(macos(10.15), ios(10.0), watchos(3.0), tvos(10.0));
+
+/*
  *  timestamp
  *  
  *  Discussion:

```