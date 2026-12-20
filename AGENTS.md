# How To Build Responsive Round Layout

HarmonyOS smart watch codelab for a telemetry dashboard that adapts to round and square screens. `Index` detects the screen shape with the `(shape: round)` media query and passes `isRoundScreen` to the pages of a three-page `Swiper`: a main dashboard, a heart rate page fed by the heart rate sensor (shows `--` until data arrives) and a power page with battery level and charging state. A shared `@Observed` view model keeps a 12-hour clock updated every second, reads the battery once at start, and turns the sensor and timer off in `aboutToDisappear`. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, `Swiper` pages as components |
| SDK | Target HarmonyOS 6.0.1(21), compatible 5.0.5(17) (`build-profile.json5`) |
| APIs | `@ohos.mediaquery` (through `UIContext.getMediaQuery`), `@ohos.sensor` (`HEART_RATE`), `@ohos.batteryInfo` |
| Permissions | None declared (see "Before it runs") |
| Bundle | `com.hmosdemos.wearable.how_to_build_responsive_round_layout` |
| Tested on | Huawei Watch 5 |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | Entry page: media query, `Swiper` with `MainDashboardPage`, `CircularDashboard`, `DashboardGougePanel` |
| `entry/src/main/ets/viewmodel/WatchTelemetryViewModel.ets` | Clock, battery, heart rate subscription, `dispose()` |
| `entry/src/main/ets/component/CircularDashboard.ets` | Heart rate page used by `Index` |
| `entry/src/main/ets/component/DashboardGougePanel.ets` | Battery page used by `Index` (file and struct spelled "Gouge") |
| `entry/src/main/ets/pages/HealthTelemetryPage.ets`, `SystemStatusPage.ets` | Near copies of the two components, used only by `WatchLiveAppContainer` |
| `entry/src/main/ets/pages/WatchLiveAppContainer.ets` | Second `@Entry` page, not listed in `main_pages.json` and not loaded |
| `entry/src/main/ets/model/WatchTelemetryData.ets` | Data class, not used |
| `entry/src/main/resources/base/profile/main_pages.json` | Lists `pages/Index` and `pages/MainDashboardPage` |

## Before it runs

- `pages/MainDashboardPage.ets` is imported by `Index.ets` and listed in `main_pages.json`, but the file is not in the repository (never committed); the project does not compile until it is added.
- The heart rate sensor needs `ohos.permission.READ_HEALTH_DATA`, which `module.json5` does not declare and the app never requests at runtime; until then the BPM stays `--`.
- Battery level and charging state are read once when the view model is created; there is no battery event subscription.

## Build and run

1. Open the repository root in DevEco Studio 6.0 or later (SDK 6.0.1(21)); the first sync runs `ohpm install`.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature, or a manual profile with the watch UDID.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` with the DevEco command line tools.
4. Run on a watch (the heart rate sensor needs real hardware). Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Turn sensors and timers off when the page goes away (`viewModel.dispose()`); keep `mediaQueryListener.off('change')`.
- Pass `isRoundScreen` down to every swiper page and size margins and padding from it.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
