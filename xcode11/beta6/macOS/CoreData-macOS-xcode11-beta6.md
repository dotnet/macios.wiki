#CoreData.framework
https://github.com/xamarin/xamarin-macios/pull/6896

``` diff
diff -ruN /tmp/94691-22895/CoreData.framework/Headers/NSFetchedResultsController.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchedResultsController.h
--- /tmp/94691-22895/CoreData.framework/Headers/NSFetchedResultsController.h	2019-08-19 19:27:14.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreData.framework/Headers/NSFetchedResultsController.h	2019-08-06 21:08:06.000000000 -0400
@@ -51,7 +51,7 @@
 @protocol NSFetchedResultsControllerDelegate;
 @protocol NSFetchedResultsSectionInfo;
 
-@class NSDiffableDataSourceSnapshot<ItemIdentifierType, SectionIdentifierType>;
+@class NSDiffableDataSourceSnapshot<SectionIdentifierType, ItemIdentifierType>;
 
 API_AVAILABLE(macosx(10.12),ios(3.0))
 @interface NSFetchedResultsController<ResultType:id<NSFetchRequestResult>> : NSObject

```