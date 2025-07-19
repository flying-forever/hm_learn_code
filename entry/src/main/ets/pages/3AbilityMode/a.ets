import { Want, common } from '@kit.AbilityKit'
import { BusinessError } from '@kit.BasicServicesKit';
import { AExport } from './AExport';

// todo 4 ：是存放AbilityStage的文件被页面导入，会导致它失效吗
// import { AStage } from './AbilityStage';

// todo 1 全局变量共享，无法在UIAbility间共享，每个UIAbility都重新执行这段代码，重新声明一个gKey变量。
// let gKey: string | undefined
// if (gKey == undefined) {
//   gKey = 'Key'
// }

// todo 2 正常数据共享：AppStorage
// if (! AppStorage.get('myKey')){
//   AppStorage.setOrCreate('myKey', 'Key')
// }

// todo 3 全局变量单例共享：失败，每次拿到的是新实例。是因为每次声明一个新的类A吗？
// class A {
//   private static instance: A
//   key: string
//   private constructor(key: string) {
//     this.key = key
//   }
//   public static getInstance(key: string): A {
//     if(!A.instance) {
//       console.log('单例：新实例')
//       A.instance = new A(key)
//     } else {
//       console.log('单例：旧实例')
//     }
//     return A.instance
//   }
// }
// let a = A.getInstance('Key')

// todo 4 从声明Stage的文件中导入单实例类：单实例成功，但指定实例模式需要的AbilityStage失效。为什么？
// let a = AStage.getInstance('Key')

// todo 5 单实例成功：从一个单独的文件导出类
let a = AExport.getInstance('Key')

@Component struct TryAbility {
  // context = getContext(this) as common.UIAbilityContext;
  context = this.getUIContext().getHostContext() as common.UIAbilityContext
  // todo 1
  // @State myKey: string = 'Key'

  // todo 2
  // @StorageLink('myKey') myKey: string = 'Key'

  // todo 4
  @State myKey: string = a.key

  build(){
    Column(){
      Text(`${this.myKey} 启动`).fontColor(Color.White).fontSize(20)
    }.width(100).height(50).backgroundColor(Color.Green)
    .justifyContent(FlexAlign.Center)

    .onClick(()=>{
      // todo 1
      // this.myKey = gKey!

      // todo 3 &4
      // this.myKey = a.key

      let wantInfo: Want = {
        deviceId: '',
        bundleName: 'com.example.new',
        moduleName: 'entry',
        abilityName: 'EntryAbility',
        parameters: {
          key: this.myKey
        },
      }

      this.context.startAbility(wantInfo).then(()=>{
        console.log('start Ability success...')
      }).catch((error: BusinessError)=>{
        console.log('start Ability failed...')
      })

      if (this.myKey != 'Keyxxx') {
        // this.myKey += 'x'
        // todo 1
        // gKey += 'x'
        // todo 3 &4
        a.key += 'x'
      }
    })
  }
}

@Entry
@Component
struct AAA {
  build(){
    Column(){
      TryAbility()
    }

  }
}