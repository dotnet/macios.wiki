#PrintCore.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PDEPluginInterface.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PDEPluginInterface.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PDEPluginInterface.h	2018-08-17 19:14:51.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PDEPluginInterface.h	2019-05-18 21:39:33.000000000 -0400
@@ -29,7 +29,7 @@
 @class NSView;
 
 /*!
- * @protocol	PDEPlugIn
+ * @name	PDEPlugIn
  * @abstract	An instance implementing methods in the PDEPlugIn informal protocol protocol
  *				acts as a factory for PDEPanels. The factory is provided with the type
  *				of printer panel needed (page setup or print dialog) as well as
@@ -78,7 +78,7 @@
 
 
 /*!
- * @protocol	PDEPanel
+ * @name	PDEPanel
  * @abstract	A print dialog plugin should have an instance implementing methods
  *				from the PDEPanel informal protocol. Each such instance handles a single
  *				print dialog panel.
@@ -287,7 +287,7 @@
 
 
 /*!
- * @protocol	PDEPlugInCallbackProtocol
+ * @name	PDEPlugInCallbackProtocol
  * @abstract	An informal protocol implemented by the print system so
  *				that printing dialog extensions can obtain information
  *				about the current printer and print job.
@@ -306,7 +306,7 @@
  * @method		printSession
  * @abstract	Return a reference to the current print session.
  */
-- (PMPrintSession) printSession;
+- (nullable PMPrintSession) printSession;
 
 /*!
  * @method		printSettings
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PMDefinitions.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PMDefinitions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PMDefinitions.h	2018-08-17 19:14:51.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PMDefinitions.h	2019-05-18 21:39:33.000000000 -0400
@@ -24,9 +24,6 @@
 #pragma once
 #endif
 
-#if !__LP64__
-#pragma options align=mac68k
-#endif /* !__LP64__ */
 
 /* Printing objects */
 typedef const void *                    PMObject;
@@ -218,7 +215,6 @@
   kPMInvalidPrintSettings       = -30875, /* the printsettings reference is invalid */
   kPMInvalidPageFormat          = -30876, /* the pageformat reference is invalid */
   kPMValueOutOfRange            = -30877, /* a value passed in is out of range */
-  kPMLockIgnored                = -30878 /* the lock value was ignored */
 };
 
 enum {
@@ -311,12 +307,5 @@
 */
 #define kPMPresetGraphicsTypeNone 		CFSTR("None")
 
-
-
-#if !__LP64__
-#pragma options align=reset
-#endif
-
-
 #endif /* __PMDEFINITIONS__ */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PMErrors.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PMErrors.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PMErrors.h	2018-08-17 19:14:51.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PMErrors.h	2019-05-18 21:39:33.000000000 -0400
@@ -45,7 +45,6 @@
     kPMInvalidPrintSettings     = -30875,        	/* the printsettings reference is invalid */
     kPMInvalidPageFormat        = -30876,        	/* the pageformat reference is invalid */
     kPMValueOutOfRange          = -30877,         	/* a value passed in is out of range */
-    kPMLockIgnored              = -30878        	/* the lock value was ignored */
 
     kPMInvalidPrintSession      = -30879,          	/* the print session is invalid */
     kPMInvalidPrinter           = -30880,        	/* the printer reference is invalid */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PMPrintAETypes.r /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PMPrintAETypes.r
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PMPrintAETypes.r	2018-08-17 19:13:43.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PMPrintAETypes.r	1969-12-31 19:00:00.000000000 -0500
@@ -1,101 +0,0 @@
-/*
-     File:       PMPrintAETypes.r
- 
-     Contains:   Mac OS X Printing Manager AE definitions.
- 
-     Version:    Technology: Mac OS X
-                 Release:    1.0
- 
-     Copyright (c) 2003,2008 by Apple Inc. All Rights Reserved.
- 
-     Bugs?:      For bug reports, consult the following page on
-                 the World Wide Web:
- 
-                     http://developer.apple.com/bugreporter/
-*/
-
-#ifndef __PMPrintAETypes_R__
-#define __PMPrintAETypes_R__
-
-#ifndef __CORESERVICES_R__
-#include <CoreServices/CoreServices.r>
-#endif
-
-#define	kPMPrintSettingsAEType			'pset'
-#define kPMShowPrintDialogAEType		'pdlg'
-#define kPMPrinterAEType                'trpr'
-
-#define kPMCopiesAEProp					"copies"
-#define kPMCopiesAEKey					'lwcp'
-#define kPMCopieAEType					typeSInt32
-
-#define kPMCollateAEProp				"collating"
-#define kPMCollateAEKey					'lwcl'
-#define kPMCollateAEType				typeBoolean
-
-#define kPMFirstPageAEProp				"starting page"
-#define kPMFirstPageAEKey				'lwfp'
-#define kPMFirstPageAEType				typeSInt32
-
-#define kPMLastPageAEProp				"ending page"
-#define kPMLastPageAEKey				'lwlp'
-#define kPMLastPageAEType				typeSInt32
-
-#define kPMLayoutAcrossAEProp				"pages across"
-#define kPMLayoutAcrossAEKey				'lwla'
-#define kPMLayoutAcrossAEType				typeSInt32
-
-#define kPMLayoutDownAEProp				"pages down"
-#define kPMLayoutDownAEKey				'lwld'
-#define kPMLayoutDownAEType				typeSInt32
-
-#define kPMErrorHandlingAEProp				"error handling"
-#define kPMErrorHandlingAEKey				'lweh'
-#define kPMErrorHandlingAEType				typeEnumerated
-
-#define kPMPrintTimeAEProp				"requested print time"
-#define kPMPrintTimeAEKey				'lwqt'
-#define kPMPrintTimeAEType				cLongDateTime
-
-#define kPMFeatureAEProp				"printer features"
-#define kPMFeatureAEKey					'lwpf'
-#define kPMFeatureAEType				typeAEList
-
-#define	kPMFaxNumberAEProp				"fax number"
-#define kPMFaxNumberAEKey				'faxn'
-#define kPMFaxNumberAEType				typeChar
-
-#define kPMTargetPrinterAEProp			"target printer"
-#define kPMTargetPrinterAEKey			'trpr'
-#define kPMTargetPrinterAEType			typeChar
-
-// overrides all other settings
-#define kPMPDFWorkFlowAEProp		"PDF work flow"
-#define kPMPDFWorkFlowAEKey			'wrkf'
-#define kPMPDFWorkFlowAEType		typeUTF8Text
-
-// Overrides all other settings except kPMPDFWorkFlowAEProp
-// Can optionally target a specific printer's preset by setting kPMTargetPrinterAEProp
-// Search order is as follows: custom per printer presets, general printer presets, global presets
-#define kPMPresetAEProp				"preset"
-#define kPMPresetAEKey				'prst'
-#define kPMPresetAEType				typeUTF8Text
-
-// Pass in where to save the file Ex. "/tmp/foo.pdf"
-#define kPMSaveAsPDFAEProp			"save as PDF"
-#define kPMSaveAsPDFAEKey			'spdf'
-#define kPMSaveAsPDFAEType			typeFileURL
-
-// Pass in where to save the file Ex. "/tmp/foo.ps"
-#define kPMSaveAsPSAEProp			"save as PS"
-#define kPMSaveAsPSAEKey			'sps '
-#define kPMSaveAsPSAEType			typeFileURL
-
-/*** Enumerations ***/
-
-/* For kPMErrorHandlingAEType */
-#define kPMErrorHandlingStandardEnum		'lwst'
-#define kPMErrorHandlingDetailedEnum		'lwdt'
-
-
-#endif		// __PMPrintAETypes_R__
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PMPrintingDialogExtensions.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PMPrintingDialogExtensions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PMPrintingDialogExtensions.h	2018-08-17 19:14:51.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PMPrintingDialogExtensions.h	2019-05-18 21:39:33.000000000 -0400
@@ -62,6 +62,7 @@
 /* Unimplemented Standard */
 #define kPMColorPDEKindID               CFSTR("com.apple.print.pde.ColorKind")
 #define kPMMediaQualityPDEKindID        CFSTR("com.apple.print.pde.MediaQualityPDEKind")
+#define kPMWatermarkPDEKindID           CFSTR("com.apple.print.pde.WatermarkPDEKind")
 
 /* Key to represent information about display order for Cocoa summary info */
 #define	SUMMARY_DISPLAY_ORDER		CFSTR("Summary Display Order")
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PrintCore.r /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PrintCore.r
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PrintCore.r	2018-08-17 19:13:43.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/PrintCore.framework/Headers/PrintCore.r	1969-12-31 19:00:00.000000000 -0500
@@ -1,27 +0,0 @@
-/*
-     File:       PrintCore.r
- 
-     Contains:   Printing functions that have no UI
- 
-     Copyright (c) 2000-2006,2008 Apple Inc. All Rights Reserved.
- 
-     Bugs?:      For bug reports, consult the following page on
-                 the World Wide Web:
- 
-                     http://developer.apple.com/bugreporter/
- 
-*/
-
-#ifndef __PRINTCORE_R__
-#define __PRINTCORE_R__
-
-#ifndef __CORESERVICES_R__
-#include <CoreServices/CoreServices.r>
-#endif
-
-#ifndef __PMPrintAETypes_R__
-#include <PrintCore/PMPrintAETypes.r>
-#endif
-
-#endif /* __PRINTCORE_R__ */
-

```