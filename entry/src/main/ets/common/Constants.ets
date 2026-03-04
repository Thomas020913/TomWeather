/**
 * 和风天气API配置常量
 * 注意：替换为你自己的和风天气API密钥
 */
export default class Constants {
  // 和风天气API密钥（需去和风天气官网申请）
  public static readonly HEFENG_API_KEY: string = "189ec7649d4b4988a3f07783c7ea6ae1";
  // 和风天气API基础地址
  public static readonly HEFENG_BASE_URL: string = "https://mx3aaqgggj.re.qweatherapi.com/v7/weather";
  // 默认城市ID（北京）
  public static readonly DEFAULT_CITY_ID: string = "101010100";
  // 网络请求超时时间
  public static readonly NETWORK_TIMEOUT: number = 10000;
}