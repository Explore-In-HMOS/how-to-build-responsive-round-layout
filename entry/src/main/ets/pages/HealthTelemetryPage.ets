import { WatchTelemetryViewModel } from '../viewmodel/WatchTelemetryViewModel';

@Component
export struct HealthTelemetryPage {
  @Prop isRoundScreen: boolean = false;
  @ObjectLink viewModel: WatchTelemetryViewModel;

  build() {
    Column() {
      Text('TELEMETRY')
        .fontSize(11)
        .fontColor('#5A6478')
        .fontWeight(FontWeight.Bold)
        .margin({ top: this.isRoundScreen ? 28 : 15 })
        .letterSpacing(1)

      Row() {
        Text('❤️')
          .fontSize(16)
          .margin({ right: 6 })
        Text(this.viewModel.liveHeartRate > 0 ? this.viewModel.liveHeartRate.toString() : '--')
          .fontSize(32)
          .fontColor('#00F2FE')
          .fontWeight(FontWeight.Bold)
        Text('BPM')
          .fontSize(10)
          .fontColor('#5A6478')
          .margin({ left: 4, top: 16 })
      }
      .margin({ top: 25 })

      Text('Real-time PPG Sensor Active')
        .fontSize(10)
        .fontColor('#5A6478')
        .margin({ top: 40 })
    }
    .width('100%')
    .height('100%')
    .padding(this.isRoundScreen ? 20 : 10)
  }
}