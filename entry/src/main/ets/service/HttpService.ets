import { http } from '@kit.NetworkKit';
import Constants from '../common/Constants';

/**
 * HTTP网络请求服务封装
 */
export default class HttpService {
  /**
   * 发送GET请求
   * @param url 请求地址
   * @param params 请求参数
   * @returns Promise<any>
   */
  public static async getRequest<T>(url: string, params: Record<string, string | number> = {}): Promise<T | null> {
    // 创建HTTP请求对象
    let httpRequest = http.createHttp();

    try {
      // 拼接请求参数
      let paramStr = '';
      Object.keys(params).forEach(key => {
        paramStr += `${key}=${params[key]}&`;
      });
      if (paramStr) {
        paramStr = paramStr.substring(0, paramStr.length - 1);
        url += `?${paramStr}`;
      }

      // 发送GET请求
      let response = await httpRequest.request(url, {
        method: http.RequestMethod.GET,
        connectTimeout: Constants.NETWORK_TIMEOUT,
        readTimeout: Constants.NETWORK_TIMEOUT,
        usingCache: true,
        priority: 1,
        header: { 'Accept': 'application/json' }
      });

      // 处理响应结果
      if (response.responseCode === 200) {
        let result: T = JSON.parse(response.result.toString());
        return result as T;
      } else {
        throw new Error(`网络请求失败，状态码：${response.responseCode.toString()}`);
      }
    } catch (error) {
      console.error(`HTTP请求异常: ${JSON.stringify(error)}`);
      throw new Error(`网络请求异常: ${error instanceof Error ? error.message : 'Unknown error'}`);
    } finally {
      // 销毁HTTP请求对象
      httpRequest.destroy();
    }
  }
}