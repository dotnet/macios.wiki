#CoreMediaIO.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareControl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareControl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareControl.h	2018-03-05 22:34:29.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareControl.h	2018-05-25 17:10:46.000000000 -0700
@@ -158,6 +158,29 @@
                         A CMIOFeatureControl to specify the power line frequency to properly implement anti-flicker processing. The units for the contorl's absolute value are hertz (Hz).
 	@constant		kCMIONoiseReductionControlClassID
 						A CMIOFeatureControl that controls the noise reduction strength. The units for the control's absolute value are undefined.
+ 	@constant       kCMIOPanTiltAbsoluteControlClassID
+ 						A CMIOFeatureControl that controls a pan/tilt mechanism. It is 8 byte control with first 4 bytes
+ 						representing pan value and last 4 byte representing tilt value .Positive values for pan mean
+ 						clockwise, negative values for pan means counterclockwise.
+ 						Positive values for tilt mean updwards, negative values for tilt  means downwards.
+ 	@constant       kCMIOPanTiltRelativeControlClassID
+ 						A CMIOFeatureControl that controls a pan/tilt mechanism. It is 4 byte control with first 2 bytes
+ 						representing pan value and last 2 bytes representing tilt value. Pan value is composed of two
+ 						parts , Pan Relative(direction) and Pan Speed each having size of 1 byte. For Pan Relative value
+ 						of 0 indicates stop, 1 indicates movement in clockwise direction and 0xff indicates movement in
+ 						counterclockwise direction. For Pan Speed low number indicates a slow speed and high number
+ 						indicates a higher speed. Tilt value of conposed of two parts , Tilt Relative(direction) and Tilt
+ 						Speed each having size of 1 byte. For Tilt Relative value of 0 indicates stop, 1 indicates
+ 						movement in upward direction and 0xff indicates movement in downward direction.
+ 						For Tilt Speed low number indicates slow speed and high number indicates higher speed.
+ 	@constant       kCMIOZoomRelativeControlClassID
+ 						A CMIOFeatureControl that controls the zoom focal length relatively as powered zoom.
+ 						It is 4 byte control. First byte specifies whether zoom lens group is stopped or direction
+ 						of zoom lens. Value of 0 indicates that zoom lens is stopped, 1 indicates that zoom lens
+ 						is moved towards the telephoto direction and 0xff indicates that zoom lens is moved towards
+ 						the wide-angle direction. Second 1 byte specifies whether digital zoom is enabled or disabled.
+ 						Third 1 byte represent speed of control change where low number specifies low speed and
+ 						higher number specifies higher speed. Last 1 byte is padding byte.
 */
 enum
 {
@@ -185,6 +208,9 @@
     kCMIOBacklightCompensationControlClassID    = 'bklt',
     kCMIOPowerLineFrequencyControlClassID       = 'pwfq',
 	kCMIONoiseReductionControlClassID			= 's2nr',
+	kCMIOPanTiltAbsoluteControlClassID          = 'ptab',
+	kCMIOPanTiltRelativeControlClassID          = 'ptrl',
+	kCMIOZoomRelativeControlClassID             = 'zomr',
 };
 
 #pragma mark -
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareDevice.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareDevice.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareDevice.h	2018-03-05 22:34:29.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareDevice.h	2018-05-25 17:10:46.000000000 -0700
@@ -3,7 +3,7 @@
 
     Contains:   API for communicating with CoreMediaIO hardware
 
-    Copyright:  © 2005-2011 by Apple Inc., all rights reserved.
+    Copyright:  © 2005-2018 by Apple Inc., all rights reserved.
 */
 
 
@@ -64,7 +64,7 @@
 {
     UInt32  mNumberStreams;
     UInt32  mNumberChannels[];
-};
+} API_AVAILABLE(macos(10.7));
 typedef struct CMIODeviceStreamConfiguration CMIODeviceStreamConfiguration;
 
 
@@ -91,7 +91,7 @@
     UInt8*  mResponse;
     UInt32  mResponseLength;
     UInt32  mResponseUsed;
-};
+} API_AVAILABLE(macos(10.7));
 typedef struct CMIODeviceAVCCommand CMIODeviceAVCCommand;
 
 /*!
@@ -116,7 +116,7 @@
     UInt8*  mResponse;
     UInt32  mResponseLength;
     UInt32  mResponseUsed;
-};
+} API_AVAILABLE(macos(10.7));
 typedef struct CMIODeviceRS422Command CMIODeviceRS422Command;
 
 
@@ -156,7 +156,7 @@
 {
     CMIODeviceGetSMPTETimeProc  mGetSMPTETimeProc;
     void*                       mRefCon;
-};
+} API_AVAILABLE(macos(10.7));
 typedef struct CMIODeviceSMPTETimeCallback CMIODeviceSMPTETimeCallback;
 
 
@@ -539,7 +539,7 @@
 */
 extern OSStatus
 CMIODeviceStartStream(  CMIODeviceID    deviceID,
-                        CMIOStreamID    streamID)                                                                                       AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                        CMIOStreamID    streamID) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIODeviceStopStream
@@ -552,7 +552,7 @@
 */
 extern OSStatus
 CMIODeviceStopStream(   CMIODeviceID    deviceID,
-                        CMIOStreamID    streamID)                                                                                       AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                        CMIOStreamID    streamID) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIODeviceProcessAVCCommand
@@ -567,7 +567,7 @@
 */
 extern OSStatus
 CMIODeviceProcessAVCCommand(    CMIODeviceID            deviceID,
-                                CMIODeviceAVCCommand*   ioAVCCommand)                                                                   AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                                CMIODeviceAVCCommand*   ioAVCCommand) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIODeviceProcessRS422Command
@@ -581,7 +581,7 @@
 */
 extern OSStatus
 CMIODeviceProcessRS422Command(  CMIODeviceID            deviceID,
-                                CMIODeviceRS422Command* ioRS422Command)                                                                 AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                                CMIODeviceRS422Command* ioRS422Command) API_AVAILABLE(macos(10.7));
 
 #pragma pack(pop)
     
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareObject.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareObject.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareObject.h	2018-03-05 22:34:29.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareObject.h	2018-05-25 17:10:46.000000000 -0700
@@ -3,7 +3,7 @@
 
     Contains:   API for communicating with CoreMediaIO hardware
 
-    Copyright:  © 2005-2012 by Apple Inc., all rights reserved.
+    Copyright:  © 2005-2018 by Apple Inc., all rights reserved.
 */
 
 #if !defined(__CMIOHardwareObject_h__)
@@ -89,7 +89,7 @@
     CMIOObjectPropertySelector  mSelector;
     CMIOObjectPropertyScope     mScope;
     CMIOObjectPropertyElement   mElement;
-};
+} API_AVAILABLE(macos(10.7));
 typedef struct CMIOObjectPropertyAddress CMIOObjectPropertyAddress;
 
 //---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
@@ -260,7 +260,7 @@
                         The CMIOObject to show.
 */
 extern void
-CMIOObjectShow(CMIOObjectID objectID)                                                                                           AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+CMIOObjectShow(CMIOObjectID objectID) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIOObjectHasProperty
@@ -273,7 +273,7 @@
 */
 extern Boolean
 CMIOObjectHasProperty(  CMIOObjectID                        objectID,
-                        const CMIOObjectPropertyAddress*    address)                                                            AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                        const CMIOObjectPropertyAddress*    address) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIOObjectIsPropertySettable
@@ -289,7 +289,7 @@
 extern OSStatus
 CMIOObjectIsPropertySettable(   CMIOObjectID                        objectID,
                                 const CMIOObjectPropertyAddress*    address,
-                                Boolean*                            isSettable)                                                 AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                                Boolean*                            isSettable) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIOObjectGetPropertyDataSize
@@ -312,7 +312,7 @@
                                 const CMIOObjectPropertyAddress*    address,
                                 UInt32                              qualifierDataSize,
                                 const void*                         qualifierData,
-                                UInt32*                             dataSize)                                                   AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                                UInt32*                             dataSize) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIOObjectGetPropertyData
@@ -341,7 +341,7 @@
                             const void*                         qualifierData,
                             UInt32                              dataSize,
                             UInt32*                             dataUsed,
-                            void*                               data)                                                           AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                            void*                               data) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIOObjectSetPropertyData
@@ -368,7 +368,7 @@
                             UInt32                              qualifierDataSize,
                             const void*                         qualifierData,
                             UInt32                              dataSize,
-                            const void*                         data)                                                           AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                            const void*                         data) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIOObjectAddPropertyListener
@@ -387,7 +387,7 @@
 CMIOObjectAddPropertyListener(  CMIOObjectID                        objectID,
                                 const CMIOObjectPropertyAddress*    address,
                                 CMIOObjectPropertyListenerProc      listener,
-                                void*                               clientData)                                                 AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                                void*                               clientData) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIOObjectRemovePropertyListener
@@ -406,7 +406,7 @@
 CMIOObjectRemovePropertyListener(   CMIOObjectID                        objectID,
                                     const CMIOObjectPropertyAddress*    address,
                                     CMIOObjectPropertyListenerProc      listener,
-                                    void*                               clientData)                                             AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                                    void*                               clientData) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIOObjectAddPropertyListenerBlock
@@ -428,7 +428,7 @@
 CMIOObjectAddPropertyListenerBlock( CMIOObjectID                        objectID,
                                     const CMIOObjectPropertyAddress*    address,
                                     dispatch_queue_t                    dispatchQueue,
-                                    CMIOObjectPropertyListenerBlock     listener)                                           AVAILABLE_MAC_OS_X_VERSION_10_8_AND_LATER;
+                                    CMIOObjectPropertyListenerBlock     listener) API_AVAILABLE(macos(10.8));
 
 /*!
     @function       CMIOObjectRemovePropertyListenerBlock
@@ -449,7 +449,7 @@
 CMIOObjectRemovePropertyListenerBlock(  CMIOObjectID                        objectID,
                                         const CMIOObjectPropertyAddress*    address,
                                         dispatch_queue_t                    dispatchQueue,
-                                        CMIOObjectPropertyListenerBlock     listener)                                       AVAILABLE_MAC_OS_X_VERSION_10_8_AND_LATER;
+                                        CMIOObjectPropertyListenerBlock     listener) API_AVAILABLE(macos(10.8));
 
 
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwarePlugIn.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwarePlugIn.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwarePlugIn.h	2018-03-05 22:34:29.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwarePlugIn.h	2018-05-25 17:10:46.000000000 -0700
@@ -3,7 +3,7 @@
  
      Contains:   API for the CFPlugIn that implements an CMIO driver for the DAL from user space
  
-     Copyright:  © 2004-2010 by Apple Inc., all rights reserved.
+     Copyright:  © 2004-2018 by Apple Inc., all rights reserved.
 */
 
 #if !defined(__CMIOHardwarePlugIn_h__)
@@ -508,7 +508,7 @@
                         Float64                 frameNumber,
                         Boolean                 playOnCue);
     
-};
+} API_AVAILABLE(macos(10.7));
 
 //---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
 #pragma mark    CMIOObject Functions
@@ -536,7 +536,7 @@
 CMIOObjectCreate(   CMIOHardwarePlugInRef   owningPlugIn,
                     CMIOObjectID            owningObjectID,
                     CMIOClassID             classID,
-                    CMIOObjectID*           objectID)                                       AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                    CMIOObjectID*           objectID) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIOObjectsPublishedAndDied
@@ -565,7 +565,7 @@
                                 UInt32                  numberPublishedCMIOObjects,
                                 const CMIOObjectID      publishedCMIOObjects[],
                                 UInt32                  numberDeadCMIOObjects,
-                                const CMIOObjectID      deadCMIOObjects[])                       AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                                const CMIOObjectID      deadCMIOObjects[]) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIOObjectPropertiesChanged
@@ -587,7 +587,7 @@
 CMIOObjectPropertiesChanged(    CMIOHardwarePlugInRef           owningPlugIn,
                                 CMIOObjectID                    objectID,
                                 UInt32                          numberAddresses,
-                                const CMIOObjectPropertyAddress addresses[])                  AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                                const CMIOObjectPropertyAddress addresses[]) API_AVAILABLE(macos(10.7));
 
 //---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
 #pragma mark    CMIODevice Functions
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareStream.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareStream.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareStream.h	2018-03-05 22:34:29.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareStream.h	2018-05-25 17:10:46.000000000 -0700
@@ -3,7 +3,7 @@
 
     Contains:   API for communicating with CoreMediaIO hardware
 
-    Copyright:  © 2005-2011 by Apple Inc., all rights reserved.
+    Copyright:  © 2005-2018 by Apple Inc., all rights reserved.
 */
 
 
@@ -77,7 +77,7 @@
     UInt32  mStatus;
     UInt32  mState;
     UInt32  mState2;
-};
+} API_AVAILABLE(macos(10.7));
 typedef struct CMIOStreamDeck CMIOStreamDeck;
     
 //---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
@@ -424,7 +424,7 @@
 CMIOStreamCopyBufferQueue(  CMIOStreamID                        streamID,
                             CMIODeviceStreamQueueAlteredProc    queueAlteredProc,
                             void*                               queueAlteredRefCon,
-                            CMSimpleQueueRef*                   queue)                                                                  AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                            CMSimpleQueueRef*                   queue) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIOStreamDeckPlay
@@ -434,7 +434,7 @@
     @result         An OSStatus indicating success or failure.
 */
 extern OSStatus
-CMIOStreamDeckPlay(CMIOStreamID streamID)                                                                                               AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+CMIOStreamDeckPlay(CMIOStreamID streamID) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIOStreamDeckStop
@@ -444,7 +444,7 @@
     @result         An OSStatus indicating success or failure.
 */
 extern OSStatus
-CMIOStreamDeckStop(CMIOStreamID streamID)                                                                                               AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+CMIOStreamDeckStop(CMIOStreamID streamID) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIOStreamDeckJog
@@ -457,7 +457,7 @@
 */
 extern OSStatus
 CMIOStreamDeckJog(  CMIOStreamID    streamID,
-                    SInt32          speed)                                                                                              AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                    SInt32          speed) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIOStreamDeckCueTo
@@ -473,7 +473,7 @@
 extern OSStatus
 CMIOStreamDeckCueTo(    CMIOStreamID    streamID,
                         UInt64          frameNumber,
-                        Boolean         playOnCue)                                                                                          AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                        Boolean         playOnCue) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIOStreamClockCreate
@@ -503,7 +503,7 @@
                         CMTime          getTimeCallMinimumInterval,
                         UInt32          numberOfEventsForRateSmoothing,
                         UInt32          numberOfAveragesForRateSmoothing,
-                        CFTypeRef*      clock)                                                                                            AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                        CFTypeRef*      clock) API_AVAILABLE(macos(10.7));
 
 
 /*!
@@ -526,7 +526,7 @@
 CMIOStreamClockPostTimingEvent( CMTime      eventTime,
                                 UInt64      hostTime,
                                 Boolean     resynchronize,
-                                CFTypeRef   clock)                                                                                          AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                                CFTypeRef   clock) API_AVAILABLE(macos(10.7));
 
 
 /*!
@@ -540,7 +540,7 @@
     @result         An OSStatus indicating success or failure.
 */
 extern OSStatus
-CMIOStreamClockInvalidate(CFTypeRef clock)                                                                                                AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+CMIOStreamClockInvalidate(CFTypeRef clock) API_AVAILABLE(macos(10.7));
 
 /*!
     @function       CMIOStreamClockConvertHostTimeToDeviceTime
@@ -553,7 +553,7 @@
 */
 extern CMTime
 CMIOStreamClockConvertHostTimeToDeviceTime( UInt64      hostTime,
-                                            CFTypeRef   clock)                                                                            AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
+                                            CFTypeRef   clock) API_AVAILABLE(macos(10.7));
 
 
 /*!
@@ -585,7 +585,7 @@
 struct CMIOStreamScheduledOutputNotificationProcAndRefCon {
     CMIOStreamScheduledOutputNotificationProc   scheduledOutputNotificationProc;
     void*                                       scheduledOutputNotificationRefCon;
-};
+} API_AVAILABLE(macos(10.8));
 typedef struct CMIOStreamScheduledOutputNotificationProcAndRefCon CMIOStreamScheduledOutputNotificationProcAndRefCon;
 
 #pragma pack(pop)
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareSystem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareSystem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareSystem.h	2018-03-05 22:34:29.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareSystem.h	2018-05-25 17:10:46.000000000 -0700
@@ -3,7 +3,7 @@
 
     Contains:   API for communicating with CoreMediaIO hardware
 
-    Copyright:  © 2005-2010 by Apple Inc., all rights reserved.
+    Copyright:  © 2005-2018 by Apple Inc., all rights reserved.
 */
 
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h	2018-03-05 22:34:29.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h	2018-05-25 17:10:46.000000000 -0700
@@ -4,7 +4,7 @@
      Contains:   Routines/constants/etc. used to create CoreMedia Sample Buffers for use in
 				 CMIO graphs.
 
-     Copyright:  (c) 2006-2011 by Apple Inc., all rights reserved.
+     Copyright:  (c) 2006-2018 by Apple Inc., all rights reserved.
 */
 
 /*!
@@ -146,7 +146,7 @@
 				discontinuity in a stream of buffers.  Its various values
 				are defined in CMIOTypes.h.
 */
-extern CFStringRef kCMIOSampleBufferAttachmentKey_DiscontinuityFlags;
+extern CFStringRef kCMIOSampleBufferAttachmentKey_DiscontinuityFlags API_AVAILABLE(macos(10.7));
 
 /*!
 	@const		kCMIOSampleBufferAttachmentKey_SequenceNumber
@@ -156,7 +156,7 @@
 				stream (for example, a buffer was dropped somewhere will
 				reveil itself by a gap in the sequence of sequence numbers).
 */
-extern CFStringRef kCMIOSampleBufferAttachmentKey_SequenceNumber;
+extern CFStringRef kCMIOSampleBufferAttachmentKey_SequenceNumber API_AVAILABLE(macos(10.7));
 
 //=============================================================================
 //	Constants that specify optional buffer attachments (clients may extend
@@ -169,7 +169,7 @@
 				Attached to video MPEG-2 video buffers that came from a transmit
 				stream that had HDV-1 Pack data.
 */
-extern CFStringRef kCMIOSampleBufferAttachmentKey_HDV1_PackData;
+extern CFStringRef kCMIOSampleBufferAttachmentKey_HDV1_PackData API_AVAILABLE(macos(10.7));
 
 /*!
 	@const		kCMIOSampleBufferAttachmentKey_HDV2_VAUX
@@ -177,7 +177,7 @@
 				Services.  Attached to video MPEG-2 video buffers that came from
 				a transmit stream that had HDV-2 VAUX data.
 */
-extern CFStringRef kCMIOSampleBufferAttachmentKey_HDV2_VAUX;
+extern CFStringRef kCMIOSampleBufferAttachmentKey_HDV2_VAUX API_AVAILABLE(macos(10.7));
 
 /*!
 	@const		kCMIOSampleBufferAttachmentKey_CAAudioTimeStamp
@@ -185,7 +185,7 @@
 				defined CoreAudioTypes.h.  Attached to buffers provided by
 				CoreAudio devices.
 */
-extern CFStringRef kCMIOSampleBufferAttachmentKey_CAAudioTimeStamp;
+extern CFStringRef kCMIOSampleBufferAttachmentKey_CAAudioTimeStamp API_AVAILABLE(macos(10.7));
 
 /*!
 	@const		kCMIOSampleBufferAttachmentKey_SMPTETime
@@ -193,7 +193,7 @@
 				CoreAudioTypes.h.  Attached to buffers that have an associated
 				SMPTE time.
 */
-extern CFStringRef kCMIOSampleBufferAttachmentKey_SMPTETime;
+extern CFStringRef kCMIOSampleBufferAttachmentKey_SMPTETime API_AVAILABLE(macos(10.7));
 
 /*!
 	@const		kCMIOSampleBufferAttachmentKey_NativeSMPTEFrameCount
@@ -208,7 +208,7 @@
 				property, and if it exists, check to see that it increments
 				monotonically.
 */
-extern CFStringRef kCMIOSampleBufferAttachmentKey_NativeSMPTEFrameCount;
+extern CFStringRef kCMIOSampleBufferAttachmentKey_NativeSMPTEFrameCount API_AVAILABLE(macos(10.7));
 
 /*!
 	@const		kCMIOSampleBufferAttachmentKey_NumberOfVideoFramesInBuffer
@@ -216,7 +216,7 @@
 				an MPEG-2 transmit stream that was contains multiplexed video frames.
 				It specifies how many video frames are represented by the buffer.
 */
-extern CFStringRef kCMIOSampleBufferAttachmentKey_NumberOfVideoFramesInBuffer;
+extern CFStringRef kCMIOSampleBufferAttachmentKey_NumberOfVideoFramesInBuffer API_AVAILABLE(macos(10.7));
 
 /*!
 	@const		kCMIOSampleBufferAttachmentKey_NumberOfVideoFramesInGOP
@@ -225,7 +225,7 @@
 				output.  It specifies how many frames are contained in the GOP
 				that is started by the I-Frame.
 */
-extern CFStringRef kCMIOSampleBufferAttachmentKey_NumberOfVideoFramesInGOP;
+extern CFStringRef kCMIOSampleBufferAttachmentKey_NumberOfVideoFramesInGOP API_AVAILABLE(macos(10.7));
 
 /*!
 	@const		kCMIOSampleBufferAttachmentKey_MuxedSourcePresentationTimeStamp
@@ -235,7 +235,7 @@
 				to drive the clock abstraction for an output device in order to
 				provide a preview of the source data.
 */
-extern CFStringRef kCMIOSampleBufferAttachmentKey_MuxedSourcePresentationTimeStamp;
+extern CFStringRef kCMIOSampleBufferAttachmentKey_MuxedSourcePresentationTimeStamp API_AVAILABLE(macos(10.7));
 
 /*!
 	@const		kCMIOSampleBufferAttachmentKey_HostTime
@@ -243,7 +243,7 @@
 				associated with a realtime source or destination that is related
 				to the CPU's hosttime in some way.
 */
-extern CFStringRef kCMIOSampleBufferAttachmentKey_HostTime;
+extern CFStringRef kCMIOSampleBufferAttachmentKey_HostTime API_AVAILABLE(macos(10.7));
 
 /*!
 	@const		kCMIOSampleBufferAttachmentKey_RepeatedBufferContents
@@ -251,7 +251,7 @@
 				kCFBooleanTrue) if the contents of that buffer is identical
 				to the previous buffer in its stream.
 */
-extern CFStringRef kCMIOSampleBufferAttachmentKey_RepeatedBufferContents;
+extern CFStringRef kCMIOSampleBufferAttachmentKey_RepeatedBufferContents API_AVAILABLE(macos(10.7));
 
 /*!
 	@const		kCMIOSampleBufferAttachmentKey_SourceAudioFormatDescription
@@ -261,7 +261,7 @@
                 from which an audio buffer was derived.  Units dealing with
                 audio data should propagate this attachment if it is present.
 */
-extern CFStringRef kCMIOSampleBufferAttachmentKey_SourceAudioFormatDescription;
+extern CFStringRef kCMIOSampleBufferAttachmentKey_SourceAudioFormatDescription API_AVAILABLE(macos(10.7));
 
 /*!
 	@const		kCMIOSampleBufferAttachmentKey_PulldownCadenceInfo
@@ -270,7 +270,7 @@
 				30p).  These buffers can use this attachment to specify where
 				this buffer falls in the cadence.
 */
-extern CFStringRef kCMIOSampleBufferAttachmentKey_PulldownCadenceInfo;
+extern CFStringRef kCMIOSampleBufferAttachmentKey_PulldownCadenceInfo API_AVAILABLE(macos(10.7));
 
 /*!
 	@const		kCMIOSampleBufferAttachmentKey_ClosedCaptionSampleBuffer
@@ -279,14 +279,14 @@
 				is used by the CMIO VDIG input unit if closed caption data
 				is available for the current video frame.
 */
-extern CFStringRef kCMIOSampleBufferAttachmentKey_ClosedCaptionSampleBuffer;
+extern CFStringRef kCMIOSampleBufferAttachmentKey_ClosedCaptionSampleBuffer API_AVAILABLE(macos(10.7));
 
 /*!
 	@const		kCMIOSampleBufferAttachmentKey_ClientSequenceID
 	@discussion	A CF obect.  Attached to buffers output from units that
 				support kCMIOUnitProperty_ClientSequenceID.
 */
-extern CFStringRef kCMIOSampleBufferAttachmentKey_ClientSequenceID;
+extern CFStringRef kCMIOSampleBufferAttachmentKey_ClientSequenceID API_AVAILABLE(macos(10.8));
 
 /*!
 	@const		kCMIOSampleBufferAttachmentKey_MouseAndKeyboardModifiers
@@ -304,87 +304,107 @@
 					kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorReference
 					kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorScale
 					kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_KeyboardModifiers
+					kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_KeyboardModifiersEvent
 */
-extern CFStringRef kCMIOSampleBufferAttachmentKey_MouseAndKeyboardModifiers;
+extern CFStringRef kCMIOSampleBufferAttachmentKey_MouseAndKeyboardModifiers API_AVAILABLE(macos(10.8));
 
 /*!
 	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorPositionX
 	@discussion	Used to look up a CFNumber from the CFDictionary specified by
-				kCMIOSampleBufferAttachmentKey_MouseAndKeyModifiers.  It specifies
-				the approximate X coordinate of the mouse when the screen was
-				captured.
+				kCMIOSampleBufferAttachmentKey_MouseAndKeyboardModifiers.  It specifies
+				the approximate X coordinate of the cursor hotspot when the screen was
+				captured (in the cursor’s flipped coordinate system, origin is the top left of the display and not relative to the capture area).
 */
-extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorPositionX;
+extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorPositionX API_AVAILABLE(macos(10.8));
 
 /*!
 	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorPositionY
 	@discussion	Used to look up a CFNumber from the CFDictionary specified by
-				kCMIOSampleBufferAttachmentKey_MouseAndKeyModifiers.  It specifies
-				the approximate Y coordinate of the mouse when the screen was
-				captured.
+				kCMIOSampleBufferAttachmentKey_MouseAndKeyboardModifiers.  It specifies
+				the approximate Y coordinate of the cursor hotspot when the screen was
+				captured (in the cursor’s flipped coordinate system, origin is the top left of the display and not relative to the capture area).
 */
-extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorPositionY;
+extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorPositionY API_AVAILABLE(macos(10.8));
 
 /*!
 	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_MouseButtonState
 	@discussion	Used to look up a CFNumber from the CFDictionary specified by
-				kCMIOSampleBufferAttachmentKey_MouseAndKeyModifiers.  It specifies
+				kCMIOSampleBufferAttachmentKey_MouseAndKeyboardModifiers.  It specifies
 				the approximate state of the mouse buttons when the screen was
 				captured.
 */
-extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_MouseButtonState;
+extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_MouseButtonState API_AVAILABLE(macos(10.8));
 	
 /*!
 	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorIsVisible
 	@discussion	Used to look up a CFBoolean from the CFDictionary specified by
-				kCMIOSampleBufferAttachmentKey_MouseAndKeyModifiers.  It specifies
+				kCMIOSampleBufferAttachmentKey_MouseAndKeyboardModifiers.  It specifies
 				the visibility of the mouse cursor when the screen was
 				captured.
 */
-extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorIsVisible;
+extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorIsVisible API_AVAILABLE(macos(10.13));
 
 /*!
 	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorFrameRect
 	@discussion	Used to look up a CFDictionary representation of a CGRect from the CFDictionary specified by
-				kCMIOSampleBufferAttachmentKey_MouseAndKeyModifiers.  It specifies
-				the frame CGRect as dictionary of the mouse cursor when the screen was captured.
+				kCMIOSampleBufferAttachmentKey_MouseAndKeyboardModifiers.  It specifies
+				the frame CGRect as dictionary of the cursor when the screen was captured relative to the capture area.
+ 				The origin is at the lower left of the capture area.
  */
-extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorFrameRect;
+extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorFrameRect API_AVAILABLE(macos(10.13));
 
 /*!
 	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorReference
 	@discussion	Used to look up a NSCursor reference from the CFDictionary specified by
-				kCMIOSampleBufferAttachmentKey_MouseAndKeyModifiers.  It specifies
+				kCMIOSampleBufferAttachmentKey_MouseAndKeyboardModifiers.  It specifies
 				the NSCursor when the screen was captured.
 */
-extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorReference;
+extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorReference API_AVAILABLE(macos(10.13));
 
 /*!
 	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorSeed
 	@discussion	Used to look up the cursor seed value from the CFDictionary specified by
-				kCMIOSampleBufferAttachmentKey_MouseAndKeyModifiers.  It specifies
+				kCMIOSampleBufferAttachmentKey_MouseAndKeyboardModifiers.  It specifies
 				the CFNumber of the seed value for the cursor referenced by
 				kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorReference;
 				changes in this number reflect that the cursor has changed.
 */
-extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorSeed;
+extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorSeed API_AVAILABLE(macos(10.13));
 
 /*!
 	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorScale
 	@discussion	Used to look up a CFNumber from the CFDictionary specified by
-				kCMIOSampleBufferAttachmentKey_MouseAndKeyModifiers.  It specifies
+				kCMIOSampleBufferAttachmentKey_MouseAndKeyboardModifiers.  It specifies
 				the cursor scaling when the screen was captured.
 */
-extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorScale;
+extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorScale API_AVAILABLE(macos(10.13));
+	
+/*!
+ 	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorIsDrawnInFramebuffer
+ 	@discussion	Used to look up a CFBoolean from the CFDictionary specified by
+ 				kCMIOSampleBufferAttachmentKey_MouseAndKeyboardModifiers.  It specifies
+ 				if the cursor is being drawn at the display level when the screen was
+ 				captured (if TRUE, the CursorFrameRect may not represent accurately the frame CGRect of the cursor image being drawn).
+*/
+extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorIsDrawnInFramebuffer API_AVAILABLE(macos(10.14));
 
 /*!
 	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_KeyboardModifiers
 	@discussion	Used to look up a CFNumber from the CFDictionary specified by
-				kCMIOSampleBufferAttachmentKey_MouseAndKeyModifiers.  It specifies
+				kCMIOSampleBufferAttachmentKey_MouseAndKeyboardModifiers.  It specifies
 				the approximate state of the keyboard modifiers when the screen was
 				captured.
 */
-extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_KeyboardModifiers;
+extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_KeyboardModifiers API_AVAILABLE(macos(10.8));
+	
+/*!
+	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_KeyboardModifiersEvent
+	@discussion	Used to look up a CFNumber from the CFDictionary specified by
+				kCMIOSampleBufferAttachmentKey_MouseAndKeyboardModifiers.  It specifies
+				the approximate state of the keyboard modifiers when the screen was
+				captured as define in NSEvent.
+*/
+extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_KeyboardModifiersEvent API_AVAILABLE(macos(10.14));
 
 //=============================================================================
 //	Constants that specify marker buffers
@@ -396,7 +416,7 @@
 				that a device has stopped returning data.  The value of this attachment
 				is the same as for the discontinuity flags.
 */
-extern CFStringRef kCMIOSampleBufferAttachmentKey_NoDataMarker;
+extern CFStringRef kCMIOSampleBufferAttachmentKey_NoDataMarker API_AVAILABLE(macos(10.7));
 
 //=============================================================================
 //	Constants that specify known block buffer attachments
@@ -407,7 +427,7 @@
 	@discussion A CVPixelBufferRef, as defined by CoreVideo.
 				Attached to block buffers that wrap a Core Video Pixel Buffer.
 */
-extern CFStringRef kCMIOBlockBufferAttachmentKey_CVPixelBufferReference;
+extern CFStringRef kCMIOBlockBufferAttachmentKey_CVPixelBufferReference API_AVAILABLE(macos(10.7));
 
 //=============================================================================
 //	Creators/Destructors
@@ -526,8 +546,9 @@
 	UInt32 discontinuityFlags,						/*! @param discontinuityFlags
 														This value will be non-zero for buffers that represent a point of discontinuity
 														in their constituant stream.  Values as specified in CMIOTypes.h. */
-	CMSampleBufferRef *sBufOut);					/*! @param sBufOut
+	CMSampleBufferRef *sBufOut						/*! @param sBufOut
 														Returned newly created CMSampleBuffer. */
+	) API_AVAILABLE(macos(10.7));
 
 /*!
 	@function	CMIOSampleBufferCreateForImageBuffer
@@ -556,7 +577,7 @@
 				CMVideoFormatDescriptionGetExtensionKeysCommonWithImageBuffers (if absent in either they
 				must be absent in both).
 */
-OSStatus CMIOSampleBufferCreateForImageBuffer(
+extern OSStatus CMIOSampleBufferCreateForImageBuffer(
 	CFAllocatorRef allocator,						/*! @param allocator
 														The allocator to use for allocating the CMSampleBuffer object.
 														Pass kCFAllocatorDefault to use the default allocator. */
@@ -578,8 +599,9 @@
 	UInt32 discontinuityFlags,						/*! @param discontinuityFlags
 														This value will be non-zero for buffers that represent a point of discontinuity
 														in their constituant stream.  Values as specified in CMIOTypes.h. */
-	CMSampleBufferRef *sBufOut);					/*! @param sBufOut
+	CMSampleBufferRef *sBufOut						/*! @param sBufOut
 														Returned newly created CMSampleBuffer. */
+	) API_AVAILABLE(macos(10.7));
 
 /*!
 	@function	CMIOSampleBufferCreateNoDataMarker
@@ -610,8 +632,9 @@
 	UInt32 discontinuityFlags,		/*! @param discontinuityFlags
 										Discontinuity flags to be associated with the no-data event.  They will be
 										augmented to have the kCMIOSampleBufferFlag_NoDataMarker bit set. */
-	CMSampleBufferRef *sBufOut);	/*! @param sBufOut
+	CMSampleBufferRef *sBufOut		/*! @param sBufOut
 										Returned newly created marker CMSampleBuffer. */
+	) API_AVAILABLE(macos(10.7));
 
 //=============================================================================
 //	Getters/Setters
@@ -631,13 +654,14 @@
 				first create a copy of the buffer using CMSampleBufferCreateCopy().
 */
 extern void CMIOSampleBufferSetSequenceNumber(
-	CFAllocatorRef allocator,		/*! @param allocator
+	CFAllocatorRef allocator,	/*! @param allocator
 										The allocator to use for allocating the CFNumber needed to store the flags.
 										Pass kCFAllocatorDefault to use the default allocator. */
 	CMSampleBufferRef sbuf,		/*! @param sbuf
 										CMSampleBuffer being modified. */
-	UInt64 sequenceNumber);			/*! @param sequenceNumber
+	UInt64 sequenceNumber		/*! @param sequenceNumber
 										New sequence number for the buffer. */
+	) API_AVAILABLE(macos(10.7));
 
 /*!
 	@function	CMIOSampleBufferGetSequenceNumber
@@ -648,8 +672,9 @@
 				was attached to the buffer.
 */
 extern UInt64 CMIOSampleBufferGetSequenceNumber(
-	CMSampleBufferRef sbuf);		/*! @param sbuf
-										CMSampleBuffer being interrogated. */
+	CMSampleBufferRef sbuf		/*! @param sbuf
+									CMSampleBuffer being interrogated. */
+	) API_AVAILABLE(macos(10.7));
 
 /*!
 	@function	CMIOSampleBufferSetDiscontinuityFlags
@@ -665,10 +690,11 @@
 	CFAllocatorRef allocator,		/*! @param allocator
 										The allocator to use for allocating the CFNumber needed to store the flags.
 										Pass kCFAllocatorDefault to use the default allocator. */
-	CMSampleBufferRef sbuf,		/*! @param sbuf
+	CMSampleBufferRef sbuf,			/*! @param sbuf
 										CMSampleBuffer being modified. */
-	UInt32 discontinuityFlags);		/*! @param discontinuityFlags
+	UInt32 discontinuityFlags		/*! @param discontinuityFlags
 										New state of the buffer's discontinuity. */
+	) API_AVAILABLE(macos(10.7));
 
 /*!
 	@function	CMIOSampleBufferGetDiscontinuityFlags
@@ -679,8 +705,9 @@
 	@result		Returns kCMIOSampleBufferDiscontinuityFlag_UnknownDiscontinuity if an error occurs.
 */
 extern UInt32 CMIOSampleBufferGetDiscontinuityFlags(
-	CMSampleBufferRef sbuf);		/*! @param sbuf
+	CMSampleBufferRef sbuf		/*! @param sbuf
 										CMSampleBuffer being interrogated. */
+	) API_AVAILABLE(macos(10.7));
 
 /*!
 	@function	CMIOSampleBufferCopyNonRequiredAttachments
@@ -694,10 +721,11 @@
 extern OSStatus CMIOSampleBufferCopyNonRequiredAttachments(
 	CMSampleBufferRef sourceSBuf,		/*! @param sourceSBuf
 											CMSampleBuffer whose attachments are being copied. */
-	CMSampleBufferRef destSBuf,		/*! @param destSBuf
+	CMSampleBufferRef destSBuf,			/*! @param destSBuf
 											CMSampleBuffer that will receive the copies. */
-	CMAttachmentMode attachmentMode );	/*! @param attachmentMode
+	CMAttachmentMode attachmentMode		/*! @param attachmentMode
 											Mode of the attachments being copied. */
+	) API_AVAILABLE(macos(10.7));
 											
 											
 /*!
@@ -715,8 +743,9 @@
 extern OSStatus CMIOSampleBufferCopySampleAttachments(
 	CMSampleBufferRef sourceSBuf,		/*! @param sourceSBuf
 											CMSampleBuffer whose attachments are being copied. */
-	CMSampleBufferRef destSBuf);		/*! @param destSBuf
+	CMSampleBufferRef destSBuf			/*! @param destSBuf
 											CMSampleBuffer that will receive the copies. */
+	) API_AVAILABLE(macos(10.7));
 
 #pragma pack(pop)
     

```