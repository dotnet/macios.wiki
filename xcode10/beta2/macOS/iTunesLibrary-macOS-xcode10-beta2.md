#iTunesLibrary.framework
https://github.com/xamarin/xamarin-macios/pull/4462

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h	2018-05-25 20:16:05.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaItem.h	2018-06-10 05:24:27.000000000 -0400
@@ -136,6 +136,7 @@
     ITLibMediaItemPlayStatusUnplayed= 2,
 };
 
+@class ITLibMediaItemData;
 
 /*!
 	@abstract A media item represents a single piece of media (such as a song, a video, a podcast, etc) in the iTunes library. 
@@ -145,7 +146,7 @@
  */
 ITLIB_EXPORT @interface ITLibMediaItem : ITLibMediaEntity
 {
-	void * _data;
+	ITLibMediaItemData * _data;
 }
 
 /*! @abstract The title of this media item. May be empty. */
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h	2018-05-25 20:16:05.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibrary.h	2018-06-10 05:24:27.000000000 -0400
@@ -31,6 +31,20 @@
     ITLibExportFeatureNone = 0
 };
 
+/*!
+ @enum           ITLibInitOptions
+ @abstract       These constants describe the options that can be passed supported by a given iTunes library.
+ @constant       ITLibExportFeatureNone
+ No features are supported
+ */
+typedef NS_ENUM( NSUInteger, ITLibInitOptions )
+{
+	ITLibInitOptionNone = 0,
+	
+	/*! ITLibrary will be initialized but no iTunes library data will be loaded. Data will be lazy-loaded upon request. */
+	ITLibInitOptionLazyLoadData = 1
+};
+
 /*! 
 	@abstract A class representing an iTunes library whose metadata is being queried.
 */
@@ -51,6 +65,7 @@
 /*! @abstract The minor version number of this API. */
 @property (nonatomic, readonly, assign) NSUInteger apiMinorVersion;
 
+/*! @abstract The location of the iTunes music folder. */
 @property (nonatomic, readonly, copy, nullable) NSURL* mediaFolderLocation ITLIB_AVAILABLE(12.5.2);
 
 /*! @abstract The location of the iTunes music folder. Replaced by mediaFolderLocation. */
@@ -73,7 +88,18 @@
 	@param error A pointer to a variable that will receive an NSError if this method fails. May be nil if caller does not care about error.
 	@return An ITLibrary instance, or nil if this method fails.
  */
-+ (nullable instancetype) libraryWithAPIVersion:(NSString*)requestedAPIVersion error:(NSError **)error;
++ (nullable instancetype)libraryWithAPIVersion:(NSString*)requestedAPIVersion error:(NSError **)error;
+
+/*!
+	@abstract Creates and initializes an instance of ITLibrary which can be used to retrieve media entities.
+ 	@discussion Unless the ITLibInitOptionLazyLoadData option is specified, the default iTunes database for the current user will be
+ 				read and parsed upon initialization of the ITLibrary class, and all media entities will be cached in memory.
+	@param requestedAPIVersion The version of the iTunesLibrary API that the application is requesting, provide "1.0" if unknown.
+ 	@param options Options that change the initialization behavior.
+	@param error A pointer to a variable that will receive an NSError if this method fails. May be nil if caller does not care about error.
+	@return An ITLibrary instance, or nil if this method fails.
+ */
++ (nullable instancetype)libraryWithAPIVersion:(NSString*)requestedAPIVersion options:(ITLibInitOptions)options error:(NSError **)error API_AVAILABLE(macos(10.14));
 
 /*!
 	@abstract Initializes an instance of ITLibrary which can be used to retrieve media entities.
@@ -83,20 +109,36 @@
 	@param error A pointer to a variable that will receive an NSError if this method fails. May be nil if caller does not care about error.
 	@return An ITLibrary instance, or nil if this method fails.
  */
-- (nullable instancetype) initWithAPIVersion:(NSString*)requestedAPIVersion error:(NSError **)error;
+- (nullable instancetype)initWithAPIVersion:(NSString*)requestedAPIVersion error:(NSError **)error;
+
+/*!
+	@abstract Initializes an instance of ITLibrary which can be used to retrieve media entities.
+	@discussion Unless the ITLibInitOptionLazyLoadData option is specified, the default iTunes database for the current user will be
+ 				read and parsed upon initialization of the ITLibrary class, and all media entities will be cached in memory.
+	@param requestedAPIVersion The version of the iTunesLibrary API that the application is requesting, provide "1.0" if unknown.
+ 	@param options Options that change the initialization behavior.
+	@param error A pointer to a variable that will receive an NSError if this method fails. May be nil if caller does not care about error.
+	@return An ITLibrary instance, or nil if this method fails.
+ */
+- (nullable instancetype)initWithAPIVersion:(NSString*)requestedAPIVersion options:(ITLibInitOptions)options error:(NSError **)error API_AVAILABLE(macos(10.14));
 
 /*! 
 	@abstract Retrieves the artwork from a media file. 
 	@param mediaFileURL The URL of the media file whose artwork should be extracted.
 	@return A ITLibArtwork instance represeting the media file artwork, or nil if the artwork was not found or could not be extracted.
  */
-- (nullable ITLibArtwork*) artworkForMediaFile:(NSURL*)mediaFileURL;
+- (nullable ITLibArtwork*)artworkForMediaFile:(NSURL*)mediaFileURL;
 
 /*!
 	@abstract Refreshes the data used by the framework.
 	@return YES if the data was reloaded, false if an error occurred.
  */
-- (BOOL) reloadData;
+- (BOOL)reloadData;
+
+/*!
+ 	@abstract Unloads the data used by the framework.
+ */
+- (void)unloadData API_AVAILABLE(macos(10.14));
 
 @end
 

```