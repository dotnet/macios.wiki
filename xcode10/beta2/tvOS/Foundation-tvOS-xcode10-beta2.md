#Foundation.framework

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.apinotes /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.apinotes
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.apinotes	2018-05-19 00:23:10.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.apinotes	2018-06-09 20:04:33.000000000 -0400
@@ -1370,7 +1370,7 @@
 - Name: NSURLBookmarkFileCreationOptions
   SwiftName: NSURL.BookmarkFileCreationOptions
 - Name: NSRunLoopMode
-  SwiftName: RunLoopMode
+  SwiftName: RunLoop.Mode
 Globals:
 - Name: NSAppleScriptErrorMessage
   SwiftName: NSAppleScript.errorMessage
@@ -1390,6 +1390,8 @@
   SwiftName: NSItemProvider.errorDomain
 - Name: NSCurrentLocaleDidChangeNotification
   SwiftName: NSLocale.currentLocaleDidChangeNotification
+- Name: NSDefaultRunLoopMode
+  SwiftName: default
 - Name: NSNetServicesErrorDomain
   SwiftName: NSNetService.errorDomain
 - Name: NSNetServicesErrorCode
@@ -1400,6 +1402,8 @@
   SwiftName: Port.didBecomeInvalidNotification
 - Name: NSProcessInfoThermalStateDidChangeNotification
   SwiftName: ProcessInfo.thermalStateDidChangeNotification
+- Name: NSRunLoopCommonModes
+  SwiftName: common
 - Name: NSTaskDidTerminateNotification
   SwiftName: Process.didTerminateNotification
 - Name: NSTextCheckingAllSystemTypes
@@ -1793,9 +1797,16 @@
   SwiftName: byLines
 SwiftVersions:
 - Version: 4
+  Globals:
+  - Name: NSRunLoopCommonModes
+    SwiftName: commonModes
+  - Name: NSDefaultRunLoopMode
+    SwiftName: defaultRunLoopMode
   Typedefs:
   - Name: NSAttributedStringKey
     SwiftName: NSAttributedStringKey
+  - Name: NSRunLoopMode
+    SwiftName: RunLoopMode
 - Version: 3
   Classes:
   - Name: NSDimension
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h	2018-05-31 04:40:28.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h	2018-06-09 02:38:21.000000000 -0400
@@ -288,6 +288,12 @@
 #define NS_ENUM(...) CF_ENUM(__VA_ARGS__)
 #define NS_OPTIONS(_type, _name) CF_OPTIONS(_type, _name)
 
+/* NS_CLOSED_ENUM is only for enums which are guaranteed to never gain an additional case.
+ 
+Usually, this is because the enum represents a mathematically complete set. For example: NSComparisonResult. Once an enum is marked as closed, it is a binary and source incompatible change to add a new value. If there is any doubt about an enum gaining a private or additional public case in the future, use NS_ENUM instead.
+*/
+#define NS_CLOSED_ENUM(_type, _name) CF_CLOSED_ENUM(_type, _name)
+
 /* */
 
 #define _NS_TYPED_ENUM _CF_TYPED_ENUM
@@ -519,7 +525,22 @@
 FOUNDATION_EXPORT void NSLog(NSString *format, ...) NS_FORMAT_FUNCTION(1,2) NS_NO_TAIL_CALL;
 FOUNDATION_EXPORT void NSLogv(NSString *format, va_list args) NS_FORMAT_FUNCTION(1,0) NS_NO_TAIL_CALL;
 
-typedef NS_ENUM(NSInteger, NSComparisonResult) {NSOrderedAscending = -1L, NSOrderedSame, NSOrderedDescending};
+/*
+ These constants are used to indicate how items in a request are ordered, from the first one given in a method invocation or function call to the last (that is, left to right in code).
+ 
+ Given the function:
+   NSComparisonResult f(int a, int b)
+ 
+ If:
+    a < b   then return NSOrderedAscending. The left operand is smaller than the right operand.
+    a > b   then return NSOrderedDescending. The left operand is greater than the right operand.
+    a == b  then return NSOrderedSame. The operands are equal.
+*/
+typedef NS_CLOSED_ENUM(NSInteger, NSComparisonResult) {
+    NSOrderedAscending = -1L,
+    NSOrderedSame,
+    NSOrderedDescending
+};
 
 #if NS_BLOCKS_AVAILABLE
 typedef NSComparisonResult (^NSComparator)(id obj1, id obj2);

```