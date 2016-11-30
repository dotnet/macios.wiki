id:23e82b9c-09e5-428f-9aab-196687fb6ebd
title:Xamarin.iOS
version:10.2.99
releasedate:2016-11-04

<div class="note">
	<b>Xcode 8.2 Continuous Builds</b>
	This version of Xamarin.iOS is based on XI 10.2.1 (C8 SR1) and will be released when Xcode 8.2 final version becomes public.
</div>

Requirements
============

- The latest features and API requires Xcode 8.2 beta 1 and the bundled iOS, tvOS and watchOS SDKs;
- Apple Xcode 8.2 requires a Mac running OSX 10.11.5 (El Capitan) or newer;

What's New
==========

This release is built upon our [open sourced SDK](https://github.com/xamarin/xamarin-macios),
using the `xcode8.2` branch, and include some additional IDE integratin tools.

### iOS 10.2

Minor API additions were made to:

* AVFoundation [done, up to beta 2]
* CloudKit [done, up to beta 2]
* HomeKit [done, up to beta 2]
* Intents [done, up to beta 2]
* MediaPlayer [done, up to beta 2]
* Messages [done, up to beta 2]
* ModelIO [done, up to beta 2]
* PassKit [done, up to beta 2]
* Photos [done, up to beta 2]
* ReplayKit [done, up to beta 2]
* Security [done, up to beta 2]
* SpriteKit [done, up to beta 2]
* UIKit [done, up to beta 2]
* VideoSubscriberAccount [done, up to beta 2]
* WatchConnectivity [done, up to beta 2]
* WatchKit [done, up to beta 2]

### tvOS 10.1

Minor API additions were made to:

* AVFoundation [done, up to beta 2]
* AVKit [done, up to beta 2]
* CloudKit [done, up to beta 2]
* HomeKit [done, up to beta 2]
* MediaPlayer [done, up to beta 2]
* ModelIO [done, up to beta 2]
* Photos [done, up to beta 2]
* ReplayKit [done, up to beta 2]
* Security [done, up to beta 2]
* SpriteKit [done, up to beta 2]
* StoreKit [done, up to beta 2]
* UIKit [done, up to beta 2]
* VideoSubscriberAccount [done, up to beta 2]

### watchOS 3.1.1

There are no API changes in Xcode 8.2 beta 2 wrt watchOS 3.1.1.


### Bug Fixes

* [44874](https://bugzilla.xamarin.com/show_bug.cgi?id=44874) - [networkextension] Problems with NetworkExtension.NETunnelProviderManager
* [pr1158](https://github.com/xamarin/xamarin-macios/pull/1158) - [networkextension] Contributed fixes to NEPacketTunnelNetworkSettings and NEPacketTunnelProvider
* [pr1239](https://github.com/xamarin/xamarin-macios/pull/1158) - [opentk] Deprecated `glGetQueryObjectivEXT` symbol was removed from iOS


### API diff

This is a live document so there's no static list to link to. However our [Jenkins bots](https://jenkins.mono-project.com/job/xamarin-macios-pr-builder/) produce this information for every commit that is being built. Pick one based on `xcode8.2` and look for the **API diff** link on the left column.