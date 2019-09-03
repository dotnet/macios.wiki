#CoreData.framework
https://github.com/xamarin/xamarin-macios/pull/6896

``` diff
diff -ruN /tmp/24068-27779/CoreData.framework/Headers/NSFetchedResultsController.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchedResultsController.h
--- /tmp/24068-27779/CoreData.framework/Headers/NSFetchedResultsController.h	2019-07-29 14:48:08.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchedResultsController.h	2019-07-25 17:46:29.000000000 -0400
@@ -51,7 +51,7 @@
 @protocol NSFetchedResultsControllerDelegate;
 @protocol NSFetchedResultsSectionInfo;
 
-@class NSDiffableDataSourceSnapshot<ItemIdentifierType, SectionIdentifierType>;
+@class NSDiffableDataSourceSnapshot<SectionIdentifierType, ItemIdentifierType>;
 
 API_AVAILABLE(macosx(10.12),ios(3.0))
 @interface NSFetchedResultsController<ResultType:id<NSFetchRequestResult>> : NSObject

```