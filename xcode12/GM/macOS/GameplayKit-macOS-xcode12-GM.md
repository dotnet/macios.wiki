#GameplayKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKDecisionTree.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKDecisionTree.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKDecisionTree.h	2020-08-13 09:33:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKDecisionTree.h	2020-06-06 02:57:01.000000000 -0400
@@ -88,9 +88,7 @@
  *
  * @return GKDecisionTree created by learning from the provided examples for the provided attributes
  */
-- (instancetype)initWithExamples:(NSArray <NSArray <id <NSObject>>*>*)examples
-                         actions:(NSArray <id <NSObject>>*)actions
-                      attributes:(NSArray <id <NSObject>>*)attributes;
+- (instancetype)initWithExamples:(NSArray <NSArray <id <NSObject>>*>*)examples actions:(NSArray <id <NSObject>>*)actions attributes:(NSArray <id <NSObject>>*)attributes;
 
 /**
  * Initializes a decision tree from the contents of a file
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKVersion.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKVersion.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKVersion.h	2020-08-13 09:33:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKVersion.h	2020-06-06 01:11:27.000000000 -0400
@@ -1 +1 @@
-#define GK_VERSION 94000000
+#define GK_VERSION 80000000

```