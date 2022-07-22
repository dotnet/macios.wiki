#Foundation.framework
## chamons
``` diff
diff -ruN /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAffineTransform.h /Applications/Xcode_14.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAffineTransform.h
--- /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAffineTransform.h	2022-06-14 23:11:36.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAffineTransform.h	2022-06-30 00:57:49.000000000 -0500
@@ -14,8 +14,7 @@
 
 NS_HEADER_AUDIT_BEGIN(nullability, sendability)
 
-NS_SWIFT_SENDABLE
-typedef struct {
+typedef struct NS_SWIFT_SENDABLE {
     CGFloat m11, m12, m21, m22;
     CGFloat tX, tY;
 } NSAffineTransformStruct;
diff -ruN /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSByteOrder.h /Applications/Xcode_14.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSByteOrder.h
--- /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSByteOrder.h	2022-06-14 22:16:00.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSByteOrder.h	2022-06-29 23:57:11.000000000 -0500
@@ -118,8 +118,8 @@
 }
 
 
-NS_SWIFT_SENDABLE typedef struct {unsigned int v;} NSSwappedFloat;
-NS_SWIFT_SENDABLE typedef struct {unsigned long long v;} NSSwappedDouble;
+typedef struct NS_SWIFT_SENDABLE {unsigned int v;} NSSwappedFloat;
+typedef struct NS_SWIFT_SENDABLE {unsigned long long v;} NSSwappedDouble;
 
 NS_INLINE NSSwappedFloat NSConvertHostFloatToSwapped(float x) {
     union fconv {
diff -ruN /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDecimal.h /Applications/Xcode_14.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDecimal.h
--- /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDecimal.h	2022-06-14 23:11:35.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDecimal.h	2022-06-30 00:57:48.000000000 -0500
@@ -39,8 +39,7 @@
 
 #define NSDecimalNoScale SHRT_MAX
 
-NS_SWIFT_SENDABLE
-typedef struct {
+typedef struct NS_SWIFT_SENDABLE {
     signed   int _exponent:8;
     unsigned int _length:4;     // length == 0 && isNegative -> NaN
     unsigned int _isNegative:1;
diff -ruN /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDictionary.h /Applications/Xcode_14.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDictionary.h
--- /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDictionary.h	2022-06-17 13:28:32.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDictionary.h	2022-06-30 08:28:44.000000000 -0500
@@ -153,7 +153,7 @@
 
 @end
 
-@interface NSDictionary<K, V> (NSGenericFastEnumeraiton) <NSFastEnumeration>
+@interface NSDictionary<K, V> (NSGenericFastEnumeration) <NSFastEnumeration>
 - (NSUInteger)countByEnumeratingWithState:(NSFastEnumerationState *)state objects:(K __unsafe_unretained _Nullable [_Nonnull])buffer count:(NSUInteger)len;
 @end
 
diff -ruN /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSGeometry.h /Applications/Xcode_14.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSGeometry.h
--- /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSGeometry.h	2022-06-17 10:25:02.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSGeometry.h	2022-06-30 18:25:50.000000000 -0500
@@ -51,8 +51,7 @@
 
 #else
 
-NS_SWIFT_SENDABLE
-typedef struct _NSPoint {
+typedef struct NS_SWIFT_SENDABLE _NSPoint {
     CGFloat x;
     CGFloat y;
 } NSPoint;
@@ -60,8 +59,7 @@
 typedef NSPoint *NSPointPointer;
 typedef NSPoint *NSPointArray;
 
-NS_SWIFT_SENDABLE
-typedef struct _NSSize {
+typedef struct NS_SWIFT_SENDABLE _NSSize {
     CGFloat width;		/* should never be negative */
     CGFloat height;		/* should never be negative */
 } NSSize;
@@ -69,8 +67,7 @@
 typedef NSSize *NSSizePointer;
 typedef NSSize *NSSizeArray;
 
-NS_SWIFT_SENDABLE
-typedef struct _NSRect {
+typedef struct NS_SWIFT_SENDABLE _NSRect {
     NSPoint origin;
     NSSize size;
 } NSRect;
@@ -93,8 +90,7 @@
 #endif
 
 #define NSEDGEINSETS_DEFINED 1
-NS_SWIFT_SENDABLE
-typedef struct NSEdgeInsets {
+typedef struct NS_SWIFT_SENDABLE NSEdgeInsets {
     CGFloat top;
     CGFloat left;
     CGFloat bottom;
diff -ruN /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProcessInfo.h /Applications/Xcode_14.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProcessInfo.h
--- /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProcessInfo.h	2022-06-17 14:28:50.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProcessInfo.h	2022-06-30 08:28:47.000000000 -0500
@@ -18,8 +18,7 @@
     NSOSF1OperatingSystem
 } API_DEPRECATED("Not supported", macos(10.0,10.10), ios(2.0,8.0), watchos(2.0,2.0), tvos(9.0,9.0));
 
-NS_SWIFT_SENDABLE
-typedef struct {
+typedef struct NS_SWIFT_SENDABLE {
     NSInteger majorVersion;
     NSInteger minorVersion;
     NSInteger patchVersion;
diff -ruN /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSRange.h /Applications/Xcode_14.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSRange.h
--- /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSRange.h	2022-06-14 23:11:35.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSRange.h	2022-06-30 00:57:47.000000000 -0500
@@ -9,8 +9,7 @@
 
 NS_HEADER_AUDIT_BEGIN(nullability, sendability)
 
-NS_SWIFT_SENDABLE
-typedef struct _NSRange {
+typedef struct NS_SWIFT_SENDABLE _NSRange {
     NSUInteger location;
     NSUInteger length;
 } NSRange;

```