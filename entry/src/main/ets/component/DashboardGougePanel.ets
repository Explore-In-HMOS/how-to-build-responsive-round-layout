import { WatchTelemetryViewModel } from '../viewmodel/WatchTelemetryViewModel';

@Component
export struct DashboardGougePanel {
  @Prop isRoundScreen: boolean = false;
  @ObjectLink viewModel: WatchTelemetryViewModel;

  build() {
    Column() {
      Text('POWER PROFILE')
        .fontSize(11)
        .fontColor('#5A6478')
        .fontWeight(FontWeight.Bold)
        .margin({ top: this.isRoundScreen ? 28 : 15 })
        .letterSpacing(1)

      Column() {
        Text(this.viewModel.liveBatteryLevel > 0 ? `${this.viewModel.liveBatteryLevel}%` : '--%')
          .fontSize(36)
          .fontColor('#FFFFFF')
          .fontWeight(FontWeight.Bold)

        Text('CAPACITY')
          .fontSize(9)
          .fontColor('#5A6478')
          .margin({ top: 2 })
      }
      .margin({ top: 20 })

      Text(this.viewModel.isCharging ? '⚡ CHARGING' : '🔋 DISCHARGING')
        .fontSize(10)
        .fontColor(this.viewModel.isCharging ? '#00F2FE' : '#5A6478')
        .margin({ top: 35 })
        .padding({ left: 12, right: 12, top: 6, bottom: 6 })
        .backgroundColor('#1A2130')
        .borderRadius(12)
    }
    .width('100%')
    .height('100%')
  }
}