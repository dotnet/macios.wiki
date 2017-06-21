#Kernel.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOInterruptAccounting.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOInterruptAccounting.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOInterruptAccounting.h	2017-05-20 22:00:26.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOInterruptAccounting.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,157 +0,0 @@
-/*
- * Copyright (c) 2014 Apple Computer, Inc. All rights reserved.
- *
- * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
- * 
- * This file contains Original Code and/or Modifications of Original Code
- * as defined in and that are subject to the Apple Public Source License
- * Version 2.0 (the 'License'). You may not use this file except in
- * compliance with the License. The rights granted to you under the License
- * may not be used to create, or enable the creation or redistribution of,
- * unlawful or unlicensed copies of an Apple operating system, or to
- * circumvent, violate, or enable the circumvention or violation of, any
- * terms of an Apple operating system software license agreement.
- * 
- * Please obtain a copy of the License at
- * http://www.opensource.apple.com/apsl/ and read it before using this file.
- * 
- * The Original Code and all software distributed under the License are
- * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
- * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
- * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
- * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
- * Please see the License for the specific language governing rights and
- * limitations under the License.
- * 
- * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
- */
-
-#ifndef __IOKIT_IOINTERRUPTACCOUNTING_H
-#define __IOKIT_IOINTERRUPTACCOUNTING_H
-
-#include <IOKit/IOReportTypes.h>
-
-/*
- * This header contains definitions that will be needed by userspace clients of the interrupt accounting
- * mechanisms.
- */
-
-#define IA_INDEX_MAX (255)
-#define IA_INDEX_MASK (0xFFULL)
-#define IA_STATISTIC_INDEX_SHIFT (0ULL)
-#define IA_INTERRUPT_INDEX_SHIFT (16ULL)
-
-/*
- * For the moment, the indices aren't preprocessor visible, so any changes to this code will need to be
- * careful to ensure that the defined number of statistics matches (or is greater than) the actual number
- * of statistics, to avoid channel ID collisions... because that would be bad.
- */
-#define IA_NUM_INTERRUPT_ACCOUNTING_STATISTICS (10)
-
-/*
- * Channel ID related definitions.  These serve to denote the namespace of interrupt accounting in the
- * context of IOReporter-based clients.  Interrupt accounting distinguishes between interrupts based on
- * the nub the interrupt was registered relative to, and the nub relative interrupt index (i.e, the
- * namespace for interrupt accounting is {nub ID, interrupt index}).  IOReporting already knows about
- * nubs (in the context of IOService), however it has no built in knowledge of interrupt accounting.
- * As a result of this, it is the responsibility of the IOReporting client to request any desired
- * statistics on a per-index basis (i.e, if you want to get the first level interrupt count for all
- * interrupts, you must express an interest in the first level interrupt count statistic for index 0, 1,
- * 2, and so on, to a reasonable maximum).
- */
-
-/*
- * These delimit the channel ID namespace for interrupt accounting.
- */
-#define IA_BASE_CHANNEL_ID IOREPORT_MAKEID('I', 'n', 't', 'r', 0, 0, 0, 0) /* First valid channel ID */
-#define IA_MAX_CHANNEL_ID IOREPORT_MAKEID('I', 'n', 't', 'r', 0xFF, 0xFF, 0xFF, 0xFF) /* Last valid channel ID */
-
-/*
- * Given a nub-relative interrupt index (an index into the interrupt specifiers), and the index of a
- * interrupt accounting statistic, returns the channel id for that statistic.
- */
-#define IA_GET_CHANNEL_ID(interruptIndex, statisticIndex) \
-    ((IA_BASE_CHANNEL_ID) + \
-    ((interruptIndex % IA_INDEX_MASK) << IA_INTERRUPT_INDEX_SHIFT) + \
-    ((statisticIndex % IA_INDEX_MASK) << IA_STATISTIC_INDEX_SHIFT))
-
-/*
- * Extracts the interrupt index, given a channel ID.
- */
-#define IA_GET_INTERRUPT_INDEX(channelID) \
-    (((channelID - IA_BASE_CHANNEL_ID) >> IA_INTERRUPT_INDEX_SHIFT) % IA_INDEX_MASK)
-
-/*
- * Extracts the statistic index, given a channel ID.
- */
-#define IA_GET_STATISTIC_INDEX(channelID) \
-    (((channelID - IA_BASE_CHANNEL_ID) >> IA_STATISTIC_INDEX_SHIFT) % IA_INDEX_MASK)
-
-/*
- * This enum defines the basic statistics we gather for each interrupt.  Currently, the information
- * we gather falls into roughly three buckets: interrupt related (counts, times), scheduler related
- * (thread wakeups), and power related (package/cpu state changes).
- *
- * First Level Count: This represents the number of times that this interrupt has fired (more
- *   specifically, the number of times we have run the handler we expect to run in interrupt context).
- *
- * Second Level Count: This represents the number of times we have run any second level handler for
- *   this interrupt (more specifically, the handler we expect to be run in the regular kernel context).
- *
- * First Level Time: This represents the aggregate time spent running the first level handler.  For
- *   some interrupts, this value will be 0, as this is not meant to track time spent running generic
- *   IOKit code for the interrupt (i.e, IOInterruptEventSource code), but instead any custom code run
- *   at the interrupt context (i.e, the filter installed for an IOFilterInterruptEventSource).
- *
- * Second Level CPU Time: This represents the aggregate time spent actually running the second level
- *   handler on the CPU.  As the second level handler may block or be preempted, it is meaningful to
- *   distinguish this from the system time spent handling the interrupt.  As was the case for the
- *   first level handler, this does not attempt to track the time spent running generic IOKit code
- *   (i.e, IOInterruptEventSource code or IOWorkLoop code), but instead attempts to track the time
- *   spent running the handler that was installed.
- *
- * Second Level System Time: This represents the aggregate time spent in the second level handler;
- *   this will include time where the handler was blocked or had been preempted.  This should equate
- *   to the wall time spent handling an interrupt (as long as we don't allow the system to go to
- *   sleep while a second level handler is running).
- *
- * No Thread Wakeups: The number of times that the interrupt did not attempt to wake up a thread
- *   (typically the work loop for the interrupt source is woken up).
- *
- * Total Thread Wakeups: The aggregate number of threads (non-unique) woken up by the interrupt.
- *   If no threads were actually woken up for an interrupt (i.e, the work loop thread was already
- *   runnable), this value will not change.
- *
- * Package Wakeups: The number of times that this interrupt woke up the package (as defined by the
- *   scheduler).
- *
- * CPU Wakeups: The number of times that this interrupt woke up a CPU (forcing it to go through the
- *   reset path).
- *
- * Idle Exits: The number of times that this interrupt forced a CPU out of the idle loop (the CPU
- *   had to exit an idle state to handle the interrupt, but it did not need to go through the reset
- *   path).
- */
-enum {
-    kInterruptAccountingFirstLevelCountIndex = 0, /* Number of times we invoked the top level handler */
-    kInterruptAccountingSecondLevelCountIndex, /* Number of times we invoked the workloop action */
-    kInterruptAccountingFirstLevelTimeIndex, /* Time spent in the top level handler, if one was installed */
-    kInterruptAccountingSecondLevelCPUTimeIndex, /* CPU time spent in the workloop action */
-    kInterruptAccountingSecondLevelSystemTimeIndex, /* System time spent in the workloop action */
-    kInterruptAccountingNoThreadWakeupsIndex, /* Number of first level (filter) invocations that did not wake up a thread */
-    kInterruptAccountingTotalThreadWakeupsIndex, /* Number of actual thread wakeups caused by this interrupt */
-    kInterruptAccountingPackageWakeupsIndex, /* Number of times this interrupt woke up the package */
-    kInterruptAccountingCPUWakeupsIndex, /* Number of times this interrupt woke up a CPU */
-    kInterruptAccountingIdleExitsIndex, /* Number of times this interrupt forced a CPU out of the idle loop */
-    kInterruptAccountingInvalidStatisticIndex /* Sentinel value for checking for a nonsensical index */
-};
-
-/*
- * IOReporting group name; exposed publicly for the purpose of getting channels by group
- * name; other strings (subgroup names, statistic names) are not exposed, as we may want
- * to change them in the future.
- */
-#define kInterruptAccountingGroupName "Interrupt Statistics (by index)"
-
-#endif /* __IOKIT_IOINTERRUPTACCOUNTING_PRIVATE_H */
-
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOLib.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOLib.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOLib.h	2017-05-20 22:00:30.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOLib.h	2017-06-14 00:04:05.000000000 -0400
@@ -77,7 +77,7 @@
     @param size Size of the memory requested.
     @result Pointer to the allocated memory, or zero on failure. */
 
-void * IOMalloc(vm_size_t size);
+void * IOMalloc(vm_size_t size)  __attribute__((alloc_size(1)));
 
 /*! @function IOFree
     @abstract Frees memory allocated with IOMalloc.
@@ -96,7 +96,7 @@
     @param alignment Byte count of the alignment for the memory. For example, pass 256 to get memory allocated at an address with bit 0-7 zero.
     @result Pointer to the allocated memory, or zero on failure. */
 
-void * IOMallocAligned(vm_size_t size, vm_offset_t alignment);
+void * IOMallocAligned(vm_size_t size, vm_offset_t alignment) __attribute__((alloc_size(1)));
 
 /*! @function IOFreeAligned
     @abstract Frees memory allocated with IOMallocAligned.
@@ -115,7 +115,7 @@
     @result Virtual address of the allocated memory, or zero on failure. */
 
 void * IOMallocContiguous(vm_size_t size, vm_size_t alignment,
-			   IOPhysicalAddress * physicalAddress) __attribute__((deprecated));
+			   IOPhysicalAddress * physicalAddress) __attribute__((deprecated)) __attribute__((alloc_size(1)));
 
 /*! @function IOFreeContiguous
     @abstract Deprecated - use IOBufferMemoryDescriptor. Frees memory allocated with IOMallocContiguous.
@@ -133,7 +133,7 @@
     @param alignment Byte count of the alignment for the memory. For example, pass 256 to get memory allocated at an address with bits 0-7 zero.
     @result Pointer to the allocated memory, or zero on failure. */
 
-void * IOMallocPageable(vm_size_t size, vm_size_t alignment);
+void * IOMallocPageable(vm_size_t size, vm_size_t alignment) __attribute__((alloc_size(1)));
 
 /*! @function IOFreePageable
     @abstract Frees memory allocated with IOMallocPageable.
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOPlatformExpert.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOPlatformExpert.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOPlatformExpert.h	2017-05-20 22:00:33.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOPlatformExpert.h	2017-06-14 00:04:07.000000000 -0400
@@ -67,6 +67,7 @@
 
 // Save the Panic Info.  Returns the number of bytes saved.
 extern UInt32 PESavePanicInfo(UInt8 *buffer, UInt32 length);
+extern void PESavePanicInfoAction(void *buffer, size_t length);
 
 extern long PEGetGMTTimeOfDay( void );
 extern void PESetGMTTimeOfDay( long secs );
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/bluetooth/BluetoothAssignedNumbers.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/bluetooth/BluetoothAssignedNumbers.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/bluetooth/BluetoothAssignedNumbers.h	2017-05-20 22:21:13.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/bluetooth/BluetoothAssignedNumbers.h	2017-06-14 00:23:15.000000000 -0400
@@ -1,6 +1,6 @@
 /*
 	File:		BluetoothAssignedNumbers.h
-	Copyright:	(c) 2001-2012 by Apple, Inc. All rights reserved.
+	Copyright:	(c) 2001-2017 by Apple, Inc. All rights reserved.
 */
 
 #pragma once
@@ -12,6 +12,17 @@
 #pragma mark -
 #pragma mark === General ===
 
+//==================================================================================================================
+//	General
+//==================================================================================================================
+
+/*
+ BluetoothCompanyIdentifers
+ 
+ The "living document" can be found on the Bluetooth SIG website:
+ https://www.bluetooth.com/specifications/assigned-numbers/company-identifiers
+ */
+
 enum BluetoothCompanyIdentifers
 {
 	kBluetoothCompanyIdentiferEricssonTechnologyLicensing						=	0,
@@ -105,10 +116,184 @@
 	kBluetoothCompanyIdentiferVisio												=	88,
 	kBluetoothCompanyIdentiferNordicSemiconductor								=	89,
 	kBluetoothCompanyIdentiferEMMicroElectronicMarin							=	90,
-
+	kBluetoothCompanyIdentiferRalinkTechnology									=	91,
+	kBluetoothCompanyIdentiferBelkinInternational								=	92,
+	kBluetoothCompanyIdentiferRealtekSemiconductor								=	93,
+	kBluetoothCompanyIdentiferStonestreetOne									=	94,
+	kBluetoothCompanyIdentiferWicentric											=	95,
+	kBluetoothCompanyIdentiferRivieraWaves										=	96,
+	kBluetoothCompanyIdentiferRDAMicroelectronics								=	97,
+	kBluetoothCompanyIdentiferGibsonGuitars										=	98,
+	kBluetoothCompanyIdentiferMiCommand											=	99,
+	kBluetoothCompanyIdentiferBandXIInternational								=	100,
+	kBluetoothCompanyIdentiferHewlettPackard									=	101,
+	kBluetoothCompanyIdentifer9SolutionsOy										=	102,
+	kBluetoothCompanyIdentiferGNNetcom											=	103,
+	kBluetoothCompanyIdentiferGeneralMotors										=	104,
+	kBluetoothCompanyIdentiferAAndDEngineering									=	105,
+	kBluetoothCompanyIdentiferMindTree											=	106,
+	kBluetoothCompanyIdentiferPolarElectroOY									=	107,
+	kBluetoothCompanyIdentiferBeautifulEnterprise								=	108,
+	kBluetoothCompanyIdentiferBriarTek											=	109,
+	kBluetoothCompanyIdentiferSummitDataCommunications							=	110,
+	kBluetoothCompanyIdentiferSoundID											=	111,
+	kBluetoothCompanyIdentiferMonster											=	112,
+	kBluetoothCompanyIdentiferConnectBlueAB										=	113,
+	kBluetoothCompanyIdentiferShangHaiSuperSmartElectronics						=	114,
+	kBluetoothCompanyIdentiferGroupSense										=	115,
+	kBluetoothCompanyIdentiferZomm												=	116,
+	kBluetoothCompanyIdentiferSamsungElectronics								=	117,
+	kBluetoothCompanyIdentiferCreativeTechnology								=	118,
+	kBluetoothCompanyIdentiferLairdTechnologies									=	119,
+	kBluetoothCompanyIdentiferNike												=	120,
+	kBluetoothCompanyIdentiferLessWire											=	121,
+	kBluetoothCompanyIdentiferMStarTechnologies									=	122,
+	kBluetoothCompanyIdentiferHanlynnTechnologies								=	123,
+	kBluetoothCompanyIdentiferAAndRCambridge									=	124,
+	kBluetoothCompanyIdentiferSeersTechnology									=	125,
+	kBluetoothCompanyIdentiferSportsTrackingTechnologies						=	126,
+	kBluetoothCompanyIdentiferAutonetMobile										=	127,
+	kBluetoothCompanyIdentiferDeLormePublishingCompany							=	128,
+	kBluetoothCompanyIdentiferWuXiVimicro										=	129,
+	kBluetoothCompanyIdentiferSennheiserCommunications							=	130,
+	kBluetoothCompanyIdentiferTimeKeepingSystems								=	131,
+	kBluetoothCompanyIdentiferLudusHelsinki										=	132,
+	kBluetoothCompanyIdentiferBlueRadios										=	133,
+	kBluetoothCompanyIdentiferEquinux											=	134,
+	kBluetoothCompanyIdentiferGarminInternational								=	135,
+	kBluetoothCompanyIdentiferEcotest											=	136,
+	kBluetoothCompanyIdentiferGNResound											=	137,
+	kBluetoothCompanyIdentiferJawbone											=	138,
+	kBluetoothCompanyIdentiferTopconPositioningSystems							=	139,
+	kBluetoothCompanyIdentiferGimbal											=	140,
+	kBluetoothCompanyIdentiferZscanSoftware										=	141,
+	kBluetoothCompanyIdentiferQuintic											=	142,
+	kBluetoothCompanyIdentiferTelitWirelessSolutions							=	143,
+	kBluetoothCompanyIdentiferFunaiElectric										=	144,
+	kBluetoothCompanyIdentiferAdvancedPANMOBILSystems							=	145,
+	kBluetoothCompanyIdentiferThinkOptics										=	146,
+	kBluetoothCompanyIdentiferUniversalElectriconics							=	147,
+	kBluetoothCompanyIdentiferAirohaTechnology									=	148,
+	kBluetoothCompanyIdentiferNECLightning										=	149,
+	kBluetoothCompanyIdentiferODMTechnology										=	150,
+	kBluetoothCompanyIdentiferConnecteDevice									=	151,
+	kBluetoothCompanyIdentiferZero1TV											=	152,
+	kBluetoothCompanyIdentiferITechDynamicGlobalDistribution					=	153,
+	kBluetoothCompanyIdentiferAlpwise											=	154,
+	kBluetoothCompanyIdentiferJiangsuToppowerAutomotiveElectronics				=	155,
+	kBluetoothCompanyIdentiferColorfy											=	156,
+	kBluetoothCompanyIdentiferGeoforce											=	157,
+	kBluetoothCompanyIdentiferBose												=	158,
+	kBluetoothCompanyIdentiferSuuntoOy											=	159,
+	kBluetoothCompanyIdentiferKensingtonComputerProductsGroup					=	160,
+	kBluetoothCompanyIdentiferSRMedizinelektronik								=	161,
+	kBluetoothCompanyIdentiferVertu												=	162,
+	kBluetoothCompanyIdentiferMetaWatch											=	163,
+	kBluetoothCompanyIdentiferLinak												=	164,
+	kBluetoothCompanyIdentiferOTLDynamics										=	165,
+	kBluetoothCompanyIdentiferPandaOcean										=	166,
+	kBluetoothCompanyIdentiferVisteon											=	167,
+	kBluetoothCompanyIdentiferARPDevicesUnlimited								=	168,
+	kBluetoothCompanyIdentiferMagnetiMarelli									=	169,
+	kBluetoothCompanyIdentiferCaenRFID											=	170,
+	kBluetoothCompanyIdentiferIngenieurSystemgruppeZahn							=	171,
+	kBluetoothCompanyIdentiferGreenThrottleGames								=	172,
+	kBluetoothCompanyIdentiferPeterSystemtechnik								=	173,
+	kBluetoothCompanyIdentiferOmegawave											=	174,
+	kBluetoothCompanyIdentiferCinetix											=	175,
+	kBluetoothCompanyIdentiferPassifSemiconductor								=	176,
+	kBluetoothCompanyIdentiferSarisCyclingGroup									=	177,
+	kBluetoothCompanyIdentiferBekey												=	178,
+	kBluetoothCompanyIdentiferClarinoxTechnologies								=	179,
+	kBluetoothCompanyIdentiferBDETechnology										=	180,
+	kBluetoothCompanyIdentiferSwirlNetworks										=	181,
+	kBluetoothCompanyIdentiferMesoInternational									=	182,
+	kBluetoothCompanyIdentiferTreLab											=	183,
+	kBluetoothCompanyIdentiferQualcommInnovationCenter							=	184,
+	kBluetoothCompanyIdentiferJohnsonControls									=	185,
+	kBluetoothCompanyIdentiferStarkeyLaboratories								=	186,
+	kBluetoothCompanyIdentiferSPowerElectronics									=	187,
+	kBluetoothCompanyIdentiferAceSensor											=	188,
+	kBluetoothCompanyIdentiferAplix												=	189,
+	kBluetoothCompanyIdentiferAAMPofAmerica										=	190,
+	kBluetoothCompanyIdentiferStalmartTechnology								=	191,
+	kBluetoothCompanyIdentiferAMICCOMElectronics								=	192,
+	kBluetoothCompanyIdentiferShenzhenExcelsecuDataTechnology					=	193,
+	kBluetoothCompanyIdentiferGeneq												=	194,
+	kBluetoothCompanyIdentiferAdidas											=	195,
+	kBluetoothCompanyIdentiferLGElectronics										=	196,
+	kBluetoothCompanyIdentiferOnsetComputer										=	197,
+	kBluetoothCompanyIdentiferSelflyBV											=	198,
+	kBluetoothCompanyIdentiferQuupa												=	199,
+	kBluetoothCompanyIdentiferGeLo												=	200,
+	kBluetoothCompanyIdentiferEvluma											=	201,
+	kBluetoothCompanyIdentiferMC10												=	202,
+	kBluetoothCompanyIdentiferBinauricSE										=	203,
+	kBluetoothCompanyIdentiferBeatsElectronics									=	204,
+	kBluetoothCompanyIdentiferMicrochipTechnology								=	205,
+	kBluetoothCompanyIdentiferElgatoSystems										=	206,
+	kBluetoothCompanyIdentiferARCHOS											=	207,
+	kBluetoothCompanyIdentiferDexcom											=	208,
+	kBluetoothCompanyIdentiferPolarElectroEurope								=	209,
+	kBluetoothCompanyIdentiferDialogSemiconductor								=	210,
+	kBluetoothCompanyIdentiferTaixingbangTechnology								=	211,
+	kBluetoothCompanyIdentiferKawantech											=	212,
+	kBluetoothCompanyIdentiferAustcoCommunicationsSystems						=	213,
+	kBluetoothCompanyIdentiferTimexGroup										=	214,
+	kBluetoothCompanyIdentiferQualcommTechnologies								=	215,
+	kBluetoothCompanyIdentiferQualcommConnectedExperiences						=	216,
+	kBluetoothCompanyIdentiferVoyetraTurtleBeach								=	217,
+	kBluetoothCompanyIdentifertxtrGMBH											=	218,
+	kBluetoothCompanyIdentiferBiosentronics										=	219,
+	kBluetoothCompanyIdentiferProctorAndGamble									=	220,
+	kBluetoothCompanyIdentiferHosiden											=	221,
+	kBluetoothCompanyIdentiferMusik												=	222,
+	kBluetoothCompanyIdentiferMisfitWearables									=	223,
+	kBluetoothCompanyIdentiferGoogle											=	224,
+	kBluetoothCompanyIdentiferDanlers											=	225,
+	kBluetoothCompanyIdentiferSemilink											=	226,
+	kBluetoothCompanyIdentiferInMusicBrands										=	227,
+	kBluetoothCompanyIdentiferLSResearch										=	228,
+	kBluetoothCompanyIdentiferEdenSoftwareConsultants							=	229,
+	kBluetoothCompanyIdentiferFreshtemp											=	230,
+	kBluetoothCompanyIdentiferKSTechnologies									=	231,
+	kBluetoothCompanyIdentiferACTSTechnologies									=	232,
+	kBluetoothCompanyIdentiferVtrackSystems										=	233,
+	kBluetoothCompanyIdentiferNielsenKellerman									=	234,
+	kBluetoothCompanyIdentiferServerTechnology									=	235,
+	kBluetoothCompanyIdentiferBioResearchAssociates								=	236,
+	kBluetoothCompanyIdentiferJollyLogic										=	237,
+	kBluetoothCompanyIdentiferAboveAverageOutcomes								=	238,
+	kBluetoothCompanyIdentiferBitsplitters										=	239,
+	kBluetoothCompanyIdentiferPayPal											=	240,
+	kBluetoothCompanyIdentiferWitronTechnology									=	241,
+	kBluetoothCompanyIdentiferMorseProject										=	242,
+	kBluetoothCompanyIdentiferKentDisplays										=	243,
+	kBluetoothCompanyIdentiferNautilus											=	244,
+	kBluetoothCompanyIdentiferSmartifier										=	245,
+	kBluetoothCompanyIdentiferElcometer											=	246,
+	kBluetoothCompanyIdentiferVSNTechnologies									=	247,
+	kBluetoothCompanyIdentiferAceUni											=	248,
+	kBluetoothCompanyIdentiferStickNFind										=	249,
+	kBluetoothCompanyIdentiferCrystalCode										=	250,
+	kBluetoothCompanyIdentiferKOUKAMM											=	251,
+	kBluetoothCompanyIdentiferDelphi											=	252,
+	kBluetoothCompanyIdentiferValenceTech										=	253,
+	kBluetoothCompanyIdentiferStanleyBlackAndDecker								=	254,
+	kBluetoothCompanyIdentiferTypeProducts										=	255,
+	kBluetoothCompanyIdentiferTomTomInternational								=	256,
+	kBluetoothCompanyIdentiferFuGoo												=	257,
+	kBluetoothCompanyIdentiferKeiser											=	258,
+	kBluetoothCompanyIdentiferBangAndOlufson									=	259,
+	kBluetoothCompanyIdentiferPLUSLocationSystems								=	260,
+	kBluetoothCompanyIdentiferUbiquitousComputingTechnology						=	261,
+	kBluetoothCompanyIdentiferInnovativeYachtterSolutions						=	262,
+	kBluetoothCompanyIdentiferWilliamDemantHolding								=	263,
+	
 	kBluetoothCompanyIdentiferInteropIdentifier									=	65535
 };
 
+
 #pragma mark -
 #pragma mark === Baseband ===
 
@@ -658,6 +843,7 @@
 
 
 // HCI Versions
+// Living Document URL: https://www.bluetooth.com/specifications/assigned-numbers/host-controller-interface
 
 typedef enum BluetoothHCIVersions
 {
@@ -669,11 +855,13 @@
 	kBluetoothHCIVersionCoreSpecification3_0HS												=	0x05,
 	kBluetoothHCIVersionCoreSpecification4_0												=	0x06,
     kBluetoothHCIVersionCoreSpecification4_1												=	0x07,
-    kBluetoothHCIVersionCoreSpecification4_2												=	0x08
+	kBluetoothHCIVersionCoreSpecification4_2												=	0x08,
+	kBluetoothHCIVersionCoreSpecification5_0												=	0x09
 } BluetoothHCIVersions;
 
 
 // LMP Versions
+// Living Document URL: https://www.bluetooth.com/specifications/assigned-numbers/link-manager
 
 typedef enum BluetoothLMPVersions
 {
@@ -685,7 +873,8 @@
 	kBluetoothLMPVersionCoreSpecification3_0HS												=	0x05,
 	kBluetoothLMPVersionCoreSpecification4_0												=	0x06,
 	kBluetoothLMPVersionCoreSpecification4_1												=	0x07,
-    kBluetoothLMPVersionCoreSpecification4_2												=	0x08
+	kBluetoothLMPVersionCoreSpecification4_2												=	0x08,
+	kBluetoothLMPVersionCoreSpecification5_0												=	0x09
 } BluetoothLMPVersions;
 
 #ifdef	__cplusplus
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h	2017-05-20 22:10:27.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h	2017-06-14 00:14:30.000000000 -0400
@@ -146,8 +146,15 @@
     kIOFBNotifyWillNotify       = 80,
     kIOFBNotifyDidNotify        = 81,
 
-    kIOFBNotifyWSAAEnterDefer   = 90,
-    kIOFBNotifyWSAAExitDefer    = 91,
+    // <rdar://problem/32063590> IOGraphics needs to send WSAAWillExitDefer and WSAADidExitDefer instead of single message
+    kIOFBNotifyWSAAWillEnterDefer   = 90,   // since IOGRAPHICSTYPES_REV 53
+    kIOFBNotifyWSAAWillExitDefer    = 91,   // since IOGRAPHICSTYPES_REV 53
+
+    kIOFBNotifyWSAADidEnterDefer    = 92,   // since IOGRAPHICSTYPES_REV 53
+    kIOFBNotifyWSAADidExitDefer     = 93,   // since IOGRAPHICSTYPES_REV 53
+
+    kIOFBNotifyWSAAEnterDefer       = kIOFBNotifyWSAAWillEnterDefer,
+    kIOFBNotifyWSAAExitDefer        = kIOFBNotifyWSAAWillExitDefer,
 
     kIOFBNotifyTerminated       = 100, // since IOGRAPHICSTYPES_REV 49
 };
@@ -259,6 +266,7 @@
 {
     friend class IOFramebufferUserClient;
     friend class IOFramebufferSharedUserClient;
+    friend class IOFramebufferDiagnosticUserClient;
     friend class IOFramebufferParameterHandler;
     friend class IODisplay;
 
@@ -311,13 +319,13 @@
     semaphore_t                         vblSemaphore;
 
     /* memory ranges */
-    volatile unsigned char *            frameBuffer;
+    volatile unsigned char *            fFrameBuffer;
     unsigned int                        fTotalWidth;
     unsigned int                        rowBytes;
     unsigned int                        bytesPerPixel;
 
-    IOMemoryMap *                       vramMap;
-    IOByteCount                         vramMapOffset;
+    IOMemoryMap *                       fVramMap;
+    IOByteCount                         fVramMapOffset;
     OSArray *                           userAccessRanges;
     unsigned int                        suspended:1;
     unsigned int                        captured:1;
@@ -452,7 +460,7 @@
     virtual IOReturn newUserClient( task_t              owningTask,
                                     void *              security_id,
                                     UInt32              type,
-                                    IOUserClient **     handler ) APPLE_KEXT_OVERRIDE;
+                                    IOUserClient **     clientH ) APPLE_KEXT_OVERRIDE;
     virtual IOReturn callPlatformFunction( const OSSymbol * functionName,
                                     bool waitForFunction,
                                     void *p1, void *p2,
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h	2017-05-20 22:10:27.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h	2017-06-14 00:14:30.000000000 -0400
@@ -31,7 +31,7 @@
 extern "C" {
 #endif
 
-#define IOGRAPHICSTYPES_REV     52
+#define IOGRAPHICSTYPES_REV     54
 
 typedef SInt32  IOIndex;
 typedef UInt32  IOSelect;
@@ -281,6 +281,10 @@
     kIOFBLimitHDCPAttribute             = 'hdcp',
 
     kIOFBStop                           = 'stop',
+
+    kIOFBRedGammaScaleAttribute         = 'gslr',    // as of IOGRAPHICSTYPES_REV 54
+    kIOFBGreenGammaScaleAttribute       = 'gslg',    // as of IOGRAPHICSTYPES_REV 54
+    kIOFBBlueGammaScaleAttribute        = 'gslb',    // as of IOGRAPHICSTYPES_REV 54
 };
 
 // <rdar://problem/29184178> IOGraphics: Implement display state attribute for deteriming display state post wake
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDDevice.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDDevice.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDDevice.h	2017-05-20 22:14:05.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDDevice.h	2017-06-14 00:16:14.000000000 -0400
@@ -59,9 +59,9 @@
 /*!
     @typedef IOHIDCompletion
     @abstract Struct spefifying action to perform when set/get report completes.
-    @param target The target to pass to the action function.
-    @param action The function to call.
-    @param parameter The parameter to pass to the action function.
+    @var target The target to pass to the action function.
+    @var action The function to call.
+    @var parameter The parameter to pass to the action function.
 */
 typedef struct IOHIDCompletion {
     void * 			target;
@@ -192,7 +192,7 @@
     @discussion Release all resources that were previously allocated,
     then call super::free() to propagate the call to our superclass. */
 
-    virtual void free();
+    virtual void free() APPLE_KEXT_OVERRIDE;
 
 /*! @function handleOpen
     @abstract Handle a client open on the interface.
@@ -207,7 +207,7 @@
 
     virtual bool handleOpen(IOService *  client,
                             IOOptionBits options,
-                            void *       argument);
+                            void *       argument) APPLE_KEXT_OVERRIDE;
 
 /*! @function handleClose
     @abstract Handle a client close on the interface.
@@ -220,7 +220,7 @@
     @param client The client object that requested the close.
     @param options Options passed to IOService::close(). */
 
-    virtual void handleClose(IOService * client, IOOptionBits options);
+    virtual void handleClose(IOService * client, IOOptionBits options) APPLE_KEXT_OVERRIDE;
 
 /*! @function handleIsOpen
     @abstract Query whether a client has an open on the interface.
@@ -229,7 +229,7 @@
     @result true if the specified client, or any client if none (0) is
     specified, presently has an open on this object. */
 
-    virtual bool handleIsOpen(const IOService * client) const;
+    virtual bool handleIsOpen(const IOService * client) const APPLE_KEXT_OVERRIDE;
 
 /*! @function handleStart
     @abstract Prepare the hardware and driver to support I/O operations.
@@ -272,7 +272,7 @@
                                    void *          security_id,
                                    UInt32          type,
                                    OSDictionary *  properties,
-                                   IOUserClient ** handler );
+                                   IOUserClient ** handler ) APPLE_KEXT_OVERRIDE;
     IOReturn newUserClientInternal(task_t          owningTask,
                                    void *          security_id,
                                    OSDictionary *  properties,
@@ -301,11 +301,11 @@
     @discussion Prime the IOHIDDevice object and prepare it to support
     a probe() or a start() call. This implementation will simply call
     super::init().
-    @param A dictionary A property table associated with this IOHIDDevice
+    @param dictionary A dictionary associated with this IOHIDDevice
     instance.
     @result True on sucess, or false otherwise. */
 
-    virtual bool init( OSDictionary * dictionary = 0 );
+    virtual bool init( OSDictionary * dictionary = 0 ) APPLE_KEXT_OVERRIDE;
 
 /*! @function start
     @abstract Start up the driver using the given provider.
@@ -318,7 +318,7 @@
     to run with.
     @result True on success, or false otherwise. */
 
-    virtual bool start( IOService * provider );
+    virtual bool start( IOService * provider ) APPLE_KEXT_OVERRIDE;
 
 /*! @function stop
     @abstract Called by a provider (during its termination) before detaching
@@ -327,7 +327,7 @@
     resources. Subclasses are recommended to override handleStop().
     @param provider The provider that the driver was started on. */
 
-    virtual void stop( IOService * provider );
+    virtual void stop( IOService * provider ) APPLE_KEXT_OVERRIDE;
 
 /*! @function matchPropertyTable
     @abstract Called by the provider during a match
@@ -336,7 +336,7 @@
     @param table The property table that this device will match against
 */
 
-    virtual bool matchPropertyTable(OSDictionary * table, SInt32 * score);
+    virtual bool matchPropertyTable(OSDictionary * table, SInt32 * score) APPLE_KEXT_OVERRIDE;
 
 /*! @function message
     @abstract Receives messages delivered from an attached provider.
@@ -348,7 +348,7 @@
     @result An IOReturn code defined by the message type.
 */
 
-    virtual IOReturn message( UInt32 type, IOService * provider,  void * argument = 0 );
+    virtual IOReturn message( UInt32 type, IOService * provider,  void * argument = 0 ) APPLE_KEXT_OVERRIDE;
 
 /*! @function newTransportString
     @abstract Returns a string object that describes the transport
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDInterface.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDInterface.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDInterface.h	2017-05-20 22:14:05.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hid/IOHIDInterface.h	2017-06-14 00:16:14.000000000 -0400
@@ -32,7 +32,6 @@
 
 /*! @class IOHIDInterface : public IOService
     @abstract In kernel interface to a HID device.
-    @discussion
 */
 
 class IOHIDInterface: public IOService
@@ -48,7 +47,7 @@
         @param target Pointer to your data object.
         @param timestamp Time when the report was delivered.
         @param report A memory descriptor that describes the report. 
-        @param reportType The type of report.
+        @param type The type of report.
         @param reportID The ID of the report.
         @param refcon void * pointer to more data.
     */  
@@ -63,8 +62,8 @@
     /*!
         @typedef IOHIDInterface::CompletionAction
         @discussion Function called when HID I/O completes.
-        @param target
-        @param refcon
+        @param target Pointer to your data object.
+        @param refcon void * pointer to more data.
         @param status Completion status.
         @param bufferSizeRemaining Bytes left to be transferred.
     */
@@ -109,7 +108,7 @@
         then call super::free() to propagate the call to our superclass. 
     */
 
-    virtual void            free();
+    virtual void            free() APPLE_KEXT_OVERRIDE;
 
 public:
 
@@ -121,12 +120,12 @@
         @discussion Prime the IOHIDInterface object and prepare it to support
         a probe() or a start() call. This implementation will simply call
         super::init().
-        @param A dictionary A property table associated with this IOHIDInterface
+        @param dictionary A dictionary associated with this IOHIDInterface
         instance.
         @result True on sucess, or false otherwise. 
     */
 
-    virtual bool            init( OSDictionary * dictionary = 0 );
+    virtual bool            init( OSDictionary * dictionary = 0 ) APPLE_KEXT_OVERRIDE;
 
     /*! 
         @function start
@@ -138,10 +137,10 @@
         @result True on success, or false otherwise. 
     */
 
-    virtual bool            start( IOService * provider );
+    virtual bool            start( IOService * provider ) APPLE_KEXT_OVERRIDE;
     
 
-    virtual void            stop( IOService * provider );
+    virtual void            stop( IOService * provider ) APPLE_KEXT_OVERRIDE;
     /*! 
         @function matchPropertyTable
         @abstract Called by the provider during a match
@@ -152,7 +151,7 @@
 
     virtual bool            matchPropertyTable(
                                 OSDictionary *              table, 
-                                SInt32 *                    score);    
+                                SInt32 *                    score) APPLE_KEXT_OVERRIDE;
 
     virtual bool            open (
                                 IOService *                 client,
@@ -162,7 +161,7 @@
 
     virtual void			close(  
 								IOService *					client,
-								IOOptionBits				options = 0 );
+								IOOptionBits				options = 0 ) APPLE_KEXT_OVERRIDE;
 
     virtual OSString *      getTransport ();
     virtual UInt32          getLocationID ();
@@ -217,7 +216,7 @@
     virtual IOReturn        message(
                                 UInt32 type,
                                 IOService * provider,
-                                void * argument = NULL);
+                                void * argument = NULL) APPLE_KEXT_OVERRIDE;
     
     OSMetaClassDeclareReservedUsed(IOHIDInterface,  0);
     virtual UInt32             getReportInterval ();
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidevent/IOHIDEventService.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidevent/IOHIDEventService.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidevent/IOHIDEventService.h	2017-05-20 22:14:05.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidevent/IOHIDEventService.h	2017-06-14 00:16:14.000000000 -0400
@@ -115,11 +115,10 @@
 
 private:
     IOHIDKeyboard *         _keyboardNub;
-#ifdef POINTING_SHIM_SUPPORT
-    IOHIDPointing *         _pointingNub;
-#endif
+    IOHIDPointing *         _pointingNub;     //unused, keep to maintain layout
     IOHIDConsumer *         _consumerNub;
 
+    IONotifier *            _publishNotify;   //unused, keep to maintain layout
     IORecursiveLock *       _nubLock;
     
     void *                  _reserved0;
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDDescriptorParser.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDDescriptorParser.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDDescriptorParser.h	2017-05-20 22:14:05.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDDescriptorParser.h	2017-06-14 00:16:14.000000000 -0400
@@ -386,7 +386,6 @@
 /*!
   @function HIDCloseReportDescriptor
   @abstract Disposes of the memory the parser allocated for the HIDOpenReportDescriptor function.
-  @param hidReportDescriptor Contains a pointer to the actual HID report descriptor from the USB device's firmware
   @param preparsedDataRef Preparsed data reference for the report that is returned by the HIDOpenReportDescriptor function.  After making a call to the HIDCloseReportDescriptor function, the preparsedDataRef is invalid and should not be used.
   @result OSStatus Returns an error code if an error was encountered or noErr on success.
  */
@@ -506,7 +505,7 @@
   @param collection Specifies a link collection identifier to use as a search criteria.  If this parameter is non-zero, then only buttons that are part of the specified link collection are retrieved.
   @param usage Specifies a usage identifier to use as a search criteria.  If this parameter is non-zero, then only buttons that match the value specified are retrieved.
   @param buttonCaps Points to a caller-allocated buffer that will contain, on return, an array of HIDButtonCaps structures.  The structures contain information for all buttons that meet the search criteria.
-  @param buttonCapsLength On input, specifies the length, in array elements, of the buffer provided in the buttonCaps parameter.  On output, this parameter is set to the actual number of elements that were returned by the function call, in the buffer provided in the buttonCaps parameter, if the routine completed without error.  The correct length necessary to retrieve the button capabilities can be found in the capability data returned for the device by the HIDGetCaps function.
+  @param buttonCapsSize On input, specifies the length, in array elements, of the buffer provided in the buttonCaps parameter.  On output, this parameter is set to the actual number of elements that were returned by the function call, in the buffer provided in the buttonCaps parameter, if the routine completed without error.  The correct length necessary to retrieve the button capabilities can be found in the capability data returned for the device by the HIDGetCaps function.
   @param preparsedDataRef Preparsed data reference for the report that is retuned by the HIDOpenReportDescriptor function
   @result OSStatus Returns an error code if an error was encountered or noErr on success.
  */
@@ -530,7 +529,7 @@
   @param collection Specifies a link collection identifier to use as a search criteria.  If this parameter is non-zero, then only buttons that are part of the specified link collection are retrieved.
   @param usage Specifies a usage identifier to use as a search criteria.  If this parameter is non-zero, then only buttons that match the value specified are retrieved.
   @param buttonCaps Points to a caller-allocated buffer that will contain, on return, an array of HIDButtonCapabilities structures.  The structures contain information for all buttons that meet the search criteria.
-  @param buttonCapsLength On input, specifies the length, in array elements, of the buffer provided in the buttonCaps parameter.  On output, this parameter is set to the actual number of elements that were returned by the function call, in the buffer provided in the buttonCaps parameter, if the routine completed without error.  The correct length necessary to retrieve the button capabilities can be found in the capability data returned for the device by the HIDGetCaps function.
+  @param buttonCapsSize On input, specifies the length, in array elements, of the buffer provided in the buttonCaps parameter.  On output, this parameter is set to the actual number of elements that were returned by the function call, in the buffer provided in the buttonCaps parameter, if the routine completed without error.  The correct length necessary to retrieve the button capabilities can be found in the capability data returned for the device by the HIDGetCaps function.
   @param preparsedDataRef Preparsed data reference for the report that is retuned by the HIDOpenReportDescriptor function
   @result OSStatus Returns an error code if an error was encountered or noErr on success.
  */
@@ -790,7 +789,7 @@
   @param usageValue Specifies the physical, or scaled, value to be set in the value for the given report.
   @param preparsedDataRef Preparsed data reference for the report that is retuned by the HIDOpenReportDescriptor function
   @param report Points to the caller-allocated buffer that contains the device report data.
-  @param Specifies the length, in bytes of the report data specified in the report parameter.
+  @param reportLength Specifies the length, in bytes of the report data specified in the report parameter.
   @result OSStatus Returns an error code if an error was encountered or noErr on success.
  */
 
@@ -891,7 +890,7 @@
   @param currentUsageList Points to the newer button list to be used for comparison.
   @param breakUsageList On return, points to a caller-allocated buffer that contains the buttons set in the older list, specified in the previousUsageList parameter, but not set in the new list, specified in the currentUsageList parameter.
   @param makeUsageList On return, points to a caller-allocated buffer that contains the buttons set in the new list, specified in the currentUsageList parameter, but not set in the old list, specified in the previousUsageList parameter.
-  @param usageListsLength Specifies the length, in array elements, of the buffers provided in the currentUsageList and previousUssageList parameters.
+  @param usageListsSize Specifies the length, in array elements, of the buffers provided in the currentUsageList and previousUssageList parameters.
   @result OSStatus Returns an error code if an error was encountered or noErr on success.
  */
 
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDShared.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDShared.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDShared.h	2017-05-20 22:14:05.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDShared.h	2017-06-14 00:16:14.000000000 -0400
@@ -283,6 +283,13 @@
 
 #define kIOHIDMessageOpenedByEventSystem  iokit_vendor_specific_msg(1)
 
+/*!
+ @defined kIOHIDMessageRelayServiceInterfaceActive
+ @abstract message from IOHIDDevice to indicate that the IOHIDRelayService's USB interface is active.
+ */
+
+#define kIOHIDMessageRelayServiceInterfaceActive     iokit_vendor_specific_msg(2)
+
 
 __END_DECLS
 
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDSystem.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDSystem.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDSystem.h	2017-05-20 22:14:05.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDSystem.h	2017-06-14 00:16:14.000000000 -0400
@@ -55,7 +55,7 @@
 #include <IOKit/hidsystem/IOHIDShared.h>
 #include <IOKit/hidsystem/IOHIDTypes.h>
 #include <IOKit/hidsystem/IOLLEvent.h>
-#include <IOKit/IODataQueue.h>
+#include <IOKit/IOSharedDataQueue.h>
 #include <IOKit/hidsystem/ev_keymap.h>		/* For NX_NUM_SCANNED_SPECIALKEYS */
 
 // The following messages should be unique across the entire system
@@ -299,11 +299,11 @@
   /* Create the shared memory area */
   virtual IOReturn createShmem(void*,void*,void*,void*,void*,void*);
 
-  /* register the IODataQueue for the new user events */
-  virtual IOReturn registerEventQueue(IODataQueue * queue);
+  /* register the IOSharedDataQueue for the new user events */
+  virtual IOReturn registerEventQueue(IOSharedDataQueue * queue);
 
-  /* Unregister the IODataQueue for the new user events */
-  virtual IOReturn unregisterEventQueue(IODataQueue * queue);
+  /* Unregister the IOSharedDataQueue for the new user events */
+  virtual IOReturn unregisterEventQueue(IOSharedDataQueue * queue);
 
 public:
 
@@ -502,11 +502,11 @@
 static	IOReturn	doCreateShmem (IOHIDSystem *self, void * arg0);
         IOReturn	createShmemGated (void * p1);
 
-static	IOReturn	doRegisterEventQueue (IOHIDSystem *self, void * arg0);
-        IOReturn	registerEventQueueGated (void * p1);
+static    IOReturn    doRegisterEventQueue (IOHIDSystem *self, void * arg0);
+        IOReturn    registerEventQueueGated (void * p1);
 
-static	IOReturn	doUnregisterEventQueue (IOHIDSystem *self, void * arg0);
-        IOReturn	unregisterEventQueueGated (void * p1);
+static    IOReturn    doUnregisterEventQueue (IOHIDSystem *self, void * arg0);
+        IOReturn    unregisterEventQueueGated (void * p1);
 
 
 static	IOReturn	doKeyboardEvent (IOHIDSystem *self, void * args);
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/i2c/IOI2CInterface.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/i2c/IOI2CInterface.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/i2c/IOI2CInterface.h	2017-05-20 22:10:27.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/i2c/IOI2CInterface.h	2017-06-14 00:14:30.000000000 -0400
@@ -23,6 +23,9 @@
 #ifndef _IOKIT_IOI2CINTERFACE_H
 #define _IOKIT_IOI2CINTERFACE_H
 
+#include <IOKit/IOTypes.h> /* IOOptionBits */
+#include <stdint.h> /* uint32_t */
+
 /* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
 
 typedef struct IOI2CRequest IOI2CRequest;
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOStorage.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOStorage.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOStorage.h	2017-05-20 22:08:58.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOStorage.h	2017-06-14 00:12:11.000000000 -0400
@@ -261,9 +261,7 @@
     UInt64            reserved0064;
     UInt64            reserved0128;
     bufattr_t         bufattr;
-#if TARGET_OS_EMBEDDED
     UInt64            adjustedOffset;
-#endif /* TARGET_OS_EMBEDDED */
 };
 
 /*!
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamily.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamily.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamily.h	2017-05-20 22:16:31.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamily.h	2017-06-14 00:18:46.000000000 -0400
@@ -541,6 +541,7 @@
 #define kUSBTypeCCableDetectACPIMethod                  "MODU"
 #define kUSBTypeCCableDetectACPIMethodSupported         "RTPC"
 #define kGPEOCACPIString                                "GPOC"
+#define kACPIPortTimingOverride                         "TMG"
 
 // connection types returned by MODU method
 typedef enum
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/debug.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/debug.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/debug.h	2017-05-20 22:00:28.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/debug.h	2017-06-14 00:04:02.000000000 -0400
@@ -245,6 +245,57 @@
 #define STACKSHOT_MEM_AND_IO_SNAPSHOT_MAGIC	0xbfcabcde
 #define STACKSHOT_MICRO_SNAPSHOT_MAGIC		0x31c54011
 
+/*
+ * Any updates to this header should be also updated in astris as it can not
+ * grab this header from the SDK.
+ *
+ * NOTE: DO NOT REMOVE OR CHANGE THE MEANING OF ANY FIELDS FROM THIS STRUCTURE.
+ *       Any modifications should add new fields at the end, bump the version number
+ *       and be done alongside astris and DumpPanic changes.
+ */
+struct embedded_panic_header {
+	uint32_t eph_magic;                /* PANIC_MAGIC if valid */
+	uint32_t eph_crc;                  /* CRC of everything following the ph_crc in the header and the contents */
+	uint32_t eph_version;              /* embedded_panic_header version */
+	uint64_t eph_panic_flags;          /* Flags indicating any state or relevant details */
+	uint32_t eph_panic_log_offset;     /* Offset of the beginning of the panic log from the beginning of the header */
+	uint32_t eph_panic_log_len;        /* length of the panic log */
+	uint32_t eph_stackshot_offset;     /* Offset of the beginning of the panic stackshot from the beginning of the header */
+	uint32_t eph_stackshot_len;        /* length of the panic stackshot (0 if not valid ) */
+	uint32_t eph_other_log_offset;     /* Offset of the other log (any logging subsequent to the stackshot) from the beginning of the header */
+	uint32_t eph_other_log_len;        /* length of the other log */
+} __attribute__((packed));
+
+#define EMBEDDED_PANIC_HEADER_FLAG_COREDUMP_COMPLETE             0x01
+#define EMBEDDED_PANIC_HEADER_FLAG_STACKSHOT_SUCCEEDED           0x02
+#define EMBEDDED_PANIC_HEADER_FLAG_STACKSHOT_FAILED_DEBUGGERSYNC 0x04
+#define EMBEDDED_PANIC_HEADER_FLAG_STACKSHOT_FAILED_ERROR        0x08
+#define EMBEDDED_PANIC_HEADER_FLAG_STACKSHOT_FAILED_INCOMPLETE   0x10
+#define EMBEDDED_PANIC_HEADER_FLAG_STACKSHOT_FAILED_NESTED       0x20
+#define EMBEDDED_PANIC_HEADER_FLAG_NESTED_PANIC                  0x40
+#define EMBEDDED_PANIC_HEADER_FLAG_BUTTON_RESET_PANIC            0x80
+#define EMBEDDED_PANIC_HEADER_FLAG_COPROC_INITIATED_PANIC        0x100
+
+#define EMBEDDED_PANIC_HEADER_CURRENT_VERSION 1
+#define EMBEDDED_PANIC_MAGIC 0x46554E4B /* FUNK */
+
+struct macos_panic_header {
+	uint32_t mph_magic;              /* PANIC_MAGIC if valid */
+	uint32_t mph_crc;                /* CRC of everything following mph_crc in the header and the contents */
+	uint32_t mph_version;            /* macos_panic_header version */
+	uint32_t mph_padding;            /* unused */
+	uint64_t mph_panic_flags;        /* Flags indicating any state or relevant details */
+	uint32_t mph_panic_log_offset;   /* Offset of the panic log from the beginning of the header */
+	uint32_t mph_panic_log_len;      /* length of the panic log */
+	char     mph_data[];             /* panic data -- DO NOT ACCESS THIS FIELD DIRECTLY. Use the offsets above relative to the beginning of the header */
+} __attribute__((packed));
+
+#define MACOS_PANIC_HEADER_CURRENT_VERSION 1
+#define MACOS_PANIC_MAGIC 0x44454544 /* DEED */
+
+#define MACOS_PANIC_HEADER_FLAG_NESTED_PANIC            0x01
+#define MACOS_PANIC_HEADER_FLAG_COPROC_INITIATED_PANIC  0x02
+
 #endif /* __APPLE_API_UNSTABLE */
 #endif /* __APPLE_API_PRIVATE */
 
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/thread_group.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/thread_group.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/thread_group.h	2017-05-20 22:00:34.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/thread_group.h	2017-06-14 00:04:08.000000000 -0400
@@ -53,9 +53,12 @@
 #define	THREAD_GROUP_ADAPTIVE	2	// adaptive daemons
 #define	THREAD_GROUP_VM		3	// kernel VM threads
 
+#define THREAD_GROUP_INVALID	UINT64_MAX
+
 void		thread_group_init(void);
 void		thread_group_resync(boolean_t create);
 thread_group_t	thread_group_create_and_retain(void);
+void		thread_group_init_thread(thread_t t, task_t task);
 void		thread_group_set_name(thread_group_t tg, const char *name);
 thread_group_t	thread_group_find_by_name_and_retain(char *name);
 thread_group_t	thread_group_find_by_id_and_retain(uint64_t id);
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/OSMalloc.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/OSMalloc.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/OSMalloc.h	2017-05-20 22:00:26.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/OSMalloc.h	2017-06-14 00:04:02.000000000 -0400
@@ -176,7 +176,7 @@
  */
 extern void * OSMalloc(
     uint32_t    size,
-    OSMallocTag tag);
+    OSMallocTag tag) __attribute__((alloc_size(1)));
 
 
 /*!
@@ -187,7 +187,7 @@
  */
 extern void * OSMalloc_nowait(
     uint32_t    size,
-    OSMallocTag tag);
+    OSMallocTag tag) __attribute__((alloc_size(1)));
 
 
 /*!
@@ -217,7 +217,7 @@
  */
 extern void * OSMalloc_noblock(
     uint32_t    size,
-    OSMallocTag tag);
+    OSMallocTag tag) __attribute__((alloc_size(1)));
 
 
 /*!
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/net/kpi_interfacefilter.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/net/kpi_interfacefilter.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/net/kpi_interfacefilter.h	2017-05-20 22:00:36.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/net/kpi_interfacefilter.h	2017-06-14 00:04:16.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2008 Apple Computer, Inc. All rights reserved.
+ * Copyright (c) 2003,2008,2017 Apple Computer, Inc. All rights reserved.
  *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
  * 
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/in.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/in.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/in.h	2017-05-20 22:00:30.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/in.h	2017-06-14 00:04:12.000000000 -0400
@@ -159,9 +159,9 @@
 #define	IPPROTO_SWIPE		53		/* IP with encryption */
 #define	IPPROTO_NHRP		54		/* Next Hop Resolution */
 /* 55-57: Unassigned */
-#define 	IPPROTO_ICMPV6	58		/* ICMP6 */
-#define 	IPPROTO_NONE		59		/* IP6 no next header */
-#define 	IPPROTO_DSTOPTS	60		/* IP6 destination option */
+#define	IPPROTO_ICMPV6		58		/* ICMP6 */
+#define	IPPROTO_NONE		59		/* IP6 no next header */
+#define	IPPROTO_DSTOPTS		60		/* IP6 destination option */
 #define	IPPROTO_AHIP		61		/* any host internal protocol */
 #define	IPPROTO_CFTP		62		/* CFTP */
 #define	IPPROTO_HELLO		63		/* "hello" routing protocol */
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/kpi_ipfilter.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/kpi_ipfilter.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/kpi_ipfilter.h	2017-05-20 22:00:32.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/kpi_ipfilter.h	2017-06-14 00:04:14.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2008-2014 Apple Inc. All rights reserved.
+ * Copyright (c) 2008-2017 Apple Inc. All rights reserved.
  *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
  * 
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp_fsm.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp_fsm.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp_fsm.h	2017-05-20 22:00:31.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp_fsm.h	2017-06-14 00:04:13.000000000 -0400
@@ -104,6 +104,10 @@
 #define	TCPS_HAVERCVDSYN(s)	((s) >= TCPS_SYN_RECEIVED)
 #define	TCPS_HAVEESTABLISHED(s)	((s) >= TCPS_ESTABLISHED)
 #define	TCPS_HAVERCVDFIN(s)	((s) >= TCPS_TIME_WAIT)
+#define	TCPS_HAVERCVDFIN2(s)	((s) == TCPS_CLOSE_WAIT ||			\
+				 (s) == TCPS_CLOSING ||				\
+				 (s) == TCPS_LAST_ACK ||			\
+				 (s) == TCPS_TIME_WAIT)
 
 
 #if KPROF
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp_var.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp_var.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp_var.h	2017-05-20 22:00:31.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp_var.h	2017-06-14 00:04:14.000000000 -0400
@@ -413,6 +413,18 @@
 	u_int32_t	tcps_mptcp_rcvmemdrop;	/* MPTCP packets dropped for lack of memory */
 	u_int32_t	tcps_mptcp_rcvduppack;	/* MPTCP duplicate-only packets received */
 	u_int32_t	tcps_mptcp_rcvpackafterwin; /* MPTCP packets with data after window */
+
+	/* TCP timer statistics */
+	u_int32_t	tcps_timer_drift_le_1_ms;	/* Timer drift less or equal to 1 ms */
+	u_int32_t	tcps_timer_drift_le_10_ms;	/* Timer drift less or equal to 10 ms */
+	u_int32_t	tcps_timer_drift_le_20_ms;	/* Timer drift less or equal to 20 ms */
+	u_int32_t	tcps_timer_drift_le_50_ms;	/* Timer drift less or equal to 50 ms */
+	u_int32_t	tcps_timer_drift_le_100_ms;	/* Timer drift less or equal to 100 ms */
+	u_int32_t	tcps_timer_drift_le_200_ms;	/* Timer drift less or equal to 200 ms */
+	u_int32_t	tcps_timer_drift_le_500_ms;	/* Timer drift less or equal to 500 ms */
+	u_int32_t	tcps_timer_drift_le_1000_ms;	/* Timer drift less or equal to 1000 ms */
+	u_int32_t	tcps_timer_drift_gt_1000_ms;	/* Timer drift greater than 1000 ms */
+
 };
 
 
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet6/in6_var.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet6/in6_var.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet6/in6_var.h	2017-05-20 22:00:30.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet6/in6_var.h	2017-06-14 00:04:10.000000000 -0400
@@ -160,6 +160,11 @@
 					/* NOTE: increment on final dst if */
 	u_quad_t ifs6_in_mcast;		/* # of inbound multicast datagrams */
 	u_quad_t ifs6_out_mcast;	/* # of outbound multicast datagrams */
+
+	u_quad_t ifs6_cantfoward_icmp6;	/* # of ICMPv6 packets received for unreachable dest */
+	u_quad_t ifs6_addr_expiry_cnt;	/* # of address expiry events (excluding privacy addresses) */
+	u_quad_t ifs6_pfx_expiry_cnt;	/* # of prefix expiry events */
+	u_quad_t ifs6_defrtr_expiry_cnt;	/* # of default router expiry events */
 };
 
 /*
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/pexpert/pexpert.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/pexpert/pexpert.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/pexpert/pexpert.h	2017-05-20 22:00:20.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/pexpert/pexpert.h	2017-06-14 00:03:55.000000000 -0400
@@ -63,6 +63,18 @@
 	uint32_t *);
 
 
+/* Return the offset of the specified address into the panic region */
+uint32_t PE_get_offset_into_panic_region(
+	char *location);
+
+/* Zeroes the panic header, sets the panic magic and initializes the header to be used */
+void PE_init_panicheader(
+	void);
+
+/* Updates the panic header during a nested panic */
+void PE_update_panicheader_nestedpanic(
+	void);
+
 
 void PE_init_kprintf(
 	boolean_t vm_initialized);
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/string.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/string.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/string.h	2017-05-20 22:00:37.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/string.h	2017-06-14 00:04:10.000000000 -0400
@@ -88,11 +88,7 @@
 extern void	bzero(void *, size_t);
 
 
-#ifdef __cplusplus
-}
-#endif
-
-#if !defined(__cplusplus) && !defined(KASAN)
+#if !defined(KASAN) && !defined(DISABLE_FORTIFY_SOURCE)
 
 #if __has_builtin(__builtin___memcpy_chk)
 #define memcpy(dest, src, len) __builtin___memcpy_chk(dest, src, len, __builtin_object_size(dest, 0))
@@ -102,10 +98,6 @@
 #define memmove(dest, src, len) __builtin___memmove_chk(dest, src, len, __builtin_object_size(dest, 0))
 #endif
 
-#if __has_builtin(__builtin___memset_chk)
-#define memset(dest, c, len) __builtin___memset_chk(dest, c, len, __builtin_object_size(dest, 0))
-#endif
-
 #if __has_builtin(__builtin___strncpy_chk)
 #define strncpy(dest, src, len) __builtin___strncpy_chk(dest, src, len, __builtin_object_size(dest, 1))
 #endif
@@ -134,6 +126,10 @@
 #define bcopy(src, dest, len) __builtin___memmove_chk(dest, src, len, __builtin_object_size(dest, 0))
 #endif
 
+#endif // !defined(KASAN) && !defined(DISABLE_FORTIFY_SOURCE)
+
+#ifdef __cplusplus
+}
+#endif
 
-#endif // __cplusplus
 #endif	/* _STRING_H_ */
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_seek_set.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_seek_set.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_seek_set.h	2017-05-20 22:00:49.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/_types/_seek_set.h	2017-06-14 00:04:33.000000000 -0400
@@ -26,6 +26,8 @@
  * @APPLE_OSREFERENCE_LICENSE_HEADER_END@
  */
 
+#include <sys/cdefs.h>
+
 /* whence values for lseek(2) */
 #ifndef SEEK_SET
 #define	SEEK_SET	0	/* set file offset to offset */
@@ -33,6 +35,7 @@
 #define	SEEK_END	2	/* set file offset to EOF plus offset */
 #endif	/* !SEEK_SET */
 
+#if __DARWIN_C_LEVEL >= __DARWIN_C_FULL
 #ifndef SEEK_HOLE
 #define	SEEK_HOLE	3	/* set file offset to the start of the next hole greater than or equal to the supplied offset */
 #endif
@@ -40,3 +43,4 @@
 #ifndef SEEK_DATA
 #define	SEEK_DATA	4	/* set file offset to the start of the next non-hole file region greater than or equal to the supplied offset */
 #endif
+#endif /* __DARWIN_C_LEVEL >= __DARWIN_C_FULL */
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h	2017-05-20 22:01:15.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h	2017-06-14 00:05:07.000000000 -0400
@@ -184,6 +184,7 @@
 #define DBG_MACH_SYSDIAGNOSE    0xA4 /* sysdiagnose */
 #define DBG_MACH_ZALLOC         0xA5 /* Zone allocator */
 #define DBG_MACH_THREAD_GROUP   0xA6 /* Thread groups */
+#define DBG_MACH_COALITION      0xA7 /* Coalitions */
 
 /* Interrupt type bits for DBG_MACH_EXCP_INTR */
 #define DBG_INTR_TYPE_UNKNOWN   0x0     /* default/unknown interrupt */
@@ -238,6 +239,8 @@
 #define MACH_SCHED_LOAD            0x2d /* load update */
 #define MACH_REC_CORES_FAILSAFE    0x2e /* recommended processor failsafe kicked in */
 #define MACH_SCHED_QUANTUM_EXPIRED 0x2f /* thread quantum expired */
+#define MACH_EXEC_PROMOTE          0x30 /* Thread promoted by exec boost */
+#define MACH_EXEC_DEMOTE           0x31 /* Thread demoted from exec boost */
 
 /* Variants for MACH_MULTIQ_DEQUEUE */
 #define MACH_MULTIQ_BOUND     1
@@ -277,6 +280,13 @@
 #define MACH_THREAD_GROUP_NAME			0x3
 #define MACH_THREAD_GROUP_NAME_FREE		0x4
 
+/* Codes for coalitions (DBG_MACH_COALITION) */
+#define	MACH_COALITION_NEW                      0x0
+#define	MACH_COALITION_FREE                     0x1
+#define	MACH_COALITION_ADOPT                    0x2
+#define	MACH_COALITION_REMOVE                   0x3
+#define	MACH_COALITION_THREAD_GROUP_SET         0x4
+
 /* Codes for pmap (DBG_MACH_PMAP) */
 #define PMAP__CREATE		0x0
 #define PMAP__DESTROY		0x1
@@ -299,7 +309,8 @@
 
 /* Codes for clock (DBG_MACH_CLOCK) */
 #define	MACH_EPOCH_CHANGE	0x0	/* wake epoch change */
-#define MACH_BRIDGE_RCV_TS	0x1	/*receive timestamp pair from interrupt handler*/
+#define MACH_BRIDGE_RCV_TS	0x1	/* receive timestamp pair from interrupt handler */
+#define MACH_BRIDGE_REMOTE_TIME	0x2	/* calculate remote timestamp */ 
 
 /* Codes for Stackshot/Microstackshot (DBG_MACH_STACKSHOT) */
 #define MICROSTACKSHOT_RECORD	0x0
@@ -413,7 +424,7 @@
 #define DBG_IOGRAPHICS		50	/* Graphics */
 #define DBG_HIBERNATE		51	/* hibernation related events */
 #define DBG_IOTHUNDERBOLT	52	/* Thunderbolt */
-
+#define DBG_BOOTER		53	/* booter related events */
 
 /* Backwards compatibility */
 #define	DBG_IOPOINTING		DBG_IOHID			/* OBSOLETE: Use DBG_IOHID instead */
@@ -456,6 +467,7 @@
 #define DBG_DLIL_PR_FLT 4       /* DLIL Protocol Filter */
 #define DBG_DLIL_IF_FLT 5       /* DLIL Interface FIlter */
 
+
 /* The Kernel Debug Sub Classes for File System (DBG_FSYSTEM) */
 #define DBG_FSRW      0x1     /* reads and writes to the filesystem */
 #define DBG_DKRW      0x2     /* reads and writes to the disk */
@@ -536,6 +548,7 @@
 #define BSD_KEVENT_KQWL_PROCESS       18
 #define BSD_KEVENT_KQWL_BIND          19
 #define BSD_KEVENT_KQWL_UNBIND        20
+#define BSD_KEVENT_KNOTE_ENABLE       21
 
 /* The Kernel Debug Sub Classes for DBG_TRACE */
 #define DBG_TRACE_DATA      0
@@ -547,11 +560,6 @@
 #define	TRACE_DATA_EXEC				(TRACEDBG_CODE(DBG_TRACE_DATA, 2))
 #define	TRACE_DATA_THREAD_TERMINATE		(TRACEDBG_CODE(DBG_TRACE_DATA, 3))
 #define	TRACE_DATA_THREAD_TERMINATE_PID		(TRACEDBG_CODE(DBG_TRACE_DATA, 4))
-#define	TRACE_DATA_COALITION_NEW		(TRACEDBG_CODE(DBG_TRACE_DATA, 5))
-#define	TRACE_DATA_COALITION_FREE		(TRACEDBG_CODE(DBG_TRACE_DATA, 6))
-#define	TRACE_DATA_COALITION_ADOPT		(TRACEDBG_CODE(DBG_TRACE_DATA, 7))
-#define	TRACE_DATA_COALITION_REMOVE		(TRACEDBG_CODE(DBG_TRACE_DATA, 8))
-#define	TRACE_DATA_COALITION_THREAD_GROUP_SET	(TRACEDBG_CODE(DBG_TRACE_DATA, 9))
 #define	TRACE_STRING_GLOBAL			(TRACEDBG_CODE(DBG_TRACE_STRING, 0))
 #define	TRACE_STRING_NEWTHREAD			(TRACEDBG_CODE(DBG_TRACE_STRING, 1))
 #define	TRACE_STRING_EXEC			(TRACEDBG_CODE(DBG_TRACE_STRING, 2))
@@ -568,7 +576,8 @@
 #define DBG_CS_IO	0
 
 /* The Kernel Debug Sub Classes for DBG_SECURITY */
-#define	DBG_SEC_KERNEL	0	/* raw entropy collected by the kernel */
+#define DBG_SEC_KERNEL  0 /* raw entropy collected by the kernel */
+#define DBG_SEC_SANDBOX 1
 
 /* Sub-class codes for CoreGraphics (DBG_CG) are defined in its component. */
 
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebugevents.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebugevents.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebugevents.h	2017-05-20 22:01:20.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebugevents.h	2017-06-14 00:05:12.000000000 -0400
@@ -298,6 +298,8 @@
         {0x14000b4, "MACH_SCHED_LOAD"},
         {0x14000b8, "MACH_REC_CORES_FAILSAFE"},
         {0x14000bc, "MACH_SCHED_QUANTUM_EXPIRED"},
+        {0x14000c0, "MACH_EXEC_PROMOTE"},
+        {0x14000c4, "MACH_EXEC_DEMOTE"},
         {0x1500000, "MACH_MSGID_INVALID"},
         {0x1600000, "MTX_SLEEP"},
         {0x1600004, "MTX_SLEEP_DEADLINE"},
@@ -347,6 +349,7 @@
         {0x1700044, "PMAP_fast_fault"},
         {0x1800000, "MACH_CLOCK_EPOCH_CHANGE"},
         {0x1800004, "MACH_CLOCK_BRIDGE_RCV_TS"},
+        {0x1800008, "MACH_CLOCK_BRIDGE_REMOTE_TIME"},
         {0x1900000, "MP_TLB_FLUSH"},
         {0x1900004, "MP_CPUS_CALL"},
         {0x1900008, "MP_CPUS_CALL_LOCAL"},
@@ -377,6 +380,11 @@
         {0x1a60008, "THREAD_GROUP_SET"},
         {0x1a6000c, "THREAD_GROUP_NAME"},
         {0x1a60010, "THREAD_GROUP_NAME_FREE"},
+        {0x1a70000, "COALITION_NEW"},
+        {0x1a70004, "COALITION_FREE"},
+        {0x1a70008, "COALITION_ADOPT"},
+        {0x1a7000c, "COALITION_REMOVE"},
+        {0x1a70010, "COALITION_THREAD_GROUP_SET"},
         {0x2010000, "L_IP_In_Beg"},
         {0x2010004, "L_IP_Out_Beg"},
         {0x2010008, "L_IP_In_End"},
@@ -895,9 +903,10 @@
         {0x403003c, "KEVENT_knote_activate"},
         {0x4030040, "KEVENT_kq_process"},
         {0x4030044, "KEVENT_kqwq_process"},
-        {0x403004c, "KEVENT_kqwl_process"},
-        {0x4030050, "KEVENT_kqwl_bind"},
-        {0x4030054, "KEVENT_kqwl_unbind"},
+        {0x4030048, "KEVENT_kqwl_process"},
+        {0x403004c, "KEVENT_kqwl_bind"},
+        {0x4030050, "KEVENT_kqwl_unbind"},
+        {0x4030054, "KEVENT_knote_enable"},
         {0x40c0000, "BSC_indirect_syscall"},
         {0x40c0004, "BSC_exit"},
         {0x40c0008, "BSC_fork"},
@@ -1714,15 +1723,11 @@
         {0x5330034, "HIBERNATE_rebuild"},
         {0x5330038, "HIBERNATE_stats"},
         {0x533003c, "HIBERNATE_idle_kernel"},
+        {0x5350000, "BOOTER_timestamps"},
         {0x7000004, "TRACE_DATA_NEWTHREAD"},
         {0x7000008, "TRACE_DATA_EXEC"},
         {0x700000c, "TRACE_DATA_THREAD_TERMINATE"},
         {0x7000010, "TRACE_DATA_THREAD_TERMINATE_PID"},
-        {0x7000014, "TRACE_DATA_COALITION_NEW"},
-        {0x7000018, "TRACE_DATA_COALITION_FREE"},
-        {0x700001c, "TRACE_DATA_COALITION_ADOPT"},
-        {0x7000020, "TRACE_DATA_COALITION_REMOVE"},
-        {0x7000024, "TRACE_DATA_COALITION_THREAD_GROUP_SET"},
         {0x7010000, "TRACE_STRING_GLOBAL"},
         {0x7010004, "TRACE_STRING_NEWTHREAD"},
         {0x7010008, "TRACE_STRING_EXEC"},
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kpi_socket.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kpi_socket.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kpi_socket.h	2017-05-20 22:01:20.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kpi_socket.h	2017-06-14 00:05:11.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2008-2016 Apple Inc. All rights reserved.
+ * Copyright (c) 2008-2017 Apple Inc. All rights reserved.
  *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
  *
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kpi_socketfilter.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kpi_socketfilter.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kpi_socketfilter.h	2017-05-20 22:01:20.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kpi_socketfilter.h	2017-06-14 00:05:12.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2008-2016 Apple Computer, Inc. All rights reserved.
+ * Copyright (c) 2008-2017 Apple Computer, Inc. All rights reserved.
  *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
  * 
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/mount.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/mount.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/mount.h	2017-05-20 22:01:16.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/mount.h	2017-06-14 00:05:08.000000000 -0400
@@ -311,7 +311,8 @@
 #define MNT_NOUSERXATTR	0x01000000	/* Don't allow user extended attributes */
 #define MNT_DEFWRITE	0x02000000	/* filesystem should defer writes */
 #define MNT_MULTILABEL	0x04000000	/* MAC support for individual labels */
-#define MNT_NOATIME	0x10000000	/* disable update of file access time */
+#define MNT_NOATIME		0x10000000	/* disable update of file access time */
+#define MNT_SNAPSHOT	0x40000000 /* The mount is a snapshot */
 
 /* backwards compatibility only */
 #define MNT_UNKNOWNPERMISSIONS MNT_IGNORE_OWNERSHIP
@@ -328,7 +329,7 @@
 			MNT_ROOTFS	| MNT_DOVOLFS	| MNT_DONTBROWSE | \
 			MNT_IGNORE_OWNERSHIP | MNT_AUTOMOUNTED | MNT_JOURNALED | \
 			MNT_NOUSERXATTR | MNT_DEFWRITE	| MNT_MULTILABEL | \
-			MNT_NOATIME | MNT_CPROTECT)
+			MNT_NOATIME | MNT_SNAPSHOT | MNT_CPROTECT)
 /*
  * External filesystem command modifier flags.
  * Unmount can use the MNT_FORCE flag.
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h	2017-05-20 22:01:20.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h	2017-06-14 00:05:12.000000000 -0400
@@ -29,7 +29,7 @@
  * System call switch table.
  *
  * DO NOT EDIT-- this file is automatically generated.
- * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4397.0.0.1.12/bsd/kern/syscalls.master
+ * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4481.0.0.1.1/bsd/kern/syscalls.master
  */
 
 #ifndef _SYS_SYSCALL_H_
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h	2017-05-20 22:01:20.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h	2017-06-14 00:05:12.000000000 -0400
@@ -29,7 +29,7 @@
  * System call switch table.
  *
  * DO NOT EDIT-- this file is automatically generated.
- * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4397.0.0.1.12/bsd/kern/syscalls.master
+ * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4481.0.0.1.1/bsd/kern/syscalls.master
  */
 
 #ifndef _SYS_SYSPROTO_H_
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/time.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/time.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/time.h	2017-05-20 22:01:18.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/time.h	2017-06-14 00:05:10.000000000 -0400
@@ -187,7 +187,6 @@
 };
 #endif /* (!_POSIX_C_SOURCE || _DARWIN_C_SOURCE) */
 
-#define SETTIME_ENTITLEMENT "com.apple.private.settime"
 
 
 #if !defined(_POSIX_C_SOURCE) || defined(_DARWIN_C_SOURCE)
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vBasicOps.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vBasicOps.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vBasicOps.h	2017-05-20 22:12:30.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vBasicOps.h	2017-06-14 00:15:13.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Basic Algebraic Operations for AltiVec
  
-     Version:    vecLib-617.0
+     Version:    vecLib-619.0
  
      Copyright:  Copyright (c) 1999-2017 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vDSP.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vDSP.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vDSP.h	2017-05-20 22:12:30.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vDSP.h	2017-06-14 00:15:13.000000000 -0400
@@ -3,7 +3,7 @@
 
     Contains:   AltiVec DSP Interfaces
 
-    Version:    vecLib-617.0
+    Version:    vecLib-619.0
 
     Copyright:  Copyright (c) 2000-2017 by Apple Inc. All rights reserved.
 
@@ -244,7 +244,7 @@
     vDSP_Version0 is a major version number.
     vDSP_Version1 is a minor version number.
 */
-#define vDSP_Version0   617
+#define vDSP_Version0   619
 #define vDSP_Version1   0
 
 
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vForce.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vForce.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vForce.h	2017-05-20 22:12:30.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vForce.h	2017-06-14 00:15:13.000000000 -0400
@@ -1,5 +1,5 @@
 /*
-vForce.h (from vecLib-617.0)
+vForce.h (from vecLib-619.0)
 Copyright (c) 1999-2017 by Apple Inc. All rights reserved.
 
 @APPLE_LICENSE_HEADER_START@
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLib.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLib.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLib.h	2017-05-20 22:12:30.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLib.h	2017-06-14 00:15:13.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Master include for vecLib framework
  
-     Version:    vecLib-617.0
+     Version:    vecLib-619.0
  
      Copyright:  Copyright (c) 2000-2017 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLibTypes.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLibTypes.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLibTypes.h	2017-05-20 22:12:30.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLibTypes.h	2017-06-14 00:15:13.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Master include for vecLib framework
  
-     Version:    vecLib-617.0
+     Version:    vecLib-619.0
  
      Copyright:  Copyright (c) 2000-2017 by Apple Inc. All rights reserved.
  

```