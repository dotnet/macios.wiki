#ClassKit.framework

``` diff
diff -ruN /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSBinaryItem.h /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSBinaryItem.h
--- /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSBinaryItem.h	2019-02-28 08:35:00.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSBinaryItem.h	2019-03-14 11:40:07.000000000 -0400
@@ -14,7 +14,7 @@
     CLSBinaryValueTypeTrueFalse = 0,
     CLSBinaryValueTypePassFail,
     CLSBinaryValueTypeYesNo,
-    CLSBinaryValueTypeCorrectIncorrect API_AVAILABLE(ios(12.2), macos(10.14.4)),
+    CLSBinaryValueTypeCorrectIncorrect API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos),
 } API_AVAILABLE(ios(11.3)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
 
 /*!
diff -ruN /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSContext.h /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSContext.h
--- /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSContext.h	2019-02-28 08:35:39.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSContext.h	2019-03-14 11:40:47.000000000 -0400
@@ -71,7 +71,7 @@
  @abstract      Alternative deep link URL using universal links.
  @discussion    If your app supports universal links, you can supply them here to link the content this context represents.
  */
-@property (nullable, nonatomic, strong) NSURL *universalLinkURL API_AVAILABLE(ios(11.4), macos(10.14.4)) API_UNAVAILABLE(watchos, tvos);
+@property (nullable, nonatomic, strong) NSURL *universalLinkURL API_AVAILABLE(ios(11.4)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  @abstract      Type of this context

```