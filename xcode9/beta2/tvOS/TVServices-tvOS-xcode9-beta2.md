# TVServices.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h	2017-05-18 23:26:03.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h	2017-06-09 20:38:35.000000000 -0400
@@ -56,7 +56,7 @@
     TVContentItemImageTraitUserInterfaceStyleLight = (1 << 8),
     TVContentItemImageTraitUserInterfaceStyleDark = (2 << 8),
 
-} NS_AVAILABLE_IOS(11_0);
+} API_AVAILABLE(tvos(11.0));
 
 /*!
  @method        imageURLForTraits:
@@ -64,7 +64,7 @@
  @discussion    Returns nil if no URL has been set for the given combination
                 of trait options.
  */
-- (nullable NSURL *)imageURLForTraits:(TVContentItemImageTrait)traits;
+- (nullable NSURL *)imageURLForTraits:(TVContentItemImageTrait)traits API_AVAILABLE(tvos(11.0));
 
 /*!
  @method        setImageURL:forTraits:
@@ -72,7 +72,7 @@
  @discussion    The aURL parameter can be nil to remove a previously set
                 value for the given trait combination.
  */
-- (void)setImageURL:(nullable NSURL *)aURL forTraits:(TVContentItemImageTrait)traits;
+- (void)setImageURL:(nullable NSURL *)aURL forTraits:(TVContentItemImageTrait)traits API_AVAILABLE(tvos(11.0));
 
 /*!
  @enum          TVContentItemImageShape
@@ -86,7 +86,7 @@
     TVContentItemImageShapeHDTV,	// ~ 16 : 9
     TVContentItemImageShapeWide,	// ~ 8 : 3
     TVContentItemImageShapeExtraWide,	// ~ 87 : 28
-} NS_AVAILABLE_IOS(9_0);
+};
 
 /*!
  @property      imageShape

```