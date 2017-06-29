id:23e82b9c-09e5-428f-9aab-196687fb6ebd
title:Xamarin.iOS
version:10.99.0
releasedate:2017-07-26

<div class="note">
	<b>Xcode9 Daily Builds</b>
	This version of Xamarin.iOS will ship as part of Xamarin **xcode9** releases.
</div>

Requirements
============

- The latest features and API requires Xcode 9.0 beta 2 and the bundled iOS, tvOS and watchOS SDKs;
- Apple Xcode 9.0 requires a Mac running OSX 10.12 (Sierra) or newer;

What's New
==========

This release is built upon our [open sourced SDK](https://github.com/xamarin/xamarin-macios),
using the `xcode9` branch, and is based on our upcoming [Xamarin.iOS 10.12 release](https://developer.xamarin.com/releases/ios/xamarin.ios_10/xamarin.ios_10.12/).

### iOS 11

The following new frameworks were added in iOS 11:

* ARKit.framework (Augmented Reality)
* CoreML.framework (Machine Learning)
* CoreNFC.framework (Near Field Communication)
* DeviceCheck.framework
* FileProvider.framework
* FileProviderUI.framework
* IdentityLookup.framework
* IOSurface.framework
* PDFKit.framework (new in iOS, exists in macOS)
* Vision.framework

Most other frameworks were also updated.

### tvOS 11

The following new frameworks were added in tvOS 11:

* CoreML.framework (Machine Learning)
* DeviceCheck.framework
* IOSurface.framework
* Vision.framework

Most other frameworks were also updated.

### watchOS 4

The following new frameworks were added in watchOS 4:

* CoreBluetooth.framework (new on watchOS)
* CoreML.framework (Machine Learning)
* Vision.framework

Most other frameworks were also updated.


### Xamarin.iOS 10.99.x (continuous builds)

All of our builds are also available for [download](https://jenkins.mono-project.com/view/Xamarin.MaciOS/job/xamarin-macios-builds-xcode9/) directly. A bit of warning, they come from our build bots and receice **no** QA. Verified builds will be made available as web preview duing summer.

You can track the latest status of our API work on the [wiki](https://github.com/xamarin/xamarin-macios/wiki/xcode9-Bindings-Status).


### Xamarin.iOS 10.99.0

This first preview includes the new API for the following platforms/frameworks:

### iOS 11

* Accounts _updated to beta 2_
* ARKit **new** _updated to beta 2_
* AVKit _updated to beta 2_
* CallKit _updated to beta 2_
* Contacts _updated to beta 2_
* CoreAudioKit _updated to beta 2_
* CoreData _updated to beta 2_
* CoreLocation _updated to beta 2_
* CoreMotion _updated to beta 2_
* CoreNFC _updated to beta 2_
* CoreTelephony _updated to beta 2_
* Social _updated to beta 2_
* PushKit _updated to beta 2_
* UserNotifications _updated to beta 2_
* WKWebKit _updated to beta 2_

### tvOS 11

* AVKit _updated to beta 2_
* CoreData _updated to beta 2_
* CoreLocation _updated to beta 2_
* TBMLKit _updated to beta 2_
* TVServices _updated to beta 2_

### watchOS 4

* ClockKit _updated to beta 2_
* Contacts _updated to beta 2_
* CoreData _updated to beta 2_
* CoreLocation _updated to beta 2_
* CoreMotion _updated to beta 2_
* CoreNFC _updated to beta 2_


#### API diff

This is a live document so there's no static list to link to. However our [Jenkins bots](https://jenkins.mono-project.com/job/xamarin-macios-pr-builder/) produce this information for every commit that is being built. Pick a build based on `xcode9` and look for the **API diff** link on the left column.
