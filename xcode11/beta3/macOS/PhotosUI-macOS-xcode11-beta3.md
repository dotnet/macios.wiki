#PhotosUI.framework
https://github.com/xamarin/xamarin-macios/pull/6624

``` diff
diff -ruN /tmp/95550-21666/PhotosUI.framework/Headers/PHProjectInfo.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h
--- /tmp/95550-21666/PhotosUI.framework/Headers/PHProjectInfo.h	2019-07-02 15:20:35.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PhotosUI.framework/Headers/PHProjectInfo.h	2019-06-28 06:34:07.000000000 -0400
@@ -15,6 +15,9 @@
 @class PHProjectElement;
 
 NS_ASSUME_NONNULL_BEGIN
+
+API_UNAVAILABLE_BEGIN(ios, tvos, uikitformac)
+
 API_AVAILABLE_BEGIN(macos(10.13))
 
 /**
@@ -35,7 +38,7 @@
     PHProjectCreationSourceProjectPrintOrder = 24,
     PHProjectCreationSourceProjectSlideshow = 25,
     PHProjectCreationSourceProjectExtension = 26,
-} NS_SWIFT_NAME(PHProjectInfo.CreationSource) NS_ENUM_AVAILABLE_MAC(10_13);
+} NS_SWIFT_NAME(PHProjectInfo.CreationSource);
 
 
 /**
@@ -92,7 +95,7 @@
     PHProjectSectionTypeCover = 1,
     PHProjectSectionTypeContent = 2,
     PHProjectSectionTypeAuxiliary = 3,
-} NS_SWIFT_NAME(PHProjectSection.SectionType) NS_ENUM_AVAILABLE_MAC(10_13);
+} NS_SWIFT_NAME(PHProjectSection.SectionType);
 
 
 /**
@@ -292,7 +295,7 @@
     PHProjectTextElementTypeBody = 0,
     PHProjectTextElementTypeTitle,
     PHProjectTextElementTypeSubtitle,
-} NS_SWIFT_NAME(PHProjectTextElement.ElementType) NS_ENUM_AVAILABLE_MAC(10_13);
+} NS_SWIFT_NAME(PHProjectTextElement.ElementType);
 
 /**
  A PHProjectTextElement object represents formatted, positioned text that should be considered
@@ -331,7 +334,7 @@
 @property (nonatomic, readonly, nullable) PHProjectTextElement *textElement;
 @end
 
-API_AVAILABLE_END
+API_AVAILABLE_END // macos(10.13)
 API_AVAILABLE_BEGIN(macos(10.14))
 
 /**
@@ -351,5 +354,8 @@
 @property (nonatomic, copy, readonly) NSArray<id<MKAnnotation>> *annotations;
 @end
 
-API_AVAILABLE_END
+API_AVAILABLE_END // macos(10.14)
+
+API_UNAVAILABLE_END
+
 NS_ASSUME_NONNULL_END

```