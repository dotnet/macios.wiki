#CoreData.framework

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSEntityMapping.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSEntityMapping.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSEntityMapping.h	2018-05-31 04:40:23.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSEntityMapping.h	2018-06-12 21:38:12.000000000 -0400
@@ -47,7 +47,8 @@
 
     struct __entityMappingFlags {
         unsigned int _isInUse:1;
-        unsigned int _reservedEntityMapping:31;
+        unsigned int _changeIsConstraintOnly:1;
+        unsigned int _reservedEntityMapping:30;
     } _entityMappingFlags;
 #endif
 }

```