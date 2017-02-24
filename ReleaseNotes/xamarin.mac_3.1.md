id:
title:Xamarin.Mac
version:3.1.0
releasedate:2016-11-01

<div class="note">
	<b>Cycle 10 Daily Builds</b>
	This version of Xamarin.Mac will ship as part of Xamarin ** dev15.1** releases.
	Some fixes might be backported into `cycle9` and released long before other parts of `master` becomes public.
</div>

<div class="note">
	<b>Mono TLS Removal:</b>
	This version of Xamarin.Mac does <b>not</b> ship with the old Mono (managed) SSL/TLS provider, which
	only supported the SSLv3 and TLSv1 standards. TLS support (up to version 1.2) is provided by the 
	newer AppleTLS provider (already the default since XM 2.4 / C7).
</div>


Requirements
============

- The latest features and API requires Xcode 8.1 and the bundled macOS SDKs;
- Apple Xcode 8.1 requires a Mac running OSX 10.11.5 (El Capitan) or newer;

What's New
==========

- Default settings for release configuration have been updated to better defaults.
   - The registrar has been set to static to improve application launch times. See [this documentation](https://developer.xamarin.com/guides/ios/advanced_topics/registrar/) for more details. This can be changed back by adding --registrar:dynamic to your Mac Build -> Additional MMP Arguments
   - Attaching to crashing application with lldb is now disabled by default under release. It often causes prompts to install Xcode components on users machines that can be confusing. his can be changed back by adding --disable-lldb-attach=false to your Mac Build -> Additional MMP Arguments

This release is built upon our [open sourced SDK](https://github.com/xamarin/xamarin-macios),
using the `master` branch, and include some additional IDE integratin tools.

### macOS 10.12.2

Minor API additions were made to:

* AVFoundation [not yet available]
* AppKit [done, up to beta 1]
* CloudKit [not yet available]
* IOKit [not yet available]
* ImageCaptureCore [not yet available]
* Intents [not yet available]
* Kernel [not yet available]
* MediaPlayer [done, up to beta 1]
* ModelIO [done, up to beta 1]
* Security [not yet available]
* SpriteKit [done, up to beta 1]

### mmp warnings

We've added support for treating mmp warnings as errors, as well as ignoring mmp warnings.

This support is modeled after the same feature in the C# compiler, and can be
configured by passing the following options as an additional mmp argument
in the project's Mac Build options:

* `--nowarn` will disable all warnings.
* `--nowarn:2013,2014` will disable the warnings MM2013 and MM2014.
* `--warnaserror` will report all warnings as errors.
* `--warnaserror:2013,2014` will make the warnings MM2013 and MM2014 show up as errors.

### API diff

This is a live document so there's no static list to link to. However our [Jenkins bots](https://jenkins.mono-project.com/job/xamarin-macios-pr-builder/) produce this information for every commit that is being built. Pick on based on `master` and look for the **API diff** link on the left column.