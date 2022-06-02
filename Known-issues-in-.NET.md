This document lists known issues in the SDKs.

## Specifying both -f ... and -r ... to 'dotnet build' fails to restore if multiple frameworks are present in the project file

This will manifest as a build error like this:

    error : The RuntimeIdentifier 'ios-arm64' is invalid.

The cause is that by passing `-r <runtime identifier>` to 'dotnet build' that runtime identifier is used for all target frameworks in the project file when the project is restored, while it's only a valid runtime identifier for one of the target frameworks.

Potential workaround is to restore manually, and build without restoring:

```shell
$ dotnet restore
$ dotnet build --no-restore -f net6.0-ios -r ios-arm64
$ dotnet build --no-restore -f net6.0-maccatalyst -r maccatalyst-arm64
```

This happens with `dotnet publish` as well.

This will be fixed in a future version of NuGet.

Ref: https://github.com/dotnet/sdk/issues/21877.  
Ref: https://github.com/NuGet/Home/issues/11653.  

## Thread.CurrentThread.CurrentCulture is invariant and does not follow the device culture

The `CurrentCulture` and `CurrentUICulture` properties of `Thread.CurrentThread` will always be initialized to the invariant culture, and not the culture configured for the device or machine.

Workaround: set these properties in the managed `Main` method, and when a thread is created.

```cs
using System.Globalization;
using System.Threading;
static void Main ()
{
    Thread.CurrentThread.CurrentCulture = new CultureInfo ("es-ES");
    Thread.CurrentThread.CurrentUICulture = Thread.CurrentThread.CurrentCulture;
    ...
}
```

This will be fixed in a future update of the .NET runtime (probably 6.0.400).

Ref: https://github.com/xamarin/xamarin-macios/issues/14740.  
Ref: https://github.com/dotnet/runtime/issues/68321.  

## DateTimeOffset.Local is always UTC on iOS and tvOS devices

The `DateTimeOffset.Local` (and `TimeZone.CurrentTimeZone`) are always UTC, not the local time zone, when executing on an iOS or tvOS device.

Workaround: set the `TZ` environment variable to the local time zone.

```cs
Environment.SetEnvironmentVariable ("TZ", "Europe/Paris");
TimeZoneInfo.ClearCachedData ();
```

Ref: https://github.com/dotnet/runtime/issues/69492

## Launching from the command line is awkward

### Launching an app in the simulator (iOS, tvOS)

1. Use the following command to get a list of all the simulators:

```shell
$ /Applications/Xcode.app/Contents/Developer/usr/bin/simctl list
```

2. Choose one, and copy the corresponding UDID.

3. Set the `_DeviceName` property like this to select the simulator:

```shell
dotnet build -t:Run -p:_DeviceName=:v2:udid=<UDID>
```

Note that a simulator runtime identifier must be used (either set in the project file, or passed to the command above like this: `/p:RuntimeIdentifier=iossimulator-x64`).

### Launching an app on device (iOS, tvOS)

1. Open Xcode, then the menu `Window -> Devices and Simulators`.

2. Choose a device on the left, and copy the `Identifier` from the device info section.

3. Set the `_DeviceName` property like this to select the device:

```shell
dotnet build -t:Run -p:_DeviceName=<IDENTIFIER>
```

Note that a device runtime identifier must be used (either set in the project file, or passed to the command above like this: `/p:RuntimeIdentifier=ios-arm64`).

### Launching an app on desktop (macOS, Mac Catalyst)

Just `dotnet run` should work just fine.

If something goes wrong (the app crashes, etc.), it's often useful to see stdout and stderr (Console.Out / Console.Error) from the app (this can even be useful as a debugging mechanism in certain cases). In order to see this output, it's necessary to execute the actual macOS executable directly from the terminal. The executable can be found inside the `Contents/MacOS` directory of the app, which can be found in the output directory.

An example path for a Mac Catalyst app built for x86_64 (relative to the project directory):

```shell
$ ./bin/Debug/net6.0-maccatalyst/maccatalyst-x64/MySimpleApp.app/Contents/MacOS/MySimpleApp
[output]
```

If the app is a universal app (built for both `x64` and `arm64`), the path to the app won't contain the runtime identifier:

```shell
$ ./bin/Debug/net6.0-maccatalyst/MySimpleApp.app/Contents/MacOS/MySimpleApp
[output]
```

Ref: https://github.com/dotnet/xamarin/issues/26.  

## 'dotnet pack' doesn't work for projects with multiple target frameworks

`dotnet pack` doesn't work for projects using `TargetFrameworks` (plural) instead of `TargetFramework` (singular).

Workaround: use `TargetFramework` (singular) in the csproj.

This will be fixed in a future version of MSBuild.

Ref: https://github.com/xamarin/xamarin-macios/issues/14708.  
Ref: https://github.com/dotnet/msbuild/issues/4584.  

## Application crash with "Ran out of trampolines of type ..." when running in the x64 simulator

This may happen with more complex apps when the interpreter is enabled.

Workaround: disable the interpreter.

This will be fixed in a future version of the SDK.

Ref: https://github.com/xamarin/xamarin-macios/issues/14887.  
Ref: https://github.com/dotnet/runtime/issues/68808.  

## The SDKs don't work with the .NET 7 previews

Workaround: use a `global.json` to point to a .NET 6 installation:

```json
{
  "sdk": {
    "version": "6.0.300"
  }
}
```

## Numerous SCNMatrix4 APIs are incorrect.

We fixed SCNMatrix4 in .NET to be column-major instead of row-major (so that it matches the corresponding OS type), but missed that we should have modified numerous other API to be column-based instead of row-based.

We'll probably fix the incorrect SCNMatrix4 APIs in an upcoming service update, which means we recommend that if you run into this problem, you should likely wait for the service release. We'll post more information on the corresponding [issue](https://github.com/xamarin/xamarin-macios/issues/15094) once we know more.

Ref: https://github.com/xamarin/xamarin-macios/issues/4652
Ref: https://github.com/xamarin/xamarin-macios/issues/15094

## Mac Catalyst app signed with a provisioning profile with configuration "Mac Catalyst" crashes at launch.

A Mac Catalyst app with entitlements and signed with a macOS provisioning profile with configuration "Mac Catalyst" crashes at launch with "Security policy does not allow @ path expansion".

There are two known workarounds:

1. Add the following to the project file:

    ```xml
    <PropertyGroup>
      <_LibMonoLinkMode>Static</_LibMonoLinkMode>
      <_LibXamarinLinkMode>Static</_LibXamarinLinkMode>
    </PropertyGroup>
    ```

    Ref: https://github.com/xamarin/xamarin-macios/issues/14686#issuecomment-1106418177

2. Use a provisioning profile with configuration "Mac" instead of "Mac Catalyst"

    See: https://github.com/xamarin/xamarin-macios/issues/14686#issuecomment-1109808007

Ref: https://github.com/xamarin/xamarin-macios/issues/14686
