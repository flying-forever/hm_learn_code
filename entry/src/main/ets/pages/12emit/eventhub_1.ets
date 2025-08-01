/*
* todo Eventhub 在 UIAbility间通信的实验
* todo Eventhub失败了，emitter成功了
*/


import { common, Want } from '@kit.AbilityKit';
import { emitter } from '@kit.BasicServicesKit';

@Entry
@Component
struct Eventhub_1 {
  @State message: string = 'Eventhub_1';
  uiAbilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext

  aboutToAppear(): void {
    // getContext().eventHub.on('1', ()=>{
    //   console.log('1 收到事件')
    // })

    this.uiAbilityContext.eventHub.on('1', ()=>{
      this.message += '#'
      console.log('1 收到事件')
    })

    emitter.on('2', ()=>{
      this.message += '@'
      let c = emitter.getListenerCount('2')
      console.log('2 收到事件', `监听者数量：${c}`)
    })
  }

  build() {
    Column({space: 8}){
      Text(this.message).fontSize(32)
      Text('发送1: eventHub').onClick(()=>{
        // getContext().eventHub.emit('1')

        this.uiAbilityContext.eventHub.emit('1')
      })
      Text('发送1: emitter').onClick(()=>{
        emitter.emit('2')
      })
      Text('拉起UIAbility').onClick(()=>{
        // todo UIContext是实例的上下文, UIAbilityContext是组件的上下文
        let c = this.getUIContext().getHostContext() as common.UIAbilityContext
        let want: Want = {
          deviceId: '',
          bundleName: c.abilityInfo.bundleName,
          moduleName: c.abilityInfo.moduleName,
          abilityName: c.abilityInfo.name
        }
        c.startAbility(want, ()=>{
          console.log('Eventhub_1:: call back of startAbility')
        })
      })
    }
  }
}