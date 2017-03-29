id:23e82b9c-09e5-428f-9aab-196687fb6ebd
title:Xamarin.iOS
version:10.9.0
releasedate:2017-03-29

<div class="note">
	<b>Master Daily Builds</b>
	This version of Xamarin.iOS will ship as part of Xamarin **dev15.2** releases.
</div>

Requirements
============

- The latest features and API requires Xcode 8.3 and the bundled iOS, tvOS and watchOS SDKs;
- Apple Xcode 8.3 requires a Mac running OSX 10.12 (Sierra) or newer;

What's New
==========

This release is built upon our [open sourced SDK](https://github.com/xamarin/xamarin-macios),
using the `master` branch, and include some additional IDE integration tools.

### Xamarin Analysis

We added a new rule to our project analysis tool which ensures that the supported architecture for `release | device` is 64 bit compatible (includes ARM64). This is important as Apple does not accept 32 bits only iOS apps in the AppStore.

*As a reminder you can run the Xamarin Analysis rules from Xamarin Studio's menu bar by selecting Project > Run Code Analysis.*

Breaking Changes
----------------

The new version of Mono (shipping in sync) changed it's C# compiler to use Roslyn, providing all C# 7 features on macOS. Projects that manually removed the `System.dll` assembly reference will have to add it back if any type from it was used inside the project.


### Binding Generator

The generator now uses `IKVM.Reflection` instead of `System.Reflection` as its introspection engine. This allowed us to remove several tricks required to have the generator work on several platforms. This is largely an invisible change for most developers, unless you notice the smaller tool size, since the generated code remains identical. The main benefit is that it is now possible to debug the generator using Xamarin Studio, which makes it much easier to work and contribute on.

Other generator improvements are:

* The command-line tools (`btouch`, `btv`, `bwatch` and `bmac`) now support `nowarn` and `warnaserror` arguments;
* `[Async]` methods inside `[Protocol]` are turned into extension methods, so the interface does not include them (it must match the protocol), but the nice async version remains available to developers;
* `[Async]` members from internal `BaseWrapper`-derived types are now longer generated, since they are not reachable;
* [53076](https://bugzilla.xamarin.com/show_bug.cgi?id=53076) Remove `[Async]` members from `[Model]` types, they are not part of the protocol - but the extensions methods (mentioned earlier) are available to file the gap;
* [42742](https://bugzilla.xamarin.com/show_bug.cgi?id=42742) The `[Advice]` attributes are now copied into the generated code - making available for the IDE to suggest better alternatives;
* [52570](https://bugzilla.xamarin.com/show_bug.cgi?id=52570) A warning is reported when a `[Static]` method is used inside a `[Category]` - since they are extension methods (already `static`) the resulting API is hard to use;
* [42855](https://bugzilla.xamarin.com/show_bug.cgi?id=42855) A warning is reported when a `[Protocol]`-decorated type has a `[BaseType]` but no `[Model]` - the interface for the protocol cannot inherit from a concrete type (like the `[Model]` would);
   
   
### Miscellaneous Enhancements

**API**

* [33504](https://bugzilla.xamarin.com/show_bug.cgi?id=33504) [uikit] Add `==` and `!=` operators on `UIEdgeInsets`
* [33997](https://bugzilla.xamarin.com/show_bug.cgi?id=33997) [coregraphics] Add missing `[Flags]` on `CGGradientDrawingOptions`
* [43628](https://bugzilla.xamarin.com/show_bug.cgi?id=43628) [coregraphics] Add bindings for `CGRect.Null` and `CGRect.Infinite`
* Several new `*Async` methods were added across all framework and platforms (see API diff);


### API diff

This is a live document so there's no static list to link to. However our [Jenkins bots](https://jenkins.mono-project.com/job/xamarin-macios-pr-builder/) produce this information for every commit that is being built. Pick on based on `master` and look for the **API diff** link on the left column.