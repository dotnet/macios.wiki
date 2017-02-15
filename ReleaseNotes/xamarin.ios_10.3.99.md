id:23e82b9c-09e5-428f-9aab-196687fb6ebd
title:Xamarin.iOS
version:10.3.99
releasedate:2017-02-13

<div class="note">
	<b>Xcode8.3 Daily Builds</b>
	This version of Xamarin.iOS will ship when Apple release the final version of Xcode 8.3.
	It is based on the current stable version of Xamarin.iOS (10.3.1).
</div>

Requirements
============

- The latest features and API requires Xcode 8.3 and the bundled iOS, tvOS and watchOS SDKs;
- Apple Xcode 8.3 requires a Mac running OSX 10.12.3 (Sierra) or newer;
- Custom Xamarin Studio [6.1.5.3](https://bosstoragemirror.blob.core.windows.net/wrench/monodevelop-lion-cycle8-mlaunch-xcode83-fix-clone/77/776f2e6f2c16460204aa92f566caacf2da49259c/XamarinStudio-6.1.5.3.dmg) needed to deploy applications on devices.

What's New
==========

This release is built upon our [open sourced SDK](https://github.com/xamarin/xamarin-macios),
using the `xcode8.3` branch, and include some additional IDE integration tools.

### iOS 10.3

Current bindings status:

* AudioToolbox (beta2 complete)
* AVFoundation (not done)
* CallKit (beta2 complete)
* CFNetwork (beta2 complete)
* Contacts (beta2 complete)
* CoreVideo (beta2 complete)
* Foundation (beta2 complete)
* HomeKit (beta2 complete)
* iAd (beta2 complete)
* Intents (beta2 complete)
* LocalAuthentication (beta2 complete)
* MediaPlayer (beta2 complete)
* Metal (beta2 complete)
* ModelIO (beta2 complete)
* OpenGLES (beta2 complete)
* PassKit (beta2 complete)
* Photos (beta2 complete)
* Security (beta2 complete)
* SpriteKit (beta2 complete)
* StoreKit (beta2 complete)
* UIKit (beta2 complete)
* VideoToolbox (beta2 complete)
* WatchKit (beta2 complete)
* WebKit (beta2 complete)

### tvOS 10.2

The biggest change to tvOS is the inclusion of the `VideoToolbox.framework`.

Current bindings status:

* AudioToolbox (beta2 complete)
* AVFoundation (not done)
* CFNetwork (beta2 complete)
* CoreVideo (beta2 complete)
* Foundation (beta2 complete)
* HomeKit (beta2 complete)
* Metal (beta2 complete)
* ModelIO (beta2 complete)
* OpenGLES (beta2 complete)
* Photos (beta2 complete)
* Security (beta2 complete)
* SpriteKit (not done)
* StoreKit (beta2 complete)
* UIKit (beta2 complete)
* VideoToolbox **new in 10.2** (enabled, beta2 complete)


### watchOS 3.2

The biggest change to watchOS is the support for SiriKit using the `Intents.framework`. This is the first use of application extensions inside watchOS.

Current bindings status:

* AVFoundation (not done)
* CloudKit (beta2 complete)
* Contacts (beta2 complete)
* Foundation (beta2 complete)
* HomeKit (beta2 complete)
* Intents **new in 3.2** (not enabled, beta2 complete)
* PassKit (beta2 complete)
* Security (beta2 complete)
* SpriteKit (not done)
* WatchKit (beta2 complete)


### API diff

This is a live document so there's no static list to link to. However our [Jenkins bots](https://jenkins.mono-project.com/job/xamarin-macios-pr-builder/) produce this information for every commit that is being built. Pick one based on `xcode8.3` and look for the **API diff** link on the left column.