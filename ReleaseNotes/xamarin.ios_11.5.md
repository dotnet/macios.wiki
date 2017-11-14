id:23e82b9c-09e5-428f-9aab-196687fb6ebd
title:Xamarin.iOS
version:11.5.1
releasedate:2017-11-13

<div class="note">
	<b>Xcode 9.2 Daily Builds</b>
	This version of Xamarin.iOS previews our support for Xcode 9.2.
</div>

Requirements
============

- The latest features and API requires Xcode 9.2 **beta 2** and the bundled iOS, tvOS and watchOS SDKs;
- Apple Xcode 9.2 **beta 2** requires a Mac running OSX 10.12 (Sierra) or newer;

What's New
==========

This release is built upon our [open sourced SDK](https://github.com/xamarin/xamarin-macios),
and is based on our upcoming [Xamarin.iOS 11.4](https://developer.xamarin.com/releases/ios/xamarin.ios_11/xamarin.ios_11.2/)
release (d15-5) based on Mono 5.4.

There were very few changes, split across most frameworks, in the SDKs. Bindings for the following frameworks have been updated for iOS 11.2, tvOS 11.2 and watchOS 4.2:
* AVFoundation
* AVKit
* Contacts
* CoreAnimation (QuartzCore)
* CoreBluetooth
* CoreML
* HealthKit
* HomeKit
* Intents
* LocalAuthentication
* MediaPlayer
* PassKit
* PDFKit
* ReplayKit
* SceneKit
* StoreKit
* UIKit
* WatchKit

### API diff

This is a live document so there's no static list to link to. However our [Jenkins bots](https://jenkins.mono-project.com/job/xamarin-macios-pr-builder/) produce this information for every commit that is being built. Pick a build based on `master` and look for the **API diff** link on the left column.