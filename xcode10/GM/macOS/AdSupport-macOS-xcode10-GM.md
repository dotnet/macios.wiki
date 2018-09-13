#AdSupport.framework
https://github.com/xamarin/xamarin-macios/pull/4800

``` diff
diff -ruN /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h /Applications/Xcode10GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h
--- /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h	2018-07-21 19:09:17.000000000 -0400
+++ /Applications/Xcode10GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AdSupport.framework/Headers/ASIdentifierManager.h	2018-08-17 19:06:05.000000000 -0400
@@ -14,6 +14,8 @@
 
 + (ASIdentifierManager * _Nonnull)sharedManager;
 
+- (void)clearAdvertisingIdentifier API_UNAVAILABLE(ios, tvos);
+
 @property (nonnull, nonatomic, readonly) NSUUID *advertisingIdentifier;
 @property (nonatomic, readonly, getter=isAdvertisingTrackingEnabled) BOOL advertisingTrackingEnabled;
 

```