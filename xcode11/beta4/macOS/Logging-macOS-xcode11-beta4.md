#Logging.framework

``` diff
diff -ruN /tmp/20144-16294/Logging.framework/Headers/Enumerator.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Logging.framework/Headers/Enumerator.h
--- /tmp/20144-16294/Logging.framework/Headers/Enumerator.h	2019-07-17 15:22:12.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Logging.framework/Headers/Enumerator.h	2019-07-08 00:53:28.000000000 -0400
@@ -39,18 +39,6 @@
 OS_EXPORT
 @interface OSLogEnumerator : NSEnumerator
 
-/*!
- * @property currentPosition
- *
- * @abstract
- * The position of the last entry yielded by the enumerator.
- *
- * @discussion
- * A second enumerator can be created with the same OSLogStore and
- * this position.
- */
-@property (nonatomic, readonly) OSLogPosition *currentPosition;
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/20144-16294/Logging.framework/Headers/Store.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Logging.framework/Headers/Store.h
--- /tmp/20144-16294/Logging.framework/Headers/Store.h	2019-07-17 15:22:12.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Logging.framework/Headers/Store.h	2019-07-11 10:33:13.000000000 -0400
@@ -137,20 +137,6 @@
 NS_SWIFT_NAME(position(date:));
 
 /*!
- * @method positionsWithDate
- *
- * @abstract
- * Return an array of positions representing each occurrence of a
- * particular date. The same date can be observed more than once due
- * to time changes.
- *
- * @param date
- * The date to look for.
- */
-- (NSArray<OSLogPosition *> *)positionsWithDate:(NSDate *)date
-NS_SWIFT_NAME(positions(date:));
-
-/*!
  * @method positionWithTimeIntervalSinceEnd
  *
  * @abstract

```