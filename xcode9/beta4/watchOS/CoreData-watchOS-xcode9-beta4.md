#CoreData.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreResult.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreResult.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreResult.h	2017-06-30 02:00:19.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreResult.h	2017-07-14 13:58:56.000000000 -0400
@@ -98,13 +98,9 @@
 }
 
 // Return the result. See NSPersistentHistoryResultType for options
-@property (strong, readonly) id result; //make nullable
+@property (nullable, strong, readonly) id result;
 @property (readonly) NSPersistentHistoryResultType resultType;
 
-//to remain private
-- (instancetype)initWithResultType:(NSPersistentHistoryResultType)type andResult:(id)result;
-- (instancetype)initWithSubresults:(NSArray*)subresults;
-
 @end
 
 NS_ASSUME_NONNULL_END

```