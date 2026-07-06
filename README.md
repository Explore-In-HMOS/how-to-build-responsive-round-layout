> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS-Wearable Index](https://github.com/Explore-In-HMOS-Wearable/hmos-index).

# How To Build Responsive Round Layout

A high-performance wearable adaptive layout engine built natively using HarmonyOS (ArkTS), TypeScript, and Custom UI
Layout Lifecycles. The system architecture is specifically engineered to dynamically measure, scale, and warp telemetry
data representations across various smart watch casing sizes (38mm, 40mm, 42mm) and screen profiles (Round vs. Square).

# Preview
<div>
    <img src="screenshots/output13.png" width="24%">
    <img src="screenshots/output14.png" width="24%">
    <img src="screenshots/output15.png" width="24%">
</div>

# Use Cases
* **(Device Shape & Size Bootstrap):** Runs a fast hardware check (`matchMediaSync`) to instantly scale the layout for round or square watch casings (38mm/40mm/42mm).
* **(Zero-Lag Time Sync):** Fetches actual system time directly from the kernel at tick zero, preventing blank fields or placeholders on initial screen wake.
* **(PPG Sensor Streams & Custom Layout):** Pipes live heart rate (BPM) data into custom layout lifecycle overrides (`onMeasureSize`/`onPlaceChildren`) to warp components perfectly along the watch screen arc ($x^2 + y^2 \le r^2$).
* **(Live Power Profiling):** Queries real-time battery capacity and charging status (`@ohos.batteryInfo`), dynamically toggling between active `⚡ CHARGING` animations and AMOLED power-saving states.
* **(Zero-Drain Standby Safety):** Intercepts `aboutToDisappear()` during AOD sleep or app exit to forcefully kill all sensor loops (`sensor.off`) and timers, dropping background CPU usage to absolute zero.

# Tech Stack

* **Language:** ArkTS / ArkUI
* **Framework:** HarmonyOS SDK 5.0.5 (API 17)
* **Tools:** DevEco Studio 6.0.1
* **Libraries:**
    * `@ohos.display`
    * `@kit.AbilityKit`
    * `@ohos.mediaquery` (`sendableResourceManager`)
    * `@kit.BasicServicesKit`

# Directory Structure

```
├───component
│       CircularDashboard.ets
│       DashboardGaugePanel.ets
│
│
├───entryability
│       EntryAbility.ets
│
├───entrybackupability
│       EntryBackupAbility.ets
│
├───model
│       WatchTelemetryData.ets
│
├───pages
│       HealthTelemetryPage.ets
│       Index.ets
│       MainDashboardPage.ets
│       SystemStatusPage.ets
│       WatchLiveAppContainer.ets
│
└───viewmodel
        WatchTelemetryViewModel.ets

```

# Constraints and Restrictions

### Supported Devices

* Huawei Watch 5

# LICENSE

**how-to-build-responsive-round-layout** is distributed under the terms of the MIT License.  
See the [LICENSE](./LICENSE) for more information.
