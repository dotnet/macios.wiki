#WebKit.framework
https://github.com/xamarin/xamarin-macios/pull/4443

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/CarbonUtils.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/CarbonUtils.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/CarbonUtils.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/CarbonUtils.h	2018-05-24 18:48:22.000000000 -0700
@@ -36,7 +36,6 @@
 #include <WebKit/WebKitAvailability.h>
 
 #ifdef __OBJC__
-#import <ApplicationServices/ApplicationServices.h>
 @class NSImage;
 #endif
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMAbstractView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMAbstractView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMAbstractView.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMAbstractView.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class DOMDocument;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMAbstractView : DOMObject
 @property (readonly, strong) DOMDocument *document;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMAttr.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMAttr.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMAttr.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMAttr.h	2018-05-24 18:48:22.000000000 -0700
@@ -29,11 +29,11 @@
 @class DOMElement;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMAttr : DOMNode
 @property (readonly, copy) NSString *name;
 @property (readonly) BOOL specified;
 @property (copy) NSString *value;
 @property (readonly, strong) DOMElement *ownerElement;
-@property (readonly, strong) DOMCSSStyleDeclaration *style NS_AVAILABLE_MAC(10_5);
+@property (readonly, strong) DOMCSSStyleDeclaration *style WEBKIT_AVAILABLE_MAC(10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMBlob.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMBlob.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMBlob.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMBlob.h	2018-05-24 18:48:22.000000000 -0700
@@ -25,7 +25,7 @@
 
 #import <WebKit/DOMObject.h>
 
-NS_CLASS_AVAILABLE_MAC(10_6)
+WEBKIT_CLASS_DEPRECATED_MAC(10_6, 10_14)
 @interface DOMBlob : DOMObject
 @property (readonly) unsigned long long size;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCDATASection.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCDATASection.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCDATASection.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCDATASection.h	2018-05-24 18:48:22.000000000 -0700
@@ -25,6 +25,6 @@
 
 #import <WebKit/DOMText.h>
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMCDATASection : DOMText
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSS.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSS.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSS.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSS.h	2018-05-24 18:48:22.000000000 -0700
@@ -49,248 +49,248 @@
 #import <WebKit/DOMRect.h>
 
 @interface DOMCSSStyleDeclaration (DOMCSS2Properties)
-- (NSString *)azimuth NS_AVAILABLE_MAC(10_4);
-- (void)setAzimuth:(NSString *)azimuth NS_AVAILABLE_MAC(10_4);
-- (NSString *)background NS_AVAILABLE_MAC(10_4);
-- (void)setBackground:(NSString *)background NS_AVAILABLE_MAC(10_4);
-- (NSString *)backgroundAttachment NS_AVAILABLE_MAC(10_4);
-- (void)setBackgroundAttachment:(NSString *)backgroundAttachment NS_AVAILABLE_MAC(10_4);
-- (NSString *)backgroundColor NS_AVAILABLE_MAC(10_4);
-- (void)setBackgroundColor:(NSString *)backgroundColor NS_AVAILABLE_MAC(10_4);
-- (NSString *)backgroundImage NS_AVAILABLE_MAC(10_4);
-- (void)setBackgroundImage:(NSString *)backgroundImage NS_AVAILABLE_MAC(10_4);
-- (NSString *)backgroundPosition NS_AVAILABLE_MAC(10_4);
-- (void)setBackgroundPosition:(NSString *)backgroundPosition NS_AVAILABLE_MAC(10_4);
-- (NSString *)backgroundRepeat NS_AVAILABLE_MAC(10_4);
-- (void)setBackgroundRepeat:(NSString *)backgroundRepeat NS_AVAILABLE_MAC(10_4);
-- (NSString *)border NS_AVAILABLE_MAC(10_4);
-- (void)setBorder:(NSString *)border NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderCollapse NS_AVAILABLE_MAC(10_4);
-- (void)setBorderCollapse:(NSString *)borderCollapse NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderColor NS_AVAILABLE_MAC(10_4);
-- (void)setBorderColor:(NSString *)borderColor NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderSpacing NS_AVAILABLE_MAC(10_4);
-- (void)setBorderSpacing:(NSString *)borderSpacing NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderStyle NS_AVAILABLE_MAC(10_4);
-- (void)setBorderStyle:(NSString *)borderStyle NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderTop NS_AVAILABLE_MAC(10_4);
-- (void)setBorderTop:(NSString *)borderTop NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderRight NS_AVAILABLE_MAC(10_4);
-- (void)setBorderRight:(NSString *)borderRight NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderBottom NS_AVAILABLE_MAC(10_4);
-- (void)setBorderBottom:(NSString *)borderBottom NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderLeft NS_AVAILABLE_MAC(10_4);
-- (void)setBorderLeft:(NSString *)borderLeft NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderTopColor NS_AVAILABLE_MAC(10_4);
-- (void)setBorderTopColor:(NSString *)borderTopColor NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderRightColor NS_AVAILABLE_MAC(10_4);
-- (void)setBorderRightColor:(NSString *)borderRightColor NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderBottomColor NS_AVAILABLE_MAC(10_4);
-- (void)setBorderBottomColor:(NSString *)borderBottomColor NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderLeftColor NS_AVAILABLE_MAC(10_4);
-- (void)setBorderLeftColor:(NSString *)borderLeftColor NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderTopStyle NS_AVAILABLE_MAC(10_4);
-- (void)setBorderTopStyle:(NSString *)borderTopStyle NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderRightStyle NS_AVAILABLE_MAC(10_4);
-- (void)setBorderRightStyle:(NSString *)borderRightStyle NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderBottomStyle NS_AVAILABLE_MAC(10_4);
-- (void)setBorderBottomStyle:(NSString *)borderBottomStyle NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderLeftStyle NS_AVAILABLE_MAC(10_4);
-- (void)setBorderLeftStyle:(NSString *)borderLeftStyle NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderTopWidth NS_AVAILABLE_MAC(10_4);
-- (void)setBorderTopWidth:(NSString *)borderTopWidth NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderRightWidth NS_AVAILABLE_MAC(10_4);
-- (void)setBorderRightWidth:(NSString *)borderRightWidth NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderBottomWidth NS_AVAILABLE_MAC(10_4);
-- (void)setBorderBottomWidth:(NSString *)borderBottomWidth NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderLeftWidth NS_AVAILABLE_MAC(10_4);
-- (void)setBorderLeftWidth:(NSString *)borderLeftWidth NS_AVAILABLE_MAC(10_4);
-- (NSString *)borderWidth NS_AVAILABLE_MAC(10_4);
-- (void)setBorderWidth:(NSString *)borderWidth NS_AVAILABLE_MAC(10_4);
-- (NSString *)bottom NS_AVAILABLE_MAC(10_4);
-- (void)setBottom:(NSString *)bottom NS_AVAILABLE_MAC(10_4);
-- (NSString *)captionSide NS_AVAILABLE_MAC(10_4);
-- (void)setCaptionSide:(NSString *)captionSide NS_AVAILABLE_MAC(10_4);
-- (NSString *)clear NS_AVAILABLE_MAC(10_4);
-- (void)setClear:(NSString *)clear NS_AVAILABLE_MAC(10_4);
-- (NSString *)clip NS_AVAILABLE_MAC(10_4);
-- (void)setClip:(NSString *)clip NS_AVAILABLE_MAC(10_4);
-- (NSString *)color NS_AVAILABLE_MAC(10_4);
-- (void)setColor:(NSString *)color NS_AVAILABLE_MAC(10_4);
-- (NSString *)content NS_AVAILABLE_MAC(10_4);
-- (void)setContent:(NSString *)content NS_AVAILABLE_MAC(10_4);
-- (NSString *)counterIncrement NS_AVAILABLE_MAC(10_4);
-- (void)setCounterIncrement:(NSString *)counterIncrement NS_AVAILABLE_MAC(10_4);
-- (NSString *)counterReset NS_AVAILABLE_MAC(10_4);
-- (void)setCounterReset:(NSString *)counterReset NS_AVAILABLE_MAC(10_4);
-- (NSString *)cue NS_AVAILABLE_MAC(10_4);
-- (void)setCue:(NSString *)cue NS_AVAILABLE_MAC(10_4);
-- (NSString *)cueAfter NS_AVAILABLE_MAC(10_4);
-- (void)setCueAfter:(NSString *)cueAfter NS_AVAILABLE_MAC(10_4);
-- (NSString *)cueBefore NS_AVAILABLE_MAC(10_4);
-- (void)setCueBefore:(NSString *)cueBefore NS_AVAILABLE_MAC(10_4);
-- (NSString *)cursor NS_AVAILABLE_MAC(10_4);
-- (void)setCursor:(NSString *)cursor NS_AVAILABLE_MAC(10_4);
-- (NSString *)direction NS_AVAILABLE_MAC(10_4);
-- (void)setDirection:(NSString *)direction NS_AVAILABLE_MAC(10_4);
-- (NSString *)display NS_AVAILABLE_MAC(10_4);
-- (void)setDisplay:(NSString *)display NS_AVAILABLE_MAC(10_4);
-- (NSString *)elevation NS_AVAILABLE_MAC(10_4);
-- (void)setElevation:(NSString *)elevation NS_AVAILABLE_MAC(10_4);
-- (NSString *)emptyCells NS_AVAILABLE_MAC(10_4);
-- (void)setEmptyCells:(NSString *)emptyCells NS_AVAILABLE_MAC(10_4);
-- (NSString *)cssFloat NS_AVAILABLE_MAC(10_4);
-- (void)setCssFloat:(NSString *)cssFloat NS_AVAILABLE_MAC(10_4);
-- (NSString *)font NS_AVAILABLE_MAC(10_4);
-- (void)setFont:(NSString *)font NS_AVAILABLE_MAC(10_4);
-- (NSString *)fontFamily NS_AVAILABLE_MAC(10_4);
-- (void)setFontFamily:(NSString *)fontFamily NS_AVAILABLE_MAC(10_4);
-- (NSString *)fontSize NS_AVAILABLE_MAC(10_4);
-- (void)setFontSize:(NSString *)fontSize NS_AVAILABLE_MAC(10_4);
-- (NSString *)fontSizeAdjust NS_AVAILABLE_MAC(10_4);
-- (void)setFontSizeAdjust:(NSString *)fontSizeAdjust NS_AVAILABLE_MAC(10_4);
-- (NSString *)fontStretch NS_AVAILABLE_MAC(10_4);
-- (void)setFontStretch:(NSString *)fontStretch NS_AVAILABLE_MAC(10_4);
-- (NSString *)fontStyle NS_AVAILABLE_MAC(10_4);
-- (void)setFontStyle:(NSString *)fontStyle NS_AVAILABLE_MAC(10_4);
-- (NSString *)fontVariant NS_AVAILABLE_MAC(10_4);
-- (void)setFontVariant:(NSString *)fontVariant NS_AVAILABLE_MAC(10_4);
-- (NSString *)fontWeight NS_AVAILABLE_MAC(10_4);
-- (void)setFontWeight:(NSString *)fontWeight NS_AVAILABLE_MAC(10_4);
-- (NSString *)height NS_AVAILABLE_MAC(10_4);
-- (void)setHeight:(NSString *)height NS_AVAILABLE_MAC(10_4);
-- (NSString *)left NS_AVAILABLE_MAC(10_4);
-- (void)setLeft:(NSString *)left NS_AVAILABLE_MAC(10_4);
-- (NSString *)letterSpacing NS_AVAILABLE_MAC(10_4);
-- (void)setLetterSpacing:(NSString *)letterSpacing NS_AVAILABLE_MAC(10_4);
-- (NSString *)lineHeight NS_AVAILABLE_MAC(10_4);
-- (void)setLineHeight:(NSString *)lineHeight NS_AVAILABLE_MAC(10_4);
-- (NSString *)listStyle NS_AVAILABLE_MAC(10_4);
-- (void)setListStyle:(NSString *)listStyle NS_AVAILABLE_MAC(10_4);
-- (NSString *)listStyleImage NS_AVAILABLE_MAC(10_4);
-- (void)setListStyleImage:(NSString *)listStyleImage NS_AVAILABLE_MAC(10_4);
-- (NSString *)listStylePosition NS_AVAILABLE_MAC(10_4);
-- (void)setListStylePosition:(NSString *)listStylePosition NS_AVAILABLE_MAC(10_4);
-- (NSString *)listStyleType NS_AVAILABLE_MAC(10_4);
-- (void)setListStyleType:(NSString *)listStyleType NS_AVAILABLE_MAC(10_4);
-- (NSString *)margin NS_AVAILABLE_MAC(10_4);
-- (void)setMargin:(NSString *)margin NS_AVAILABLE_MAC(10_4);
-- (NSString *)marginTop NS_AVAILABLE_MAC(10_4);
-- (void)setMarginTop:(NSString *)marginTop NS_AVAILABLE_MAC(10_4);
-- (NSString *)marginRight NS_AVAILABLE_MAC(10_4);
-- (void)setMarginRight:(NSString *)marginRight NS_AVAILABLE_MAC(10_4);
-- (NSString *)marginBottom NS_AVAILABLE_MAC(10_4);
-- (void)setMarginBottom:(NSString *)marginBottom NS_AVAILABLE_MAC(10_4);
-- (NSString *)marginLeft NS_AVAILABLE_MAC(10_4);
-- (void)setMarginLeft:(NSString *)marginLeft NS_AVAILABLE_MAC(10_4);
-- (NSString *)markerOffset NS_AVAILABLE_MAC(10_4);
-- (void)setMarkerOffset:(NSString *)markerOffset NS_AVAILABLE_MAC(10_4);
-- (NSString *)marks NS_AVAILABLE_MAC(10_4);
-- (void)setMarks:(NSString *)marks NS_AVAILABLE_MAC(10_4);
-- (NSString *)maxHeight NS_AVAILABLE_MAC(10_4);
-- (void)setMaxHeight:(NSString *)maxHeight NS_AVAILABLE_MAC(10_4);
-- (NSString *)maxWidth NS_AVAILABLE_MAC(10_4);
-- (void)setMaxWidth:(NSString *)maxWidth NS_AVAILABLE_MAC(10_4);
-- (NSString *)minHeight NS_AVAILABLE_MAC(10_4);
-- (void)setMinHeight:(NSString *)minHeight NS_AVAILABLE_MAC(10_4);
-- (NSString *)minWidth NS_AVAILABLE_MAC(10_4);
-- (void)setMinWidth:(NSString *)minWidth NS_AVAILABLE_MAC(10_4);
-- (NSString *)orphans NS_AVAILABLE_MAC(10_4);
-- (void)setOrphans:(NSString *)orphans NS_AVAILABLE_MAC(10_4);
-- (NSString *)outline NS_AVAILABLE_MAC(10_4);
-- (void)setOutline:(NSString *)outline NS_AVAILABLE_MAC(10_4);
-- (NSString *)outlineColor NS_AVAILABLE_MAC(10_4);
-- (void)setOutlineColor:(NSString *)outlineColor NS_AVAILABLE_MAC(10_4);
-- (NSString *)outlineStyle NS_AVAILABLE_MAC(10_4);
-- (void)setOutlineStyle:(NSString *)outlineStyle NS_AVAILABLE_MAC(10_4);
-- (NSString *)outlineWidth NS_AVAILABLE_MAC(10_4);
-- (void)setOutlineWidth:(NSString *)outlineWidth NS_AVAILABLE_MAC(10_4);
-- (NSString *)overflow NS_AVAILABLE_MAC(10_4);
-- (void)setOverflow:(NSString *)overflow NS_AVAILABLE_MAC(10_4);
-- (NSString *)padding NS_AVAILABLE_MAC(10_4);
-- (void)setPadding:(NSString *)padding NS_AVAILABLE_MAC(10_4);
-- (NSString *)paddingTop NS_AVAILABLE_MAC(10_4);
-- (void)setPaddingTop:(NSString *)paddingTop NS_AVAILABLE_MAC(10_4);
-- (NSString *)paddingRight NS_AVAILABLE_MAC(10_4);
-- (void)setPaddingRight:(NSString *)paddingRight NS_AVAILABLE_MAC(10_4);
-- (NSString *)paddingBottom NS_AVAILABLE_MAC(10_4);
-- (void)setPaddingBottom:(NSString *)paddingBottom NS_AVAILABLE_MAC(10_4);
-- (NSString *)paddingLeft NS_AVAILABLE_MAC(10_4);
-- (void)setPaddingLeft:(NSString *)paddingLeft NS_AVAILABLE_MAC(10_4);
-- (NSString *)page NS_AVAILABLE_MAC(10_4);
-- (void)setPage:(NSString *)page NS_AVAILABLE_MAC(10_4);
-- (NSString *)pageBreakAfter NS_AVAILABLE_MAC(10_4);
-- (void)setPageBreakAfter:(NSString *)pageBreakAfter NS_AVAILABLE_MAC(10_4);
-- (NSString *)pageBreakBefore NS_AVAILABLE_MAC(10_4);
-- (void)setPageBreakBefore:(NSString *)pageBreakBefore NS_AVAILABLE_MAC(10_4);
-- (NSString *)pageBreakInside NS_AVAILABLE_MAC(10_4);
-- (void)setPageBreakInside:(NSString *)pageBreakInside NS_AVAILABLE_MAC(10_4);
-- (NSString *)pause NS_AVAILABLE_MAC(10_4);
-- (void)setPause:(NSString *)pause NS_AVAILABLE_MAC(10_4);
-- (NSString *)pauseAfter NS_AVAILABLE_MAC(10_4);
-- (void)setPauseAfter:(NSString *)pauseAfter NS_AVAILABLE_MAC(10_4);
-- (NSString *)pauseBefore NS_AVAILABLE_MAC(10_4);
-- (void)setPauseBefore:(NSString *)pauseBefore NS_AVAILABLE_MAC(10_4);
-- (NSString *)pitch NS_AVAILABLE_MAC(10_4);
-- (void)setPitch:(NSString *)pitch NS_AVAILABLE_MAC(10_4);
-- (NSString *)pitchRange NS_AVAILABLE_MAC(10_4);
-- (void)setPitchRange:(NSString *)pitchRange NS_AVAILABLE_MAC(10_4);
-- (NSString *)playDuring NS_AVAILABLE_MAC(10_4);
-- (void)setPlayDuring:(NSString *)playDuring NS_AVAILABLE_MAC(10_4);
-- (NSString *)position NS_AVAILABLE_MAC(10_4);
-- (void)setPosition:(NSString *)position NS_AVAILABLE_MAC(10_4);
-- (NSString *)quotes NS_AVAILABLE_MAC(10_4);
-- (void)setQuotes:(NSString *)quotes NS_AVAILABLE_MAC(10_4);
-- (NSString *)richness NS_AVAILABLE_MAC(10_4);
-- (void)setRichness:(NSString *)richness NS_AVAILABLE_MAC(10_4);
-- (NSString *)right NS_AVAILABLE_MAC(10_4);
-- (void)setRight:(NSString *)right NS_AVAILABLE_MAC(10_4);
-- (NSString *)size NS_AVAILABLE_MAC(10_4);
-- (void)setSize:(NSString *)size NS_AVAILABLE_MAC(10_4);
-- (NSString *)speak NS_AVAILABLE_MAC(10_4);
-- (void)setSpeak:(NSString *)speak NS_AVAILABLE_MAC(10_4);
-- (NSString *)speakHeader NS_AVAILABLE_MAC(10_4);
-- (void)setSpeakHeader:(NSString *)speakHeader NS_AVAILABLE_MAC(10_4);
-- (NSString *)speakNumeral NS_AVAILABLE_MAC(10_4);
-- (void)setSpeakNumeral:(NSString *)speakNumeral NS_AVAILABLE_MAC(10_4);
-- (NSString *)speakPunctuation NS_AVAILABLE_MAC(10_4);
-- (void)setSpeakPunctuation:(NSString *)speakPunctuation NS_AVAILABLE_MAC(10_4);
-- (NSString *)speechRate NS_AVAILABLE_MAC(10_4);
-- (void)setSpeechRate:(NSString *)speechRate NS_AVAILABLE_MAC(10_4);
-- (NSString *)stress NS_AVAILABLE_MAC(10_4);
-- (void)setStress:(NSString *)stress NS_AVAILABLE_MAC(10_4);
-- (NSString *)tableLayout NS_AVAILABLE_MAC(10_4);
-- (void)setTableLayout:(NSString *)tableLayout NS_AVAILABLE_MAC(10_4);
-- (NSString *)textAlign NS_AVAILABLE_MAC(10_4);
-- (void)setTextAlign:(NSString *)textAlign NS_AVAILABLE_MAC(10_4);
-- (NSString *)textDecoration NS_AVAILABLE_MAC(10_4);
-- (void)setTextDecoration:(NSString *)textDecoration NS_AVAILABLE_MAC(10_4);
-- (NSString *)textIndent NS_AVAILABLE_MAC(10_4);
-- (void)setTextIndent:(NSString *)textIndent NS_AVAILABLE_MAC(10_4);
-- (NSString *)textShadow NS_AVAILABLE_MAC(10_4);
-- (void)setTextShadow:(NSString *)textShadow NS_AVAILABLE_MAC(10_4);
-- (NSString *)textTransform NS_AVAILABLE_MAC(10_4);
-- (void)setTextTransform:(NSString *)textTransform NS_AVAILABLE_MAC(10_4);
-- (NSString *)top NS_AVAILABLE_MAC(10_4);
-- (void)setTop:(NSString *)top NS_AVAILABLE_MAC(10_4);
-- (NSString *)unicodeBidi NS_AVAILABLE_MAC(10_4);
-- (void)setUnicodeBidi:(NSString *)unicodeBidi NS_AVAILABLE_MAC(10_4);
-- (NSString *)verticalAlign NS_AVAILABLE_MAC(10_4);
-- (void)setVerticalAlign:(NSString *)verticalAlign NS_AVAILABLE_MAC(10_4);
-- (NSString *)visibility NS_AVAILABLE_MAC(10_4);
-- (void)setVisibility:(NSString *)visibility NS_AVAILABLE_MAC(10_4);
-- (NSString *)voiceFamily NS_AVAILABLE_MAC(10_4);
-- (void)setVoiceFamily:(NSString *)voiceFamily NS_AVAILABLE_MAC(10_4);
-- (NSString *)volume NS_AVAILABLE_MAC(10_4);
-- (void)setVolume:(NSString *)volume NS_AVAILABLE_MAC(10_4);
-- (NSString *)whiteSpace NS_AVAILABLE_MAC(10_4);
-- (void)setWhiteSpace:(NSString *)whiteSpace NS_AVAILABLE_MAC(10_4);
-- (NSString *)widows NS_AVAILABLE_MAC(10_4);
-- (void)setWidows:(NSString *)widows NS_AVAILABLE_MAC(10_4);
-- (NSString *)width NS_AVAILABLE_MAC(10_4);
-- (void)setWidth:(NSString *)width NS_AVAILABLE_MAC(10_4);
-- (NSString *)wordSpacing NS_AVAILABLE_MAC(10_4);
-- (void)setWordSpacing:(NSString *)wordSpacing NS_AVAILABLE_MAC(10_4);
-- (NSString *)zIndex NS_AVAILABLE_MAC(10_4);
-- (void)setZIndex:(NSString *)zIndex NS_AVAILABLE_MAC(10_4);
+- (NSString *)azimuth WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setAzimuth:(NSString *)azimuth WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)background WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBackground:(NSString *)background WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)backgroundAttachment WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBackgroundAttachment:(NSString *)backgroundAttachment WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)backgroundColor WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBackgroundColor:(NSString *)backgroundColor WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)backgroundImage WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBackgroundImage:(NSString *)backgroundImage WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)backgroundPosition WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBackgroundPosition:(NSString *)backgroundPosition WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)backgroundRepeat WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBackgroundRepeat:(NSString *)backgroundRepeat WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)border WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorder:(NSString *)border WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderCollapse WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderCollapse:(NSString *)borderCollapse WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderColor WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderColor:(NSString *)borderColor WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderSpacing WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderSpacing:(NSString *)borderSpacing WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderStyle WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderStyle:(NSString *)borderStyle WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderTop WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderTop:(NSString *)borderTop WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderRight WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderRight:(NSString *)borderRight WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderBottom WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderBottom:(NSString *)borderBottom WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderLeft WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderLeft:(NSString *)borderLeft WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderTopColor WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderTopColor:(NSString *)borderTopColor WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderRightColor WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderRightColor:(NSString *)borderRightColor WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderBottomColor WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderBottomColor:(NSString *)borderBottomColor WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderLeftColor WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderLeftColor:(NSString *)borderLeftColor WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderTopStyle WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderTopStyle:(NSString *)borderTopStyle WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderRightStyle WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderRightStyle:(NSString *)borderRightStyle WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderBottomStyle WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderBottomStyle:(NSString *)borderBottomStyle WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderLeftStyle WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderLeftStyle:(NSString *)borderLeftStyle WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderTopWidth WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderTopWidth:(NSString *)borderTopWidth WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderRightWidth WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderRightWidth:(NSString *)borderRightWidth WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderBottomWidth WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderBottomWidth:(NSString *)borderBottomWidth WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderLeftWidth WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderLeftWidth:(NSString *)borderLeftWidth WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)borderWidth WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBorderWidth:(NSString *)borderWidth WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)bottom WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setBottom:(NSString *)bottom WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)captionSide WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setCaptionSide:(NSString *)captionSide WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)clear WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setClear:(NSString *)clear WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)clip WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setClip:(NSString *)clip WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)color WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setColor:(NSString *)color WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)content WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setContent:(NSString *)content WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)counterIncrement WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setCounterIncrement:(NSString *)counterIncrement WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)counterReset WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setCounterReset:(NSString *)counterReset WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)cue WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setCue:(NSString *)cue WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)cueAfter WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setCueAfter:(NSString *)cueAfter WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)cueBefore WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setCueBefore:(NSString *)cueBefore WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)cursor WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setCursor:(NSString *)cursor WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)direction WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setDirection:(NSString *)direction WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)display WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setDisplay:(NSString *)display WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)elevation WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setElevation:(NSString *)elevation WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)emptyCells WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setEmptyCells:(NSString *)emptyCells WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)cssFloat WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setCssFloat:(NSString *)cssFloat WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)font WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setFont:(NSString *)font WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)fontFamily WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setFontFamily:(NSString *)fontFamily WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)fontSize WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setFontSize:(NSString *)fontSize WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)fontSizeAdjust WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setFontSizeAdjust:(NSString *)fontSizeAdjust WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)fontStretch WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setFontStretch:(NSString *)fontStretch WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)fontStyle WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setFontStyle:(NSString *)fontStyle WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)fontVariant WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setFontVariant:(NSString *)fontVariant WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)fontWeight WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setFontWeight:(NSString *)fontWeight WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)height WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setHeight:(NSString *)height WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)left WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setLeft:(NSString *)left WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)letterSpacing WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setLetterSpacing:(NSString *)letterSpacing WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)lineHeight WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setLineHeight:(NSString *)lineHeight WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)listStyle WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setListStyle:(NSString *)listStyle WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)listStyleImage WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setListStyleImage:(NSString *)listStyleImage WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)listStylePosition WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setListStylePosition:(NSString *)listStylePosition WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)listStyleType WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setListStyleType:(NSString *)listStyleType WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)margin WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setMargin:(NSString *)margin WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)marginTop WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setMarginTop:(NSString *)marginTop WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)marginRight WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setMarginRight:(NSString *)marginRight WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)marginBottom WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setMarginBottom:(NSString *)marginBottom WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)marginLeft WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setMarginLeft:(NSString *)marginLeft WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)markerOffset WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setMarkerOffset:(NSString *)markerOffset WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)marks WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setMarks:(NSString *)marks WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)maxHeight WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setMaxHeight:(NSString *)maxHeight WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)maxWidth WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setMaxWidth:(NSString *)maxWidth WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)minHeight WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setMinHeight:(NSString *)minHeight WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)minWidth WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setMinWidth:(NSString *)minWidth WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)orphans WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setOrphans:(NSString *)orphans WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)outline WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setOutline:(NSString *)outline WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)outlineColor WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setOutlineColor:(NSString *)outlineColor WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)outlineStyle WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setOutlineStyle:(NSString *)outlineStyle WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)outlineWidth WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setOutlineWidth:(NSString *)outlineWidth WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)overflow WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setOverflow:(NSString *)overflow WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)padding WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setPadding:(NSString *)padding WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)paddingTop WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setPaddingTop:(NSString *)paddingTop WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)paddingRight WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setPaddingRight:(NSString *)paddingRight WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)paddingBottom WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setPaddingBottom:(NSString *)paddingBottom WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)paddingLeft WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setPaddingLeft:(NSString *)paddingLeft WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)page WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setPage:(NSString *)page WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)pageBreakAfter WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setPageBreakAfter:(NSString *)pageBreakAfter WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)pageBreakBefore WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setPageBreakBefore:(NSString *)pageBreakBefore WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)pageBreakInside WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setPageBreakInside:(NSString *)pageBreakInside WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)pause WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setPause:(NSString *)pause WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)pauseAfter WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setPauseAfter:(NSString *)pauseAfter WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)pauseBefore WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setPauseBefore:(NSString *)pauseBefore WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)pitch WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setPitch:(NSString *)pitch WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)pitchRange WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setPitchRange:(NSString *)pitchRange WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)playDuring WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setPlayDuring:(NSString *)playDuring WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)position WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setPosition:(NSString *)position WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)quotes WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setQuotes:(NSString *)quotes WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)richness WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setRichness:(NSString *)richness WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)right WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setRight:(NSString *)right WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)size WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setSize:(NSString *)size WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)speak WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setSpeak:(NSString *)speak WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)speakHeader WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setSpeakHeader:(NSString *)speakHeader WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)speakNumeral WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setSpeakNumeral:(NSString *)speakNumeral WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)speakPunctuation WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setSpeakPunctuation:(NSString *)speakPunctuation WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)speechRate WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setSpeechRate:(NSString *)speechRate WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)stress WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setStress:(NSString *)stress WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)tableLayout WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setTableLayout:(NSString *)tableLayout WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)textAlign WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setTextAlign:(NSString *)textAlign WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)textDecoration WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setTextDecoration:(NSString *)textDecoration WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)textIndent WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setTextIndent:(NSString *)textIndent WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)textShadow WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setTextShadow:(NSString *)textShadow WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)textTransform WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setTextTransform:(NSString *)textTransform WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)top WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setTop:(NSString *)top WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)unicodeBidi WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setUnicodeBidi:(NSString *)unicodeBidi WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)verticalAlign WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setVerticalAlign:(NSString *)verticalAlign WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)visibility WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setVisibility:(NSString *)visibility WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)voiceFamily WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setVoiceFamily:(NSString *)voiceFamily WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)volume WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setVolume:(NSString *)volume WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)whiteSpace WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setWhiteSpace:(NSString *)whiteSpace WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)widows WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setWidows:(NSString *)widows WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)width WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setWidth:(NSString *)width WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)wordSpacing WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setWordSpacing:(NSString *)wordSpacing WEBKIT_AVAILABLE_MAC(10_4);
+- (NSString *)zIndex WEBKIT_AVAILABLE_MAC(10_4);
+- (void)setZIndex:(NSString *)zIndex WEBKIT_AVAILABLE_MAC(10_4);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSCharsetRule.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSCharsetRule.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSCharsetRule.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSCharsetRule.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMCSSCharsetRule : DOMCSSRule
 @property (readonly, copy) NSString *encoding;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSFontFaceRule.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSFontFaceRule.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSFontFaceRule.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSFontFaceRule.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class DOMCSSStyleDeclaration;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMCSSFontFaceRule : DOMCSSRule
 @property (readonly, strong) DOMCSSStyleDeclaration *style;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSImportRule.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSImportRule.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSImportRule.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSImportRule.h	2018-05-24 18:48:22.000000000 -0700
@@ -29,7 +29,7 @@
 @class DOMMediaList;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMCSSImportRule : DOMCSSRule
 @property (readonly, copy) NSString *href;
 @property (readonly, strong) DOMMediaList *media;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSMediaRule.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSMediaRule.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSMediaRule.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSMediaRule.h	2018-05-24 18:48:22.000000000 -0700
@@ -29,15 +29,15 @@
 @class DOMMediaList;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMCSSMediaRule : DOMCSSRule
 @property (readonly, strong) DOMMediaList *media;
 @property (readonly, strong) DOMCSSRuleList *cssRules;
 
-- (unsigned)insertRule:(NSString *)rule index:(unsigned)index NS_AVAILABLE_MAC(10_5);
+- (unsigned)insertRule:(NSString *)rule index:(unsigned)index WEBKIT_AVAILABLE_MAC(10_5);
 - (void)deleteRule:(unsigned)index;
 @end
 
 @interface DOMCSSMediaRule (DOMCSSMediaRuleDeprecated)
-- (unsigned)insertRule:(NSString *)rule :(unsigned)index NS_DEPRECATED_MAC(10_4, 10_5);
+- (unsigned)insertRule:(NSString *)rule :(unsigned)index WEBKIT_DEPRECATED_MAC(10_4, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSPageRule.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSPageRule.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSPageRule.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSPageRule.h	2018-05-24 18:48:22.000000000 -0700
@@ -28,7 +28,7 @@
 @class DOMCSSStyleDeclaration;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMCSSPageRule : DOMCSSRule
 @property (copy) NSString *selectorText;
 @property (readonly, strong) DOMCSSStyleDeclaration *style;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSPrimitiveValue.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSPrimitiveValue.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSPrimitiveValue.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSPrimitiveValue.h	2018-05-24 18:48:22.000000000 -0700
@@ -61,15 +61,15 @@
     DOM_CSS_VH = 27,
     DOM_CSS_VMIN = 28,
     DOM_CSS_VMAX = 29
-} NS_ENUM_AVAILABLE_MAC(10_4);
+} WEBKIT_ENUM_DEPRECATED_MAC(10_4, 10_14);
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMCSSPrimitiveValue : DOMCSSValue
 @property (readonly) unsigned short primitiveType;
 
-- (void)setFloatValue:(unsigned short)unitType floatValue:(float)floatValue NS_AVAILABLE_MAC(10_5);
+- (void)setFloatValue:(unsigned short)unitType floatValue:(float)floatValue WEBKIT_AVAILABLE_MAC(10_5);
 - (float)getFloatValue:(unsigned short)unitType;
-- (void)setStringValue:(unsigned short)stringType stringValue:(NSString *)stringValue NS_AVAILABLE_MAC(10_5);
+- (void)setStringValue:(unsigned short)stringType stringValue:(NSString *)stringValue WEBKIT_AVAILABLE_MAC(10_5);
 - (NSString *)getStringValue;
 - (DOMCounter *)getCounterValue;
 - (DOMRect *)getRectValue;
@@ -77,6 +77,6 @@
 @end
 
 @interface DOMCSSPrimitiveValue (DOMCSSPrimitiveValueDeprecated)
-- (void)setFloatValue:(unsigned short)unitType :(float)floatValue NS_DEPRECATED_MAC(10_4, 10_5);
-- (void)setStringValue:(unsigned short)stringType :(NSString *)stringValue NS_DEPRECATED_MAC(10_4, 10_5);
+- (void)setFloatValue:(unsigned short)unitType :(float)floatValue WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (void)setStringValue:(unsigned short)stringType :(NSString *)stringValue WEBKIT_DEPRECATED_MAC(10_4, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSRule.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSRule.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSRule.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSRule.h	2018-05-24 18:48:22.000000000 -0700
@@ -44,9 +44,9 @@
     DOM_WEBKIT_REGION_RULE = 16,
     DOM_WEBKIT_KEYFRAMES_RULE = 7,
     DOM_WEBKIT_KEYFRAME_RULE = 8
-} NS_ENUM_AVAILABLE_MAC(10_4);
+} WEBKIT_ENUM_DEPRECATED_MAC(10_4, 10_14);
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMCSSRule : DOMObject
 @property (readonly) unsigned short type;
 @property (copy) NSString *cssText;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSRuleList.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSRuleList.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSRuleList.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSRuleList.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class DOMCSSRule;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMCSSRuleList : DOMObject
 @property (readonly) unsigned length;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSStyleDeclaration.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSStyleDeclaration.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSStyleDeclaration.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSStyleDeclaration.h	2018-05-24 18:48:22.000000000 -0700
@@ -29,7 +29,7 @@
 @class DOMCSSValue;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMCSSStyleDeclaration : DOMObject
 @property (copy) NSString *cssText;
 @property (readonly) unsigned length;
@@ -39,12 +39,12 @@
 - (DOMCSSValue *)getPropertyCSSValue:(NSString *)propertyName;
 - (NSString *)removeProperty:(NSString *)propertyName;
 - (NSString *)getPropertyPriority:(NSString *)propertyName;
-- (void)setProperty:(NSString *)propertyName value:(NSString *)value priority:(NSString *)priority NS_AVAILABLE_MAC(10_5);
+- (void)setProperty:(NSString *)propertyName value:(NSString *)value priority:(NSString *)priority WEBKIT_AVAILABLE_MAC(10_5);
 - (NSString *)item:(unsigned)index;
-- (NSString *)getPropertyShorthand:(NSString *)propertyName NS_DEPRECATED_MAC(10_5, 10_5);
-- (BOOL)isPropertyImplicit:(NSString *)propertyName NS_AVAILABLE_MAC(10_5);
+- (NSString *)getPropertyShorthand:(NSString *)propertyName WEBKIT_DEPRECATED_MAC(10_5, 10_5);
+- (BOOL)isPropertyImplicit:(NSString *)propertyName WEBKIT_AVAILABLE_MAC(10_5);
 @end
 
 @interface DOMCSSStyleDeclaration (DOMCSSStyleDeclarationDeprecated)
-- (void)setProperty:(NSString *)propertyName :(NSString *)value :(NSString *)priority NS_DEPRECATED_MAC(10_4, 10_5);
+- (void)setProperty:(NSString *)propertyName :(NSString *)value :(NSString *)priority WEBKIT_DEPRECATED_MAC(10_4, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSStyleRule.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSStyleRule.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSStyleRule.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSStyleRule.h	2018-05-24 18:48:22.000000000 -0700
@@ -28,7 +28,7 @@
 @class DOMCSSStyleDeclaration;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMCSSStyleRule : DOMCSSRule
 @property (copy) NSString *selectorText;
 @property (readonly, strong) DOMCSSStyleDeclaration *style;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSStyleSheet.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSStyleSheet.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSStyleSheet.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSStyleSheet.h	2018-05-24 18:48:22.000000000 -0700
@@ -29,18 +29,18 @@
 @class DOMCSSRuleList;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMCSSStyleSheet : DOMStyleSheet
 @property (readonly, strong) DOMCSSRule *ownerRule;
 @property (readonly, strong) DOMCSSRuleList *cssRules;
-@property (readonly, strong) DOMCSSRuleList *rules NS_AVAILABLE_MAC(10_6);
+@property (readonly, strong) DOMCSSRuleList *rules WEBKIT_AVAILABLE_MAC(10_6);
 
-- (unsigned)insertRule:(NSString *)rule index:(unsigned)index NS_AVAILABLE_MAC(10_5);
+- (unsigned)insertRule:(NSString *)rule index:(unsigned)index WEBKIT_AVAILABLE_MAC(10_5);
 - (void)deleteRule:(unsigned)index;
-- (int)addRule:(NSString *)selector style:(NSString *)style index:(unsigned)index NS_AVAILABLE_MAC(10_6);
-- (void)removeRule:(unsigned)index NS_AVAILABLE_MAC(10_6);
+- (int)addRule:(NSString *)selector style:(NSString *)style index:(unsigned)index WEBKIT_AVAILABLE_MAC(10_6);
+- (void)removeRule:(unsigned)index WEBKIT_AVAILABLE_MAC(10_6);
 @end
 
 @interface DOMCSSStyleSheet (DOMCSSStyleSheetDeprecated)
-- (unsigned)insertRule:(NSString *)rule :(unsigned)index NS_DEPRECATED_MAC(10_4, 10_5);
+- (unsigned)insertRule:(NSString *)rule :(unsigned)index WEBKIT_DEPRECATED_MAC(10_4, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSUnknownRule.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSUnknownRule.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSUnknownRule.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSUnknownRule.h	2018-05-24 18:48:22.000000000 -0700
@@ -25,6 +25,6 @@
 
 #import <WebKit/DOMCSSRule.h>
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMCSSUnknownRule : DOMCSSRule
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSValue.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSValue.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSValue.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSValue.h	2018-05-24 18:48:22.000000000 -0700
@@ -32,9 +32,9 @@
     DOM_CSS_PRIMITIVE_VALUE = 1,
     DOM_CSS_VALUE_LIST = 2,
     DOM_CSS_CUSTOM = 3
-} NS_ENUM_AVAILABLE_MAC(10_4);
+} WEBKIT_ENUM_DEPRECATED_MAC(10_4, 10_14);
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMCSSValue : DOMObject
 @property (copy) NSString *cssText;
 @property (readonly) unsigned short cssValueType;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSValueList.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSValueList.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSValueList.h	2018-03-01 21:43:57.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCSSValueList.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class DOMCSSValue;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMCSSValueList : DOMCSSValue
 @property (readonly) unsigned length;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCharacterData.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCharacterData.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCharacterData.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCharacterData.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,21 +27,21 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMCharacterData : DOMNode
 @property (copy) NSString *data;
 @property (readonly) unsigned length;
 
-- (NSString *)substringData:(unsigned)offset length:(unsigned)length NS_AVAILABLE_MAC(10_5);
+- (NSString *)substringData:(unsigned)offset length:(unsigned)length WEBKIT_AVAILABLE_MAC(10_5);
 - (void)appendData:(NSString *)data;
-- (void)insertData:(unsigned)offset data:(NSString *)data NS_AVAILABLE_MAC(10_5);
-- (void)deleteData:(unsigned)offset length:(unsigned)length NS_AVAILABLE_MAC(10_5);
-- (void)replaceData:(unsigned)offset length:(unsigned)length data:(NSString *)data NS_AVAILABLE_MAC(10_5);
+- (void)insertData:(unsigned)offset data:(NSString *)data WEBKIT_AVAILABLE_MAC(10_5);
+- (void)deleteData:(unsigned)offset length:(unsigned)length WEBKIT_AVAILABLE_MAC(10_5);
+- (void)replaceData:(unsigned)offset length:(unsigned)length data:(NSString *)data WEBKIT_AVAILABLE_MAC(10_5);
 @end
 
 @interface DOMCharacterData (DOMCharacterDataDeprecated)
-- (NSString *)substringData:(unsigned)offset :(unsigned)length NS_DEPRECATED_MAC(10_4, 10_5);
-- (void)insertData:(unsigned)offset :(NSString *)data NS_DEPRECATED_MAC(10_4, 10_5);
-- (void)deleteData:(unsigned)offset :(unsigned)length NS_DEPRECATED_MAC(10_4, 10_5);
-- (void)replaceData:(unsigned)offset :(unsigned)length :(NSString *)data NS_DEPRECATED_MAC(10_4, 10_5);
+- (NSString *)substringData:(unsigned)offset :(unsigned)length WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (void)insertData:(unsigned)offset :(NSString *)data WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (void)deleteData:(unsigned)offset :(unsigned)length WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (void)replaceData:(unsigned)offset :(unsigned)length :(NSString *)data WEBKIT_DEPRECATED_MAC(10_4, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMComment.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMComment.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMComment.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMComment.h	2018-05-24 18:48:22.000000000 -0700
@@ -25,6 +25,6 @@
 
 #import <WebKit/DOMCharacterData.h>
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMComment : DOMCharacterData
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCounter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCounter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCounter.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMCounter.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMCounter : DOMObject
 @property (readonly, copy) NSString *identifier;
 @property (readonly, copy) NSString *listStyle;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMDocument.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMDocument.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMDocument.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMDocument.h	2018-05-24 18:48:22.000000000 -0700
@@ -53,16 +53,16 @@
 @protocol DOMNodeFilter;
 @protocol DOMXPathNSResolver;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMDocument : DOMNode
 @property (readonly, strong) DOMDocumentType *doctype;
 @property (readonly, strong) DOMImplementation *implementation;
 @property (readonly, strong) DOMElement *documentElement;
-@property (readonly, copy) NSString *inputEncoding NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *xmlEncoding NS_AVAILABLE_MAC(10_5);
-@property (copy) NSString *xmlVersion NS_AVAILABLE_MAC(10_5);
-@property BOOL xmlStandalone NS_AVAILABLE_MAC(10_5);
-@property (copy) NSString *documentURI NS_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *inputEncoding WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *xmlEncoding WEBKIT_AVAILABLE_MAC(10_5);
+@property (copy) NSString *xmlVersion WEBKIT_AVAILABLE_MAC(10_5);
+@property BOOL xmlStandalone WEBKIT_AVAILABLE_MAC(10_5);
+@property (copy) NSString *documentURI WEBKIT_AVAILABLE_MAC(10_5);
 @property (readonly, strong) DOMAbstractView *defaultView;
 @property (readonly, strong) DOMStyleSheetList *styleSheets;
 @property (copy) NSString *title;
@@ -76,69 +76,69 @@
 @property (readonly, strong) DOMHTMLCollection *links;
 @property (readonly, strong) DOMHTMLCollection *forms;
 @property (readonly, strong) DOMHTMLCollection *anchors;
-@property (readonly, copy) NSString *lastModified NS_AVAILABLE_MAC(10_6);
-@property (copy) NSString *charset NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *defaultCharset NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *readyState NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *characterSet NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *preferredStylesheetSet NS_AVAILABLE_MAC(10_5);
-@property (copy) NSString *selectedStylesheetSet NS_AVAILABLE_MAC(10_5);
-@property (readonly, strong) DOMElement *activeElement NS_AVAILABLE_MAC(10_6);
+@property (readonly, copy) NSString *lastModified WEBKIT_AVAILABLE_MAC(10_6);
+@property (copy) NSString *charset WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *defaultCharset WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *readyState WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *characterSet WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *preferredStylesheetSet WEBKIT_AVAILABLE_MAC(10_5);
+@property (copy) NSString *selectedStylesheetSet WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, strong) DOMElement *activeElement WEBKIT_AVAILABLE_MAC(10_6);
 
 - (DOMElement *)createElement:(NSString *)tagName;
 - (DOMDocumentFragment *)createDocumentFragment;
 - (DOMText *)createTextNode:(NSString *)data;
 - (DOMComment *)createComment:(NSString *)data;
 - (DOMCDATASection *)createCDATASection:(NSString *)data;
-- (DOMProcessingInstruction *)createProcessingInstruction:(NSString *)target data:(NSString *)data NS_AVAILABLE_MAC(10_5);
+- (DOMProcessingInstruction *)createProcessingInstruction:(NSString *)target data:(NSString *)data WEBKIT_AVAILABLE_MAC(10_5);
 - (DOMAttr *)createAttribute:(NSString *)name;
 - (DOMEntityReference *)createEntityReference:(NSString *)name;
 - (DOMNodeList *)getElementsByTagName:(NSString *)tagname;
-- (DOMNode *)importNode:(DOMNode *)importedNode deep:(BOOL)deep NS_AVAILABLE_MAC(10_5);
-- (DOMElement *)createElementNS:(NSString *)namespaceURI qualifiedName:(NSString *)qualifiedName NS_AVAILABLE_MAC(10_5);
-- (DOMAttr *)createAttributeNS:(NSString *)namespaceURI qualifiedName:(NSString *)qualifiedName NS_AVAILABLE_MAC(10_5);
-- (DOMNodeList *)getElementsByTagNameNS:(NSString *)namespaceURI localName:(NSString *)localName NS_AVAILABLE_MAC(10_5);
-- (DOMNode *)adoptNode:(DOMNode *)source NS_AVAILABLE_MAC(10_5);
+- (DOMNode *)importNode:(DOMNode *)importedNode deep:(BOOL)deep WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMElement *)createElementNS:(NSString *)namespaceURI qualifiedName:(NSString *)qualifiedName WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMAttr *)createAttributeNS:(NSString *)namespaceURI qualifiedName:(NSString *)qualifiedName WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMNodeList *)getElementsByTagNameNS:(NSString *)namespaceURI localName:(NSString *)localName WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMNode *)adoptNode:(DOMNode *)source WEBKIT_AVAILABLE_MAC(10_5);
 - (DOMEvent *)createEvent:(NSString *)eventType;
 - (DOMRange *)createRange;
-- (DOMNodeIterator *)createNodeIterator:(DOMNode *)root whatToShow:(unsigned)whatToShow filter:(id <DOMNodeFilter>)filter expandEntityReferences:(BOOL)expandEntityReferences NS_AVAILABLE_MAC(10_5);
-- (DOMTreeWalker *)createTreeWalker:(DOMNode *)root whatToShow:(unsigned)whatToShow filter:(id <DOMNodeFilter>)filter expandEntityReferences:(BOOL)expandEntityReferences NS_AVAILABLE_MAC(10_5);
-- (DOMCSSStyleDeclaration *)getOverrideStyle:(DOMElement *)element pseudoElement:(NSString *)pseudoElement NS_AVAILABLE_MAC(10_5);
-- (DOMXPathExpression *)createExpression:(NSString *)expression resolver:(id <DOMXPathNSResolver>)resolver NS_AVAILABLE_MAC(10_5);
-- (id <DOMXPathNSResolver>)createNSResolver:(DOMNode *)nodeResolver NS_AVAILABLE_MAC(10_5);
-- (DOMXPathResult *)evaluate:(NSString *)expression contextNode:(DOMNode *)contextNode resolver:(id <DOMXPathNSResolver>)resolver type:(unsigned short)type inResult:(DOMXPathResult *)inResult NS_AVAILABLE_MAC(10_5);
-- (BOOL)execCommand:(NSString *)command userInterface:(BOOL)userInterface value:(NSString *)value NS_AVAILABLE_MAC(10_5);
-- (BOOL)execCommand:(NSString *)command userInterface:(BOOL)userInterface NS_AVAILABLE_MAC(10_5);
-- (BOOL)execCommand:(NSString *)command NS_AVAILABLE_MAC(10_5);
-- (BOOL)queryCommandEnabled:(NSString *)command NS_AVAILABLE_MAC(10_5);
-- (BOOL)queryCommandIndeterm:(NSString *)command NS_AVAILABLE_MAC(10_5);
-- (BOOL)queryCommandState:(NSString *)command NS_AVAILABLE_MAC(10_5);
-- (BOOL)queryCommandSupported:(NSString *)command NS_AVAILABLE_MAC(10_5);
-- (NSString *)queryCommandValue:(NSString *)command NS_AVAILABLE_MAC(10_5);
+- (DOMNodeIterator *)createNodeIterator:(DOMNode *)root whatToShow:(unsigned)whatToShow filter:(id <DOMNodeFilter>)filter expandEntityReferences:(BOOL)expandEntityReferences WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMTreeWalker *)createTreeWalker:(DOMNode *)root whatToShow:(unsigned)whatToShow filter:(id <DOMNodeFilter>)filter expandEntityReferences:(BOOL)expandEntityReferences WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMCSSStyleDeclaration *)getOverrideStyle:(DOMElement *)element pseudoElement:(NSString *)pseudoElement WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMXPathExpression *)createExpression:(NSString *)expression resolver:(id <DOMXPathNSResolver>)resolver WEBKIT_AVAILABLE_MAC(10_5);
+- (id <DOMXPathNSResolver>)createNSResolver:(DOMNode *)nodeResolver WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMXPathResult *)evaluate:(NSString *)expression contextNode:(DOMNode *)contextNode resolver:(id <DOMXPathNSResolver>)resolver type:(unsigned short)type inResult:(DOMXPathResult *)inResult WEBKIT_AVAILABLE_MAC(10_5);
+- (BOOL)execCommand:(NSString *)command userInterface:(BOOL)userInterface value:(NSString *)value WEBKIT_AVAILABLE_MAC(10_5);
+- (BOOL)execCommand:(NSString *)command userInterface:(BOOL)userInterface WEBKIT_AVAILABLE_MAC(10_5);
+- (BOOL)execCommand:(NSString *)command WEBKIT_AVAILABLE_MAC(10_5);
+- (BOOL)queryCommandEnabled:(NSString *)command WEBKIT_AVAILABLE_MAC(10_5);
+- (BOOL)queryCommandIndeterm:(NSString *)command WEBKIT_AVAILABLE_MAC(10_5);
+- (BOOL)queryCommandState:(NSString *)command WEBKIT_AVAILABLE_MAC(10_5);
+- (BOOL)queryCommandSupported:(NSString *)command WEBKIT_AVAILABLE_MAC(10_5);
+- (NSString *)queryCommandValue:(NSString *)command WEBKIT_AVAILABLE_MAC(10_5);
 - (DOMNodeList *)getElementsByName:(NSString *)elementName;
-- (DOMElement *)elementFromPoint:(int)x y:(int)y NS_AVAILABLE_MAC(10_5);
-- (DOMCSSStyleDeclaration *)createCSSStyleDeclaration NS_AVAILABLE_MAC(10_5);
-- (DOMCSSStyleDeclaration *)getComputedStyle:(DOMElement *)element pseudoElement:(NSString *)pseudoElement NS_AVAILABLE_MAC(10_5);
-- (DOMCSSRuleList *)getMatchedCSSRules:(DOMElement *)element pseudoElement:(NSString *)pseudoElement NS_AVAILABLE_MAC(10_5);
-- (DOMCSSRuleList *)getMatchedCSSRules:(DOMElement *)element pseudoElement:(NSString *)pseudoElement authorOnly:(BOOL)authorOnly NS_AVAILABLE_MAC(10_5);
-- (DOMNodeList *)getElementsByClassName:(NSString *)classNames NS_AVAILABLE_MAC(10_6);
-- (BOOL)hasFocus NS_AVAILABLE_MAC(10_6);
-- (void)webkitCancelFullScreen NS_AVAILABLE_MAC(10_6);
+- (DOMElement *)elementFromPoint:(int)x y:(int)y WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMCSSStyleDeclaration *)createCSSStyleDeclaration WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMCSSStyleDeclaration *)getComputedStyle:(DOMElement *)element pseudoElement:(NSString *)pseudoElement WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMCSSRuleList *)getMatchedCSSRules:(DOMElement *)element pseudoElement:(NSString *)pseudoElement WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMCSSRuleList *)getMatchedCSSRules:(DOMElement *)element pseudoElement:(NSString *)pseudoElement authorOnly:(BOOL)authorOnly WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMNodeList *)getElementsByClassName:(NSString *)classNames WEBKIT_AVAILABLE_MAC(10_6);
+- (BOOL)hasFocus WEBKIT_AVAILABLE_MAC(10_6);
+- (void)webkitCancelFullScreen WEBKIT_AVAILABLE_MAC(10_6);
 - (DOMElement *)getElementById:(NSString *)elementId;
-- (DOMElement *)querySelector:(NSString *)selectors NS_AVAILABLE_MAC(10_6);
-- (DOMNodeList *)querySelectorAll:(NSString *)selectors NS_AVAILABLE_MAC(10_6);
+- (DOMElement *)querySelector:(NSString *)selectors WEBKIT_AVAILABLE_MAC(10_6);
+- (DOMNodeList *)querySelectorAll:(NSString *)selectors WEBKIT_AVAILABLE_MAC(10_6);
 @end
 
 @interface DOMDocument (DOMDocumentDeprecated)
-- (DOMProcessingInstruction *)createProcessingInstruction:(NSString *)target :(NSString *)data NS_DEPRECATED_MAC(10_4, 10_5);
-- (DOMNode *)importNode:(DOMNode *)importedNode :(BOOL)deep NS_DEPRECATED_MAC(10_4, 10_5);
-- (DOMElement *)createElementNS:(NSString *)namespaceURI :(NSString *)qualifiedName NS_DEPRECATED_MAC(10_4, 10_5);
-- (DOMAttr *)createAttributeNS:(NSString *)namespaceURI :(NSString *)qualifiedName NS_DEPRECATED_MAC(10_4, 10_5);
-- (DOMNodeList *)getElementsByTagNameNS:(NSString *)namespaceURI :(NSString *)localName NS_DEPRECATED_MAC(10_4, 10_5);
-- (DOMNodeIterator *)createNodeIterator:(DOMNode *)root :(unsigned)whatToShow :(id <DOMNodeFilter>)filter :(BOOL)expandEntityReferences NS_DEPRECATED_MAC(10_4, 10_5);
-- (DOMTreeWalker *)createTreeWalker:(DOMNode *)root :(unsigned)whatToShow :(id <DOMNodeFilter>)filter :(BOOL)expandEntityReferences NS_DEPRECATED_MAC(10_4, 10_5);
-- (DOMCSSStyleDeclaration *)getOverrideStyle:(DOMElement *)element :(NSString *)pseudoElement NS_DEPRECATED_MAC(10_4, 10_5);
-- (DOMXPathExpression *)createExpression:(NSString *)expression :(id <DOMXPathNSResolver>)resolver NS_DEPRECATED_MAC(10_5, 10_5);
-- (DOMXPathResult *)evaluate:(NSString *)expression :(DOMNode *)contextNode :(id <DOMXPathNSResolver>)resolver :(unsigned short)type :(DOMXPathResult *)inResult NS_DEPRECATED_MAC(10_5, 10_5);
-- (DOMCSSStyleDeclaration *)getComputedStyle:(DOMElement *)element :(NSString *)pseudoElement NS_DEPRECATED_MAC(10_4, 10_5);
+- (DOMProcessingInstruction *)createProcessingInstruction:(NSString *)target :(NSString *)data WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (DOMNode *)importNode:(DOMNode *)importedNode :(BOOL)deep WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (DOMElement *)createElementNS:(NSString *)namespaceURI :(NSString *)qualifiedName WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (DOMAttr *)createAttributeNS:(NSString *)namespaceURI :(NSString *)qualifiedName WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (DOMNodeList *)getElementsByTagNameNS:(NSString *)namespaceURI :(NSString *)localName WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (DOMNodeIterator *)createNodeIterator:(DOMNode *)root :(unsigned)whatToShow :(id <DOMNodeFilter>)filter :(BOOL)expandEntityReferences WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (DOMTreeWalker *)createTreeWalker:(DOMNode *)root :(unsigned)whatToShow :(id <DOMNodeFilter>)filter :(BOOL)expandEntityReferences WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (DOMCSSStyleDeclaration *)getOverrideStyle:(DOMElement *)element :(NSString *)pseudoElement WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (DOMXPathExpression *)createExpression:(NSString *)expression :(id <DOMXPathNSResolver>)resolver WEBKIT_DEPRECATED_MAC(10_5, 10_5);
+- (DOMXPathResult *)evaluate:(NSString *)expression :(DOMNode *)contextNode :(id <DOMXPathNSResolver>)resolver :(unsigned short)type :(DOMXPathResult *)inResult WEBKIT_DEPRECATED_MAC(10_5, 10_5);
+- (DOMCSSStyleDeclaration *)getComputedStyle:(DOMElement *)element :(NSString *)pseudoElement WEBKIT_DEPRECATED_MAC(10_4, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMDocumentFragment.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMDocumentFragment.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMDocumentFragment.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMDocumentFragment.h	2018-05-24 18:48:22.000000000 -0700
@@ -25,6 +25,6 @@
 
 #import <WebKit/DOMNode.h>
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMDocumentFragment : DOMNode
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMDocumentType.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMDocumentType.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMDocumentType.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMDocumentType.h	2018-05-24 18:48:22.000000000 -0700
@@ -28,7 +28,7 @@
 @class DOMNamedNodeMap;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMDocumentType : DOMNode
 @property (readonly, copy) NSString *name;
 @property (readonly, strong) DOMNamedNodeMap *entities;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMElement.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -33,9 +33,9 @@
 
 enum {
     DOM_ALLOW_KEYBOARD_INPUT = 1
-} NS_ENUM_AVAILABLE_MAC(10_4);
+} WEBKIT_ENUM_DEPRECATED_MAC(10_4, 10_14);
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMElement : DOMNode
 @property (readonly, copy) NSString *tagName;
 @property (readonly, strong) DOMCSSStyleDeclaration *style;
@@ -43,8 +43,8 @@
 @property (readonly) int offsetTop;
 @property (readonly) int offsetWidth;
 @property (readonly) int offsetHeight;
-@property (readonly) int clientLeft NS_AVAILABLE_MAC(10_5);
-@property (readonly) int clientTop NS_AVAILABLE_MAC(10_5);
+@property (readonly) int clientLeft WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) int clientTop WEBKIT_AVAILABLE_MAC(10_5);
 @property (readonly) int clientWidth;
 @property (readonly) int clientHeight;
 @property int scrollLeft;
@@ -55,46 +55,46 @@
 @property (copy) NSString *innerHTML;
 @property (copy) NSString *outerHTML;
 @property (copy) NSString *className;
-@property (readonly, copy) NSString *innerText NS_AVAILABLE_MAC(10_5);
-@property (readonly, strong) DOMElement *previousElementSibling NS_AVAILABLE_MAC(10_6);
-@property (readonly, strong) DOMElement *nextElementSibling NS_AVAILABLE_MAC(10_6);
-@property (readonly, strong) DOMElement *firstElementChild NS_AVAILABLE_MAC(10_6);
-@property (readonly, strong) DOMElement *lastElementChild NS_AVAILABLE_MAC(10_6);
-@property (readonly) unsigned childElementCount NS_AVAILABLE_MAC(10_6);
+@property (readonly, copy) NSString *innerText WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, strong) DOMElement *previousElementSibling WEBKIT_AVAILABLE_MAC(10_6);
+@property (readonly, strong) DOMElement *nextElementSibling WEBKIT_AVAILABLE_MAC(10_6);
+@property (readonly, strong) DOMElement *firstElementChild WEBKIT_AVAILABLE_MAC(10_6);
+@property (readonly, strong) DOMElement *lastElementChild WEBKIT_AVAILABLE_MAC(10_6);
+@property (readonly) unsigned childElementCount WEBKIT_AVAILABLE_MAC(10_6);
 
 - (NSString *)getAttribute:(NSString *)name;
-- (void)setAttribute:(NSString *)name value:(NSString *)value NS_AVAILABLE_MAC(10_5);
+- (void)setAttribute:(NSString *)name value:(NSString *)value WEBKIT_AVAILABLE_MAC(10_5);
 - (void)removeAttribute:(NSString *)name;
 - (DOMAttr *)getAttributeNode:(NSString *)name;
 - (DOMAttr *)setAttributeNode:(DOMAttr *)newAttr;
 - (DOMAttr *)removeAttributeNode:(DOMAttr *)oldAttr;
 - (DOMNodeList *)getElementsByTagName:(NSString *)name;
-- (NSString *)getAttributeNS:(NSString *)namespaceURI localName:(NSString *)localName NS_AVAILABLE_MAC(10_5);
-- (void)setAttributeNS:(NSString *)namespaceURI qualifiedName:(NSString *)qualifiedName value:(NSString *)value NS_AVAILABLE_MAC(10_5);
-- (void)removeAttributeNS:(NSString *)namespaceURI localName:(NSString *)localName NS_AVAILABLE_MAC(10_5);
-- (DOMNodeList *)getElementsByTagNameNS:(NSString *)namespaceURI localName:(NSString *)localName NS_AVAILABLE_MAC(10_5);
-- (DOMAttr *)getAttributeNodeNS:(NSString *)namespaceURI localName:(NSString *)localName NS_AVAILABLE_MAC(10_5);
+- (NSString *)getAttributeNS:(NSString *)namespaceURI localName:(NSString *)localName WEBKIT_AVAILABLE_MAC(10_5);
+- (void)setAttributeNS:(NSString *)namespaceURI qualifiedName:(NSString *)qualifiedName value:(NSString *)value WEBKIT_AVAILABLE_MAC(10_5);
+- (void)removeAttributeNS:(NSString *)namespaceURI localName:(NSString *)localName WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMNodeList *)getElementsByTagNameNS:(NSString *)namespaceURI localName:(NSString *)localName WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMAttr *)getAttributeNodeNS:(NSString *)namespaceURI localName:(NSString *)localName WEBKIT_AVAILABLE_MAC(10_5);
 - (DOMAttr *)setAttributeNodeNS:(DOMAttr *)newAttr;
 - (BOOL)hasAttribute:(NSString *)name;
-- (BOOL)hasAttributeNS:(NSString *)namespaceURI localName:(NSString *)localName NS_AVAILABLE_MAC(10_5);
-- (void)focus NS_AVAILABLE_MAC(10_6);
-- (void)blur NS_AVAILABLE_MAC(10_6);
-- (void)scrollIntoView:(BOOL)alignWithTop NS_AVAILABLE_MAC(10_5);
-- (void)scrollIntoViewIfNeeded:(BOOL)centerIfNeeded NS_AVAILABLE_MAC(10_5);
-- (void)scrollByLines:(int)lines NS_AVAILABLE_MAC(10_5);
-- (void)scrollByPages:(int)pages NS_AVAILABLE_MAC(10_5);
-- (DOMNodeList *)getElementsByClassName:(NSString *)name NS_AVAILABLE_MAC(10_6);
-- (void)webkitRequestFullScreen:(unsigned short)flags NS_AVAILABLE_MAC(10_6);
-- (DOMElement *)querySelector:(NSString *)selectors NS_AVAILABLE_MAC(10_6);
-- (DOMNodeList *)querySelectorAll:(NSString *)selectors NS_AVAILABLE_MAC(10_6);
+- (BOOL)hasAttributeNS:(NSString *)namespaceURI localName:(NSString *)localName WEBKIT_AVAILABLE_MAC(10_5);
+- (void)focus WEBKIT_AVAILABLE_MAC(10_6);
+- (void)blur WEBKIT_AVAILABLE_MAC(10_6);
+- (void)scrollIntoView:(BOOL)alignWithTop WEBKIT_AVAILABLE_MAC(10_5);
+- (void)scrollIntoViewIfNeeded:(BOOL)centerIfNeeded WEBKIT_AVAILABLE_MAC(10_5);
+- (void)scrollByLines:(int)lines WEBKIT_AVAILABLE_MAC(10_5);
+- (void)scrollByPages:(int)pages WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMNodeList *)getElementsByClassName:(NSString *)name WEBKIT_AVAILABLE_MAC(10_6);
+- (void)webkitRequestFullScreen:(unsigned short)flags WEBKIT_AVAILABLE_MAC(10_6);
+- (DOMElement *)querySelector:(NSString *)selectors WEBKIT_AVAILABLE_MAC(10_6);
+- (DOMNodeList *)querySelectorAll:(NSString *)selectors WEBKIT_AVAILABLE_MAC(10_6);
 @end
 
 @interface DOMElement (DOMElementDeprecated)
-- (void)setAttribute:(NSString *)name :(NSString *)value NS_DEPRECATED_MAC(10_4, 10_5);
-- (NSString *)getAttributeNS:(NSString *)namespaceURI :(NSString *)localName NS_DEPRECATED_MAC(10_4, 10_5);
-- (void)setAttributeNS:(NSString *)namespaceURI :(NSString *)qualifiedName :(NSString *)value NS_DEPRECATED_MAC(10_4, 10_5);
-- (void)removeAttributeNS:(NSString *)namespaceURI :(NSString *)localName NS_DEPRECATED_MAC(10_4, 10_5);
-- (DOMNodeList *)getElementsByTagNameNS:(NSString *)namespaceURI :(NSString *)localName NS_DEPRECATED_MAC(10_4, 10_5);
-- (DOMAttr *)getAttributeNodeNS:(NSString *)namespaceURI :(NSString *)localName NS_DEPRECATED_MAC(10_4, 10_5);
-- (BOOL)hasAttributeNS:(NSString *)namespaceURI :(NSString *)localName NS_DEPRECATED_MAC(10_4, 10_5);
+- (void)setAttribute:(NSString *)name :(NSString *)value WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (NSString *)getAttributeNS:(NSString *)namespaceURI :(NSString *)localName WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (void)setAttributeNS:(NSString *)namespaceURI :(NSString *)qualifiedName :(NSString *)value WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (void)removeAttributeNS:(NSString *)namespaceURI :(NSString *)localName WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (DOMNodeList *)getElementsByTagNameNS:(NSString *)namespaceURI :(NSString *)localName WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (DOMAttr *)getAttributeNodeNS:(NSString *)namespaceURI :(NSString *)localName WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (BOOL)hasAttributeNS:(NSString *)namespaceURI :(NSString *)localName WEBKIT_DEPRECATED_MAC(10_4, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEntity.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEntity.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEntity.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEntity.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMEntity : DOMNode
 @property (readonly, copy) NSString *publicId;
 @property (readonly, copy) NSString *systemId;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEntityReference.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEntityReference.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEntityReference.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEntityReference.h	2018-05-24 18:48:22.000000000 -0700
@@ -25,6 +25,6 @@
 
 #import <WebKit/DOMNode.h>
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMEntityReference : DOMNode
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEvent.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEvent.h	2018-05-24 18:48:22.000000000 -0700
@@ -33,9 +33,9 @@
     DOM_CAPTURING_PHASE = 1,
     DOM_AT_TARGET = 2,
     DOM_BUBBLING_PHASE = 3
-} NS_ENUM_AVAILABLE_MAC(10_4);
+} WEBKIT_ENUM_DEPRECATED_MAC(10_4, 10_14);
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMEvent : DOMObject
 @property (readonly, copy) NSString *type;
 @property (readonly, strong) id <DOMEventTarget> target;
@@ -44,15 +44,15 @@
 @property (readonly) BOOL bubbles;
 @property (readonly) BOOL cancelable;
 @property (readonly) DOMTimeStamp timeStamp;
-@property (readonly, strong) id <DOMEventTarget> srcElement NS_AVAILABLE_MAC(10_6);
-@property BOOL returnValue NS_AVAILABLE_MAC(10_6);
-@property BOOL cancelBubble NS_AVAILABLE_MAC(10_6);
+@property (readonly, strong) id <DOMEventTarget> srcElement WEBKIT_AVAILABLE_MAC(10_6);
+@property BOOL returnValue WEBKIT_AVAILABLE_MAC(10_6);
+@property BOOL cancelBubble WEBKIT_AVAILABLE_MAC(10_6);
 
 - (void)stopPropagation;
 - (void)preventDefault;
-- (void)initEvent:(NSString *)eventTypeArg canBubbleArg:(BOOL)canBubbleArg cancelableArg:(BOOL)cancelableArg NS_AVAILABLE_MAC(10_5);
+- (void)initEvent:(NSString *)eventTypeArg canBubbleArg:(BOOL)canBubbleArg cancelableArg:(BOOL)cancelableArg WEBKIT_AVAILABLE_MAC(10_5);
 @end
 
 @interface DOMEvent (DOMEventDeprecated)
-- (void)initEvent:(NSString *)eventTypeArg :(BOOL)canBubbleArg :(BOOL)cancelableArg NS_DEPRECATED_MAC(10_4, 10_5);
+- (void)initEvent:(NSString *)eventTypeArg :(BOOL)canBubbleArg :(BOOL)cancelableArg WEBKIT_DEPRECATED_MAC(10_4, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEventException.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEventException.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEventException.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEventException.h	2018-05-24 18:48:22.000000000 -0700
@@ -28,8 +28,8 @@
 
 @class NSString;
 
-extern NSString * const DOMEventException NS_AVAILABLE_MAC(10_4);
+extern NSString * const DOMEventException WEBKIT_DEPRECATED_MAC(10_4, 10_14);
 
 enum DOMEventExceptionCode {
     DOM_UNSPECIFIED_EVENT_TYPE_ERR = 0
-} NS_ENUM_AVAILABLE_MAC(10_4);
+} WEBKIT_ENUM_DEPRECATED_MAC(10_4, 10_14);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEventListener.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEventListener.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEventListener.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEventListener.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class DOMEvent;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @protocol DOMEventListener <NSObject>
 - (void)handleEvent:(DOMEvent *)event;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEventTarget.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEventTarget.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEventTarget.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMEventTarget.h	2018-05-24 18:48:22.000000000 -0700
@@ -29,11 +29,11 @@
 @class NSString;
 @protocol DOMEventListener;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @protocol DOMEventTarget <NSObject, NSCopying>
-- (void)addEventListener:(NSString *)type listener:(id <DOMEventListener>)listener useCapture:(BOOL)useCapture NS_AVAILABLE_MAC(10_5);
-- (void)removeEventListener:(NSString *)type listener:(id <DOMEventListener>)listener useCapture:(BOOL)useCapture NS_AVAILABLE_MAC(10_5);
+- (void)addEventListener:(NSString *)type listener:(id <DOMEventListener>)listener useCapture:(BOOL)useCapture WEBKIT_AVAILABLE_MAC(10_5);
+- (void)removeEventListener:(NSString *)type listener:(id <DOMEventListener>)listener useCapture:(BOOL)useCapture WEBKIT_AVAILABLE_MAC(10_5);
 - (BOOL)dispatchEvent:(DOMEvent *)event;
-- (void)addEventListener:(NSString *)type :(id <DOMEventListener>)listener :(BOOL)useCapture NS_DEPRECATED_MAC(10_4, 10_5);
-- (void)removeEventListener:(NSString *)type :(id <DOMEventListener>)listener :(BOOL)useCapture NS_DEPRECATED_MAC(10_4, 10_5);
+- (void)addEventListener:(NSString *)type :(id <DOMEventListener>)listener :(BOOL)useCapture WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (void)removeEventListener:(NSString *)type :(id <DOMEventListener>)listener :(BOOL)useCapture WEBKIT_DEPRECATED_MAC(10_4, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMException.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMException.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMException.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMException.h	2018-05-24 18:48:22.000000000 -0700
@@ -28,7 +28,7 @@
 
 @class NSString;
 
-extern NSString * const DOMException NS_AVAILABLE_MAC(10_4);
+extern NSString * const DOMException WEBKIT_DEPRECATED_MAC(10_4, 10_14);
 
 enum DOMExceptionCode {
     DOM_INDEX_SIZE_ERR                = 1,
@@ -46,4 +46,4 @@
     DOM_INVALID_MODIFICATION_ERR      = 13,
     DOM_NAMESPACE_ERR                 = 14,
     DOM_INVALID_ACCESS_ERR            = 15
-} NS_ENUM_AVAILABLE_MAC(10_4);
+} WEBKIT_ENUM_DEPRECATED_MAC(10_4, 10_14);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMExtensions.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMExtensions.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMExtensions.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMExtensions.h	2018-05-24 18:48:22.000000000 -0700
@@ -34,17 +34,17 @@
 @class NSURL;
 
 @interface DOMNode (DOMNodeExtensions)
-- (NSRect)boundingBox NS_AVAILABLE_MAC(10_5);
-- (NSArray *)lineBoxRects NS_AVAILABLE_MAC(10_5);
+- (NSRect)boundingBox WEBKIT_AVAILABLE_MAC(10_5);
+- (NSArray *)lineBoxRects WEBKIT_AVAILABLE_MAC(10_5);
 
 @end
 
 @interface DOMElement (DOMElementAppKitExtensions)
-- (NSImage *)image NS_AVAILABLE_MAC(10_5);
+- (NSImage *)image WEBKIT_AVAILABLE_MAC(10_5);
 @end
 
 @interface DOMHTMLDocument (DOMHTMLDocumentExtensions)
-- (DOMDocumentFragment *)createDocumentFragmentWithMarkupString:(NSString *)markupString baseURL:(NSURL *)baseURL NS_AVAILABLE_MAC(10_5);
-- (DOMDocumentFragment *)createDocumentFragmentWithText:(NSString *)text NS_AVAILABLE_MAC(10_5);
+- (DOMDocumentFragment *)createDocumentFragmentWithMarkupString:(NSString *)markupString baseURL:(NSURL *)baseURL WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMDocumentFragment *)createDocumentFragmentWithText:(NSString *)text WEBKIT_AVAILABLE_MAC(10_5);
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMFile.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMFile.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMFile.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMFile.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_6)
+WEBKIT_CLASS_DEPRECATED_MAC(10_6, 10_14)
 @interface DOMFile : DOMBlob
 @property (readonly, copy) NSString *name;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMFileList.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMFileList.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMFileList.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMFileList.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class DOMFile;
 
-NS_CLASS_AVAILABLE_MAC(10_6)
+WEBKIT_CLASS_DEPRECATED_MAC(10_6, 10_14)
 @interface DOMFileList : DOMObject
 @property (readonly) unsigned length;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLAnchorElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLAnchorElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLAnchorElement.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLAnchorElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -28,7 +28,7 @@
 @class NSString;
 @class NSURL;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLAnchorElement : DOMHTMLElement
 @property (copy) NSString *charset;
 @property (copy) NSString *coords;
@@ -39,15 +39,15 @@
 @property (copy) NSString *shape;
 @property (copy) NSString *target;
 @property (copy) NSString *type;
-@property (copy) NSString *accessKey NS_DEPRECATED_MAC(10_4, 10_8);
-@property (readonly, copy) NSString *text NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSURL *absoluteLinkURL NS_AVAILABLE_MAC(10_5);
+@property (copy) NSString *accessKey WEBKIT_DEPRECATED_MAC(10_4, 10_8);
+@property (readonly, copy) NSString *text WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSURL *absoluteLinkURL WEBKIT_AVAILABLE_MAC(10_5);
 @property (copy) NSString *href;
-@property (readonly, copy) NSString *protocol NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *host NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *hostname NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *port NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *pathname NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *search NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *hashName NS_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *protocol WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *host WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *hostname WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *port WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *pathname WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *search WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *hashName WEBKIT_AVAILABLE_MAC(10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLAppletElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLAppletElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLAppletElement.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLAppletElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLAppletElement : DOMHTMLElement
 @property (copy) NSString *align;
 @property (copy) NSString *alt;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLAreaElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLAreaElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLAreaElement.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLAreaElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -28,21 +28,21 @@
 @class NSString;
 @class NSURL;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLAreaElement : DOMHTMLElement
 @property (copy) NSString *alt;
 @property (copy) NSString *coords;
 @property BOOL noHref;
 @property (copy) NSString *shape;
 @property (copy) NSString *target;
-@property (copy) NSString *accessKey NS_DEPRECATED_MAC(10_4, 10_8);
-@property (readonly, copy) NSURL *absoluteLinkURL NS_AVAILABLE_MAC(10_5);
+@property (copy) NSString *accessKey WEBKIT_DEPRECATED_MAC(10_4, 10_8);
+@property (readonly, copy) NSURL *absoluteLinkURL WEBKIT_AVAILABLE_MAC(10_5);
 @property (copy) NSString *href;
-@property (readonly, copy) NSString *protocol NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *host NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *hostname NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *port NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *pathname NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *search NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *hashName NS_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *protocol WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *host WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *hostname WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *port WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *pathname WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *search WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *hashName WEBKIT_AVAILABLE_MAC(10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLBRElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLBRElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLBRElement.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLBRElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLBRElement : DOMHTMLElement
 @property (copy) NSString *clear;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLBaseElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLBaseElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLBaseElement.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLBaseElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLBaseElement : DOMHTMLElement
 @property (copy) NSString *href;
 @property (copy) NSString *target;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLBaseFontElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLBaseFontElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLBaseFontElement.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLBaseFontElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLBaseFontElement : DOMHTMLElement
 @property (copy) NSString *color;
 @property (copy) NSString *face;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLBodyElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLBodyElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLBodyElement.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLBodyElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLBodyElement : DOMHTMLElement
 @property (copy) NSString *aLink;
 @property (copy) NSString *background;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLButtonElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLButtonElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLButtonElement.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLButtonElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -28,16 +28,16 @@
 @class DOMHTMLFormElement;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLButtonElement : DOMHTMLElement
-@property BOOL autofocus NS_AVAILABLE_MAC(10_6);
+@property BOOL autofocus WEBKIT_AVAILABLE_MAC(10_6);
 @property BOOL disabled;
 @property (readonly, strong) DOMHTMLFormElement *form;
 @property (copy) NSString *type;
 @property (copy) NSString *name;
 @property (copy) NSString *value;
-@property (readonly) BOOL willValidate NS_AVAILABLE_MAC(10_6);
-@property (copy) NSString *accessKey NS_DEPRECATED_MAC(10_4, 10_8);
+@property (readonly) BOOL willValidate WEBKIT_AVAILABLE_MAC(10_6);
+@property (copy) NSString *accessKey WEBKIT_DEPRECATED_MAC(10_4, 10_8);
 
-- (void)click NS_AVAILABLE_MAC(10_5);
+- (void)click WEBKIT_AVAILABLE_MAC(10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLCollection.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLCollection.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLCollection.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLCollection.h	2018-05-24 18:48:22.000000000 -0700
@@ -29,11 +29,11 @@
 @class DOMNodeList;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLCollection : DOMObject
 @property (readonly) unsigned length;
 
 - (DOMNode *)item:(unsigned)index;
 - (DOMNode *)namedItem:(NSString *)name;
-- (DOMNodeList *)tags:(NSString *)name NS_AVAILABLE_MAC(10_6);
+- (DOMNodeList *)tags:(NSString *)name WEBKIT_AVAILABLE_MAC(10_6);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLDListElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLDListElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLDListElement.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLDListElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -25,7 +25,7 @@
 
 #import <WebKit/DOMHTMLElement.h>
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLDListElement : DOMHTMLElement
 @property BOOL compact;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLDirectoryElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLDirectoryElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLDirectoryElement.h	2018-03-01 21:43:58.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLDirectoryElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -25,7 +25,7 @@
 
 #import <WebKit/DOMHTMLElement.h>
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLDirectoryElement : DOMHTMLElement
 @property BOOL compact;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLDivElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLDivElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLDivElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLDivElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLDivElement : DOMHTMLElement
 @property (copy) NSString *align;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLDocument.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLDocument.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLDocument.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLDocument.h	2018-05-24 18:48:22.000000000 -0700
@@ -28,27 +28,27 @@
 @class DOMHTMLCollection;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLDocument : DOMDocument
-@property (readonly, strong) DOMHTMLCollection *embeds NS_AVAILABLE_MAC(10_5);
-@property (readonly, strong) DOMHTMLCollection *plugins NS_AVAILABLE_MAC(10_5);
-@property (readonly, strong) DOMHTMLCollection *scripts NS_AVAILABLE_MAC(10_5);
-@property (readonly) int width NS_AVAILABLE_MAC(10_5);
-@property (readonly) int height NS_AVAILABLE_MAC(10_5);
-@property (copy) NSString *dir NS_AVAILABLE_MAC(10_5);
-@property (copy) NSString *designMode NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *compatMode NS_AVAILABLE_MAC(10_6);
-@property (copy) NSString *bgColor NS_AVAILABLE_MAC(10_5);
-@property (copy) NSString *fgColor NS_AVAILABLE_MAC(10_5);
-@property (copy) NSString *alinkColor NS_AVAILABLE_MAC(10_5);
-@property (copy) NSString *linkColor NS_AVAILABLE_MAC(10_5);
-@property (copy) NSString *vlinkColor NS_AVAILABLE_MAC(10_5);
+@property (readonly, strong) DOMHTMLCollection *embeds WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, strong) DOMHTMLCollection *plugins WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, strong) DOMHTMLCollection *scripts WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) int width WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) int height WEBKIT_AVAILABLE_MAC(10_5);
+@property (copy) NSString *dir WEBKIT_AVAILABLE_MAC(10_5);
+@property (copy) NSString *designMode WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *compatMode WEBKIT_AVAILABLE_MAC(10_6);
+@property (copy) NSString *bgColor WEBKIT_AVAILABLE_MAC(10_5);
+@property (copy) NSString *fgColor WEBKIT_AVAILABLE_MAC(10_5);
+@property (copy) NSString *alinkColor WEBKIT_AVAILABLE_MAC(10_5);
+@property (copy) NSString *linkColor WEBKIT_AVAILABLE_MAC(10_5);
+@property (copy) NSString *vlinkColor WEBKIT_AVAILABLE_MAC(10_5);
 
 - (void)open;
 - (void)close;
 - (void)write:(NSString *)text;
 - (void)writeln:(NSString *)text;
-- (void)clear NS_AVAILABLE_MAC(10_6);
-- (void)captureEvents NS_AVAILABLE_MAC(10_5);
-- (void)releaseEvents NS_AVAILABLE_MAC(10_5);
+- (void)clear WEBKIT_AVAILABLE_MAC(10_6);
+- (void)captureEvents WEBKIT_AVAILABLE_MAC(10_5);
+- (void)releaseEvents WEBKIT_AVAILABLE_MAC(10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -28,20 +28,20 @@
 @class DOMHTMLCollection;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLElement : DOMElement
 @property (copy) NSString *title;
 @property (copy) NSString *lang;
 @property (copy) NSString *dir;
 @property int tabIndex;
-@property (copy) NSString *accessKey NS_AVAILABLE_MAC(10_8);
+@property (copy) NSString *accessKey WEBKIT_AVAILABLE_MAC(10_8);
 @property (copy) NSString *innerText;
 @property (copy) NSString *outerText;
 @property (copy) NSString *contentEditable;
 @property (readonly) BOOL isContentEditable;
 @property (copy) NSString *idName;
 @property (readonly, strong) DOMHTMLCollection *children;
-@property (readonly, copy) NSString *titleDisplayString NS_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *titleDisplayString WEBKIT_AVAILABLE_MAC(10_5);
 
-- (void)click NS_AVAILABLE_MAC(10_8);
+- (void)click WEBKIT_AVAILABLE_MAC(10_8);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLEmbedElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLEmbedElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLEmbedElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLEmbedElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLEmbedElement : DOMHTMLElement
 @property (copy) NSString *align;
 @property int height;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFieldSetElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFieldSetElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFieldSetElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFieldSetElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class DOMHTMLFormElement;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLFieldSetElement : DOMHTMLElement
 @property (readonly, strong) DOMHTMLFormElement *form;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFontElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFontElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFontElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFontElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLFontElement : DOMHTMLElement
 @property (copy) NSString *color;
 @property (copy) NSString *face;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFormElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFormElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFormElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFormElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -28,12 +28,12 @@
 @class DOMHTMLCollection;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLFormElement : DOMHTMLElement
 @property (copy) NSString *acceptCharset;
 @property (copy) NSString *action;
 @property (copy) NSString *enctype;
-@property (copy) NSString *encoding NS_AVAILABLE_MAC(10_5);
+@property (copy) NSString *encoding WEBKIT_AVAILABLE_MAC(10_5);
 @property (copy) NSString *method;
 @property (copy) NSString *name;
 @property (copy) NSString *target;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFrameElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFrameElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFrameElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFrameElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -29,7 +29,7 @@
 @class DOMDocument;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLFrameElement : DOMHTMLElement
 @property (copy) NSString *frameBorder;
 @property (copy) NSString *longDesc;
@@ -40,8 +40,8 @@
 @property (copy) NSString *scrolling;
 @property (copy) NSString *src;
 @property (readonly, strong) DOMDocument *contentDocument;
-@property (readonly, strong) DOMAbstractView *contentWindow NS_AVAILABLE_MAC(10_5);
-@property (copy) NSString *location NS_AVAILABLE_MAC(10_5);
-@property (readonly) int width NS_AVAILABLE_MAC(10_5);
-@property (readonly) int height NS_AVAILABLE_MAC(10_5);
+@property (readonly, strong) DOMAbstractView *contentWindow WEBKIT_AVAILABLE_MAC(10_5);
+@property (copy) NSString *location WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) int width WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) int height WEBKIT_AVAILABLE_MAC(10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFrameSetElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFrameSetElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFrameSetElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLFrameSetElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLFrameSetElement : DOMHTMLElement
 @property (copy) NSString *cols;
 @property (copy) NSString *rows;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLHRElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLHRElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLHRElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLHRElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLHRElement : DOMHTMLElement
 @property (copy) NSString *align;
 @property BOOL noShade;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLHeadElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLHeadElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLHeadElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLHeadElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLHeadElement : DOMHTMLElement
 @property (copy) NSString *profile;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLHeadingElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLHeadingElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLHeadingElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLHeadingElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLHeadingElement : DOMHTMLElement
 @property (copy) NSString *align;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLHtmlElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLHtmlElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLHtmlElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLHtmlElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLHtmlElement : DOMHTMLElement
 @property (copy) NSString *version;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLIFrameElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLIFrameElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLIFrameElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLIFrameElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -29,7 +29,7 @@
 @class DOMDocument;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLIFrameElement : DOMHTMLElement
 @property (copy) NSString *align;
 @property (copy) NSString *frameBorder;
@@ -42,5 +42,5 @@
 @property (copy) NSString *src;
 @property (copy) NSString *width;
 @property (readonly, strong) DOMDocument *contentDocument;
-@property (readonly, strong) DOMAbstractView *contentWindow NS_AVAILABLE_MAC(10_6);
+@property (readonly, strong) DOMAbstractView *contentWindow WEBKIT_AVAILABLE_MAC(10_6);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLImageElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLImageElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLImageElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLImageElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -28,7 +28,7 @@
 @class NSString;
 @class NSURL;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLImageElement : DOMHTMLElement
 @property (copy) NSString *name;
 @property (copy) NSString *align;
@@ -42,12 +42,12 @@
 @property (copy) NSString *useMap;
 @property int vspace;
 @property int width;
-@property (readonly) BOOL complete NS_AVAILABLE_MAC(10_5);
-@property (copy) NSString *lowsrc NS_AVAILABLE_MAC(10_5);
-@property (readonly) int naturalHeight NS_AVAILABLE_MAC(10_5);
-@property (readonly) int naturalWidth NS_AVAILABLE_MAC(10_5);
-@property (readonly) int x NS_AVAILABLE_MAC(10_5);
-@property (readonly) int y NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSString *altDisplayString NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSURL *absoluteImageURL NS_AVAILABLE_MAC(10_5);
+@property (readonly) BOOL complete WEBKIT_AVAILABLE_MAC(10_5);
+@property (copy) NSString *lowsrc WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) int naturalHeight WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) int naturalWidth WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) int x WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) int y WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *altDisplayString WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSURL *absoluteImageURL WEBKIT_AVAILABLE_MAC(10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLInputElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLInputElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLInputElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLInputElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -30,19 +30,19 @@
 @class NSString;
 @class NSURL;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLInputElement : DOMHTMLElement
 @property (copy) NSString *accept;
 @property (copy) NSString *alt;
-@property BOOL autofocus NS_AVAILABLE_MAC(10_6);
+@property BOOL autofocus WEBKIT_AVAILABLE_MAC(10_6);
 @property BOOL defaultChecked;
 @property BOOL checked;
 @property BOOL disabled;
 @property (readonly, strong) DOMHTMLFormElement *form;
-@property (strong) DOMFileList *files NS_AVAILABLE_MAC(10_6);
-@property BOOL indeterminate NS_AVAILABLE_MAC(10_5);
+@property (strong) DOMFileList *files WEBKIT_AVAILABLE_MAC(10_6);
+@property BOOL indeterminate WEBKIT_AVAILABLE_MAC(10_5);
 @property int maxLength;
-@property BOOL multiple NS_AVAILABLE_MAC(10_6);
+@property BOOL multiple WEBKIT_AVAILABLE_MAC(10_6);
 @property (copy) NSString *name;
 @property BOOL readOnly;
 @property (copy) NSString *size;
@@ -50,16 +50,16 @@
 @property (copy) NSString *type;
 @property (copy) NSString *defaultValue;
 @property (copy) NSString *value;
-@property (readonly) BOOL willValidate NS_AVAILABLE_MAC(10_6);
-@property int selectionStart NS_AVAILABLE_MAC(10_5);
-@property int selectionEnd NS_AVAILABLE_MAC(10_5);
+@property (readonly) BOOL willValidate WEBKIT_AVAILABLE_MAC(10_6);
+@property int selectionStart WEBKIT_AVAILABLE_MAC(10_5);
+@property int selectionEnd WEBKIT_AVAILABLE_MAC(10_5);
 @property (copy) NSString *align;
 @property (copy) NSString *useMap;
-@property (copy) NSString *accessKey NS_DEPRECATED_MAC(10_4, 10_8);
-@property (readonly, copy) NSString *altDisplayString NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSURL *absoluteImageURL NS_AVAILABLE_MAC(10_5);
+@property (copy) NSString *accessKey WEBKIT_DEPRECATED_MAC(10_4, 10_8);
+@property (readonly, copy) NSString *altDisplayString WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSURL *absoluteImageURL WEBKIT_AVAILABLE_MAC(10_5);
 
 - (void)select;
-- (void)setSelectionRange:(int)start end:(int)end NS_AVAILABLE_MAC(10_5);
+- (void)setSelectionRange:(int)start end:(int)end WEBKIT_AVAILABLE_MAC(10_5);
 - (void)click;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLLIElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLLIElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLLIElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLLIElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLLIElement : DOMHTMLElement
 @property (copy) NSString *type;
 @property int value;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLLabelElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLLabelElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLLabelElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLLabelElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -28,9 +28,9 @@
 @class DOMHTMLFormElement;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLLabelElement : DOMHTMLElement
 @property (readonly, strong) DOMHTMLFormElement *form;
 @property (copy) NSString *htmlFor;
-@property (copy) NSString *accessKey NS_DEPRECATED_MAC(10_4, 10_8);
+@property (copy) NSString *accessKey WEBKIT_DEPRECATED_MAC(10_4, 10_8);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLLegendElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLLegendElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLLegendElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLLegendElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -28,9 +28,9 @@
 @class DOMHTMLFormElement;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLLegendElement : DOMHTMLElement
 @property (readonly, strong) DOMHTMLFormElement *form;
 @property (copy) NSString *align;
-@property (copy) NSString *accessKey NS_DEPRECATED_MAC(10_4, 10_8);
+@property (copy) NSString *accessKey WEBKIT_DEPRECATED_MAC(10_4, 10_8);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLLinkElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLLinkElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLLinkElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLLinkElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -29,7 +29,7 @@
 @class NSString;
 @class NSURL;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLLinkElement : DOMHTMLElement
 @property BOOL disabled;
 @property (copy) NSString *charset;
@@ -40,6 +40,6 @@
 @property (copy) NSString *rev;
 @property (copy) NSString *target;
 @property (copy) NSString *type;
-@property (readonly, strong) DOMStyleSheet *sheet NS_AVAILABLE_MAC(10_4);
-@property (readonly, copy) NSURL *absoluteLinkURL NS_AVAILABLE_MAC(10_5);
+@property (readonly, strong) DOMStyleSheet *sheet WEBKIT_AVAILABLE_MAC(10_4);
+@property (readonly, copy) NSURL *absoluteLinkURL WEBKIT_AVAILABLE_MAC(10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLMapElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLMapElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLMapElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLMapElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -28,7 +28,7 @@
 @class DOMHTMLCollection;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLMapElement : DOMHTMLElement
 @property (readonly, strong) DOMHTMLCollection *areas;
 @property (copy) NSString *name;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLMarqueeElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLMarqueeElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLMarqueeElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLMarqueeElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -25,7 +25,7 @@
 
 #import <WebKit/DOMHTMLElement.h>
 
-NS_CLASS_AVAILABLE_MAC(10_5)
+WEBKIT_CLASS_DEPRECATED_MAC(10_5, 10_14)
 @interface DOMHTMLMarqueeElement : DOMHTMLElement
 - (void)start;
 - (void)stop;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLMenuElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLMenuElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLMenuElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLMenuElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -25,7 +25,7 @@
 
 #import <WebKit/DOMHTMLElement.h>
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLMenuElement : DOMHTMLElement
 @property BOOL compact;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLMetaElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLMetaElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLMetaElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLMetaElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLMetaElement : DOMHTMLElement
 @property (copy) NSString *content;
 @property (copy) NSString *httpEquiv;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLModElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLModElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLModElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLModElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLModElement : DOMHTMLElement
 @property (copy) NSString *cite;
 @property (copy) NSString *dateTime;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLOListElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLOListElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLOListElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLOListElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLOListElement : DOMHTMLElement
 @property BOOL compact;
 @property int start;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLObjectElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLObjectElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLObjectElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLObjectElement.h	2018-05-24 18:48:22.000000000 -0700
@@ -30,7 +30,7 @@
 @class NSString;
 @class NSURL;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLObjectElement : DOMHTMLElement
 @property (readonly, strong) DOMHTMLFormElement *form;
 @property (copy) NSString *code;
@@ -50,5 +50,5 @@
 @property int vspace;
 @property (copy) NSString *width;
 @property (readonly, strong) DOMDocument *contentDocument;
-@property (readonly, copy) NSURL *absoluteImageURL NS_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSURL *absoluteImageURL WEBKIT_AVAILABLE_MAC(10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLOptGroupElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLOptGroupElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLOptGroupElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLOptGroupElement.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLOptGroupElement : DOMHTMLElement
 @property BOOL disabled;
 @property (copy) NSString *label;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLOptionElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLOptionElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLOptionElement.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLOptionElement.h	2018-05-24 18:48:23.000000000 -0700
@@ -28,7 +28,7 @@
 @class DOMHTMLFormElement;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLOptionElement : DOMHTMLElement
 @property BOOL disabled;
 @property (readonly, strong) DOMHTMLFormElement *form;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLOptionsCollection.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLOptionsCollection.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLOptionsCollection.h	2018-03-01 21:43:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLOptionsCollection.h	2018-05-24 18:48:23.000000000 -0700
@@ -29,13 +29,13 @@
 @class DOMNode;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLOptionsCollection : DOMObject
-@property int selectedIndex NS_AVAILABLE_MAC(10_5);
+@property int selectedIndex WEBKIT_AVAILABLE_MAC(10_5);
 @property unsigned length;
 
 - (DOMNode *)namedItem:(NSString *)name;
-- (void)add:(DOMHTMLOptionElement *)option index:(unsigned)index NS_AVAILABLE_MAC(10_5);
-- (void)remove:(unsigned)index NS_AVAILABLE_MAC(10_6);
+- (void)add:(DOMHTMLOptionElement *)option index:(unsigned)index WEBKIT_AVAILABLE_MAC(10_5);
+- (void)remove:(unsigned)index WEBKIT_AVAILABLE_MAC(10_6);
 - (DOMNode *)item:(unsigned)index;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLParagraphElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLParagraphElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLParagraphElement.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLParagraphElement.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLParagraphElement : DOMHTMLElement
 @property (copy) NSString *align;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLParamElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLParamElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLParamElement.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLParamElement.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLParamElement : DOMHTMLElement
 @property (copy) NSString *name;
 @property (copy) NSString *type;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLPreElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLPreElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLPreElement.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLPreElement.h	2018-05-24 18:48:23.000000000 -0700
@@ -25,8 +25,8 @@
 
 #import <WebKit/DOMHTMLElement.h>
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLPreElement : DOMHTMLElement
 @property int width;
-@property BOOL wrap NS_AVAILABLE_MAC(10_5);
+@property BOOL wrap WEBKIT_AVAILABLE_MAC(10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLQuoteElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLQuoteElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLQuoteElement.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLQuoteElement.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLQuoteElement : DOMHTMLElement
 @property (copy) NSString *cite;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLScriptElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLScriptElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLScriptElement.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLScriptElement.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLScriptElement : DOMHTMLElement
 @property (copy) NSString *text;
 @property (copy) NSString *htmlFor;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLSelectElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLSelectElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLSelectElement.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLSelectElement.h	2018-05-24 18:48:23.000000000 -0700
@@ -31,9 +31,9 @@
 @class DOMNode;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLSelectElement : DOMHTMLElement
-@property BOOL autofocus NS_AVAILABLE_MAC(10_6);
+@property BOOL autofocus WEBKIT_AVAILABLE_MAC(10_6);
 @property BOOL disabled;
 @property (readonly, strong) DOMHTMLFormElement *form;
 @property BOOL multiple;
@@ -44,14 +44,14 @@
 @property (readonly) int length;
 @property int selectedIndex;
 @property (copy) NSString *value;
-@property (readonly) BOOL willValidate NS_AVAILABLE_MAC(10_6);
+@property (readonly) BOOL willValidate WEBKIT_AVAILABLE_MAC(10_6);
 
-- (DOMNode *)item:(unsigned)index NS_AVAILABLE_MAC(10_6);
-- (DOMNode *)namedItem:(NSString *)name NS_AVAILABLE_MAC(10_6);
-- (void)add:(DOMHTMLElement *)element before:(DOMHTMLElement *)before NS_AVAILABLE_MAC(10_5);
+- (DOMNode *)item:(unsigned)index WEBKIT_AVAILABLE_MAC(10_6);
+- (DOMNode *)namedItem:(NSString *)name WEBKIT_AVAILABLE_MAC(10_6);
+- (void)add:(DOMHTMLElement *)element before:(DOMHTMLElement *)before WEBKIT_AVAILABLE_MAC(10_5);
 - (void)remove:(int)index;
 @end
 
 @interface DOMHTMLSelectElement (DOMHTMLSelectElementDeprecated)
-- (void)add:(DOMHTMLElement *)element :(DOMHTMLElement *)before NS_DEPRECATED_MAC(10_4, 10_5);
+- (void)add:(DOMHTMLElement *)element :(DOMHTMLElement *)before WEBKIT_DEPRECATED_MAC(10_4, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLStyleElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLStyleElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLStyleElement.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLStyleElement.h	2018-05-24 18:48:23.000000000 -0700
@@ -28,10 +28,10 @@
 @class DOMStyleSheet;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLStyleElement : DOMHTMLElement
 @property BOOL disabled;
 @property (copy) NSString *media;
 @property (copy) NSString *type;
-@property (readonly, strong) DOMStyleSheet *sheet NS_AVAILABLE_MAC(10_4);
+@property (readonly, strong) DOMStyleSheet *sheet WEBKIT_AVAILABLE_MAC(10_4);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableCaptionElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableCaptionElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableCaptionElement.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableCaptionElement.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLTableCaptionElement : DOMHTMLElement
 @property (copy) NSString *align;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableCellElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableCellElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableCellElement.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableCellElement.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLTableCellElement : DOMHTMLElement
 @property (readonly) int cellIndex;
 @property (copy) NSString *align;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableColElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableColElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableColElement.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableColElement.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLTableColElement : DOMHTMLElement
 @property (copy) NSString *align;
 @property (copy) NSString *ch;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableElement.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableElement.h	2018-05-24 18:48:23.000000000 -0700
@@ -32,7 +32,7 @@
 @class DOMHTMLTableSectionElement;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLTableElement : DOMHTMLElement
 @property (strong) DOMHTMLTableCaptionElement *caption;
 @property (strong) DOMHTMLTableSectionElement *tHead;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableRowElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableRowElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableRowElement.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableRowElement.h	2018-05-24 18:48:23.000000000 -0700
@@ -29,7 +29,7 @@
 @class DOMHTMLElement;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLTableRowElement : DOMHTMLElement
 @property (readonly) int rowIndex;
 @property (readonly) int sectionRowIndex;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableSectionElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableSectionElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableSectionElement.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTableSectionElement.h	2018-05-24 18:48:23.000000000 -0700
@@ -29,7 +29,7 @@
 @class DOMHTMLElement;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLTableSectionElement : DOMHTMLElement
 @property (copy) NSString *align;
 @property (copy) NSString *ch;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTextAreaElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTextAreaElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTextAreaElement.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTextAreaElement.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,9 +27,9 @@
 
 @class DOMHTMLFormElement;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLTextAreaElement : DOMHTMLElement
-@property BOOL autofocus NS_AVAILABLE_MAC(10_6);
+@property BOOL autofocus WEBKIT_AVAILABLE_MAC(10_6);
 @property BOOL disabled;
 @property (readonly, strong) DOMHTMLFormElement *form;
 @property (copy) NSString *name;
@@ -39,10 +39,10 @@
 @property (readonly, copy) NSString *type;
 @property (copy) NSString *defaultValue;
 @property (copy) NSString *value;
-@property (readonly) BOOL willValidate NS_AVAILABLE_MAC(10_6);
-@property int selectionStart NS_AVAILABLE_MAC(10_5);
-@property int selectionEnd NS_AVAILABLE_MAC(10_5);
-@property (copy) NSString *accessKey NS_DEPRECATED_MAC(10_4, 10_8);
+@property (readonly) BOOL willValidate WEBKIT_AVAILABLE_MAC(10_6);
+@property int selectionStart WEBKIT_AVAILABLE_MAC(10_5);
+@property int selectionEnd WEBKIT_AVAILABLE_MAC(10_5);
+@property (copy) NSString *accessKey WEBKIT_DEPRECATED_MAC(10_4, 10_8);
 - (void)select;
-- (void)setSelectionRange:(int)start end:(int)end NS_AVAILABLE_MAC(10_5);
+- (void)setSelectionRange:(int)start end:(int)end WEBKIT_AVAILABLE_MAC(10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTitleElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTitleElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTitleElement.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLTitleElement.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLTitleElement : DOMHTMLElement
 @property (copy) NSString *text;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLUListElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLUListElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLUListElement.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMHTMLUListElement.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMHTMLUListElement : DOMHTMLElement
 @property BOOL compact;
 @property (copy) NSString *type;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMImplementation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMImplementation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMImplementation.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMImplementation.h	2018-05-24 18:48:23.000000000 -0700
@@ -31,18 +31,18 @@
 @class DOMHTMLDocument;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMImplementation : DOMObject
-- (BOOL)hasFeature:(NSString *)feature version:(NSString *)version NS_AVAILABLE_MAC(10_5);
-- (DOMDocumentType *)createDocumentType:(NSString *)qualifiedName publicId:(NSString *)publicId systemId:(NSString *)systemId NS_AVAILABLE_MAC(10_5);
-- (DOMDocument *)createDocument:(NSString *)namespaceURI qualifiedName:(NSString *)qualifiedName doctype:(DOMDocumentType *)doctype NS_AVAILABLE_MAC(10_5);
-- (DOMCSSStyleSheet *)createCSSStyleSheet:(NSString *)title media:(NSString *)media NS_AVAILABLE_MAC(10_5);
-- (DOMHTMLDocument *)createHTMLDocument:(NSString *)title NS_AVAILABLE_MAC(10_5);
+- (BOOL)hasFeature:(NSString *)feature version:(NSString *)version WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMDocumentType *)createDocumentType:(NSString *)qualifiedName publicId:(NSString *)publicId systemId:(NSString *)systemId WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMDocument *)createDocument:(NSString *)namespaceURI qualifiedName:(NSString *)qualifiedName doctype:(DOMDocumentType *)doctype WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMCSSStyleSheet *)createCSSStyleSheet:(NSString *)title media:(NSString *)media WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMHTMLDocument *)createHTMLDocument:(NSString *)title WEBKIT_AVAILABLE_MAC(10_5);
 @end
 
 @interface DOMImplementation (DOMImplementationDeprecated)
-- (BOOL)hasFeature:(NSString *)feature :(NSString *)version NS_DEPRECATED_MAC(10_4, 10_5);
-- (DOMDocumentType *)createDocumentType:(NSString *)qualifiedName :(NSString *)publicId :(NSString *)systemId NS_DEPRECATED_MAC(10_4, 10_5);
-- (DOMDocument *)createDocument:(NSString *)namespaceURI :(NSString *)qualifiedName :(DOMDocumentType *)doctype NS_DEPRECATED_MAC(10_4, 10_5);
-- (DOMCSSStyleSheet *)createCSSStyleSheet:(NSString *)title :(NSString *)media NS_DEPRECATED_MAC(10_4, 10_5);
+- (BOOL)hasFeature:(NSString *)feature :(NSString *)version WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (DOMDocumentType *)createDocumentType:(NSString *)qualifiedName :(NSString *)publicId :(NSString *)systemId WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (DOMDocument *)createDocument:(NSString *)namespaceURI :(NSString *)qualifiedName :(DOMDocumentType *)doctype WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (DOMCSSStyleSheet *)createCSSStyleSheet:(NSString *)title :(NSString *)media WEBKIT_DEPRECATED_MAC(10_4, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMKeyboardEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMKeyboardEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMKeyboardEvent.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMKeyboardEvent.h	2018-05-24 18:48:23.000000000 -0700
@@ -33,24 +33,24 @@
     DOM_KEY_LOCATION_LEFT = 0x01,
     DOM_KEY_LOCATION_RIGHT = 0x02,
     DOM_KEY_LOCATION_NUMPAD = 0x03
-} NS_ENUM_AVAILABLE_MAC(10_5);
+} WEBKIT_ENUM_DEPRECATED_MAC(10_5, 10_14);
 
-NS_CLASS_AVAILABLE_MAC(10_5)
+WEBKIT_CLASS_DEPRECATED_MAC(10_5, 10_14)
 @interface DOMKeyboardEvent : DOMUIEvent
 @property (readonly, copy) NSString *keyIdentifier;
-@property (readonly) unsigned location NS_AVAILABLE_MAC(10_8);
-@property (readonly) unsigned keyLocation NS_DEPRECATED_MAC(10_5, 10_5);
+@property (readonly) unsigned location WEBKIT_AVAILABLE_MAC(10_8);
+@property (readonly) unsigned keyLocation WEBKIT_DEPRECATED_MAC(10_5, 10_5);
 @property (readonly) BOOL ctrlKey;
 @property (readonly) BOOL shiftKey;
 @property (readonly) BOOL altKey;
 @property (readonly) BOOL metaKey;
-@property (readonly) BOOL altGraphKey NS_AVAILABLE_MAC(10_5);
+@property (readonly) BOOL altGraphKey WEBKIT_AVAILABLE_MAC(10_5);
 @property (readonly) int keyCode;
 @property (readonly) int charCode;
 
 - (BOOL)getModifierState:(NSString *)keyIdentifierArg;
-- (void)initKeyboardEvent:(NSString *)type canBubble:(BOOL)canBubble cancelable:(BOOL)cancelable view:(DOMAbstractView *)view keyIdentifier:(NSString *)keyIdentifier location:(unsigned)location ctrlKey:(BOOL)ctrlKey altKey:(BOOL)altKey shiftKey:(BOOL)shiftKey metaKey:(BOOL)metaKey altGraphKey:(BOOL)altGraphKey NS_AVAILABLE_MAC(10_8);
-- (void)initKeyboardEvent:(NSString *)type canBubble:(BOOL)canBubble cancelable:(BOOL)cancelable view:(DOMAbstractView *)view keyIdentifier:(NSString *)keyIdentifier location:(unsigned)location ctrlKey:(BOOL)ctrlKey altKey:(BOOL)altKey shiftKey:(BOOL)shiftKey metaKey:(BOOL)metaKey NS_AVAILABLE_MAC(10_8);
-- (void)initKeyboardEvent:(NSString *)type canBubble:(BOOL)canBubble cancelable:(BOOL)cancelable view:(DOMAbstractView *)view keyIdentifier:(NSString *)keyIdentifier keyLocation:(unsigned)keyLocation ctrlKey:(BOOL)ctrlKey altKey:(BOOL)altKey shiftKey:(BOOL)shiftKey metaKey:(BOOL)metaKey altGraphKey:(BOOL)altGraphKey NS_DEPRECATED_MAC(10_5, 10_5);
-- (void)initKeyboardEvent:(NSString *)type canBubble:(BOOL)canBubble cancelable:(BOOL)cancelable view:(DOMAbstractView *)view keyIdentifier:(NSString *)keyIdentifier keyLocation:(unsigned)keyLocation ctrlKey:(BOOL)ctrlKey altKey:(BOOL)altKey shiftKey:(BOOL)shiftKey metaKey:(BOOL)metaKey NS_DEPRECATED_MAC(10_5, 10_5);
+- (void)initKeyboardEvent:(NSString *)type canBubble:(BOOL)canBubble cancelable:(BOOL)cancelable view:(DOMAbstractView *)view keyIdentifier:(NSString *)keyIdentifier location:(unsigned)location ctrlKey:(BOOL)ctrlKey altKey:(BOOL)altKey shiftKey:(BOOL)shiftKey metaKey:(BOOL)metaKey altGraphKey:(BOOL)altGraphKey WEBKIT_AVAILABLE_MAC(10_8);
+- (void)initKeyboardEvent:(NSString *)type canBubble:(BOOL)canBubble cancelable:(BOOL)cancelable view:(DOMAbstractView *)view keyIdentifier:(NSString *)keyIdentifier location:(unsigned)location ctrlKey:(BOOL)ctrlKey altKey:(BOOL)altKey shiftKey:(BOOL)shiftKey metaKey:(BOOL)metaKey WEBKIT_AVAILABLE_MAC(10_8);
+- (void)initKeyboardEvent:(NSString *)type canBubble:(BOOL)canBubble cancelable:(BOOL)cancelable view:(DOMAbstractView *)view keyIdentifier:(NSString *)keyIdentifier keyLocation:(unsigned)keyLocation ctrlKey:(BOOL)ctrlKey altKey:(BOOL)altKey shiftKey:(BOOL)shiftKey metaKey:(BOOL)metaKey altGraphKey:(BOOL)altGraphKey WEBKIT_DEPRECATED_MAC(10_5, 10_5);
+- (void)initKeyboardEvent:(NSString *)type canBubble:(BOOL)canBubble cancelable:(BOOL)cancelable view:(DOMAbstractView *)view keyIdentifier:(NSString *)keyIdentifier keyLocation:(unsigned)keyLocation ctrlKey:(BOOL)ctrlKey altKey:(BOOL)altKey shiftKey:(BOOL)shiftKey metaKey:(BOOL)metaKey WEBKIT_DEPRECATED_MAC(10_5, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMMediaList.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMMediaList.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMMediaList.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMMediaList.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMMediaList : DOMObject
 @property (copy) NSString *mediaText;
 @property (readonly) unsigned length;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMMouseEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMMouseEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMMouseEvent.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMMouseEvent.h	2018-05-24 18:48:23.000000000 -0700
@@ -30,7 +30,7 @@
 @class NSString;
 @protocol DOMEventTarget;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMMouseEvent : DOMUIEvent
 @property (readonly) int screenX;
 @property (readonly) int screenY;
@@ -42,16 +42,16 @@
 @property (readonly) BOOL metaKey;
 @property (readonly) unsigned short button;
 @property (readonly, strong) id <DOMEventTarget> relatedTarget;
-@property (readonly) int offsetX NS_AVAILABLE_MAC(10_5);
-@property (readonly) int offsetY NS_AVAILABLE_MAC(10_5);
-@property (readonly) int x NS_AVAILABLE_MAC(10_5);
-@property (readonly) int y NS_AVAILABLE_MAC(10_5);
-@property (readonly, strong) DOMNode *fromElement NS_AVAILABLE_MAC(10_5);
-@property (readonly, strong) DOMNode *toElement NS_AVAILABLE_MAC(10_5);
+@property (readonly) int offsetX WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) int offsetY WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) int x WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) int y WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, strong) DOMNode *fromElement WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, strong) DOMNode *toElement WEBKIT_AVAILABLE_MAC(10_5);
 
-- (void)initMouseEvent:(NSString *)type canBubble:(BOOL)canBubble cancelable:(BOOL)cancelable view:(DOMAbstractView *)view detail:(int)detail screenX:(int)screenX screenY:(int)screenY clientX:(int)clientX clientY:(int)clientY ctrlKey:(BOOL)ctrlKey altKey:(BOOL)altKey shiftKey:(BOOL)shiftKey metaKey:(BOOL)metaKey button:(unsigned short)button relatedTarget:(id <DOMEventTarget>)relatedTarget NS_AVAILABLE_MAC(10_5);
+- (void)initMouseEvent:(NSString *)type canBubble:(BOOL)canBubble cancelable:(BOOL)cancelable view:(DOMAbstractView *)view detail:(int)detail screenX:(int)screenX screenY:(int)screenY clientX:(int)clientX clientY:(int)clientY ctrlKey:(BOOL)ctrlKey altKey:(BOOL)altKey shiftKey:(BOOL)shiftKey metaKey:(BOOL)metaKey button:(unsigned short)button relatedTarget:(id <DOMEventTarget>)relatedTarget WEBKIT_AVAILABLE_MAC(10_5);
 @end
 
 @interface DOMMouseEvent (DOMMouseEventDeprecated)
-- (void)initMouseEvent:(NSString *)type :(BOOL)canBubble :(BOOL)cancelable :(DOMAbstractView *)view :(int)detail :(int)screenX :(int)screenY :(int)clientX :(int)clientY :(BOOL)ctrlKey :(BOOL)altKey :(BOOL)shiftKey :(BOOL)metaKey :(unsigned short)button :(id <DOMEventTarget>)relatedTarget NS_DEPRECATED_MAC(10_4, 10_5);
+- (void)initMouseEvent:(NSString *)type :(BOOL)canBubble :(BOOL)cancelable :(DOMAbstractView *)view :(int)detail :(int)screenX :(int)screenY :(int)clientX :(int)clientY :(BOOL)ctrlKey :(BOOL)altKey :(BOOL)shiftKey :(BOOL)metaKey :(unsigned short)button :(id <DOMEventTarget>)relatedTarget WEBKIT_DEPRECATED_MAC(10_4, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMMutationEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMMutationEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMMutationEvent.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMMutationEvent.h	2018-05-24 18:48:23.000000000 -0700
@@ -32,9 +32,9 @@
     DOM_MODIFICATION = 1,
     DOM_ADDITION = 2,
     DOM_REMOVAL = 3
-} NS_ENUM_AVAILABLE_MAC(10_4);
+} WEBKIT_ENUM_DEPRECATED_MAC(10_4, 10_14);
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMMutationEvent : DOMEvent
 @property (readonly, strong) DOMNode *relatedNode;
 @property (readonly, copy) NSString *prevValue;
@@ -43,9 +43,9 @@
 @property (readonly, copy) NSString *attrName;
 @property (readonly) unsigned short attrChange;
 
-- (void)initMutationEvent:(NSString *)type canBubble:(BOOL)canBubble cancelable:(BOOL)cancelable relatedNode:(DOMNode *)relatedNode prevValue:(NSString *)prevValue newValue:(NSString *)newValue attrName:(NSString *)attrName attrChange:(unsigned short)attrChange NS_AVAILABLE_MAC(10_5);
+- (void)initMutationEvent:(NSString *)type canBubble:(BOOL)canBubble cancelable:(BOOL)cancelable relatedNode:(DOMNode *)relatedNode prevValue:(NSString *)prevValue newValue:(NSString *)newValue attrName:(NSString *)attrName attrChange:(unsigned short)attrChange WEBKIT_AVAILABLE_MAC(10_5);
 @end
 
 @interface DOMMutationEvent (DOMMutationEventDeprecated)
-- (void)initMutationEvent:(NSString *)type :(BOOL)canBubble :(BOOL)cancelable :(DOMNode *)relatedNode :(NSString *)prevValue :(NSString *)newValue :(NSString *)attrName :(unsigned short)attrChange NS_DEPRECATED_MAC(10_4, 10_5);
+- (void)initMutationEvent:(NSString *)type :(BOOL)canBubble :(BOOL)cancelable :(DOMNode *)relatedNode :(NSString *)prevValue :(NSString *)newValue :(NSString *)attrName :(unsigned short)attrChange WEBKIT_DEPRECATED_MAC(10_4, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNamedNodeMap.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNamedNodeMap.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNamedNodeMap.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNamedNodeMap.h	2018-05-24 18:48:23.000000000 -0700
@@ -28,7 +28,7 @@
 @class DOMNode;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMNamedNodeMap : DOMObject
 @property (readonly) unsigned length;
 
@@ -36,12 +36,12 @@
 - (DOMNode *)setNamedItem:(DOMNode *)node;
 - (DOMNode *)removeNamedItem:(NSString *)name;
 - (DOMNode *)item:(unsigned)index;
-- (DOMNode *)getNamedItemNS:(NSString *)namespaceURI localName:(NSString *)localName NS_AVAILABLE_MAC(10_5);
+- (DOMNode *)getNamedItemNS:(NSString *)namespaceURI localName:(NSString *)localName WEBKIT_AVAILABLE_MAC(10_5);
 - (DOMNode *)setNamedItemNS:(DOMNode *)node;
-- (DOMNode *)removeNamedItemNS:(NSString *)namespaceURI localName:(NSString *)localName NS_AVAILABLE_MAC(10_5);
+- (DOMNode *)removeNamedItemNS:(NSString *)namespaceURI localName:(NSString *)localName WEBKIT_AVAILABLE_MAC(10_5);
 @end
 
 @interface DOMNamedNodeMap (DOMNamedNodeMapDeprecated)
-- (DOMNode *)getNamedItemNS:(NSString *)namespaceURI :(NSString *)localName NS_DEPRECATED_MAC(10_4, 10_5);
-- (DOMNode *)removeNamedItemNS:(NSString *)namespaceURI :(NSString *)localName NS_DEPRECATED_MAC(10_4, 10_5);
+- (DOMNode *)getNamedItemNS:(NSString *)namespaceURI :(NSString *)localName WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (DOMNode *)removeNamedItemNS:(NSString *)namespaceURI :(NSString *)localName WEBKIT_DEPRECATED_MAC(10_4, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNode.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNode.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNode.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNode.h	2018-05-24 18:48:23.000000000 -0700
@@ -52,9 +52,9 @@
     DOM_DOCUMENT_POSITION_CONTAINS = 0x08,
     DOM_DOCUMENT_POSITION_CONTAINED_BY = 0x10,
     DOM_DOCUMENT_POSITION_IMPLEMENTATION_SPECIFIC = 0x20
-} NS_ENUM_AVAILABLE_MAC(10_4);
+} WEBKIT_ENUM_DEPRECATED_MAC(10_4, 10_14);
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMNode : DOMObject <DOMEventTarget>
 @property (readonly, copy) NSString *nodeName;
 @property (copy) NSString *nodeValue;
@@ -70,31 +70,31 @@
 @property (copy) NSString *prefix;
 @property (readonly, copy) NSString *localName;
 @property (readonly, strong) DOMNamedNodeMap *attributes;
-@property (readonly, copy) NSString *baseURI NS_AVAILABLE_MAC(10_5);
-@property (copy) NSString *textContent NS_AVAILABLE_MAC(10_5);
-@property (readonly, strong) DOMElement *parentElement NS_AVAILABLE_MAC(10_5);
-@property (readonly) BOOL isContentEditable NS_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *baseURI WEBKIT_AVAILABLE_MAC(10_5);
+@property (copy) NSString *textContent WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly, strong) DOMElement *parentElement WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) BOOL isContentEditable WEBKIT_AVAILABLE_MAC(10_5);
 
-- (DOMNode *)insertBefore:(DOMNode *)newChild refChild:(DOMNode *)refChild NS_AVAILABLE_MAC(10_5);
-- (DOMNode *)replaceChild:(DOMNode *)newChild oldChild:(DOMNode *)oldChild NS_AVAILABLE_MAC(10_5);
+- (DOMNode *)insertBefore:(DOMNode *)newChild refChild:(DOMNode *)refChild WEBKIT_AVAILABLE_MAC(10_5);
+- (DOMNode *)replaceChild:(DOMNode *)newChild oldChild:(DOMNode *)oldChild WEBKIT_AVAILABLE_MAC(10_5);
 - (DOMNode *)removeChild:(DOMNode *)oldChild;
 - (DOMNode *)appendChild:(DOMNode *)newChild;
 - (BOOL)hasChildNodes;
 - (DOMNode *)cloneNode:(BOOL)deep;
 - (void)normalize;
-- (BOOL)isSupported:(NSString *)feature version:(NSString *)version NS_AVAILABLE_MAC(10_5);
+- (BOOL)isSupported:(NSString *)feature version:(NSString *)version WEBKIT_AVAILABLE_MAC(10_5);
 - (BOOL)hasAttributes;
-- (BOOL)isSameNode:(DOMNode *)other NS_AVAILABLE_MAC(10_5);
-- (BOOL)isEqualNode:(DOMNode *)other NS_AVAILABLE_MAC(10_5);
-- (NSString *)lookupPrefix:(NSString *)namespaceURI NS_AVAILABLE_MAC(10_5);
-- (NSString *)lookupNamespaceURI:(NSString *)prefix NS_AVAILABLE_MAC(10_5);
-- (BOOL)isDefaultNamespace:(NSString *)namespaceURI NS_AVAILABLE_MAC(10_5);
-- (unsigned short)compareDocumentPosition:(DOMNode *)other NS_AVAILABLE_MAC(10_6);
-- (BOOL)contains:(DOMNode *)other NS_AVAILABLE_MAC(10_5);
+- (BOOL)isSameNode:(DOMNode *)other WEBKIT_AVAILABLE_MAC(10_5);
+- (BOOL)isEqualNode:(DOMNode *)other WEBKIT_AVAILABLE_MAC(10_5);
+- (NSString *)lookupPrefix:(NSString *)namespaceURI WEBKIT_AVAILABLE_MAC(10_5);
+- (NSString *)lookupNamespaceURI:(NSString *)prefix WEBKIT_AVAILABLE_MAC(10_5);
+- (BOOL)isDefaultNamespace:(NSString *)namespaceURI WEBKIT_AVAILABLE_MAC(10_5);
+- (unsigned short)compareDocumentPosition:(DOMNode *)other WEBKIT_AVAILABLE_MAC(10_6);
+- (BOOL)contains:(DOMNode *)other WEBKIT_AVAILABLE_MAC(10_5);
 @end
 
 @interface DOMNode (DOMNodeDeprecated)
-- (DOMNode *)insertBefore:(DOMNode *)newChild :(DOMNode *)refChild NS_DEPRECATED_MAC(10_4, 10_5);
-- (DOMNode *)replaceChild:(DOMNode *)newChild :(DOMNode *)oldChild NS_DEPRECATED_MAC(10_4, 10_5);
-- (BOOL)isSupported:(NSString *)feature :(NSString *)version NS_DEPRECATED_MAC(10_4, 10_5);
+- (DOMNode *)insertBefore:(DOMNode *)newChild :(DOMNode *)refChild WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (DOMNode *)replaceChild:(DOMNode *)newChild :(DOMNode *)oldChild WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (BOOL)isSupported:(NSString *)feature :(NSString *)version WEBKIT_DEPRECATED_MAC(10_4, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNodeFilter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNodeFilter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNodeFilter.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNodeFilter.h	2018-05-24 18:48:23.000000000 -0700
@@ -44,9 +44,9 @@
     DOM_SHOW_DOCUMENT_TYPE = 0x00000200,
     DOM_SHOW_DOCUMENT_FRAGMENT = 0x00000400,
     DOM_SHOW_NOTATION = 0x00000800
-} NS_ENUM_AVAILABLE_MAC(10_4);
+} WEBKIT_ENUM_DEPRECATED_MAC(10_4, 10_14);
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @protocol DOMNodeFilter <NSObject>
 - (short)acceptNode:(DOMNode *)n;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNodeIterator.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNodeIterator.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNodeIterator.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNodeIterator.h	2018-05-24 18:48:23.000000000 -0700
@@ -28,14 +28,14 @@
 @class DOMNode;
 @protocol DOMNodeFilter;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMNodeIterator : DOMObject
 @property (readonly, strong) DOMNode *root;
 @property (readonly) unsigned whatToShow;
 @property (readonly, strong) id <DOMNodeFilter> filter;
 @property (readonly) BOOL expandEntityReferences;
-@property (readonly, strong) DOMNode *referenceNode NS_AVAILABLE_MAC(10_5);
-@property (readonly) BOOL pointerBeforeReferenceNode NS_AVAILABLE_MAC(10_5);
+@property (readonly, strong) DOMNode *referenceNode WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) BOOL pointerBeforeReferenceNode WEBKIT_AVAILABLE_MAC(10_5);
 
 - (DOMNode *)nextNode;
 - (DOMNode *)previousNode;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNodeList.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNodeList.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNodeList.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMNodeList.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class DOMNode;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMNodeList : DOMObject
 @property (readonly) unsigned length;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMObject.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMObject.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMObject.h	2018-03-01 21:44:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMObject.h	2018-05-24 18:48:23.000000000 -0700
@@ -33,7 +33,7 @@
 
 typedef struct DOMObjectInternal DOMObjectInternal;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMObject : WebScriptObject <NSCopying> {
 @package
     DOMObjectInternal *_internal;
@@ -44,5 +44,5 @@
 @end
 
 @interface DOMObject (DOMLinkStyle)
-@property (readonly, strong) DOMStyleSheet *sheet NS_AVAILABLE_MAC(10_4);
+@property (readonly, strong) DOMStyleSheet *sheet WEBKIT_AVAILABLE_MAC(10_4);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMOverflowEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMOverflowEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMOverflowEvent.h	2018-03-01 21:44:01.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMOverflowEvent.h	2018-05-24 18:48:23.000000000 -0700
@@ -29,9 +29,9 @@
     DOM_HORIZONTAL = 0,
     DOM_VERTICAL = 1,
     DOM_BOTH = 2
-} NS_ENUM_AVAILABLE_MAC(10_5);
+} WEBKIT_ENUM_DEPRECATED_MAC(10_5, 10_14);
 
-NS_CLASS_AVAILABLE_MAC(10_5)
+WEBKIT_CLASS_DEPRECATED_MAC(10_5, 10_14)
 @interface DOMOverflowEvent : DOMEvent
 @property (readonly) unsigned short orient;
 @property (readonly) BOOL horizontalOverflow;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMProcessingInstruction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMProcessingInstruction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMProcessingInstruction.h	2018-03-01 21:44:01.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMProcessingInstruction.h	2018-05-24 18:48:23.000000000 -0700
@@ -28,8 +28,8 @@
 @class DOMStyleSheet;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMProcessingInstruction : DOMCharacterData
 @property (readonly, copy) NSString *target;
-@property (readonly, strong) DOMStyleSheet *sheet NS_AVAILABLE_MAC(10_4);
+@property (readonly, strong) DOMStyleSheet *sheet WEBKIT_AVAILABLE_MAC(10_4);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMProgressEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMProgressEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMProgressEvent.h	2018-03-01 21:44:01.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMProgressEvent.h	2018-05-24 18:48:23.000000000 -0700
@@ -25,7 +25,7 @@
 
 #import <WebKit/DOMEvent.h>
 
-NS_CLASS_AVAILABLE_MAC(10_6)
+WEBKIT_CLASS_DEPRECATED_MAC(10_6, 10_14)
 @interface DOMProgressEvent : DOMEvent
 @property (readonly) BOOL lengthComputable;
 @property (readonly) unsigned long long loaded;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMRGBColor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMRGBColor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMRGBColor.h	2018-03-01 21:44:01.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMRGBColor.h	2018-05-24 18:48:23.000000000 -0700
@@ -28,11 +28,11 @@
 @class DOMCSSPrimitiveValue;
 @class NSColor;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMRGBColor : DOMObject
 @property (readonly, strong) DOMCSSPrimitiveValue *red;
 @property (readonly, strong) DOMCSSPrimitiveValue *green;
 @property (readonly, strong) DOMCSSPrimitiveValue *blue;
 @property (readonly, strong) DOMCSSPrimitiveValue *alpha;
-@property (readonly, copy) NSColor *color NS_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSColor *color WEBKIT_AVAILABLE_MAC(10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMRange.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMRange.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMRange.h	2018-03-01 21:44:01.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMRange.h	2018-05-24 18:48:23.000000000 -0700
@@ -42,9 +42,9 @@
     DOM_NODE_AFTER = 1,
     DOM_NODE_BEFORE_AND_AFTER = 2,
     DOM_NODE_INSIDE = 3
-} NS_ENUM_AVAILABLE_MAC(10_4);
+} WEBKIT_ENUM_DEPRECATED_MAC(10_4, 10_14);
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMRange : DOMObject
 @property (readonly, strong) DOMNode *startContainer;
 @property (readonly) int startOffset;
@@ -52,10 +52,10 @@
 @property (readonly) int endOffset;
 @property (readonly) BOOL collapsed;
 @property (readonly, strong) DOMNode *commonAncestorContainer;
-@property (readonly, copy) NSString *text NS_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSString *text WEBKIT_AVAILABLE_MAC(10_5);
 
-- (void)setStart:(DOMNode *)refNode offset:(int)offset NS_AVAILABLE_MAC(10_5);
-- (void)setEnd:(DOMNode *)refNode offset:(int)offset NS_AVAILABLE_MAC(10_5);
+- (void)setStart:(DOMNode *)refNode offset:(int)offset WEBKIT_AVAILABLE_MAC(10_5);
+- (void)setEnd:(DOMNode *)refNode offset:(int)offset WEBKIT_AVAILABLE_MAC(10_5);
 - (void)setStartBefore:(DOMNode *)refNode;
 - (void)setStartAfter:(DOMNode *)refNode;
 - (void)setEndBefore:(DOMNode *)refNode;
@@ -63,7 +63,7 @@
 - (void)collapse:(BOOL)toStart;
 - (void)selectNode:(DOMNode *)refNode;
 - (void)selectNodeContents:(DOMNode *)refNode;
-- (short)compareBoundaryPoints:(unsigned short)how sourceRange:(DOMRange *)sourceRange NS_AVAILABLE_MAC(10_5);
+- (short)compareBoundaryPoints:(unsigned short)how sourceRange:(DOMRange *)sourceRange WEBKIT_AVAILABLE_MAC(10_5);
 - (void)deleteContents;
 - (DOMDocumentFragment *)extractContents;
 - (DOMDocumentFragment *)cloneContents;
@@ -72,15 +72,15 @@
 - (DOMRange *)cloneRange;
 - (NSString *)toString;
 - (void)detach;
-- (DOMDocumentFragment *)createContextualFragment:(NSString *)html NS_AVAILABLE_MAC(10_5);
-- (short)compareNode:(DOMNode *)refNode NS_AVAILABLE_MAC(10_5);
-- (BOOL)intersectsNode:(DOMNode *)refNode NS_AVAILABLE_MAC(10_5);
-- (short)comparePoint:(DOMNode *)refNode offset:(int)offset NS_AVAILABLE_MAC(10_5);
-- (BOOL)isPointInRange:(DOMNode *)refNode offset:(int)offset NS_AVAILABLE_MAC(10_5);
+- (DOMDocumentFragment *)createContextualFragment:(NSString *)html WEBKIT_AVAILABLE_MAC(10_5);
+- (short)compareNode:(DOMNode *)refNode WEBKIT_AVAILABLE_MAC(10_5);
+- (BOOL)intersectsNode:(DOMNode *)refNode WEBKIT_AVAILABLE_MAC(10_5);
+- (short)comparePoint:(DOMNode *)refNode offset:(int)offset WEBKIT_AVAILABLE_MAC(10_5);
+- (BOOL)isPointInRange:(DOMNode *)refNode offset:(int)offset WEBKIT_AVAILABLE_MAC(10_5);
 @end
 
 @interface DOMRange (DOMRangeDeprecated)
-- (void)setStart:(DOMNode *)refNode :(int)offset NS_DEPRECATED_MAC(10_4, 10_5);
-- (void)setEnd:(DOMNode *)refNode :(int)offset NS_DEPRECATED_MAC(10_4, 10_5);
-- (short)compareBoundaryPoints:(unsigned short)how :(DOMRange *)sourceRange NS_DEPRECATED_MAC(10_4, 10_5);
+- (void)setStart:(DOMNode *)refNode :(int)offset WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (void)setEnd:(DOMNode *)refNode :(int)offset WEBKIT_DEPRECATED_MAC(10_4, 10_5);
+- (short)compareBoundaryPoints:(unsigned short)how :(DOMRange *)sourceRange WEBKIT_DEPRECATED_MAC(10_4, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMRangeException.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMRangeException.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMRangeException.h	2018-03-01 21:44:01.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMRangeException.h	2018-05-24 18:48:23.000000000 -0700
@@ -28,9 +28,9 @@
 
 @class NSString;
 
-extern NSString * const DOMRangeException NS_AVAILABLE_MAC(10_4);
+extern NSString * const DOMRangeException WEBKIT_DEPRECATED_MAC(10_4, 10_14);
 
 enum DOMRangeExceptionCode {
     DOM_BAD_BOUNDARYPOINTS_ERR        = 1,
     DOM_INVALID_NODE_TYPE_ERR         = 2
-} NS_ENUM_AVAILABLE_MAC(10_4);
+} WEBKIT_ENUM_DEPRECATED_MAC(10_4, 10_14);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMRect.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMRect.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMRect.h	2018-03-01 21:44:01.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMRect.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class DOMCSSPrimitiveValue;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMRect : DOMObject
 @property (readonly, strong) DOMCSSPrimitiveValue *top;
 @property (readonly, strong) DOMCSSPrimitiveValue *right;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMStyleSheet.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMStyleSheet.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMStyleSheet.h	2018-03-01 21:44:01.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMStyleSheet.h	2018-05-24 18:48:23.000000000 -0700
@@ -29,7 +29,7 @@
 @class DOMStyleSheet;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMStyleSheet : DOMObject
 @property (readonly, copy) NSString *type;
 @property BOOL disabled;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMStyleSheetList.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMStyleSheetList.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMStyleSheetList.h	2018-03-01 21:44:01.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMStyleSheetList.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class DOMStyleSheet;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMStyleSheetList : DOMObject
 @property (readonly) unsigned length;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMText.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMText.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMText.h	2018-03-01 21:44:01.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMText.h	2018-05-24 18:48:23.000000000 -0700
@@ -28,10 +28,10 @@
 @class DOMText;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMText : DOMCharacterData
-@property (readonly, copy) NSString *wholeText NS_AVAILABLE_MAC(10_6);
+@property (readonly, copy) NSString *wholeText WEBKIT_AVAILABLE_MAC(10_6);
 
 - (DOMText *)splitText:(unsigned)offset;
-- (DOMText *)replaceWholeText:(NSString *)content NS_AVAILABLE_MAC(10_6);
+- (DOMText *)replaceWholeText:(NSString *)content WEBKIT_AVAILABLE_MAC(10_6);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMTreeWalker.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMTreeWalker.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMTreeWalker.h	2018-03-01 21:44:01.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMTreeWalker.h	2018-05-24 18:48:23.000000000 -0700
@@ -28,7 +28,7 @@
 @class DOMNode;
 @protocol DOMNodeFilter;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMTreeWalker : DOMObject
 @property (readonly, strong) DOMNode *root;
 @property (readonly) unsigned whatToShow;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMUIEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMUIEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMUIEvent.h	2018-03-01 21:44:01.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMUIEvent.h	2018-05-24 18:48:23.000000000 -0700
@@ -28,21 +28,21 @@
 @class DOMAbstractView;
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface DOMUIEvent : DOMEvent
 @property (readonly, strong) DOMAbstractView *view;
 @property (readonly) int detail;
-@property (readonly) int keyCode NS_AVAILABLE_MAC(10_5);
-@property (readonly) int charCode NS_AVAILABLE_MAC(10_5);
-@property (readonly) int layerX NS_DEPRECATED_MAC(10_5, 10_5);
-@property (readonly) int layerY NS_DEPRECATED_MAC(10_5, 10_5);
-@property (readonly) int pageX NS_AVAILABLE_MAC(10_5);
-@property (readonly) int pageY NS_AVAILABLE_MAC(10_5);
-@property (readonly) int which NS_AVAILABLE_MAC(10_5);
+@property (readonly) int keyCode WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) int charCode WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) int layerX WEBKIT_DEPRECATED_MAC(10_5, 10_5);
+@property (readonly) int layerY WEBKIT_DEPRECATED_MAC(10_5, 10_5);
+@property (readonly) int pageX WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) int pageY WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) int which WEBKIT_AVAILABLE_MAC(10_5);
 
-- (void)initUIEvent:(NSString *)type canBubble:(BOOL)canBubble cancelable:(BOOL)cancelable view:(DOMAbstractView *)view detail:(int)detail NS_AVAILABLE_MAC(10_5);
+- (void)initUIEvent:(NSString *)type canBubble:(BOOL)canBubble cancelable:(BOOL)cancelable view:(DOMAbstractView *)view detail:(int)detail WEBKIT_AVAILABLE_MAC(10_5);
 @end
 
 @interface DOMUIEvent (DOMUIEventDeprecated)
-- (void)initUIEvent:(NSString *)type :(BOOL)canBubble :(BOOL)cancelable :(DOMAbstractView *)view :(int)detail NS_DEPRECATED_MAC(10_4, 10_5);
+- (void)initUIEvent:(NSString *)type :(BOOL)canBubble :(BOOL)cancelable :(DOMAbstractView *)view :(int)detail WEBKIT_DEPRECATED_MAC(10_4, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMWheelEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMWheelEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMWheelEvent.h	2018-03-01 21:44:01.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMWheelEvent.h	2018-05-24 18:48:23.000000000 -0700
@@ -31,14 +31,14 @@
     DOM_DOM_DELTA_PIXEL = 0x00,
     DOM_DOM_DELTA_LINE = 0x01,
     DOM_DOM_DELTA_PAGE = 0x02
-} NS_ENUM_AVAILABLE_MAC(10_5);
+} WEBKIT_ENUM_DEPRECATED_MAC(10_5, 10_14);
 
-NS_CLASS_AVAILABLE_MAC(10_5)
+WEBKIT_CLASS_DEPRECATED_MAC(10_5, 10_14)
 @interface DOMWheelEvent : DOMMouseEvent
-@property (readonly) int wheelDeltaX NS_AVAILABLE_MAC(10_5);
-@property (readonly) int wheelDeltaY NS_AVAILABLE_MAC(10_5);
+@property (readonly) int wheelDeltaX WEBKIT_AVAILABLE_MAC(10_5);
+@property (readonly) int wheelDeltaY WEBKIT_AVAILABLE_MAC(10_5);
 @property (readonly) int wheelDelta;
 @property (readonly) BOOL isHorizontal;
 
-- (void)initWheelEvent:(int)wheelDeltaX wheelDeltaY:(int)wheelDeltaY view:(DOMAbstractView *)view screenX:(int)screenX screenY:(int)screenY clientX:(int)clientX clientY:(int)clientY ctrlKey:(BOOL)ctrlKey altKey:(BOOL)altKey shiftKey:(BOOL)shiftKey metaKey:(BOOL)metaKey NS_AVAILABLE_MAC(10_5);
+- (void)initWheelEvent:(int)wheelDeltaX wheelDeltaY:(int)wheelDeltaY view:(DOMAbstractView *)view screenX:(int)screenX screenY:(int)screenY clientX:(int)clientX clientY:(int)clientY ctrlKey:(BOOL)ctrlKey altKey:(BOOL)altKey shiftKey:(BOOL)shiftKey metaKey:(BOOL)metaKey WEBKIT_AVAILABLE_MAC(10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMXPathException.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMXPathException.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMXPathException.h	2018-03-01 21:44:01.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMXPathException.h	2018-05-24 18:48:23.000000000 -0700
@@ -28,9 +28,9 @@
 
 @class NSString;
 
-extern NSString * const DOMXPathException NS_AVAILABLE_MAC(10_4);
+extern NSString * const DOMXPathException WEBKIT_DEPRECATED_MAC(10_4, 10_14);
 
 enum DOMXPathExceptionCode {
     DOM_INVALID_EXPRESSION_ERR      = 51,
     DOM_TYPE_ERR                    = 52
-} NS_ENUM_AVAILABLE_MAC(10_4);
+} WEBKIT_ENUM_DEPRECATED_MAC(10_4, 10_14);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMXPathExpression.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMXPathExpression.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMXPathExpression.h	2018-03-01 21:44:01.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMXPathExpression.h	2018-05-24 18:48:23.000000000 -0700
@@ -28,11 +28,11 @@
 @class DOMNode;
 @class DOMXPathResult;
 
-NS_CLASS_AVAILABLE_MAC(10_5)
+WEBKIT_CLASS_DEPRECATED_MAC(10_5, 10_14)
 @interface DOMXPathExpression : DOMObject
-- (DOMXPathResult *)evaluate:(DOMNode *)contextNode type:(unsigned short)type inResult:(DOMXPathResult *)inResult NS_AVAILABLE_MAC(10_5);
+- (DOMXPathResult *)evaluate:(DOMNode *)contextNode type:(unsigned short)type inResult:(DOMXPathResult *)inResult WEBKIT_AVAILABLE_MAC(10_5);
 @end
 
 @interface DOMXPathExpression (DOMXPathExpressionDeprecated)
-- (DOMXPathResult *)evaluate:(DOMNode *)contextNode :(unsigned short)type :(DOMXPathResult *)inResult NS_DEPRECATED_MAC(10_5, 10_5);
+- (DOMXPathResult *)evaluate:(DOMNode *)contextNode :(unsigned short)type :(DOMXPathResult *)inResult WEBKIT_DEPRECATED_MAC(10_5, 10_5);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMXPathNSResolver.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMXPathNSResolver.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMXPathNSResolver.h	2018-03-01 21:44:01.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMXPathNSResolver.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,7 +27,7 @@
 
 @class NSString;
 
-NS_CLASS_AVAILABLE_MAC(10_5)
+WEBKIT_CLASS_DEPRECATED_MAC(10_5, 10_14)
 @protocol DOMXPathNSResolver <NSObject>
 - (NSString *)lookupNamespaceURI:(NSString *)prefix;
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMXPathResult.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMXPathResult.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMXPathResult.h	2018-03-01 21:44:01.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/DOMXPathResult.h	2018-05-24 18:48:23.000000000 -0700
@@ -39,9 +39,9 @@
     DOM_ORDERED_NODE_SNAPSHOT_TYPE = 7,
     DOM_ANY_UNORDERED_NODE_TYPE = 8,
     DOM_FIRST_ORDERED_NODE_TYPE = 9
-} NS_ENUM_AVAILABLE_MAC(10_5);
+} WEBKIT_ENUM_DEPRECATED_MAC(10_5, 10_14);
 
-NS_CLASS_AVAILABLE_MAC(10_5)
+WEBKIT_CLASS_DEPRECATED_MAC(10_5, 10_14)
 @interface DOMXPathResult : DOMObject
 @property (readonly) unsigned short resultType;
 @property (readonly) double numberValue;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKPreviewElementInfo.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKPreviewElementInfo.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKPreviewElementInfo.h	2018-03-01 21:44:02.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKPreviewElementInfo.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,6 +27,8 @@
 
 #if WK_API_ENABLED && TARGET_OS_IPHONE
 
+#import <Foundation/Foundation.h>
+
 NS_ASSUME_NONNULL_BEGIN
 
 WK_EXTERN API_AVAILABLE(ios(10.0))
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKSnapshotConfiguration.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKSnapshotConfiguration.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKSnapshotConfiguration.h	2018-03-01 21:44:02.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKSnapshotConfiguration.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,6 +27,7 @@
 
 #if WK_API_ENABLED
 
+#import <CoreGraphics/CGGeometry.h>
 #import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWindowFeaturesPrivate.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWindowFeaturesPrivate.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWindowFeaturesPrivate.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WKWindowFeaturesPrivate.h	1969-12-31 16:00:00.000000000 -0800
@@ -1,43 +0,0 @@
-/*
- * Copyright (C) 2017 Apple Inc. All rights reserved.
- *
- * Redistribution and use in source and binary forms, with or without
- * modification, are permitted provided that the following conditions
- * are met:
- * 1. Redistributions of source code must retain the above copyright
- *    notice, this list of conditions and the following disclaimer.
- * 2. Redistributions in binary form must reproduce the above copyright
- *    notice, this list of conditions and the following disclaimer in the
- *    documentation and/or other materials provided with the distribution.
- *
- * THIS SOFTWARE IS PROVIDED BY APPLE INC. AND ITS CONTRIBUTORS ``AS IS''
- * AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
- * THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
- * PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL APPLE INC. OR ITS CONTRIBUTORS
- * BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
- * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
- * SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
- * INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
- * CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
- * ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
- * THE POSSIBILITY OF SUCH DAMAGE.
- */
-
-#import <WebKit/WKWindowFeatures.h>
-
-#if WK_API_ENABLED
-
-NS_ASSUME_NONNULL_BEGIN
-
-@interface WKWindowFeatures (WKPrivate)
-
-@property (nullable, nonatomic, readonly) NSNumber *_locationBarVisibility API_AVAILABLE(macosx(10.13), ios(11.0));
-@property (nullable, nonatomic, readonly) NSNumber *_scrollbarsVisibility API_AVAILABLE(macosx(10.13), ios(11.0));
-@property (nullable, nonatomic, readonly) NSNumber *_fullscreenDisplay API_AVAILABLE(macosx(10.13), ios(11.0));
-@property (nullable, nonatomic, readonly) NSNumber *_dialogDisplay API_AVAILABLE(macosx(10.13), ios(11.0));
-
-@end
-
-NS_ASSUME_NONNULL_END
-
-#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebArchive.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebArchive.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebArchive.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebArchive.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,6 +27,7 @@
  */
 
 #import <Foundation/Foundation.h>
+#import <WebKit/WebKitAvailability.h>
 
 @class WebArchivePrivate;
 @class WebResource;
@@ -35,7 +36,7 @@
     @const WebArchivePboardType
     @abstract The pasteboard type constant used when adding or accessing a WebArchive on the pasteboard.
 */
-extern NSString *WebArchivePboardType;
+extern NSString *WebArchivePboardType WEBKIT_DEPRECATED_MAC(10_3, 10_14);
 
 /*!
     @class WebArchive
@@ -44,6 +45,7 @@
     This class can be used for saving standalone web pages, representing portions of a web page on the pasteboard, or any other
     application where one class is needed to represent rich web content. 
 */
+WEBKIT_CLASS_DEPRECATED_MAC(10_3, 10_14)
 @interface WebArchive : NSObject <NSCoding, NSCopying>
 {
 @package
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebBackForwardList.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebBackForwardList.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebBackForwardList.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebBackForwardList.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,6 +27,7 @@
  */
 
 #import <Foundation/Foundation.h>
+#import <WebKit/WebKitAvailability.h>
 
 @class WebHistoryItem;
 @class WebBackForwardListPrivate;
@@ -40,6 +41,7 @@
     navigation to happen in other layers of the stack;  they are only for maintaining this data
     structure.
 */
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface WebBackForwardList : NSObject {
 @package
     WebBackForwardListPrivate *_private;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebDataSource.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebDataSource.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebDataSource.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebDataSource.h	2018-05-24 18:48:23.000000000 -0700
@@ -44,6 +44,7 @@
     representation of the data.  WebDataSources manage a hierarchy of WebFrames.
     WebDataSources are typically related to a view by their containing WebFrame.
 */
+WEBKIT_CLASS_DEPRECATED_MAC(10_3, 10_14)
 @interface WebDataSource : NSObject
 {
 @package
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebDocument.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebDocument.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebDocument.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebDocument.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,6 +27,7 @@
  */
 
 #import <Foundation/Foundation.h>
+#import <WebKit/WebKitAvailability.h>
 
 #import <AppKit/AppKit.h>
 
@@ -37,6 +38,7 @@
     @protocol WebDocumentView
     @discussion Protocol implemented by the document view of WebFrameView
 */
+WEBKIT_DEPRECATED_MAC(10_3, 10_14)
 @protocol WebDocumentView <NSObject>
 
 /*!
@@ -88,6 +90,7 @@
     @protocol WebDocumentSearching
     @discussion Optional protocol for searching document view of WebFrameView. 
 */
+WEBKIT_DEPRECATED_MAC(10_3, 10_14)
 @protocol WebDocumentSearching <NSObject>
 /*!
     @method searchFor:direction:caseSensitive:wrap:
@@ -106,6 +109,7 @@
     @protocol WebDocumentText
     @discussion Optional protocol for supporting text operations.
 */
+WEBKIT_DEPRECATED_MAC(10_3, 10_14)
 @protocol WebDocumentText <NSObject>
 
 /*!
@@ -158,6 +162,7 @@
     @protocol WebDocumentRepresentation
     @discussion Protocol implemented by the document representation of a data source.
 */
+WEBKIT_DEPRECATED_MAC(10_3, 10_14)
 @protocol WebDocumentRepresentation <NSObject>
 /*!
     @method setDataSource:
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebDownload.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebDownload.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebDownload.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebDownload.h	2018-05-24 18:48:23.000000000 -0700
@@ -26,6 +26,9 @@
  * THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
  */
 
+#import <Foundation/Foundation.h>
+#import <WebKit/WebKitAvailability.h>
+
 #ifndef WebDownload_h
 #define WebDownload_h
 
@@ -43,8 +46,7 @@
     panel, as either a sheet or window. It provides no extra methods,
     but does have one additional delegate method.
 */
-
-
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface WebDownload : NSURLDownload
 {
 @package
@@ -58,6 +60,7 @@
     @discussion The WebDownloadDelegate delegate has one extra method used to choose
     the right window when automatically prompting with a sheet.
 */
+WEBKIT_DEPRECATED_MAC(10_4, 10_14)
 @protocol WebDownloadDelegate <NSURLDownloadDelegate>
 
 @optional
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebEditingDelegate.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebEditingDelegate.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebEditingDelegate.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebEditingDelegate.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,6 +27,7 @@
  */
 
 #import <Foundation/Foundation.h>
+#import <WebKit/WebKitAvailability.h>
 
 #import <AppKit/AppKit.h>
 
@@ -39,8 +40,9 @@
     WebViewInsertActionTyped,
     WebViewInsertActionPasted,
     WebViewInsertActionDropped,
-};
+} WEBKIT_ENUM_DEPRECATED_MAC(10_3, 10_14);
 
+WEBKIT_DEPRECATED_MAC(10_3, 10_14)
 @protocol WebEditingDelegate <NSObject>
 
 @optional
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebFrame.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebFrame.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebFrame.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebFrame.h	2018-05-24 18:48:23.000000000 -0700
@@ -28,6 +28,7 @@
 
 #import <Foundation/Foundation.h>
 #import <JavaScriptCore/JSBase.h>
+#import <WebKit/WebKitAvailability.h>
 
 @class DOMDocument;
 @class DOMHTMLElement;
@@ -45,6 +46,7 @@
     @discussion Every web page is represented by at least one WebFrame.  A WebFrame
     has a WebFrameView and a WebDataSource.
 */
+WEBKIT_CLASS_DEPRECATED_MAC(10_3, 10_14)
 @interface WebFrame : NSObject
 {
 @package
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebFrameLoadDelegate.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebFrameLoadDelegate.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebFrameLoadDelegate.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebFrameLoadDelegate.h	2018-05-24 18:48:23.000000000 -0700
@@ -48,6 +48,7 @@
     Once at least one byte is received, the data source is considered "committed". This is done
     so the contents of the frame will not be lost if the new data source fails to successfully load.
 */
+WEBKIT_DEPRECATED_MAC(10_3, 10_14)
 @protocol WebFrameLoadDelegate <NSObject>
 
 @optional
@@ -201,7 +202,7 @@
     @discussion This method is deprecated. Consider using webView:didClearWindowObject:forFrame:
     instead.
 */
-- (void)webView:(WebView *)webView windowScriptObjectAvailable:(WebScriptObject *)windowScriptObject NS_DEPRECATED_MAC(10_4, 10_5);
+- (void)webView:(WebView *)webView windowScriptObjectAvailable:(WebScriptObject *)windowScriptObject WEBKIT_DEPRECATED_MAC(10_4, 10_5);
 
 #if JSC_OBJC_API_ENABLED
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebFrameView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebFrameView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebFrameView.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebFrameView.h	2018-05-24 18:48:23.000000000 -0700
@@ -27,6 +27,7 @@
  */
 
 #import <Foundation/Foundation.h>
+#import <WebKit/WebKitAvailability.h>
 
 #import <AppKit/AppKit.h>
 
@@ -39,6 +40,7 @@
 /*!
     @class WebFrameView
 */
+WEBKIT_CLASS_DEPRECATED_MAC(10_3, 10_14)
 @interface WebFrameView : NSView
 {
 @package
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebHistory.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebHistory.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebHistory.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebHistory.h	2018-05-24 18:48:24.000000000 -0700
@@ -27,8 +27,7 @@
  */
 
 #import <Foundation/Foundation.h>
-
-#pragma GCC system_header
+#import <WebKit/WebKitAvailability.h>
 
 @class NSError;
 
@@ -46,19 +45,20 @@
     @constant WebHistoryAllItemsRemovedNotification Posted from removeAllItems
     @constant WebHistoryLoadedNotification Posted from loadFromURL:error:.
 */
-extern NSString *WebHistoryItemsAddedNotification;
-extern NSString *WebHistoryItemsRemovedNotification;
-extern NSString *WebHistoryAllItemsRemovedNotification;
-extern NSString *WebHistoryLoadedNotification;
-extern NSString *WebHistorySavedNotification;
+extern NSString *WebHistoryItemsAddedNotification WEBKIT_DEPRECATED_MAC(10_3, 10_14);
+extern NSString *WebHistoryItemsRemovedNotification WEBKIT_DEPRECATED_MAC(10_3, 10_14);
+extern NSString *WebHistoryAllItemsRemovedNotification WEBKIT_DEPRECATED_MAC(10_3, 10_14);
+extern NSString *WebHistoryLoadedNotification WEBKIT_DEPRECATED_MAC(10_3, 10_14);
+extern NSString *WebHistorySavedNotification WEBKIT_DEPRECATED_MAC(10_3, 10_14);
 
-extern NSString *WebHistoryItemsKey;
+extern NSString *WebHistoryItemsKey WEBKIT_DEPRECATED_MAC(10_3, 10_14);
 
 /*!
     @class WebHistory
     @discussion WebHistory is used to track pages that have been loaded
     by WebKit.
 */
+WEBKIT_CLASS_DEPRECATED_MAC(10_3, 10_14)
 @interface WebHistory : NSObject {
 @package
     WebHistoryPrivate *_historyPrivate;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebHistoryItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebHistoryItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebHistoryItem.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebHistoryItem.h	2018-05-24 18:48:24.000000000 -0700
@@ -27,6 +27,7 @@
  */
 
 #import <Foundation/Foundation.h>
+#import <WebKit/WebKitAvailability.h>
 
 #import <AppKit/AppKit.h>
 
@@ -39,7 +40,7 @@
     either the item's title, alternate title, url strings, or last visited interval
     changes.  The userInfo will be nil.
 */
-extern NSString *WebHistoryItemChangedNotification;
+extern NSString *WebHistoryItemChangedNotification WEBKIT_DEPRECATED_MAC(10_3, 10_14);
 
 /*!
     @class WebHistoryItem
@@ -48,6 +49,7 @@
     pages visited.  With the exception of the displayTitle, the properties of 
     WebHistoryItems are set by WebKit.  WebHistoryItems are normally never created directly.
 */
+WEBKIT_CLASS_DEPRECATED_MAC(10_3, 10_14)
 @interface WebHistoryItem : NSObject <NSCopying>
 {
 @package
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebKitAvailability.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebKitAvailability.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebKitAvailability.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebKitAvailability.h	2018-05-24 18:48:24.000000000 -0700
@@ -28,22 +28,24 @@
 
 #import <TargetConditionals.h>
 
-#import <Foundation/Foundation.h>
+#include <Foundation/NSObjCRuntime.h>
 
 #define WEBKIT_AVAILABLE_MAC(introduced) NS_AVAILABLE_MAC(introduced)
 #define WEBKIT_CLASS_AVAILABLE_MAC(introduced) NS_CLASS_AVAILABLE_MAC(introduced)
 #define WEBKIT_ENUM_AVAILABLE_MAC(introduced) NS_ENUM_AVAILABLE_MAC(introduced)
-#define WEBKIT_DEPRECATED_MAC(introduced, deprecated) NS_DEPRECATED_MAC(introduced, deprecated)
 
-#ifndef AVAILABLE_MAC_OS_X_VERSION_10_0_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_0
-#define AVAILABLE_MAC_OS_X_VERSION_10_0_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_0 DEPRECATED_IN_MAC_OS_X_VERSION_10_0_AND_LATER
-#define AVAILABLE_MAC_OS_X_VERSION_10_1_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_1 DEPRECATED_IN_MAC_OS_X_VERSION_10_1_AND_LATER
-#define AVAILABLE_MAC_OS_X_VERSION_10_2_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_2 DEPRECATED_IN_MAC_OS_X_VERSION_10_2_AND_LATER
-#define AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_3 DEPRECATED_IN_MAC_OS_X_VERSION_10_3_AND_LATER
-#define AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_4 DEPRECATED_IN_MAC_OS_X_VERSION_10_4_AND_LATER
-#define AVAILABLE_MAC_OS_X_VERSION_10_5_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_5 DEPRECATED_IN_MAC_OS_X_VERSION_10_5_AND_LATER
-#define AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_6 DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER
-#define AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_7 DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER
-#endif
+#if !defined(DISABLE_LEGACY_WEBKIT_DEPRECATIONS) && !defined(BUILDING_WEBKIT)
+
+#define WEBKIT_DEPRECATED_MAC(introduced, deprecated, ...) NS_DEPRECATED_MAC(introduced, deprecated, __VA_ARGS__)
+#define WEBKIT_CLASS_DEPRECATED_MAC(introduced, deprecated, ...) NS_CLASS_DEPRECATED_MAC(introduced, deprecated, __VA_ARGS__)
+#define WEBKIT_ENUM_DEPRECATED_MAC(introduced, deprecated, ...) NS_ENUM_DEPRECATED_MAC(introduced, deprecated, __VA_ARGS__)
+
+#else
+
+#define WEBKIT_DEPRECATED_MAC(introduced, deprecated, ...) NS_AVAILABLE_MAC(introduced)
+#define WEBKIT_CLASS_DEPRECATED_MAC(introduced, deprecated, ...) NS_CLASS_AVAILABLE_MAC(introduced)
+#define WEBKIT_ENUM_DEPRECATED_MAC(introduced, deprecated, ...) NS_ENUM_AVAILABLE_MAC(introduced)
+
+#endif /* !defined(BUILDING_WEBKIT) && !defined(DISABLE_LEGACY_WEBKIT_DEPRECATIONS) */
 
 #endif /* WebKit_WebKitAvailability_h */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebKitErrors.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebKitErrors.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebKitErrors.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebKitErrors.h	2018-05-24 18:48:24.000000000 -0700
@@ -26,13 +26,15 @@
  * THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
  */
 
+#import <WebKit/WebKitAvailability.h>
+
 @class NSString;
 
-extern NSString *WebKitErrorDomain;
+extern NSString *WebKitErrorDomain WEBKIT_DEPRECATED_MAC(10_3, 10_14);
 
-extern NSString * const WebKitErrorMIMETypeKey;
-extern NSString * const WebKitErrorPlugInNameKey;
-extern NSString * const WebKitErrorPlugInPageURLStringKey;
+extern NSString * const WebKitErrorMIMETypeKey WEBKIT_DEPRECATED_MAC(10_3, 10_14);
+extern NSString * const WebKitErrorPlugInNameKey WEBKIT_DEPRECATED_MAC(10_3, 10_14);
+extern NSString * const WebKitErrorPlugInPageURLStringKey WEBKIT_DEPRECATED_MAC(10_3, 10_14);
 
 /*!
     @enum
@@ -45,7 +47,7 @@
     WebKitErrorCannotShowMIMEType =                             100,
     WebKitErrorCannotShowURL =                                  101,
     WebKitErrorFrameLoadInterruptedByPolicyChange =             102,
-};
+} WEBKIT_ENUM_DEPRECATED_MAC(10_3, 10_14);
 
 /*!
     @enum
@@ -60,4 +62,4 @@
     WebKitErrorCannotLoadPlugIn =                               201,
     WebKitErrorJavaUnavailable =                                202,
     WebKitErrorBlockedPlugInVersion =                           203,
-};
+} WEBKIT_ENUM_DEPRECATED_MAC(10_3, 10_14);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebPlugin.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebPlugin.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebPlugin.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebPlugin.h	2018-05-24 18:48:24.000000000 -0700
@@ -102,7 +102,7 @@
     @discussion This method is only sent to the plug-in if the
     WebPlugInShouldLoadMainResourceKey argument passed to the plug-in was NO.
 */
-- (void)webPlugInMainResourceDidReceiveResponse:(NSURLResponse *)response NS_AVAILABLE_MAC(10_6);
+- (void)webPlugInMainResourceDidReceiveResponse:(NSURLResponse *)response WEBKIT_AVAILABLE_MAC(10_6);
 
 /*!
     @method webPlugInMainResourceDidReceiveData:
@@ -111,7 +111,7 @@
     @discussion This method is only sent to the plug-in if the
     WebPlugInShouldLoadMainResourceKey argument passed to the plug-in was NO.
 */
-- (void)webPlugInMainResourceDidReceiveData:(NSData *)data NS_AVAILABLE_MAC(10_6);
+- (void)webPlugInMainResourceDidReceiveData:(NSData *)data WEBKIT_AVAILABLE_MAC(10_6);
 
 /*!
     @method webPlugInMainResourceDidFailWithError:
@@ -120,7 +120,7 @@
     @discussion This method is only sent to the plug-in if the
     WebPlugInShouldLoadMainResourceKey argument passed to the plug-in was NO.
 */
-- (void)webPlugInMainResourceDidFailWithError:(NSError *)error NS_AVAILABLE_MAC(10_6);
+- (void)webPlugInMainResourceDidFailWithError:(NSError *)error WEBKIT_AVAILABLE_MAC(10_6);
 
 /*!
     @method webPlugInMainResourceDidFinishLoading
@@ -129,6 +129,6 @@
     @discussion This method is only sent to the plug-in if the
     WebPlugInShouldLoadMainResourceKey argument passed to the plug-in was NO.
 */
-- (void)webPlugInMainResourceDidFinishLoading NS_AVAILABLE_MAC(10_6);
+- (void)webPlugInMainResourceDidFinishLoading WEBKIT_AVAILABLE_MAC(10_6);
 
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebPluginViewFactory.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebPluginViewFactory.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebPluginViewFactory.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebPluginViewFactory.h	2018-05-24 18:48:24.000000000 -0700
@@ -35,7 +35,7 @@
     @constant WebPlugInBaseURLKey REQUIRED. The base URL of the document containing
     the plug-in's view.
 */
-extern NSString *WebPlugInBaseURLKey;
+extern NSString *WebPlugInBaseURLKey WEBKIT_DEPRECATED_MAC(10_3, 10_14);
 
 /*!
     @constant WebPlugInAttributesKey REQUIRED. The dictionary containing the names
@@ -45,7 +45,7 @@
     the attributes of an element take precedence over any PARAMs.  All of the keys
     and values in this NSDictionary must be NSStrings.
 */
-extern NSString *WebPlugInAttributesKey;
+extern NSString *WebPlugInAttributesKey WEBKIT_DEPRECATED_MAC(10_3, 10_14);
 
 /*!
     @constant WebPlugInContainer OPTIONAL. An object that conforms to the
@@ -53,13 +53,13 @@
     callbacks from the plug-in to the app. if this argument is nil, no callbacks will
     occur.
 */
-extern NSString *WebPlugInContainerKey;
+extern NSString *WebPlugInContainerKey WEBKIT_DEPRECATED_MAC(10_3, 10_14);
 
 /*!
     @constant WebPlugInContainingElementKey The DOMElement that was used to specify
     the plug-in.  May be nil.
 */
-extern NSString *WebPlugInContainingElementKey;
+extern NSString *WebPlugInContainingElementKey WEBKIT_DEPRECATED_MAC(10_3, 10_14);
 
 /*!
  @constant WebPlugInShouldLoadMainResourceKey REQUIRED. NSNumber (BOOL) indicating whether the plug-in should load its
@@ -68,7 +68,7 @@
  For compatibility with older versions of WebKit, the plug-in should assume that the value for
  WebPlugInShouldLoadMainResourceKey is NO if it is absent from the arguments dictionary.
  */
-extern NSString *WebPlugInShouldLoadMainResourceKey NS_AVAILABLE_MAC(10_6);
+extern NSString *WebPlugInShouldLoadMainResourceKey WEBKIT_DEPRECATED_MAC(10_6, 10_14);
 
 /*!
     @protocol WebPlugInViewFactory
@@ -76,6 +76,7 @@
     The principal class of the plug-in bundle must implement this protocol.
 */
 
+WEBKIT_DEPRECATED_MAC(10_3, 10_14)
 @protocol WebPlugInViewFactory <NSObject>
 
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebPolicyDelegate.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebPolicyDelegate.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebPolicyDelegate.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebPolicyDelegate.h	2018-05-24 18:48:24.000000000 -0700
@@ -27,6 +27,7 @@
  */
 
 #import <Foundation/Foundation.h>
+#import <WebKit/WebKitAvailability.h>
 
 #import <AppKit/AppKit.h>
 
@@ -55,13 +56,13 @@
     WebNavigationTypeReload,
     WebNavigationTypeFormResubmitted,
     WebNavigationTypeOther
-};
+} WEBKIT_ENUM_DEPRECATED_MAC(10_3, 10_14);
 
-extern NSString *WebActionNavigationTypeKey; // NSNumber (WebNavigationType)
-extern NSString *WebActionElementKey; // NSDictionary of element info
-extern NSString *WebActionButtonKey; // NSNumber (0 for left button, 1 for middle button, 2 for right button)
-extern NSString *WebActionModifierFlagsKey; // NSNumber (unsigned)
-extern NSString *WebActionOriginalURLKey; // NSURL
+extern NSString *WebActionNavigationTypeKey WEBKIT_DEPRECATED_MAC(10_3, 10_14); // NSNumber (WebNavigationType)
+extern NSString *WebActionElementKey WEBKIT_DEPRECATED_MAC(10_3, 10_14); // NSDictionary of element info
+extern NSString *WebActionButtonKey WEBKIT_DEPRECATED_MAC(10_3, 10_14); // NSNumber (0 for left button, 1 for middle button, 2 for right button)
+extern NSString *WebActionModifierFlagsKey WEBKIT_DEPRECATED_MAC(10_3, 10_14); // NSNumber (unsigned)
+extern NSString *WebActionOriginalURLKey WEBKIT_DEPRECATED_MAC(10_3, 10_14); // NSURL
 
 /*!
     @protocol WebPolicyDecisionListener
@@ -71,6 +72,7 @@
     with a sheet, for example.
 */
 
+WEBKIT_DEPRECATED_MAC(10_3, 10_14)
 @protocol WebPolicyDecisionListener <NSObject>
 
 /*!
@@ -135,6 +137,7 @@
     documents come in one navigation, with each replacing the last. In
     this case, conent policy will be checked for each one.
 */
+WEBKIT_DEPRECATED_MAC(10_3, 10_14)
 @protocol WebPolicyDelegate <NSObject>
 
 @optional
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebPreferences.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebPreferences.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebPreferences.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebPreferences.h	2018-05-24 18:48:24.000000000 -0700
@@ -27,6 +27,7 @@
  */
 
 #import <Foundation/Foundation.h>
+#import <WebKit/WebKitAvailability.h>
 
 /*!
 @enum WebCacheModel
@@ -61,15 +62,16 @@
     WebCacheModelDocumentViewer = 0,
     WebCacheModelDocumentBrowser = 1,
     WebCacheModelPrimaryWebBrowser = 2
-};
+} WEBKIT_ENUM_DEPRECATED_MAC(10_5, 10_14);
 
 typedef struct WebPreferencesPrivate WebPreferencesPrivate;
 
-extern NSString *WebPreferencesChangedNotification;
+extern NSString *WebPreferencesChangedNotification WEBKIT_DEPRECATED_MAC(10_3, 10_14);
 
 /*!
     @class WebPreferences
 */
+WEBKIT_CLASS_DEPRECATED_MAC(10_3, 10_14)
 @interface WebPreferences: NSObject <NSCoding>
 {
 @package
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebResourceLoadDelegate.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebResourceLoadDelegate.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebResourceLoadDelegate.h	2018-03-01 21:44:03.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebResourceLoadDelegate.h	2018-05-24 18:48:24.000000000 -0700
@@ -27,6 +27,7 @@
  */
 
 #import <Foundation/NSObjCRuntime.h>
+#import <WebKit/WebKitAvailability.h>
 
 @class WebView;
 @class WebDataSource;
@@ -48,6 +49,7 @@
     resource.  For example, a single resource may generate multiple 
     resource:willSendRequest:redirectResponse:fromDataSource: messages as it's URL is redirected.
 */
+WEBKIT_DEPRECATED_MAC(10_3, 10_14)
 @protocol WebResourceLoadDelegate <NSObject>
 
 @optional
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebScriptObject.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebScriptObject.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebScriptObject.h	2018-03-01 21:44:04.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebScriptObject.h	2018-05-24 18:48:24.000000000 -0700
@@ -122,7 +122,7 @@
     @result Returns the name to be used to represent the specified selector in the
     scripting environment.
 */
-+ (NSString *)webScriptNameForSelector:(SEL)selector NS_AVAILABLE_MAC(10_4);
++ (NSString *)webScriptNameForSelector:(SEL)selector WEBKIT_AVAILABLE_MAC(10_4);
 
 /*!
     @method isSelectorExcludedFromWebScript:
@@ -132,7 +132,7 @@
     If this method is not implemented on the class no selectors will be exported.
     @result Returns YES to hide the selector, NO to export the selector.
 */
-+ (BOOL)isSelectorExcludedFromWebScript:(SEL)selector NS_AVAILABLE_MAC(10_4);
++ (BOOL)isSelectorExcludedFromWebScript:(SEL)selector WEBKIT_AVAILABLE_MAC(10_4);
 
 /*!
     @method webScriptNameForKey:
@@ -143,7 +143,7 @@
     @result Returns the name to be used to represent the specified property in the
     scripting environment.
 */
-+ (NSString *)webScriptNameForKey:(const char *)name NS_AVAILABLE_MAC(10_4);
++ (NSString *)webScriptNameForKey:(const char *)name WEBKIT_AVAILABLE_MAC(10_4);
 
 /*!
     @method isKeyExcludedFromWebScript:
@@ -153,7 +153,7 @@
     Return YES to prevent the property from being exported to the script environment.
     @result Returns YES to hide the property, NO to export the property.
 */
-+ (BOOL)isKeyExcludedFromWebScript:(const char *)name NS_AVAILABLE_MAC(10_4);
++ (BOOL)isKeyExcludedFromWebScript:(const char *)name WEBKIT_AVAILABLE_MAC(10_4);
 
 /*!
     @method invokeUndefinedMethodFromWebScript:withArguments:
@@ -164,7 +164,7 @@
     @result The return value of the invocation. The value will be converted as appropriate
     for the script environment.
 */
-- (id)invokeUndefinedMethodFromWebScript:(NSString *)name withArguments:(NSArray *)arguments NS_AVAILABLE_MAC(10_4);
+- (id)invokeUndefinedMethodFromWebScript:(NSString *)name withArguments:(NSArray *)arguments WEBKIT_AVAILABLE_MAC(10_4);
 
 /*!
     @method invokeDefaultMethodWithArguments:
@@ -174,7 +174,7 @@
     @result The return value of the call. The value will be converted as appropriate
     for the script environment.
 */
-- (id)invokeDefaultMethodWithArguments:(NSArray *)arguments NS_AVAILABLE_MAC(10_4);
+- (id)invokeDefaultMethodWithArguments:(NSArray *)arguments WEBKIT_AVAILABLE_MAC(10_4);
 
 /*!
     @method finalizeForWebScript
@@ -183,7 +183,7 @@
     Subsequently, any references to WebScriptObjects made by the exposed object will
     be invalid and have undefined consequences.
 */
-- (void)finalizeForWebScript NS_AVAILABLE_MAC(10_4);
+- (void)finalizeForWebScript WEBKIT_AVAILABLE_MAC(10_4);
 
 @end
 
@@ -218,7 +218,7 @@
         - (id)webScriptValueAtIndex:(unsigned)index;
         - (void)setWebScriptValueAtIndex:(unsigned)index value:(id)value;
 */
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface WebScriptObject : NSObject
 {
     WebScriptObjectPrivate *_private;
@@ -237,7 +237,7 @@
     @discussion Use this method to bridge between the WebScriptObject and 
     JavaScriptCore APIs.
 */
-- (JSObjectRef)JSObject NS_AVAILABLE_MAC(10_5);
+- (JSObjectRef)JSObject WEBKIT_AVAILABLE_MAC(10_5);
 
 /*!
     @method callWebScriptMethod:withArguments:
@@ -319,7 +319,7 @@
 /*!
     @class WebUndefined
 */
-NS_CLASS_AVAILABLE_MAC(10_4)
+WEBKIT_CLASS_DEPRECATED_MAC(10_4, 10_14)
 @interface WebUndefined : NSObject <NSCoding, NSCopying>
 
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebUIDelegate.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebUIDelegate.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebUIDelegate.h	2018-03-01 21:44:04.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebUIDelegate.h	2018-05-24 18:48:24.000000000 -0700
@@ -72,7 +72,7 @@
     WebMenuItemPDFContinuous,
     WebMenuItemPDFNextPage,
     WebMenuItemPDFPreviousPage,
-};
+} WEBKIT_ENUM_DEPRECATED_MAC(10_3, 10_14);
 
 /*!
     @enum WebDragDestinationAction
@@ -89,7 +89,7 @@
     WebDragDestinationActionEdit    = 2,
     WebDragDestinationActionLoad    = 4,
     WebDragDestinationActionAny     = UINT_MAX
-};
+} WEBKIT_ENUM_DEPRECATED_MAC(10_3, 10_14);
 
 /*!
     @enum WebDragSourceAction
@@ -108,13 +108,14 @@
     WebDragSourceActionLink         = 4,
     WebDragSourceActionSelection    = 8,
     WebDragSourceActionAny          = UINT_MAX
-};
+} WEBKIT_ENUM_DEPRECATED_MAC(10_3, 10_14);
 
 /*!
     @protocol WebOpenPanelResultListener
     @discussion This protocol is used to call back with the results of
     the file open panel requested by runOpenPanelForFileButtonWithResultListener:
 */
+WEBKIT_DEPRECATED_MAC(10_3, 10_14)
 @protocol WebOpenPanelResultListener <NSObject>
 
 /*!
@@ -129,7 +130,7 @@
     @abstract Call this method to return an array of filenames from the file open panel.
     @param fileNames an array of paths of selected files
 */
-- (void)chooseFilenames:(NSArray *)fileNames NS_AVAILABLE_MAC(10_6);
+- (void)chooseFilenames:(NSArray *)fileNames WEBKIT_AVAILABLE_MAC(10_6);
 
 /*!
     @method cancel
@@ -150,6 +151,7 @@
     other aspects of web pages. These methods are used to open new
     windows and control aspects of existing windows.
 */
+WEBKIT_DEPRECATED_MAC(10_3, 10_14)
 @protocol WebUIDelegate <NSObject>
 
 @optional
@@ -418,7 +420,7 @@
     @discussion This method is passed a callback object instead of giving a return
     value so that it can be handled with a sheet.
 */
-- (void)webView:(WebView *)sender runOpenPanelForFileButtonWithResultListener:(id<WebOpenPanelResultListener>)resultListener allowMultipleFiles:(BOOL)allowMultipleFiles NS_AVAILABLE_MAC(10_6);
+- (void)webView:(WebView *)sender runOpenPanelForFileButtonWithResultListener:(id<WebOpenPanelResultListener>)resultListener allowMultipleFiles:(BOOL)allowMultipleFiles WEBKIT_AVAILABLE_MAC(10_6);
 
 /*!
     @method webView:mouseDidMoveOverElement:modifierFlags:
@@ -561,12 +563,12 @@
 
 // The following delegate methods are deprecated in favor of the ones above that specify
 // the WebFrame whose JavaScript initiated this call.
-- (void)webView:(WebView *)sender runJavaScriptAlertPanelWithMessage:(NSString *)message NS_DEPRECATED_MAC(10_3, 10_5);
-- (BOOL)webView:(WebView *)sender runJavaScriptConfirmPanelWithMessage:(NSString *)message NS_DEPRECATED_MAC(10_3, 10_5);
-- (NSString *)webView:(WebView *)sender runJavaScriptTextInputPanelWithPrompt:(NSString *)prompt defaultText:(NSString *)defaultText NS_DEPRECATED_MAC(10_3, 10_5);
+- (void)webView:(WebView *)sender runJavaScriptAlertPanelWithMessage:(NSString *)message WEBKIT_DEPRECATED_MAC(10_3, 10_5);
+- (BOOL)webView:(WebView *)sender runJavaScriptConfirmPanelWithMessage:(NSString *)message WEBKIT_DEPRECATED_MAC(10_3, 10_5);
+- (NSString *)webView:(WebView *)sender runJavaScriptTextInputPanelWithPrompt:(NSString *)prompt defaultText:(NSString *)defaultText WEBKIT_DEPRECATED_MAC(10_3, 10_5);
 
 // The following delegate methods are deprecated. Content rect calculations are now done automatically.
-- (void)webView:(WebView *)sender setContentRect:(NSRect)frame NS_DEPRECATED_MAC(10_3, 10_5);
-- (NSRect)webViewContentRect:(WebView *)sender NS_DEPRECATED_MAC(10_3, 10_5);
+- (void)webView:(WebView *)sender setContentRect:(NSRect)frame WEBKIT_DEPRECATED_MAC(10_3, 10_5);
+- (NSRect)webViewContentRect:(WebView *)sender WEBKIT_DEPRECATED_MAC(10_3, 10_5);
 
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebView.h	2018-03-01 21:44:04.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/WebView.h	2018-05-24 18:48:24.000000000 -0700
@@ -27,6 +27,7 @@
  */
 
 #import <Foundation/Foundation.h>
+#import <WebKit/WebKitAvailability.h>
 
 #import <AppKit/AppKit.h>
 
@@ -54,17 +55,17 @@
 @protocol WebUIDelegate;
 
 // Element dictionary keys
-extern NSString *WebElementDOMNodeKey;          // DOMNode of the element
-extern NSString *WebElementFrameKey;            // WebFrame of the element
-extern NSString *WebElementImageAltStringKey;   // NSString of the ALT attribute of the image element
-extern NSString *WebElementImageKey;            // NSImage of the image element
-extern NSString *WebElementImageRectKey;        // NSValue of an NSRect, the rect of the image element
-extern NSString *WebElementImageURLKey;         // NSURL of the image element
-extern NSString *WebElementIsSelectedKey;       // NSNumber of BOOL indicating whether the element is selected or not 
-extern NSString *WebElementLinkURLKey;          // NSURL of the link if the element is within an anchor
-extern NSString *WebElementLinkTargetFrameKey;  // WebFrame of the target of the anchor
-extern NSString *WebElementLinkTitleKey;        // NSString of the title of the anchor
-extern NSString *WebElementLinkLabelKey;        // NSString of the text within the anchor
+extern NSString *WebElementDOMNodeKey WEBKIT_DEPRECATED_MAC(10_3, 10_14); // DOMNode of the element
+extern NSString *WebElementFrameKey WEBKIT_DEPRECATED_MAC(10_3, 10_14); // WebFrame of the element
+extern NSString *WebElementImageAltStringKey WEBKIT_DEPRECATED_MAC(10_3, 10_14); // NSString of the ALT attribute of the image element
+extern NSString *WebElementImageKey WEBKIT_DEPRECATED_MAC(10_3, 10_14); // NSImage of the image element
+extern NSString *WebElementImageRectKey WEBKIT_DEPRECATED_MAC(10_3, 10_14); // NSValue of an NSRect, the rect of the image element
+extern NSString *WebElementImageURLKey WEBKIT_DEPRECATED_MAC(10_3, 10_14); // NSURL of the image element
+extern NSString *WebElementIsSelectedKey WEBKIT_DEPRECATED_MAC(10_3, 10_14); // NSNumber of BOOL indicating whether the element is selected or not
+extern NSString *WebElementLinkURLKey WEBKIT_DEPRECATED_MAC(10_3, 10_14); // NSURL of the link if the element is within an anchor
+extern NSString *WebElementLinkTargetFrameKey WEBKIT_DEPRECATED_MAC(10_3, 10_14); // WebFrame of the target of the anchor
+extern NSString *WebElementLinkTitleKey WEBKIT_DEPRECATED_MAC(10_3, 10_14); // NSString of the title of the anchor
+extern NSString *WebElementLinkLabelKey WEBKIT_DEPRECATED_MAC(10_3, 10_14); // NSString of the text within the anchor
 
 /*
     @discussion Notifications sent by WebView to mark the progress of loads.
@@ -76,9 +77,9 @@
     @constant WebViewProgressFinishedNotification Posted when the load for a WebView has finished.
     The userInfo will be nil.
 */
-extern NSString *WebViewProgressStartedNotification;
-extern NSString *WebViewProgressEstimateChangedNotification;
-extern NSString *WebViewProgressFinishedNotification;
+extern NSString *WebViewProgressStartedNotification WEBKIT_DEPRECATED_MAC(10_3, 10_14);
+extern NSString *WebViewProgressEstimateChangedNotification WEBKIT_DEPRECATED_MAC(10_3, 10_14);
+extern NSString *WebViewProgressFinishedNotification WEBKIT_DEPRECATED_MAC(10_3, 10_14);
 
 /*!
     @class WebView
@@ -114,6 +115,7 @@
     WebView's WebPolicyDelegate can make determinations about how
     content should be handled, based on the resource's URL and MIME type.
 */
+WEBKIT_CLASS_DEPRECATED_MAC(10_3, 10_14, "No longer supported; please adopt WKWebView.")
 @interface WebView : NSView
 {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/npapi.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/npapi.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/WebKit.framework/Headers/npapi.h	2018-03-01 21:44:04.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/WebKit.framework/Headers/npapi.h	2018-05-24 18:48:24.000000000 -0700
@@ -284,7 +284,7 @@
   NPDrawingModelQuickDraw = 0,
 #endif
   NPDrawingModelCoreGraphics = 1,
-  NPDrawingModelOpenGL = 2,
+  NPDrawingModelOpenGL = 2, // Note: This is not supported.
   NPDrawingModelCoreAnimation = 3
 } NPDrawingModel;
 
@@ -583,21 +583,6 @@
 #endif
 } NP_CGContext;
 
-/*
- * NP_GLContext is the type of the NPWindow's 'window' when the plugin specifies NPDrawingModelOpenGL as its
- * drawing model.
- */
-
-typedef struct NP_GLContext
-{
-  CGLContextObj context;
-#ifdef NP_NO_CARBON
-  NPNSWindow *window;
-#else
-  void *window; /* Can be either an NSWindow or a WindowRef depending on the event model */
-#endif
-} NP_GLContext;
-
 typedef enum {
   NPCocoaEventDrawRect = 1,
   NPCocoaEventMouseDown,

```