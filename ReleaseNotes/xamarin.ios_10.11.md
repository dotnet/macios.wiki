id:23e82b9c-09e5-428f-9aab-196687fb6ebd
title:Xamarin.iOS
version:10.11.0
releasedate:2017-05-10

<div class="note">
	<b>Master Daily Builds</b>
	This version of Xamarin.iOS will ship as part of Xamarin **dev15.3** releases.
</div>

Requirements
============

- The latest features and API requires Xcode 8.3 and the bundled iOS, tvOS and watchOS SDKs;
- Apple Xcode 8.3 requires a Mac running OSX 10.12 (Sierra) or newer;

What's New
==========

This release is built upon our [open sourced SDK](https://github.com/xamarin/xamarin-macios),
using the `master` branch, and is based on Mono 5.0.

### Mono Embeddinator-4000 support

Our tooling has been updated to allow the creation of standalone frameworks when used in conjunction with the new [Embeddinator-4000](https://mono.github.io/Embeddinator-4000/) tool. This means you can now use Xamarin.iOS to create native frameworks reusable from Objective-C applications, even your managed subclasses of `NSObject` will be available.

### Xamarin Analysis

We added a new rule to our project analysis tool which recommends the use of the float 32 option on device. Not using it leads to hefty performance cost, specially on mobile, where double precision math is measurably slower.  
_Note that .NET uses double precision internally, even for float, so enabling this option affects precision and, possibly, compatibility._

*As a reminder you can run the Xamarin Analysis rules from Xamarin Studio's menu bar by selecting Project > Run Code Analysis.*

### Symbolication of the Mono runtime

We're now shipping debug symbols (dSYM) for the Mono runtime when it's used for incremental builds (libmonosgen-2.0.dylib). This means that crash reports for apps built using incremental builds will symbolicate better.

### API diff

This is a live document so there's no static list to link to. However our [Jenkins bots](https://jenkins.mono-project.com/job/xamarin-macios-pr-builder/) produce this information for every commit that is being built. Pick a build based on `master` and look for the **API diff** link on the left column.