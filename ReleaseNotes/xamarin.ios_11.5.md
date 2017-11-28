# Xamarin.iOS 11.5
Last Update: 11/28/2017

[System Requirements](https://developer.xamarin.com/guides/cross-platform/getting_started/requirements/) | [What's New](#whats-new-in-this-release) | [Known Issues](#known-issues) | [Blogs](https://blog.xamarin.com/tag/ios/) | [Open Source](#open-source)

### Installing

<!--- !!!: For wiki -->

For daily builds install a package from our [public jenkins](https://jenkins.mono-project.com/view/Xamarin.MaciOS/job/xamarin-macios-builds-xcode9.2/) bots.

<!--- !!!: For website

{if stable}

* Visual Studio 2017 – [Visual Studio Installer](https://docs.microsoft.com/visualstudio/install/update-visual-studio)
* Visual Studio 2017 for Mac – [Stable updater channel](https://docs.microsoft.com/visualstudio/mac/update)
* Visual Studio 2015 Tools for Xamarin – [Stable updater channel](https://developer.xamarin.com/recipes/cross-platform/ide/change_updates_channel/#visualstudio)

{if preview}

* Visual Studio 2017 version 15.5 Preview – Visual Studio Preview Installer
* Visual Studio 2017 for Mac – Beta updater channel
* Visual Studio 2015 Tools for Xamarin – Beta updater channel

-->

#### Requirements

* The latest features and API requires Xcode 9.2 **beta 2** and the bundled iOS, tvOS and watchOS SDKs;
* Apple Xcode 9.2 **beta 2** requires a Mac running OSX 10.12.6 (Sierra) or newer;

### Feedback

Your feedback is important to us. If there are any problems with this release, check the [Xamarin.iOS Forums](https://forums.xamarin.com/categories/ios) and [Xamarin Bugzilla Tracker](https://bugzilla.xamarin.com/query.cgi) for existing issues. If you do not find any matching issue, please feel free to [start a new discussion](https://forums.xamarin.com/post/discussion/ios) and [report an issue](https://bugzilla.xamarin.com/enter_bug.cgi?product=iOS).

### Release History

This release of Xamarin.iOS will follow shortly after the official release of Xcode 9.2 by Apple.

<!--- !!!: For website
* {Month} {Day}, {Year} - {Product Name} {version} 
* -->

Xamarin.iOS support for new Xcode releases is always done on top of our current (or soon to be) **stable** release.

You can learn more about how we ship our releases in the [Visual Studio 2017 Release Rhythm](https://www.visualstudio.com/en-us/productinfo/vs2017-release-rhythm) document.

<!--- !!!: For website
## {Month} {Day}, {Year} - {Product Name} {version}
{if stable}
> This version is included in the Visual Studio 2017 version {version} release.
//Example: This version is included in the Visual Studio 2017 version 15.4 release.
//Service Releases should be depicted as {version.sr}
//Example: This version is included in the Visual Studio 2017 version 15.4.2 release.

{if preview}
> This version is included in the Visual Studio 2017 version {version + Preview (N)} release.
//Example: This version is included in the Visual Studio 2017 version 15.5 Preview 2 release.

### Issues Fixed
* [{Bugzilla Number}:](https://bugzilla.xamarin.com/) {Title of the bug}
* [{DevCom Title}](https://developercommunity.visualstudio.com/)

### Breaking Changes
* [{Bugzilla Number}:](https://bugzilla.xamarin.com/) {Title of the bug}
* [{DevCom Title}](https://developercommunity.visualstudio.com/)

-->

### Integrated Mono Features/Fixes

Xamarin.iOS uses a customized runtime and base class librairies (BCL) from [Mono 5.4](https://github.com/mono/mono/commits/d15-5-2017-06) ([950ea65c3ba](https://github.com/mono/mono/commit/950ea65c3ba571cd139dc34b48d7101a2e894993)).

Additional information can be found in Mono [release notes](http://www.mono-project.com/docs/about-mono/releases/5.4.0/).

## What's New in this Release

This release is built upon our [open sourced SDK](#open-source) and is based on our upcoming [Xamarin.iOS 11.4](https://developer.xamarin.com/releases/ios/xamarin.ios_11/xamarin.ios_11.4/)
release (d15-5).

* [Support for Xcode 9.2](#support-for-xcode-92)
* [New API for iOS 11.2, tvOS 11.2 and watchOS 4.2](#new-api-for-ios-112-tvos-112-and-watchos-42)
* [New API for iOS 11, tvOS 11 and watchOS 4](#new-api-for-ios-11-tvos-11-and-watchos-4)

### Support for Xcode 9.2

Our tooling (e.g. simulator and device support) was updated to ensure compatibility with the latest libraries.

Additional information can be found in Xcode [release notes](https://developer.apple.com/go/?id=xcode-9.2-beta-rn).

### New API for iOS 11.2, tvOS 11.2 and watchOS 4.2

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
* StoreKit, adding **Introductory Pricing for Auto-Renewable Subscriptions**
* UIKit
* WatchKit

Additional information can be found in [iOS](https://developer.apple.com/go/?id=ios-11.2-sdk-rn), [tvOS](https://developer.apple.com/go/?id=tvos-11.2-sdk-rn) and [watchOS](https://developer.apple.com/go/?id=watchos-4.2-sdk-rn) release notes.


### New API for iOS 11, tvOS 11 and watchOS 4

Additional API from Xcode 9 are also included in this release, in particular:

* CoreImage filters
	* CIAreaMinMaxRed
	* CIAttributedTextImageGenerator
	* CIBarcodeGenerator
	* CIBicubicScaleTransform
	* CIBlendWithBlueMask
	* CIBlendWithRedMask
	* CIBokehBlur
	* CIColorCubesMixedWithMask
	* CIColorCurves
	* CIDepthBlurEffect
	* CIDepthToDisparity
	* CIDisparityToDepth
	* CIEdgePreserveUpsampleFilter
	* CILabDeltaE
	* CIMorphologyGradient
	* CIMorphologyMaximum
	* CIMorphologyMinimum
	* CITextImageGenerator
* Bindings for Security.framework
* Bindings for MetalPerformanceShaders.framework

## Known Issues

### Using an older Xcode version

Using an older Xcode version (than the one mentioned in the above [requirements](#Requirements)) is often possible, but some features may not be available. Also some limitations might requires workarounds, e.g.:

* The static registrar requires Xcode headers files to build applications, leading to [`MT0091`](https://developer.xamarin.com/guides/ios/troubleshooting/mtouch-errors/#MT0091) or [`MT4109`](https://developer.xamarin.com/guides/ios/troubleshooting/mtouch-errors/#MT4109) errors if API are missing. In most cases enabling the managed linker will help (by removing the API).
* Bitcode builds (for tvOS and watchOS) can fail submission to the App Store unless an Xcode 9.0+ toolchain is used.


## API Diff

This is a live document so there's no static list to link to. However our [Jenkins bots](https://jenkins.mono-project.com/job/xamarin-macios-pr-builder/) produce this information for every commit that is being built. Pick a build based on `xcode9.2` and look for the **API diff** link on the left column.

## Open Source

Xamarin.iOS is based on the following open-source repositories:
* [xamarin-macios](https://github.com/xamarin/xamarin-macios/tree/xcode9.2) branch `xcode9.2`
* [mono](https://github.com/mono/mono/commits/d15-5-2017-06) branch `d15-5-2017-06`

