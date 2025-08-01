 import { router } from '@kit.ArkUI';
import { common, Want } from '@kit.AbilityKit';
import { BusinessError } from '@kit.BasicServicesKit';



@Entry
@Component
struct Page1 {
  @State message: string = 'Hello';

  private KEY_NEW = 'KEY';
  build() {
    RelativeContainer() {
      Text(this.message)
        .id('Page1HelloWorld')
        .fontSize($r('app.float.page_text_font_size'))
        .fontWeight(FontWeight.Bold)
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })
        .onClick(() => {
          // todo 获取应用的基本信息
          let context: common.UIAbilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext;
          // todo 意图跳转
          let want: Want = {
            deviceId: '', // todo deviceId为空表示本设备
            bundleName: 'com.example.new',
            abilityName: 'EntryAbility',
            moduleName: 'entry', // moduleName非必选
            parameters: {
              // 自定义信息
              key: this.KEY_NEW
            }
          };
          // todo 跳转至其他的uiability
          context.startAbility(want).then(() => {
          }).catch((err: BusinessError) => {
          })
          if (!(this.KEY_NEW =="KEYaaa")) {
            this.KEY_NEW = this.KEY_NEW + 'a';
          }
        })

    }
    .height('100%')
    .width('100%')
  }
}
// todo 隐藏的奇怪逻辑：key由组件生成，但新的组件总是重新初始化key
/*
* MyAbilityStage:Key
* MyAbilityStage:Keya, Key:Key
* MyAbilityStage:Keya, Key:Keya
* MyAbilityStage:Keya, Key:Keya, Keya:Key
* MyAbilityStage:Keya, Key:Keyaa, Keya:Keya
* MyAbilityStage:Keya, Key:Keyaa, Keya:Keyaa
 */
