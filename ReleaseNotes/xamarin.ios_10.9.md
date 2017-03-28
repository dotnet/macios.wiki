id:23e82b9c-09e5-428f-9aab-196687fb6ebd
title:Xamarin.iOS
version:10.9.0
releasedate:2017-03-03

<div class="note">
	<b>Master Daily Builds</b>
	This version of Xamarin.iOS will ship as part of Xamarin **dev15.2** releases.
</div>

Requirements
============

- The latest features and API requires Xcode 8.2 and the bundled iOS, tvOS and watchOS SDKs;
- Apple Xcode 8.2 requires a Mac running OSX 10.11.5 (El Capitan) or newer;

What's New
==========

This release is built upon our [open sourced SDK](https://github.com/xamarin/xamarin-macios),
using the `master` branch, and include some additional IDE integration tools.

### Miscellaneous Enhancements

**Generator**

We've changed the generator to use IKVM instead of System.Reflection as the engine used to inspect IL. This means that we can remove several tricks we've had to do for the generator to work; the two main benefits are that the Xamarin.iOS package is now somewhat smaller, and that it's now possible to debug the generator itself using Xamarin Studio, which makes it much easier to work on the generator.

**API**

* [33504](https://bugzilla.xamarin.com/show_bug.cgi?id=33504) [uikit] Add == and != operators on UIEdgeInsets
* [33997](https://bugzilla.xamarin.com/show_bug.cgi?id=33997) [coregraphics] Add missing [Flags] on CGGradientDrawingOptions
* [43628](https://bugzilla.xamarin.com/show_bug.cgi?id=43628) [coregraphics] Add bindings for CGRect.Null and CGRect.Infinite

### API diff

This is a live document so there's no static list to link to. However our [Jenkins bots](https://jenkins.mono-project.com/job/xamarin-macios-pr-builder/) produce this information for every commit that is being built. Pick on based on `master` and look for the **API diff** link on the left column.

Breaking Changes
----------------

Due to change in underlying C# compiler the projects with manually removed System.dll assembly reference will have to re-add this reference back if any type from System.dll assembly is used in XI project.