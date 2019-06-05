#SecurityFoundation.framework

``` diff
diff -ruN /tmp/70810-24984/SecurityFoundation.framework/Headers/SFAuthorization.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SecurityFoundation.framework/Headers/SFAuthorization.h
--- /tmp/70810-24984/SecurityFoundation.framework/Headers/SFAuthorization.h	2019-06-05 16:45:46.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SecurityFoundation.framework/Headers/SFAuthorization.h	2019-06-01 13:49:35.000000000 -0700
@@ -15,7 +15,7 @@
 	@class SFAuthorization 
     @abstract SFAuthorization APIs are used for implementing access control in applications and daemons. It has NSCoder support for proxied objects SFAuthorization is a wrapper for using the Authorization API.
 */
-@interface SFAuthorization : NSObject <NSCoding>
+@interface SFAuthorization : NSObject <NSSecureCoding>
 {
 @private
 	AuthorizationRef _authorization;
@@ -26,13 +26,13 @@
 	@method authorization
 	@abstract Returns an authorization object initialized with a default environment, flags and rights.
 */
-+ (id)authorization;
++ (id)authorization API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
 
 /*!
 	@method authorizationRef
 	@abstract Returns the AuthorizationRef for this SFAuthorization.
 */
-- (AuthorizationRef)authorizationRef;
+- (AuthorizationRef)authorizationRef API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
 
 /*!
     @method authorizationWithFlags:rights:environment:
@@ -41,7 +41,7 @@
     @param rights (input/optional) An AuthorizationItemSet containing rights for which authorization is being requested.  If none are specified the resulting AuthorizationRef will authorize nothing at all.
     @param environment (input/optional) An AuthorizationItemSet containing enviroment state used when making the autorization decision.  See the AuthorizationEnvironment type for details.
 */
-+ (id)authorizationWithFlags:(AuthorizationFlags)flags rights:(const AuthorizationRights *)rights environment:(const AuthorizationEnvironment *)environment;
++ (id)authorizationWithFlags:(AuthorizationFlags)flags rights:(const AuthorizationRights *)rights environment:(const AuthorizationEnvironment *)environment API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
 
 /*!
 	@method initWithFlags:rights:environment:
@@ -50,19 +50,19 @@
     @param rights (input/optional) An AuthorizationItemSet containing rights for which authorization is being requested.  If none are specified the resulting AuthorizationRef will authorize nothing at all.
     @param environment (input/optional) An AuthorizationItemSet containing enviroment state used when making the autorization decision.  See the AuthorizationEnvironment type for details.
 */
-- (id)initWithFlags:(AuthorizationFlags)flags rights:(const AuthorizationRights *)rights environment:(const AuthorizationEnvironment *)environment;
+- (id)initWithFlags:(AuthorizationFlags)flags rights:(const AuthorizationRights *)rights environment:(const AuthorizationEnvironment *)environment API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
 
 /*!
 	@method init
 	@abstract Initializes an authorization object initialized with a default environment, flags and rights.
 */
--(id)init;
+-(id)init API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
 
 /*!
 	@method invalidateCredentials
 	@abstract Calling this will prevent any rights that were obtained by this object to be preserved. It effectively locks down all potentially shared authorizations.
 */
-- (void)invalidateCredentials;
+- (void)invalidateCredentials API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
 
 /*!
  @method obtainWithRight:flags:
@@ -71,7 +71,7 @@
  @param flags Authorization flags.
  @param error Resulting error.
  */
-- (BOOL)obtainWithRight:(AuthorizationString)rightName flags:(AuthorizationFlags)flags error:(NSError**)error;
+- (BOOL)obtainWithRight:(AuthorizationString)rightName flags:(AuthorizationFlags)flags error:(NSError**)error API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
 
 /*!
     @method obtainWithRights:flags:environment:authorizedRights:error:
@@ -82,7 +82,7 @@
     @param authorizedRights (output/optional) A pointer to a newly allocated AuthorizationInfoSet in which the authorized subset of rights are returned (authorizedRights should be deallocated by calling AuthorizationFreeInfoSet() when it is no longer needed).  If NULL the only information returned is the status.  Note that if the kAuthorizationFlagPreAuthorize flag was specified rights that could not be preauthorized are returned in authorizedRights, but their flags contains the kAuthorizationFlagCanNotPreAuthorize bit.
 	@param error Resulting error.
 */
-- (BOOL)obtainWithRights:(const AuthorizationRights *)rights flags:(AuthorizationFlags)flags environment:(const AuthorizationEnvironment *)environment authorizedRights:(AuthorizationRights **)authorizedRights error:(NSError**)error;
+- (BOOL)obtainWithRights:(const AuthorizationRights *)rights flags:(AuthorizationFlags)flags environment:(const AuthorizationEnvironment *)environment authorizedRights:(AuthorizationRights **)authorizedRights error:(NSError**)error API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
 
 @end
 
@@ -97,7 +97,7 @@
     @param environment (input/optional) An AuthorizationItemSet containing enviroment state used when making the autorization decision.  See the AuthorizationEnvironment type for details.
     @param authorizedRights (output/optional) A pointer to a newly allocated AuthorizationInfoSet in which the authorized subset of rights are returned (authorizedRights should be deallocated by calling AuthorizationFreeInfoSet() when it is no longer needed).  If NULL the only information returned is the status.  Note that if the kAuthorizationFlagPreAuthorize flag was specified rights that could not be preauthorized are returned in authorizedRights, but their flags contains the kAuthorizationFlagCanNotPreAuthorize bit.
 */
-- (OSStatus)permitWithRights:(const AuthorizationRights *)rights flags:(AuthorizationFlags)flags environment:(const AuthorizationEnvironment *)environment authorizedRights:(AuthorizationRights *)authorizedRights DEPRECATED_IN_MAC_OS_X_VERSION_10_5_AND_LATER;
+- (OSStatus)permitWithRights:(const AuthorizationRights *)rights flags:(AuthorizationFlags)flags environment:(const AuthorizationEnvironment *)environment authorizedRights:(AuthorizationRights *)authorizedRights DEPRECATED_IN_MAC_OS_X_VERSION_10_5_AND_LATER API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
 
 /*!
     DEPRECATED: Use obtainWithRight:flags:error:
@@ -106,7 +106,7 @@
 	@param rightName The name of an authorization right.
 	@param flags Authorization flags.
 */
-- (OSStatus)permitWithRight:(AuthorizationString)rightName flags:(AuthorizationFlags)flags DEPRECATED_IN_MAC_OS_X_VERSION_10_5_AND_LATER;
+- (OSStatus)permitWithRight:(AuthorizationString)rightName flags:(AuthorizationFlags)flags DEPRECATED_IN_MAC_OS_X_VERSION_10_5_AND_LATER API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
 
 @end
 
diff -ruN /tmp/70810-24984/SecurityFoundation.framework/Headers/SecurityFoundation.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SecurityFoundation.framework/Headers/SecurityFoundation.h
--- /tmp/70810-24984/SecurityFoundation.framework/Headers/SecurityFoundation.h	2019-06-05 16:45:46.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SecurityFoundation.framework/Headers/SecurityFoundation.h	2019-05-29 16:25:25.000000000 -0700
@@ -24,3 +24,5 @@
 #if TARGET_OS_OSX
 #include <SecurityFoundation/SFAuthorization.h>
 #endif
+
+#include <SecurityFoundation/SFDefines.h>

```