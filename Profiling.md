# Profiling in .NET

> **Note**
> Only debug builds have profiling support enabled by default.

## Initial configuration

We need the `dotnet-dsrouter` and `dotnet-trace` tools installed locally:

```shell
$ dotnet tool install --global dotnet-dsrouter
$ dotnet tool install --global dotnet-trace
```

> **Note**
> This pull request for `dotnet-dsrouter` is required for profiling on device to work: https://github.com/dotnet/diagnostics/pull/3134

### mlaunch

This document references the `mlaunch` tool, the easiest way to get it is to
install Xamarin.iOS if you don't have it installed already. Latest package as
of this writing: [xamarin.ios-15.10.0.5.pkg][1].

Once installed, the `mlaunch` tool can be found here:

> /Library/Frameworks/Xamarin.iOS.framework/Versions/Current/bin/mlaunch

The `mlaunch` tool is also installed with the iOS workload for .NET, but the
location on disk depends on the actual version installed, so it's a bit harder
to find.

In any case, creating an alias will allow the instructions below to work:

```shell
alias mlaunch=/Library/Frameworks/Xamarin.iOS.framework/Versions/Current/bin/mlaunch
```

Otherwise replace `mlaunch` with the full path according to the location on
disk on your system.

## Mobile apps


### Simulator

1. Launch the tool that connects the app and the .NET tracing tools:

    ```shell
    $ dotnet-dsrouter client-server -ipcc ~/my-sim-port -tcps 127.0.0.1:9000
    ```

2. Launch the app in another terminal, and make it suspend upon launch (i.e.
   waiting for the .NET tooling to connect).

   ```shell
   $ mlaunch --launchsim bin/Debug/net*/*/*.app --device :v2:runtime=com.apple.CoreSimulator.SimRuntime.iOS-15-4,devicetype=com.CoreSimulator.SimDeviceType.iPhone-11 --wait-for-exit --stdout=$(tty) --stderr=$(tty) --argument --connection-mode --argument none '--setenv:DOTNET_DiagnosticPorts=127.0.0.1:9000,suspend'
   ```

3. At this point it's necessary to wait until the following line shows up in the
   terminal:

    > The runtime has been configured to pause during startup and is awaiting a Diagnostics IPC ResumeStartup command from a Diagnostic Port

4. Once that's printed, go ahead and start profiling (in yet another terminal):

    ```shell
    $ dotnet-trace collect --diagnostic-port ~/my-sim-port --format speedscope
    ```

### Device

> **Note**
> This pull request is required for profiling on device to work: https://github.com/dotnet/diagnostics/pull/3134

The process is very similar to the process for the simulator:

1. Launch the tool that bridges the app and the .NET tracing tools:

    ```shell
    $ dotnet-dsrouter server-client -ipcs ~/my-dev-port -tcpc 127.0.0.1:9001 --forward-port iOS
    ```

    Compared to the simulator, this:
    
    * Adds `--forward-port iOS`
    * Changes the local ports, both client (`~/my-dev-port` vs `~/my-sim-port`) and server (`:9001` vs `:9000`) - it's easier to debug any problems when using different ports.

2. Install & launch the app and make it suspend upon launch:

    ```shell
    $ mlaunch --installdev bin/Debug/net*/*/*.app --devname ... 
    $ mlaunch --launchdev bin/Debug/net*/*/*.app --devname ... --wait-for-exit --argument --connection-mode --argument none '--setenv:DOTNET_DiagnosticPorts=127.0.0.1:9001,suspend,listen'
    ```

3. At this point it's necessary to wait until the following line shows up in the terminal:

    > The runtime has been configured to pause during startup and is awaiting a Diagnostics IPC ResumeStartup command from a Diagnostic Port

4. Once that's printed, go ahead and start profiling:

    ```shell
    $ dotnet-trace collect --diagnostic-port ~/my-dev-port,connect --format speedscope
    ```


### Desktop

Profiling on the desktop (both macOS and Mac Catalyst apps are the same) is much easier.

1. Launch the executable, passing the `DOTNET_DiagnosticPorts` variable directly:

    ```shell
    $ DOTNET_DiagnosticPorts=~/my-desktop-port,suspend ./bin/Debug/net6.0-*/*/MyTestApp.app/Contents/MacOS/MyTestApp
    ```

2. At this point it's necessary to wait until the following line shows up in the terminal:

    > The runtime has been configured to pause during startup and is awaiting a Diagnostics IPC ResumeStartup command from a Diagnostic Port

3. Once that's printed, go ahead and start profiling:

    ```shell
    $ dotnet-trace collect --diagnostic-port ~/mydesktopport --format speedscope
    ```

### Analyzing the results

In this guide I've selected to save the profiling results as speedscope files.
These can be viewed in various ways, for instance online at [https://speedscope.app][2].

### References

* https://speedscope.app
* https://devblogs.microsoft.com/dotnet/performance-improvements-in-dotnet-maui/
* https://github.com/dotnet/runtime/blob/main/docs/design/mono/diagnostics-tracing.md

[1]: https://download.visualstudio.microsoft.com/download/pr/09e9572f-1c2a-4d79-a1e8-5469de9410e8/3c7be8df7e8249f2c3142e4c10ae5523/xamarin.ios-15.10.0.5.pkg
[2]: https://speedscope.app


