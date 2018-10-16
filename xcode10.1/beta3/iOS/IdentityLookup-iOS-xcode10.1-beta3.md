#IdentityLookup.framework
https://github.com/xamarin/xamarin-macios/pull/4998

``` diff
diff -ruN /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILClassificationResponse.h /Applications/Xcode101-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILClassificationResponse.h
--- /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILClassificationResponse.h	2018-09-28 12:06:14.000000000 -0400
+++ /Applications/Xcode101-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IdentityLookup.framework/Headers/ILClassificationResponse.h	2018-10-11 09:33:17.000000000 -0400
@@ -17,10 +17,16 @@
 @property (nonatomic, readonly, assign) ILClassificationAction action;
 
 /*
- This data will be sent to developers as either a JSON string or object,
- depending on the transport medium. The keys and values in this
- dictionary must conform to the NSJSONSerialization specifications:
- 
+ The value of this string will be sent when a value for
+ ILClassificationExtensionSMSReportDestination has been set in the extension's Info.plist
+ */
+@property (nonatomic, readwrite, copy, nullable) NSString *userString API_AVAILABLE(ios(12.1));
+
+/*
+ The JSON representation of this dictionary will be sent when a value for
+ ILClassificationExtensionNetworkReportDestination has been set in the extension's Info.plist
+
+ The keys and values in this dictionary must conform to the NSJSONSerialization specifications:
  - Top level object is an NSDictionary
  - All objects are NSString, NSNumber, NSArray, NSDictionary, or NSNull
  - All dictionary keys are NSStrings

```