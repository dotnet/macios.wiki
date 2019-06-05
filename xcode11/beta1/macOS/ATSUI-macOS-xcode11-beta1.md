#ATSUI.framework

``` diff
diff -ruN /tmp/70810-24984ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSAvailability.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSAvailability.h
--- /tmp/70810-24984ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSAvailability.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSAvailability.h	2019-05-18 18:31:32.000000000 -0700
@@ -0,0 +1,29 @@
+//
+//  ATSAvailability.h
+//  ATSUI
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#ifndef __ATS_AVAILIBILITY__
+#define __ATS_AVAILIBILITY__
+
+// The "_R" variation of the macros is for "retroactive"
+// Functions declared with it were not deprecated until macOSLiberty, though they should have been by 10.4
+
+#undef ATS_AVAILABLE_BUT_DEPRECATED
+
+#if ATS_BUILDING_ATS
+
+#define ATS_AVAILABLE_BUT_DEPRECATED(m0,m1)
+#define ATS_AVAILABLE_BUT_DEPRECATED_R(m0,m1)
+
+#else
+
+#define ATS_AVAILABLE_BUT_DEPRECATED(m0,m1) API_DEPRECATED("No longer supported", macos(m0,m1))
+#define ATS_AVAILABLE_BUT_DEPRECATED_R(m0,m1) API_DEPRECATED("No longer supported", macos(m0,m1))
+
+#endif
+
+
+#endif /* __ATS_AVAILIBILITY__ */
diff -ruN /tmp/70810-24984ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicode.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicode.h
--- /tmp/70810-24984ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicode.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicode.h	2019-05-18 18:31:32.000000000 -0700
@@ -0,0 +1,37 @@
+/*
+     File:       QD/ATSUnicode.h
+ 
+     Contains:   Public interfaces for Apple Type Services for Unicode Imaging
+ 
+     Version:    Quickdraw-291~1
+ 
+     Copyright:  � 1997-2008 by Apple Computer, Inc., all rights reserved.
+ 
+     Bugs?:      For bug reports, consult the following page on
+                 the World Wide Web:
+ 
+                     http://developer.apple.com/bugreporter/
+ 
+*/
+#ifndef __ATSUNICODE__
+#define __ATSUNICODE__
+
+#ifndef __ATSUNICODETYPES__
+#include <ATSUI/ATSUnicodeTypes.h>
+#endif
+
+#ifndef __ATSUNICODEGLYPHS__
+#include <ATSUI/ATSUnicodeGlyphs.h>
+#endif
+
+#ifndef __ATSUNICODEFLATTENING__
+#include <ATSUI/ATSUnicodeFlattening.h>
+#endif
+
+#ifndef __ATSUNICODEDIRECTACCESS__
+#include <ATSUI/ATSUnicodeDirectAccess.h>
+#endif
+
+
+#endif /* __ATSUNICODE__ */
+
diff -ruN /tmp/70810-24984ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeDirectAccess.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeDirectAccess.h
--- /tmp/70810-24984ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeDirectAccess.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeDirectAccess.h	2019-05-18 18:31:32.000000000 -0700
@@ -0,0 +1,159 @@
+/*
+     File:       QD/ATSUnicodeDirectAccess.h
+ 
+     Contains:   Public Interfaces/Types for Low Level ATSUI
+ 
+     Version:    Quickdraw-291~1
+ 
+     Copyright:  � 2002-2008 by Apple Inc. all rights reserved.
+ 
+     Bugs?:      For bug reports, consult the following page on
+                 the World Wide Web:
+ 
+                     http://developer.apple.com/bugreporter/
+ 
+*/
+#ifndef __ATSUNICODEDIRECTACCESS__
+#define __ATSUNICODEDIRECTACCESS__
+
+#ifndef __ATSUNICODETYPES__
+#include <ATSUI/ATSUnicodeTypes.h>
+#endif
+
+
+/* ---------------------------------------------------------------------------- */
+/* Constants                                                                    */
+/* ---------------------------------------------------------------------------- */
+
+#include <AvailabilityMacros.h>
+
+#if PRAGMA_ONCE
+#pragma once
+#endif
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+
+/*
+ *  ATSUDirectDataSelector
+ *  
+ *  Summary:
+ *    These are the data selectors used in the
+ *    ATSUDirectGetLayoutDataArrayPtr function to get the needed layout
+ *    data array pointer.
+ */
+typedef UInt32 ATSUDirectDataSelector;
+enum {
+
+  /*
+   * Returns the parallel advance delta (delta X) array. (Array Type):
+   * Fixed (Return Time): Constant, unless creation is necessary, or
+   * unless requested by ATSUDirectGetLayoutDataArrayPtrFromTextLayout.
+   * (Creation): This array is created only on demand. Thus, if any
+   * changes are to be made iCreate should be set to true. If the array
+   * had not been previously allocated it will be allocated and
+   * zero-filled when iCreate is set to true.
+   */
+  kATSUDirectDataAdvanceDeltaFixedArray = 0,
+
+  /*
+   * Returns the parallel baseline delta (delta Y) array. (Array Type):
+   * Fixed (Return Time): Constant, unless creation is necessary, or
+   * unless requested by ATSUDirectGetLayoutDataArrayPtrFromTextLayout.
+   * (Creation): This array is created only on demand. Thus, if any
+   * changes are to be made iCreate should be set to true. If the array
+   * had not been previously allocated it will be allocated and
+   * zero-filled when iCreate is set to true.
+   */
+  kATSUDirectDataBaselineDeltaFixedArray = 1,
+
+  /*
+   * Returns the parallel device delta array for device- specific
+   * tweaking. This is an array of values which are used to adjust
+   * truncated fractional values for devices that do not accept
+   * fractional positioning. It is also used to provide precise
+   * positioning for connected scripts. (Array Type): SInt16 (Return
+   * Time): Constant, unless creation is necessary, or unless requested
+   * by ATSUDirectGetLayoutDataArrayPtrFromTextLayout. (Creation): This
+   * array is created only on demand. Thus, if any changes are to be
+   * made iCreate should be set to true. If the array had not been
+   * previously allocated it will be allocated and zero-filled when
+   * iCreate is set to true.
+   */
+  kATSUDirectDataDeviceDeltaSInt16Array = 2,
+
+  /*
+   * Returns the parallel style index array. The indexes setting in the
+   * array are indexes into the the StyleSetting array, which can be
+   * obtained using the
+   * kATSUDirectDataStyleSettingATSUStyleSettingRefArray below. (Array
+   * Type): UInt16 (Return Time): Constant, unless creation is
+   * necessary, or unless requested by
+   * ATSUDirectGetLayoutDataArrayPtrFromTextLayout. (Creation): This
+   * array is created only on demand. Thus, if any changes are to be
+   * made iCreate should be set to true. If the array had not been
+   * previously allocated it will be allocated and zero-filled when
+   * iCreate is set to true.
+   */
+  kATSUDirectDataStyleIndexUInt16Array = 3,
+
+  /*
+   * Returns the style setting ref array. (Array Type):
+   * ATSUStyleSettingRef (Return Time): Linear, based on the number of
+   * styles applied to the given line. (Creation): This array is always
+   * present if the layout has any text assigned to it at all. Setting
+   * iCreate has no effect.
+   */
+  kATSUDirectDataStyleSettingATSUStyleSettingRefArray = 4,
+
+  /*
+   * Returns the ATSLayoutRecord, version 1 array. This should not be
+   * used directly at all. Rather, use the
+   * kATSUDirectDataLayoutRecordATSLayoutRecordCurrent selector below.
+   * This will ensure that the code will always be using the most
+   * current version of the ATSLayoutRecord, should there ever be a
+   * change. ATSUI will only ensure the most efficient processing will
+   * occur for the latest version of ATSLayoutRecord. (Array Type):
+   * ATSLayoutRecord, version 1 (Return Time): Constant, unless
+   * creation is necessary, or unless requested by
+   * ATSUDirectGetLayoutDataArrayPtrFromTextLayout. (Creation): This
+   * array is always present if the layout has any text assigned to it
+   * at all. Setting iCreate has no effect
+   */
+  kATSUDirectDataLayoutRecordATSLayoutRecordVersion1 = 100,
+
+  /*
+   * Returns the ATSLayoutRecord. This will return the most current
+   * version of the ATSLayoutRecord, and the one that's defined in this
+   * file. Always use kATSUDirectDataLayoutRecordATSLayoutRecordCurrent
+   * to get the array of ATSLayoutRecords. (Array Type):
+   * ATSLayoutRecord (Return Time): Constant, unless creation is
+   * necessary, or unless requested by
+   * ATSUDirectGetLayoutDataArrayPtrFromTextLayout. (Creation): This
+   * array is always present if the layout has any text assigned to it
+   * at all. Setting iCreate has no effect.
+   */
+  kATSUDirectDataLayoutRecordATSLayoutRecordCurrent = kATSUDirectDataLayoutRecordATSLayoutRecordVersion1
+};
+
+/* ---------------------------------------------------------------------------- */
+/* Data Types                                                                   */
+/* ---------------------------------------------------------------------------- */
+
+/*
+ *  ATSUStyleSettingRef
+ *  
+ *  Summary:
+ *    A reference to a style setting object that represents an
+ *    ATSUStyle plus any cached/set information about that style.
+ */
+typedef struct LLCStyleInfo*            ATSUStyleSettingRef;
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* __ATSUNICODEDIRECTACCESS__ */
+
diff -ruN /tmp/70810-24984ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeDrawing.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeDrawing.h
--- /tmp/70810-24984ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeDrawing.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeDrawing.h	2019-05-18 18:31:32.000000000 -0700
@@ -0,0 +1,24 @@
+/*
+     File:       QD/ATSUnicodeDrawing.h
+ 
+     Contains:   ATSUI drawing, measuring, and highlighting functions.
+ 
+     Version:    Quickdraw-291~1
+ 
+     Copyright:  � 2003-2008 by Apple Inc. all rights reserved.
+ 
+     Bugs?:      For bug reports, consult the following page on
+                 the World Wide Web:
+ 
+                     http://developer.apple.com/bugreporter/
+ 
+*/
+#ifndef __ATSUNICODEDRAWING__
+#define __ATSUNICODEDRAWING__
+
+#ifndef __ATSUNICODETYPES__
+#include <ATSUI/ATSUnicodeTypes.h>
+#endif
+
+#endif /* __ATSUNICODEDRAWING__ */
+
diff -ruN /tmp/70810-24984ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeFlattening.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeFlattening.h
--- /tmp/70810-24984ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeFlattening.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeFlattening.h	2019-05-18 18:31:31.000000000 -0700
@@ -0,0 +1,507 @@
+/*
+     File:       QD/ATSUnicodeFlattening.h
+ 
+     Contains:   Public interfaces for Apple Type Services for Unicode Imaging
+ 
+     Version:    Quickdraw-291~1
+ 
+     Copyright:  � 2002-2008 by Apple Inc. all rights reserved.
+ 
+     Bugs?:      For bug reports, consult the following page on
+                 the World Wide Web:
+ 
+                     http://developer.apple.com/bugreporter/
+ 
+*/
+#ifndef __ATSUNICODEFLATTENING__
+#define __ATSUNICODEFLATTENING__
+
+#ifndef __ATSUNICODETYPES__
+#include <ATSUI/ATSUnicodeTypes.h>
+#endif
+
+
+/* ---------------------------------------------------------------------------- */
+/* Constants                                                                    */
+/* ---------------------------------------------------------------------------- */
+/*
+   ATSUFlattenedDataStreamFormat is used to inform the APIs which flatten and
+   unflatten style runs exactly what type of data that they should be generating
+   or parsing.
+*/
+
+#include <AvailabilityMacros.h>
+
+#if PRAGMA_ONCE
+#pragma once
+#endif
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+#pragma pack(push, 2)
+
+typedef UInt32 ATSUFlattenedDataStreamFormat;
+enum {
+  kATSUDataStreamUnicodeStyledText = 'ustl'
+};
+
+
+/*
+   ATSUFlattenStyleRunOptions is a bitfield list of options that can be passed
+   into the ATSUFlattenStyleRunsToStream API. Currently, there are no options. 
+   This is here for future expansion.
+*/
+typedef UInt32 ATSUFlattenStyleRunOptions;
+enum {
+  kATSUFlattenOptionNoOptionsMask = 0x00000000
+};
+
+/*
+   ATSUUnFlattenStyleRunOptions is a bitfield list of options that can be passed
+   into the ATSUUnFlattenStyleRunsToStream API. Currently, there are no options. 
+   This is here for future expansion.
+*/
+typedef UInt32 ATSUUnFlattenStyleRunOptions;
+enum {
+  kATSUUnFlattenOptionNoOptionsMask = 0x00000000
+};
+
+
+/* ---------------------------------------------------------------------------- */
+/* Data Types                                                                   */
+/* ---------------------------------------------------------------------------- */
+
+/*
+   ATSUStyleRunInfo is a structure that contains an index into an array of 
+   unique ATSUStyle objects as well as the length of the run that the style run 
+   object covers. This structure is utilized by ATSUUnflattenStyleRunsFromStream() 
+   to return the style run info to the caller. 
+*/
+struct ATSUStyleRunInfo {
+  UInt32              runLength;
+  UInt32              styleObjectIndex;
+};
+typedef struct ATSUStyleRunInfo         ATSUStyleRunInfo;
+/* ---------------------------------------------------------------------------- */
+/* 'ustl' structure data structures and definitions                             */
+/* ---------------------------------------------------------------------------- */
+/*
+   The 'ustl' data structure follows this format:
+   1. Main Data Structure Block Header
+   2. Flattened Text Layout Data
+   3. Flattened Style Run Data
+   4. Flattened Style Data
+   Per the 'ustl' spec, these structures should maintain four-byte alignment. 
+   For things that are variable width (such as font names), padding bytes must
+   be added to ensure that this alignment is always kept.
+*/
+
+/*
+   structure versioning - the version of the 'ustl' that the ATSUI parsing
+   and generating functions will handle is version 2 or greater. Earlier
+   versions were not completly specified and have been obsoleted.
+*/
+enum {
+  kATSFlatDataUstlVersion0      = 0,
+  kATSFlatDataUstlVersion1      = 1,
+  kATSFlatDataUstlVersion2      = 2,
+  kATSFlatDataUstlCurrentVersion = kATSFlatDataUstlVersion2
+};
+
+/* ------------------ */
+/* Block 1 Structures */
+/* ------------------ */
+
+/*
+   This is the main data structure block header. It describes the rest
+   of the data and how it is structured.
+*/
+struct ATSFlatDataMainHeaderBlock {
+
+                                              /* the 'ustl' version number. This needs to be the first item in the*/
+                                              /* data block do as not to confuse parsers of earlier (and possibly*/
+                                              /* later) versions of the spec *|*/
+  UInt32              version;
+
+                                              /* the total size of the stream in bytes, including the four bytes in*/
+                                              /* the version above*/
+  UInt32              sizeOfDataBlock;
+
+                                              /* offset from the beginning of the stream to the flattened text layout data.*/
+                                              /* This can be set to 0 if there are no text layouts stored in the stream.*/
+  UInt32              offsetToTextLayouts;
+
+                                              /* offset from the beginning of the stream to the flattened style run data. */
+                                              /* This can be set to 0 if there is no flattened style run data in the stream*/
+  UInt32              offsetToStyleRuns;
+
+                                              /* offset to the flattened style list data. This can be set to 0 if there*/
+                                              /* is no flattened style list data*/
+  UInt32              offsetToStyleList;
+};
+typedef struct ATSFlatDataMainHeaderBlock ATSFlatDataMainHeaderBlock;
+/* ------------------ */
+/* Block 2 Structures */
+/* ------------------ */
+/*
+   The Block 2 Structures are not currently used by any of ATSUI's internal parsing
+   or packing routines. They are, however, part of the 'ustl' standard and are put
+   here for developer conveniance, as well as to properly define the standard.
+*/
+
+/*
+   This is the header that is attached to each flattened text layout. The
+   number of flattened text layouts in the stucture is specified by the
+   ATSFlatDataTextLayoutHeader structure that is below.
+*/
+struct ATSFlatDataTextLayoutDataHeader {
+
+                                              /* the total size of this particular flattened text layout, including any*/
+                                              /* padding bytes and such. */
+  UInt32              sizeOfLayoutData;
+
+                                              /* the number of characters covered by this flattened text layout*/
+  UInt32              textLayoutLength;
+
+                                              /* the byte offset relative to the start of this structure to the flattened*/
+                                              /* layout control data. This can be set to zero if there are no layout*/
+                                              /* controls.*/
+  UInt32              offsetToLayoutControls;
+
+                                              /* the byte offset, relative to the start of this structure to the*/
+                                              /* flattened line info. This can be set to zero if there is no line info */
+                                              /* in this layout.*/
+  UInt32              offsetToLineInfo;
+
+                                              /* if the offsetToLayoutControls is non-zero, then following this block*/
+                                              /* there will be a ATSFlattenedLayoutDataFlattenedLayoutControlsHeader*/
+                                              /* followed by an array of ATSFlattenedLayoutDataFlattenedLayoutControls*/
+                                              /* structures. If the offsetToLineInfo is non-zero, then following the*/
+                                              /* flattened layout controls will be a ATSFlatDataLineInfoHeader*/
+                                              /* structure.*/
+};
+typedef struct ATSFlatDataTextLayoutDataHeader ATSFlatDataTextLayoutDataHeader;
+/*
+   This is the the main header for block 2. If there is a block 2, then there
+   needs to be one of these. This structure is what the offsetToTextLayouts
+   points to in block 1.
+*/
+struct ATSFlatDataTextLayoutHeader {
+
+                                              /* the total number of flattened text layouts stored in this block.*/
+                                              /* This must be non-zero, as if there were no flattened text layouts, the*/
+                                              /* entire block 2 would not exist*/
+  UInt32              numFlattenedTextLayouts;
+
+                                              /* first of possibly many flattened text layouts. There should be one of*/
+                                              /* these for each flattened text layout as determined by the*/
+                                              /* numFlattenedTextLayouts above. */
+  ATSFlatDataTextLayoutDataHeader  flattenedTextLayouts[1];
+};
+typedef struct ATSFlatDataTextLayoutHeader ATSFlatDataTextLayoutHeader;
+/*
+   This is the header for the flattened layout controls structure. This is
+   the structure that a non-zero offsetToLayoutControls points to in the
+   ATSFlatDataTextLayoutDataHeader
+*/
+struct ATSFlatDataLayoutControlsDataHeader {
+
+                                              /* the number of flattened layout controls. It is suggested that there be*/
+                                              /* at least one layout control to output the line direction for the layout*/
+  UInt32              numberOfLayoutControls;
+
+                                              /* first of possibly many flattened layout controls. There should be one */
+                                              /* of these for each layout control as determined by the*/
+                                              /* numberOfLayoutControls above. Of course, if there are no layout controls,*/
+                                              /* then this structure shouldn't even exist. Each attribute info structure*/
+                                              /* in the array could be followed by additional padding bytes in order*/
+                                              /* to maintain four-byte alignment. These padding bytes are not to be*/
+                                              /* included in the fValueSize member of each structure. */
+  ATSUAttributeInfo   controlArray[1];
+};
+typedef struct ATSFlatDataLayoutControlsDataHeader ATSFlatDataLayoutControlsDataHeader;
+struct ATSFlatDataLineInfoData {
+
+                                              /* the length of this particular line in UniChars*/
+  UInt32              lineLength;
+
+                                              /* the number of line controls applied to this line. This can be set*/
+                                              /* to zero if there are no special line controls applied to this line.*/
+  UInt32              numberOfLineControls;
+
+                                              /* the numberOfLineControls is non-zero, then following this structure*/
+                                              /* must be an array of ATSUAttributeInfo structures. There must be one*/
+                                              /* ATSUAttributeInfo structure for each numberOfLineControls above.*/
+};
+typedef struct ATSFlatDataLineInfoData  ATSFlatDataLineInfoData;
+/*
+   This structure is the main data header for the flattened line info data. This
+   is what a non-zero offsetToLineInfo points to in the 
+   ATSFlatDataTextLayoutDataHeader structure above.
+*/
+struct ATSFlatDataLineInfoHeader {
+
+                                              /* the number of flattened line info structures that are stored in this*/
+                                              /* block. This value should really be equal to the number of soft line*/
+                                              /* breaks in the layout + 1. Of course if numberOfLines is zero, then*/
+                                              /* this structure shouldn't even be used.*/
+  UInt32              numberOfLines;
+
+                                              /* the first in a array of ATSFlatDataLineInfoData structures. There*/
+                                              /* needs to be a ATSFlatDataLineInfoData for each numberOfLines*/
+                                              /* specified above.*/
+  ATSFlatDataLineInfoData  lineInfoArray[1];
+};
+typedef struct ATSFlatDataLineInfoHeader ATSFlatDataLineInfoHeader;
+/* ------------------ */
+/* Block 3 Structures */
+/* ------------------ */
+/*
+   The block 3 structures are used by ATSUI style run flattening and parsing
+   functions, ATSUFlattenStyleRunsToStream and ATSUUnflattenStyleRunsFromStream
+   to represent flattened style run information. These structures go hand and
+   hand with the block 4 structures.
+*/
+
+/*
+   This is the data header that appears before the style run data structures.
+   This structure is what a non-zero offsetToStyleRuns in the
+   ATSFlatDataMainHeaderBlock points to in block 1.
+*/
+struct ATSFlatDataStyleRunDataHeader {
+
+                                              /* the number of style run data structures stored in this block*/
+  UInt32              numberOfStyleRuns;
+
+                                              /* the first in an array of ATSUStyleRunInfo structures. There needs to*/
+                                              /* be a ATSUStyleRunInfo structure for each numberOfStyleRuns specified*/
+                                              /* above. This structure is defined in ATSUnicode.h*/
+  ATSUStyleRunInfo    styleRunArray[1];
+};
+typedef struct ATSFlatDataStyleRunDataHeader ATSFlatDataStyleRunDataHeader;
+/* ------------------ */
+/* Block 4 Structures */
+/* ------------------ */
+/*
+   The block 4 structures store flattened ATSUStyle objects. This too, is
+   currently used by the ATSUI style run flattening and parsing functions,
+   ATSUFlattenStyleRunsToStream and ATSUUnflattenStyleRunsFromStream. 
+*/
+
+/*
+   this structure forms the beginning of an individually flattened ATSUStyle
+   object. 
+*/
+struct ATSFlatDataStyleListStyleDataHeader {
+
+                                              /* the size of this flattened style object, including these four bytes and*/
+                                              /* any padding bytes at the end of the structure. Basically, this can be*/
+                                              /* used to determine where the next structure in the array begins.*/
+  UInt32              sizeOfStyleInfo;
+
+                                              /* the number of attributes set in this flattened style object. This should */
+                                              /* be at least one for the font data, although it can be 0 if this is to be*/
+                                              /* unspecfied.*/
+  UInt32              numberOfSetAttributes;
+
+                                              /* the number of font features set in the flattened style object. This can*/
+                                              /* be set to 0 if there are no font features set in the style object. */
+  UInt32              numberOfSetFeatures;
+
+                                              /* the number of font variations set in the flattened style object. This*/
+                                              /* can be set to 0 if there are no font variations set in the style object.*/
+  UInt32              numberOfSetVariations;
+
+                                              /* after this structure header, there is the following data in this block:*/
+
+                                              /* 1. if the numberOfSetAttributes is non-zero, then there will be an*/
+                                              /*       array of ATSUAttributeInfo structures immediately following the*/
+                                              /*       above header data to store the style attributes. This is a variable*/
+                                              /*       structure array. There must be one ATSUAttributeInfo for*/
+                                              /*       for each numberOfSetAttributes. If numberOfSetAttributes is zero,*/
+                                              /*       then skip to the next data section 2.*/
+
+                                              /* 2. if the numberOfSetFeatures is non-zero, then there will be an array*/
+                                              /*       of ATSFlatDataStyleListFeatureData structures immediately after*/
+                                              /*       the ATSUAttributeInfo array above (if any). There must be one*/
+                                              /*       ATSFlatDataStyleListFeatureData structure for each */
+                                              /*       numberOfSetFeatures set in the header above. If numberOfSetFeatures*/
+                                              /*       is zero, then skip to the next data section 3.*/
+
+                                              /* 3. if the numberOfSetVariations is non-zero, then there will be an*/
+                                              /*       array of ATSFlatDataStyleListVariationData immediately after the*/
+                                              /*       ATSFlatDataStyleListFeatureData array above (if any). There must be*/
+                                              /*       one ATSFlatDataStyleListVariationData structure for each */
+                                              /*       numberOfSetVariations set in the header above.*/
+};
+typedef struct ATSFlatDataStyleListStyleDataHeader ATSFlatDataStyleListStyleDataHeader;
+/*
+   this structure is the main header for this block. This structure is what a
+   non-zero offsetToStyleList in the ATSFlatDataMainHeaderBlock points to in
+   block 1.
+*/
+struct ATSFlatDataStyleListHeader {
+
+                                              /* the total number of flattened style objects stored in this block*/
+  UInt32              numberOfStyles;
+
+                                              /* the first in an array of flattned style entries. The data stored*/
+                                              /* in them is variably sized, so a simply array access won't do for*/
+                                              /* iterating through these. However, there must be one of these*/
+                                              /* ATSFlatDataStyleListStyleDataHeader structures for each */
+                                              /* numberOfStyles above.*/
+  ATSFlatDataStyleListStyleDataHeader  styleDataArray[1];
+
+};
+typedef struct ATSFlatDataStyleListHeader ATSFlatDataStyleListHeader;
+/*
+   this structure stores flattened font feature data. An array of these comes
+   after the array of font data attributes (if any) if the numberOfSetFeatures is
+   non-zero. There must be one of these structures for each numberOfSetFeatures.
+*/
+struct ATSFlatDataStyleListFeatureData {
+
+                                              /* the font feature type*/
+  ATSUFontFeatureType  theFeatureType;
+
+                                              /* the font feature selector*/
+  ATSUFontFeatureSelector  theFeatureSelector;
+};
+typedef struct ATSFlatDataStyleListFeatureData ATSFlatDataStyleListFeatureData;
+/*
+   this structure stores the flattened font variation data. An array of these 
+   comes after the array of ATSFlatDataStyleListFeatureData structures (if any) 
+   if the numberOfSetVariations is non-zero. There must be one of these
+   structures for each numberOfSetFeatures.
+*/
+struct ATSFlatDataStyleListVariationData {
+
+                                              /* the variation axis*/
+  ATSUFontVariationAxis  theVariationAxis;
+
+                                              /* the variation value*/
+  ATSUFontVariationValue  theVariationValue;
+};
+typedef struct ATSFlatDataStyleListVariationData ATSFlatDataStyleListVariationData;
+/* ------------------------ */
+/* Flattened Font Data Info */
+/* ------------------------ */
+/*
+   This is somewhat of an addendum to the 'ustl' structure above. These flattened 
+   data structures are stored in block 4 as a font attribute with the attribute 
+   tag of kATSUFontTag. They can store font data in a few different ways, such as
+   by a FontSync reference or by simple raw font name data. Just as with the 
+   'ustl' above, this structure must maintain four byte alignment.
+*/
+
+
+/* these are the currenly supported font specifiers. */
+typedef UInt32 ATSFlatDataFontSpeciferType;
+enum {
+                                        /* this specifier allows the storage of font data based on name data. This*/
+                                        /* uses the stuctures below to store the actual data itself.*/
+  kATSFlattenedFontSpecifierRawNameData = 'namd'
+};
+
+/*
+   this is the main header for the font data. It dictates what type of data
+   is stored. The actual data stored must match the type specified by the
+   nameSpecType. 
+*/
+struct ATSFlatDataFontNameDataHeader {
+
+                                              /* the type of data that is flattened in this structure*/
+  ATSFlatDataFontSpeciferType  nameSpecifierType;
+
+                                              /* the size of the data that is flattened in this structre, not including */
+                                              /* any padding bytes that may be necessary to achive the four byte */
+                                              /* alignment of the data, unless they are specified as part of structure, */
+                                              /* such as with the ATSFlatDataFontSpecRawNameData structure.*/
+  UInt32              nameSpecifierSize;
+
+                                              /* after this header comes the flattened font name data which matches*/
+                                              /* the type specified by the nameSpecifierType above. For instance, if */
+                                              /* the nameSpecType is kATSFlattenedFontNameSpecifierRawNameData, the*/
+                                              /* structure that immediately follows this would be a*/
+                                              /* ATSFlatDataFontNameRawNameDataHeader structure. */
+
+};
+typedef struct ATSFlatDataFontNameDataHeader ATSFlatDataFontNameDataHeader;
+/*
+   the next two structures are only used when the nameSpecType is set to
+   kATSFlattenedFontSpecifierRawNameData. They are setup to store multiple
+   font name table entries for the purposes of reconstructing an ATSUFontID
+   for (hopefully) the same font some time in the future.
+*/
+/* this is the structure in which raw font name data is actually stored. */
+struct ATSFlatDataFontSpecRawNameData {
+
+                                              /* the type of name being specified*/
+  FontNameCode        fontNameType;
+
+                                              /* the platform type of the font name, whether it be Unicode, Mac, etc.  */
+                                              /* This should be specified if known. If not known, then specify*/
+                                              /* kFontNoPlatform, but then all matching will be done based on the first*/
+                                              /* font in the name table matching the other parameters.*/
+  FontPlatformCode    fontNamePlatform;
+
+                                              /* the script code of the font�s name based on the platform that was passed*/
+                                              /* in above. If set to kFontNoScript, then the name will be matched based*/
+                                              /* on the first font in the name table matching the other font name*/
+                                              /* parameters.*/
+  FontScriptCode      fontNameScript;
+
+                                              /* the language of the font name. If set to kFontNoLanguage, then the name */
+                                              /* will be matched based on the first font in the name table matching the*/
+                                              /* other font name parameters.*/
+  FontLanguageCode    fontNameLanguage;
+
+                                              /* the length of the font name in bytes, not including any padding bytes*/
+                                              /* added to maintain the four byte alignment*/
+  UInt32              fontNameLength;
+
+                                              /* after the name length comes the actual font name data itself, plus any*/
+                                              /* padding bytes needed to maintain the four byte alignment.*/
+
+};
+typedef struct ATSFlatDataFontSpecRawNameData ATSFlatDataFontSpecRawNameData;
+/*
+   this is a header structure that defines some things constant throughout
+   the entire search for the font name, as well as the array of
+   ATSFlatDataFontNameData structures. In order to gaurantee that the same font 
+   will be used, more than one name specifer should be stored. The standard ATSUI
+   style run flattening and parsing functions, ATSUFlattenStyleRunsToStream and
+   ATSUUnflattenStyleRunsFromStream. These will store both the font's full name
+   (kFontFullName) as well as the font's manufacturer name (kFontManufacturerName)
+   and match fonts based on both of
+   these. 
+*/
+struct ATSFlatDataFontSpecRawNameDataHeader {
+
+                                              /* the number of flattened font names. There must be at least one flattened */
+                                              /* font name, otherwise the structure is malformed.*/
+  UInt32              numberOfFlattenedNames;
+
+                                              /* the first in an array of possibly many font name specifiers - depending*/
+                                              /* on how specific the caller wants this. There must be one */
+                                              /* ATSFlatDataFontNameData structure for each numberOfFlattenedNames*/
+                                              /* above.*/
+  ATSFlatDataFontSpecRawNameData  nameDataArray[1];
+
+};
+typedef struct ATSFlatDataFontSpecRawNameDataHeader ATSFlatDataFontSpecRawNameDataHeader;
+/* ---------------------------------------------------------------------------- */
+/* Style Flattening and Parsing Functions                                       */
+/* ---------------------------------------------------------------------------- */
+
+
+#pragma pack(pop)
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* __ATSUNICODEFLATTENING__ */
+
diff -ruN /tmp/70810-24984ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeFonts.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeFonts.h
--- /tmp/70810-24984ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeFonts.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeFonts.h	2019-05-18 18:31:32.000000000 -0700
@@ -0,0 +1,24 @@
+/*
+     File:       QD/ATSUnicodeFonts.h
+ 
+     Contains:   ATSUI font handling functions.
+ 
+     Version:    Quickdraw-291~1
+ 
+     Copyright:  � 2003-2008 by Apple Inc. all rights reserved.
+ 
+     Bugs?:      For bug reports, consult the following page on
+                 the World Wide Web:
+ 
+                     http://developer.apple.com/bugreporter/
+ 
+*/
+#ifndef __ATSUNICODEFONTS__
+#define __ATSUNICODEFONTS__
+
+#ifndef __ATSUNICODETYPES__
+#include <ATSUI/ATSUnicodeTypes.h>
+#endif
+
+#endif /* __ATSUNICODEFONTS__ */
+
diff -ruN /tmp/70810-24984ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeGlyphs.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeGlyphs.h
--- /tmp/70810-24984ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeGlyphs.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeGlyphs.h	2019-05-18 18:31:31.000000000 -0700
@@ -0,0 +1,275 @@
+/*
+     File:       QD/ATSUnicodeGlyphs.h
+ 
+     Contains:   ATSUI glyph handling functions.
+ 
+     Version:    Quickdraw-291~1
+ 
+     Copyright:  � 2003-2008 by Apple Inc. all rights reserved.
+ 
+     Bugs?:      For bug reports, consult the following page on
+                 the World Wide Web:
+ 
+                     http://developer.apple.com/bugreporter/
+ 
+*/
+#ifndef __ATSUNICODEGLYPHS__
+#define __ATSUNICODEGLYPHS__
+
+#ifndef __ATSUNICODETYPES__
+#include <ATSUI/ATSUnicodeTypes.h>
+#endif
+
+
+/* ---------------------------------------------------------------------------- */
+/* ATSUI glyph metrics                                                          */
+/* ---------------------------------------------------------------------------- */
+
+#include <AvailabilityMacros.h>
+
+#if PRAGMA_ONCE
+#pragma once
+#endif
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+/*
+ *  ATSQuadraticNewPathProcPtr
+ *  
+ *  Discussion:
+ *    A pointer to a client supplied callback function for handling
+ *    glyph curve drawing operations. This callback handles operations
+ *    to start a new drawing path.
+ *  
+ *  Parameters:
+ *    
+ *    callBackDataPtr:
+ *      A pointer to any application specific data that may have been
+ *      passed to the callbacks through the iCallbackDataPtr parameter
+ *      of the ATSUGlyphGetQuadraticPaths function.
+ *  
+ *  Result:
+ *    Return status. Pass any errors you wish to propagate back to the
+ *    original caller of ATSUGlyphGetQuadraticPaths through this return
+ *    value. Note that any nonzero result from this callback will halt
+ *    the curve drawing process.
+ */
+typedef CALLBACK_API( OSStatus , ATSQuadraticNewPathProcPtr )(void * callBackDataPtr);
+typedef STACK_UPP_TYPE(ATSQuadraticNewPathProcPtr)              ATSQuadraticNewPathUPP;
+
+
+/*
+ *  ATSQuadraticLineProcPtr
+ *  
+ *  Discussion:
+ *    A pointer to a client supplied callback function for handling
+ *    glyph curve drawing operations. This callback handles operations
+ *    to draw straight lines.
+ *  
+ *  Parameters:
+ *    
+ *    pt1:
+ *      The starting point of the line.
+ *    
+ *    pt2:
+ *      The end point of the line.
+ *    
+ *    callBackDataPtr:
+ *      A pointer to any application specific data that may have been
+ *      passed to the callbacks through the iCallbackDataPtr parameter
+ *      of the ATSUGlyphGetQuadraticPaths function.
+ *  
+ *  Result:
+ *    Return status. Pass any errors you wish to propagate back to the
+ *    original caller of ATSUGlyphGetQuadraticPaths through this return
+ *    value. Note that any nonzero result from this callback will halt
+ *    the curve drawing process.
+ */
+typedef CALLBACK_API( OSStatus , ATSQuadraticLineProcPtr )(const Float32Point *pt1, const Float32Point *pt2, void *callBackDataPtr);
+typedef STACK_UPP_TYPE(ATSQuadraticLineProcPtr)                 ATSQuadraticLineUPP;
+
+
+/*
+ *  ATSQuadraticCurveProcPtr
+ *  
+ *  Discussion:
+ *    A pointer to a client supplied callback function for handling
+ *    glyph curve drawing operations. This callback handles operations
+ *    to draw curves. The curve is a quadratic patch specified by a
+ *    start point (pt1), and end point (pt2), and a single control
+ *    point (controlPt).
+ *  
+ *  Parameters:
+ *    
+ *    pt1:
+ *      The starting point of the curve.
+ *    
+ *    controlPt:
+ *      The off-curve control point.
+ *    
+ *    pt2:
+ *      The end point of the curve.
+ *    
+ *    callBackDataPtr:
+ *      A pointer to any application specific data that may have been
+ *      passed to the callbacks through the iCallbackDataPtr parameter
+ *      of the ATSUGlyphGetQuadraticPaths function.
+ *  
+ *  Result:
+ *    Return status. Pass any errors you wish to propagate back to the
+ *    original caller of ATSUGlyphGetQuadraticPaths through this return
+ *    value. Note that any nonzero result from this callback will halt
+ *    the curve drawing process.
+ */
+typedef CALLBACK_API( OSStatus , ATSQuadraticCurveProcPtr )(const Float32Point *pt1, const Float32Point *controlPt, const Float32Point *pt2, void *callBackDataPtr);
+typedef STACK_UPP_TYPE(ATSQuadraticCurveProcPtr)                ATSQuadraticCurveUPP;
+
+/*
+ *  ATSQuadraticClosePathProcPtr
+ *  
+ *  Discussion:
+ *    A pointer to a client supplied callback function for handling
+ *    glyph curve drawing operations. This callback handles operations
+ *    to close the current drawing path.
+ *  
+ *  Parameters:
+ *    
+ *    callBackDataPtr:
+ *      A pointer to any application specific data that may have been
+ *      passed to the callbacks through the iCallbackDataPtr parameter
+ *      of the ATSUGlyphGetQuadraticPaths function.
+ *  
+ *  Result:
+ *    Return status. Pass any errors you wish to propagate back to the
+ *    original caller of ATSUGlyphGetQuadraticPaths through this return
+ *    value. Note that any nonzero result from this callback will halt
+ *    the curve drawing process.
+ */
+typedef CALLBACK_API( OSStatus , ATSQuadraticClosePathProcPtr )(void * callBackDataPtr);
+typedef STACK_UPP_TYPE(ATSQuadraticClosePathProcPtr)            ATSQuadraticClosePathUPP;
+
+/*
+ *  ATSCubicMoveToProcPtr
+ *  
+ *  Discussion:
+ *    A pointer to a client supplied callback function for handling
+ *    glyph curve drawing operations. This callback handles operations
+ *    to move the current pen location.
+ *  
+ *  Parameters:
+ *    
+ *    pt:
+ *      The point to which to move the current pen location.
+ *    
+ *    callBackDataPtr:
+ *      A pointer to any application specific data that may have been
+ *      passed to the callbacks through the iCallbackDataPtr parameter
+ *      of the ATSUGlyphGetCubicPaths function.
+ *  
+ *  Result:
+ *    Return status. Pass any errors you wish to propagate back to the
+ *    original caller of ATSUGlyphGetCubicPaths through this return
+ *    value. Note that any nonzero result from this callback will halt
+ *    the curve drawing process.
+ */
+typedef CALLBACK_API( OSStatus , ATSCubicMoveToProcPtr )(const Float32Point *pt, void *callBackDataPtr);
+typedef STACK_UPP_TYPE(ATSCubicMoveToProcPtr)                   ATSCubicMoveToUPP;
+
+
+/*
+ *  ATSCubicLineToProcPtr
+ *  
+ *  Discussion:
+ *    A pointer to a client supplied callback function for handling
+ *    glyph curve drawing operations. This callback handles operations
+ *    to draw straight lines.
+ *  
+ *  Parameters:
+ *    
+ *    pt:
+ *      The end point of the line to be drawn. The starting point is
+ *      whatever the current pen position is.
+ *    
+ *    callBackDataPtr:
+ *      A pointer to any application specific data that may have been
+ *      passed to the callbacks through the iCallbackDataPtr parameter
+ *      of the ATSUGlyphGetCubicPaths function.
+ *  
+ *  Result:
+ *    Return status. Pass any errors you wish to propagate back to the
+ *    original caller of ATSUGlyphGetCubicPaths through this return
+ *    value. Note that any nonzero result from this callback will halt
+ *    the curve drawing process.
+ */
+typedef CALLBACK_API( OSStatus , ATSCubicLineToProcPtr )(const Float32Point *pt, void *callBackDataPtr);
+typedef STACK_UPP_TYPE(ATSCubicLineToProcPtr)                   ATSCubicLineToUPP;
+
+
+/*
+ *  ATSCubicCurveToProcPtr
+ *  
+ *  Discussion:
+ *    A pointer to a client supplied callback function for handling
+ *    glyph curve drawing operations. This callback handles operations
+ *    to draw a curve. The curve is a Bezier patch defined by two
+ *    off-curve control points (pt1 and pt2), and an endpoint (pt3).
+ *    The starting point is whatever the current pen position is.
+ *  
+ *  Parameters:
+ *    
+ *    pt1:
+ *      The first off-curve control point.
+ *    
+ *    pt2:
+ *      The second off-curve control point.
+ *    
+ *    pt3:
+ *      The end point of the curve.
+ *    
+ *    callBackDataPtr:
+ *      A pointer to any application specific data that may have been
+ *      passed to the callbacks through the iCallbackDataPtr parameter
+ *      of the ATSUGlyphGetCubicPaths function.
+ *  
+ *  Result:
+ *    Return status. Pass any errors you wish to propagate back to the
+ *    original caller of ATSUGlyphGetCubicPaths through this return
+ *    value. Note that any nonzero result from this callback will halt
+ *    the curve drawing process.
+ */
+typedef CALLBACK_API( OSStatus , ATSCubicCurveToProcPtr )(const Float32Point *pt1, const Float32Point *pt2, const Float32Point *pt3, void *callBackDataPtr);
+typedef STACK_UPP_TYPE(ATSCubicCurveToProcPtr)                  ATSCubicCurveToUPP;
+
+
+/*
+ *  ATSCubicClosePathProcPtr
+ *  
+ *  Discussion:
+ *    A pointer to a client supplied callback function for handling
+ *    glyph curve drawing operations. This callback handles operations
+ *    to close the current drawing path.
+ *  
+ *  Parameters:
+ *    
+ *    callBackDataPtr:
+ *      A pointer to any application specific data that may have been
+ *      passed to the callbacks through the iCallbackDataPtr parameter
+ *      of the ATSUGlyphGetCubicPaths function.
+ *  
+ *  Result:
+ *    Return status. Pass any errors you wish to propagate back to the
+ *    original caller of ATSUGlyphGetCubicPaths through this return
+ *    value. Note that any nonzero result from this callback will halt
+ *    the curve drawing process.
+ */
+typedef CALLBACK_API( OSStatus , ATSCubicClosePathProcPtr )(void * callBackDataPtr);
+typedef STACK_UPP_TYPE(ATSCubicClosePathProcPtr)                ATSCubicClosePathUPP;
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* __ATSUNICODEGLYPHS__ */
+
diff -ruN /tmp/70810-24984ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeObjects.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeObjects.h
--- /tmp/70810-24984ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeObjects.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeObjects.h	2019-05-18 18:31:32.000000000 -0700
@@ -0,0 +1,25 @@
+/*
+     File:       QD/ATSUnicodeObjects.h
+ 
+     Contains:   ATSUI object manipulation functions.
+ 
+     Version:    Quickdraw-291~1
+ 
+     Copyright:  � 2003-2008 by Apple Inc. all rights reserved.
+ 
+     Bugs?:      For bug reports, consult the following page on
+                 the World Wide Web:
+ 
+                     http://developer.apple.com/bugreporter/
+ 
+*/
+#ifndef __ATSUNICODEOBJECTS__
+#define __ATSUNICODEOBJECTS__
+
+#ifndef __ATSUNICODETYPES__
+#include <ATSUI/ATSUnicodeTypes.h>
+#endif
+
+
+#endif /* __ATSUNICODEOBJECTS__ */
+
diff -ruN /tmp/70810-24984ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeTypes.h
--- /tmp/70810-24984ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeTypes.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/ATSUI.framework/Headers/ATSUnicodeTypes.h	2019-05-18 18:31:32.000000000 -0700
@@ -0,0 +1,1310 @@
+/*
+     File:       QD/ATSUnicodeTypes.h
+ 
+     Contains:   ATSUI types and constants.
+ 
+     Version:    Quickdraw-291~1
+ 
+     Copyright:  � 2003-2008 by Apple Inc. all rights reserved.
+ 
+     Bugs?:      For bug reports, consult the following page on
+                 the World Wide Web:
+ 
+                     http://developer.apple.com/bugreporter/
+ 
+*/
+#ifndef __ATSUNICODETYPES__
+#define __ATSUNICODETYPES__
+
+#ifndef __ATSLAYOUTTYPES__
+#include <ATS/ATSLayoutTypes.h>
+#endif
+
+// The #include of Quickdraw.h is not needed to compile the ATSUI framework
+// Removing it might break those that were relying on an implicit #include
+#ifndef __QUICKDRAW__
+#include <QD/Quickdraw.h>
+#endif
+
+#ifndef __SFNTTYPES__
+#include <ATS/SFNTTypes.h>
+#endif
+
+#ifndef __SFNTLAYOUTTYPES__
+#include <ATS/SFNTLayoutTypes.h>
+#endif
+
+#ifndef __ATSTYPES__
+#include <ATS/ATSTypes.h>
+#endif
+
+
+/* See also ATSLayoutTypes.h for more ATSUI-related types and constants */
+/* ---------------------------------------------------------------------------- */
+/* ATSUI types and related constants                                            */
+/* ---------------------------------------------------------------------------- */
+
+#include <AvailabilityMacros.h>
+
+#if PRAGMA_ONCE
+#pragma once
+#endif
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+#pragma pack(push, 2)
+
+
+/*
+ *  ATSUTextLayout
+ *  
+ *  Discussion:
+ *    Text layout objects are the heart of ATSUI. These opaque objects
+ *    associate Unicode text with style runs, store information about
+ *    softbreaks, line and layout controls, and other information about
+ *    the text. Text drawing is done by passing a valid layout object
+ *    and a range of text to draw to the function ATSUDrawText, after
+ *    initial setup work on the layout has been done. See the
+ *    definitions of the functions ATSUCreateTextLayout and
+ *    ATSUCreateTextLayoutWithTextPtr for more information about
+ *    creating layouts.
+ */
+typedef struct OpaqueATSUTextLayout*    ATSUTextLayout;
+
+/*
+ *  ATSUStyle
+ *  
+ *  Discussion:
+ *    Style objects retain information about text such as font, point
+ *    size, color and other attributes. Styles are associated with text
+ *    through a layout object. See the definitions of the functions
+ *    ATSUSetRunStyle and ATSUCreateTextLayoutWithTextPtr for more
+ *    information about assigning styles to runs of text in a layout
+ *    object. See the definitions of the functions ATSUCreateStyle and
+ *    ATSUSetAttributes for more information on creating and
+ *    manipulating styles.
+ */
+typedef struct OpaqueATSUStyle*         ATSUStyle;
+
+/*
+ *  ATSUFontFallbacks
+ *  
+ *  Discussion:
+ *    ATSUFontFallbacks objects are used to store the desired font
+ *    fallback mode, list, and associated cache information. See the
+ *    definitions of ATSUFontFallbackMethod and ATSUSetObjFontFallbacks
+ *    for more information about setting up font fallbacks.
+ */
+typedef struct OpaqueATSUFontFallbacks*  ATSUFontFallbacks;
+
+/*
+ *  ATSUTextMeasurement
+ *  
+ *  Discussion:
+ *    ATSUTextMeasurement is specific to ATSUI in that measurement
+ *    quantities are in fractional Fixed format instead of shorts used
+ *    in QuickDraw Text. This provides exact outline metrics and line
+ *    specifications such as line width, ascent, descent, and so on.
+ *    See FixMath.h for conversion functions for Fixed numbers.
+ */
+typedef Fixed                           ATSUTextMeasurement;
+
+/*
+ *  ATSUFontID
+ *  
+ *  Discussion:
+ *    ATSUFontID indicates a particular font family and face.
+ *    ATSUFontID's are not guaranteed to remain constant across
+ *    sessions. Clients should use the font's unique name to get a font
+ *    token to store in documents which is guaranteed to remain
+ *    constant across sessions.
+ */
+typedef FMFont                          ATSUFontID;
+
+/*
+ *  ATSUFontFeatureType
+ *  
+ *  Discussion:
+ *    Used to identify a font feature type for a particular font. See
+ *    the definitions of the functions ATSUGetAllFontFeatures and
+ *    ATSUGetFontFeature for more information about font features.
+ */
+typedef UInt16                          ATSUFontFeatureType;
+
+/*
+ *  ATSUFontFeatureSelector
+ *  
+ *  Discussion:
+ *    Used to identify a font feature selector for a particular font.
+ *    See the definitions of the functions ATSUGetAllFontFeatures and
+ *    ATSUGetFontFeature for more information about font features.
+ */
+typedef UInt16                          ATSUFontFeatureSelector;
+
+/*
+ *  ATSUFontVariationAxis
+ *  
+ *  Discussion:
+ *    Used to identify a font variation axis for a particular font. See
+ *    the definitions of the functions ATSUGetAllFontVariations and
+ *    ATSUGetFontVariation for more information about font variations.
+ */
+typedef FourCharCode                    ATSUFontVariationAxis;
+
+/*
+ *  ATSUFontVariationValue
+ *  
+ *  Discussion:
+ *    Used to identify a font variation value for a particular font.
+ *    See the definitions of the functions ATSUGetAllFontVariations and
+ *    ATSUGetFontVariation for more information about font variations.
+ */
+typedef Fixed                           ATSUFontVariationValue;
+
+/*
+ *  ATSUAttributeTag
+ *  
+ *  Summary:
+ *    Constants used for style attributes, line controls, and layout
+ *    controls.
+ *  
+ *  Discussion:
+ *    The following constants are used to change settings in text
+ *    layout and style objects. Use the functions ATSUSetLineControls,
+ *    ATSUSetLayoutControls, and ATSUSetAttributes to set these values
+ *    in lines, layouts, and styles, respectively. Apple reserves tag
+ *    values 0 to 65535 (0 to 0x0000FFFF). ATSUI clients may create
+ *    their own tags with any other value.
+ */
+typedef UInt32 ATSUAttributeTag;
+enum {
+
+  /*
+   * (Type: ATSUTextMeasurement) (Default value: 0) Must not be less
+   * than zero. May be set as a line or layout control.
+   */
+  kATSULineWidthTag             = 1,
+
+  /*
+   * (Type: Fixed) (Default value: 0) Angle is specified in degrees in
+   * right-handed coordinate system. May be set as a line control.
+   */
+  kATSULineRotationTag          = 2,
+
+  /*
+   * (Type: Boolean) (Default value: GetSysDirection()) Must be 0 or 1.
+   * See below for convenience constants. May be set as a layout
+   * control.
+   */
+  kATSULineDirectionTag         = 3,
+
+  /*
+   * (Type: Fract) (Default value: kATSUNoJustification) May be set as
+   * a line or layout control.
+   */
+  kATSULineJustificationFactorTag = 4,
+
+  /*
+   * (Type: Fract) (Default value: kATSUStartAlignment) May be set as a
+   * line or layout control.
+   */
+  kATSULineFlushFactorTag       = 5,
+
+  /*
+   * (Type: BslnBaselineRecord) (Default value: all zeros) Calculated
+   * from other style attributes (e.g., font and point size). May be
+   * set as a line or layout control.
+   */
+  kATSULineBaselineValuesTag    = 6,
+
+  /*
+   * (Type: ATSLineLayoutOptions) (Default value: all zeros) See
+   * ATSLayoutTypes.h for a definition of the ATSLineLayoutOptions type
+   * and a list of possible values. May be set as a line or layout
+   * control.
+   */
+  kATSULineLayoutOptionsTag     = 7,
+
+  /*
+   * (Type: ATSUTextMeasurement) (Default value: determined by font(s))
+   * Must not be less than zero. Starting in Mac OS X 10.2, you can
+   * retrieve this value as a line or layout control, even if you have
+   * not explicitly set it. This makes it easy to calculate line
+   * height. May be set as a line or layout control.
+   */
+  kATSULineAscentTag            = 8,
+
+  /*
+   * (Type: ATSUTextMeasurement) (Default value: determined by font(s))
+   * Must not be less than zero. Starting in Mac OS X, you can retrieve
+   * this value as a line or layout control, even if you have not
+   * explicitly set it. This makes it easy to calculate line height.
+   * May be set as a line or layout control.
+   */
+  kATSULineDescentTag           = 9,
+
+  /*
+   * (Type: RegionCode) (Default value: kTextRegionDontCare) See
+   * Script.h for possible values. May be set as a line or layout
+   * control.
+   */
+  kATSULineLangRegionTag        = 10,
+
+  /*
+   * (Type: TextBreakLocatorRef) (Default value: NULL) See
+   * UnicodeUtilities.h for more information on creating a
+   * TextBreakLocator. May be set as a line or layout control.
+   */
+  kATSULineTextLocatorTag       = 11,
+
+  /*
+   * (Type: ATSULineTruncation) (Default value: kATSUTruncateNone) See
+   * the definition of ATSULineTruncation for possible values. May be
+   * set as a line or layout control.
+   */
+  kATSULineTruncationTag        = 12,
+
+  /*
+   * (Type: ATSUFontFallbacks) (Default value: current global fallback
+   * state) The current global fallback state is determined using the
+   * ATSUSetFontFallbacks function. The use of this function is not
+   * recommended. Instead, use the functions ATSUCreateFontFallbacks
+   * and ATSUSetObjFontFallbacks to create a ATSUFontFallbacks object,
+   * and then use the kATSULineFontFallbacksTag attribute to set the
+   * font fallbacks object as a layout control. See the definition of
+   * ATSUFontFallbacks for more information. May be set as a layout
+   * control.
+   */
+  kATSULineFontFallbacksTag     = 13,
+
+  /*
+   * (Type: CFStringRef) (Default value: user setting in System
+   * Preferences) Indicates current setting for the decimal separator.
+   * This affects the behavior of decimal tabs. May be set as a line or
+   * layout control.
+   */
+  kATSULineDecimalTabCharacterTag = 14,
+
+  /*
+   * (Type: ATSULayoutOperationOverrideSpecifier) (Default value: NULL)
+   * See ATSLayoutTypes.h for a definition of the
+   * ATSULayoutOperationOverrideSpecifier structure. May be set as a
+   * layout control.
+   */
+  kATSULayoutOperationOverrideTag = 15,
+
+  /*
+   * (Type: CGColorRef) (Default value: user setting in System
+   * Preferences) Indicates current setting for the highlight color.
+   * May be set as a line or layout control.
+   */
+  kATSULineHighlightCGColorTag  = 17,
+
+  /*
+   * This is just for convenience. It is the upper limit of the line
+   * and layout tags.
+   */
+  kATSUMaxLineTag               = 18,
+
+  /*
+   * This tag is obsolete. Please use kATSULineLangRegionTag instead.
+   */
+  kATSULineLanguageTag          = 10,
+
+  /*
+   * (Type: CGContextRef) (Default value: NULL) Use this tag to produce
+   * Quartz rendering with ATSUI. See the definitions of the functions
+   * QDBeginCGContext and QDEndCGContext in Quickdraw.h for more
+   * information about creating a CGContext from a graphics port. May
+   * be set as a layout control.
+   */
+  kATSUCGContextTag             = 32767,
+
+  /*
+   * (Type: Boolean) (Default value: false) For compatability purposes
+   * only. Choosing typographic styles from font families is preferred.
+   * Note this tag will produce a synthetic style for fonts that do not
+   * have a typographic style. May be set as a style attribute.
+   */
+  kATSUQDBoldfaceTag            = 256,
+
+  /*
+   * (Type: Boolean) (Default value: false) For compatability purposes
+   * only. Choosing typographic styles from font families is preferred.
+   * Note this tag will produce a synthetic style for fonts that do not
+   * have a typographic style. May be set as a style attribute.
+   */
+  kATSUQDItalicTag              = 257,
+
+  /*
+   * (Type: Boolean) (Default value: false) For compatability purposes
+   * only. May be set as a style attribute.
+   */
+  kATSUQDUnderlineTag           = 258,
+
+  /*
+   * (Type: Boolean) (Default value: false) For compatability purposes
+   * only. May be set as a style attribute.
+   */
+  kATSUQDCondensedTag           = 259,
+
+  /*
+   * (Type: Boolean) (Default value: false) For compatability purposes
+   * only. May be set as a style attribute.
+   */
+  kATSUQDExtendedTag            = 260,
+
+  /*
+   * (Type: ATSUFontID) (Default value: LMGetApFontID() or if not
+   * valid, LMGetSysFontFam()) May be set as a style attribute.
+   */
+  kATSUFontTag                  = 261,
+
+  /*
+   * (Type: Fixed) (Default value: Long2Fix(LMGetSysFontSize())) May be
+   * set as a style attribute.
+   */
+  kATSUSizeTag                  = 262,
+
+  /*
+   * (Type: RGBColor) (Default value: (0, 0, 0)) May be set as a style
+   * attribute.
+   */
+  kATSUColorTag                 = 263,
+
+  /*
+   * (Type: RegionCode) (Default value:
+   * GetScriptManagerVariable(smRegionCode)) See Script.h for a list of
+   * possible values. May be set as a style attribute.
+   */
+  kATSULangRegionTag            = 264,
+
+  /*
+   * (Type: ATSUVerticalCharacterType) (Default value:
+   * kATSUStronglyHorizontal) See the definition of
+   * ATSUVerticalCharacterType for a list of possible values. May be
+   * set as a style attribute.
+   */
+  kATSUVerticalCharacterTag     = 265,
+
+  /*
+   * (Type: ATSUTextMeasurement) (Default value: kATSUseGlyphAdvance)
+   * Must not be less than zero. May be set as a style attribute.
+   */
+  kATSUImposeWidthTag           = 266,
+
+  /*
+   * (Type: Fixed) (Default value: 0) May be set as a style attribute.
+   */
+  kATSUBeforeWithStreamShiftTag = 267,
+
+  /*
+   * (Type: Fixed) (Default value: 0) May be set as a style attribute.
+   */
+  kATSUAfterWithStreamShiftTag  = 268,
+
+  /*
+   * (Type: Fixed) (Default value: 0) May be set as a style attribute.
+   */
+  kATSUCrossStreamShiftTag      = 269,
+
+  /*
+   * (Type: Fixed) (Default value: kATSNoTracking) May be set as a
+   * style attribute.
+   */
+  kATSUTrackingTag              = 270,
+
+  /*
+   * (Type: Fract) (Default value: 0) May be set as a style attribute.
+   */
+  kATSUHangingInhibitFactorTag  = 271,
+
+  /*
+   * (Type: Fract) (Default value: 0) May be set as a style attribute.
+   */
+  kATSUKerningInhibitFactorTag  = 272,
+
+  /*
+   * (Type: Fixed) (Default value: 0) Must be between -1.0 and 1.0. May
+   * be set as a style attribute.
+   */
+  kATSUDecompositionFactorTag   = 273,
+
+  /*
+   * (Type: BslnBaselineClass) (Default value: kBSLNRomanBaseline) See
+   * SFNTLayoutTypes.h for more information. Use the constant
+   * kBSLNNoBaselineOverride to use intrinsic baselines. May be set as
+   * a style attribute.
+   */
+  kATSUBaselineClassTag         = 274,
+
+  /*
+   * (Type: ATSJustPriorityWidthDeltaOverrides) (Default value: all
+   * zeros) See ATSLayoutTypes.h for more information. May be set as a
+   * style attribute.
+   */
+  kATSUPriorityJustOverrideTag  = 275,
+
+  /*
+   * (Type: Boolean) (Default value: false) When set to true, ligatures
+   * and compound characters will not have divisable components. May be
+   * set as a style attribute.
+   */
+  kATSUNoLigatureSplitTag       = 276,
+
+  /*
+   * (Type: Boolean) (Default value: false) When set to true, ATSUI
+   * will not use a glyph's angularity to determine its boundaries. May
+   * be set as a style attribute.
+   */
+  kATSUNoCaretAngleTag          = 277,
+
+  /*
+   * (Type: Boolean) (Default value: false) When set to true, ATSUI
+   * will suppress automatic cross kerning (defined by font). May be
+   * set as a style attribute.
+   */
+  kATSUSuppressCrossKerningTag  = 278,
+
+  /*
+   * (Type: Boolean) (Default value: false) When set to true, ATSUI
+   * will suppress glyphs' automatic optical positional alignment. May
+   * be set as a style attribute.
+   */
+  kATSUNoOpticalAlignmentTag    = 279,
+
+  /*
+   * (Type: Boolean) (Default value: false) When set to true, ATSUI
+   * will force glyphs to hang beyond the line boundaries. May be set
+   * as a style attribute.
+   */
+  kATSUForceHangingTag          = 280,
+
+  /*
+   * (Type: Boolean) (Default value: false) When set to true, ATSUI
+   * will not perform post-compensation justification if needed. May be
+   * set as a style attribute.
+   */
+  kATSUNoSpecialJustificationTag = 281,
+
+  /*
+   * (Type: TextBreakLocatorRef) (Default value: NULL) See
+   * UnicodeUtilities.h for more information about creating a
+   * TextBreakLocator. May be set as a style attribute.
+   */
+  kATSUStyleTextLocatorTag      = 282,
+
+  /*
+   * (Type: ATSStyleRenderingOptions) (Default value:
+   * kATSStyleNoOptions) See ATSLayoutTypes.h for a definition of
+   * ATSStyleRenderingOptions and a list of possible values. May be set
+   * as a style attribute.
+   */
+  kATSUStyleRenderingOptionsTag = 283,
+
+  /*
+   * (Type: ATSUTextMeasurement) (Default value: determined by font)
+   * Must not be less than zero. Starting in Mac OS X 10.2, you can
+   * retrieve a value for this attribute, even if you have not
+   * explicitly set it. This can make calculating line height easier.
+   * May be set as a style attribute.
+   */
+  kATSUAscentTag                = 284,
+
+  /*
+   * (Type: ATSUTextMeasurement) (Default value: determined by font)
+   * Must not be less than zero. Starting in Mac OS X 10.2, you can
+   * retrieve a value for this attribute, even if you have not
+   * explicitly set it. This can make calculating line height easier.
+   * May be set as a style attribute.
+   */
+  kATSUDescentTag               = 285,
+
+  /*
+   * (Type: ATSUTextMeasurement) (Default value: determined by font)
+   * Must not be less than zero. Starting in Mac OS X 10.2, you can
+   * retrieve a value for this attribute, even if you have not
+   * explicitly set it. This can make calculating line height easier.
+   * May be set as a style attribute.
+   */
+  kATSULeadingTag               = 286,
+
+  /*
+   * (Type: ATSUGlyphSelector) (Default value: 0) See the definition of
+   * ATSUGlyphSelector for more information and a list of possible
+   * values. May be set as a style attribute.
+   */
+  kATSUGlyphSelectorTag         = 287,
+
+  /*
+   * (Type: ATSURGBAlphaColor) (Default value: (0, 0, 0, 1)) See the
+   * definition of ATSURGBAlphaColor for more information. May be set
+   * as a style attribute.
+   */
+  kATSURGBAlphaColorTag         = 288,
+
+  /*
+   * (Type: CGAffineTransform) (Default value:
+   * CGAffineTransformIdentity) See the definition of CGAffineTransform
+   * in CGAffineTransform.h for more information. May be set as a style
+   * attribute.
+   */
+  kATSUFontMatrixTag            = 289,
+
+  /*
+   * (Type: ATSUStyleLineCountType) (Default value:
+   * kATSUStyleSingleLineCount) Used to specify the number of strokes
+   * to be drawn for an underline. May be set as a style attribute.
+   */
+  kATSUStyleUnderlineCountOptionTag = 290,
+
+  /*
+   * (Type: CGColorRef) (Default value: NULL) Used to specify the color
+   * of the strokes to draw for an underlined run of text. If NULL, the
+   * text color is used. May be set as a style attribute.
+   */
+  kATSUStyleUnderlineColorOptionTag = 291,
+
+  /*
+   * (Type: Boolean) (Default value: false) Used to specify
+   * strikethrough style. May be set as a style attribute.
+   */
+  kATSUStyleStrikeThroughTag    = 292,
+
+  /*
+   * (Type: ATSUStyleLineCountType) (Default value:
+   * kATSUStyleSingleLineCount) Used to specify the number of strokes
+   * to be drawn for a strikethrough. May be set as a style attribute.
+   */
+  kATSUStyleStrikeThroughCountOptionTag = 293,
+
+  /*
+   * (Type: CGColorRef) (Default value: NULL) Used to specify the color
+   * of the strokes to draw for a strikethrough style. If NULL, the
+   * text color is used. May be set as a style attribute.
+   */
+  kATSUStyleStrikeThroughColorOptionTag = 294,
+
+  /*
+   * (Type: Boolean) (Default value: false) Used to specify if text
+   * should be drawn with a drop shadow. Only takes effect if a
+   * CGContext is used for drawing. May be set as a style attribute.
+   */
+  kATSUStyleDropShadowTag       = 295,
+
+  /*
+   * (Type: float) (Default value: 0.0) Used to specify the amount of
+   * blur for a dropshadow. May be set as a style attribute.
+   */
+  kATSUStyleDropShadowBlurOptionTag = 296,
+
+  /*
+   * (Type: CGSize) (Default value: (3.0, -3.0)) Used to specify the
+   * amount of offset from the text to be used when drawing a
+   * dropshadow. May be set as a style attribute.
+   */
+  kATSUStyleDropShadowOffsetOptionTag = 297,
+
+  /*
+   * (Type: CGColorRef) (Default value: NULL) Used to specify the color
+   * of the dropshadow. May be set as a style attribute.
+   */
+  kATSUStyleDropShadowColorOptionTag = 298,
+
+  /*
+   * This is just for convenience. It is the upper limit of the style
+   * tags.
+   */
+  kATSUMaxStyleTag              = 299,
+
+  /*
+   * This tag is obsolete. Please use kATSULangRegionTag instead. This
+   * is the maximum Apple ATSUI reserved tag value.  Client defined
+   * tags must be larger.
+   */
+  kATSULanguageTag              = 264,
+  kATSUMaxATSUITagValue         = 65535
+};
+
+
+/*
+ *  ATSUAttributeValuePtr
+ *  
+ *  Summary:
+ *    Used to provide generic access for storage of attribute values,
+ *    which vary in size.
+ */
+typedef void *                          ATSUAttributeValuePtr;
+typedef const void *                    ConstATSUAttributeValuePtr;
+
+/*
+ *  ATSUAttributeInfo
+ *  
+ *  Discussion:
+ *    ATSUAttributeInfo is used to provide a tag/size pairing. This
+ *    makes it possible to provide the client information about all the
+ *    attributes for a given range of text.  This structure is only
+ *    used to return to the client information about a complete set of
+ *    attributes.  An array of ATSUAttributeInfos is passed as a
+ *    parameter so that the client can find out what attributes are set
+ *    and what their individual sizes are; with that information, they
+ *    can then query about the values of the attributes they're
+ *    interested in. Because arrays of ATSUAttributeInfos are used as
+ *    parameters to functions, they have to be of a fixed size, hence
+ *    the value is not included in the structure.
+ */
+struct ATSUAttributeInfo {
+  ATSUAttributeTag    fTag;
+  ByteCount           fValueSize;
+};
+typedef struct ATSUAttributeInfo        ATSUAttributeInfo;
+
+/*
+ *  ATSUCaret
+ *  
+ *  Discussion:
+ *    Contains the complete information needed to render a caret.  fX
+ *    and fY is the position of one of the caret's ends relative to the
+ *    origin position of the line the caret belongs. fDeltaX and
+ *    fDeltaY is the position of the caret's other end. Hence, to draw
+ *    a caret, simply call MoveTo(fX, fY) followed by LineTo(fDeltaX,
+ *    fDeltaY) or equivalent.  The ATSUCaret will contain the positions
+ *    needed to draw carets on angled lines and reflect angled carets
+ *    and leading/trailing split caret appearances.
+ */
+struct ATSUCaret {
+  Fixed               fX;
+  Fixed               fY;
+  Fixed               fDeltaX;
+  Fixed               fDeltaY;
+};
+typedef struct ATSUCaret                ATSUCaret;
+
+/*
+ *  ATSUCursorMovementType
+ *  
+ *  Discussion:
+ *    Used to indicate how much to move the cursor when using the ATSUI
+ *    cusor movement routines. Note that kATSUByCharacterCluster is
+ *    only available in Mac OS X and in CarbonLib versions 1.3 and
+ *    later.
+ */
+typedef UInt16 ATSUCursorMovementType;
+enum {
+
+  /*
+   * Cursor movement based on individual characters. The cursor will
+   * step through individual characters within ligatures.
+   */
+  kATSUByCharacter              = 0,
+
+  /*
+   * Like kATSUByCharacter, but the cursor will treat ligatures as
+   * single entities.
+   */
+  kATSUByTypographicCluster     = 1,
+
+  /*
+   * Cursor movement by whole words.
+   */
+  kATSUByWord                   = 2,
+
+  /*
+   * Cursor movement by clusters based on characters only.
+   */
+  kATSUByCharacterCluster       = 3,
+
+  /*
+   * Obsolete name for kATSUByTypographicCluster; do not use.
+   */
+  kATSUByCluster                = 1
+};
+
+
+/*
+ *  ATSULineTruncation
+ *  
+ *  Summary:
+ *    Constants used with the kATSULineTruncationTag layout and line
+ *    control.
+ *  
+ *  Discussion:
+ *    The constants kATSUTruncateNone, kATSUTruncateStart,
+ *    kATSUTruncateEnd, and kATSUTruncateMiddle represent different
+ *    places in the text where glyphs should be replaced with an
+ *    elipsis should the text not fit within the width set by the
+ *    kATSULineWidthTag line and layout control. The constant
+ *    kATSUTruncFeatNoSquishing is special and can be bitwise OR'd with
+ *    any of the other constants. It indicates that ATSUI should not
+ *    perform negative justification to make the text fit. This can be
+ *    desirable for situations such as live resize, to prevent the text
+ *    from "wiggling".
+ */
+typedef UInt32 ATSULineTruncation;
+enum {
+  kATSUTruncateNone             = 0,
+  kATSUTruncateStart            = 1,
+  kATSUTruncateEnd              = 2,
+  kATSUTruncateMiddle           = 3,
+  kATSUTruncateSpecificationMask = 0x00000007,
+  kATSUTruncFeatNoSquishing     = 0x00000008
+};
+
+
+/*
+ *  ATSUStyleLineCountType
+ *  
+ *  Discussion:
+ *    ATSUStyleLineCountType is used to designate how many lines will
+ *    be drawn for a given style type.  Currently only the underline
+ *    and strikethrough styles support this type.
+ */
+typedef UInt16 ATSUStyleLineCountType;
+enum {
+  kATSUStyleSingleLineCount     = 1,
+  kATSUStyleDoubleLineCount     = 2
+};
+
+
+/*
+ *  ATSUVerticalCharacterType
+ *  
+ *  Discussion:
+ *    Use these constants along with the kATSUVerticalCharacterTag
+ *    layout control to determine whether the vertical or horizontal
+ *    forms of glyphs should be used. Note that this is independent of
+ *    line rotation.
+ */
+typedef UInt16 ATSUVerticalCharacterType;
+enum {
+  kATSUStronglyHorizontal       = 0,
+  kATSUStronglyVertical         = 1
+};
+
+
+
+/*
+ *  ATSUStyleComparison
+ *  
+ *  Discussion:
+ *    ATSUStyleComparison is an enumeration with four values, and is
+ *    used by ATSUCompareStyles() to indicate if the first style
+ *    parameter contains as a proper subset, is equal to, or is
+ *    contained by the second style parameter.
+ */
+typedef UInt16 ATSUStyleComparison;
+enum {
+  kATSUStyleUnequal             = 0,
+  kATSUStyleContains            = 1,
+  kATSUStyleEquals              = 2,
+  kATSUStyleContainedBy         = 3
+};
+
+
+/*
+ *  ATSUFontFallbackMethod
+ *  
+ *  Discussion:
+ *    ATSUFontFallbackMethod type defines the method by which ATSUI
+ *    will try to find an appropriate font for a character if the
+ *    assigned font does not contain the needed glyph(s) to represent
+ *    it.  This affects ATSUMatchFontsToText and font selection during
+ *    layout and drawing when ATSUSetTransientFontMatching is set ON.
+ */
+typedef UInt16 ATSUFontFallbackMethod;
+enum {
+
+  /*
+   * When this constant is specified, all fonts on the system are
+   * searched for substitute glyphs.
+   */
+  kATSUDefaultFontFallbacks     = 0,
+
+  /*
+   * This constant specifies that only the special last resort font be
+   * used for substitute glyphs.
+   */
+  kATSULastResortOnlyFallback   = 1,
+
+  /*
+   * This constant specifies that a font list you provide should be
+   * sequentially searched for substitute glyphs before the ATSUI
+   * searches through all available fonts on the system. You specify
+   * this list through the iFonts parameter to the
+   * ATSUSetObjFontFallbacks function.
+   */
+  kATSUSequentialFallbacksPreferred = 2,
+
+  /*
+   * This constants specifies that only the font list you provide
+   * should be sequentially searched for substitute glyphs. All other
+   * fonts on the system are ignored, except for the special last
+   * resort font. You specify the list of fonts you want ATSUI to use
+   * by passing it to the iFonts parameter of the
+   * ATSUSetObjFontFallbacks function.
+   */
+  kATSUSequentialFallbacksExclusive = 3
+};
+
+
+/*
+ *  ATSUTabType
+ *  
+ *  Discussion:
+ *    ATSUTabType type defines the characteristic of ATSUI tabs. A Left
+ *    tab type specifies that the left side of affected text is to be
+ *    maintained flush against the tab stop.  A Right tab type
+ *    specifies that the right side of affected text is to be
+ *    maintained flush against the tab stop.  A Center tab type
+ *    specifies that the affected text centered about the tab stop. A
+ *    Decimal tab type specifies that the affected text will be aligned
+ *    such that the decimal character will by flush against the tab
+ *    stop.  The default decimal character is defined in System
+ *    Preferences.  A different decimal character can be defined by
+ *    using the ATSUAttributeTag kATSULineDecimalTabCharacterTag.
+ */
+
+typedef UInt16                          ATSUTabType;
+enum {
+  kATSULeftTab                  = 0,
+  kATSUCenterTab                = 1,
+  kATSURightTab                 = 2,
+  kATSUDecimalTab               = 3,
+  kATSUNumberTabTypes           = 4
+};
+
+
+/*
+ *  ATSUTab
+ *  
+ *  Discussion:
+ *    ATSUTab specifies the position and type of tab stop to be applied
+ *    to a ATSUTextLayout set through the ATSUI routine ATSUSetTabArray
+ *    and returned through ATSUGetTabArray.
+ */
+struct ATSUTab {
+  ATSUTextMeasurement  tabPosition;
+  ATSUTabType         tabType;
+};
+typedef struct ATSUTab                  ATSUTab;
+
+/*
+ *  ATSURGBAlphaColor
+ *  
+ *  Discussion:
+ *    Use this structure with the kATSURGBAlphaColorTag attribute to
+ *    specify color for your text in an ATSUStyle. All values range
+ *    from 0.0 to 1.0.
+ */
+struct ATSURGBAlphaColor {
+  float               red;
+  float               green;
+  float               blue;
+  float               alpha;
+};
+typedef struct ATSURGBAlphaColor        ATSURGBAlphaColor;
+
+/*
+ *  GlyphCollection
+ *  
+ *  Discussion:
+ *    GlyphCollection types represent the specific character
+ *    collection.  If the value is zero, kGlyphCollectionGID, then this
+ *    indicates that the glyph value represents the actual glyphID of a
+ *    specific font. Adobe collections are based on CID, rather than
+ *    glyph ID.
+ */
+
+typedef UInt16                          GlyphCollection;
+enum {
+  kGlyphCollectionGID           = 0,
+  kGlyphCollectionAdobeCNS1     = 1,
+  kGlyphCollectionAdobeGB1      = 2,
+  kGlyphCollectionAdobeJapan1   = 3,
+  kGlyphCollectionAdobeJapan2   = 4,
+  kGlyphCollectionAdobeKorea1   = 5,
+  kGlyphCollectionUnspecified   = 0xFF
+};
+
+
+
+/*
+ *  ATSUGlyphSelector
+ *  
+ *  Discussion:
+ *    ATSUGlyphSelector can direct ATSUI to use a specific glyph
+ *    instead of the one that ATSUI normally derives.  The glyph can be
+ *    specified either as a glyphID (specific to the font used) or CID
+ *    from a specfic collection defined by the collection entry.
+ */
+struct ATSUGlyphSelector {
+
+  /*
+   * A glyph collection constant. See the definition of GlyphCollection
+   * for possible values for this field.
+   */
+  GlyphCollection     collection;
+
+  /*
+   * The glyph ID of the glyph (when collection is
+   * kGlyphCollectionGID). For Adobe glyph collections, this value
+   * represents a CID
+   */
+  GlyphID             glyphID;
+};
+typedef struct ATSUGlyphSelector        ATSUGlyphSelector;
+
+/*
+ *  ATSUGlyphInfo
+ *  
+ *  Summary:
+ *    Structure returned by ATSUGetGlyphInfo
+ *  
+ *  Discussion:
+ *    ATSUGetGlyphInfo will return an array of these structs, one for
+ *    each glyph in the specified range. You can then make changes to
+ *    the data before drawing it with ATSUDrawGlyphInfo. These
+ *    functions are no longer recommended; see ATSUnicodeDirectAccess.h
+ *    for replacement functions.
+ */
+struct ATSUGlyphInfo {
+  GlyphID             glyphID;
+  UInt16              reserved;
+  UInt32              layoutFlags;
+  UniCharArrayOffset  charIndex;
+  ATSUStyle           style;
+  Float32             deltaY;
+  Float32             idealX;
+  SInt16              screenX;
+  SInt16              caretX;
+};
+typedef struct ATSUGlyphInfo            ATSUGlyphInfo;
+
+/*
+ *  ATSUGlyphInfoArray
+ *  
+ *  Summary:
+ *    Structure returned by ATSUGetGlyphInfo
+ *  
+ *  Discussion:
+ *    This data structure is returned by ATSUGetGlyphInfo. layout is
+ *    the same layout you pass in to ATSUGetGlyphInfo, numGlyphs is the
+ *    number of glyphs stored in the array glyphs. See the definition
+ *    of ATSUGlyphInfo for more information about the data structures
+ *    contained in the glyphs array. The ATSUGetGlyphInfo function is
+ *    no longer recommended; see ATSUnicodeDirectAccess.h for
+ *    replacement functions.
+ */
+struct ATSUGlyphInfoArray {
+  ATSUTextLayout      layout;
+  ItemCount           numGlyphs;
+  ATSUGlyphInfo       glyphs[1];
+};
+typedef struct ATSUGlyphInfoArray       ATSUGlyphInfoArray;
+/*********************************************************************************/
+/*  ATSUI highlighting method constants and typedefs                             */
+/*********************************************************************************/
+
+/*
+ *  ATSUHighlightMethod
+ *  
+ *  Discussion:
+ *    Use the constants with the function ATSUSetHighlightingMethod to
+ *    determine the method of highlighting to use. kInvertHighlighting
+ *    will cause ATSUI to perform a simple color inversion on the area
+ *    around the text. Although this method requires the least work, it
+ *    does not produce the best visual results. kRedrawHighlighting
+ *    will cause ATSUI to redraw the text whenever highlighting or
+ *    unhighlighting it. This method produces the best visual results,
+ *    but it does require you to specify a way for ATSUI to redraw the
+ *    background behind the text after an unhighlight operation. See
+ *    the definitions of ATSUUnhighlightData, ATSUBackgroundData,
+ *    ATSUBackgroundDataType, and RedrawBackgroundProcPtr for more
+ *    information.
+ */
+typedef UInt32 ATSUHighlightMethod;
+enum {
+  kInvertHighlighting           = 0,
+  kRedrawHighlighting           = 1
+};
+
+
+/*
+ *  ATSUBackgroundDataType
+ *  
+ *  Discussion:
+ *    Use these constants for the dataType field in the
+ *    ATSUUnhighlightData structure. kATSUBackgroundColor refers to a
+ *    solid color background, while kATSUBackgroundCallback refers to a
+ *    redrawing callback function. Note that if you specify
+ *    kATSUBackgroundCallback, you must provide a callback function.
+ */
+typedef UInt32 ATSUBackgroundDataType;
+enum {
+  kATSUBackgroundColor          = 0,
+  kATSUBackgroundCallback       = 1
+};
+
+
+/*
+ *  ATSUBackgroundColor
+ *  
+ *  Discussion:
+ *    A background color used by ATSUI to redraw the background after a
+ *    call to ATSUUnhighlight text when the highlighting method is set
+ *    to kRedrawHighlighting. See the definitions of ATSUBackgroundData
+ *    and ATSUUnhighlightData for more information.
+ */
+
+typedef ATSURGBAlphaColor               ATSUBackgroundColor;
+
+/*
+ *  RedrawBackgroundProcPtr
+ *  
+ *  Discussion:
+ *    RedrawBackgroundProcPtr is a pointer to a client-supplied
+ *    callback function (e.g. MyRedrawBackgroundProc) for redrawing
+ *    complex backgrounds (and optionally the text as well) that can be
+ *    called by ATSUI for highlighting if the client has called
+ *    ATSUSetHighlightingMethod with kRedrawHighlighting for the
+ *    iMethod parameter. In order for ATSUI to call the client
+ *    function, the client must (1) pass a pointer to the client
+ *    function to NewRedrawBackgroundUPP() in order to obtain a
+ *    RedrawBackgroundUPP, and (2) pass the RedrawBackgroundUPP in the
+ *    unhighlightData.backgroundUPP field of the iUnhighlightData
+ *    parameter for the ATSUSetHighlightingMethod call. When finished,
+ *    the client should call DisposeRedrawBackgroundUPP with the
+ *    RedrawBackgroundUPP.
+ *  
+ *  Parameters:
+ *    
+ *    iLayout:
+ *      The layout to which the highlighting is being applied. The
+ *      client function can use this to redraw the text.
+ *    
+ *    iTextOffset:
+ *      The offset of the text that is being highlighted; can be used
+ *      by the client function to redraaw the text.
+ *    
+ *    iTextLength:
+ *      The length of the text that is being highlighted; can be used
+ *      by the client function to redraaw the text.
+ *    
+ *    iUnhighlightArea:
+ *      An array of ATSTrapezoids that describes the highlight area.
+ *      The ATSTrapezoid array is ALWAYS in QD coordinates.
+ *    
+ *    iTrapezoidCount:
+ *      The count of ATSTrapezoids in iUnhighlightArea.
+ *  
+ *  Result:
+ *    A Boolean result indicating whether ATSUI should redraw the text.
+ *    If the client function redraws the text, it should return false,
+ *    otherwise it should return true to have ATSUI redraw any text
+ *    that needs to be redrawn.
+ */
+typedef CALLBACK_API( Boolean , RedrawBackgroundProcPtr )(ATSUTextLayout iLayout, UniCharArrayOffset iTextOffset, UniCharCount iTextLength, ATSTrapezoid iUnhighlightArea[], ItemCount iTrapezoidCount);
+typedef STACK_UPP_TYPE(RedrawBackgroundProcPtr)                 RedrawBackgroundUPP;
+
+/*
+ *  ATSUBackgroundData
+ *  
+ *  Summary:
+ *    Data describing one of two methods for ATSUI to unhighlight text.
+ *  
+ *  Discussion:
+ *    When you call ATSUUnhighlightText and the highlighting method
+ *    used is kRedrawHighlighting, ATSUI must redraw the text,
+ *    including the background, when unhighlighting. The two ways of
+ *    doing this are by telling ATSUI to (1) use a solid color to
+ *    repaint the background (2) use a callback function to repaint the
+ *    background. This union provides that information to ATSUI. See
+ *    the definitions of ATSUUnhighlightData, RedrawBackgroundProcPtr,
+ *    and ATSUSetHighlightingMethod for more information.
+ */
+union ATSUBackgroundData {
+
+  /*
+   * Specifies a color for ATSUI to repaint the background.
+   */
+  ATSUBackgroundColor  backgroundColor;
+
+  /*
+   * Specifies a Universal Procedure Pointer for ATSUI to call to
+   * redraw the background.
+   */
+  RedrawBackgroundUPP  backgroundUPP;
+};
+typedef union ATSUBackgroundData        ATSUBackgroundData;
+
+/*
+ *  ATSUUnhighlightData
+ *  
+ *  Summary:
+ *    Struct for defining a method for ATSUI to unhighlight text.
+ *  
+ *  Discussion:
+ *    There are two methods of highlighting available on Mac OS X:
+ *    invert and redraw. For the invert method, no unhighlight method
+ *    needs to be specified. ATSUI will simply higlight text by
+ *    performing a color inversion on the area surrounding the test.
+ *    However, for best results, the redraw method is perferred. With
+ *    this method, ATSUI will redraw text with a new background when
+ *    highlighting, and redraw it again when unhighlighting. When using
+ *    the redraw method, ATSUI needs to know how to restore the
+ *    backround when unhighlighting text. That is where the unhighlight
+ *    data comes in. This struct tells ATSUI how to restore the
+ *    background after a highlight. There are two methods for
+ *    specifying this information to ATSUI. One is by specifying a
+ *    solid color, the other by providing a callback for redrawing part
+ *    of the background.
+ */
+struct ATSUUnhighlightData {
+
+  /*
+   * Determines which method to use for restoring the background after
+   * a highlight; solid color (kATSUBackgroundColor), or drawing
+   * callback (kATSUBackgroundCallback). See also the definition of
+   * ATSUBackgroundDataType.
+   */
+  ATSUBackgroundDataType  dataType;
+
+  /*
+   * This union provides the actual data for ATSUI to use when
+   * redrawing the background. See the definition of ATSUBackgroundData
+   * for more information.
+   */
+  ATSUBackgroundData  unhighlightData;
+};
+typedef struct ATSUUnhighlightData      ATSUUnhighlightData;
+/********************************************************************************/
+/* Other ATSUI constants                                                        */
+/********************************************************************************/
+
+/*
+ *  Summary:
+ *    Line direction types
+ *  
+ *  Discussion:
+ *    These constants are used with the kATSULineDirectionTag control
+ *    to determine overall line direction.
+ */
+enum {
+
+  /*
+   * Imposes left-to-right or top-to-bottom dominant direction.
+   */
+  kATSULeftToRightBaseDirection = 0,
+
+  /*
+   * Impose right-to-left or bottom-to-top dominant direction.
+   */
+  kATSURightToLeftBaseDirection = 1
+};
+
+#define kATSUStartAlignment         ((Fract) 0x00000000L)
+#define kATSUEndAlignment           ((Fract) 0x40000000L)
+#define kATSUCenterAlignment        ((Fract) 0x20000000L)
+#define kATSUNoJustification        ((Fract) 0x00000000L)
+#define kATSUFullJustification      ((Fract) 0x40000000L)
+
+/*
+ *  Summary:
+ *    This constant will be returned from ATSUFindFontFromName if no
+ *    valid font can be found. If you pass this constant to
+ *    ATSUSetAttributes, it will produce an error.
+ */
+enum {
+  kATSUInvalidFontID            = 0
+};
+
+
+/*
+ *  Summary:
+ *    Pass this constant to line breaking functions (i.e.,
+ *    ATSUBreakLine, ATSUBatchBreakLines) if you have already set a
+ *    line width as a layout control via the kATSULineWidthTag
+ *    attribute.
+ */
+enum {
+  kATSUUseLineControlWidth      = 0x7FFFFFFF
+};
+
+
+/*
+ *  Summary:
+ *    Pass this constant to the iSelector parameter of the
+ *    ATSUGetFontFeatureNameCode function if you wish to obtain the
+ *    name code for a feature type rather than a feature selector.
+ */
+enum {
+  kATSUNoSelector               = 0x0000FFFF
+};
+
+
+/*
+ *  Summary:
+ *    Text buffer convenience constants.
+ *  
+ *  Discussion:
+ *    These constants refer to the beginning and end of a text buffer.
+ *    Functions which accept these constants are marked below. Do not
+ *    pass these constants to functions which do not explicity state
+ *    they will accept them.
+ */
+enum {
+
+  /*
+   * Refers to the beginning of a text buffer.
+   */
+  kATSUFromTextBeginning        = (UInt32)0xFFFFFFFF,
+
+  /*
+   * Refers to the end of a text buffer.
+   */
+  kATSUToTextEnd                = (UInt32)0xFFFFFFFF,
+
+  /*
+   * Used for bidi cursor movement between paragraphs.
+   */
+  kATSUFromPreviousLayout       = (UInt32)0xFFFFFFFE,
+
+  /*
+   * Used for bidi cursor movement between paragraphs.
+   */
+  kATSUFromFollowingLayout      = (UInt32)0xFFFFFFFD
+};
+
+
+/*
+ *  Summary:
+ *    Other convenience constants.
+ */
+enum {
+
+  /*
+   * Pass this constant to functions that require a set of coordinates
+   * (i.e., ATSUDrawText, ATSUHighlightText) if you want ATSUI to use
+   * the current Quickdraw graphics port pen location.
+   */
+  kATSUUseGrafPortPenLoc        = (UInt32)0xFFFFFFFF,
+
+  /*
+   * Pass this constant to functions such as ATSUClearAttributes and
+   * ATSUClearLayoutControls if you wish to clear all settings instead
+   * of a specific array of settings.
+   */
+  kATSUClearAll                 = (UInt32)0xFFFFFFFF
+};
+
+
+#pragma pack(pop)
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* __ATSUNICODETYPES__ */
+

```