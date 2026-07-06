import batteryInfo from '@ohos.batteryInfo';
import sensor from '@ohos.sensor';

@Observed
export class WatchTelemetryViewModel {
  public currentTime: string = '';
  public currentAmPm: string = '';
  public liveHeartRate: number = 0;
  public liveBatteryLevel: number = 0;
  public isCharging: boolean = false;
  private sharedDateInstance: Date = new Date();
  private timerId: number = -1;

  constructor() {
    this.updateClockLogic();
    this.queryLiveBattery();
    this.subscribeToHeartRateSensor();
    this.startClockUpdates();
  }

  public dispose() {
    if (this.timerId !== -1) {
      clearInterval(this.timerId);
    }
    try {
      sensor.off(sensor.SensorId.HEART_RATE);
    } catch (error) {}
  }

  public updateClockLogic(): void {
    // Mutate the timestamp of the cached instance instead of calling 'new Date()'
    this.sharedDateInstance.setTime(Date.now());

    let hours: number = this.sharedDateInstance.getHours();
    let minutes: number = this.sharedDateInstance.getMinutes();
    let ampm: string = hours >= 12 ? 'PM' : 'AM';

    // Standardize 12-hour display format
    hours = hours % 12;
    hours = hours ? hours : 12;

    const strHours: string = `${hours}`.padStart(2, '0');
    const strMinutes: string = `${minutes}`.padStart(2, '0');

    // Mutate root attributes directly to pipe reactive updates instantly to views
    this.currentTime = `${strHours}:${strMinutes}`;
    this.currentAmPm = ampm;
  }

  private startClockUpdates() {
    this.timerId = setInterval(() => {
      this.updateClockLogic();
    }, 1000);
  }

  private queryLiveBattery() {
    this.liveBatteryLevel = batteryInfo.batterySOC;
    this.isCharging = batteryInfo.chargingStatus === batteryInfo.BatteryChargeState.ENABLE;
  }

  private subscribeToHeartRateSensor() {
    try {
      sensor.on(sensor.SensorId.HEART_RATE, (sensorData) => {
        if (sensorData && sensorData.heartRate) {
          this.liveHeartRate = Math.round(sensorData.heartRate);
        }
      }, { interval: 1000000000 });
    } catch (error) {
      this.liveHeartRate = 0;
    }
  }
}