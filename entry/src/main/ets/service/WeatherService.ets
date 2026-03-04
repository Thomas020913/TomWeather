import HttpService from './HttpService';
import Constants from '../common/Constants';
import { WeatherResponse, WeatherError } from '../model/WeatherModel';

interface WeatherRequestParams extends Record<string, string | number> {
  location: string;
  key: string;
}

/**
 * 天气API服务（对接和风天气接口）
 */
export default class WeatherService {
  /**
   * 获取实时天气数据
   * @param cityId 城市ID（默认北京）
   * @returns Promise<WeatherResponse | WeatherError>
   */
  public static async getRealtimeWeather(): Promise<WeatherResponse | WeatherError> {
    const url = `${Constants.HEFENG_BASE_URL}/now`;
    const params: WeatherRequestParams = {
      location: Constants.DEFAULT_CITY_ID,
      key: Constants.HEFENG_API_KEY
    };

    try {
      const result: WeatherResponse | null = await HttpService.getRequest<WeatherResponse>(url, params);
      if (!result) {
        throw new Error('天气数据为空');
      }
      return result;
    } catch (error) {
      console.error(`获取实时天气失败: ${error}`);
      return {
        code: '500',
        msg: '获取天气数据失败，请检查网络或API密钥'
      };
    }
  }
}