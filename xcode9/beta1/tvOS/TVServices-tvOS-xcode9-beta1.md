# TVServices.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h	2016-08-11 00:48:08.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h	2017-05-18 23:26:03.000000000 -0400
@@ -35,13 +35,48 @@
 
 /*!
  @property      imageURL
- @abstract      A URL giving the location of the image to display for this content item.
+ @abstract      A URL of an image to display for this content item.
+ @discussion    In tvOS 11.0 and later, use setImageURL:forTraits:. If no
+                URLs are set for trait combinations the system understands,
+                the value of this property will be used as a last resort,
+                for backwards compatibility with older tvOS.
  */
-@property (nonatomic, copy, nullable) NSURL *imageURL;
+@property (nonatomic, copy, nullable) NSURL *imageURL NS_DEPRECATED_IOS(9_0, 11_0, "Use setImageURL:forTraits: to set image URLs into TVContentItem.");
+
+/*!
+ @enum          TVContentItemImageTrait
+ @abstract      Option bits for imageURLForTraits: and setImageURL:forTraits:.
+ @discussion    In Objective C, use the bitwise OR (|) operator to combine
+                options together. Apple will not define values for the upper
+                16 bits of this 64-bit type (that is, 1<<48 and higher).
+ */
+typedef NS_OPTIONS(NSUInteger, TVContentItemImageTrait) {
+    
+    // specify one user interface style
+    TVContentItemImageTraitUserInterfaceStyleLight = (1 << 8),
+    TVContentItemImageTraitUserInterfaceStyleDark = (2 << 8),
+
+} NS_AVAILABLE_IOS(11_0);
+
+/*!
+ @method        imageURLForTraits:
+ @abstract      Retrieve a previously set image URL.
+ @discussion    Returns nil if no URL has been set for the given combination
+                of trait options.
+ */
+- (nullable NSURL *)imageURLForTraits:(TVContentItemImageTrait)traits;
+
+/*!
+ @method        setImageURL:forTraits:
+ @abstract      Set URLs of images to display for this content item.
+ @discussion    The aURL parameter can be nil to remove a previously set
+                value for the given trait combination.
+ */
+- (void)setImageURL:(nullable NSURL *)aURL forTraits:(TVContentItemImageTrait)traits;
 
 /*!
  @enum          TVContentItemImageShape
- @abstract
+ @abstract      Values for the imageShape property.
  */
 typedef NS_ENUM(NSInteger, TVContentItemImageShape) {
     TVContentItemImageShapeNone = 0,
@@ -76,6 +111,8 @@
  @property      title
  @abstract      The localized string title of the item.
  @discussion    String should be localized into the current user's locale.
+                This is the only property, other than topShelfItems, which is
+                used from a TVContentItem representing a section.
  */
 @property (nonatomic, copy, nullable) NSString *title;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVServices.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVServices.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVServices.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVServices.apinotes	2017-05-18 22:17:19.000000000 -0400
@@ -0,0 +1,5 @@
+---
+Name: TVServices
+Functions:
+- Name: TVTopShelfImageSizeForShape
+  SwiftName: 'TVTopShelfImageSize(shape:style:)'

```