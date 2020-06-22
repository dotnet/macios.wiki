#AE.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AEDataModel.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AEDataModel.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AEDataModel.h	2020-02-29 02:33:22.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AEDataModel.h	2020-06-06 06:29:08.000000000 -0400
@@ -2414,7 +2414,7 @@
  *    returns the amount of buffer used in actualSize. If bufferSize
  *    was too small it returns errAEBufferTooSmall (-1741) and does not
  *    fill in any of the buffer. The resulting buffer is only useful
- *    with an AEUnflattenDesc call. 
+ *    with an AEUnflattenDescFromBytes call. 
  *    Note: if you pass a NULL buffer pointer it returns noErr but
  *    fills in the actualSize field anyway.
  *  
@@ -2457,39 +2457,21 @@
   Size *          actualSize)                                 API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
-/*
- *  AEUnflattenDesc()
- *  
- *  Discussion:
- *    Allocates an AEDesc (given a Null Desc) given a flattened data
- *    buffer. It assumes it was given a good buffer filled in by
- *    AEFlattenDesc. It returns paramErr if it discovers something
- *    fishy about the buffer.
- *  
- *  Mac OS X threading:
- *    Thread safe since version 10.2
- *  
- *  Parameters:
- *    
- *    buffer:
- *      A pointer to memory, allocated by the application, that
- *      contains flattened data produced by a previous call to
- *      AEFlattenDesc.
- *    
- *    result:
- *      A null descriptor. On successful completion, points to a
- *      descriptor created from the flattened data. The caller is
- *      responsible for disposing of the descriptor.
- *  
- *  Availability:
- *    Mac OS X:         in version 10.0 and later in ApplicationServices.framework
- *    CarbonLib:        in CarbonLib 1.4 and later
- *    Non-Carbon CFM:   not available
- */
-extern OSStatus 
+extern OSStatus
 AEUnflattenDesc(
   const void *  buffer,
-  AEDesc *      result)                                       API_AVAILABLE( macos(10.0) ) API_UNAVAILABLE( ios, tvos, watchos );
+  AEDesc *      result)                                       API_DEPRECATED_WITH_REPLACEMENT("AEUnflattenDescFromBytes", macos(10.0,10.16)) API_UNAVAILABLE( ios, tvos, watchos );
+
+/**
+ * Allocates an AEDesc (given a Null Desc) constructed from a flattened data
+ * buffer produced by calling AEFlattenDesc.
+ *
+ * @param buffer A pointer to data produced by `AEFlattenDesc`
+ * @param bufferLen The size of the data referenced by `buffer`
+ * @param result On successful completion, a pointer to an `AEDesc*` containing the unflattened descriptor. The caller is responsible for disposing of it.
+ * @return `noErr` on success, `paramErr` if the buffer could not be parsed, or `memFullErr` for irrational memory sizes.
+ */
+extern OSStatus AEUnflattenDescFromBytes( const void* buffer, size_t bufferLen, AEDesc* result ) API_AVAILABLE( macos(10.16) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /**************************************************************************
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h	2020-02-29 02:33:22.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AppleEvents.h	2020-06-06 06:29:08.000000000 -0400
@@ -87,7 +87,7 @@
 };
 
 
-/*
+/**
  * AEEventSource is defined as an SInt8 for compatability with pascal.
  * Important note: keyEventSourceAttr is returned by AttributePtr as a typeShortInteger.
  * Be sure to pass at least two bytes of storage to AEGetAttributePtr - the result can be
@@ -498,7 +498,7 @@
 typedef CALLBACK_API( void , AERemoteProcessResolverCallback )(AERemoteProcessResolverRef ref, void *info);
 /*
  *  AERemoteProcessResolverScheduleWithRunLoop()
- *  
+ *
  *  Discussion:
  *    Schedules a resolver for execution on a given runloop in a given
  *    mode.   The resolver will move through various internal states as
@@ -506,30 +506,30 @@
  *    completes, either with success or an error condition, the
  *    callback is executed.  There is no explicit unschedule of the
  *    resolver; you must dispose of it to remove it from the run loop.
- *  
+ *
  *  Mac OS X threading:
  *    Thread safe since version 10.3
- *  
+ *
  *  Parameters:
- *    
+ *
  *    ref:
  *      The AERemoteProcessResolverRef to scheduile
- *    
+ *
  *    runLoop:
  *      a CFRunLoop
- *    
+ *
  *    runLoopMode:
  *      a CFString specifying the run loop mode
- *    
+ *
  *    callback:
  *      a callback to be executed when the reolver completes
- *    
+ *
  *    ctx:
  *      a AERemoteProcessResolverContext.  If this parameter is not
  *      NULL, the info field of this structure will be passed to the
  *      callback (otherwise, the callback info parameter will
  *      explicitly be NULL.)
- *  
+ *
  *  Availability:
  *    Mac OS X:         in version 10.3 and later in ApplicationServices.framework
  *    CarbonLib:        not available
@@ -543,63 +543,55 @@
   AERemoteProcessResolverCallback         callback,
   const AERemoteProcessResolverContext *  ctx)               /* can be NULL */ API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 
-/*
- *  AEDeterminePermissionToAutomateTarget()
- *
- *  Discussion:
- *    Determines whether the current application is able to send an AppleEvent with the given eventClass and eventID to the
- *	  application described as targetAddressDesc.
- *
- *    Mac OS 10.14 and later impose additional requirements on applications when they send AppleEvents to other applications in order
- *	  to insure that users are aware of and consent to allowing such control or information exchange.  Generally this involves
- *	  the user being prompted in a secure fashion the first time an application attempts to send an AppleEvent to another application.
- *    If the user consents then this application can send events to the target.  If the user does not consent then any future
- *    attempts to send AppleEvents will result in a failure with errAEEventNotPermitted being returned.
- *
- *    Certain AppleEvents are allowed to be sent without prompting the user.  Pass typeWildCard for the eventClass and eventID
- *    to determine if every event is allowed to be sent from this application to the target.
- *
- *    Applications can determine, without sending an AppleEvent to a target application, whether they are allowed to send AppleEvents
- *    to the target with this function.  If askUserIfNeeded is true, and this application does not yet have permission to send
- *    AppleEvents to the target, then the user will be asked if permission can be granted; if askUserIfNeeded is false and permission
- *    has not been granted, then errAEEventWouldRequireUserConsent will be returned.
- *
- *    The target AEAddressDesc must refer to an already running application.
- *
- *  Results
- *
- *    If the current application is permitted to send the given AppleEvent to the target, then noErr will be returned.  If the
- *    current application is not permitted to send the event, errAEEventNotPermitted will be returned.  If the target application
- *    is not running, then procNotFound will be returned.  If askUserIfNeeded is false, and this application is not yet permitted
- *    to send AppleEvents to the target, then errAEEventWouldRequireUserConsent will be returned.
- *
- *  Mac OS X threading:
- *    Thread safe since version 10.14.  Do not call this function on your main thread because it may take arbitrarily long
- *    to return if the user needs to be prompted for consent.
- *
- *  Parameters:
- *
- *    target:
- *      A pointer to an address descriptor. Before calling AEDeterminePermissionToAutomateTarget, you set the descriptor to identify
- *      the target application for the Apple event.  The target address descriptor must refer to a running application.  If
- *      the target application is on another machine, then Remote AppleEvents must be enabled on that machine for the user.
- *
- *    theAEEventClass:
- *      The event class of the Apple event to determine permission for.
- *
- *    theAEEventID:
- *      The event ID of the Apple event to determine permission for.
- *
- *    askUserIfNeeded:
- *      a Boolean; if true, and if this application does not yet have permission to send events to the target application, then
- *		prompt the user to obtain permission.  If false, do not prompt the user.
+/**
+ Determines whether the current application is able to send an AppleEvent with the given eventClass and eventID to the application described as targetAddressDesc.
+
+ Mac OS 10.14 and later impose additional requirements on applications when they send AppleEvents to other applications in order
+ to insure that users are aware of and consent to allowing such control or information exchange.  Generally this involves
+ the user being prompted in a secure fashion the first time an application attempts to send an AppleEvent to another application.
+ If the user consents then this application can send events to the target.  If the user does not consent then any future
+ attempts to send AppleEvents will result in a failure with errAEEventNotPermitted being returned.
+
+ Certain AppleEvents are allowed to be sent without prompting the user.  Pass typeWildCard for the eventClass and eventID
+ to determine if every event is allowed to be sent from this application to the target.
+
+ Applications can determine, without sending an AppleEvent to a target application, whether they are allowed to send AppleEvents
+ to the target with this function.  If askUserIfNeeded is true, and this application does not yet have permission to send
+ AppleEvents to the target, then the user will be asked if permission can be granted; if askUserIfNeeded is false and permission
+ has not been granted, then errAEEventWouldRequireUserConsent will be returned.
+
+ The target AEAddressDesc must refer to an already running application.
+
+ @subsection macOS Threading
+ Thread safe since version 10.14.  Do not call this function on your main thread because it may take arbitrarily long
+ to return if the user needs to be prompted for consent.
+
+ @param target
+    A pointer to an address descriptor. Before calling AEDeterminePermissionToAutomateTarget, you set the descriptor to identify
+    the target application for the Apple event.  The target address descriptor must refer to a running application.  If
+    the target application is on another machine, then Remote AppleEvents must be enabled on that machine for the user.
+
+ @param theAEEventClass
+    The event class of the Apple event to determine permission for.
+
+ @param theAEEventID
+    The event ID of the Apple event to determine permission for.
+
+ @param askUserIfNeeded
+    a Boolean; if true, and if this application does not yet have permission to send events to the target application, then
+	prompt the user to obtain permission.  If false, do not prompt the user.
+
+ @returns If the current application is permitted to send the given AppleEvent to the target, then noErr will be returned.  If the
+ current application is not permitted to send the event, errAEEventNotPermitted will be returned.  If the target application
+ is not running, then procNotFound will be returned.  If askUserIfNeeded is false, and this application is not yet permitted
+ to send AppleEvents to the target, then errAEEventWouldRequireUserConsent will be returned.
  */
 extern OSStatus AEDeterminePermissionToAutomateTarget( const AEAddressDesc* target, AEEventClass theAEEventClass, AEEventID theAEEventID, Boolean askUserIfNeeded ) API_AVAILABLE( macos(10.14) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 #if defined(__MAC_10_14) && __MAC_OS_X_VERSION_MIN_REQUIRED >= __MAC_10_14
-	
+
 	enum {
-		errAEEventWouldRequireUserConsent = -1744, /* Determining whether this can be sent would require prompting the user, and the AppleEvent was sent with kAEDoNotPromptForPermission */
+		errAEEventWouldRequireUserConsent = -1744, ///< Determining whether this can be sent would require prompting the user, and the AppleEvent was sent with kAEDoNotPromptForPermission
 	};
 	
 	/*

```