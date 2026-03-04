import UIAbility from '@ohos.app.ability.UIAbility';
import window from '@ohos.window';

export default class EntryAbility extends UIAbility {
  // 显式声明参数类型，解决报错
  onCreate() {
    console.info('TomWeather EntryAbility onCreate');
  }

  onDestroy() {
    console.info('TomWeather EntryAbility onDestroy');
  }

  onWindowStageCreate(windowStage: window.WindowStage) {
    // 设置主页面
    windowStage.loadContent('pages/Index', (err, data) => {
      if (err?.code) { // 补充可选链，避免err为undefined时报错
        console.error(`加载页面失败: ${JSON.stringify(err)}`);
        return;
      }
      console.info('加载页面成功');
    });
  }

  onWindowStageDestroy() {
    console.info('TomWeather EntryAbility onWindowStageDestroy');
  }

  onForeground() {
    console.info('TomWeather EntryAbility onForeground');
  }

  onBackground() {
    console.info('TomWeather EntryAbility onBackground');
  }
}