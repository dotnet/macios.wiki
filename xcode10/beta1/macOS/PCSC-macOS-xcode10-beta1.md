#PCSC.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PCSC.framework/Headers/musclecard.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PCSC.framework/Headers/musclecard.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PCSC.framework/Headers/musclecard.h	2018-02-14 20:57:14.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PCSC.framework/Headers/musclecard.h	2018-05-15 12:10:54.000000000 -0700
@@ -671,9 +671,7 @@
 	/*
 	 * Lists all known tokens on the system 
 	 */
-#ifdef WIN32
 	PCSC_API
-#endif
 	 MSC_RV MSCListTokens(MSCULong32 listScope,	/* defines the scope to
 												 * return */
 		MSCLPTokenInfo tokenArray,	/* token struct array */
@@ -683,9 +681,7 @@
 	/*
 	 * Establishes a connection to the specified token 
 	 */
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCEstablishConnection(MSCLPTokenInfo tokenStruct,	/* The
 																 * struct
 																 * of
@@ -699,10 +695,8 @@
 	/*
 	 * Releases a connection to the specified token 
 	 */
-#ifdef WIN32
 	PCSC_API
-#endif
-	MSC_RV MSCReleaseConnection(MSCLPTokenConnection pConnection,	/* Connection 
+	MSC_RV MSCReleaseConnection(MSCLPTokenConnection pConnection,	/* Connection
 																	 * handle 
 																	 */
 		MSCULong32 endAction	/* Action to perform */
@@ -711,9 +705,7 @@
 	/*
 	 * Blocks for an event to occur on a token 
 	 */
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCWaitForTokenEvent(MSCLPTokenInfo tokenArray,	/* Array of
 															 * token
 															 * structs */
@@ -724,18 +716,15 @@
 	/*
 	 * Cancels a pending MSCWaitForTokenEvent 
 	 */
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCCancelEventWait(void	/* No parameters */
 		);
 
+#ifdef USE_THREAD_SAFETY
 	/*
 	 * Registers a callback function for event change 
 	 */
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCCallbackForTokenEvent(MSCLPTokenInfo tokenArray,	/* Array
 																 * of
 																 * token
@@ -749,44 +738,31 @@
 	/*
 	 * Cancels all callback registrations 
 	 */
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCCallbackCancelEvent(void);
+#endif
 
 	/*
 	 * Locks a transaction to the token 
 	 */
-#ifdef WIN32
 	PCSC_API
-#endif
-	MSC_RV MSCBeginTransaction(MSCLPTokenConnection pConnection	/* Connection 
+	MSC_RV MSCBeginTransaction(MSCLPTokenConnection pConnection	/* Connection
 																 * handle */
 		);
 
 	/*
 	 * Releases a locked transaction to the token 
 	 */
-#ifdef WIN32
 	PCSC_API
-#endif
-	MSC_RV MSCEndTransaction(MSCLPTokenConnection pConnection,	/* Connection 
+	MSC_RV MSCEndTransaction(MSCLPTokenConnection pConnection,	/* Connection
 																 * handle */
 		MSCULong32 endAction	/* Action to perform on token */
 		);
 
 	/*
-	 * Selects applet - Not to be used by applications 
-	 */
-	MSC_RV MSCSelectAID(MSCLPTokenConnection pConnection,
-		MSCPUChar8 aidValue, MSCULong32 aidSize);
-
-	/*
 	 * Pre-personalization function 
 	 */
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCWriteFramework(MSCLPTokenConnection pConnection,
 		MSCLPInitTokenParams pInitParams);
 
@@ -802,36 +778,26 @@
 	 */
 	/*****************************************************************/
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCGetStatus(MSCLPTokenConnection pConnection,
 		MSCLPStatusInfo pStatusInfo);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCGetCapabilities(MSCLPTokenConnection pConnection,
 		MSCULong32 Tag, MSCPUChar8 Value, MSCPULong32 Length);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCExtendedFeature(MSCLPTokenConnection pConnection,
 		MSCULong32 extFeature,
 		MSCPUChar8 outData,
 		MSCULong32 outLength, MSCPUChar8 inData, MSCPULong32 inLength);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCGenerateKeys(MSCLPTokenConnection pConnection,
 		MSCUChar8 prvKeyNum,
 		MSCUChar8 pubKeyNum, MSCLPGenKeyParams pParams);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCImportKey(MSCLPTokenConnection pConnection,
 		MSCUChar8 keyNum,
 		MSCLPKeyACL pKeyACL,
@@ -840,27 +806,21 @@
 		MSCLPKeyPolicy keyPolicy,
 		MSCPVoid32 pAddParams, MSCUChar8 addParamsSize);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCExportKey(MSCLPTokenConnection pConnection,
 		MSCUChar8 keyNum,
 		MSCPUChar8 pKeyBlob,
 		MSCPULong32 keyBlobSize,
 		MSCPVoid32 pAddParams, MSCUChar8 addParamsSize);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCComputeCrypt(MSCLPTokenConnection pConnection,
 		MSCLPCryptInit cryptInit,
 		MSCPUChar8 pInputData,
 		MSCULong32 inputDataSize,
 		MSCPUChar8 pOutputData, MSCPULong32 outputDataSize);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCExtAuthenticate(MSCLPTokenConnection pConnection,
 				  MSCUChar8 keyNum,
 				  MSCUChar8 cipherMode,
@@ -868,16 +828,12 @@
 				  MSCPUChar8 pData, 
 				  MSCULong32 dataSize);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCListKeys(MSCLPTokenConnection pConnection,
 			   MSCUChar8 seqOption, 
 			   MSCLPKeyInfo pKeyInfo);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCCreatePIN(MSCLPTokenConnection pConnection,
 			    MSCUChar8 pinNum,
 			    MSCUChar8 pinAttempts,
@@ -886,87 +842,63 @@
 			    MSCPUChar8 pUnblockCode, 
 			    MSCUChar8 unblockCodeSize);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCVerifyPIN(MSCLPTokenConnection pConnection,
 			    MSCUChar8 pinNum, 
 			    MSCPUChar8 pPinCode, 
 			    MSCULong32 pinCodeSize);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCChangePIN(MSCLPTokenConnection pConnection,
 		MSCUChar8 pinNum,
 		MSCPUChar8 pOldPinCode,
 		MSCUChar8 oldPinCodeSize,
 		MSCPUChar8 pNewPinCode, MSCUChar8 newPinCodeSize);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCUnblockPIN(MSCLPTokenConnection pConnection,
 		MSCUChar8 pinNum,
 		MSCPUChar8 pUnblockCode, MSCULong32 unblockCodeSize);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCListPINs(MSCLPTokenConnection pConnection,
 		MSCPUShort16 pPinBitMask);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCCreateObject(MSCLPTokenConnection pConnection,
 		MSCString objectID,
 		MSCULong32 objectSize, MSCLPObjectACL pObjectACL);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCDeleteObject(MSCLPTokenConnection pConnection,
 		MSCString objectID, MSCUChar8 zeroFlag);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCWriteObject(MSCLPTokenConnection pConnection,
 		MSCString objectID, MSCULong32 offset, 
 		MSCPUChar8 pInputData, MSCULong32 dataSize,
 		LPRWEventCallback rwCallback, MSCPVoid32 addParams);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCReadObject(MSCLPTokenConnection pConnection,
 		MSCString objectID, MSCULong32 offset, 
                 MSCPUChar8 pOutputData, MSCULong32 dataSize,
 		LPRWEventCallback rwCallback, MSCPVoid32 addParams);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCReadAllocateObject(MSCLPTokenConnection pConnection,
 		MSCString objectID, MSCPUChar8 *pOutputData, 
                 MSCPULong32 dataSize,
                 LPRWEventCallback rwCallback, MSCPVoid32 addParams);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCListObjects(MSCLPTokenConnection pConnection,
 		MSCUChar8 seqOption, MSCLPObjectInfo pObjectInfo);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCLogoutAll(MSCLPTokenConnection pConnection);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCGetChallenge(MSCLPTokenConnection pConnection,
 		MSCPUChar8 pSeed,
 		MSCUShort16 seedSize,
@@ -984,63 +916,47 @@
 	 */
 	/*****************************************************************/
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCGetKeyAttributes(MSCLPTokenConnection pConnection,
 				   MSCUChar8 keyNumber, 
 				   MSCLPKeyInfo pKeyInfo);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSC_RV MSCGetObjectAttributes(MSCLPTokenConnection pConnection,
 				      MSCString objectID, 
 				      MSCLPObjectInfo pObjectInfo);
 
-#ifdef WIN32
 	PCSC_API
-#endif
 	char *msc_error(unsigned long int errorCode);
 
 	/*
 	 * Was the token reset ? 
 	 */
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSCUChar8 MSCIsTokenReset(MSCLPTokenConnection pConnection);
 
 	/*
 	 * Clear the Reset state 
 	 */
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSCUChar8 MSCClearReset(MSCLPTokenConnection pConnection);
 
 	/*
 	 * Was the token moved (removed, removed/inserted) ? 
 	 */
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSCUChar8 MSCIsTokenMoved(MSCLPTokenConnection pConnection);
 
 	/*
 	 * Did any state change with the token ? 
 	 */
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSCUChar8 MSCIsTokenChanged(MSCLPTokenConnection pConnection);
 
 	/*
 	 * Is the token recognized ? 
 	 */
-#ifdef WIN32
 	PCSC_API
-#endif
 	MSCUChar8 MSCIsTokenKnown(MSCLPTokenConnection pConnection);
 
 #ifdef __cplusplus
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PCSC.framework/Headers/pcsclite.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PCSC.framework/Headers/pcsclite.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PCSC.framework/Headers/pcsclite.h	2018-02-14 20:57:14.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PCSC.framework/Headers/pcsclite.h	2018-05-15 12:10:54.000000000 -0700
@@ -47,6 +47,10 @@
 {
 #endif
 
+#ifndef PCSC_API
+#define PCSC_API extern __attribute__((visibility ("default")))
+#endif
+
     typedef int32_t SCARDCONTEXT; /**< \p hContext returned by SCardEstablishContext() */
     typedef SCARDCONTEXT *PSCARDCONTEXT;
     typedef SCARDCONTEXT *LPSCARDCONTEXT;
@@ -88,7 +92,7 @@
 
     typedef const SCARD_IO_REQUEST *LPCSCARD_IO_REQUEST;
 
-    extern SCARD_IO_REQUEST g_rgSCardT0Pci, g_rgSCardT1Pci,
+    PCSC_API SCARD_IO_REQUEST g_rgSCardT0Pci, g_rgSCardT1Pci,
 	g_rgSCardRawPci;
 
     /* restore default structure elements alignment */
@@ -313,7 +317,7 @@
     /*
      * Gets a stringified error response 
      */
-    char *pcsc_stringify_error(int32_t err);
+    PCSC_API char *pcsc_stringify_error(int32_t err);
     
 #ifdef __cplusplus
 }
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PCSC.framework/Headers/winscard.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PCSC.framework/Headers/winscard.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/PCSC.framework/Headers/winscard.h	2018-02-14 20:57:14.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/PCSC.framework/Headers/winscard.h	2018-05-15 12:10:54.000000000 -0700
@@ -47,10 +47,6 @@
 {
 #endif
 
-#ifndef PCSC_API
-#define PCSC_API
-#endif
-
 	PCSC_API int32_t SCardEstablishContext(uint32_t dwScope,
                                            const void *pvReserved1, const void *pvReserved2, LPSCARDCONTEXT phContext);
 
@@ -118,7 +114,7 @@
 	PCSC_API int32_t SCardSetAttrib(SCARDHANDLE hCard, uint32_t dwAttrId,
                                     const uint8_t *pbAttr, uint32_t cbAttrLen);
     
-	void SCardUnload(void);
+	PCSC_API void SCardUnload(void);
     
 #ifdef __cplusplus
 }

```