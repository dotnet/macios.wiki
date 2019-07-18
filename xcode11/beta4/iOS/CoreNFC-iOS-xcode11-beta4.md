# CoreNFC.framework
https://github.com/xamarin/xamarin-macios/pull/6609

``` diff
diff -ruN /tmp/17156-27388/CoreNFC.framework/Headers/NFCNDEFPayload.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFPayload.h
--- /tmp/17156-27388/CoreNFC.framework/Headers/NFCNDEFPayload.h	2019-07-17 15:20:30.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreNFC.framework/Headers/NFCNDEFPayload.h	2019-07-12 11:17:19.000000000 -0400
@@ -90,12 +90,13 @@
 + (_Nullable instancetype)wellKnownTypeURIPayloadWithURL:(NSURL *)url API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
 
 /*!
- * @method wellKnowTypeTextPayloadWithString:locale:
+ * @method wellKnownTypeTextPayloadWithString:locale:
  *
  * @param text      Text message.
  * @param locale    NSLocale object.  IANA language code specified by the locale will be saved with the payload.
  */
-+ (_Nullable instancetype)wellKnowTypeTextPayloadWithString:(NSString *)text locale:(NSLocale *)locale API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
++ (_Nullable instancetype)wellKnownTypeTextPayloadWithString:(NSString *)text locale:(NSLocale *)locale API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, macos, tvos);
++ (_Nullable instancetype)wellKnowTypeTextPayloadWithString:(NSString *)text locale:(NSLocale *)locale API_UNAVAILABLE(watchos, macos, tvos) API_DEPRECATED_WITH_REPLACEMENT("-wellKnownTypeTextPayloadWithString:locale", ios(13.0, 13.0));
 
 /*!
  * @method      wellKnownTypeURIPayload

```