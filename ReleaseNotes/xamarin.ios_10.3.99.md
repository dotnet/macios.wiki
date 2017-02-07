id:23e82b9c-09e5-428f-9aab-196687fb6ebd
title:Xamarin.iOS
version:10.3.99
releasedate:2017-02-03

<div class="note">
	<b>Xcode8.3 Daily Builds</b>
	This version of Xamarin.iOS will ship when Apple release the final version of Xcode 8.3.
	It is based on the current stable version of Xamarin.iOS (10.3.1).
</div>

Requirements
============

- The latest features and API requires Xcode 8.3 and the bundled iOS, tvOS and watchOS SDKs;
- Apple Xcode 8.3 requires a Mac running OSX 10.12.3 (Sierra) or newer;
- Custom Xamarin Studio, [6.1.5.3](https://bosstoragemirror.blob.core.windows.net/wrench/monodevelop-lion-cycle8-mlaunch-xcode83-fix-clone/77/776f2e6f2c16460204aa92f566caacf2da49259c/XamarinStudio-6.1.5.3.dmg) to deploy on devices.

What's New
==========

This release is built upon our [open sourced SDK](https://github.com/xamarin/xamarin-macios),
using the `xcode8.3` branch, and include some additional IDE integratin tools.

### iOS 10.3

Current bindings status:

* AVFoundation (not done)
* CFNetwork (beta1 complete)
* CallKit (beta1 complete)
* Contacts (beta1 complete)
* CoreVideo (beta1 complete)
* ExternalAccessory (not done)
* Foundation (beta1 complete)
* HomeKit (beta1 complete)
* Intents (not done)
* LocalAuthentication (beta1 complete)
* MediaPlayer (not done)
* Metal (not done)
* ModelIO (not done)
* OpenGLES (beta1 complete)
* PassKit (beta1 complete)
* Photos (beta1 complete)
* Security (not done)
* SpriteKit (not done)
* StoreKit (beta1 complete)
* UIKit (not done)
* VideoSubscriberAccount (beta1 complete)
* VideoToolbox **new in 10.2** (enabled, beta1 complete)
* WatchKit (beta1 complete)
* WebKit (beta1 complete)
* iAd (beta1 complete)

### tvOS 10.2

The biggest change to tvOS is the inclusion of the `VideoToolbox.framework`.

Current bindings status:

* AVFoundation (not done)
* CFNetwork (beta1 complete)
* CoreVideo (beta1 complete)
* ExternalAccessory (not done)
* HomeKit (beta1 complete)
* MediaPlayer (not done)
* Metal (not done)
* ModelIO (not done)
* OpenGLES (beta1 complete)
* Photos (beta1 complete)
* Security (not done)
* SpriteKit (not done)
* StoreKit (beta1 complete)
* UIKit (not done)
* VideoSubscriberAccount (beta1 complete)
* VideoToolbox **new in 10.2** (enabled, beta1 complete)


### watchOS 3.2

The biggest change to watchOS is the support for Siri extensions using the `Intents.framework`.

Current bindings status:

* AVFoundation (not done)
* ClockKit (not done)
* CloudKit (not done)
* Contacts (beta1 complete)
* Foundation (beta1 complete)
* HomeKit (not done)
* Intents **new in 3.2** (not enabled, not done)
* PassKit (not done)
* Security (not done)
* SpriteKit (not done)
* WatchConnectivity (not done)
* WatchKit (not done)


### API diff

This is a live document so there's no static list to link to. However our [Jenkins bots](https://jenkins.mono-project.com/job/xamarin-macios-pr-builder/) produce this information for every commit that is being built. Pick on based on `master` and look for the **API diff** link on the left column.