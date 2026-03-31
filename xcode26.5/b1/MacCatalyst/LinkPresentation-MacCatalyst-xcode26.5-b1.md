#LinkPresentation.framework

``` diff
diff -ruN /Applications/Xcode_26.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/LinkPresentation.framework/Headers/LPLinkMetadata.h /Applications/Xcode_26.5.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/LinkPresentation.framework/Headers/LPLinkMetadata.h
--- /Applications/Xcode_26.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/LinkPresentation.framework/Headers/LPLinkMetadata.h	2026-02-22 11:03:17
+++ /Applications/Xcode_26.5.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/LinkPresentation.framework/Headers/LPLinkMetadata.h	2026-03-19 02:03:53
@@ -105,8 +105,7 @@
 /// A remote URL corresponding to a representative video for the URL.
 ///
 /// This may reference a remote video file that
-/// <doc://com.apple.documentation/documentation/avfoundation> can stream,
-/// or a YouTube video URL.
+/// <doc://com.apple.documentation/documentation/avfoundation> can stream.
 @property (nonatomic, retain, nullable) NSURL *remoteVideoURL;
 
 @end

```