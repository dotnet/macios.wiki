# MetricKit.framework
https://github.com/xamarin/xamarin-macios/pull/9151

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXAnimationMetric.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXAnimationMetric.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXAnimationMetric.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXAnimationMetric.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,33 @@
+//
+//  MXAnimationMetric.h
+//  MetricKit
+//
+//  Copyright (c) 2018 Apple Inc.
+//  All rights reserved.
+
+#import <Foundation/Foundation.h>
+#import <MetricKit/MXMetric.h>
+#import <os/availability.h>
+#import <MetricKit/MXAverage.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @class         MXAnimationMetric
+ @abstract      An MXMetric subclass that encapsulates app animation metrics.
+ */
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
+@interface MXAnimationMetric : MXMetric
+
+/*!
+ @property      scrollHitchTimeRatio
+ @abstract      Ratio of time the application spent hitching while scrolling.
+ @discussion    Scroll hitches are user perceptible animation issues that occur during scrolling.
+ @discussion    This metric only applies to UIScrollViews.
+ @discussion    Dimensionless.
+ */
+@property (readonly, strong, nonnull) NSMeasurement<NSUnit *> *scrollHitchTimeRatio;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXAppExitMetric.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXAppExitMetric.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXAppExitMetric.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXAppExitMetric.h	2020-06-18 10:43:06.000000000 -0400
@@ -0,0 +1,169 @@
+//
+//  MXAppExitMetric.h
+//  MetricKit
+//
+//  Copyright (c) 2020 Apple Inc.
+//  All rights reserved.
+
+#import <Foundation/Foundation.h>
+#import <MetricKit/MXMetric.h>
+#import <os/availability.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+@class         MXForegroundExitData
+@abstract      A class that encapsulates cumulative application exit metrics when the application is on screen.
+@discussion    Foreground exits are user visible terminations that, when unexpected, interrupt usage.
+@discussion    Not all foreground exits are unexpected. See the documentation for each exit reason for more information.
+*/
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
+@interface MXForegroundExitData : NSObject <NSSecureCoding>
+
+/*!
+@property      cumulativeNormalAppExitCount
+@abstract      Cumulative number of times the application exited normally, or was gracefully terminated by the system.
+*/
+@property (readonly) NSUInteger cumulativeNormalAppExitCount;
+
+/*!
+@property      cumulativeMemoryResourceLimitExitCount
+@abstract      Cumulative number of times the application was terminated for exceeding a memory consumption limit.
+*/
+@property (readonly) NSUInteger cumulativeMemoryResourceLimitExitCount;
+
+
+/*!
+@property      cumulativeBadAccessExitCount
+@abstract      Cumulative number of times the application was terminated for attempting to access invalid memory, or attempting to access memory in a manner not allowed by the memory's protection level (e.g. writing to read-only memory).
+*/
+@property (readonly) NSUInteger cumulativeBadAccessExitCount;
+
+/*!
+@property      cumulativeAbnormalExitCount
+@abstract      Cumulative number of times the application exited abnormally.
+@discussion    The most common causes of crashes with this exception type are uncaught Objective-C/C++ exceptions and calls to abort().
+*/
+@property (readonly) NSUInteger cumulativeAbnormalExitCount;
+
+/*!
+@property      cumulativeIllegalInstructionExitCount
+@abstract      Cumulative number of times the application terminated for attempting to execute an illegal or undefined instruction.
+@discussion    The process may have attempted to jump to an invalid address via a misconfigured function pointer.
+*/
+@property (readonly) NSUInteger cumulativeIllegalInstructionExitCount;
+
+
+/*!
+@property      cumulativeAppWatchdogExitCount
+@abstract      Cumulative number of times the application was terminated because a watchdog timeout occured.
+@discussion    These can occur when the application took too long to launch, terminate, or respond to system events.
+*/
+@property (readonly) NSUInteger cumulativeAppWatchdogExitCount;
+
+@end
+
+/*!
+@class         MXBackgroundExitData
+@abstract      A class that encapsulates cumulative application exit metrics when the application is off screen.
+@discussion    Background exits are terminations that, when unexpected, can impact performance metrics, such as launch time.
+@discussion    Not all background exits are unexpected. See the documentation for each exit reason for more information.
+*/
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
+@interface MXBackgroundExitData : NSObject <NSSecureCoding>
+
+/*!
+@property      cumulativeNormalAppExitCount
+@abstract      Cumulative number of times the application exited normally, or was gracefully terminated by the system.
+*/
+@property (readonly) NSUInteger cumulativeNormalAppExitCount;
+
+/*!
+@property      cumulativeMemoryResourceLimitExitCount
+@abstract      Cumulative number of times the application was terminated for exceeding a memory consumption limit.
+*/
+@property (readonly) NSUInteger cumulativeMemoryResourceLimitExitCount;
+
+/*!
+@property      cumulativeCPUResourceLimitExitCount
+@abstract      Cumulative number of times the application was terminated for exceeding a CPU consumption limit.
+*/
+@property (readonly) NSUInteger cumulativeCPUResourceLimitExitCount;
+
+/*!
+@property      cumulativeMemoryPressureExitCount
+@abstract      Cumulative number of times the application exited due to memory pressure on the system.
+*/
+@property (readonly) NSUInteger cumulativeMemoryPressureExitCount;
+
+/*!
+@property      cumulativeBadAccessExitCount
+@abstract      Cumulative number of times the application was terminated for attempting to access invalid memory, or attempting to access memory in a manner not allowed by the memory's protection level (e.g. writing to read-only memory).
+*/
+ @property (readonly) NSUInteger cumulativeBadAccessExitCount;
+
+/*!
+@property      cumulativeAbnormalExitCount
+@abstract      Cumulative number of times the application exited abnormally.
+@discussion    The most common causes of crashes with this exception type are uncaught Objective-C/C++ exceptions and calls to abort().
+*/
+@property (readonly) NSUInteger cumulativeAbnormalExitCount;
+
+/*!
+@property      cumulativeIllegalInstructionExitCount
+@abstract      Cumulative number of times the application terminated for attempting to execute an illegal or undefined instruction.
+@discussion    The process may have attempted to jump to an invalid address via a misconfigured function pointer.
+*/
+@property (readonly) NSUInteger cumulativeIllegalInstructionExitCount;
+
+
+/*!
+@property      cumulativeAppWatchdogExitCount
+@abstract      Cumulative number of times the application was terminated because a watchdog timeout occured.
+@discussion    These can occur when the application took too long to launch, terminate, or respond to system events.
+*/
+@property (readonly) NSUInteger cumulativeAppWatchdogExitCount;
+
+/*!
+@property      cumulativeSuspendedWithLockedFileExitCount
+@abstract      Cumulative number of times the application was terminated because it became suspended while holding onto file locks or sqlite database locks.
+@discussion    If your application is performing operations on a locked file or sqlite database at suspension time, it must request additional background execution time to complete those operations and relinquish the lock before suspending.
+*/
+@property (readonly) NSUInteger cumulativeSuspendedWithLockedFileExitCount;
+
+/*!
+@property      cumulativeBackgroundTaskAssertionTimeoutExitCount
+@abstract      Cumulative number of times the application was terminated for exceeding the alotted time limit associated with a background tasks.
+@discussion    If your application begins a background task, you must call endBackgroundTask() to signal completion of the task to prevent your application from being terminated. You can do this in the expiration handler of the task, but it must be done immediately.
+*/
+@property (readonly) NSUInteger cumulativeBackgroundTaskAssertionTimeoutExitCount;
+
+
+@end
+
+/*!
+@class         MXAppExitMetric
+@abstract      A class that encapsulates application exit metrics for both on screen and off screen exits.
+@discussion    Application exits can be expected, such as when the application is killed in the app switcher by the user, or unexpected, such as when a runtime error occurs.
+@discussion    Minimizing unexpected exits and maximizing expected exits can improve performance and reliability of your application.
+*/
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
+@interface MXAppExitMetric : MXMetric
+
+/*!
+@property      foregroundExitData
+@abstract      Cumulative foreground exit data.
+@discussion    This includes application exit data when the application was on screen and visible to the user.
+*/
+@property (readonly, strong, nonnull) MXForegroundExitData *foregroundExitData;
+
+/*!
+@property      backgroundExitData
+@abstract      Cumulative background exit data.
+@discussion    This includes application exit data when the application was off screen and not visible to the user.
+*/
+@property (readonly, strong, nonnull) MXBackgroundExitData *backgroundExitData;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXCPUExceptionDiagnostic.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXCPUExceptionDiagnostic.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXCPUExceptionDiagnostic.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXCPUExceptionDiagnostic.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,47 @@
+//
+//  MXCPUExceptionDiagnostic.h
+//  MetricKit
+//
+//  Copyright (c) 2019 Apple Inc.
+//  All rights reserved.
+
+#import <Foundation/Foundation.h>
+#import <os/availability.h>
+#import <MetricKit/MXDiagnostic.h>
+#import <MetricKit/MXCallStackTree.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+@class         MXCPUExceptionDiagnostic
+@abstract      An MXDiagnostic subclass that encapsulates CPU exception diagnostic reports.
+@discussion    CPU exceptions occur when your application consumes excessive CPU time in a short period of time.
+@discussion    CPU exceptions can be both fatal and non-fatal to your application.
+*/
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
+@interface MXCPUExceptionDiagnostic : MXDiagnostic
+
+
+/*!
+ @property      callStackTree
+ @abstract      The application call stack tree associated with the excessive CPU consumption.
+ */
+@property (readonly, strong, nonnull) MXCallStackTree *callStackTree;
+
+/*!
+@property      totalCPUTime
+@abstract      Total CPU time consumed in the scope of this CPU exception.
+@discussion    Dimensioned as NSUnitDuration.
+*/
+@property (readonly, strong, nonnull) NSMeasurement<NSUnitDuration *> *totalCPUTime;
+
+/*!
+@property      totalSampledTime
+@abstract      Total time that the application was sampled for during the CPU exception.
+@discussion    Dimensioned as NSUnitDuration.
+*/
+@property (readonly, strong, nonnull) NSMeasurement<NSUnitDuration *> *totalSampledTime;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXCPUMetric.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXCPUMetric.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXCPUMetric.h	2020-03-06 13:47:57.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXCPUMetric.h	2020-06-18 10:47:01.000000000 -0400
@@ -26,6 +26,14 @@
  */
 @property (readonly, strong, nonnull) NSMeasurement<NSUnitDuration *> *cumulativeCPUTime;
 
+/*!
+ @property      cumulativeCPUInstructions
+ @abstract      CPU instructions retired aggregated cumulatively.
+ @discussion    The data here represents the total number of CPU instructions an application retired over the date range of the containing payload.
+ @discussion    Dimensionless.
+ */
+@property (readonly, strong, nonnull) NSMeasurement<NSUnit *> *cumulativeCPUInstructions API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXCallStackTree.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXCallStackTree.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXCallStackTree.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXCallStackTree.h	2020-06-18 10:47:01.000000000 -0400
@@ -0,0 +1,32 @@
+//
+//  MXCallStackTree.h
+//  MetricKit
+//
+//  Copyright (c) 2019 Apple Inc.
+//  All rights reserved.
+
+#import <Foundation/Foundation.h>
+#import <os/availability.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+@class         MXCallStackTree
+@abstract      A data class that encapsulates call stack trees vended by MetricKit.
+@discussion    You should use the JSONRepresentation API to generate human readable call stack trees for symbolication off device.
+*/
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
+@interface MXCallStackTree : NSObject <NSSecureCoding>
+
+/*!
+ @method        JSONRepresentation
+ @abstract      Convenience method to return a JSON representation of this callstack tree.
+ @discussion    The JSON structure of MXCallStackTree is organized into individual groups of call stacks. Individual call stacks contain stack frames, which consist of information needed to symbolicate the frame off device. This includes binary image name, binary UUID, offset in binary text segment, address, and sample count (for stack trees that contain temporally sampled data.)
+ @discussion    MXCallStackTrees can be organized into a single callstack for the entire application, or broken up into callstacks associated with individual threads.
+ @result        An NSData object containing the JSON representation
+ */
+- (NSData *)JSONRepresentation;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXCrashDiagnostic.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXCrashDiagnostic.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXCrashDiagnostic.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXCrashDiagnostic.h	2020-06-18 10:47:01.000000000 -0400
@@ -0,0 +1,69 @@
+//
+//  MXCrashDiagnostic.h
+//  MetricKit
+//
+//  Copyright (c) 2019 Apple Inc.
+//  All rights reserved.
+
+#import <Foundation/Foundation.h>
+#import <os/availability.h>
+#import <MetricKit/MXDiagnostic.h>
+#import <MetricKit/MXCallStackTree.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+@class         MXCrashDiagnostic
+@abstract      An MXDiagnostic subclass that encapsulates crash reports.
+@discussion    See "Analyzing a Crash Report" for more information on crash diagnostics.
+*/
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
+@interface MXCrashDiagnostic : MXDiagnostic
+
+
+/*!
+ @property      callStackTree
+ @abstract      The application call stack tree associated with this crash.
+ @discussion    This call stack tree includes those stack frames present at the time of the crash.
+ */
+@property (readonly, strong, nonnull) MXCallStackTree *callStackTree;
+
+/*!
+@property      terminationReason
+@abstract      The termination reason associated with this crash.
+@discussion    Exit reason information specified when a process is terminated. Key system components, both inside and outside of a process, will terminate the process upon encountering a fatal error (e.g. a bad code signature, a missing dependent library, or accessing privacy sensitive information without the proper entitlement).
+*/
+@property (readonly, strong, nullable) NSString *terminationReason;
+
+/*!
+@property      virtualMemoryRegionInfo
+@abstract      Details about memory that the app incorrectly accessed in relation to other sections of the app’s virtual memory address space.
+@discussion    This property is set when a bad memory access crash occurs.
+*/
+@property (readonly, strong, nullable) NSString *virtualMemoryRegionInfo;
+
+/*!
+@property      exceptionType
+@abstract      The name of the Mach exception that terminated the app.
+@see           sys/exception_types.h
+*/
+@property (readonly, strong, nullable) NSNumber *exceptionType;
+
+/*!
+@property      exceptionCode
+@abstract      Processor specific information about the exception encoded into one or more 64-bit hexadecimal numbers
+@see           sys/exception_types.h
+*/
+@property (readonly, strong, nullable) NSNumber *exceptionCode;
+
+
+/*!
+@property      signal
+@abstract      The signal associated with this crash.
+@see           sys/signal.h
+*/
+@property (readonly, strong, nullable) NSNumber *signal;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXDiagnostic.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXDiagnostic.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXDiagnostic.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXDiagnostic.h	2020-06-18 10:47:01.000000000 -0400
@@ -0,0 +1,46 @@
+//
+//  MXDiagnostic.h
+//  MetricKit
+//
+//  Copyright (c) 2019 Apple Inc.
+//  All rights reserved.
+
+#import <Foundation/Foundation.h>
+#import <MetricKit/MXMetaData.h>
+#import <os/availability.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+@class         MXDiagnostic
+@abstract      An abstract class that describes a diagnostic report vended by MetricKit.
+@discussion    All supported diagnostics are subclasses of MXDiagnostic.
+*/
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
+@interface MXDiagnostic : NSObject <NSSecureCoding>
+
+@property (readonly, strong, nonnull) MXMetaData* metaData;
+
+/*!
+ @property      applicationVersion
+ @abstract      An NSString representation of the application version from which this diagnostic was generated.
+ */
+@property (readonly, strong, nonnull) NSString *applicationVersion;
+
+/*!
+ @method        JSONRepresentation
+ @abstract      Convenience method to return a JSON representation of this diagnostic.
+ @result        An NSData object containing the JSON representation
+ */
+- (NSData *)JSONRepresentation;
+
+/*!
+ @method        dictionaryRepresentation
+ @abstract      Convenience method to return a NSDictionary representation of this diagnostic.
+ @result        An NSDictionary object containing the dictionary representation
+ */
+- (NSDictionary *)dictionaryRepresentation;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXDiagnosticPayload.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXDiagnosticPayload.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXDiagnosticPayload.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXDiagnosticPayload.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,83 @@
+//
+//  MXDiagnosticPayload.h
+//  MetricKit
+//
+//  Copyright (c) 2019 Apple Inc.
+//  All rights reserved.
+
+#import <Foundation/Foundation.h>
+#import <os/availability.h>
+#import <MetricKit/MXDiagnostic.h>
+#import <MetricKit/MXMetaData.h>
+#import <MetricKit/MXCPUExceptionDiagnostic.h>
+#import <MetricKit/MXDiskWriteExceptionDiagnostic.h>
+#import <MetricKit/MXHangDiagnostic.h>
+#import <MetricKit/MXCrashDiagnostic.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+
+/*!
+ @class         MXDiagnosticPayload
+ @abstract      A wrapper class which contains a diagnostic payload and associated properties of that payload.
+ @discussion    MXDiagnosticPayload encapsulates currently supported diagnostics that can be vended by MetricKit. Arrays of MXDiangostic subclasses on MXDiagnosticPayload are nullable. If an array of MXDiagnostic subclasses is nil, it indicates that the diagnostics are not available for this payload.
+ @discussion    MXDiagnosticPayload exposes a convenience function, JSONRepresentation, to convert the contents of the payload to a human readable JSON. This should be used in conjunction with other APIs that accept NSData.
+ @discussion    An MXDiagnosticPayload contains diagnostics that cover a 24 hour period of application usage. The properties timeStampBegin and timeStampEnd should be used to determine which time range the payload covers.
+ @discussion    It is possible for an MXDiagnosticPayload to cover regions of time where an application was updated, and thus each MXDiagnostic subclass will contain its own application version string. This is in contrast to MXMetricPayload, where only the latest application version string is included as metadata of the payload. Each MXDiagnostic subclass application version string should be inspected prior to processing.
+ */
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
+@interface MXDiagnosticPayload : NSObject <NSSecureCoding>
+
+/*!
+@property      cpuExceptionDiagnostics
+@abstract      An array containing CPU exception diagnostics for this application.
+*/
+@property (readonly, strong, nullable) NSArray<MXCPUExceptionDiagnostic *> *cpuExceptionDiagnostics;
+
+/*!
+@property      diskWriteExceptionDiagnostics
+@abstract      An array containing disk write exception diagnostics for this application.
+*/
+@property (readonly, strong, nullable) NSArray<MXDiskWriteExceptionDiagnostic *> *diskWriteExceptionDiagnostics;
+
+/*!
+@property      hangDiagnostics
+@abstract      An array containing hang diagnostics for this application.
+*/
+@property (readonly, strong, nullable) NSArray<MXHangDiagnostic *> *hangDiagnostics;
+
+/*!
+@property      crashDiagnostics
+@abstract      An array containing crash diagnostics for this application.
+*/
+@property (readonly, strong, nullable) NSArray<MXCrashDiagnostic *> *crashDiagnostics;
+
+/*!
+ @property      timeStampBegin
+ @abstract      An NSDate object that indicates the start time for which the payload was generated.
+ */
+@property (readonly, strong, nonnull) NSDate *timeStampBegin;
+
+/*!
+ @property      timeStampEnd
+ @abstract      An NSDate object that indicates the end time for which the payload was generated.
+ */
+@property (readonly, strong, nonnull) NSDate *timeStampEnd;
+
+/*!
+ @method        JSONRepresentation
+ @abstract      Convenience method to return a JSON representation of this diagnostic payload.
+ @result        An NSData object containing the JSON representation
+ */
+- (NSData *)JSONRepresentation;
+
+/*!
+ @method        dictionaryRepresentation
+ @abstract      Convenience method to return a NSDictionary representation of this diagnostic payload.
+ @result        An NSDictionary object containing the dictionary representation
+ */
+- (NSDictionary *)dictionaryRepresentation;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXDiskWriteExceptionDiagnostic.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXDiskWriteExceptionDiagnostic.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXDiskWriteExceptionDiagnostic.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXDiskWriteExceptionDiagnostic.h	2020-06-18 10:47:01.000000000 -0400
@@ -0,0 +1,38 @@
+//
+//  MXDiskWriteExceptionDiagnostic.h
+//  MetricKit
+//
+//  Copyright (c) 2019 Apple Inc.
+//  All rights reserved.
+
+#import <Foundation/Foundation.h>
+#import <os/availability.h>
+#import <MetricKit/MXDiagnostic.h>
+#import <MetricKit/MXCallStackTree.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+@class         MXDiskWriteExceptionDiagnostic
+@abstract      An MXDiagnostic subclass that encapsulates disk write exception reports.
+@discussion    Disk write exceptions occur when your application writes data excessively to disk.
+*/
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
+@interface MXDiskWriteExceptionDiagnostic : MXDiagnostic
+
+/*!
+@property      callStackTree
+@abstract      The application call stack tree associated with the excessive disk writes.
+*/
+@property (readonly, strong, nonnull) MXCallStackTree *callStackTree;
+
+/*!
+@property      totalWritesCaused
+@abstract      Total disk writes caused in the scope of this disk write exception.
+@discussion    Dimensioned as NSUnitInformationStorage.
+*/
+@property (readonly, strong, nonnull) NSMeasurement<NSUnitInformationStorage *> *totalWritesCaused;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXHangDiagnostic.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXHangDiagnostic.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXHangDiagnostic.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXHangDiagnostic.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,39 @@
+//
+//  MXHangDiagnostic.h
+//  MetricKit
+//
+//  Copyright (c) 2019 Apple Inc.
+//  All rights reserved.
+
+#import <Foundation/Foundation.h>
+#import <os/availability.h>
+#import <MetricKit/MXDiagnostic.h>
+#import <MetricKit/MXCallStackTree.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+@class         MXHangDiagnostic
+@abstract      An MXDiagnostic subclass that encapsulates hang diagnostic reports.
+@discussion    Applications are considered to be "hanging" when they are unable to handle user input responsively.
+@discussion    This generally occurs when your applications main thread is blocked.
+*/
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos)
+@interface MXHangDiagnostic : MXDiagnostic
+
+/*!
+@property      callStackTree
+@abstract      The application call stack tree associated with the hang.
+*/
+@property (readonly, strong, nonnull) MXCallStackTree *callStackTree;
+
+/*!
+@property      hangDuration
+@abstract      Total hang duration for this diagnostic.
+@discussion    Dimensioned as NSUnitDuration.
+*/
+@property (readonly, strong, nonnull) NSMeasurement<NSUnitDuration *> *hangDuration;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXMetaData.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXMetaData.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXMetaData.h	2020-03-06 13:47:57.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXMetaData.h	2020-06-18 10:47:01.000000000 -0400
@@ -12,7 +12,7 @@
 
 /*!
  @class         MXMetaData
- @abstract      A class that contains miscellaneous metadata about an associated metric payload.
+ @abstract      A class that contains miscellaneous metadata about an associated payload.
  */
 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, tvos, watchos)
 @interface MXMetaData : NSObject <NSSecureCoding>
@@ -42,6 +42,13 @@
 @property (readonly, strong, nonnull) NSString *applicationBuildVersion;
 
 /*!
+ @property      platformArchitecture
+ @abstract      An NSString designating the current architecture.
+ */
+@property (readonly, strong, nonnull) NSString *platformArchitecture API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos);
+
+
+/*!
  @method        JSONRepresentation
  @abstract      Convenience method to return a JSON representation of this metadata.
  @result        An NSData object containing the JSON representation
@@ -53,7 +60,14 @@
  @abstract      Convenience method to return a NSDictionary representation of this metadata.
  @result        An NSDictionary object containing the dictionary representation
  */
-- (NSDictionary *)DictionaryRepresentation;
+- (NSDictionary *)DictionaryRepresentation API_DEPRECATED_WITH_REPLACEMENT("Use dictionaryRepresentation", ios(13.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(macos, tvos, watchos);
+
+/*!
+@method        dictionaryRepresentation
+@abstract      Convenience method to return a NSDictionary representation of this metadata.
+@result        An NSDictionary object containing the dictionary representation
+*/
+- (NSDictionary *)dictionaryRepresentation API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos) NS_REFINED_FOR_SWIFT;
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXMetric.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXMetric.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXMetric.h	2020-03-06 13:47:57.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXMetric.h	2020-06-18 10:47:01.000000000 -0400
@@ -30,7 +30,14 @@
  @abstract      Convenience method to return a NSDictionary representation of this metric.
  @result        An NSDictionary object containing the dictionary representation
  */
-- (NSDictionary *)DictionaryRepresentation;
+- (NSDictionary *)DictionaryRepresentation API_DEPRECATED_WITH_REPLACEMENT("Use dictionaryRepresentation", ios(13.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(macos, tvos, watchos);
+
+/*!
+@method        dictionaryRepresentation
+@abstract      Convenience method to return a NSDictionary representation of this metric.
+@result        An NSDictionary object containing the dictionary representation
+*/
+- (NSDictionary *)dictionaryRepresentation API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos) NS_REFINED_FOR_SWIFT;
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXMetricManager.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXMetricManager.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXMetricManager.h	2020-03-06 13:47:57.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXMetricManager.h	2020-06-18 10:48:27.000000000 -0400
@@ -7,6 +7,7 @@
 
 #import <Foundation/Foundation.h>
 #import <MetricKit/MXMetricPayload.h>
+#import <MetricKit/MXDiagnosticPayload.h>
 #import <os/log.h>
 #import <os/availability.h>
 
@@ -31,6 +32,12 @@
 @property (readonly, nonnull, strong) NSArray<MXMetricPayload *> *pastPayloads;
 
 /*!
+ @property      pastDiagnosticPayloads
+ @abstract      A list of past diagnostic payloads received.
+ */
+@property (readonly, nonnull, strong) NSArray<MXDiagnosticPayload *> *pastDiagnosticPayloads API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos);
+
+/*!
  @property      sharedManager
  @abstract      Singleton instance of MXMetricManager.
  */
@@ -88,6 +95,18 @@
 
 @optional
 
+/*!
+ @method        didReceiveDiagnosticPayloads:payloads
+ @abstract      This method is invoked when a new MXDiagnosticPayload has been received.
+ @param         payloads
+ An NSArray of MXDiagnosticPayload objects. This array of payloads contains diagnostics from previous usage sessions.
+ @discussion    You can expect for this method to be invoked atleast once per day when the app is running and subscribers are available.
+ @discussion    If no subscribers are available, this method will not be invoked.
+ @discussion    Atleast one subscriber must be available to receive diagnostics.
+ @discussion    This method is invoked on a background queue.
+ */
+- (void)didReceiveDiagnosticPayloads:(NSArray<MXDiagnosticPayload *> * _Nonnull)payloads API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXMetricPayload.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXMetricPayload.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXMetricPayload.h	2020-03-06 13:47:58.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MXMetricPayload.h	2020-06-18 10:48:27.000000000 -0400
@@ -20,6 +20,8 @@
 #import <MetricKit/MXDiskIOMetric.h>
 #import <MetricKit/MXMemoryMetric.h>
 #import <MetricKit/MXDisplayMetric.h>
+#import <MetricKit/MXAnimationMetric.h>
+#import <MetricKit/MXAppExitMetric.h>
 #import <MetricKit/MXSignpostMetric.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -130,6 +132,18 @@
 @property (readonly, strong, nullable) MXDisplayMetric *displayMetrics;
 
 /*!
+ @property      animationMetrics
+ @abstract      An object containing animation metrics for this application.
+ */
+@property (readonly, strong, nullable) MXAnimationMetric *animationMetrics API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos);
+
+/*!
+ @property      applicationExitMetrics
+ @abstract      An object containing exit metrics for this application.
+ */
+@property (readonly, strong, nullable) MXAppExitMetric *applicationExitMetrics API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos);
+
+/*!
  @property      signpostMetrics
  @abstract      An array containing signpost metrics for this application.
  */
@@ -153,8 +167,14 @@
  @abstract      Convenience method to return a NSDictionary representation of this payload.
  @result        An NSDictionary object containing the dictionary representation
  */
-- (NSDictionary *)DictionaryRepresentation;
+- (NSDictionary *)DictionaryRepresentation API_DEPRECATED_WITH_REPLACEMENT("Use dictionaryRepresentation", ios(13.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(macos, tvos, watchos);
 
+/*!
+@method        dictionaryRepresentation
+@abstract      Convenience method to return a NSDictionary representation of this payload.
+@result        An NSDictionary object containing the dictionary representation
+*/
+- (NSDictionary *)dictionaryRepresentation API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, tvos, watchos) NS_REFINED_FOR_SWIFT;
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MetricKit.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MetricKit.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MetricKit.h	2020-03-06 13:47:57.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetricKit.framework/Headers/MetricKit.h	2020-06-18 10:47:01.000000000 -0400
@@ -2,16 +2,19 @@
 //  MetricKit.h
 //  MetricKit
 //
-//  Copyright (c) 2018 Apple Inc.
+//  Copyright (c) 2019 Apple Inc.
 //  All rights reserved.
 
 #import <MetricKit/MXMetricManager.h>
 #import <MetricKit/MXMetricPayload.h>
+#import <MetricKit/MXDiagnosticPayload.h>
 #import <MetricKit/MXUnit.h>
 #import <MetricKit/MXAverage.h>
 #import <MetricKit/MXHistogram.h>
 #import <MetricKit/MXMetaData.h>
+#import <MetricKit/MXCallStackTree.h>
 #import <MetricKit/MXMetric.h>
+#import <MetricKit/MXDiagnostic.h>
 #import <MetricKit/MXAppLaunchMetric.h>
 #import <MetricKit/MXAppResponsivenessMetric.h>
 #import <MetricKit/MXAppRunTimeMetric.h>
@@ -19,9 +22,15 @@
 #import <MetricKit/MXCPUMetric.h>
 #import <MetricKit/MXDiskIOMetric.h>
 #import <MetricKit/MXDisplayMetric.h>
+#import <MetricKit/MXAnimationMetric.h>
 #import <MetricKit/MXGPUMetric.h>
 #import <MetricKit/MXLocationActivityMetric.h>
 #import <MetricKit/MXMemoryMetric.h>
 #import <MetricKit/MXNetworkTransferMetric.h>
 #import <MetricKit/MXSignpostMetric.h>
 #import <MetricKit/MXSignpost.h>
+#import <MetricKit/MXCPUExceptionDiagnostic.h>
+#import <MetricKit/MXDiskWriteExceptionDiagnostic.h>
+#import <MetricKit/MXHangDiagnostic.h>
+#import <MetricKit/MXCrashDiagnostic.h>
+#import <MetricKit/MXAppExitMetric.h>

```