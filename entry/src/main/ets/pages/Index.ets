import { WeatherError, WeatherResponse } from '../model/WeatherModel';
import WeatherService from '../service/WeatherService';

@Entry
@Component
struct TomWeatherIndex {
  // 天气数据状态
  @State weatherData: WeatherResponse | null = null;
  // 加载状态
  @State isLoading: boolean = true;
  // 错误信息
  @State errorMsg: string = '';

  build() {
    Column() {
      // 标题栏
      Text('Tom Weather')
        .fontSize(30)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 20, bottom: 30 })

      // 加载中提示
      if (this.isLoading && !this.errorMsg) {
        Text('正在加载天气数据...')
          .fontSize(18)
          .margin({ top: 50 })
      }

      // 错误提示
      if (this.errorMsg) {
        Text(this.errorMsg)
          .fontSize(18)
          .fontColor(Color.Red)
          .margin({ top: 50 })
      }

      // 天气信息展示 - 增加多层空值校验
      if (this.weatherData && this.weatherData.now && !this.isLoading && !this.errorMsg) {
        Column() {
          // // 城市名称 - 增加默认值兜底
          // Text(`${this.weatherData.city.name || '未知城市'}`)
          //   .fontSize(25)
          //   .fontWeight(FontWeight.Medium)
          //   .margin({ bottom: 10 })

          // 实时温度 - 增加默认值兜底
          Text(`${this.weatherData.now.temp || '--'}℃`)
            .fontSize(60)
            .fontWeight(FontWeight.Bold)
            .margin({ bottom: 5 })

          // 天气状况 - 增加默认值兜底
          Text(`${this.weatherData.now.text || '未知'}`)
            .fontSize(20)
            .margin({ bottom: 20 })

          // 详细信息
          Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.SpaceAround }) {
            this.buildWeatherItem('体感温度', `${this.weatherData.now.feelsLike || '--'}℃`)
            this.buildWeatherItem('风向', this.weatherData.now.windDir || '未知')
            this.buildWeatherItem('风力', `${this.weatherData.now.windScale || '--'}级`)
            this.buildWeatherItem('湿度', `${this.weatherData.now.humidity || '--'}%`)
            this.buildWeatherItem('气压', `${this.weatherData.now.pressure || '--'}hPa`)
            this.buildWeatherItem('更新时间', this.formatTime(this.weatherData.updateTime || ''))
          }
          .margin({ top: 20 })
        }
        .margin({ top: 20 })
      }
      // 新增：数据异常兜底提示
      else if (!this.isLoading && !this.errorMsg && this.weatherData) {
        Text('天气数据不完整，请稍后重试')
          .fontSize(18)
          .fontColor(Color.Red)
          .margin({ top: 50 })
      }
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .backgroundColor('#f5f5f5')
    .onAppear(() => {
      // 页面显示时加载天气数据
      this.loadWeatherData();
    })
  }

  /**
   * 加载天气数据
   */
  async loadWeatherData() {
    this.isLoading = true;
    this.errorMsg = '';
    try {
      const result = await WeatherService.getRealtimeWeather();
      // 检查返回状态
      if ((result as WeatherResponse).code === '200') {
        // 新增：校验核心数据是否完整
        const weatherRes = result as WeatherResponse;
        if (!weatherRes.now) {
          this.errorMsg = '天气数据不完整';
          return; // 终止后续赋值
        }
        this.weatherData = weatherRes;
      } else {
        this.errorMsg = (result as WeatherError).msg || '获取天气数据失败';
      }
    } catch (error) {
      this.errorMsg = '网络异常，请检查网络连接';
      console.error(`加载天气数据异常: ${error}`);
    } finally {
      this.isLoading = false;
    }
  }

  /**
   * 构建天气信息项
   * @param label 标签
   * @param value 值
   * @returns 组件
   */
  @Builder
  buildWeatherItem(label: string, value: string) {
    Column() {
      Text(label)
        .fontSize(14)
        .fontColor('#666')
      Text(value)
        .fontSize(16)
        .fontWeight(FontWeight.Medium)
        .margin({ top: 5 })
    }
    .width('40%')
    .height(80)
    .backgroundColor(Color.White)
    .borderRadius(10)
    .justifyContent(FlexAlign.Center)
    .margin({ bottom: 10 })
  }

  /**
   * 格式化时间 - 增加空值处理
   * @param timeStr 原始时间字符串
   * @returns 格式化后的时间
   */
  formatTime(timeStr: string): string {
    if (!timeStr) return '未知时间'; // 空值兜底
    try {
      const date = new Date(timeStr);
      // 校验日期是否有效
      if (isNaN(date.getTime())) return '未知时间';
      return `${date.getHours()}:${date.getMinutes().toString().padStart(2, '0')}`;
    } catch (e) {
      return '未知时间';
    }
  }
}