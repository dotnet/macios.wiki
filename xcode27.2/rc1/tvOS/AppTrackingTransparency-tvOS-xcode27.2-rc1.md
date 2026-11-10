#AppTrackingTransparency.framework
https://github.com/dotnet/macios/pull/26947

``` diff
diff -ruN /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AppTrackingTransparency.framework/Headers/ATTrackingManager.h /Applications/Xcode_27.2.0-rc.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AppTrackingTransparency.framework/Headers/ATTrackingManager.h
--- /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AppTrackingTransparency.framework/Headers/ATTrackingManager.h	2026-09-13 22:13:54
+++ /Applications/Xcode_27.2.0-rc.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AppTrackingTransparency.framework/Headers/ATTrackingManager.h	2026-10-03 19:36:35
@@ -141,16 +141,16 @@
 /// - Parameter additionalInformationAction: The action taken after the user presses the "Additional Information" button (if the alternative prompt is shown). If this is nil, no button will be shown.
 ///
 /// - Important: To use
-/// ``ATTrackingManager/requestTrackingAuthorizationPreferExpandedInterface:additionalInformationAction:completionHandler:``,
+/// ``ATTrackingManager/requestTrackingAuthorizationPreferringExpandedInterface:additionalInformationAction:completionHandler:``,
 /// the <doc://com.apple.documentation/documentation/bundleresources/information_property_list/NSUserTrackingUsageDescription>
 /// key must be in the <doc://com.apple.documentation/documentation/bundleresources/information_property_list>.
 ///
 /// In the alternative prompt, you will have the option to use bold and italic fonts, as well as bullet points and paragraph breaks, using
 /// <doc://com.apple.documentation/documentation/bundleresources/information_property_list/NSUserTrackingMarkdownUsageDescription>. If this key is not present,
 /// <doc://com.apple.documentation/documentation/bundleresources/information_property_list/NSUserTrackingUsageDescription> will be used instead.
-+ (void)requestTrackingAuthorizationPreferExpandedInterface:(BOOL)preferExpandedInterface
-                                additionalInformationAction:(nullable void(^)(void))additionalInformationAction
-                                          completionHandler:(void(^)(ATTrackingManagerAuthorizationStatus status))completion
++ (void)requestTrackingAuthorizationPreferringExpandedInterface:(BOOL)preferExpandedInterface
+                                    additionalInformationAction:(nullable void(^)(void))additionalInformationAction
+                                              completionHandler:(void(^)(ATTrackingManagerAuthorizationStatus status))completion
     NS_SWIFT_NAME(requestTrackingAuthorization(preferExpandedInterface:additionalInformationAction:completionHandler:))
     API_AVAILABLE(ios(27.2)) API_UNAVAILABLE(macos, tvos, watchos, visionos);
 

```