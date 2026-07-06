import mediaquery from '@ohos.mediaquery';
import { CircularDashboard } from '../component/CircularDashboard';
import { DashboardGougePanel } from '../component/DashboardGougePanel';
import { WatchTelemetryViewModel } from '../viewmodel/WatchTelemetryViewModel';
import { MainDashboardPage } from './MainDashboardPage';

@Entry
@Component
struct Index {
  @State isRoundScreen: boolean = false;
  @State viewModel: WatchTelemetryViewModel = new WatchTelemetryViewModel();

  private mediaQueryListener: mediaquery.MediaQueryListener | null = null;
  private swiperController: SwiperController = new SwiperController();

  aboutToAppear() {
    this.mediaQueryListener = this.getUIContext().getMediaQuery().matchMediaSync('(shape: round)');
    this.isRoundScreen = this.mediaQueryListener.matches;
    this.mediaQueryListener.on('change', (res) => { this.isRoundScreen = res.matches; });
  }

  aboutToDisappear() {
    this.mediaQueryListener?.off('change');
    this.viewModel.dispose();
  }

  build() {
    Column() {
      Swiper(this.swiperController) {
        MainDashboardPage({ isRoundScreen: this.isRoundScreen, viewModel: this.viewModel })
        CircularDashboard({ isRoundScreen: this.isRoundScreen, viewModel: this.viewModel })
        DashboardGougePanel({ isRoundScreen: this.isRoundScreen, viewModel: this.viewModel })
      }
      .width('100%')
      .height('100%')
      .loop(false)
      .indicator(true)
      .indicatorStyle({
        color: '#1A2130',
        selectedColor: '#00F2FE',
        size: 4
      })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#000000')
  }
}