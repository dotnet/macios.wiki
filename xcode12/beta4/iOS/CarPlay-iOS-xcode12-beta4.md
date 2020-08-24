#CarPlay.framework
https://github.com/xamarin/xamarin-macios/pull/9479/files

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h	2020-07-17 21:42:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPPointOfInterest.h	2020-07-31 13:12:57.000000000 -0400
@@ -68,21 +68,21 @@
  
  @note If not provided, the point of interest will fall back to displaying @c title
  */
-@property (nonatomic, strong, nullable) NSString *detailTitle;
+@property (nonatomic, copy, nullable) NSString *detailTitle;
 
 /**
  Subtitle to be used when POI detail card is visible
  
  @note If not provided, the point of interest will fall back to displaying @c subtitle
  */
-@property (nonatomic, strong, nullable) NSString *detailSubtitle;
+@property (nonatomic, copy, nullable) NSString *detailSubtitle;
 
 /**
  Summary text to be used when POI detail card is visible.
  
  @note If not provided, the point of interest will fall back to displaying @c summary
  */
-@property (nonatomic, strong, nullable) NSString *detailSummary;
+@property (nonatomic, copy, nullable) NSString *detailSummary;
 
 /**
  Image used for map view annotations

```