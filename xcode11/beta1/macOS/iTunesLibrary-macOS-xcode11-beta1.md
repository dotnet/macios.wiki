#iTunesLibrary.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h	2018-09-15 06:40:45.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h	2019-05-25 00:34:53.000000000 -0400
@@ -49,9 +49,8 @@
 	@abstract A class representing an iTunes library whose metadata is being queried.
 */
 ITLIB_EXPORT @interface ITLibrary : NSObject
-{
-	void * _impl;
-}
+
+- (instancetype)init NS_UNAVAILABLE;
 
 /*! @abstract The version of iTunes being accessed. */
 @property (nonatomic, readonly, copy) NSString* applicationVersion;
@@ -120,7 +119,7 @@
 	@param error A pointer to a variable that will receive an NSError if this method fails. May be nil if caller does not care about error.
 	@return An ITLibrary instance, or nil if this method fails.
  */
-- (nullable instancetype)initWithAPIVersion:(NSString*)requestedAPIVersion options:(ITLibInitOptions)options error:(NSError **)error API_AVAILABLE(macos(10.14));
+- (nullable instancetype)initWithAPIVersion:(NSString*)requestedAPIVersion options:(ITLibInitOptions)options error:(NSError **)error API_AVAILABLE(macos(10.14)) NS_DESIGNATED_INITIALIZER;
 
 /*! 
 	@abstract Retrieves the artwork from a media file. 

```