#_CoreLocationUI_SwiftUI.framework

``` diff
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/_CoreLocationUI_SwiftUI.framework/Headers/_CoreLocationUI_SwiftUI.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/_CoreLocationUI_SwiftUI.framework/Headers/_CoreLocationUI_SwiftUI.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/_CoreLocationUI_SwiftUI.framework/Headers/_CoreLocationUI_SwiftUI.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/_CoreLocationUI_SwiftUI.framework/Headers/_CoreLocationUI_SwiftUI.h	2021-06-02 00:49:59.000000000 -0400
@@ -0,0 +1,19 @@
+//
+//  _CoreLocationUI_SwiftUI.h
+//  _CoreLocationUI_SwiftUI
+//
+//  Created by Cindy Clarissa on 1/31/21.
+//
+
+#import <Foundation/Foundation.h>
+
+#if !TARGET_OS_MACCATALYST
+//! Project version number for _CoreLocationUI_SwiftUI.
+FOUNDATION_EXPORT double _CoreLocationUI_SwiftUIVersionNumber;
+
+//! Project version string for _CoreLocationUI_SwiftUI.
+FOUNDATION_EXPORT const unsigned char _CoreLocationUI_SwiftUIVersionString[];
+#endif
+// In this header, you should import all the public headers of your framework using statements like #import <_CoreLocationUI_SwiftUI/PublicHeader.h>
+
+

```