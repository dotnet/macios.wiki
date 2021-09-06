# Properties and item groups in project files

See also: [Project-file-properties-dotnet-migration](https://github.com/xamarin/xamarin-macios/wiki/Project-file-properties-dotnet-migration)

## Properties

### MtouchExtraArgs

Additional arguments to mtouch.

Applicable to iOS, tvOS, watchOS projects.

.NET: some arguments are still applicable, some are not.

### MtouchArch

The architecture(s) to build for.

Applicable to iOS, tvOS, watchOS projects.

.NET: N/A, uses RuntimeIdentifier instead.

### XamMacArch

The architecture(s) to build for.

Applicable to macOS projects.

.NET: N/A, uses RuntimeIdentifier instead.

### HttpClientHandler and MtouchHttpClientHandler

Selects which HttpClientHandler will be the default.

* MtouchHttpClientHandler: applicable to iOS, tvOS and watchOS projects.
* HttpClientHandler: applicable to macOS projects.

Different platforms have different valid values:

* iOS: "HttpClientHandler", "NSUrlSessionHandler" or "CFNetworkHandler"
* tvOS: "HttpClientHandler" or "NSUrlSessionHandler"
* watchOS: only "NSUrlSessionHandler"
* macOS: "HttpClientHandler" or "NSUrlSessionHandler"

.NET: N/A, use `UseNativeHttpHandler` to select which HttpClientHandler implementation to use.

### EnableSGenConc and MtouchEnableSGenConc

Enables the concurrent mode for the SGen garbage collector.

* iOS, tvOS, watchOS: historically used MtouchEnableSGenConc, but it's recommended to use EnableSGenConc.
* macOS: uses EnableSGenConc.

Applicable to all platforms.

Only applicable when using MonoVM (not when using CoreCLR).

.NET: the same

### ArchiveOnBuild

If an Xcode archive should be created at the end of the build.

Applicable to all platforms.

.NET: the same.

### EnableCodeSigning

If code signing is enabled.

Applicable only to macOS and Mac Catalyst apps (for other platforms we automatically determine if signing is required or not).

.NET: the same.

### EnablePackageSigning

If the .pkg that was created (if `CreatePackage` was enabled) should be signed.

Applicable only to macOS and Mac Catalyst projects.

.NET: the same

### BuildIpa

If a package (.ipa) should be created for the app bundle at the end of the build.

Applicable only to iOS and tvOS projects.

.NET: the same

### CreatePackage

If a package (.pkg) should be created for the app bundle at the end of the build.

Applicable only to macOS and Mac Catalyst projects.

.NET: the same

### CodeSigningKey

Specifies the code signing key to use.

Applicable only to macOS and Mac Catalyst apps, but it's recommended to use CodesignKey instead.

.NET: use CodesignKey instead

### CodesignKey

Specifies the code signing key to use.

Applicable to all platforms.

.NET: the same

### CodesignProvision

Specifies the provisioning profile to use when signing the app bundle.

Applicable to all platforms.

.NET: the same.

### CodesignEntitlements

The path to the entitlements file that specifies the entitlements the app requires.

Typically "Entitlements.plist"

Applicable to all platforms.

.NET: the same.

### CodesignExtraArgs

Extra arguments passed to the 'codesign' tool

Applicable to all platforms.

.NET: the same.

### PackageSigningKey

Specifies the code signing key to sign the package when creating .pkg for a macOS and Mac Catalyst project.

Applicable only to macOS and Mac Catalyst apps.

.NET: the same.

### PackagingExtraArgs

Specifies any extra arguments to pass to the 'productbuild' tool when creating .pkg for a macOS and Mac Catalyst project.

Applicable only to macOS and Mac Catalyst apps.

.NET: the same.

### ProductDefinition

Applicable only to macOS and Mac Catalyst apps.

.NET: the same.

### IpaPackagePath

Specifies the path to the resulting .ipa file when creating an IPA package (see [BuildIpa](#BuildIpa)).

Applicable only to iOS and tvOS projects.

.NET: the same

### IpaPackageName

Specifies the name of the resulting .ipa file (without the path) when creating
an IPA package (see [BuildIpa](#BuildIpa)). [IpaPackagePath](#IpaPackagePath)
will override this value.

Applicable only to iOS and tvOS projects.

.NET: the same

### IpaPackageDir

Specifies the directory of the resulting .ipa file  when creating an IPA
package (see [BuildIpa](#BuildIpa)). [IpaPackagePath](#IpaPackagePath) will
override this value.

Applicable only to iOS and tvOS projects.

.NET: the same

### PkgPackagePath

Specifies the path to the resulting .pkg file when creating a package (see [CreatePackage](#CreatePackage)).

Applicable only to macOS and Mac Catalyst apps.

.NET: the same.

### MtouchFloat32

Determines whether 32-bit float operations should be done using 64-bit floating point math.

Disabling this option can have a hefty performance cost, especially on mobile platforms, where double precision math is considerably slower than single precision math.

Note that .NET uses double precision internally, even for float, so enabling this option affects precision and, possibly, compatibility.

Applicable to all platforms (when doing AOT compilation).

.NET: the same.

### MtouchInterpreter

Enables the interpreter, and optionally takes a comma-separated list of
assemblies to interpret (if prefixed with a minus sign, the assembly will be
AOT-compiled instead). 'all' can be used to specify all assemblies. This
argument can be specified multiple times.

Example:

* `all`: interpret all the assemblies.
* `System`: AOT-compile all assemblies, except System.dll, which will be interpreted.
* `all,-System.Core`: interpret all assemblies, except System.Core.dll, which will be AOT-compiled.

Applicable to iOS, tvOS, watchOS and Mac Catalyst apps.

.NET: the same.

### SupportedOSPlatformVersion

Specifies the minimum OS version the app can run on.

Applicable to iOS, tvOS, watchOS and Mac Catalyst apps.

This is only applicable to .NET projects.

### iOSMinimumVersion

Specifies the minimum iOS version the app can run on.

Applicable to iOS; setting this value will set [SupportedOSPlatformVersion](#SupportedOSPlatformVersion) for iOS projects (only).

This is only applicable to .NET projects.

### tvOSMinimumVersion

Specifies the minimum tvOS version the app can run on.

Applicable to tvOS; setting this value will set [SupportedOSPlatformVersion](#SupportedOSPlatformVersion) for tvOS projects (only).

This is only applicable to .NET projects.

### macOSMinimumVersion

Specifies the minimum macOS version the app can run on.

Applicable to macOS; setting this value will set [SupportedOSPlatformVersion](#SupportedOSPlatformVersion) for macOS projects (only).

This is only applicable to .NET projects.

### MacCatalystMinimumVersion

Specifies the minimum Mac Catalyst (iOS) version the app can run on.

Applicable to Mac Catalyst; setting this value will set [SupportedOSPlatformVersion](#SupportedOSPlatformVersion) for Mac Catalyst projects (only).

This is only applicable to .NET projects.

### UseInterpreter

Enables the interpreter (for all assemblies).

This is equivalent to setting `MtouchInterpreter=all`.

Applicable to iOS, tvOS, watchOS and Mac Catalyst apps.

.NET: the same.

## Item Groups

### BundleResource

Files to be copied to the app bundle.

Applicable to all platforms.

.NET: the same

### Content

Resources (files) to be copied to the app bundle.

They will be placed in the the following directory inside the app bundle:

* /Resources: iOS, tvOS, watchOS
* /Contents/Resources: macOS, Mac Catalyst

It's possible to set the `Link` metadata to a path relative to the target
directory to change the location in the app bundle.

Example:

```xml
<ItemGroup>
	<Content Include="Readme.txt" Link="Documentation/Readme.txt" />
</ItemGroup>
```

would place the file in the following location:

* /Resources/Documentation/Readme.txt: iOS, tvOS, watchOS
* /Contents/Resources/Documentation/Readme.txt: macOS, Mac Catalyst

Applicable to all platforms.

.NET: the same

### LinkDescription

Additional xml files to the managed linker.

Applicable to all platforms.

.NET: the same

### PartialAppManifest

Additional partial app manifests that will be merged with the main app
manifest (Info.plist).

Any values in the partial app manifests will override values in the main app
manifest.

If the same value is specified in multiple partial app manifests, it's
undetermined which one will be the one used.

If the developer needs to execute a target to compute what to add to the `PartialAppManifest` item group, it's possible to make sure this target is executed before the `PartialAppManifest` items are procesed by adding it to the `CollectAppManifestsDependsOn` property:

```xml
<PropertyGroup>
	<CollectAppManifestsDependsOn>
		AddPartialAppManifests;
		$(CollectAppManifestsDependsOn);
	</CollectAppManifestsDependsOn>
</PropertyGroup>
<Target Name="AddPartialAppManifests">
	<ItemGroup>
		<PartialAppManifest Include="MyPartialAppManifest.plist" />
	</ItemGroup>
</Target>
```

Applicable to all platforms.

.NET: the same
