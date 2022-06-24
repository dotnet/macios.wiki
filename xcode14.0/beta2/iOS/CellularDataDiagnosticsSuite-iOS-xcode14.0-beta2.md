#CellularDataDiagnosticsSuite.framework

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CellularDataDiagnosticsSuite.framework/Headers/CellularDataDiagnosticsSuite.h /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CellularDataDiagnosticsSuite.framework/Headers/CellularDataDiagnosticsSuite.h
--- /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CellularDataDiagnosticsSuite.framework/Headers/CellularDataDiagnosticsSuite.h	2022-05-21 06:35:29.000000000 -0400
+++ /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CellularDataDiagnosticsSuite.framework/Headers/CellularDataDiagnosticsSuite.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,19 +0,0 @@
-//
-//  CellularDataDiagnosticsSuite.h
-//  CellularDataDiagnosticsSuite
-//
-//  Created by Mahak Goindani on 8/3/21.
-//
-
-#import <Foundation/Foundation.h>
-#import <CellularDataDiagnosticsSuite/SpeedTestConfig.h>
-
-//! Project version number for CellularDataDiagnosticsSuite.
-FOUNDATION_EXPORT double CellularDataDiagnosticsSuiteVersionNumber;
-
-//! Project version string for CellularDataDiagnosticsSuite.
-FOUNDATION_EXPORT const unsigned char CellularDataDiagnosticsSuiteVersionString[];
-
-// In this header, you should import all the public headers of your framework using statements like #import <CellularDataDiagnosticsSuite/PublicHeader.h>
-
-
diff -ruN /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CellularDataDiagnosticsSuite.framework/Headers/CellularDataDiagnosticsSuiteController.h /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CellularDataDiagnosticsSuite.framework/Headers/CellularDataDiagnosticsSuiteController.h
--- /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CellularDataDiagnosticsSuite.framework/Headers/CellularDataDiagnosticsSuiteController.h	2022-05-21 06:35:29.000000000 -0400
+++ /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CellularDataDiagnosticsSuite.framework/Headers/CellularDataDiagnosticsSuiteController.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,22 +0,0 @@
-//
-//  CellularDataDiagnosticsSuiteController.h
-//  Diagnostic-8374
-//
-//  Created by Mahak Goindani on 8/16/21.
-//  
-//
-
-#import <DiagnosticsKit/DiagnosticsKit.h>
-#import "SpeedTestConfig.h"
-
-// Define status codes for the extension
-// Typically: 0 = pass, negative = test failure, positive = issues found
-typedef NS_ENUM(NSUInteger, DiagExtensionSampleStatusCode) {
-    DiagExtensionSpeedTestFailed = -1,
-    DiagExtensionErrorUnknown = 1,
-    DiagExtensionSpeedTestSuccess = 0,
-};
-
-@interface CellularDataDiagnosticsSuiteController : DKDiagnosticController
-
-@end
diff -ruN /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CellularDataDiagnosticsSuite.framework/Headers/SpeedTestConfig.h /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CellularDataDiagnosticsSuite.framework/Headers/SpeedTestConfig.h
--- /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CellularDataDiagnosticsSuite.framework/Headers/SpeedTestConfig.h	2022-05-21 06:35:29.000000000 -0400
+++ /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CellularDataDiagnosticsSuite.framework/Headers/SpeedTestConfig.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,12 +0,0 @@
-
-#import <Foundation/Foundation.h>
-
-@interface SpeedTestConfig : NSObject
-
-- (void) startDownloadTest:(void (^)(NSString *result))completionHandler;
-
-@end
-
-
-
-

```