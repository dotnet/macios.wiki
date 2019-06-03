#SearchKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKAnalysis.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKAnalysis.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKAnalysis.h	2018-08-20 21:34:31.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKAnalysis.h	2019-06-01 16:49:34.000000000 -0400
@@ -3,9 +3,9 @@
  
      Contains:   SearchKit Interfaces.
  
-     Version:    SearchKit-407~38
+     Version:    SearchKit-417.1
  
-     Copyright:  � 2003-2008 by Apple Computer, Inc., all rights reserved
+     Copyright:  2003-2019 by Apple, Inc., all rights reserved
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -51,7 +51,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kSKMinTermLength                            AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+extern const CFStringRef kSKMinTermLength                            API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 /*
  *  kSKSubstitutions
  *  
@@ -68,7 +68,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kSKSubstitutions                            AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+extern const CFStringRef kSKSubstitutions                            API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 /*
  *  kSKStopWords
  *  
@@ -85,7 +85,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kSKStopWords                                AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+extern const CFStringRef kSKStopWords                                API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 /*
  *  kSKProximityIndexing
  *  
@@ -104,7 +104,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kSKProximityIndexing                        AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+extern const CFStringRef kSKProximityIndexing                        API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 /*
  *  kSKMaximumTerms
  *  
@@ -124,7 +124,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kSKMaximumTerms                             AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+extern const CFStringRef kSKMaximumTerms                             API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 /*
  *  kSKTermChars
  *  
@@ -143,7 +143,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kSKTermChars                                AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+extern const CFStringRef kSKTermChars                                API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 /*
  *  kSKStartTermChars
  *  
@@ -162,7 +162,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kSKStartTermChars                           AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+extern const CFStringRef kSKStartTermChars                           API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 /*
  *  kSKEndTermChars
  *  
@@ -181,7 +181,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kSKEndTermChars                             AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+extern const CFStringRef kSKEndTermChars                             API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 /*
  *  kSKLanguageTypes   *** DEPRECATED ***
  *  
@@ -204,7 +204,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kSKLanguageTypes                            AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_4;
+extern const CFStringRef kSKLanguageTypes                            API_DEPRECATED("No longer supported", macos(10.3, 10.4)) API_UNAVAILABLE( uikitformac );
 
 
 #endif /* __SKANALYSIS__ */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKDocument.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKDocument.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKDocument.h	2018-08-20 21:34:31.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKDocument.h	2019-06-01 16:49:34.000000000 -0400
@@ -3,9 +3,9 @@
  
      Contains:   SearchKit Interfaces.
  
-     Version:    SearchKit-407~38
+     Version:    SearchKit-417.1
  
-     Copyright:  � 2003-2008 by Apple Computer, Inc., all rights reserved
+     Copyright:  2003-2019 by Apple, Inc., all rights reserved
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -64,7 +64,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFTypeID 
-SKDocumentGetTypeID(void)                                     AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+SKDocumentGetTypeID(void)                                     API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -95,7 +95,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern SKDocumentRef 
-SKDocumentCreateWithURL(CFURLRef inURL)                       AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+SKDocumentCreateWithURL(CFURLRef inURL)                       API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -113,7 +113,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFURLRef 
-SKDocumentCopyURL(SKDocumentRef inDocument)                   AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+SKDocumentCopyURL(SKDocumentRef inDocument)                   API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -157,7 +157,7 @@
 SKDocumentCreate(
   CFStringRef     inScheme,
   SKDocumentRef   inParent,       /* can be NULL */
-  CFStringRef     inName)                                     AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  CFStringRef     inName)                                     API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -180,7 +180,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFStringRef 
-SKDocumentGetSchemeName(SKDocumentRef inDocument)             AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+SKDocumentGetSchemeName(SKDocumentRef inDocument)             API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -203,7 +203,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFStringRef 
-SKDocumentGetName(SKDocumentRef inDocument)                   AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+SKDocumentGetName(SKDocumentRef inDocument)                   API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -227,7 +227,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern SKDocumentRef 
-SKDocumentGetParent(SKDocumentRef inDocument)                 AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+SKDocumentGetParent(SKDocumentRef inDocument)                 API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKIndex.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKIndex.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKIndex.h	2018-08-20 21:34:31.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKIndex.h	2019-06-01 16:49:34.000000000 -0400
@@ -3,9 +3,9 @@
  
      Contains:   SearchKit Interfaces.
  
-     Version:    SearchKit-407~38
+     Version:    SearchKit-417.1
  
-     Copyright:  � 2003-2008 by Apple Computer, Inc., all rights reserved
+     Copyright:  2003-2019 by Apple, Inc., all rights reserved
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -72,7 +72,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFTypeID 
-SKIndexGetTypeID(void)                                        AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+SKIndexGetTypeID(void)                                        API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 
@@ -96,7 +96,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFTypeID 
-SKIndexDocumentIteratorGetTypeID(void)                        AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+SKIndexDocumentIteratorGetTypeID(void)                        API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -215,7 +215,7 @@
   CFURLRef          inURL,
   CFStringRef       inIndexName,                /* can be NULL */
   SKIndexType       inIndexType,
-  CFDictionaryRef   inAnalysisProperties)       /* can be NULL */ AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  CFDictionaryRef   inAnalysisProperties)       /* can be NULL */ API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -255,7 +255,7 @@
 SKIndexOpenWithURL(
   CFURLRef      inURL,
   CFStringRef   inIndexName,         /* can be NULL */
-  Boolean       inWriteAccess)                                AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  Boolean       inWriteAccess)                                API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -295,7 +295,7 @@
   CFMutableDataRef   inData,
   CFStringRef        inIndexName,                /* can be NULL */
   SKIndexType        inIndexType,
-  CFDictionaryRef    inAnalysisProperties)       /* can be NULL */ AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  CFDictionaryRef    inAnalysisProperties)       /* can be NULL */ API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -330,7 +330,7 @@
 extern SKIndexRef 
 SKIndexOpenWithData(
   CFDataRef     inData,
-  CFStringRef   inIndexName)       /* can be NULL */          AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  CFStringRef   inIndexName)       /* can be NULL */          API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -366,7 +366,7 @@
 extern SKIndexRef 
 SKIndexOpenWithMutableData(
   CFMutableDataRef   inData,
-  CFStringRef        inIndexName)       /* can be NULL */     AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  CFStringRef        inIndexName)       /* can be NULL */     API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -391,7 +391,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern Boolean 
-SKIndexFlush(SKIndexRef inIndex)                              AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+SKIndexFlush(SKIndexRef inIndex)                              API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -408,7 +408,7 @@
 extern void 
 SKIndexSetMaximumBytesBeforeFlush(
   SKIndexRef   inIndex,
-  CFIndex      inBytesForUpdate)                              AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  CFIndex      inBytesForUpdate)                              API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -427,7 +427,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFIndex 
-SKIndexGetMaximumBytesBeforeFlush(SKIndexRef inIndex)         AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+SKIndexGetMaximumBytesBeforeFlush(SKIndexRef inIndex)         API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -453,7 +453,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern Boolean 
-SKIndexCompact(SKIndexRef inIndex)                            AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+SKIndexCompact(SKIndexRef inIndex)                            API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -476,7 +476,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern SKIndexType 
-SKIndexGetIndexType(SKIndexRef inIndex)                       AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+SKIndexGetIndexType(SKIndexRef inIndex)                       API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -495,7 +495,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFDictionaryRef 
-SKIndexGetAnalysisProperties(SKIndexRef inIndex)              AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+SKIndexGetAnalysisProperties(SKIndexRef inIndex)              API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -519,7 +519,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFIndex 
-SKIndexGetDocumentCount(SKIndexRef inIndex)                   AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+SKIndexGetDocumentCount(SKIndexRef inIndex)                   API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -534,7 +534,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern void 
-SKIndexClose(SKIndexRef inIndex)                              AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+SKIndexClose(SKIndexRef inIndex)                              API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -576,7 +576,7 @@
   SKIndexRef      inIndex,
   SKDocumentRef   inDocument,
   CFStringRef     inDocumentText,       /* can be NULL */
-  Boolean         inCanReplace)                               AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  Boolean         inCanReplace)                               API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -625,7 +625,7 @@
   SKIndexRef      inIndex,
   SKDocumentRef   inDocument,
   CFStringRef     inMIMETypeHint,       /* can be NULL */
-  Boolean         inCanReplace)                               AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  Boolean         inCanReplace)                               API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -655,7 +655,7 @@
 extern Boolean 
 SKIndexRemoveDocument(
   SKIndexRef      inIndex,
-  SKDocumentRef   inDocument)                                 AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  SKDocumentRef   inDocument)                                 API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -676,7 +676,7 @@
 extern CFDictionaryRef 
 SKIndexCopyDocumentProperties(
   SKIndexRef      inIndex,
-  SKDocumentRef   inDocument)                                 AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  SKDocumentRef   inDocument)                                 API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -696,7 +696,7 @@
 SKIndexSetDocumentProperties(
   SKIndexRef        inIndex,
   SKDocumentRef     inDocument,
-  CFDictionaryRef   inProperties)                             AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  CFDictionaryRef   inProperties)                             API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -720,7 +720,7 @@
 extern SKDocumentIndexState 
 SKIndexGetDocumentState(
   SKIndexRef      inIndex,
-  SKDocumentRef   inDocument)                                 AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  SKDocumentRef   inDocument)                                 API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -741,7 +741,7 @@
 extern SKDocumentID 
 SKIndexGetDocumentID(
   SKIndexRef      inIndex,
-  SKDocumentRef   inDocument)                                 AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  SKDocumentRef   inDocument)                                 API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -758,7 +758,7 @@
 extern SKDocumentRef 
 SKIndexCopyDocumentForDocumentID(
   SKIndexRef     inIndex,
-  SKDocumentID   inDocumentID)                                AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  SKDocumentID   inDocumentID)                                API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -776,7 +776,7 @@
 SKIndexRenameDocument(
   SKIndexRef      inIndex,
   SKDocumentRef   inDocument,
-  CFStringRef     inNewName)                                  AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  CFStringRef     inNewName)                                  API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -794,7 +794,7 @@
 SKIndexMoveDocument(
   SKIndexRef      inIndex,
   SKDocumentRef   inDocument,
-  SKDocumentRef   inNewParent)                                AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  SKDocumentRef   inNewParent)                                API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -812,7 +812,7 @@
 extern SKIndexDocumentIteratorRef 
 SKIndexDocumentIteratorCreate(
   SKIndexRef      inIndex,
-  SKDocumentRef   inParentDocument)                           AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  SKDocumentRef   inParentDocument)                           API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -832,7 +832,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern SKDocumentRef 
-SKIndexDocumentIteratorCopyNext(SKIndexDocumentIteratorRef inIterator) AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+SKIndexDocumentIteratorCopyNext(SKIndexDocumentIteratorRef inIterator) API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -850,7 +850,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern SKDocumentID 
-SKIndexGetMaximumDocumentID(SKIndexRef inIndex)               AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+SKIndexGetMaximumDocumentID(SKIndexRef inIndex)               API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -867,7 +867,7 @@
 extern CFIndex 
 SKIndexGetDocumentTermCount(
   SKIndexRef     inIndex,
-  SKDocumentID   inDocumentID)                                AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  SKDocumentID   inDocumentID)                                API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -887,7 +887,7 @@
 extern CFArrayRef 
 SKIndexCopyTermIDArrayForDocumentID(
   SKIndexRef     inIndex,
-  SKDocumentID   inDocumentID)                                AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  SKDocumentID   inDocumentID)                                API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -905,7 +905,7 @@
 SKIndexGetDocumentTermFrequency(
   SKIndexRef     inIndex,
   SKDocumentID   inDocumentID,
-  CFIndex        inTermID)                                    AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  CFIndex        inTermID)                                    API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -925,7 +925,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFIndex 
-SKIndexGetMaximumTermID(SKIndexRef inIndex)                   AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+SKIndexGetMaximumTermID(SKIndexRef inIndex)                   API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -942,7 +942,7 @@
 extern CFIndex 
 SKIndexGetTermDocumentCount(
   SKIndexRef   inIndex,
-  CFIndex      inTermID)                                      AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  CFIndex      inTermID)                                      API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -962,7 +962,7 @@
 extern CFArrayRef 
 SKIndexCopyDocumentIDArrayForTermID(
   SKIndexRef   inIndex,
-  CFIndex      inTermID)                                      AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  CFIndex      inTermID)                                      API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -979,7 +979,7 @@
 extern CFStringRef 
 SKIndexCopyTermStringForTermID(
   SKIndexRef   inIndex,
-  CFIndex      inTermID)                                      AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  CFIndex      inTermID)                                      API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -999,7 +999,7 @@
 extern CFIndex 
 SKIndexGetTermIDForTermString(
   SKIndexRef    inIndex,
-  CFStringRef   inTermString)                                 AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+  CFStringRef   inTermString)                                 API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 
@@ -1023,7 +1023,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern void 
-SKLoadDefaultExtractorPlugIns(void)                           AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER;
+SKLoadDefaultExtractorPlugIns(void)                           API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( uikitformac );
 
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKSearch.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKSearch.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKSearch.h	2018-08-20 21:34:31.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKSearch.h	2019-06-01 16:49:34.000000000 -0400
@@ -3,9 +3,9 @@
  
      Contains:   SearchKit Interfaces.
  
-     Version:    SearchKit-407~38
+     Version:    SearchKit-417.1
  
-     Copyright:  � 2003-2008 by Apple Computer, Inc., all rights reserved
+     Copyright:  2003-2019 by Apple, Inc., all rights reserved
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -76,7 +76,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFTypeID 
-SKSearchGetTypeID(void)                                       AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+SKSearchGetTypeID(void)                                       API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 
 
 
@@ -129,7 +129,7 @@
 SKSearchCreate(
   SKIndexRef        inIndex,
   CFStringRef       inQuery,
-  SKSearchOptions   inSearchOptions)                          AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+  SKSearchOptions   inSearchOptions)                          API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -144,7 +144,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern void 
-SKSearchCancel(SKSearchRef inSearch)                          AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+SKSearchCancel(SKSearchRef inSearch)                          API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -198,7 +198,7 @@
   SKDocumentID *   outDocumentIDsArray,
   float *          outScoresArray,
   CFTimeInterval   maximumTime,
-  CFIndex *        outFoundCount)                             AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+  CFIndex *        outFoundCount)                             API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -238,7 +238,7 @@
   CFIndex         inCount,
   SKDocumentID *  inDocumentIDsArray,
   CFStringRef *   outNamesArray,
-  SKDocumentID *  outParentIDsArray)                          AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+  SKDocumentID *  outParentIDsArray)                          API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -271,7 +271,7 @@
   SKIndexRef       inIndex,
   CFIndex          inCount,
   SKDocumentID *   inDocumentIDsArray,
-  SKDocumentRef *  outDocumentRefsArray)                      AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+  SKDocumentRef *  outDocumentRefsArray)                      API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -304,7 +304,7 @@
   SKIndexRef      inIndex,
   CFIndex         inCount,
   SKDocumentID *  inDocumentIDsArray,
-  CFURLRef *      outDocumentURLsArray)                       AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+  CFURLRef *      outDocumentURLsArray)                       API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -333,7 +333,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFTypeID 
-SKSearchGroupGetTypeID(void)                                  AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_4;
+SKSearchGroupGetTypeID(void)                                  API_DEPRECATED("No longer supported", macos(10.3, 10.4)) API_UNAVAILABLE( uikitformac );
 
 
 
@@ -356,7 +356,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFTypeID 
-SKSearchResultsGetTypeID(void)                                AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_4;
+SKSearchResultsGetTypeID(void)                                API_DEPRECATED("No longer supported", macos(10.3, 10.4)) API_UNAVAILABLE( uikitformac );
 
 
 
@@ -432,7 +432,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern SKSearchGroupRef 
-SKSearchGroupCreate(CFArrayRef inArrayOfInIndexes)            AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_4;
+SKSearchGroupCreate(CFArrayRef inArrayOfInIndexes)            API_DEPRECATED("No longer supported", macos(10.3, 10.4)) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -450,7 +450,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFArrayRef 
-SKSearchGroupCopyIndexes(SKSearchGroupRef inSearchGroup)      AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_4;
+SKSearchGroupCopyIndexes(SKSearchGroupRef inSearchGroup)      API_DEPRECATED("No longer supported", macos(10.3, 10.4)) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -502,7 +502,7 @@
   SKSearchType                    inSearchType,
   CFIndex                         inMaxFoundDocuments,
   void *                          inContext,
-  SKSearchResultsFilterCallBack   inFilterCallBack)           AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_4;
+  SKSearchResultsFilterCallBack   inFilterCallBack)           API_DEPRECATED("No longer supported", macos(10.3, 10.4)) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -551,7 +551,7 @@
   CFArrayRef                      inExampleDocuments,
   CFIndex                         inMaxFoundDocuments,
   void *                          inContext,
-  SKSearchResultsFilterCallBack   inFilterCallBack)           AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_4;
+  SKSearchResultsFilterCallBack   inFilterCallBack)           API_DEPRECATED("No longer supported", macos(10.3, 10.4)) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -566,7 +566,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFIndex 
-SKSearchResultsGetCount(SKSearchResultsRef inSearchResults)   AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_4;
+SKSearchResultsGetCount(SKSearchResultsRef inSearchResults)   API_DEPRECATED("No longer supported", macos(10.3, 10.4)) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -620,7 +620,7 @@
   CFRange              inRange,
   SKDocumentRef *      outDocumentsArray,
   SKIndexRef *         outIndexesArray,
-  float *              outScoresArray)                        AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_4;
+  float *              outScoresArray)                        API_DEPRECATED("No longer supported", macos(10.3, 10.4)) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -649,7 +649,7 @@
 extern CFArrayRef 
 SKSearchResultsCopyMatchingTerms(
   SKSearchResultsRef   inSearchResults,
-  CFIndex              inItem)                                AVAILABLE_MAC_OS_X_VERSION_10_3_AND_LATER_BUT_DEPRECATED_IN_MAC_OS_X_VERSION_10_4;
+  CFIndex              inItem)                                API_DEPRECATED("No longer supported", macos(10.3, 10.4)) API_UNAVAILABLE( uikitformac );
 
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKSummary.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKSummary.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKSummary.h	2018-08-20 21:34:31.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SKSummary.h	2019-06-01 16:49:34.000000000 -0400
@@ -3,9 +3,9 @@
  
      Contains:   SearchKit Interfaces.
  
-     Version:    SearchKit-407~38
+     Version:    SearchKit-417.1
  
-     Copyright:  � 2004-2008 by Apple Computer, Inc., all rights reserved
+     Copyright:  2004-2019 by Apple, Inc., all rights reserved
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
@@ -66,7 +66,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFTypeID 
-SKSummaryGetTypeID(void)                                      AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+SKSummaryGetTypeID(void)                                      API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -94,7 +94,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern SKSummaryRef 
-SKSummaryCreateWithString(CFStringRef inString)               AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+SKSummaryCreateWithString(CFStringRef inString)               API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -114,7 +114,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFIndex 
-SKSummaryGetSentenceCount(SKSummaryRef summary)               AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+SKSummaryGetSentenceCount(SKSummaryRef summary)               API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -134,7 +134,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFIndex 
-SKSummaryGetParagraphCount(SKSummaryRef summary)              AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+SKSummaryGetParagraphCount(SKSummaryRef summary)              API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -159,7 +159,7 @@
 extern CFStringRef 
 SKSummaryCopySentenceAtIndex(
   SKSummaryRef   summary,
-  CFIndex        i)                                           AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+  CFIndex        i)                                           API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -184,7 +184,7 @@
 extern CFStringRef 
 SKSummaryCopyParagraphAtIndex(
   SKSummaryRef   summary,
-  CFIndex        i)                                           AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+  CFIndex        i)                                           API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -210,7 +210,7 @@
 extern CFStringRef 
 SKSummaryCopySentenceSummaryString(
   SKSummaryRef   summary,
-  CFIndex        numSentences)                                AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+  CFIndex        numSentences)                                API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -236,7 +236,7 @@
 extern CFStringRef 
 SKSummaryCopyParagraphSummaryString(
   SKSummaryRef   summary,
-  CFIndex        numParagraphs)                               AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+  CFIndex        numParagraphs)                               API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -280,7 +280,7 @@
   CFIndex        numSentencesInSummary,
   CFIndex *      outRankOrderOfSentences,
   CFIndex *      outSentenceIndexOfSentences,
-  CFIndex *      outParagraphIndexOfSentences)                AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+  CFIndex *      outParagraphIndexOfSentences)                API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 
 
 /*
@@ -319,7 +319,7 @@
   SKSummaryRef   summary,
   CFIndex        numParagraphsInSummary,
   CFIndex *      outRankOrderOfParagraphs,
-  CFIndex *      outParagraphIndexOfParagraphs)               AVAILABLE_MAC_OS_X_VERSION_10_4_AND_LATER;
+  CFIndex *      outParagraphIndexOfParagraphs)               API_AVAILABLE( macos(10.4) ) API_UNAVAILABLE( uikitformac );
 
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SearchKit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SearchKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SearchKit.h	2018-08-20 21:34:31.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/SearchKit.framework/Headers/SearchKit.h	2019-05-18 20:48:28.000000000 -0400
@@ -3,9 +3,9 @@
  
      Contains:   SearchKit Interfaces.
  
-     Version:    SearchKit-407~38
+     Version:    SearchKit-417.1
  
-     Copyright:  � 2003-2008 by Apple Computer, Inc., all rights reserved
+     Copyright:  2003-2019 by Apple, Inc., all rights reserved
  
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:

```