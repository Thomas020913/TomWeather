/**
 * 天气数据模型（适配和风天气API返回格式）
 */
export interface WeatherResponse {
  code: string;        // 状态码（200为成功）
  updateTime: string;  // 更新时间
  fxLink: string;      // 预报链接
  now: NowWeather;     // 实时天气
  city: CityInfo;      // 城市信息
}

// 实时天气信息
export interface NowWeather {
  obsTime: string;     // 观测时间
  temp: string;        // 温度（℃）
  feelsLike: string;   // 体感温度
  icon: string;        // 天气图标代码
  text: string;        // 天气状况文字描述
  windDir: string;     // 风向
  windScale: string;   // 风力等级
  humidity: string;    // 相对湿度
  precip: string;      // 降水量
  pressure: string;    // 气压
  vis: string;         // 能见度
  cloud: string;       // 云量
  dew: string;         // 露点温度
}

// 城市信息
export interface CityInfo {
  name: string;        // 城市名称
  id: string;          // 城市ID
  lat: string;         // 纬度
  lon: string;         // 经度
  adm2: string;        // 区县
  adm1: string;        // 省市
  country: string;     // 国家
  tz: string;          // 时区
  utcOffset: string;   // UTC偏移量
  isDst: string;       // 是否夏令时
  type: string;        // 城市类型
  rank: string;        // 城市排名
  fxLink: string;      // 相关链接
}

// 天气请求错误模型
export interface WeatherError {
  code: string;
  msg: string;
}