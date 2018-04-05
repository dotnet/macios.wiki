# Xamarin.iOS 11.9.2 
Last Update: 4/3/2018

[Getting Started](https://developer.xamarin.com/guides/ios/getting_started/) | [What's New](#whats-new-in-this-release) | [Known Issues](#known-issues) | [Blogs](#release-blog) | [Feedback](#feedback) | [Open Source](#open-source)

This version of Xamarin.iOS corresponds to our **xcode9.4** (`xcode9.4`) milestone. This is presently based on our stable `d15-6` milestone, i.e. Xamarin.iOS 11.9.x.

### Requirements

* The latest features and API requires Xcode 9.4 beta 1 and the bundled iOS, tvOS and watchOS SDKs;
* Apple Xcode 9.4 requires a Mac running OSX 10.13.2 (High Sierra) or newer;

## What's New in this Release

* [Support for Xcode 9.4](#support-for-xcode-94)
* [New API](#New-API)

### Support for Xcode 9.4

The SDK tooling has been updated to

* Support the new OS from simulators: iOS 11.4 and tvOS 11.4;
* Support launching to devices;

### New API

Adds bindings for ClassKit framework.

## Notable Changes

### Release History

You can learn more about how we ship our releases in the [Visual Studio 2017 Release Rhythm](https://www.visualstudio.com/en-us/productinfo/vs2017-release-rhythm) document.

## Known Issues

### Using an older Xcode version

Using an older Xcode version (than the one mentioned in the above [requirements](#requirements)) is often possible, but some features may not be available. Also, some limitations might require workarounds, e.g.:

* The static registrar requires Xcode headers files to build applications, leading to [`MT0091`](https://developer.xamarin.com/guides/ios/troubleshooting/mtouch-errors/#MT0091) or [`MT4109`](https://developer.xamarin.com/guides/ios/troubleshooting/mtouch-errors/#MT4109) errors if API are missing. In most cases enabling the managed linker will help (by removing the API).
* Bitcode builds (for tvOS and watchOS) can fail submission to the App Store unless an Xcode 9.0+ toolchain is used.

## API Diff

This is a live document so there's no static list to link to. However our [Jenkins bots](https://jenkins.mono-project.com/job/xamarin-macios-pr-builder/) produce this information for every commit that is being built. Pick a build based on `master` and look for the **API diff** link on the left column.

## Feedback

Your feedback is important to us. If there are any problems with this release, check the [Xamarin.iOS Forums](https://forums.xamarin.com/categories/) and [Xamarin Mac/iOS Github Repository](https://github.com/xamarin/xamarin-macios/issues) for existing issues. If you do not find any matching issue, please feel free to [start a new discussion](https://forums.xamarin.com/post/discussion/ios) and [report an issue](https://github.com/xamarin/xamarin-macios/issues/new).

## Open Source

Xamarin.iOS is based on the following open-source repositories:

* [xamarin-macios](https://github.com/xamarin/xamarin-macios) branch `xcode9.4`
* [mono](https://github.com/mono/mono/tree/d15-5-2017-06) branch `d15-5-2017-06`

### Continuous Builds 

All of our builds are also available for [download on Jenkins](https://jenkins.mono-project.com/view/Xamarin.MaciOS/job/xamarin-macios-builds-xcode9.4/). Note: these builds come from our build bots and receive **no** QA testing. Verified builds are periodically made available.

Our [Jenkins bots](https://jenkins.mono-project.com/job/xamarin-macios-pr-builder/) produce the **API diff** for every commit that is being built.

You can track the latest status of our API work from our [wiki](https://github.com/xamarin/xamarin-macios/wiki/xcode9.4-Bindings-Status).