The **xamarin-macios** wiki is where we keep our documents (release notes, Xcode diff, etc) about **Xamarin.iOS & Xamarin.Mac**.

### Contributing

You already reached our wiki! So you might already know that Xamarin's SDK are open sourced and that you can contribute to them. Some useful resources to help you are:

* our **mailing list**: you can [subscribe](http://lists.dot.net/mailman/listinfo/macios-devel) or read the [archives](http://lists.dot.net/pipermail/macios-devel/);
* our [gitter channel](https://gitter.im/xamarin/xamarin-macios)

Those resources are exclusively available to help you contributing to the Xamarin.iOS/Mac SDKs.


### Release Notes

Here we keep the initial drafts for release notes based on our main work (on master) or in special branches, e.g. `xcode8` tracked the API and tooling changes to support iOS 10, tvOS 10, watchOS 3 and macOS 10.12.

* [Xamarin.iOS 10.3.99 (xcode8.3)](https://github.com/xamarin/xamarin-macios/wiki/xamarin.ios_10.3.99)

* [Xamarin.iOS 10.5 (master)](https://github.com/xamarin/xamarin-macios/wiki/xamarin.ios_10.5)

* [Xamarin.Mac 3.1 (master)](https://github.com/xamarin/xamarin-macios/wiki/xamarin.mac_3.1)

Found a typo ? an undocumented new feature ? or a missing bug fix reference ? just create a PR and we'll merge it after review.

Release notes for published versions (alpha / beta or stable channels) can be found on our web site:

* [Xamarin.iOS Release Notes](https://developer.xamarin.com/releases/ios/)
* [Xamarin.Mac Release Notes](https://developer.xamarin.com/releases/mac/)


### Continuous Builds

You can now download Xamarin.iOS and Xamarin.Mac packages directly from our build bots. They are provided **as-is** and **no** QA or other validations were done on those builds (e.g. builds that failed internal tests are also published)

* [master](https://jenkins.mono-project.com/view/Xamarin.MaciOS/job/xamarin-macios-builds-master/) : our latest bits (that will eventually become our next release);
* [cycle9](https://jenkins.mono-project.com/view/Xamarin.MaciOS/job/xamarin-macios-builds-cycle9/) : our work in progress release;
* [xcode8.3](https://jenkins.mono-project.com/view/Xamarin.MaciOS/job/xamarin-macios-builds-xcode8.3/) : our upcoming release supporting Xcode 8.3 SDK;


### Bindings

When a new version of Xcode comes out, we run a **diff tool** to see the changes. The results then becomes *wiki pages* and these are the documents we use to add or update our bindings. As changes can be pretty massive, we need to **split the work** between Xamarin.iOS team members, and now, our lovely contributors.

* We are currently binding API added in [Xcode 8.3](https://github.com/xamarin/xamarin-macios/wiki/xcode8.3-bindings-status) in the `[xcode8.3](https://github.com/xamarin/xamarin-macios/tree/xcode8.3)` branch;
