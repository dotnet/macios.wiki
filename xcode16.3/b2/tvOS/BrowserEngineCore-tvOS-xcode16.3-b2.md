#BrowserEngineCore.framework
https://github.com/dotnet/macios/pull/22364

``` diff
diff -ruN /Applications/Xcode_16.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEkevent.h /Applications/Xcode_16.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEkevent.h
--- /Applications/Xcode_16.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEkevent.h	1970-01-01 01:00:00
+++ /Applications/Xcode_16.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BEkevent.h	2025-02-22 09:05:09
@@ -0,0 +1,28 @@
+//
+//  BEkevent.h
+//
+
+#ifndef BEkevent_h
+#define BEkevent_h
+
+#include <Availability.h>
+#include <BrowserEngineCore/BEMacros.h>
+#include <TargetConditionals.h>
+#include <sys/event.h>
+
+#if TARGET_OS_IOS && !TARGET_OS_VISION
+
+#define BE_KEVENT_NO_FLAGS 0x0
+#define BE_KEVENT_RETURN_IMMEDIATELY 0x1
+
+__API_AVAILABLE(ios(18.4))
+__API_UNAVAILABLE(macos, tvos, watchos, visionos, driverkit, macCatalyst)
+BROWSERENGINE_EXPORT int be_kevent(int kq, const struct kevent* changelist, int nchanges, struct kevent* eventlist, int nevents, unsigned int be_flags);
+
+__API_AVAILABLE(ios(18.4))
+__API_UNAVAILABLE(macos, tvos, watchos, visionos, driverkit, macCatalyst)
+BROWSERENGINE_EXPORT int be_kevent64(int kq, const struct kevent64_s* changelist, int nchanges, struct kevent64_s* eventlist, int nevents, unsigned int flags);
+
+#endif
+
+#endif /* BEkevent_h */
diff -ruN /Applications/Xcode_16.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BrowserEngineCore.h /Applications/Xcode_16.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BrowserEngineCore.h
--- /Applications/Xcode_16.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BrowserEngineCore.h	2025-02-07 18:38:38
+++ /Applications/Xcode_16.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BrowserEngineCore.framework/Headers/BrowserEngineCore.h	2025-02-22 09:05:09
@@ -6,3 +6,4 @@
 
 #import <BrowserEngineCore/BEMacros.h>
 #import <BrowserEngineCore/BEMemory.h>
+#import <BrowserEngineCore/BEkevent.h>

```