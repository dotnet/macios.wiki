#AE.framework

``` diff
diff -ruN /tmp/59329-18111/CoreServices.framework/Frameworks/AE.framework/Headers/AEDataModel.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AEDataModel.h
--- /tmp/59329-18111/CoreServices.framework/Frameworks/AE.framework/Headers/AEDataModel.h	2019-06-05 16:02:18.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AEDataModel.h	2019-05-18 17:49:24.000000000 -0700
@@ -21,7 +21,7 @@
 #endif
 
 
-#include <Availability.h>
+#include <os/availability.h>
 
 #if PRAGMA_ONCE
 #pragma once
@@ -126,7 +126,7 @@
   typeEventRecord               = 'evrc',
   typeTrue                      = 'true',
   typeFalse                     = 'fals',
-  typeAlias                     = 'alis', /* AliasPtr, from a valid AliasHandle */
+  typeAlias                     = 'alis', /* AliasPtr, from a valid AliasHandle. Deprecated; use typeFileURL or typeBookmark data to refer to files */
   typeEnumerated                = 'enum',
   typeType                      = 'type', /* OSType */
   typeAppParameters             = 'appa',
@@ -138,7 +138,7 @@
   typeSectionH                  = 'sect',
   typeWildCard                  = '****',
   typeApplSignature             = 'sign', /* OSType */
-  typeQDRectangle               = 'qdrt',
+  typeQDRectangle               = 'qdrt', /* Deprecated */
   typeFixed                     = 'fixd',
   typeProcessSerialNumber       = 'psn ', /* ProcessSerialNumber */
   typeApplicationURL            = 'aprl',
@@ -449,7 +449,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern AECoerceDescUPP
-NewAECoerceDescUPP(AECoerceDescProcPtr userRoutine)           __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+NewAECoerceDescUPP(AECoerceDescProcPtr userRoutine)           API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  NewAECoercePtrUPP()
@@ -460,7 +460,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern AECoercePtrUPP
-NewAECoercePtrUPP(AECoercePtrProcPtr userRoutine)             __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+NewAECoercePtrUPP(AECoercePtrProcPtr userRoutine)             API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  DisposeAECoerceDescUPP()
@@ -471,7 +471,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern void
-DisposeAECoerceDescUPP(AECoerceDescUPP userUPP)               __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+DisposeAECoerceDescUPP(AECoerceDescUPP userUPP)               API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  DisposeAECoercePtrUPP()
@@ -482,7 +482,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern void
-DisposeAECoercePtrUPP(AECoercePtrUPP userUPP)                 __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+DisposeAECoercePtrUPP(AECoercePtrUPP userUPP)                 API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  InvokeAECoerceDescUPP()
@@ -498,7 +498,7 @@
   DescType         toType,
   SRefCon          handlerRefcon,
   AEDesc *         toDesc,
-  AECoerceDescUPP  userUPP)                                   __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AECoerceDescUPP  userUPP)                                   API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  InvokeAECoercePtrUPP()
@@ -516,7 +516,7 @@
   DescType        toType,
   SRefCon         handlerRefcon,
   AEDesc *        result,
-  AECoercePtrUPP  userUPP)                                    __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AECoercePtrUPP  userUPP)                                    API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 #if __MACH__
   #ifdef __cplusplus
@@ -613,7 +613,7 @@
   AECoercionHandlerUPP   handler,
   SRefCon                handlerRefcon,
   Boolean                fromTypeIsDesc,
-  Boolean                isSysHandler)                        __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Boolean                isSysHandler)                        API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -657,7 +657,7 @@
   DescType               fromType,
   DescType               toType,
   AECoercionHandlerUPP   handler,
-  Boolean                isSysHandler)                        __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Boolean                isSysHandler)                        API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -714,7 +714,7 @@
   AECoercionHandlerUPP *  handler,
   SRefCon *               handlerRefcon,
   Boolean *               fromTypeIsDesc,
-  Boolean                 isSysHandler)                       __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Boolean                 isSysHandler)                       API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /**************************************************************************
@@ -763,7 +763,7 @@
   const void *  dataPtr,
   Size          dataSize,
   DescType      toType,
-  AEDesc *      result)                                       __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEDesc *      result)                                       API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -801,7 +801,7 @@
 AECoerceDesc(
   const AEDesc *  theAEDesc,
   DescType        toType,
-  AEDesc *        result)                                     __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEDesc *        result)                                     API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -834,7 +834,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern void 
-AEInitializeDesc(AEDesc * desc)                               __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+AEInitializeDesc(AEDesc * desc)                               API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -893,7 +893,7 @@
   DescType      typeCode,
   const void *  dataPtr,
   Size          dataSize,
-  AEDesc *      result)                                       __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEDesc *      result)                                       API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -931,7 +931,7 @@
  *    Non-Carbon CFM:   in InterfaceLib 7.1 and later
  */
 extern OSErr 
-AEDisposeDesc(AEDesc * theAEDesc)                             __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+AEDisposeDesc(AEDesc * theAEDesc)                             API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -977,7 +977,7 @@
 extern OSErr 
 AEDuplicateDesc(
   const AEDesc *  theAEDesc,
-  AEDesc *        result)                                     __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEDesc *        result)                                     API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1062,7 +1062,7 @@
   Size                   dataLength,
   AEDisposeExternalUPP   disposeCallback,
   SRefCon                disposeRefcon,
-  AEDesc *               theDesc)                             __OSX_AVAILABLE_STARTING( __MAC_10_2, __IPHONE_NA );
+  AEDesc *               theDesc)                             API_AVAILABLE( macos(10.2) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 	
 
@@ -1106,7 +1106,7 @@
 	 *    Non-Carbon CFM:   in InterfaceLib 7.1 and later
 	 */
 	extern OSStatus
-	AECompareDesc( const AEDesc * desc1, const AEDesc* desc2, Boolean* resultP ) __OSX_AVAILABLE_STARTING( __MAC_10_8, __IPHONE_NA );
+	AECompareDesc( const AEDesc * desc1, const AEDesc* desc2, Boolean* resultP ) API_AVAILABLE( macos(10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /**************************************************************************
   The following calls apply to AEDescList. Since AEDescList is a subtype of
@@ -1159,7 +1159,7 @@
   const void *  factoringPtr,
   Size          factoredSize,
   Boolean       isRecord,
-  AEDescList *  resultList)                                   __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEDescList *  resultList)                                   API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -1189,7 +1189,7 @@
 extern OSErr 
 AECountItems(
   const AEDescList *  theAEDescList,
-  long *              theCount)                               __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  long *              theCount)                               API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -1237,7 +1237,7 @@
   long          index,
   DescType      typeCode,
   const void *  dataPtr,
-  Size          dataSize)                                     __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Size          dataSize)                                     API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -1277,7 +1277,7 @@
 AEPutDesc(
   AEDescList *    theAEDescList,
   long            index,
-  const AEDesc *  theAEDesc)                                  __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  const AEDesc *  theAEDesc)                                  API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -1359,7 +1359,7 @@
   DescType *          typeCode,            /* can be NULL */
   void *              dataPtr,
   Size                maximumSize,
-  Size *              actualSize)          /* can be NULL */  __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Size *              actualSize)          /* can be NULL */  API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -1422,7 +1422,7 @@
   long                index,
   DescType            desiredType,
   AEKeyword *         theAEKeyword,        /* can be NULL */
-  AEDesc *            result)                                 __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEDesc *            result)                                 API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -1466,7 +1466,7 @@
   const AEDescList *  theAEDescList,
   long                index,
   DescType *          typeCode,            /* can be NULL */
-  Size *              dataSize)            /* can be NULL */  __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Size *              dataSize)            /* can be NULL */  API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -1537,7 +1537,7 @@
   Size                 maximumSize,
   DescType *           itemType,
   Size *               itemSize,
-  long *               itemCount)                             __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  long *               itemCount)                             API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -1599,7 +1599,7 @@
   const AEArrayData *  arrayPtr,
   DescType             itemType,
   Size                 itemSize,
-  long                 itemCount)                             __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  long                 itemCount)                             API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -1633,7 +1633,7 @@
 extern OSErr 
 AEDeleteItem(
   AEDescList *  theAEDescList,
-  long          index)                                        __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  long          index)                                        API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /**************************************************************************
@@ -1658,7 +1658,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern Boolean 
-AECheckIsRecord(const AEDesc * theDesc)                       __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+AECheckIsRecord(const AEDesc * theDesc)                       API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -1764,7 +1764,7 @@
   const AEAddressDesc *  target,                /* can be NULL */
   AEReturnID             returnID,
   AETransactionID        transactionID,
-  AppleEvent *           result)                              __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AppleEvent *           result)                              API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /**************************************************************************
@@ -1815,7 +1815,7 @@
   AEKeyword     theAEKeyword,
   DescType      typeCode,
   const void *  dataPtr,
-  Size          dataSize)                                     __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Size          dataSize)                                     API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -1851,7 +1851,7 @@
 AEPutParamDesc(
   AppleEvent *    theAppleEvent,
   AEKeyword       theAEKeyword,
-  const AEDesc *  theAEDesc)                                  __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  const AEDesc *  theAEDesc)                                  API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -1950,7 +1950,7 @@
   DescType *          actualType,          /* can be NULL */
   void *              dataPtr,
   Size                maximumSize,
-  Size *              actualSize)          /* can be NULL */  __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Size *              actualSize)          /* can be NULL */  API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -2012,7 +2012,7 @@
   const AppleEvent *  theAppleEvent,
   AEKeyword           theAEKeyword,
   DescType            desiredType,
-  AEDesc *            result)                                 __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEDesc *            result)                                 API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -2052,7 +2052,7 @@
   const AppleEvent *  theAppleEvent,
   AEKeyword           theAEKeyword,
   DescType *          typeCode,            /* can be NULL */
-  Size *              dataSize)            /* can be NULL */  __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Size *              dataSize)            /* can be NULL */  API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -2082,7 +2082,7 @@
 extern OSErr 
 AEDeleteParam(
   AppleEvent *  theAppleEvent,
-  AEKeyword     theAEKeyword)                                 __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEKeyword     theAEKeyword)                                 API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -2177,7 +2177,7 @@
   DescType *          typeCode,            /* can be NULL */
   void *              dataPtr,
   Size                maximumSize,
-  Size *              actualSize)          /* can be NULL */  __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Size *              actualSize)          /* can be NULL */  API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -2235,7 +2235,7 @@
   const AppleEvent *  theAppleEvent,
   AEKeyword           theAEKeyword,
   DescType            desiredType,
-  AEDesc *            result)                                 __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEDesc *            result)                                 API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -2274,7 +2274,7 @@
   const AppleEvent *  theAppleEvent,
   AEKeyword           theAEKeyword,
   DescType *          typeCode,            /* can be NULL */
-  Size *              dataSize)            /* can be NULL */  __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Size *              dataSize)            /* can be NULL */  API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -2319,7 +2319,7 @@
   AEKeyword     theAEKeyword,
   DescType      typeCode,
   const void *  dataPtr,
-  Size          dataSize)                                     __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Size          dataSize)                                     API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -2366,7 +2366,7 @@
 AEPutAttributeDesc(
   AppleEvent *    theAppleEvent,
   AEKeyword       theAEKeyword,
-  const AEDesc *  theAEDesc)                                  __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  const AEDesc *  theAEDesc)                                  API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -2403,7 +2403,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern Size 
-AESizeOfFlattenedDesc(const AEDesc * theAEDesc)               __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+AESizeOfFlattenedDesc(const AEDesc * theAEDesc)               API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -2454,7 +2454,7 @@
   const AEDesc *  theAEDesc,
   Ptr             buffer,
   Size            bufferSize,
-  Size *          actualSize)                                 __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Size *          actualSize)                                 API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -2489,7 +2489,7 @@
 extern OSStatus 
 AEUnflattenDesc(
   const void *  buffer,
-  AEDesc *      result)                                       __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEDesc *      result)                                       API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /**************************************************************************
@@ -2535,7 +2535,7 @@
 AEGetDescData(
   const AEDesc *  theAEDesc,
   void *          dataPtr,
-  Size            maximumSize)                                __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Size            maximumSize)                                API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -2559,7 +2559,7 @@
  *    Non-Carbon CFM:   in CarbonAccessors.o 1.0 and later
  */
 extern Size 
-AEGetDescDataSize(const AEDesc * theAEDesc)                   __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+AEGetDescDataSize(const AEDesc * theAEDesc)                   API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -2597,7 +2597,7 @@
   DescType      typeCode,
   const void *  dataPtr,
   Size          dataSize,
-  AEDesc *      theAEDesc)                                    __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEDesc *      theAEDesc)                                    API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -2642,7 +2642,7 @@
   const AEDesc *  dataDesc,
   void *          buffer,
   Size            offset,
-  Size            length)                                     __OSX_AVAILABLE_STARTING( __MAC_10_2, __IPHONE_NA );
+  Size            length)                                     API_AVAILABLE( macos(10.2) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /**************************************************************************
@@ -2659,7 +2659,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern AEDisposeExternalUPP
-NewAEDisposeExternalUPP(AEDisposeExternalProcPtr userRoutine) __OSX_AVAILABLE_STARTING( __MAC_10_2, __IPHONE_NA );
+NewAEDisposeExternalUPP(AEDisposeExternalProcPtr userRoutine) API_AVAILABLE( macos(10.2) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  NewAEEventHandlerUPP()
@@ -2670,7 +2670,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern AEEventHandlerUPP
-NewAEEventHandlerUPP(AEEventHandlerProcPtr userRoutine)       __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+NewAEEventHandlerUPP(AEEventHandlerProcPtr userRoutine)       API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  DisposeAEDisposeExternalUPP()
@@ -2681,7 +2681,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern void
-DisposeAEDisposeExternalUPP(AEDisposeExternalUPP userUPP)     __OSX_AVAILABLE_STARTING( __MAC_10_2, __IPHONE_NA );
+DisposeAEDisposeExternalUPP(AEDisposeExternalUPP userUPP)     API_AVAILABLE( macos(10.2) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  DisposeAEEventHandlerUPP()
@@ -2692,7 +2692,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern void
-DisposeAEEventHandlerUPP(AEEventHandlerUPP userUPP)           __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+DisposeAEEventHandlerUPP(AEEventHandlerUPP userUPP)           API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  InvokeAEDisposeExternalUPP()
@@ -2707,7 +2707,7 @@
   const void *          dataPtr,
   Size                  dataLength,
   SRefCon               refcon,
-  AEDisposeExternalUPP  userUPP)                              __OSX_AVAILABLE_STARTING( __MAC_10_2, __IPHONE_NA );
+  AEDisposeExternalUPP  userUPP)                              API_AVAILABLE( macos(10.2) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  InvokeAEEventHandlerUPP()
@@ -2722,7 +2722,7 @@
   const AppleEvent *  theAppleEvent,
   AppleEvent *        reply,
   SRefCon             handlerRefcon,
-						AEEventHandlerUPP   userUPP)                                __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+						AEEventHandlerUPP   userUPP)                                API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 #if __MACH__
   #ifdef __cplusplus
diff -ruN /tmp/59329-18111/CoreServices.framework/Frameworks/AE.framework/Headers/AEHelpers.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AEHelpers.h
--- /tmp/59329-18111/CoreServices.framework/Frameworks/AE.framework/Headers/AEHelpers.h	2019-06-05 16:02:18.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AEHelpers.h	2019-05-18 17:49:23.000000000 -0700
@@ -111,7 +111,7 @@
   AEDesc *        dst,
   AEBuildError *  error,       /* can be NULL */
   const char *    src,
-  ...)                                                        __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  ...)                                                        API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* varargs version of AEBuildDesc*/
@@ -131,7 +131,7 @@
   AEDesc *        dst,
   AEBuildError *  error,       /* can be NULL */
   const char *    src,
-  va_list         args)                                       __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  va_list         args)                                       API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -152,7 +152,7 @@
   AppleEvent *    event,
   AEBuildError *  error,        /* can be NULL */
   const char *    format,
-  ...)                                                        __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  ...)                                                        API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* varargs version of AEBuildParameters*/
@@ -172,7 +172,7 @@
   AppleEvent *    event,
   AEBuildError *  error,        /* can be NULL */
   const char *    format,
-  va_list         args)                                       __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  va_list         args)                                       API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Building an entire Apple event:*/
@@ -199,7 +199,7 @@
   AppleEvent *    result,
   AEBuildError *  error,               /* can be NULL */
   const char *    paramsFmt,
-  ...)                                                        __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  ...)                                                        API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* varargs version of AEBuildAppleEvent*/
@@ -226,7 +226,7 @@
   AppleEvent *    resultEvt,
   AEBuildError *  error,               /* can be NULL */
   const char *    paramsFmt,
-  va_list         args)                                       __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  va_list         args)                                       API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -252,7 +252,7 @@
 extern OSStatus 
 AEPrintDescToHandle(
   const AEDesc *  desc,
-  Handle *        result)                                     __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Handle *        result)                                     API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -282,7 +282,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern AEStreamRef 
-AEStreamOpen(void)                                            __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+AEStreamOpen(void)                                            API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -304,7 +304,7 @@
 extern OSStatus 
 AEStreamClose(
   AEStreamRef   ref,
-  AEDesc *      desc)                                         __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEDesc *      desc)                                         API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -325,7 +325,7 @@
 extern OSStatus 
 AEStreamOpenDesc(
   AEStreamRef   ref,
-  DescType      newType)                                      __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  DescType      newType)                                      API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Append data to the previously opened desc.*/
@@ -344,7 +344,7 @@
 AEStreamWriteData(
   AEStreamRef   ref,
   const void *  data,
-  Size          length)                                       __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Size          length)                                       API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -363,7 +363,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern OSStatus 
-AEStreamCloseDesc(AEStreamRef ref)                            __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+AEStreamCloseDesc(AEStreamRef ref)                            API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Write data as a desc to the stream*/
@@ -383,7 +383,7 @@
   AEStreamRef   ref,
   DescType      newType,
   const void *  data,
-  Size          length)                                       __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Size          length)                                       API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Write an entire desc to the stream*/
@@ -401,7 +401,7 @@
 extern OSStatus 
 AEStreamWriteAEDesc(
   AEStreamRef     ref,
-  const AEDesc *  desc)                                       __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  const AEDesc *  desc)                                       API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -420,7 +420,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern OSStatus 
-AEStreamOpenList(AEStreamRef ref)                             __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+AEStreamOpenList(AEStreamRef ref)                             API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Finish a list.*/
@@ -436,7 +436,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern OSStatus 
-AEStreamCloseList(AEStreamRef ref)                            __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+AEStreamCloseList(AEStreamRef ref)                            API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -457,7 +457,7 @@
 extern OSStatus 
 AEStreamOpenRecord(
   AEStreamRef   ref,
-  DescType      newType)                                      __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  DescType      newType)                                      API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Change the type of a record.*/
@@ -475,7 +475,7 @@
 extern OSStatus 
 AEStreamSetRecordType(
   AEStreamRef   ref,
-  DescType      newType)                                      __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  DescType      newType)                                      API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Finish a record*/
@@ -491,7 +491,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern OSStatus 
-AEStreamCloseRecord(AEStreamRef ref)                          __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+AEStreamCloseRecord(AEStreamRef ref)                          API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -515,7 +515,7 @@
   AEKeyword     key,
   DescType      newType,
   const void *  data,
-  Size          length)                                       __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Size          length)                                       API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -537,7 +537,7 @@
 AEStreamOpenKeyDesc(
   AEStreamRef   ref,
   AEKeyword     key,
-  DescType      newType)                                      __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  DescType      newType)                                      API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Write a key to the stream - you can follow this with an AEWriteDesc.*/
@@ -555,7 +555,7 @@
 extern OSStatus 
 AEStreamWriteKey(
   AEStreamRef   ref,
-  AEKeyword     key)                                          __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEKeyword     key)                                          API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -582,7 +582,7 @@
   const void *   targetData,
   Size           targetLength,
   SInt16         returnID,
-  SInt32         transactionID)                               __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  SInt32         transactionID)                               API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -605,7 +605,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern AEStreamRef 
-AEStreamOpenEvent(AppleEvent * event)                         __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+AEStreamOpenEvent(AppleEvent * event)                         API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Mark a keyword as being an optional parameter.*/
@@ -623,7 +623,7 @@
 extern OSStatus 
 AEStreamOptionalParam(
   AEStreamRef   ref,
-  AEKeyword     key)                                          __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEKeyword     key)                                          API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
diff -ruN /tmp/59329-18111/CoreServices.framework/Frameworks/AE.framework/Headers/AEMach.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AEMach.h
--- /tmp/59329-18111/CoreServices.framework/Frameworks/AE.framework/Headers/AEMach.h	2019-06-05 16:02:18.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AEMach.h	2019-05-18 17:49:23.000000000 -0700
@@ -35,7 +35,7 @@
 #endif
 #endif
 
-#include <Availability.h>
+#include <os/availability.h>
 
 #if PRAGMA_ONCE
 #pragma once
@@ -110,7 +110,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern mach_port_t 
-AEGetRegisteredMachPort(void)                                 __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+AEGetRegisteredMachPort(void)                                 API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -152,7 +152,7 @@
 AEDecodeMessage(
   mach_msg_header_t *  header,
   AppleEvent *         event,
-  AppleEvent *         reply)        /* can be NULL */        __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AppleEvent *         reply)        /* can be NULL */        API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -177,7 +177,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern OSStatus 
-AEProcessMessage(mach_msg_header_t * header)                  __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+AEProcessMessage(mach_msg_header_t * header)                  API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -217,7 +217,7 @@
   const AppleEvent *  event,
   AppleEvent *        reply,                /* can be NULL */
   AESendMode          sendMode,
-  long                timeOutInTicks)                         __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  long                timeOutInTicks)                         API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
diff -ruN /tmp/59329-18111/CoreServices.framework/Frameworks/AE.framework/Headers/AEObjects.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AEObjects.h
--- /tmp/59329-18111/CoreServices.framework/Frameworks/AE.framework/Headers/AEObjects.h	2019-06-05 16:02:18.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AEObjects.h	2019-05-18 17:49:24.000000000 -0700
@@ -26,7 +26,7 @@
 
 
 
-#include <Availability.h>
+#include <os/availability.h>
 
 #if PRAGMA_ONCE
 #pragma once
@@ -172,7 +172,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern OSLAccessorUPP
-NewOSLAccessorUPP(OSLAccessorProcPtr userRoutine)             __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+NewOSLAccessorUPP(OSLAccessorProcPtr userRoutine)             API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  NewOSLCompareUPP()
@@ -183,7 +183,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern OSLCompareUPP
-NewOSLCompareUPP(OSLCompareProcPtr userRoutine)               __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+NewOSLCompareUPP(OSLCompareProcPtr userRoutine)               API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  NewOSLCountUPP()
@@ -194,7 +194,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern OSLCountUPP
-NewOSLCountUPP(OSLCountProcPtr userRoutine)                   __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+NewOSLCountUPP(OSLCountProcPtr userRoutine)                   API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  NewOSLDisposeTokenUPP()
@@ -205,7 +205,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern OSLDisposeTokenUPP
-NewOSLDisposeTokenUPP(OSLDisposeTokenProcPtr userRoutine)     __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+NewOSLDisposeTokenUPP(OSLDisposeTokenProcPtr userRoutine)     API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  NewOSLGetMarkTokenUPP()
@@ -216,7 +216,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern OSLGetMarkTokenUPP
-NewOSLGetMarkTokenUPP(OSLGetMarkTokenProcPtr userRoutine)     __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+NewOSLGetMarkTokenUPP(OSLGetMarkTokenProcPtr userRoutine)     API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  NewOSLGetErrDescUPP()
@@ -227,7 +227,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern OSLGetErrDescUPP
-NewOSLGetErrDescUPP(OSLGetErrDescProcPtr userRoutine)         __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+NewOSLGetErrDescUPP(OSLGetErrDescProcPtr userRoutine)         API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  NewOSLMarkUPP()
@@ -238,7 +238,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern OSLMarkUPP
-NewOSLMarkUPP(OSLMarkProcPtr userRoutine)                     __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+NewOSLMarkUPP(OSLMarkProcPtr userRoutine)                     API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  NewOSLAdjustMarksUPP()
@@ -249,7 +249,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern OSLAdjustMarksUPP
-NewOSLAdjustMarksUPP(OSLAdjustMarksProcPtr userRoutine)       __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+NewOSLAdjustMarksUPP(OSLAdjustMarksProcPtr userRoutine)       API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  DisposeOSLAccessorUPP()
@@ -260,7 +260,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern void
-DisposeOSLAccessorUPP(OSLAccessorUPP userUPP)                 __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+DisposeOSLAccessorUPP(OSLAccessorUPP userUPP)                 API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  DisposeOSLCompareUPP()
@@ -271,7 +271,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern void
-DisposeOSLCompareUPP(OSLCompareUPP userUPP)                   __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+DisposeOSLCompareUPP(OSLCompareUPP userUPP)                   API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  DisposeOSLCountUPP()
@@ -282,7 +282,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern void
-DisposeOSLCountUPP(OSLCountUPP userUPP)                       __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+DisposeOSLCountUPP(OSLCountUPP userUPP)                       API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  DisposeOSLDisposeTokenUPP()
@@ -293,7 +293,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern void
-DisposeOSLDisposeTokenUPP(OSLDisposeTokenUPP userUPP)         __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+DisposeOSLDisposeTokenUPP(OSLDisposeTokenUPP userUPP)         API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  DisposeOSLGetMarkTokenUPP()
@@ -304,7 +304,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern void
-DisposeOSLGetMarkTokenUPP(OSLGetMarkTokenUPP userUPP)         __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+DisposeOSLGetMarkTokenUPP(OSLGetMarkTokenUPP userUPP)         API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  DisposeOSLGetErrDescUPP()
@@ -315,7 +315,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern void
-DisposeOSLGetErrDescUPP(OSLGetErrDescUPP userUPP)             __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+DisposeOSLGetErrDescUPP(OSLGetErrDescUPP userUPP)             API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  DisposeOSLMarkUPP()
@@ -326,7 +326,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern void
-DisposeOSLMarkUPP(OSLMarkUPP userUPP)                         __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+DisposeOSLMarkUPP(OSLMarkUPP userUPP)                         API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  DisposeOSLAdjustMarksUPP()
@@ -337,7 +337,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern void
-DisposeOSLAdjustMarksUPP(OSLAdjustMarksUPP userUPP)           __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+DisposeOSLAdjustMarksUPP(OSLAdjustMarksUPP userUPP)           API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  InvokeOSLAccessorUPP()
@@ -356,7 +356,7 @@
   const AEDesc *  selectionData,
   AEDesc *        value,
   SRefCon         accessorRefcon,
-  OSLAccessorUPP  userUPP)                                    __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  OSLAccessorUPP  userUPP)                                    API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  InvokeOSLCompareUPP()
@@ -372,7 +372,7 @@
   const AEDesc *  obj1,
   const AEDesc *  obj2,
   Boolean *       result,
-  OSLCompareUPP   userUPP)                                    __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  OSLCompareUPP   userUPP)                                    API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  InvokeOSLCountUPP()
@@ -388,7 +388,7 @@
   DescType        containerClass,
   const AEDesc *  container,
   long *          result,
-  OSLCountUPP     userUPP)                                    __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  OSLCountUPP     userUPP)                                    API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  InvokeOSLDisposeTokenUPP()
@@ -401,7 +401,7 @@
 extern OSErr
 InvokeOSLDisposeTokenUPP(
   AEDesc *            unneededToken,
-  OSLDisposeTokenUPP  userUPP)                                __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  OSLDisposeTokenUPP  userUPP)                                API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  InvokeOSLGetMarkTokenUPP()
@@ -416,7 +416,7 @@
   const AEDesc *      dContainerToken,
   DescType            containerClass,
   AEDesc *            result,
-  OSLGetMarkTokenUPP  userUPP)                                __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  OSLGetMarkTokenUPP  userUPP)                                API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  InvokeOSLGetErrDescUPP()
@@ -429,7 +429,7 @@
 extern OSErr
 InvokeOSLGetErrDescUPP(
   AEDesc **         appDescPtr,
-  OSLGetErrDescUPP  userUPP)                                  __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  OSLGetErrDescUPP  userUPP)                                  API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  InvokeOSLMarkUPP()
@@ -444,7 +444,7 @@
   const AEDesc *  dToken,
   const AEDesc *  markToken,
   long            index,
-  OSLMarkUPP      userUPP)                                    __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  OSLMarkUPP      userUPP)                                    API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  InvokeOSLAdjustMarksUPP()
@@ -459,7 +459,7 @@
   long               newStart,
   long               newStop,
   const AEDesc *     markToken,
-  OSLAdjustMarksUPP  userUPP)                                 __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  OSLAdjustMarksUPP  userUPP)                                 API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 #if __MACH__
   #ifdef __cplusplus
@@ -530,7 +530,7 @@
  *    Non-Carbon CFM:   in ObjectSupportLib 1.0 and later
  */
 extern OSErr 
-AEObjectInit(void)                                            __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+AEObjectInit(void)                                            API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Not done by inline, but by direct linking into code.  It sets up the pack
@@ -554,7 +554,7 @@
   OSLGetMarkTokenUPP   myGetMarkTokenProc,
   OSLMarkUPP           myMarkProc,
   OSLAdjustMarksUPP    myAdjustMarksProc,
-  OSLGetErrDescUPP     myGetErrDescProcPtr)                   __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  OSLGetErrDescUPP     myGetErrDescProcPtr)                   API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -572,7 +572,7 @@
 AEResolve(
   const AEDesc *  objectSpecifier,
   short           callbackFlags,
-  AEDesc *        theToken)                                   __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEDesc *        theToken)                                   API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -592,7 +592,7 @@
   DescType         containerType,
   OSLAccessorUPP   theAccessor,
   SRefCon          accessorRefcon,
-  Boolean          isSysHandler)                              __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Boolean          isSysHandler)                              API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -611,7 +611,7 @@
   DescType         desiredClass,
   DescType         containerType,
   OSLAccessorUPP   theAccessor,
-  Boolean          isSysHandler)                              __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Boolean          isSysHandler)                              API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -631,7 +631,7 @@
   DescType          containerType,
   OSLAccessorUPP *  accessor,
   SRefCon *         accessorRefcon,
-  Boolean           isSysHandler)                             __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Boolean           isSysHandler)                             API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -646,7 +646,7 @@
  *    Non-Carbon CFM:   in ObjectSupportLib 1.0 and later
  */
 extern OSErr 
-AEDisposeToken(AEDesc * theToken)                             __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+AEDisposeToken(AEDesc * theToken)                             API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -667,7 +667,7 @@
   DescType        containerClass,
   DescType        keyForm,
   const AEDesc *  keyData,
-  AEDesc *        token)                                      __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEDesc *        token)                                      API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
diff -ruN /tmp/59329-18111/CoreServices.framework/Frameworks/AE.framework/Headers/AEPackObject.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AEPackObject.h
--- /tmp/59329-18111/CoreServices.framework/Frameworks/AE.framework/Headers/AEPackObject.h	2019-06-05 16:02:18.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AEPackObject.h	2019-05-18 17:49:24.000000000 -0700
@@ -22,7 +22,7 @@
 
 
 
-#include <Availability.h>
+#include <os/availability.h>
 
 #if PRAGMA_ONCE
 #pragma once
@@ -47,7 +47,7 @@
 extern OSErr 
 CreateOffsetDescriptor(
   long      theOffset,
-  AEDesc *  theDescriptor)                                    __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEDesc *  theDescriptor)                                    API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -67,7 +67,7 @@
   AEDesc *   operand1,
   AEDesc *   operand2,
   Boolean    disposeInputs,
-  AEDesc *   theDescriptor)                                   __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEDesc *   theDescriptor)                                   API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -86,7 +86,7 @@
   AEDescList *  theLogicalTerms,
   DescType      theLogicOperator,
   Boolean       disposeInputs,
-  AEDesc *      theDescriptor)                                __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEDesc *      theDescriptor)                                API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -108,7 +108,7 @@
   DescType   keyForm,
   AEDesc *   keyData,
   Boolean    disposeInputs,
-  AEDesc *   objSpecifier)                                    __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEDesc *   objSpecifier)                                    API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -127,7 +127,7 @@
   AEDesc *  rangeStart,
   AEDesc *  rangeStop,
   Boolean   disposeInputs,
-  AEDesc *  theDescriptor)                                    __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  AEDesc *  theDescriptor)                                    __API_AVAILABLE(macos(10.0));
 
 
 
diff -ruN /tmp/59329-18111/CoreServices.framework/Frameworks/AE.framework/Headers/AERegistry.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AERegistry.h
--- /tmp/59329-18111/CoreServices.framework/Frameworks/AE.framework/Headers/AERegistry.h	2019-06-05 16:02:18.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AERegistry.h	2019-05-18 17:49:24.000000000 -0700
@@ -26,7 +26,7 @@
 
 
 
-#include <Availability.h>
+#include <os/availability.h>
 
 #if PRAGMA_ONCE
 #pragma once
diff -ruN /tmp/59329-18111/CoreServices.framework/Frameworks/AE.framework/Headers/AEUserTermTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AEUserTermTypes.h
--- /tmp/59329-18111/CoreServices.framework/Frameworks/AE.framework/Headers/AEUserTermTypes.h	2019-06-05 16:02:18.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AEUserTermTypes.h	2019-05-18 17:49:24.000000000 -0700
@@ -21,7 +21,7 @@
 #endif
 
 
-#include <Availability.h>
+#include <os/availability.h>
 
 #if PRAGMA_ONCE
 #pragma once
diff -ruN /tmp/59329-18111/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h
--- /tmp/59329-18111/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h	2019-06-05 16:02:18.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h	2019-05-18 17:49:24.000000000 -0700
@@ -34,7 +34,7 @@
 
 
 
-#include <Availability.h>
+#include <os/availability.h>
 
 #if PRAGMA_ONCE
 #pragma once
@@ -131,7 +131,7 @@
   AEEventID           theAEEventID,
   AEEventHandlerUPP   handler,
   SRefCon             handlerRefcon,
-  Boolean             isSysHandler)                           __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Boolean             isSysHandler)                           API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -150,7 +150,7 @@
   AEEventClass        theAEEventClass,
   AEEventID           theAEEventID,
   AEEventHandlerUPP   handler,
-  Boolean             isSysHandler)                           __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Boolean             isSysHandler)                           API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -170,7 +170,7 @@
   AEEventID            theAEEventID,
   AEEventHandlerUPP *  handler,
   SRefCon *            handlerRefcon,
-  Boolean              isSysHandler)                          __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Boolean              isSysHandler)                          API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -194,7 +194,7 @@
 AEInstallSpecialHandler(
   AEKeyword           functionClass,
   AEEventHandlerUPP   handler,
-  Boolean             isSysHandler)                           __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Boolean             isSysHandler)                           API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -212,7 +212,7 @@
 AERemoveSpecialHandler(
   AEKeyword           functionClass,
   AEEventHandlerUPP   handler,
-  Boolean             isSysHandler)                           __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Boolean             isSysHandler)                           API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -230,7 +230,7 @@
 AEGetSpecialHandler(
   AEKeyword            functionClass,
   AEEventHandlerUPP *  handler,
-  Boolean              isSysHandler)                          __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  Boolean              isSysHandler)                          API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -254,7 +254,7 @@
 extern OSErr 
 AEManagerInfo(
   AEKeyword   keyWord,
-  long *      result)                                         __OSX_AVAILABLE_STARTING( __MAC_10_0, __IPHONE_NA );
+  long *      result)                                         API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -291,7 +291,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kAERemoteProcessURLKey                      __OSX_AVAILABLE_STARTING( __MAC_10_3, __IPHONE_NA );
+extern const CFStringRef kAERemoteProcessURLKey                      API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
  *  kAERemoteProcessNameKey
  *  
@@ -304,7 +304,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kAERemoteProcessNameKey                     __OSX_AVAILABLE_STARTING( __MAC_10_3, __IPHONE_NA );
+extern const CFStringRef kAERemoteProcessNameKey                     API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
  *  kAERemoteProcessUserIDKey
  *  
@@ -317,7 +317,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kAERemoteProcessUserIDKey                   __OSX_AVAILABLE_STARTING( __MAC_10_3, __IPHONE_NA );
+extern const CFStringRef kAERemoteProcessUserIDKey                   API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
  *  kAERemoteProcessProcessIDKey
  *  
@@ -330,7 +330,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kAERemoteProcessProcessIDKey                __OSX_AVAILABLE_STARTING( __MAC_10_3, __IPHONE_NA );
+extern const CFStringRef kAERemoteProcessProcessIDKey                API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  AERemoteProcessResolverContext
@@ -415,7 +415,7 @@
 extern AERemoteProcessResolverRef 
 AECreateRemoteProcessResolver(
   CFAllocatorRef   allocator,
-  CFURLRef         url)                                       __OSX_AVAILABLE_STARTING( __MAC_10_3, __IPHONE_NA );
+  CFURLRef         url)                                       API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -440,7 +440,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern void 
-AEDisposeRemoteProcessResolver(AERemoteProcessResolverRef ref) __OSX_AVAILABLE_STARTING( __MAC_10_3, __IPHONE_NA );
+AEDisposeRemoteProcessResolver(AERemoteProcessResolverRef ref) API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -483,7 +483,7 @@
 extern CFArrayRef 
 AERemoteProcessResolverGetProcesses(
   AERemoteProcessResolverRef   ref,
-  CFStreamError *              outError)                      __OSX_AVAILABLE_STARTING( __MAC_10_3, __IPHONE_NA );
+  CFStreamError *              outError)                      API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -541,7 +541,7 @@
   CFRunLoopRef                            runLoop,
   CFStringRef                             runLoopMode,
   AERemoteProcessResolverCallback         callback,
-  const AERemoteProcessResolverContext *  ctx)               /* can be NULL */ __OSX_AVAILABLE_STARTING( __MAC_10_3, __IPHONE_NA );
+  const AERemoteProcessResolverContext *  ctx)               /* can be NULL */ API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  AEDeterminePermissionToAutomateTarget()
@@ -594,7 +594,7 @@
  *      a Boolean; if true, and if this application does not yet have permission to send events to the target application, then
  *		prompt the user to obtain permission.  If false, do not prompt the user.
  */
-extern OSStatus AEDeterminePermissionToAutomateTarget( const AEAddressDesc* target, AEEventClass theAEEventClass, AEEventID theAEEventID, Boolean askUserIfNeeded ) __OSX_AVAILABLE_STARTING( __MAC_10_14, __IPHONE_NA );
+extern OSStatus AEDeterminePermissionToAutomateTarget( const AEAddressDesc* target, AEEventClass theAEEventClass, AEEventID theAEEventID, Boolean askUserIfNeeded ) API_AVAILABLE( macos(10.14) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 #if defined(__MAC_10_14) && __MAC_OS_X_VERSION_MIN_REQUIRED >= __MAC_10_14
 	

```