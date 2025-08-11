import { AbilityConstant, ConfigurationConstant, UIAbility, Want } from '@kit.AbilityKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { window } from '@kit.ArkUI';
import { HMRouterMgr } from '@hadss/hmrouter';
import { ImageKnife } from '@ohos/imageknife';

const DOMAIN = 0x0000;

const temp: string = '/pages_2/87Worker/downImage_worker'


// todo 此文件的顶层代码，在拉起UIAbility时并不会被重复执行，
console.log('do: EntryAbility file')
let ls: LocalStorage = new LocalStorage()
ls.setOrCreate('key', 'Key')

export default class EntryAbility extends UIAbility {
  async onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): Promise<void> {

    await ImageKnife.getInstance().initFileCache(getContext(), 256, 256 * 1024 * 1024)

    HMRouterMgr.openLog("INFO")
    HMRouterMgr.init({
      context: this.context
    })

    this.context.getApplicationContext().setColorMode(ConfigurationConstant.ColorMode.COLOR_MODE_NOT_SET);

    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onCreate');
    // console.log(JSON.stringify(want.parameters))
  }

  onDestroy(): void {
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onDestroy');
  }

  onWindowStageCreate(windowStage: window.WindowStage): void {
    // Main window is created, set main page for this ability
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onWindowStageCreate');

    // 此启动页面
    windowStage.loadContent(temp.slice(1), ls, (err) => {
      if (err.code) {
        hilog.error(DOMAIN, 'testTag', 'Failed to load the content. Cause: %{public}s', JSON.stringify(err));
        return;
      }
      hilog.info(DOMAIN, 'testTag', 'Succeeded in loading the content.');
    });
  }

  onWindowStageDestroy(): void {
    // Main window is destroyed, release UI related resources
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onWindowStageDestroy');
  }

  onForeground(): void {
    // Ability has brought to foreground
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onForeground');
  }

  onBackground(): void {
    // Ability has back to background
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onBackground');
  }


  // todo 触发生命周期验证
  onNewWant(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    // console.log('hello')
    // let x =  want.parameters?.info
    // hilog.info(DOMAIN, 'testTag', x?.toString() ?? '123')
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'onNewWant');
  }

  onWindowStageWillDestroy(windowStage: window.WindowStage): void {

  }

  onBackPressed(): boolean {
    return false
  }

  onDump(params: string[]): string[] {
    return ['']
  }
}