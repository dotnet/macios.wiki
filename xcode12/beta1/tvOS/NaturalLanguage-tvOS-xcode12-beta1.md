# NaturalLanguage.framework
https://github.com/xamarin/xamarin-macios/pull/9133

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLEmbedding.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLEmbedding.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLEmbedding.h	2020-03-06 13:47:45.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLEmbedding.h	2020-06-18 10:46:36.000000000 -0400
@@ -1,5 +1,5 @@
 /*    NLEmbedding.h
-      Copyright (c) 2018-2019, Apple Inc. All rights reserved.
+      Copyright (c) 2018-2020, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/Foundation.h>
@@ -22,6 +22,9 @@
 + (nullable NLEmbedding *)wordEmbeddingForLanguage:(NLLanguage)language API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0)) NS_SWIFT_NAME(wordEmbedding(for:));
 + (nullable NLEmbedding *)wordEmbeddingForLanguage:(NLLanguage)language revision:(NSUInteger)revision API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0)) NS_SWIFT_NAME(wordEmbedding(for:revision:));
 
++ (nullable NLEmbedding *)sentenceEmbeddingForLanguage:(NLLanguage)language API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) NS_SWIFT_NAME(sentenceEmbedding(for:));
++ (nullable NLEmbedding *)sentenceEmbeddingForLanguage:(NLLanguage)language revision:(NSUInteger)revision API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) NS_SWIFT_NAME(sentenceEmbedding(for:revision:));
+
 + (nullable instancetype)embeddingWithContentsOfURL:(NSURL *)url error:(NSError **)error API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
 
 - (BOOL)containsString:(NSString *)string API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
@@ -48,6 +51,9 @@
 + (NSIndexSet *)supportedRevisionsForLanguage:(NLLanguage)language API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0)) NS_SWIFT_NAME(supportedRevisions(for:));
 + (NSUInteger)currentRevisionForLanguage:(NLLanguage)language API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0)) NS_SWIFT_NAME(currentRevision(for:));
 
++ (NSIndexSet *)supportedSentenceEmbeddingRevisionsForLanguage:(NLLanguage)language API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) NS_SWIFT_NAME(supportedSentenceEmbeddingRevisions(for:));
++ (NSUInteger)currentSentenceEmbeddingRevisionForLanguage:(NLLanguage)language API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) NS_SWIFT_NAME(currentSentenceEmbeddingRevision(for:));
+
 + (BOOL)writeEmbeddingForDictionary:(NSDictionary <NSString *, NSArray <NSNumber *> *> *)dictionary language:(nullable NLLanguage)language revision:(NSUInteger)revision toURL:(NSURL *)url error:(NSError **)error API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0)) NS_REFINED_FOR_SWIFT;
 
 @end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLGazetteer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLGazetteer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLGazetteer.h	2020-03-06 13:47:44.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLGazetteer.h	2020-06-18 10:46:36.000000000 -0400
@@ -1,5 +1,5 @@
 /*    NLGazetteer.h
-      Copyright (c) 2018-2019, Apple Inc. All rights reserved.
+      Copyright (c) 2018-2020, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/Foundation.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLLanguage.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLLanguage.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLLanguage.h	2020-05-02 22:36:30.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLLanguage.h	2020-06-18 10:48:07.000000000 -0400
@@ -1,5 +1,5 @@
 /*    NLLanguage.h
-      Copyright (c) 2017-2019, Apple Inc. All rights reserved.
+      Copyright (c) 2017-2020, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/Foundation.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLLanguageRecognizer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLLanguageRecognizer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLLanguageRecognizer.h	2020-03-06 13:47:44.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLLanguageRecognizer.h	2020-06-18 10:46:36.000000000 -0400
@@ -1,5 +1,5 @@
 /*    NLLanguageRecognizer.h
-      Copyright (c) 2017-2019, Apple Inc. All rights reserved.
+      Copyright (c) 2017-2020, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/Foundation.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLModel.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLModel.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLModel.h	2020-03-06 13:47:44.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLModel.h	2020-06-18 10:42:45.000000000 -0400
@@ -1,5 +1,5 @@
 /*    NLModel.h
-      Copyright (c) 2017-2019, Apple Inc. All rights reserved.
+      Copyright (c) 2017-2020, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/Foundation.h>
@@ -25,13 +25,17 @@
 
 @property (readonly, copy) NLModelConfiguration *configuration API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 
-/* For inference purposes, a model will usually be attached to an NLTagger via -setModels:forTagScheme:, and the tagger will then take care of calling the model to produce tags as appropriate. However, it is also possible to use a model to make an individual prediction, either of the label for a given pieces of text (for a classifier model), or of the labels for a given sequence of tokens (for a sequence model).
+/* For inference purposes, a model will usually be attached to an NLTagger via -setModels:forTagScheme:, and the tagger will then take care of calling the model to produce tags as appropriate. However, it is also possible to use a model to make an individual prediction, either of the label for a given pieces of text (for a classifier model), or of the labels for a given sequence of tokens (for a sequence model).  In addition, it is possible to obtain multiple hypotheses for a given label with associated probability scores.
 */
 
 - (nullable NSString *)predictedLabelForString:(NSString *)string API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 
 - (NSArray<NSString *> *)predictedLabelsForTokens:(NSArray<NSString *> *)tokens API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 
+- (NSDictionary<NSString *, NSNumber *> *)predictedLabelHypothesesForString:(NSString *)string maximumCount:(NSUInteger)maximumCount API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) NS_REFINED_FOR_SWIFT;
+
+- (NSArray<NSDictionary<NSString *, NSNumber *> *> *)predictedLabelHypothesesForTokens:(NSArray<NSString *> *)tokens maximumCount:(NSUInteger)maximumCount API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) NS_REFINED_FOR_SWIFT;
+
 @end
 
 /* NLModelConfiguration is a class representing the metadata about a model, including specifying whether it is a sequence or classifier model, what language it is intended to support, and what revision of the model training was used to produce the model.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLTagScheme.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLTagScheme.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLTagScheme.h	2020-05-02 22:36:30.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLTagScheme.h	2020-06-18 10:55:19.000000000 -0400
@@ -1,5 +1,5 @@
 /*    NLTagScheme.h
-      Copyright (c) 2017-2019, Apple Inc. All rights reserved.
+      Copyright (c) 2017-2020, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/Foundation.h>
@@ -18,7 +18,7 @@
 FOUNDATION_EXPORT NLTagScheme const NLTagSchemeScript API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));                  /* This tag scheme tags tokens according to their script. */
 FOUNDATION_EXPORT NLTagScheme const NLTagSchemeSentimentScore API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));          /* This tag scheme classifies sentences or paragraphs according to their sentiment on a scale of -1.0 to 1.0. */
 
-/* An NLTag is a tag associated with a given tag scheme that can be returned by NLTagger. Each tag scheme has its own set of tags. For NLTagSchemeTokenType, NLTagSchemeLexicalClass, NLTagSchemeNameType, and NLTagSchemeNameTypeOrLexicalClass, tags will be taken from the lists below (clients may use == comparison). Tags for NLTagSchemeLemma are lemmas from the language. Tags for NLTagSchemeLanguage are standard language abbreviations. Tags for NLTagSchemeScript are standard script abbreviations
+/* An NLTag is a tag associated with a given tag scheme that can be returned by NLTagger. Each tag scheme has its own set of tags. For NLTagSchemeTokenType, NLTagSchemeLexicalClass, NLTagSchemeNameType, NLTagSchemeEmotionalState and NLTagSchemeNameTypeOrLexicalClass, tags will be taken from the lists below (clients may use == comparison). Tags for NLTagSchemeLemma are lemmas from the language. Tags for NLTagSchemeLanguage are standard language abbreviations. Tags for NLTagSchemeScript are standard script abbreviations
 */
 
 typedef NSString *NLTag NS_TYPED_EXTENSIBLE_ENUM;
@@ -59,4 +59,3 @@
 FOUNDATION_EXPORT NLTag const NLTagPersonalName API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 FOUNDATION_EXPORT NLTag const NLTagPlaceName API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 FOUNDATION_EXPORT NLTag const NLTagOrganizationName API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
-
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLTagger.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLTagger.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLTagger.h	2020-03-09 19:12:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLTagger.h	2020-06-18 10:56:17.000000000 -0400
@@ -1,5 +1,5 @@
 /*    NLTagger.h
-      Copyright (c) 2017-2019, Apple Inc. All rights reserved.
+      Copyright (c) 2017-2020, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/Foundation.h>
@@ -45,6 +45,10 @@
 */
 - (NSRange)tokenRangeAtIndex:(NSUInteger)characterIndex unit:(NLTokenUnit)unit API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0)) NS_REFINED_FOR_SWIFT;
 
+/* Returns the smallest range covering all tokens for the given unit intersecting the given range.  If range.length == 0, this is equivalent to tokenRangeAtIndex:unit:.
+*/
+- (NSRange)tokenRangeForRange:(NSRange)range unit:(NLTokenUnit)unit API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) NS_REFINED_FOR_SWIFT;
+
 /* Returns the top identified language (if any) for the entire string. Convenience for tagAtIndex: with NLTagSchemeLanguage and NLTaggerUnitDocument.
 */
 @property (nullable, readonly, copy, nonatomic) NLLanguage dominantLanguage API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
@@ -55,7 +59,11 @@
 - (nullable NLTag)tagAtIndex:(NSUInteger)characterIndex unit:(NLTokenUnit)unit scheme:(NLTagScheme)scheme tokenRange:(nullable NSRangePointer)tokenRange API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0)) NS_REFINED_FOR_SWIFT;
 - (NSArray<NLTag> *)tagsInRange:(NSRange)range unit:(NLTokenUnit)unit scheme:(NLTagScheme)scheme options:(NLTaggerOptions)options tokenRanges:(NSArray<NSValue *> * _Nullable * _Nullable)tokenRanges API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0)) NS_REFINED_FOR_SWIFT;
 
-/* If clients know the language or orthography for a given portion of the string, they may supply it to the tagger. Otherwise, the tagger will infer the language from the contents of the text. In each case, the range passed in must not extend beyond the end of the tagger's string, or the methods will raise an exception.
+/* In addition, it is possible to obtain multiple hypotheses for a given tag with associated probability scores.  Not all tag schemes will produce more than one hypothesis. */
+
+- (NSDictionary<NLTag, NSNumber *> *)tagHypothesesAtIndex:(NSUInteger)characterIndex unit:(NLTokenUnit)unit scheme:(NLTagScheme)scheme maximumCount:(NSUInteger)maximumCount tokenRange:(nullable NSRangePointer)tokenRange API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) NS_REFINED_FOR_SWIFT;
+
+/* If clients know the language or orthography for a given portion of the string, they may supply it to the tagger (after setting the string itself via 'string' @property). Otherwise, the tagger will infer the language from the contents of the text. In each case, the range passed in must not extend beyond the end of the tagger's string, or the methods will raise an exception. When a new string is set, it resets any language or orthography settings.
 */
 - (void)setLanguage:(NLLanguage)language range:(NSRange)range API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0)) NS_REFINED_FOR_SWIFT;
 - (void)setOrthography:(NSOrthography *)orthography range:(NSRange)range API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0)) NS_REFINED_FOR_SWIFT;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLTokenizer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLTokenizer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLTokenizer.h	2020-03-06 13:47:44.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NLTokenizer.h	2020-06-18 10:46:36.000000000 -0400
@@ -1,5 +1,5 @@
 /*    NLTokenizer.h
-      Copyright (c) 2017-2019, Apple Inc. All rights reserved.
+      Copyright (c) 2017-2020, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/Foundation.h>
@@ -44,6 +44,10 @@
 */
 - (NSRange)tokenRangeAtIndex:(NSUInteger)characterIndex API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0)) NS_REFINED_FOR_SWIFT;
 
+/* Returns the smallest range covering all tokens for the tokenizer's unit intersecting the given range.  If range.length == 0, this is equivalent to tokenRangeAtIndex:.
+*/
+- (NSRange)tokenRangeForRange:(NSRange)range API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) NS_REFINED_FOR_SWIFT;
+
 /* Returns the ranges corresponding to the tokens for the tokenizer's unit that intersect the given range.
 */
 - (NSArray <NSValue *> *)tokensForRange:(NSRange)range API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0)) NS_REFINED_FOR_SWIFT;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NaturalLanguage.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NaturalLanguage.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NaturalLanguage.h	2020-03-06 13:47:44.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NaturalLanguage.framework/Headers/NaturalLanguage.h	2020-06-18 10:46:36.000000000 -0400
@@ -1,5 +1,5 @@
 /*    NaturalLanguage.h
-      Copyright (c) 2017-2019, Apple Inc. All rights reserved.
+      Copyright (c) 2017-2020, Apple Inc. All rights reserved.
 */
 
 #import <Foundation/Foundation.h>

```