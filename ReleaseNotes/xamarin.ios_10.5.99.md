id:23e82b9c-09e5-428f-9aab-196687fb6ebd
title:Xamarin.iOS
version:10.5.99
releasedate:2017-02-23

<div class="note">
	<b>Xcode8.3 Daily Builds</b>
	This version of Xamarin.iOS will ship when Apple release the final version of Xcode 8.3.
	It is based on the current stable version of Xamarin.iOS (10.4.0).
</div>

Requirements
============

- The latest features and API requires Xcode 8.3 and the bundled iOS, tvOS and watchOS SDKs;
- Apple Xcode 8.3 requires a Mac running OSX 10.12 (Sierra) or newer;
- Xamarin Studio 6.2.x (stable) is needed to deploy on devices;

What's New
==========

This release is built upon our [open sourced SDK](https://github.com/xamarin/xamarin-macios),
using the `xcode8.3` branch, and include some additional IDE integration tools.

### iOS 10.3

Current bindings status:

* AudioToolbox (beta4 complete)
* AVFoundation (beta4 complete)
* CallKit (beta4 complete)
* CFNetwork (beta4 complete)
* Contacts (beta4 complete)
* CoreVideo (beta4 complete)
* Foundation (beta4 complete)
* HomeKit (beta4 complete)
* iAd (beta4 complete)
* ImageIO (beta4 complete)
* Intents (beta4 complete)
* LocalAuthentication (beta4 complete)
* MediaPlayer (beta4 complete)
* Metal (beta4 complete)
* ModelIO (beta4 complete)
* OpenGLES (beta4 complete)
* PassKit (beta4 complete)
* Photos (beta4 complete)
* Security (beta4 complete)
* SpriteKit (beta4 complete)
* StoreKit (beta4 complete)
* UIKit (beta4 complete)
* VideoToolbox (beta4 complete)
* WatchKit (beta4 complete)
* WebKit (beta4 complete)

### tvOS 10.2

The biggest change to tvOS is the inclusion of the `VideoToolbox.framework`.

Current bindings status:

* AudioToolbox (beta4 complete)
* AVFoundation (beta4 complete)
* CFNetwork (beta4 complete)
* CoreVideo (beta4 complete)
* Foundation (beta4 complete)
* HomeKit (beta4 complete)
* ImageIO (beta4 complete)
* Metal (beta4 complete)
* ModelIO (beta4 complete)
* OpenGLES (beta4 complete)
* Photos (beta4 complete)
* Security (beta4 complete)
* SpriteKit (beta4 complete)
* StoreKit (beta4 complete)
* UIKit (beta4 complete)
* VideoToolbox **new in 10.2** (enabled, beta4 complete)


### watchOS 3.2

The biggest change to watchOS is the support for SiriKit using the `Intents.framework`. This is the first use of application extensions inside watchOS and the tooling to support in Xamarin Studio is not included in the current 6.2 release. In the mean time please use the following [instructions](https://github.com/dalexsoto/XamarinSiriWatchExtension) to manually add the SiriKit extension project inside your watch application.


Current bindings status:

* AVFoundation (beta4 complete)
* CloudKit (beta4 complete)
* Contacts (beta4 complete)
* Foundation (beta4 complete)
* HomeKit (beta4 complete)
* ImageIO (beta4 complete)
* Intents **new in 3.2** (enabled, beta4 complete)
* PassKit (beta4 complete)
* Security (beta4 complete)
* SpriteKit (beta4 complete)
* WatchKit (beta4 complete)


### API diff

This is a live document so there's no static list to link to. However our [Jenkins bots](https://jenkins.mono-project.com/job/xamarin-macios-pr-builder/) produce this information for every commit that is being built. Pick one based on `xcode8.3` and look for the **API diff** link on the left column.

Breaking Changes
----------------

Xcode 8.3 beta 3 contains some **breaking changes** from Apple.

- Apple swapped the values of HomeKit's `HMCharacteristicValueContactState` enum. `None` => `Detected`; `Detected` => `None`.

If you used this enum then you might need to adapt your code.
Keep in mind that [constants](https://msdn.microsoft.com/en-us/library/sbbt4032.aspx#Anchor_0), including enum values, are converted to numeric literals at compile time. You might have to recompile existing assemblies using the incorrect values.