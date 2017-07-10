#TVServices.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h	2017-06-09 20:38:35.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h	2017-06-30 04:14:44.000000000 -0400
@@ -36,10 +36,11 @@
 /*!
  @property      imageURL
  @abstract      A URL of an image to display for this content item.
- @discussion    In tvOS 11.0 and later, use setImageURL:forTraits:. If no
-                URLs are set for trait combinations the system understands,
-                the value of this property will be used as a last resort,
-                for backwards compatibility with older tvOS.
+ @discussion    In tvOS 11.0 and later, use setImageURL:forTraits: to set URLs
+                for specific system states. If no URLs are set for trait
+                combinations the system understands, the value of this
+                property will be used as a last resort, for backwards
+                compatibility with older tvOS.
  */
 @property (nonatomic, copy, nullable) NSURL *imageURL NS_DEPRECATED_IOS(9_0, 11_0, "Use setImageURL:forTraits: to set image URLs into TVContentItem.");
 
@@ -52,7 +53,9 @@
  */
 typedef NS_OPTIONS(NSUInteger, TVContentItemImageTrait) {
     
-    // specify one user interface style
+    // Specify at most one user interface style.
+    // If there is no URL for the trait describing the system's current state,
+    // the system will try the other one.
     TVContentItemImageTraitUserInterfaceStyleLight = (1 << 8),
     TVContentItemImageTraitUserInterfaceStyleDark = (2 << 8),
 

```