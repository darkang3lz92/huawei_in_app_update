## [Unreleased]

## [2.0.0] - 2026-12-02

- **BREAKING CHANGE**: require Flutter 3.44.0 or later.
- migrates to built-in Kotlin.
- replace deprecated `WillPopScope`, `MaterialStateProperty` and `dialogBackgroundColor`.

## [1.2.3] - 2026-12-01

- bump `com.huawei.hms:appservice` to `6.16.2.300`.
- apply `kotlin-android` only when AGP's built-in Kotlin is not available.
- apply guard on compilerOptions for AGP 8/9.
- add `consumer-rules.pro` with Huawei HMS, UpdateSDK and HiAnalytics keep rules, so R8 no longer strips the update check code.
- bump `url_launcher` to `^6.1.0`.


## [1.2.2] - 2024-03-25

- java 8 compatibility.
- added namespace for gradle 8 support.

## [1.2.1] - 2023-08-30

- remove unnecessary kotlin class
- remove kotlin reflection

## [1.2.0] - 2023-05-20

- added `Error Details` in Platform exception
- bump AGP and gradle version
- bump appservice library to `com.huawei.hms:appservice:6.10.0.300`
- bump kotlin version

## [1.1.0+1] - 2022-07-25

- fix deprecated url launcher usage.

## [1.1.0] - 2022-07-25

- **BREAKING CHANGE**: bump minSdkVersion from 16 to 19.
- **BREAKING CHANGE**: bump targetSdkVersion from 29 to 31.
- bump appservice library to `com.huawei.hms:appservice:6.1.0.301`.
- bump AGP and gradle version.
- replace `jcenter` with `mavenCentral`.

## [1.0.0+1] - 2021-03-11

- Reduce url launcher requirement

## [1.0.0] - 2021-03-11

- Migrate to null-safety.

## [0.2.0+1] - 2021-01-30

- Update documentation.

## [0.2.0] - 2021-01-30

- **BREAKING CHANGE**: We will use flutter dialog instead of native dialog. New parameters is added (context, useRootNavigator = false, force = false). Refer issue #4.

## [0.1.0+2] - 2021-01-29

- Fix static analysis with code formatting.

## [0.1.0+1] - 2021-01-29

- Added documentation.

## [0.1.0] - 2021-01-29

- Initial release.
