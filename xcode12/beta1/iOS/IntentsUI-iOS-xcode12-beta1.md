#IntentsUI.framework
https://github.com/xamarin/xamarin-macios/pull/9391

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INImage+IntentsUI.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INImage+IntentsUI.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INImage+IntentsUI.h	2020-05-02 22:39:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INImage+IntentsUI.h	2020-06-18 10:42:42.000000000 -0400
@@ -16,15 +16,15 @@
 
 @interface INImage (IntentsUI)
 
-+ (instancetype)imageWithCGImage:(CGImageRef)imageRef API_AVAILABLE(ios(10.0), watchos(5.0)) API_UNAVAILABLE(macosx, tvos);
-+ (instancetype)imageWithUIImage:(UIImage *)image API_AVAILABLE(ios(10.0), watchos(5.0)) API_UNAVAILABLE(macosx, tvos);
++ (instancetype)imageWithCGImage:(CGImageRef)imageRef API_AVAILABLE(ios(10.0), watchos(5.0), tvos(14.0)) API_UNAVAILABLE(macosx);
++ (instancetype)imageWithUIImage:(UIImage *)image API_AVAILABLE(ios(10.0), watchos(5.0), tvos(14.0)) API_UNAVAILABLE(macosx);
 
 /*!
  @abstract Returns the image size at which the image for an INIntentResponse will be displayed
  */
-+ (CGSize)imageSizeForIntentResponse:(INIntentResponse *)response API_AVAILABLE(ios(10.0), watchos(5.0)) API_UNAVAILABLE(macosx, tvos);
++ (CGSize)imageSizeForIntentResponse:(INIntentResponse *)response API_AVAILABLE(ios(10.0), watchos(5.0), tvos(14.0)) API_UNAVAILABLE(macosx);
 
-- (void)fetchUIImageWithCompletion:(void (^)(UIImage * _Nullable image))completion API_AVAILABLE(ios(11.0), watchos(5.0)) API_UNAVAILABLE(macosx, tvos);
+- (void)fetchUIImageWithCompletion:(void (^)(UIImage * _Nullable image))completion API_AVAILABLE(ios(11.0), watchos(5.0), tvos(14.0)) API_UNAVAILABLE(macosx);
 
 @end
 

```