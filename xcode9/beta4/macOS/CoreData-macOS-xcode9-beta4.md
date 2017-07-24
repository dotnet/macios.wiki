#CoreData.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreResult.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreResult.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreResult.h	2017-06-29 23:37:44.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSPersistentStoreResult.h	2017-07-13 01:09:54.000000000 -0400
@@ -127,13 +127,9 @@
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