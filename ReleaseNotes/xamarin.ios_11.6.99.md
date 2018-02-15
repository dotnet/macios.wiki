# Xamarin.iOS 11.6.99
Last Update: 2/14/2018

[System Requirements](https://developer.xamarin.com/guides/cross-platform/getting_started/requirements/) | [What's New](#whats-new-in-this-release) | [Known Issues](#known-issues) | [Blogs](https://blog.xamarin.com/tag/ios/) | [Open Source](#open-source)

### Installing

* Visual Studio 2017 version 15.5 – Visual Studio Installer
* Visual Studio 2017 for Mac – Stable updater channel
* Visual Studio 2015 Tools for Xamarin – Stable updater channel

#### Requirements

* The latest features and API requires Xcode 9.3 beta 2 and the bundled iOS, tvOS and watchOS SDKs;
* Apple Xcode 9.3 requires a Mac running OSX 10.13.2 (High Sierra) or newer;

### Feedback

Your feedback is important to us. If there are any problems with this release, check the [Xamarin.iOS Forums](https://forums.xamarin.com/categories/ios) and [Xamarin Mac/iOS Github Repository](https://github.com/xamarin/xamarin-macios/issues) for existing issues. If you do not find any matching issue, please feel free to [start a new discussion](https://forums.xamarin.com/post/discussion/ios) and [report an issue](https://github.com/xamarin/xamarin-macios/issues/new).

### Release History

This version Xamarin.iOS correspond to our **xcode9.3** (`xcode9.3`) milestone. This is presently based on our stable `d15-5` milestone, i.e. Xamarin.iOS 11.6.x.

* February 15, 2018 - Xamarin.iOS 11.6.99.33

You can learn more about how we ship our releases in the [Visual Studio 2017 Release Rhythm](https://www.visualstudio.com/en-us/productinfo/vs2017-release-rhythm) document.


## February 15, 2018 - Xamarin.iOS 11.6.99.33

This version is available as a *web preview*. It will work correctly with the current stable Visual Studio for Mac (7.3) and Visual Studio 2017 (15.5) on Windows.

## What's New in this Release

* [Support for Xcode 9.3](#Support for Xcode 9.3)
* [Additional API](#Additional API)

### Support for Xcode 9.3

The SDK tooling has been updated to

* Support the new OS from simulators: iOS 11.3, tvOS 11.3 and watchOS 4.3;
* Support launching to devices;

### Additional API

There were very few changes in the SDK. Beta 2 introduced **BusinessChat** for iOS (and macOS) and this will be included in a future preview.

Other changes can be seen in the [API diff](#API Diff) section of this document.

## Known Issues

### Using an older Xcode version

Using an older Xcode version (than the one mentioned in the above [requirements](#Requirements)) is often possible, but some features may not be available. Also some limitations might requires workarounds, e.g.:

* The static registrar requires Xcode headers files to build applications, leading to [`MT0091`](https://developer.xamarin.com/guides/ios/troubleshooting/mtouch-errors/#MT0091) or [`MT4109`](https://developer.xamarin.com/guides/ios/troubleshooting/mtouch-errors/#MT4109) errors if API are missing. In most cases enabling the managed linker will help (by removing the API).
* Bitcode builds (for tvOS and watchOS) can fail submission to the App Store unless an Xcode 9.0+ toolchain is used.


## API Diff

The following documents contains a complete list of the API changes since our (11.6) stable release:

* [iOS](/releases/ios/api_changes/ios_11.6.1_to_11.6.99)
* [tvOS](/releases/ios/api_changes/tvos_11.6.1_to_11.6.99)
* [watchOS](/releases/ios/api_changes/watchos_11.6.1_to_11.6.99)

## Open Source

Xamarin.iOS is based on the following open-source repositories:

* [xamarin-macios](https://github.com/xamarin/xamarin-macios) branch `xcode9.3`
* [mono](https://github.com/mono/mono/tree/2017-10) branch `d15-5-2017-06`
