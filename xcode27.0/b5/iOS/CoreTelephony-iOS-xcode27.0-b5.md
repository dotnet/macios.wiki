#CoreTelephony.framework
https://github.com/dotnet/macios/pull/26438

``` diff
diff -ruN /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCellularPlanStatus.h /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCellularPlanStatus.h
--- /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCellularPlanStatus.h	2026-07-16 01:33:46
+++ /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCellularPlanStatus.h	2026-08-04 11:49:10
@@ -29,6 +29,7 @@
     CTCellularPlanStatusAuthorizationNotAuthorized,
     CTCellularPlanStatusAuthorizationAuthorized,
     CTCellularPlanStatusAuthorizationRestricted,
+    CTCellularPlanStatusAuthorizationNotSupported,
 } __API_AVAILABLE(ios(27.0)) API_UNAVAILABLE(macos, tvos, watchos);
 
 CORETELEPHONY_CLASS_AVAILABLE(19_0)

```