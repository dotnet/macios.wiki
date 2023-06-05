#LinkPresentation.framework

``` diff
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPError.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPError.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPError.h	2023-03-09 19:13:56
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPError.h	2023-05-19 22:17:02
@@ -1,35 +1,26 @@
 //
 //  LinkPresentation
-//  Copyright © 2015-2019 Apple Inc. All rights reserved.
+//  Copyright © 2015-2023 Apple Inc. All rights reserved.
 //
 
 #import <LinkPresentation/LPFoundation.h>
 
-/** LPErrorDomain is used to indicate a LinkPresentation error. */
-
 /// The domain for Link Presentation errors.
 LP_EXTERN NSErrorDomain const LPErrorDomain API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0));
 
-/** Constants used by NSError to indicate errors in the LinkPresentation domain. */
 typedef NS_ERROR_ENUM(LPErrorDomain, LPErrorCode) {
-    /** LPErrorUnknown indicates that an unknown error occurred. */
-
 /// An unknown error.
     LPErrorUnknown = 1,
 
-    /** LPErrorMetadataFetchFailed indicates that a metadata fetch failed.
-     This can be due to network conditions, server availability, or any number of other causes. */
-
 /// An error indicating that a metadata fetch failed.
     LPErrorMetadataFetchFailed,
 
-    /** LPErrorMetadataFetchCancelled indicates that the metadata fetch was cancelled by the client. */
-
 /// An error indicating that the metadata fetch was canceled by the client.
     LPErrorMetadataFetchCancelled,
 
-    /** LPErrorMetadataFetchTimedOut indicates that the metadata fetch took longer than allowed. */
-
 /// An error indicating that the metadata fetch took longer than allowed.
-    LPErrorMetadataFetchTimedOut
+    LPErrorMetadataFetchTimedOut,
+
+/// An error indicating that the metadata fetch was not allowed due to system policies.
+    LPErrorMetadataFetchNotAllowed API_AVAILABLE(macos(14.0), ios(17.0), watchos(10.0))
 } API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0));
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPLinkMetadata.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPLinkMetadata.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPLinkMetadata.h	2023-03-09 19:10:47
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPLinkMetadata.h	2023-05-19 22:17:02
@@ -7,10 +7,6 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-/**
- An LPLinkMetadata object contains metadata about a URL.
- */
-
 /// An object that contains metadata about a URL.
 ///
 /// Use ``LPLinkMetadata`` to store the metadata about a URL, including its
@@ -76,17 +72,10 @@
 LP_EXTERN API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0))
 @interface LPLinkMetadata : NSObject <NSCopying, NSSecureCoding>
 
-/** The original URL that metadata was requested from. */
-
 /// The original URL of the metadata request.
 @property (nonatomic, retain, nullable) NSURL *originalURL;
 
-/**
- The URL that metadata was retrieved from.
- This takes server-side redirects into account.
- */
-
-/// The URL that returns the metadata, taking server-side redirects into
+/// The URL that returned the metadata, taking server-side redirects into
 /// account.
 ///
 /// The URL that returns the metadata may differ from the
@@ -95,36 +84,17 @@
 /// has moved, or when the original URL is a domain alias.
 @property (nonatomic, retain, nullable) NSURL *URL;
 
-/**
- A title for the URL.
- */
-
 /// A representative title for the URL.
 @property (nonatomic, copy, nullable) NSString *title;
 
-/**
- An item provider which will return data corresponding to a representative
- icon for the URL.
- */
-
 /// An object that retrieves data corresponding to a representative icon for the
 /// URL.
 @property (nonatomic, retain, nullable) NSItemProvider *iconProvider;
 
-/**
- An item provider which will return data corresponding to a representative
- image for the URL.
- */
-
 /// An object that retrieves data corresponding to a representative image for
 /// the URL.
 @property (nonatomic, retain, nullable) NSItemProvider *imageProvider;
 
-/**
- An item provider which will return data corresponding to a representative
- video for the URL that AVFoundation can play.
- */
-
 /// An object that retrieves data corresponding to a representative video for
 /// the URL.
 ///
@@ -132,14 +102,11 @@
 /// <doc://com.apple.documentation/documentation/avfoundation> can play.
 @property (nonatomic, retain, nullable) NSItemProvider *videoProvider;
 
-/**
- A remote URL corresponding to a representative video for the URL.
-
- This may point to to a remote video file that AVFoundation can stream,
- or to a YouTube video URL.
- */
-
 /// A remote URL corresponding to a representative video for the URL.
+///
+/// This may reference a remote video file that
+/// <doc://com.apple.documentation/documentation/avfoundation> can stream,
+/// or a YouTube video URL.
 @property (nonatomic, retain, nullable) NSURL *remoteVideoURL;
 
 @end
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPLinkView.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPLinkView.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPLinkView.h	2023-03-09 19:13:56
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPLinkView.h	2023-05-19 22:17:02
@@ -15,12 +15,6 @@
 
 @class LPLinkMetadata;
 
-/**
- An LPLinkView provides a rich visual representation of an LPLinkMetadata object.
-
- @see `LPLinkMetadata`
- @see `LPMetadataProvider`
- */
 LP_EXTERN API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0))
 #if TARGET_OS_IPHONE
 /// A rich visual representation of a link.
@@ -79,21 +73,16 @@
 - (instancetype)initWithCoder:(NSCoder *)coder NS_UNAVAILABLE;
 - (void)encodeWithCoder:(NSCoder *)coder NS_UNAVAILABLE;
 
-
 /// Initializes a placeholder link view without metadata for a given URL.
 - (instancetype)initWithURL:(NSURL *)URL;
 
 /// Initializes a link view with specified metadata.
 - (instancetype)initWithMetadata:(LPLinkMetadata *)metadata;
 
-/**
- The LPLinkMetadata object with which to generate a rich presentation.
-
- The metadata can either be generated automatically from a URL by LPMetadataProvider,
- or manually constructed with the desired data.
- */
-
 /// The metadata from which to generate a rich presentation.
+///
+/// This can either be generated automatically from a URL by LPMetadataProvider,
+/// or manually constructed with the desired data.
 @property (nonatomic, copy) LPLinkMetadata *metadata;
 
 @end
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPMetadataProvider.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPMetadataProvider.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPMetadataProvider.h	2023-03-09 23:53:40
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPMetadataProvider.h	2023-05-20 01:47:32
@@ -9,18 +9,6 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-/**
- An LPMetadataProvider object retrieves metadata for a given URL.
-
- An instance of LPMetadataProvider can only be asked to retrieve metadata once;
- a new instance should be created for each request.
-
- A client must have the com.apple.security.network.client entitlement
- in order to be able to use LPMetadataProvider for remote URLs.
-
- @see `LPLinkMetadata`
- */
-
 /// An object that retrieves metadata for a URL.
 ///
 /// Use ``LPMetadataProvider`` to fetch metadata for a URL, including its title,
@@ -58,23 +46,11 @@
 /// }
 /// ```
 ///
-/// For more information about handling link presentation errors, see
+/// For more information about handling errors, see
 /// ``LinkPresentation/LPError``.
 LP_EXTERN API_AVAILABLE(macos(10.15), ios(13.0), watchos(9.0)) API_UNAVAILABLE(tvos)
 @interface LPMetadataProvider : NSObject
 
-/**
- Fetch metadata for the given URL.
-
- The completion handler will be called on a non-main queue.
-
- File URLs returned in the resultant LPLinkMetadata will be deleted
- when the completion handler returns.
-
- An exception will be thrown if this is called more than once
- on a particular LPMetadataProvider instance.
- */
-
 /// Fetches metadata for the given URL.
 ///
 /// Call this method once per ``LPMetadataProvider`` instance. If you attempt to
@@ -85,20 +61,29 @@
 /// necessary UI updates back to the main queue. When the completion handler
 /// returns, it deletes any file URLs returned in the resulting
 /// ``LPLinkMetadata``.
+///
+/// > Concurrency Note: You can call this method from synchronous code using a completion handler,
+/// > as shown on this page, or you can call it as an asynchronous method that has the
+/// > following declaration:
+/// >
+/// > ```swift
+/// >  func startFetchingMetadata(for url: URL) async throws -> LPLinkMetadata
+/// > ```
+/// >
+/// > For information about concurrency and asynchronous code in Swift, see <doc://com.apple.documentation/documentation/swift/calling-objective-c-apis-asynchronously>.
 - (void)startFetchingMetadataForURL:(NSURL *)URL completionHandler:(void(^)(LPLinkMetadata *_Nullable metadata, NSError *_Nullable error))completionHandler;
 
-/**
- Fetch metadata for the given NSURLRequest.
-
- The completion handler will be called on a non-main queue.
-
- File URLs returned in the resultant LPLinkMetadata will be deleted
- when the completion handler returns.
-
- An exception will be thrown if this is called more than once
- on a particular LPMetadataProvider instance.
- */
-
+/// Fetches metadata for the given ``NSURLRequest``.
+///
+/// Call this method once per ``LPMetadataProvider`` instance. If you attempt to
+/// fetch metadata multiple times on a single ``LPMetadataProvider`` instance,
+/// it throws an error.
+///
+/// The completion handler executes on a background queue. Dispatch any
+/// necessary UI updates back to the main queue. When the completion handler
+/// returns, it deletes any file URLs returned in the resulting
+/// ``LPLinkMetadata``.
+///
 /// > Concurrency Note: You can call this method from synchronous code using a completion handler,
 /// > as shown on this page, or you can call it as an asynchronous method that has the
 /// > following declaration:
@@ -110,13 +95,6 @@
 /// > For information about concurrency and asynchronous code in Swift, see <doc://com.apple.documentation/documentation/swift/calling-objective-c-apis-asynchronously>.
 - (void)startFetchingMetadataForRequest:(NSURLRequest *)request completionHandler:(void(^)(LPLinkMetadata *_Nullable metadata, NSError *_Nullable error))completionHandler API_AVAILABLE(macos(12.0), ios(15.0));
 
-/**
- Cancel a metadata request.
-
- If the request had not already completed, the completion handler will be invoked
- with the error code `LPErrorMetadataFetchCancelled`.
- */
-
 /// Cancels a metadata request.
 ///
 /// This method invokes the completion handler with the error code
@@ -124,15 +102,6 @@
 /// completed.
 - (void)cancel;
 
-/**
- A boolean value indicating whether LPMetadataProvider should download secondary
- resources specified by the metadata, like the icon, image, or video. If
- shouldFetchSubresources is set to `NO`, the returned LPLinkMetadata object will
- consist only of metadata retrieved from the main resource.
- 
- The default value is `YES`.
- */
-
 /// A Boolean value indicating whether to download subresources specified by the
 /// metadata.
 ///
@@ -143,16 +112,6 @@
 ///
 /// The default value is `true`.
 @property (nonatomic) BOOL shouldFetchSubresources;
-
-/**
- The time interval after which the request will automatically fail if it has not
- already completed.
-
- If the timeout is reached, no metadata is returned; the completion handler will
- be invoked with the error code `LPErrorMetadataFetchTimedOut`.
-
- The default timeout is 30 seconds.
-*/
 
 /// The time interval after which the request automatically fails if it hasn’t
 /// already completed.

```