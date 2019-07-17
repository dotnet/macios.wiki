#Foundation.framework

``` diff
diff -ruN /tmp/25765-3964/Foundation.framework/Headers/NSArray.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSArray.h
--- /tmp/25765-3964/Foundation.framework/Headers/NSArray.h	2019-07-17 15:22:52.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSArray.h	2019-07-11 10:32:25.000000000 -0400
@@ -104,8 +104,8 @@
 
 @end
 
-API_AVAILABLE(macosx(10.14), ios(12.0), watchos(5.0), tvos(12.0))
-NS_SWIFT_UNAVAILABLE("NSArray diffing methods are not available in Swift")
+API_AVAILABLE(macosx(10.15), ios(13.0), watchos(6.0), tvos(13.0))
+NS_SWIFT_UNAVAILABLE("NSArray diffing methods are not available in Swift, use Collection.difference(from:) instead")
 @interface NSArray<ObjectType> (NSArrayDiffing)
 
 - (NSOrderedCollectionDifference<ObjectType> *)differenceFromArray:(NSArray<ObjectType> *)other withOptions:(NSOrderedCollectionDifferenceCalculationOptions)options usingEquivalenceTest:(BOOL (NS_NOESCAPE ^)(ObjectType obj1, ObjectType obj2))block;
@@ -191,7 +191,7 @@
 
 @end
 
-API_AVAILABLE(macosx(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+API_AVAILABLE(macosx(10.15), ios(13.0), watchos(6.0), tvos(13.0))
 NS_SWIFT_UNAVAILABLE("NSMutableArray diffing methods are not available in Swift")
 @interface NSMutableArray<ObjectType> (NSMutableArrayDiffing)
 
diff -ruN /tmp/25765-3964/Foundation.framework/Headers/NSOrderedCollectionChange.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSOrderedCollectionChange.h
--- /tmp/25765-3964/Foundation.framework/Headers/NSOrderedCollectionChange.h	2019-07-17 15:22:52.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSOrderedCollectionChange.h	2019-07-11 10:31:10.000000000 -0400
@@ -9,9 +9,9 @@
 typedef NS_ENUM(NSInteger, NSCollectionChangeType) {
     NSCollectionChangeInsert,
     NSCollectionChangeRemove
-} API_AVAILABLE(macosx(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+} API_AVAILABLE(macosx(10.15), ios(13.0), watchos(6.0), tvos(13.0));
 
-API_AVAILABLE(macosx(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+API_AVAILABLE(macosx(10.15), ios(13.0), watchos(6.0), tvos(13.0))
 @interface NSOrderedCollectionChange<ObjectType> : NSObject
 #ifndef __OBJC2__
 {
diff -ruN /tmp/25765-3964/Foundation.framework/Headers/NSOrderedCollectionDifference.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSOrderedCollectionDifference.h
--- /tmp/25765-3964/Foundation.framework/Headers/NSOrderedCollectionDifference.h	2019-07-17 15:22:52.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSOrderedCollectionDifference.h	2019-07-11 10:31:10.000000000 -0400
@@ -19,9 +19,9 @@
     /// Assume objects that were uniquely removed and inserted were moved.
     /// This is useful when diffing based on identity instead of equality.
     NSOrderedCollectionDifferenceCalculationInferMoves = (1 << 2UL)
-} API_AVAILABLE(macosx(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+} API_AVAILABLE(macosx(10.15), ios(13.0), watchos(6.0), tvos(13.0));
 
-API_AVAILABLE(macosx(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+API_AVAILABLE(macosx(10.15), ios(13.0), watchos(6.0), tvos(13.0))
 @interface NSOrderedCollectionDifference<ObjectType> : NSObject <NSFastEnumeration>
 #ifndef __OBJC2__
 {
diff -ruN /tmp/25765-3964/Foundation.framework/Headers/NSOrderedSet.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSOrderedSet.h
--- /tmp/25765-3964/Foundation.framework/Headers/NSOrderedSet.h	2019-07-17 15:22:52.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSOrderedSet.h	2019-07-12 11:17:09.000000000 -0400
@@ -107,8 +107,8 @@
 
 @end
 
-API_AVAILABLE(macosx(10.14), ios(12.0), watchos(5.0), tvos(12.0))
-NS_SWIFT_UNAVAILABLE("NSOrderedSet diffing methods are not available in Swift")
+API_AVAILABLE(macosx(10.15), ios(13.0), watchos(6.0), tvos(13.0))
+NS_SWIFT_UNAVAILABLE("NSOrderedSet diffing methods are not available in Swift, use Collection.difference(from:) instead")
 @interface NSOrderedSet<ObjectType> (NSOrderedSetDiffing)
 
 - (NSOrderedCollectionDifference<ObjectType> *)differenceFromOrderedSet:(NSOrderedSet<ObjectType> *)other withOptions:(NSOrderedCollectionDifferenceCalculationOptions)options usingEquivalenceTest:(BOOL (NS_NOESCAPE ^)(ObjectType obj1, ObjectType obj2))block;
@@ -182,7 +182,7 @@
 
 @end
 
-API_AVAILABLE(macosx(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+API_AVAILABLE(macosx(10.15), ios(13.0), watchos(6.0), tvos(13.0))
 NS_SWIFT_UNAVAILABLE("NSMutableOrderedSet diffing methods are not available in Swift")
 @interface NSMutableOrderedSet<ObjectType> (NSMutableOrderedSetDiffing)
 

```